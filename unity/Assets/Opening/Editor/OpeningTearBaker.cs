using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace Opening.EditorTools
{
    /// <summary>
    /// Bakes where tears run on each rider model's face (B693) into Resources/OpeningGen/Tears_&lt;avatar&gt;.asset
    /// (OpeningTearData), because the rider's meshes can't be read in a built game. For each rider prefab it
    /// poses the crying face, finds the two eyes, and from each lower lid walks down the cheek, dropping every
    /// sample onto the skin with a ray from in front. Points and normals are kept in the head bone's space.
    /// </summary>
    public static class OpeningTearBaker
    {
        const string Gen = "Assets/Opening/Resources/OpeningGen";

        public static void Bake()
        {
            var wet = WetMaterial();
            foreach (var model in new[] { "Rider_F", "Rider_M", "Rider" })
            {
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{People.EditorTools.PeopleBuilder.PrefabDir}/{model}.prefab");
                if (prefab == null) continue;
                var go = UnityEngine.Object.Instantiate(prefab);
                try { BakeOne(go, model, wet); }
                catch (Exception e) { Debug.LogWarning($"[Opening] tears for {model} not baked: {e}"); }
                finally { UnityEngine.Object.DestroyImmediate(go); }
            }
            AssetDatabase.SaveAssets();
        }

        /// <summary>Wet skin: a little darker and very shiny, see-through (URP Lit, keeps its highlights).</summary>
        static Material WetMaterial()
        {
            string path = Gen + "/Tear_Wet.mat";
            var m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "Tear_Wet" };
            m.SetFloat("_Surface", 1f); m.SetFloat("_Blend", 0f);
            m.SetFloat("_BlendModePreserveSpecular", 1f);
            m.SetFloat("_SrcBlend", (float)UnityEngine.Rendering.BlendMode.One);
            m.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
            m.SetFloat("_SrcBlendAlpha", (float)UnityEngine.Rendering.BlendMode.One);
            m.SetFloat("_DstBlendAlpha", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
            m.SetFloat("_ZWrite", 0f); m.SetFloat("_Cull", 0f);
            m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT"); m.EnableKeyword("_ALPHAPREMULTIPLY_ON");
            m.SetOverrideTag("RenderType", "Transparent");
            m.renderQueue = 3000;
            m.SetColor("_BaseColor", new Color(0.92f, 0.84f, 0.80f, 0.15f));   // a light wet streak; the shine and a faint glint do the rest
            m.EnableKeyword("_EMISSION"); m.SetColor("_EmissionColor", new Color(0.075f, 0.066f, 0.06f));   // at 0.11 the streak read milky white in the stills (build 3712)
            m.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
            m.SetFloat("_Smoothness", 0.96f); m.SetFloat("_Metallic", 0f);
            AssetDatabase.DeleteAsset(path);
            AssetDatabase.CreateAsset(m, path);
            return m;
        }

        static void BakeOne(GameObject go, string model, Material wet)
        {
            var anim = go.GetComponentInChildren<Animator>(true);
            var head = anim != null && anim.isHuman ? anim.GetBoneTransform(HumanBodyBones.Head) : null;
            if (head == null || anim.avatar == null) { Debug.LogWarning($"[Opening] {model}: no head bone, no tears"); return; }
            Vector3 F = go.transform.forward, U = Vector3.up, R = go.transform.right;

            // The crying face, as OpeningFace sets it.
            var weights = new Dictionary<string, float> { { "Face_Cry", 42f }, { "Face_Sad", 22f }, { "Face_BrowsUp", 42f }, { "Face_EyesClosed", 34f } };
            var verts = new List<Vector3>(); var tris = new List<int>();
            Vector3[] eyeVerts = null;
            foreach (var smr in go.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                var sm = smr.sharedMesh;
                if (sm == null) continue;
                bool isEyes = smr.name == "Eyes";
                bool skin = !isEyes && sm.GetBlendShapeIndex("Face_Cry") >= 0 && smr.name.IndexOf("Eyebrow", StringComparison.OrdinalIgnoreCase) < 0
                            && smr.name.IndexOf("Eyelash", StringComparison.OrdinalIgnoreCase) < 0;
                if (!isEyes && !skin) continue;
                foreach (var kv in weights) { int i = sm.GetBlendShapeIndex(kv.Key); if (i >= 0) smr.SetBlendShapeWeight(i, kv.Value); }
                var baked = new Mesh();
                smr.BakeMesh(baked, true);
                var world = baked.vertices;
                for (int i = 0; i < world.Length; i++) world[i] = smr.transform.TransformPoint(world[i]);
                if (isEyes) eyeVerts = world;
                else
                {
                    int b0 = verts.Count;
                    verts.AddRange(world);
                    foreach (int t in baked.triangles) tris.Add(b0 + t);
                }
                UnityEngine.Object.DestroyImmediate(baked);
            }
            if (eyeVerts == null || eyeVerts.Length == 0 || tris.Count == 0) { Debug.LogWarning($"[Opening] {model}: no Eyes mesh or face skin, no tears"); return; }

            // The two eyes: the Eyes mesh split down the middle.
            float mid = 0f; foreach (var v in eyeVerts) mid += Vector3.Dot(v - head.position, R); mid /= eyeVerts.Length;
            var data = ScriptableObject.CreateInstance<OpeningTearData>();
            data.wet = wet;
            for (int side = 0; side < 2; side++)
            {
                float sgn = side == 0 ? -1f : 1f;
                Vector3 c = Vector3.zero; int cnt = 0; float lo = float.MaxValue, hi = float.MinValue;
                foreach (var v in eyeVerts)
                {
                    if ((Vector3.Dot(v - head.position, R) - mid) * sgn <= 0f) continue;
                    c += v; cnt++;
                    float y = Vector3.Dot(v, U); lo = Mathf.Min(lo, y); hi = Mathf.Max(hi, y);
                }
                if (cnt == 0) continue;
                c /= cnt;
                float r = Mathf.Clamp((hi - lo) * 0.5f, 0.008f, 0.016f);

                // Only the triangles near this cheek.
                var near = new List<int>();
                for (int t = 0; t < tris.Count; t += 3)
                {
                    Vector3 a = verts[tris[t]];
                    if ((a - c).sqrMagnitude < 0.13f * 0.13f) { near.Add(tris[t]); near.Add(tris[t + 1]); near.Add(tris[t + 2]); }
                }
                // From the lower lid (a third of the way in from the middle of the eye toward the nose), down the
                // cheek beside the nose and out a little, to near the jaw.
                var pts = new List<Vector3>(); var nrm = new List<Vector3>();
                Vector3 start = c - R * (sgn * r * 0.2f) - U * (r * 0.62f);
                const int N = 40; const float Len = 0.075f;
                for (int k = 0; k <= N; k++)
                {
                    float u = k / (float)N;
                    Vector3 q = start - U * (Len * u) + R * (sgn * (0.007f * u * u + 0.0012f * Mathf.Sin(u * 9f)));
                    if (!Hit(q + F * 0.12f, -F, verts, near, out var hp, out var hn)) { if (pts.Count > 0) break; else continue; }
                    if (Vector3.Dot(hn, F) < 0f) hn = -hn;
                    pts.Add(head.InverseTransformPoint(hp));
                    nrm.Add(head.InverseTransformDirection(hn).normalized);
                }
                Debug.Log($"[Opening] tears {model} {(side == 0 ? "left" : "right")}: eye at {c}, radius {r * 1000f:0.0} mm, {pts.Count} points on the cheek");
                if (side == 0) { data.leftPoints = pts.ToArray(); data.leftNormals = nrm.ToArray(); }
                else { data.rightPoints = pts.ToArray(); data.rightNormals = nrm.ToArray(); }
            }
            string path = $"{Gen}/Tears_{anim.avatar.name}.asset";
            AssetDatabase.DeleteAsset(path);
            AssetDatabase.CreateAsset(data, path);
            Debug.Log($"[Opening] tear tracks saved: {path}");
        }

        /// <summary>The first skin triangle a ray meets (Möller–Trumbore), with its normal.</summary>
        static bool Hit(Vector3 o, Vector3 d, List<Vector3> v, List<int> t, out Vector3 point, out Vector3 normal)
        {
            float best = float.MaxValue; point = normal = Vector3.zero;
            for (int i = 0; i < t.Count; i += 3)
            {
                Vector3 a = v[t[i]], e1 = v[t[i + 1]] - a, e2 = v[t[i + 2]] - a;
                Vector3 pv = Vector3.Cross(d, e2);
                float det = Vector3.Dot(e1, pv);
                if (Mathf.Abs(det) < 1e-12f) continue;
                float inv = 1f / det;
                Vector3 tv = o - a;
                float uu = Vector3.Dot(tv, pv) * inv; if (uu < 0f || uu > 1f) continue;
                Vector3 qv = Vector3.Cross(tv, e1);
                float vv = Vector3.Dot(d, qv) * inv; if (vv < 0f || uu + vv > 1f) continue;
                float dist = Vector3.Dot(e2, qv) * inv;
                if (dist > 1e-5f && dist < best) { best = dist; point = o + d * dist; normal = Vector3.Cross(e1, e2).normalized; }
            }
            return best < float.MaxValue;
        }
    }
}
