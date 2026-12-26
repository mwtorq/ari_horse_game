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
        /// played as a copy whose whole body is raised by what its four hooves are under the ground on average, each
        /// at its lowest; RanchHoofIK takes up the few centimeters left between the front and the hind feet.</summary>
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
                var hooves = new List<(Transform t, float sole)>();
                foreach (var t in inst.GetComponentsInChildren<Transform>(true))
                    if (RanchHoofIK.IsHoof(t, out _, out float sole)) hooves.Add((t, sole));
                if (hooves.Count != 4) { Debug.LogWarning($"[Ranch] clip on the ground: {model} has {hooves.Count} hooves, {name} left as it is"); return source; }
                // The body: the lowest bone all four legs hang from.
                Transform body = hooves[0].t;
                while (body != null && !hooves.TrueForAll(h => h.t.IsChildOf(body))) body = body.parent;
                if (body == null || body == inst.transform) { Debug.LogWarning($"[Ranch] clip on the ground: {model} has no one bone over its legs, {name} left as it is"); return source; }

                float len = Mathf.Max(0.05f, source.length), rate = source.frameRate > 1f ? source.frameRate : 30f;
                int frames = Mathf.Max(8, Mathf.RoundToInt(len * rate));
                var low = new[] { float.MaxValue, float.MaxValue, float.MaxValue, float.MaxValue };
                for (int f = 0; f <= frames; f++)
                {
                    source.SampleAnimation(inst, len * f / frames);
                    for (int i = 0; i < 4; i++) low[i] = Mathf.Min(low[i], hooves[i].t.position.y - hooves[i].sole);
                }
                float up = -(low[0] + low[1] + low[2] + low[3]) / 4f;
                string soles = $"{low[0]:0.000}, {low[1]:0.000}, {low[2]:0.000}, {low[3]:0.000}";
                if (up < 0.005f || up > 0.25f) { Debug.Log($"[Ranch] clip on the ground: {key} soles at {soles} m, left as it is"); return source; }

                var clip = Object.Instantiate(source);
                var move = new[] { new AnimationCurve(), new AnimationCurve(), new AnimationCurve() };
                for (int f = 0; f <= frames; f++)
                {
                    float time = len * f / frames;
                    source.SampleAnimation(inst, time);
                    body.position += Vector3.up * up;
                    Vector3 p = body.localPosition;
                    for (int i = 0; i < 3; i++) move[i].AddKey(time, p[i]);
                }
                string path = body.name;
                for (var u = body.parent; u != null && u != inst.transform; u = u.parent) path = u.name + "/" + path;
                string[] axes = { "m_LocalPosition.x", "m_LocalPosition.y", "m_LocalPosition.z" };
                for (int i = 0; i < 3; i++)
                    AnimationUtility.SetEditorCurve(clip, EditorCurveBinding.FloatCurve(path, typeof(Transform), axes[i]), move[i]);
                // One folder a model, so the clip keeps its own name ("Walk"), which the horse and the stills look it up by.
                string folder = $"{Gen}/{model}_Clips", file = $"{folder}/{name}.anim";
                if (!AssetDatabase.IsValidFolder(Gen)) AssetDatabase.CreateFolder("Assets/Ranch", "Generated");
                if (!AssetDatabase.IsValidFolder(folder)) AssetDatabase.CreateFolder(Gen, model + "_Clips");
                clip.name = name;
                if (AssetDatabase.LoadAssetAtPath<AnimationClip>(file) != null) AssetDatabase.DeleteAsset(file);
                AssetDatabase.CreateAsset(clip, file);
                GroundedClips[key] = clip;
                GroundedLifts[key] = up;
                Debug.Log($"[Ranch] clip on the ground: {key} soles at {soles} m, body {body.name} raised {up:0.000} m");
                return clip;
            }
            finally { Object.DestroyImmediate(inst); }
        }
    }
}
