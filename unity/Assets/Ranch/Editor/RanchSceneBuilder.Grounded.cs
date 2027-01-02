using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    public static partial class RanchSceneBuilder
    {
        /// <summary>Hooves on the ground (B1434, "Nothing floats, sinks or clips"). The Paint's clips pose it lower than
        /// the model itself stands: at a halt its front soles are 5 cm and its hind soles 12 cm under the ground, and
        /// about the same at a canter or grazing (measured in the clips; stills of build 2899). Every horse clip is
        /// played as a copy whose whole body is raised and tipped a little (2 to 3 degrees at a halt), so that the front
        /// pair and the hind pair both touch the ground at their lowest. Raising alone left the front feet 2 to 6 cm
        /// in the air (build 2934), because their straight legs cannot reach down.</summary>
        static readonly Dictionary<string, AnimationClip> GroundedClips = new Dictionary<string, AnimationClip>();
        static readonly Dictionary<string, float> GroundedLifts = new Dictionary<string, float>();

        /// <summary>How far a model's clip was raised (m): the saddle's seat goes up by as much at a halt.</summary>
        static float GroundedLift(string model, string name)
        {
            HorseClip(model, name);
            return GroundedLifts.TryGetValue(model + "/" + name, out float up) ? up : 0f;
        }

        static AnimationClip Grounded(string model, string name, AnimationClip source)
        {
            if (source == null) return null;
            string key = model + "/" + name;
            if (GroundedClips.TryGetValue(key, out var made) && made != null) return made;
            GroundedClips[key] = source;
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{Art}/Models/{model}.fbx");
            if (prefab == null) return source;
            var inst = Object.Instantiate(prefab);
            inst.hideFlags = HideFlags.HideAndDontSave;
            try
            {
                inst.transform.SetPositionAndRotation(Vector3.zero, Quaternion.identity);
                var hooves = new List<(Transform t, float sole, bool front)>();
                foreach (var t in inst.GetComponentsInChildren<Transform>(true))
                    if (RanchHoofIK.IsHoof(t, out bool fore, out float sole)) hooves.Add((t, sole, fore));
                if (hooves.Count != 4) { Debug.LogWarning($"[Ranch] clip on the ground: {model} has {hooves.Count} hooves, {name} left as it is"); return source; }
                // The body: the lowest bone all four legs hang from.
                Transform body = hooves[0].t;
                while (body != null && !hooves.TrueForAll(h => h.t.IsChildOf(body))) body = body.parent;
                if (body == null || body == inst.transform) { Debug.LogWarning($"[Ranch] clip on the ground: {model} has no one bone over its legs, {name} left as it is"); return source; }

                float len = Mathf.Max(0.05f, source.length), rate = source.frameRate > 1f ? source.frameRate : 30f;
                int frames = Mathf.Max(8, Mathf.RoundToInt(len * rate));
                // The two pairs' lowest soles over the clip, with the body raised and tipped (degrees, nose down) this much.
                // It tips about the middle of its feet, so tipping moves the pairs up and down but not the horse along.
                Vector3 mid = Vector3.zero;
                float foreZ = 0f, hindZ = 0f;
                foreach (var h in hooves)
                {
                    mid += h.t.position / 4f;
                    if (h.front) foreZ += h.t.position.z / 2f; else hindZ += h.t.position.z / 2f;
                }
                float stance = foreZ - hindZ;
                Vector3 restAt = body.localPosition;
                Quaternion restTurn = body.localRotation;
                void Sample(float time)
                {
                    body.localPosition = restAt;              // so a clip that does not key the body never adds up
                    body.localRotation = restTurn;
                    source.SampleAnimation(inst, time);
                }
                void Set(float up, float tip)
                {
                    body.RotateAround(mid, Vector3.right, tip);
                    body.position += Vector3.up * up;
                }
                void Lows(float up, float tip, out float fore, out float hind)
                {
                    float f1 = float.MaxValue, f2 = float.MaxValue, h1 = float.MaxValue, h2 = float.MaxValue;
                    for (int f = 0; f <= frames; f++)
                    {
                        Sample(len * f / frames);
                        Set(up, tip);
                        bool firstF = true, firstH = true;
                        foreach (var h in hooves)
                        {
                            float y = h.t.position.y - h.sole;
                            if (h.front) { if (firstF) f1 = Mathf.Min(f1, y); else f2 = Mathf.Min(f2, y); firstF = false; }
                            else { if (firstH) h1 = Mathf.Min(h1, y); else h2 = Mathf.Min(h2, y); firstH = false; }
                        }
                    }
                    fore = (f1 + f2) / 2f;
                    hind = (h1 + h2) / 2f;
                }
                Lows(0f, 0f, out float fore0, out float hind0);
                float lift = -(fore0 + hind0) / 2f, lean = 0f;
                string soles = $"front {fore0:0.000}, hind {hind0:0.000}";
                if (lift < 0.005f || lift > 0.25f || Mathf.Abs(stance) < 0.4f) { Debug.Log($"[Ranch] clip on the ground: {key} soles at {soles} m, left as it is"); return source; }
                // Two or three rounds settle it: the hind pair goes up by more than the front pair.
                float fore1 = fore0 + lift, hind1 = hind0 + lift;
                for (int round = 0; round < 4; round++)
                {
                    lean = Mathf.Clamp(lean + Mathf.Atan2(fore1 - hind1, stance) * Mathf.Rad2Deg, -4f, 4f);
                    Lows(lift, lean, out fore1, out hind1);
                    lift -= (fore1 + hind1) / 2f;
                    Lows(lift, lean, out fore1, out hind1);
                }

                var clip = Object.Instantiate(source);
                var move = new[] { new AnimationCurve(), new AnimationCurve(), new AnimationCurve() };
                var turn = new[] { new AnimationCurve(), new AnimationCurve(), new AnimationCurve(), new AnimationCurve() };
                Quaternion before = Quaternion.identity;
                for (int f = 0; f <= frames; f++)
                {
                    float time = len * f / frames;
                    Sample(time);
                    Set(lift, lean);
                    Vector3 p = body.localPosition;
                    Quaternion q = body.localRotation;
                    // The same turn has two quaternions; keep to the one near the last key, or the clip spins between them.
                    if (f > 0 && Quaternion.Dot(before, q) < 0f) q = new Quaternion(-q.x, -q.y, -q.z, -q.w);
                    before = q;
                    for (int i = 0; i < 3; i++) move[i].AddKey(time, p[i]);
                    for (int i = 0; i < 4; i++) turn[i].AddKey(time, q[i]);
                }
                string path = body.name;
                for (var u = body.parent; u != null && u != inst.transform; u = u.parent) path = u.name + "/" + path;
                string[] axes = { "m_LocalPosition.x", "m_LocalPosition.y", "m_LocalPosition.z" };
                for (int i = 0; i < 3; i++)
                    AnimationUtility.SetEditorCurve(clip, EditorCurveBinding.FloatCurve(path, typeof(Transform), axes[i]), move[i]);
                string[] turns = { "m_LocalRotation.x", "m_LocalRotation.y", "m_LocalRotation.z", "m_LocalRotation.w" };
                for (int i = 0; i < 4; i++)
                    AnimationUtility.SetEditorCurve(clip, EditorCurveBinding.FloatCurve(path, typeof(Transform), turns[i]), turn[i]);
                CloseStride(key, name, clip, hooves.ConvertAll(h => h.t), len, rate, Sample);
                // One folder a model, so the clip keeps its own name ("Walk"), which the horse and the stills look it up by.
                string folder = $"{Gen}/{model}_Clips", file = $"{folder}/{name}.anim";
                if (!AssetDatabase.IsValidFolder(Gen)) AssetDatabase.CreateFolder("Assets/Ranch", "Generated");
                if (!AssetDatabase.IsValidFolder(folder)) AssetDatabase.CreateFolder(Gen, model + "_Clips");
                clip.name = name;
                if (AssetDatabase.LoadAssetAtPath<AnimationClip>(file) != null) AssetDatabase.DeleteAsset(file);
                AssetDatabase.CreateAsset(clip, file);
                GroundedClips[key] = clip;
                GroundedLifts[key] = lift;
                Debug.Log($"[Ranch] clip on the ground: {key} soles at {soles} m, body {body.name} raised {lift:0.000} m and tipped {lean:0.0} degrees: front {fore1:0.000}, hind {hind1:0.000} m");
                return clip;
            }
            finally { Object.DestroyImmediate(inst); }
        }

        /// <summary>The model's Gallop ends one frame before its stride does: the last frame and the first lie a whole
        /// step apart (hooves 7 to 22 cm), so played round and round the legs jumped once a stride. A gait whose ends
        /// lie a step apart gets its first pose again one frame after the last. Walk, Trot and Canter close already.</summary>
        static void CloseStride(string key, string name, AnimationClip clip, List<Transform> hooves, float len, float rate, System.Action<float> sample)
        {
            if (name != "Walk" && name != "Trot" && name != "Canter" && name != "Gallop") return;
            Vector3[] At(float time) { sample(time); return hooves.ConvertAll(h => h.position).ToArray(); }
            Vector3[] first = At(0f), last = At(len), near = At(len - 1f / rate);
            float gap = 0f, step = 0f;
            for (int i = 0; i < first.Length; i++)
            {
                gap += Vector3.Distance(first[i], last[i]) / first.Length;
                step += Vector3.Distance(last[i], near[i]) / first.Length;
            }
            if (gap < 0.03f || gap > step * 2.5f)
            {
                Debug.Log($"[Ranch] stride: {key} first and last pose {gap:0.000} m apart (a frame's step is {step:0.000}), left as it is");
                return;
            }
            float end = len + 1f / rate;
            var turns = new Dictionary<string, float>();                  // which bones come round on the other sign of their turn
            var curves = new List<(EditorCurveBinding at, AnimationCurve c)>();
            foreach (var at in AnimationUtility.GetCurveBindings(clip))
            {
                var c = AnimationUtility.GetEditorCurve(clip, at);
                if (c == null || c.length == 0) continue;
                curves.Add((at, c));
                if (!at.propertyName.StartsWith("m_LocalRotation")) continue;
                turns.TryGetValue(at.path, out float dot);
                turns[at.path] = dot + c.Evaluate(0f) * c.Evaluate(len);
            }
            foreach (var (at, c) in curves)
            {
                float sign = at.propertyName.StartsWith("m_LocalRotation") && turns[at.path] < 0f ? -1f : 1f;
                float start = c.Evaluate(0f) * sign, before = c.Evaluate(len), slope = (start - before) * rate;
                float away = (c.Evaluate(1f / rate) - c.Evaluate(0f)) * rate * sign, into = (before - c.Evaluate(len - 1f / rate)) * rate;
                if (c.keys[c.length - 1].time < len - 0.25f / rate) c.AddKey(new Keyframe(len, before, into, into));
                // The speed at each join is the middle of the steps on its two sides, so no joint stops or snaps there.
                var tail = c.keys[c.length - 1];
                tail.outTangent = (into + slope) / 2f;
                c.MoveKey(c.length - 1, tail);
                c.AddKey(new Keyframe(end, start, (slope + away) / 2f, (slope + away) / 2f));
                AnimationUtility.SetEditorCurve(clip, at, c);
            }
            var s = AnimationUtility.GetAnimationClipSettings(clip);
            s.stopTime = end;
            s.loopTime = true;
            AnimationUtility.SetAnimationClipSettings(clip, s);
            Debug.Log($"[Ranch] stride: {key} first and last pose lay {gap:0.000} m apart (a frame's step is {step:0.000}); first pose added again, {clip.length:0.000} s");
        }
    }
}
