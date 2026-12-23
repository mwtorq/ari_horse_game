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
            if (trot == null) return null;
            string path = $"{Gen}/{model}_ReinBack.anim";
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
            var clip = new AnimationClip { name = model + "_ReinBack", frameRate = rate };
            bool Leg(string p) => p.Contains("Clavicle") || p.Contains("Thing") || p.Contains("scapula") || p.Contains("femur") ||
                                  p.Contains("Leg") || p.Contains("leg") || p.Contains("Hoof") || p.Contains("hoof") ||
                                  p.Contains("Foot") || p.Contains("foot") || p.Contains("Arm") || p.Contains("Hand");
            bool Sway(string p) => p.Contains("Hair") || p.Contains("Tail") || p.Contains("tail") || p.Contains("mane") || p.Contains("hair");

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
                    float t = len * (1f - f / (float)frames);                        // backward
                    var v = new Vector4(c[0].Evaluate(t), c[1].Evaluate(t), c[2].Evaluate(t), c[3].Evaluate(t));
                    if (f > 0 && Vector4.Dot(v, sum) < 0f) v = -v;
                    q[f] = new Quaternion(v.x, v.y, v.z, v.w).normalized;
                    sum += new Vector4(q[f].x, q[f].y, q[f].z, q[f].w);
                }
                sum.Normalize();
                var mean = new Quaternion(sum.x, sum.y, sum.z, sum.w);
                float gain = Sway(kv.Key) ? 1f : Leg(kv.Key) ? ReinBackGain : ReinBackTrunk;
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
                    float v = src.Evaluate(len * (1f - f / (float)frames));
                    if (pos) v = Mathf.Lerp(mean, v, ReinBackTrunk);                  // a steadier back, no bounce
                    o.AddKey(len * f / frames, v);
                }
                AnimationUtility.SetEditorCurve(clip, b, o);
            }
            var settings = AnimationUtility.GetAnimationClipSettings(clip);
            settings.loopTime = true;
            AnimationUtility.SetAnimationClipSettings(clip, settings);
            if (!AssetDatabase.IsValidFolder(Gen)) AssetDatabase.CreateFolder("Assets/Ranch", "Generated");
            AssetDatabase.CreateAsset(clip, path);
            Debug.Log($"[Ranch] rein back for {model}: {rot.Count} bones turned, {other.Count} other curves, {len:0.00} s");
            return clip;
        }
    }
}
