using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    public static partial class RanchSceneBuilder
    {
        /// <summary>Rein back (user, Dec 23: "Horse going reverse should be realistic"). A horse backs in a slow two-beat
        /// step: diagonal pairs lift and step back together, with short, low steps and no moment of suspension. The trot
        /// clip already moves the diagonal pairs together, so the rein back is made from it: every bone's motion is drawn
        /// in toward its average (shorter steps, lower lift, a steadier back) and the clip runs backward, so each pair
        /// reaches back instead of forward. RanchHorse plays it at ReinBackRate and moves the body at the matching pace.</summary>
        const float ReinBackGain = 0.55f, ReinBackTrunk = 0.35f;

        /// <summary>Ground speed of the rein-back clip at x1, as a share of the trot clip's (reach is drawn in by the gain).</summary>
        public const float ReinBackShare = ReinBackGain;

        static AnimationClip MakeReinBack(string model, AnimationClip trot)
        {
            bool Leg(string p) => p.Contains("Clavicle") || p.Contains("Thing") || p.Contains("scapula") || p.Contains("femur") ||
                                  p.Contains("Leg") || p.Contains("leg") || p.Contains("Hoof") || p.Contains("hoof") ||
                                  p.Contains("Foot") || p.Contains("foot") || p.Contains("Arm") || p.Contains("Hand");
            bool Sway(string p) => p.Contains("Hair") || p.Contains("Tail") || p.Contains("tail") || p.Contains("mane") || p.Contains("hair");
            return Derive(trot, model + "_ReinBack", true, p => Sway(p) ? 1f : Leg(p) ? ReinBackGain : ReinBackTrunk, ReinBackTrunk);
        }

        /// <summary>Calm halt (user, Dec 23: "Horse head still at weird angles", at a halt). The model's idle swings the
        /// head 70 to 75 degrees to each side and back every six seconds, looking about; under a rider, and against the
        /// neck straightening, that read as a head wrenched round at the poll. The calm idle keeps the idle's breathing,
        /// weight shifts, ears and tail, and draws the neck and head in to their average, which is straight ahead.</summary>
        static AnimationClip MakeCalmIdle(string model, AnimationClip idle)
        {
            bool NeckOrHead(string p)
            {
                // The path holds every bone from the root, so take the bone's own name.
                int k = p.LastIndexOf('/');
                string n = k >= 0 ? p.Substring(k + 1) : p;
                return n.Contains("Neck") || n.Contains("neck") || n.Contains("Head") || n.Contains("head") || n.Contains("spine.00") ||
                       n.Contains("Jaw") || n.Contains("jaw");
            }
            // The look-round also turns the chest and back (the first calm idle, which drew in only neck and head,
            // still turned the head 25 to 30 degrees at 4.6 s): everything above the legs is drawn in, except the
            // tail, mane and ears.
            bool Keep(string p)
            {
                int k = p.LastIndexOf('/');
                string n = k >= 0 ? p.Substring(k + 1) : p;
                return n.Contains("Tail") || n.Contains("tail") || n.Contains("Hair") || n.Contains("hair") || n.Contains("mane") ||
                       n.Contains("Ear") || n.Contains("ear") || n.Contains("Clavicle") || n.Contains("Thing") || n.Contains("Leg") ||
                       n.Contains("leg") || n.Contains("Hoof") || n.Contains("hoof") || n.Contains("scapula") || n.Contains("femur");
            }
            bool LegBelow(string p) => p.Contains("Clavicle") || p.Contains("Thing") || p.Contains("scapula") || p.Contains("femur");
            return Derive(idle, model + "_IdleCalm", false, p => NeckOrHead(p) ? 0.06f : Keep(p) || LegBelow(p) ? 1f : 0.12f, 1f);
        }

        /// <summary>Buck (B1332 second pass): the model's own Buck clip kicks out behind only a little (stills of check
        /// 51729927705). A horse let out kicks both hind legs well out and up, with the croup thrown up. The bigger buck
        /// takes each hind-leg bone's swing out from its average 1.8 times as far, and the pelvis and back 1.5 times; the
        /// forelegs, neck, head, tail and mane keep the clip's own motion.</summary>
        public const float BuckHindGain = 1.8f, BuckCroupGain = 1.5f;

        static AnimationClip MakeBigBuck(string model, AnimationClip buck)
        {
            float Gain(string p)
            {
                int k = p.LastIndexOf('/');
                string n = k >= 0 ? p.Substring(k + 1) : p;
                if (n.Contains("Thing") || n.Contains("Calf") || n.Contains("HorseLink") || n.Contains("Foot") || n.Contains("Toe_2") ||
                    n.Contains("thigh") || n.Contains("shin") || n.Contains("femur") || n.Contains("hind")) return BuckHindGain;
                if (n.Contains("Pelvis") || n.Contains("Spine_00") || n.Contains("Spine_01") || n.Contains("pelvis")) return BuckCroupGain;
                return 1f;
            }
            return Derive(buck, model + "_BuckBig", false, Gain, 1f);
        }

        /// <summary>A copy of a clip with each bone's turning drawn in toward its average by gainOf(path) (1 keeps it),
        /// positions by posGain, played backward when reverse.</summary>
        static AnimationClip Derive(AnimationClip trot, string clipName, bool reverse, System.Func<string, float> gainOf, float posGain)
        {
            if (trot == null) return null;
            string path = $"{Gen}/{clipName}.anim";
            var old = AssetDatabase.LoadAssetAtPath<AnimationClip>(path);
            if (old != null) AssetDatabase.DeleteAsset(path);

            var bindings = AnimationUtility.GetCurveBindings(trot);
            // Group rotation components by bone so they are drawn in as a whole quaternion.
            var rot = new Dictionary<string, EditorCurveBinding[]>();
            var other = new List<EditorCurveBinding>();
            foreach (var b in bindings)
            {
                int k = b.propertyName == "m_LocalRotation.x" ? 0 : b.propertyName == "m_LocalRotation.y" ? 1 :
                        b.propertyName == "m_LocalRotation.z" ? 2 : b.propertyName == "m_LocalRotation.w" ? 3 : -1;
                if (k < 0) { other.Add(b); continue; }
                if (!rot.TryGetValue(b.path, out var set)) rot[b.path] = set = new EditorCurveBinding[4];
                set[k] = b;
            }

            float len = Mathf.Max(0.1f, trot.length);
            float rate = trot.frameRate > 1f ? trot.frameRate : 30f;
            int frames = Mathf.Max(8, Mathf.RoundToInt(len * rate));
            var clip = new AnimationClip { name = clipName, frameRate = rate };

            foreach (var kv in rot)
            {
                var set = kv.Value;
                if (set[0].propertyName == null || set[1].propertyName == null || set[2].propertyName == null || set[3].propertyName == null)
                {
                    foreach (var b in set) if (b.propertyName != null) other.Add(b);
                    continue;
                }
                var c = new AnimationCurve[4];
                for (int i = 0; i < 4; i++) c[i] = AnimationUtility.GetEditorCurve(trot, set[i]);
                var q = new Quaternion[frames + 1];
                Vector4 sum = Vector4.zero;
                for (int f = 0; f <= frames; f++)
                {
                    float t = reverse ? len * (1f - f / (float)frames) : len * f / (float)frames;
                    var v = new Vector4(c[0].Evaluate(t), c[1].Evaluate(t), c[2].Evaluate(t), c[3].Evaluate(t));
                    if (f > 0 && Vector4.Dot(v, sum) < 0f) v = -v;
                    q[f] = new Quaternion(v.x, v.y, v.z, v.w).normalized;
                    sum += new Vector4(q[f].x, q[f].y, q[f].z, q[f].w);
                }
                sum.Normalize();
                var mean = new Quaternion(sum.x, sum.y, sum.z, sum.w);
                float gain = gainOf(kv.Key);
                var o = new[] { new AnimationCurve(), new AnimationCurve(), new AnimationCurve(), new AnimationCurve() };
                for (int f = 0; f <= frames; f++)
                {
                    var r = Quaternion.SlerpUnclamped(mean, q[f], gain);
                    float t = len * f / frames;
                    o[0].AddKey(t, r.x); o[1].AddKey(t, r.y); o[2].AddKey(t, r.z); o[3].AddKey(t, r.w);
                }
                for (int i = 0; i < 4; i++) AnimationUtility.SetEditorCurve(clip, set[i], o[i]);
            }
            foreach (var b in other)
            {
                var src = AnimationUtility.GetEditorCurve(trot, b);
                if (src == null) continue;
                bool pos = b.propertyName.StartsWith("m_LocalPosition");
                float mean = 0f;
                for (int f = 0; f <= frames; f++) mean += src.Evaluate(len * f / frames);
                mean /= frames + 1;
                var o = new AnimationCurve();
                for (int f = 0; f <= frames; f++)
                {
                    float v = src.Evaluate(reverse ? len * (1f - f / (float)frames) : len * f / (float)frames);
                    if (pos) v = Mathf.Lerp(mean, v, posGain);                        // a steadier back
                    o.AddKey(len * f / frames, v);
                }
                AnimationUtility.SetEditorCurve(clip, b, o);
            }
            var settings = AnimationUtility.GetAnimationClipSettings(clip);
            settings.loopTime = true;
            AnimationUtility.SetAnimationClipSettings(clip, settings);
            if (!AssetDatabase.IsValidFolder(Gen)) AssetDatabase.CreateFolder("Assets/Ranch", "Generated");
            AssetDatabase.CreateAsset(clip, path);
            Debug.Log($"[Ranch] {clipName}: {rot.Count} bones turned, {other.Count} other curves, {len:0.00} s");
            return clip;
        }
    }
}
