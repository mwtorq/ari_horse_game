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
        /// takes each hind-leg bone's swing out from its average 2.3 times as far, and the pelvis and back 1.7 times; the
        /// forelegs, neck, head, tail and mane keep the clip's own motion.</summary>
        public const float BuckHindGain = 2.3f, BuckCroupGain = 1.7f;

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
            var clip = Derive(buck, model + "_BuckBig", false, Gain, 1f);
            if (clip != null)
            {
                var s = AnimationUtility.GetAnimationClipSettings(clip);
                s.loopTime = false;
                AnimationUtility.SetAnimationClipSettings(clip, s);
                AddHindKick(model, clip);
            }
            return clip;
        }

        /// <summary>The kick itself (B1332, fourth pass): even drawn out 2.3 times, the model's Buck clip never takes
        /// the hind feet off the ground (stills of check 51738050246). A real buck plants the forefeet, drops the head,
        /// throws the croup up and kicks both hind legs out behind, nearly level. This lays that on top of the clip, in
        /// a bump around KickAt of the clip: the hindquarters pitch the croup up, the thighs swing back and the hocks open.
        /// Each turn is about the horse's own sideways axis, and its sign is picked by where it moves the hind toe
        /// (the hips up for the croup, the toe back for the legs), so it does not depend on how the bones' own axes lie.</summary>
        public const float KickAt = 0.58f, KickWidth = 0.17f, KickCroup = 16f, KickThigh = 56f, KickHock = 26f;
        /// <summary>How far the hips rise at the kick (m). Turning the back alone pitched it about its middle, so the
        /// hindquarters barely rose while the legs swung out behind and the horse looked to sit down at the kick (user,
        /// Dec 25 2026: the hips sink). The whole horse now tips forward over its planted front feet, so the croup goes
        /// up as in a real buck while the forefeet stay where they stand. Raised from 0.42 with a wider thigh swing and a
        /// straighter hock so the hind hooves reach about hip height at the top of the kick.</summary>
        public const float KickLift = 0.52f;
        /// <summary>How far the neck turns down at the kick (degrees): a bucking horse drops its head low as the croup
        /// goes up; the model's clip held the head high at the top of the kick.</summary>
        public const float KickNeck = 34f;
        /// <summary>The head goes down before the kick and comes up after it, so its bump is wider than the legs'.</summary>
        public const float NeckAt = 0.5f, NeckWidth = 0.32f;
        /// <summary>Both hind legs move as one pair through the buck (B1504): from PairIn to PairOut of the clip (with a
        /// tenth of the clip to blend in and out) the leg the clip lifts on its own, stepping forward under the belly
        /// before the kick, takes the mirror of the other leg's pose.</summary>
        public const float PairIn = 0.3f, PairOut = 0.72f, PairBlend = 0.1f;

        static void AddHindKick(string model, AnimationClip clip)
        {
            var src = AssetDatabase.LoadAssetAtPath<GameObject>($"{Art}/Models/{model}.fbx");
            if (src == null) return;
            var inst = (GameObject)Object.Instantiate(src);
            inst.hideFlags = HideFlags.HideAndDontSave;
            try
            {
                Transform root = inst.transform;
                Transform Find(string part)
                {
                    foreach (var t in root.GetComponentsInChildren<Transform>(true)) if (t.name.Contains(part)) return t;
                    return null;
                }
                // On the Paint rig the hind legs hang from the first back bone (the pelvis bone carries only the tail), so
                // the croup is thrown up by that bone and the next one turns back the other way to keep the forehand down.
                Transform pelvis = Find("Spine_00"), chest = Find("Spine_01"), head = Find("Head_00"), neck = Find("Neck_00");
                var thighs = new[] { Find("L_Thing"), Find("R_Thing") };
                var calves = new[] { Find("L_Calf"), Find("R_Calf") };
                var toes = new[] { Find("L_Toe_2"), Find("R_Toe_2") };
                var hands = new[] { Find("L_Hand"), Find("R_Hand") };
                Transform body = Find("BN_Root") ?? pelvis.parent;
                if (pelvis == null || chest == null || head == null || thighs[0] == null || thighs[1] == null || calves[0] == null || calves[1] == null ||
                    toes[0] == null || toes[1] == null) { Debug.LogWarning("[Ranch] buck kick: bones not found on " + model); return; }
                string PathOf(Transform t)
                {
                    string p = t.name;
                    for (var u = t.parent; u != null && u != root; u = u.parent) p = u.name + "/" + p;
                    return p;
                }
                bool lift = hands[0] != null && hands[1] != null && body != null && body != root;
                if (!lift) Debug.LogWarning("[Ranch] buck kick: no front feet or body bone on " + model + ", the croup is not lifted");
                var boneList = new List<Transform> { pelvis, chest, thighs[0], thighs[1], calves[0], calves[1] };
                if (lift) boneList.Add(body);
                if (neck != null) boneList.Add(neck);
                // Each hind leg from thigh to toe, and its bind pose (the model as imported, which stands square).
                List<Transform> Chain(Transform top, Transform end)
                {
                    var c = new List<Transform>();
                    for (var t = end; t != null; t = t.parent) { c.Insert(0, t); if (t == top) return c; }
                    return null;
                }
                var legs = new[] { Chain(thighs[0], toes[0]), Chain(thighs[1], toes[1]) };
                bool pair = legs[0] != null && legs[1] != null && legs[0].Count == legs[1].Count;
                if (!pair) Debug.LogWarning("[Ranch] buck kick: hind legs differ on " + model + ", they are not paired");
                var bind = new Quaternion[2][];
                Vector3 fwd0 = head.position - pelvis.position; fwd0.y = 0f;
                fwd0 = fwd0.sqrMagnitude > 1e-6f ? fwd0.normalized : Vector3.forward;
                Vector3 side0 = Vector3.Cross(Vector3.up, fwd0).normalized;
                if (pair)
                    for (int k = 0; k < 2; k++)
                    {
                        bind[k] = new Quaternion[legs[k].Count];
                        for (int i = 0; i < legs[k].Count; i++) bind[k][i] = legs[k][i].rotation;
                        foreach (var t in legs[k]) if (!boneList.Contains(t)) boneList.Add(t);
                    }
                // A rotation seen in a mirror across the horse's middle (the plane whose normal is n).
                Quaternion Mirror(Quaternion q, Vector3 n)
                {
                    Vector3 v = new Vector3(q.x, q.y, q.z);
                    v = 2f * Vector3.Dot(v, n) * n - v;
                    return new Quaternion(v.x, v.y, v.z, q.w);
                }
                var bones = boneList.ToArray();
                float headDrop = 0f;
                var moves = new AnimationCurve[3];
                for (int i = 0; i < 3; i++) moves[i] = new AnimationCurve();
                float peakHip = 0f;
                float len = clip.length, rate = clip.frameRate > 1f ? clip.frameRate : 30f;
                int frames = Mathf.Max(8, Mathf.RoundToInt(len * rate));
                var curves = new AnimationCurve[bones.Length, 4];
                for (int b = 0; b < bones.Length; b++) for (int i = 0; i < 4; i++) curves[b, i] = new AnimationCurve();

                // Turn bone t about the horse's sideways axis by deg, in the direction that moves the toe along want.
                Quaternion Turn(Transform t, Vector3 side, float deg, Transform toe, Vector3 want)
                {
                    if (Mathf.Abs(deg) < 0.01f) return Quaternion.identity;
                    Quaternion keep = t.rotation;
                    Vector3 before = toe.position;
                    var r = Quaternion.AngleAxis(deg, side);
                    t.rotation = r * keep;
                    float gain = Vector3.Dot(toe.position - before, want);
                    if (gain < 0f) { r = Quaternion.AngleAxis(-deg, side); t.rotation = r * keep; }
                    return r;
                }
                float peakLift = 0f;
                // The lowest point of each front leg (its hoof), and the ground under them: the lowest any front hoof
                // goes in the clip. Tipping the horse over its front fetlocks still lifted the hooves off the grass
                // at the top of the kick (B1502), so the body is set down again until the lower hoof is on the ground.
                float FrontFootY()
                {
                    float y = float.MaxValue;
                    foreach (var h in hands)
                        foreach (var t in h.GetComponentsInChildren<Transform>(true)) y = Mathf.Min(y, t.position.y);
                    return y;
                }
                float ground = float.MaxValue, peakFloat = 0f;
                float PairWeight(float t) =>
                    Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(PairIn - PairBlend, PairIn, t)) *
                    (1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(PairOut, PairOut + PairBlend, t)));
                int stepper = 0;
                if (pair)
                {
                    // The leg the clip lifts more while the pair is held is the one that is moved.
                    float lift0 = 0f, lift1 = 0f;
                    for (int f = 0; f <= frames; f++)
                    {
                        float wp = PairWeight(f / (float)frames);
                        if (wp <= 0f) continue;
                        clip.SampleAnimation(inst, len * f / frames);
                        lift0 += toes[0].position.y * wp; lift1 += toes[1].position.y * wp;
                    }
                    stepper = lift0 > lift1 ? 0 : 1;
                }
                if (lift)
                    for (int f = 0; f <= frames; f++)
                    {
                        clip.SampleAnimation(inst, len * f / frames);
                        ground = Mathf.Min(ground, FrontFootY());
                    }
                for (int f = 0; f <= frames; f++)
                {
                    float time = len * f / frames;
                    clip.SampleAnimation(inst, time);
                    float wpair = pair ? PairWeight(f / (float)frames) : 0f;
                    if (wpair > 0f)
                    {
                        Vector3 fw = head.position - pelvis.position; fw.y = 0f;
                        fw = fw.sqrMagnitude > 1e-6f ? fw.normalized : fwd0;
                        Quaternion yaw = Quaternion.FromToRotation(fwd0, fw), unyaw = Quaternion.Inverse(yaw);
                        int lead = 1 - stepper;
                        for (int i = 0; i < legs[stepper].Count; i++)
                        {
                            Quaternion mirrored = yaw * Mirror(unyaw * legs[lead][i].rotation, side0) *
                                              Quaternion.Inverse(Mirror(bind[lead][i], side0)) * bind[stepper][i];
                            legs[stepper][i].rotation = Quaternion.Slerp(legs[stepper][i].rotation, mirrored, wpair);
                        }
                    }
                    float u = (f / (float)frames - KickAt) / KickWidth;
                    float w = Mathf.Abs(u) >= 1f ? 0f : 0.5f + 0.5f * Mathf.Cos(u * Mathf.PI);
                    float un = (f / (float)frames - NeckAt) / NeckWidth;
                    float wn = Mathf.Abs(un) >= 1f ? 0f : 0.5f + 0.5f * Mathf.Cos(un * Mathf.PI);
                    if (w > 0f || wn > 0f)
                    {
                        Vector3 fwd = head.position - pelvis.position;
                        fwd.y = 0f;
                        fwd = fwd.sqrMagnitude > 1e-6f ? fwd.normalized : Vector3.forward;
                        Vector3 side = Vector3.Cross(Vector3.up, fwd).normalized;
                        float toeY = (toes[0].position.y + toes[1].position.y) * 0.5f;
                        var croup = Turn(pelvis, side, KickCroup * w, thighs[0], Vector3.up);   // the hips go up, not just the feet
                        chest.rotation = Quaternion.Inverse(croup) * chest.rotation;
                        for (int k = 0; k < 2; k++)
                        {
                            Turn(thighs[k], side, KickThigh * w, toes[k], -fwd);
                            Turn(calves[k], side, KickHock * w, toes[k], -fwd);
                        }
                        if (neck != null)
                        {
                            float hy = head.position.y;
                            Turn(neck, side, KickNeck * wn, head, Vector3.down);            // the head goes down
                            headDrop = Mathf.Max(headDrop, hy - head.position.y);
                        }
                        if (lift)
                        {
                            // Tip the whole horse forward over its front feet, so the hips rise by KickLift * w.
                            Vector3 pivot = (hands[0].position + hands[1].position) * 0.5f;
                            Vector3 hip0 = (thighs[0].position + thighs[1].position) * 0.5f;
                            float reach = Mathf.Abs(Vector3.Dot(hip0 - pivot, fwd));
                            if (reach > 0.2f)
                            {
                                float deg = Mathf.Asin(Mathf.Clamp(KickLift * w / reach, 0f, 0.7f)) * Mathf.Rad2Deg;
                                Vector3 keepPos = body.position; Quaternion keepRot = body.rotation;
                                body.RotateAround(pivot, side, deg);
                                float up = (thighs[0].position.y + thighs[1].position.y) * 0.5f - hip0.y;
                                if (up < 0f)
                                {
                                    body.SetPositionAndRotation(keepPos, keepRot);
                                    body.RotateAround(pivot, side, -deg);
                                    up = (thighs[0].position.y + thighs[1].position.y) * 0.5f - hip0.y;
                                }
                                peakHip = Mathf.Max(peakHip, up);
                            }
                            float off = FrontFootY() - ground;
                            peakFloat = Mathf.Max(peakFloat, off);
                            body.position -= Vector3.up * (off * w);
                        }
                        peakLift = Mathf.Max(peakLift, (toes[0].position.y + toes[1].position.y) * 0.5f - toeY);
                    }
                    if (lift)
                    {
                        var lp = body.localPosition;
                        moves[0].AddKey(time, lp.x); moves[1].AddKey(time, lp.y); moves[2].AddKey(time, lp.z);
                    }
                    for (int b = 0; b < bones.Length; b++)
                    {
                        var q = bones[b].localRotation;
                        if (f > 0)
                        {
                            var prev = new Quaternion(curves[b, 0].keys[f - 1].value, curves[b, 1].keys[f - 1].value, curves[b, 2].keys[f - 1].value, curves[b, 3].keys[f - 1].value);
                            if (Quaternion.Dot(prev, q) < 0f) q = new Quaternion(-q.x, -q.y, -q.z, -q.w);
                        }
                        curves[b, 0].AddKey(time, q.x); curves[b, 1].AddKey(time, q.y); curves[b, 2].AddKey(time, q.z); curves[b, 3].AddKey(time, q.w);
                    }
                }
                string[] comp = { "m_LocalRotation.x", "m_LocalRotation.y", "m_LocalRotation.z", "m_LocalRotation.w" };
                for (int b = 0; b < bones.Length; b++)
                {
                    string path = PathOf(bones[b]);
                    for (int i = 0; i < 4; i++)
                        AnimationUtility.SetEditorCurve(clip, EditorCurveBinding.FloatCurve(path, typeof(Transform), comp[i]), curves[b, i]);
                }
                if (lift)
                {
                    string bp = PathOf(body);
                    string[] pc = { "m_LocalPosition.x", "m_LocalPosition.y", "m_LocalPosition.z" };
                    for (int i = 0; i < 3; i++)
                        AnimationUtility.SetEditorCurve(clip, EditorCurveBinding.FloatCurve(bp, typeof(Transform), pc[i]), moves[i]);
                }
                EditorUtility.SetDirty(clip);
                AssetDatabase.SaveAssets();
                Debug.Log($"[Ranch] buck kick on {clip.name}: hind toes lifted up to {peakLift:0.00} m, hips up to {peakHip:0.00} m, head down {headDrop:0.00} m, front hooves set down {peakFloat:0.00} m, hind legs paired {(pair ? (stepper == 0 ? "L to R" : "R to L") : "no")}, at {KickAt:0.00} of {len:0.00} s");
            }
            finally { Object.DestroyImmediate(inst); }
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
