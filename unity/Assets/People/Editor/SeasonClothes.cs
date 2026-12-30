using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace People.EditorTools
{
    /// <summary>
    /// Fall jackets, winter coats and long pants for the townsfolk (B1914). Tools/people/make_season_wear.py cuts a garment for
    /// each body (Data/season_wear.bytes: points in the figure's rest pose, x across, y toward the back, z up, with the bones they
    /// hang from); here each becomes a skinned mesh on the body's own bones, kept in a Resources folder so that People.SeasonWear
    /// loads it only in its season, near the camera. The cloths (Art/Textures/Wear_*) come from Tools/people/make_season_cloth.py.
    /// </summary>
    public static partial class RiderClothes
    {
        class Garment
        {
            public string[] bones;
            public Vector3[] rest, at, up;
            public Vector2[] uv;
            public byte[] bone, weight;
            public int[] tris;
        }

        static Dictionary<string, Garment> wear;

        static string Str(BinaryReader r) => System.Text.Encoding.UTF8.GetString(r.ReadBytes(r.ReadByte()));

        static void ReadWear(string path)
        {
            wear = new Dictionary<string, Garment>();
            if (!File.Exists(path)) { Debug.LogWarning("[People] season wear: no " + path); return; }
            using (var r = new BinaryReader(File.OpenRead(path)))
            {
                int count = r.ReadUInt16();
                for (int g = 0; g < count; g++)
                {
                    string model = Str(r), kind = Str(r);
                    var w = new Garment();
                    int nb = r.ReadByte();
                    w.bones = new string[nb];
                    w.rest = new Vector3[nb];
                    for (int i = 0; i < nb; i++) { w.bones[i] = Str(r); w.rest[i] = new Vector3(r.ReadSingle(), r.ReadSingle(), r.ReadSingle()); }
                    int nv = r.ReadUInt16(), nt = r.ReadUInt16();
                    w.at = new Vector3[nv]; w.up = new Vector3[nv]; w.uv = new Vector2[nv];
                    for (int i = 0; i < nv; i++) w.at[i] = new Vector3(r.ReadInt16(), r.ReadInt16(), r.ReadInt16()) / 10000f;
                    for (int i = 0; i < nv; i++) w.up[i] = new Vector3(r.ReadSByte(), r.ReadSByte(), r.ReadSByte()) / 127f;
                    for (int i = 0; i < nv; i++) w.uv[i] = new Vector2(r.ReadInt16(), r.ReadInt16()) / 8192f;
                    w.bone = r.ReadBytes(nv * 4);
                    w.weight = r.ReadBytes(nv * 4);
                    w.tris = new int[nt * 3];
                    for (int i = 0; i < nt * 3; i++) w.tris[i] = r.ReadUInt16();
                    wear[model + "/" + kind] = w;
                }
            }
        }

        /// <summary>Makes this body's garments and puts People.SeasonWear on it. Called for every townsperson and passer-by.</summary>
        public static void Seasonal(GameObject go, string model, string folder, string art)
        {
            try
            {
                if (wear == null) ReadWear(art + "/../Data/season_wear.bytes");
                string res = folder + "/Resources/SeasonWear";
                if (!AssetDatabase.IsValidFolder(folder + "/Resources")) AssetDatabase.CreateFolder(folder, "Resources");
                if (!AssetDatabase.IsValidFolder(res)) AssetDatabase.CreateFolder(folder + "/Resources", "SeasonWear");
                if (!File.Exists(res + "/Work_0.mat")) Cloths(res, art);
                var smrs = go.GetComponentsInChildren<SkinnedMeshRenderer>(true);
                var name = model.StartsWith("RB_") ? smrs.OrderByDescending(r => r.sharedMesh != null ? r.sharedMesh.vertexCount : 0).Select(r => r.name).FirstOrDefault()
                                                   : smrs.Select(r => r.name).FirstOrDefault(n => n.EndsWith("_Body"));
                var body = name == null ? null : Load(go, name);
                if (body == null) return;
                var sw = go.AddComponent<People.SeasonWear>();
                sw.body = body.smr;
                sw.model = model;
                foreach (var kind in new[] { "jacket", "coat", "pants" })
                {
                    if (!wear.TryGetValue(model + "/" + kind, out var w)) continue;
                    string file = $"{res}/{model}_{kind}.asset";
                    if (!File.Exists(file) && !Cut(w, body, model, kind, file)) continue;
                    if (kind == "jacket") sw.jacket = true; else if (kind == "coat") sw.coat = true; else sw.pants = true;
                }
                if (!sw.jacket && !sw.coat && !sw.pants) UnityEngine.Object.DestroyImmediate(sw);
            }
            catch (Exception e) { Debug.LogError($"[People] season wear FAIL on {go.name}: {e}"); }
        }

        static bool flipSaid;

        static bool Cut(Garment w, Part body, string model, string kind, string file)
        {
            var bones = body.smr.bones;
            var poses = body.mesh.bindposes;
            var index = new int[w.bones.Length];
            // Unity's importer mirrors a model against the frame the garment was cut in (left and right swap; build 3635
            // failed every garment by about a meter, the width between the hands). Find the mirroring by the bones themselves.
            var signs = new[] { new Vector3(1, 1, 1), new Vector3(-1, 1, 1), new Vector3(1, -1, 1), new Vector3(-1, -1, 1) };
            var offs = new float[signs.Length];
            for (int i = 0; i < w.bones.Length; i++)
            {
                index[i] = Array.FindIndex(bones, b => b != null && b.name.Equals(w.bones[i], StringComparison.OrdinalIgnoreCase));
                if (index[i] < 0) { Debug.LogError($"[People] season wear FAIL: {model} {kind} hangs from {w.bones[i]}, which the body has not"); return false; }
                // Where the body's own mesh holds this bone at rest, against where the garment was cut around it.
                Vector3 q = body.toRest.MultiplyPoint3x4(poses[index[i]].inverse.MultiplyPoint3x4(Vector3.zero));
                for (int s = 0; s < signs.Length; s++) offs[s] = Mathf.Max(offs[s], Vector3.Distance(new Vector3(q.x, -q.z, q.y), Vector3.Scale(signs[s], w.rest[i])));
            }
            int best = Array.IndexOf(offs, offs.Min());
            float off = offs[best];
            Vector3 flip = signs[best];
            if (!flipSaid) { flipSaid = true; Debug.Log($"[People] season wear: cut frame to model frame is ({flip.x:F0}, {flip.y:F0}, {flip.z:F0}), bones within {off * 100f:F1} cm on {model}"); }
            if (off > 0.03f) { Debug.LogError($"[People] season wear FAIL: {model} {kind} was cut {off * 100f:F0} cm away from the body's bones"); return false; }

            var m = new Mesh { name = $"{model}_{kind}" };
            var at = w.at.Select(v => body.Back(Vector3.Scale(flip, v))).ToArray();
            var up = w.up.Select(v => body.BackDir(Vector3.Scale(flip, v))).ToArray();
            m.vertices = at;
            m.normals = up;
            m.uv = w.uv;
            // Front faces as the normals say, whichever way the model's importer mirrored it.
            double facing = 0;
            for (int t = 0; t < w.tris.Length; t += 3)
            {
                int a = w.tris[t], b = w.tris[t + 1], c = w.tris[t + 2];
                facing += Vector3.Dot(Vector3.Cross(at[b] - at[a], at[c] - at[a]).normalized, up[a] + up[b] + up[c]);
            }
            var tris = (int[])w.tris.Clone();
            if (facing < 0) for (int t = 0; t < tris.Length; t += 3) (tris[t + 1], tris[t + 2]) = (tris[t + 2], tris[t + 1]);
            m.triangles = tris;
            var bw = new BoneWeight[at.Length];
            for (int i = 0; i < at.Length; i++)
            {
                float sum = 0f;
                for (int k = 0; k < 4; k++) sum += w.weight[i * 4 + k];
                if (sum <= 0f) { bw[i].boneIndex0 = index[0]; bw[i].weight0 = 1f; continue; }
                bw[i].boneIndex0 = index[w.bone[i * 4]]; bw[i].weight0 = w.weight[i * 4] / sum;
                bw[i].boneIndex1 = index[w.bone[i * 4 + 1]]; bw[i].weight1 = w.weight[i * 4 + 1] / sum;
                bw[i].boneIndex2 = index[w.bone[i * 4 + 2]]; bw[i].weight2 = w.weight[i * 4 + 2] / sum;
                bw[i].boneIndex3 = index[w.bone[i * 4 + 3]]; bw[i].weight3 = w.weight[i * 4 + 3] / sum;
            }
            m.boneWeights = bw;
            m.bindposes = poses;
            m.RecalculateTangents();
            m.RecalculateBounds();
            AssetDatabase.CreateAsset(m, file);
            var so = new SerializedObject(m);
            var readable = so.FindProperty("m_IsReadable");
            if (readable != null) { readable.boolValue = false; so.ApplyModifiedPropertiesWithoutUndo(); }
            Debug.Log($"[People] season wear: {model} {kind}, {at.Length} points, bones within {off * 1000f:F0} mm{(facing < 0 ? ", faces turned" : "")}");
            return true;
        }

        /// <summary>The cloths: work jackets, puffer and wool coats and jeans, each in a few sober colors (linear values, as tried in
        /// Blender).</summary>
        static void Cloths(string res, string art)
        {
            var navy = new Color(0.05f, 0.07f, 0.13f); var olive = new Color(0.12f, 0.13f, 0.06f); var tan = new Color(0.38f, 0.26f, 0.14f);
            var burgundy = new Color(0.2f, 0.03f, 0.04f); var charcoal = new Color(0.05f, 0.05f, 0.055f); var camel = new Color(0.42f, 0.27f, 0.14f);
            var denim = new Color(0.06f, 0.1f, 0.19f); var green = new Color(0.05f, 0.14f, 0.08f); var rust = new Color(0.33f, 0.1f, 0.04f);
            var darkDenim = new Color(0.035f, 0.05f, 0.1f);
            var sets = new (string cloth, Color[] colors, float jeansLift)[]
            {
                ("Work", new[] { tan, olive, navy, rust, charcoal }, 1f),
                ("Puffer", new[] { navy, burgundy, green, charcoal, olive }, 1f),
                ("Wool", new[] { charcoal, camel, navy, burgundy }, 1f),
                ("Jeans", new[] { denim, darkDenim }, 1.4f),            // the jeans cloth is darker in itself
            };
            foreach (var (cloth, colors, lift) in sets)
                for (int i = 0; i < colors.Length; i++)
                {
                    var m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = $"{cloth}_{i}" };
                    var c = (colors[i] * lift).gamma; c.a = 1f;
                    m.SetColor("_BaseColor", c);
                    var t = AssetDatabase.LoadAssetAtPath<Texture2D>($"{art}/Textures/Wear_{cloth}_col.jpg");
                    if (t) m.SetTexture("_BaseMap", t);
                    var n = AssetDatabase.LoadAssetAtPath<Texture2D>($"{art}/Textures/Wear_{cloth}_nor.png");
                    if (n) { m.SetTexture("_BumpMap", n); m.SetFloat("_BumpScale", 1f); m.EnableKeyword("_NORMALMAP"); }
                    m.SetFloat("_Metallic", 0f);
                    m.SetFloat("_Smoothness", cloth == "Puffer" ? 0.22f : 0.06f);
                    m.SetFloat("_Cull", 0f);                             // open at the hem, the cuffs and the collar: both sides show
                    m.doubleSidedGI = true;
                    m.enableInstancing = false;
                    AssetDatabase.CreateAsset(m, $"{res}/{cloth}_{i}.mat");
                }
        }
    }
}
