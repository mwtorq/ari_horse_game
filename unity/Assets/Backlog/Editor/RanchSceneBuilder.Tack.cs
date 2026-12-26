using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// The English and Western tack sets (B267, B1596: "the english and western tack is the same"). Every horse is
    /// the Paint body, which wears its own Western saddle and bridle. Tools/blender/build_tack.py models the rest on
    /// that body in its rest pose: an English close-contact saddle with irons, a quilted saddle pad with its girth,
    /// an English bridle with a flash noseband, front boots, a woven blanket for the Western saddle and a rope halter
    /// (Assets/Ranch/Data/tack_sets.json). Here each becomes one skinned mesh for all horses: the breeds' blend
    /// shapes are copied onto it from the nearest coat points, so it follows every breed's body. The pieces are
    /// siblings of the coat named "Tack_...", start hidden, and are shown by Backlog.BarnChores.
    /// </summary>
    public static partial class RanchSceneBuilder
    {
        const string TackData = "Assets/Ranch/Data/tack_sets.json";

        [Serializable] class TackSub { public string mat; public int[] t; }
        [Serializable] class TackMesh { public string name; public float[] v, uv, w; public int[] b; public TackSub[] subs; }
        [Serializable] class TackFile { public float[] min, max, sample; public string[] bones; public TackMesh[] meshes; }

        /// <summary>The coat mesh plus its blend shape weights: horses that share both share a fitted martingale.</summary>
        static string ShapeKey(SkinnedMeshRenderer coat)
        {
            var key = coat.sharedMesh.GetInstanceID().ToString();
            for (int i = 0; i < coat.sharedMesh.blendShapeCount; i++) key += "_" + Mathf.RoundToInt(coat.GetBlendShapeWeight(i));
            return key;
        }

        /// <summary>The coat's rest positions with its blend shapes applied (mesh space), so fitted tack follows
        /// the breed's body shape and not the base mesh.</summary>
        static Vector3[] ShapedBind(SkinnedMeshRenderer coat)
        {
            var mesh = coat.sharedMesh;
            var v = mesh.vertices;
            var dv = new Vector3[v.Length];
            for (int s = 0; s < mesh.blendShapeCount; s++)
            {
                float w = coat.GetBlendShapeWeight(s);
                if (Mathf.Abs(w) < 0.01f) continue;
                int frames = mesh.GetBlendShapeFrameCount(s);
                if (frames == 0) continue;
                float fw = mesh.GetBlendShapeFrameWeight(s, frames - 1);
                mesh.GetBlendShapeFrameVertices(s, frames - 1, dv, null, null);
                float k = fw != 0f ? w / fw : 0f;
                for (int i = 0; i < v.Length; i++) v[i] += dv[i] * k;
            }
            return v;
        }

        /// <summary>The horse's coat and the model's own Western saddle and bridle (its two biggest tack meshes).</summary>
        static void HorseMeshes(RanchHorse h, out SkinnedMeshRenderer coat, out SkinnedMeshRenderer saddle, out SkinnedMeshRenderer bridle)
        {
            coat = null;
            var tack = new List<SkinnedMeshRenderer>();
            foreach (var r in h.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (r.sharedMesh == null || r.gameObject.name == "Martingale" || r.gameObject.name.StartsWith("Tack_")) continue;
                if (Has(r, "coat")) { if (coat == null || r.sharedMesh.vertexCount > coat.sharedMesh.vertexCount) coat = r; }
                else if (AllTackMats(r)) tack.Add(r);
            }
            tack.Sort((a, b) => b.sharedMesh.vertexCount.CompareTo(a.sharedMesh.vertexCount));
            saddle = tack.Count > 0 ? tack[0] : null;
            bridle = tack.Count > 1 ? tack[1] : null;
        }

        static void BuildTackSets()
        {
            var file = JsonUtility.FromJson<TackFile>(File.ReadAllText(Path.GetFullPath(TackData)));
            var horses = UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsInactive.Include, FindObjectsSortMode.None);
            var fits = new Dictionary<string, Mesh[]>();         // by coat mesh vertex count and bones: one set for the Paint body
            var saddles = new HashSet<Mesh>();
            int made = 0, bare = 0;
            // The horses with breed shapes first: their coat mesh has the blend shapes the tack copies.
            foreach (var h in horses.OrderByDescending(x => { HorseMeshes(x, out var c, out _, out _); return c != null ? c.sharedMesh.blendShapeCount : 0; }))
            {
                try
                {
                    HorseMeshes(h, out var coat, out var saddle, out _);
                    if (coat == null || saddle == null) { bare++; continue; }
                    string key = coat.sharedMesh.vertexCount + "_" + coat.bones.Length;
                    if (!fits.TryGetValue(key, out var set))
                    {
                        set = MakeTackSet(file, coat, fits.Count);
                        fits[key] = set;
                    }
                    if (set == null) { bare++; continue; }
                    // The Western saddle takes the coat's shapes too, so the blanket under it never comes through.
                    if (saddle.sharedMesh.GetBlendShapeIndex("BreedWide") >= 0 && coat.sharedMesh.GetBlendShapeIndex("BreedWide") >= 0 && saddles.Add(saddle.sharedMesh))
                        ShapeLikeCoat(saddle.sharedMesh, SaddleInCoat(saddle, coat), coat, saddle);
                    for (int i = 0; i < file.meshes.Length; i++)
                    {
                        var m = file.meshes[i];
                        if (m.name == "Pad") foreach (var c in new[] { "white", "navy", "burgundy" }) AddTack(coat, "Tack_Pad_" + c, set[i], m, "tack_pad_" + c);
                        else AddTack(coat, m.name == "BridleBands" ? "Tack_BridleEnglishBands" : "Tack_" + m.name, set[i], m, null);
                    }
                    made++;
                }
                catch (Exception e) { bare++; Debug.LogWarning("[Backlog] tack for " + h.name + ": " + e); }
            }
            string line = $"[Backlog] tack sets (English saddle, pads, bridle, boots, Western blanket, halter) on {made} of {horses.Length} horses, {bare} without";
            if (made == 0) Debug.LogError(line + ": English and Western tack will look the same"); else Debug.Log(line);
        }

        static void AddTack(SkinnedMeshRenderer coat, string name, Mesh mesh, TackMesh spec, string pad)
        {
            var go = new GameObject(name);
            go.transform.SetParent(coat.transform.parent, false);
            go.transform.localPosition = coat.transform.localPosition;
            go.transform.localRotation = coat.transform.localRotation;
            go.transform.localScale = coat.transform.localScale;
            go.layer = coat.gameObject.layer;
            var smr = go.AddComponent<SkinnedMeshRenderer>();
            smr.sharedMesh = mesh;
            smr.bones = coat.bones;
            smr.rootBone = coat.rootBone;
            smr.sharedMaterials = spec.subs.Select(s => TackMaterial(s.mat == "tack_pad" && pad != null ? pad : s.mat == "bridle" ? "tack_english_black" : s.mat)).ToArray();
            smr.localBounds = coat.localBounds;
            for (int i = 0; i < mesh.blendShapeCount; i++)
            {
                int k = coat.sharedMesh.GetBlendShapeIndex(mesh.GetBlendShapeName(i));
                if (k >= 0) smr.SetBlendShapeWeight(i, coat.GetBlendShapeWeight(k));
            }
            go.SetActive(false);
        }

        static Material TackMaterial(string name)
        {
            if (Materials.TryGetValue(name, out var m)) return m;
            throw new Exception("no material " + name);
        }

        /// <summary>The set's meshes in the coat's mesh space, one per entry of the file, or null if the file's body isn't this one.</summary>
        static Mesh[] MakeTackSet(TackFile file, SkinnedMeshRenderer coat, int number)
        {
            var body = coat.sharedMesh.vertices;
            Vector3 lo = body[0], hi = body[0];
            foreach (var p in body) { lo = Vector3.Min(lo, p); hi = Vector3.Max(hi, p); }
            Vector3 mid = (lo + hi) / 2f, size = hi - lo;
            var fMin = new Vector3(file.min[0], file.min[1], file.min[2]);
            var fMax = new Vector3(file.max[0], file.max[1], file.max[2]);
            Vector3 fMid = (fMin + fMax) / 2f, fSize = fMax - fMin;
            // Blender's axes to this mesh's: the turn (always a mirrored one, Unity being left-handed) that lays the file's
            // sample of coat points on the coat.
            Func<Vector3, Vector3> map = null;
            float best = float.MaxValue, scale = size.magnitude / fSize.magnitude;
            foreach (var ax in new[] { new[] { 0, 1, 2 }, new[] { 0, 2, 1 }, new[] { 1, 0, 2 }, new[] { 1, 2, 0 }, new[] { 2, 0, 1 }, new[] { 2, 1, 0 } })
                for (int bits = 0; bits < 8; bits++)
                {
                    var sg = new Vector3((bits & 1) != 0 ? -1f : 1f, (bits & 2) != 0 ? -1f : 1f, (bits & 4) != 0 ? -1f : 1f);
                    bool even = (ax[0] == 0 && ax[1] == 1) || (ax[0] == 1 && ax[1] == 2) || (ax[0] == 2 && ax[1] == 0);
                    if ((even ? 1f : -1f) * sg.x * sg.y * sg.z > 0f) continue;
                    int a0 = ax[0], a1 = ax[1], a2 = ax[2];
                    Func<Vector3, Vector3> f = p => { var d = p - fMid; return mid + new Vector3(sg.x * d[a0], sg.y * d[a1], sg.z * d[a2]) * scale; };
                    float err = 0f;
                    int n = file.sample.Length / 3;
                    for (int i = 0; i < n; i++)
                    {
                        var q = f(new Vector3(file.sample[i * 3], file.sample[i * 3 + 1], file.sample[i * 3 + 2]));
                        float near = float.MaxValue;
                        foreach (var p in body) near = Mathf.Min(near, (p - q).sqrMagnitude);
                        err += Mathf.Sqrt(near);
                    }
                    err /= n * scale;
                    if (err < best) { best = err; map = f; }
                }
            Debug.Log($"[Backlog] tack fits {coat.sharedMesh.name} to {best * 1000f:0.0} mm (scale {scale:0.###}, {coat.sharedMesh.blendShapeCount} shapes)");
            if (best > 0.01f) { Debug.LogError("[Backlog] tack_sets.json was built on another body than " + coat.sharedMesh.name); return null; }

            var bones = coat.bones;
            var boneAt = file.bones.Select(n => Array.FindIndex(bones, b => b != null && b.name == n)).ToArray();
            int spine = Array.FindIndex(bones, b => b != null && b.name.Contains("Spine"));
            for (int i = 0; i < boneAt.Length; i++)
                if (boneAt[i] < 0) { Debug.LogWarning("[Backlog] tack: the coat has no bone " + file.bones[i]); boneAt[i] = Mathf.Max(0, spine); }

            var set = new Mesh[file.meshes.Length];
            for (int k = 0; k < set.Length; k++)
            {
                var m = file.meshes[k];
                int n = m.v.Length / 3;
                var v = new Vector3[n];
                var uv = new Vector2[n];
                var bw = new BoneWeight[n];
                for (int i = 0; i < n; i++)
                {
                    v[i] = map(new Vector3(m.v[i * 3], m.v[i * 3 + 1], m.v[i * 3 + 2]));
                    uv[i] = new Vector2(m.uv[i * 2], m.uv[i * 2 + 1]);
                    float sum = Mathf.Max(1e-4f, m.w[i * 4] + m.w[i * 4 + 1] + m.w[i * 4 + 2] + m.w[i * 4 + 3]);
                    bw[i] = new BoneWeight
                    {
                        boneIndex0 = boneAt[m.b[i * 4]], weight0 = m.w[i * 4] / sum, boneIndex1 = boneAt[m.b[i * 4 + 1]], weight1 = m.w[i * 4 + 1] / sum,
                        boneIndex2 = boneAt[m.b[i * 4 + 2]], weight2 = m.w[i * 4 + 2] / sum, boneIndex3 = boneAt[m.b[i * 4 + 3]], weight3 = m.w[i * 4 + 3] / sum,
                    };
                }
                var mesh = new Mesh { name = m.name, vertices = v, uv = uv, subMeshCount = m.subs.Length };
                for (int s = 0; s < m.subs.Length; s++)
                {
                    var t = (int[])m.subs[s].t.Clone();
                    for (int i = 0; i < t.Length; i += 3) { int x = t[i + 1]; t[i + 1] = t[i + 2]; t[i + 2] = x; }       // the mirrored axes turned every face
                    mesh.SetTriangles(t, s);
                }
                mesh.boneWeights = bw;
                mesh.bindposes = coat.sharedMesh.bindposes;
                mesh.RecalculateNormals();
                mesh.RecalculateTangents();
                mesh.RecalculateBounds();
                ShapeLikeCoat(mesh, v, coat, null);
                AssetDatabase.CreateAsset(mesh, $"{Gen}/Tack_{number}_{m.name}.asset");
                set[k] = mesh;
            }
            return set;
        }

        /// <summary>The Western saddle's points in the coat's mesh space: both are bound to the same bones, so a bone they
        /// share gives the turn from one to the other.</summary>
        static Vector3[] SaddleInCoat(SkinnedMeshRenderer saddle, SkinnedMeshRenderer coat)
        {
            var to = SharedSpace(saddle, coat);
            var v = saddle.sharedMesh.vertices;
            for (int i = 0; i < v.Length; i++) v[i] = to.MultiplyPoint3x4(v[i]);
            return v;
        }

        static Matrix4x4 SharedSpace(SkinnedMeshRenderer from, SkinnedMeshRenderer to)
        {
            for (int i = 0; i < from.bones.Length; i++)
            {
                int k = from.bones[i] == null ? -1 : Array.IndexOf(to.bones, from.bones[i]);
                if (k >= 0) return to.sharedMesh.bindposes[k].inverse * from.sharedMesh.bindposes[i];
            }
            throw new Exception(from.name + " and " + to.name + " share no bone");
        }

        /// <summary>Gives a tack mesh the coat's blend shapes, each point moving as the coat nearest to it does.
        /// at: the mesh's points in the coat's mesh space. from: the renderer whose mesh this is, when its space is another.</summary>
        static void ShapeLikeCoat(Mesh mesh, Vector3[] at, SkinnedMeshRenderer coat, SkinnedMeshRenderer from)
        {
            var src = coat.sharedMesh;
            if (src.blendShapeCount == 0) return;
            var body = src.vertices;
            var back = from != null ? SharedSpace(from, coat).inverse : Matrix4x4.identity;
            const int Near = 6;
            var idx = new int[at.Length * Near];
            var wgt = new float[at.Length * Near];
            for (int i = 0; i < at.Length; i++)
            {
                var d = new float[Near];
                for (int j = 0; j < Near; j++) d[j] = float.MaxValue;
                for (int k = 0; k < body.Length; k++)
                {
                    float dd = (body[k] - at[i]).sqrMagnitude;
                    if (dd >= d[Near - 1]) continue;
                    int j = Near - 1;
                    while (j > 0 && d[j - 1] > dd) { d[j] = d[j - 1]; idx[i * Near + j] = idx[i * Near + j - 1]; j--; }
                    d[j] = dd;
                    idx[i * Near + j] = k;
                }
                float sum = 0f, floor = Mathf.Sqrt(d[0]) * 0.25f + 1e-5f;
                for (int j = 0; j < Near; j++) { wgt[i * Near + j] = 1f / (Mathf.Sqrt(d[j]) + floor); sum += wgt[i * Near + j]; }
                for (int j = 0; j < Near; j++) wgt[i * Near + j] /= sum;
            }
            mesh.ClearBlendShapes();
            var dv = new Vector3[body.Length];
            for (int s = 0; s < src.blendShapeCount; s++)
            {
                src.GetBlendShapeFrameVertices(s, 0, dv, null, null);
                var o = new Vector3[at.Length];
                for (int i = 0; i < at.Length; i++)
                {
                    Vector3 sum = Vector3.zero;
                    for (int j = 0; j < Near; j++) sum += dv[idx[i * Near + j]] * wgt[i * Near + j];
                    o[i] = from != null ? back.MultiplyVector(sum) : sum;
                }
                mesh.AddBlendShapeFrame(src.GetBlendShapeName(s), src.GetBlendShapeFrameWeight(s, 0), o, null, null);
            }
            EditorUtility.SetDirty(mesh);
        }
    }
}
