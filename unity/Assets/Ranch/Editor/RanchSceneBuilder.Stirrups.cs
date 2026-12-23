using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    public static partial class RanchSceneBuilder
    {
        /// <summary>Stirrups at the rider's reach (user, Dec 23: "Rider not in stirrups"). Both saddles hung their
        /// irons about 15 cm below the rider's feet, so RanchRider could not put the feet in them. Each saddle
        /// mesh on the ranch horses gets a copy with the irons raised by StirrupLift: the iron itself moves the
        /// whole way and the leathers (or the western fenders) above it shorten smoothly over LeatherSpan.</summary>
        const float StirrupLift = 0.14f, IronHeight = 0.17f, LeatherSpan = 0.55f, IronReach = 0.14f, ReachFade = 0.12f;

        static void ShortenStirrups()
        {
            var done = new Dictionary<Mesh, Mesh>();
            int fitted = 0;
            foreach (var h in UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (h.wild) continue;
                foreach (var smr in h.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                {
                    if (!IsSaddle(smr)) continue;
                    try
                    {
                        if (!done.TryGetValue(smr.sharedMesh, out var m))
                        {
                            m = Shorten(smr, h.transform);
                            done[smr.sharedMesh] = m;
                        }
                        if (m != null) { smr.sharedMesh = m; fitted++; }
                    }
                    catch (Exception e) { Debug.LogWarning($"[Ranch] stirrups on {h.name}: {e.Message}"); }
                }
            }
            Debug.Log($"[Ranch] stirrups raised {StirrupLift * 100f:0} cm on {fitted} saddles ({done.Count} meshes)");
        }

        static bool IsSaddle(SkinnedMeshRenderer r)
        {
            if (r == null || r.sharedMesh == null) return false;
            string n = r.gameObject.name;
            if (n == "Tack_SaddleEnglish") return true;
            if (n.StartsWith("Tack_") || n == "Martingale") return false;
            var mats = r.sharedMaterials;
            if (mats.Length == 0) return false;
            foreach (var m in mats)
            {
                string mn = m != null ? m.name.ToLowerInvariant() : "";
                if (!mn.Contains("tack") || mn.Contains("shoe") || mn.Contains("martingale")) return false;
            }
            // The western saddle is the biggest of the model's own tack meshes; the bridle is smaller.
            int most = 0;
            foreach (var o in r.transform.root.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (o == r || o.sharedMesh == null || o.gameObject.name.StartsWith("Tack_") || o.gameObject.name == "Martingale") continue;
                bool tack = o.sharedMaterials.Length > 0;
                foreach (var m in o.sharedMaterials) { string mn = m != null ? m.name.ToLowerInvariant() : ""; if (!mn.Contains("tack") || mn.Contains("shoe") || mn.Contains("martingale")) tack = false; }
                if (tack) most = Mathf.Max(most, o.sharedMesh.vertexCount);
            }
            return r.sharedMesh.vertexCount >= most;
        }

        static Mesh Shorten(SkinnedMeshRenderer smr, Transform horse)
        {
            var src = smr.sharedMesh;
            var verts = src.vertices;
            var weights = src.boneWeights;
            var binds = src.bindposes;
            var bones = smr.bones;
            if (verts.Length == 0 || weights.Length != verts.Length || bones == null || bones.Length == 0) return null;
            // Each vertex's skin matrix in the current (rest) pose: mesh space to world.
            var skin = new Matrix4x4[verts.Length];
            var world = new Vector3[verts.Length];
            Matrix4x4 B(int i) => i >= 0 && i < bones.Length && bones[i] != null ? bones[i].localToWorldMatrix * binds[i] : Matrix4x4.identity;
            for (int i = 0; i < verts.Length; i++)
            {
                var w = weights[i];
                Matrix4x4 m = new Matrix4x4();
                void Add(int bi, float wt) { if (wt <= 0f) return; var b = B(bi); for (int k = 0; k < 16; k++) m[k] += b[k] * wt; }
                Add(w.boneIndex0, w.weight0); Add(w.boneIndex1, w.weight1); Add(w.boneIndex2, w.weight2); Add(w.boneIndex3, w.weight3);
                skin[i] = m;
                world[i] = m.MultiplyPoint3x4(verts[i]);
            }
            Vector3 right = horse.right, up = horse.up, o = horse.position;
            float[] maxSide = new float[2];
            float[] low = { float.MaxValue, float.MaxValue };
            for (int i = 0; i < world.Length; i++)
            {
                float sd = Vector3.Dot(world[i] - o, right);
                int k = sd >= 0f ? 1 : 0;
                maxSide[k] = Mathf.Max(maxSide[k], Mathf.Abs(sd));
            }
            for (int i = 0; i < world.Length; i++)
            {
                float sd = Vector3.Dot(world[i] - o, right);
                int k = sd >= 0f ? 1 : 0;
                if (Mathf.Abs(sd) < 0.55f * maxSide[k]) continue;
                low[k] = Mathf.Min(low[k], Vector3.Dot(world[i], up));
            }
            if (maxSide[0] < 0.12f || maxSide[1] < 0.12f || low[0] == float.MaxValue || low[1] == float.MaxValue)
            {
                Debug.LogWarning($"[Ranch] stirrups not found on {smr.name} of {horse.name}");
                return null;
            }
            // Where along the horse each iron hangs: only the leather (or fender) above it is shortened, never
            // the cinch or girth just ahead of it (the first try lifted those too and bunched them up).
            float[] fore = new float[2];
            int[] fn = new int[2];
            Vector3 ahead = horse.forward;
            for (int i = 0; i < world.Length; i++)
            {
                float sd = Vector3.Dot(world[i] - o, right);
                int k = sd >= 0f ? 1 : 0;
                if (Mathf.Abs(sd) < 0.55f * maxSide[k] || Vector3.Dot(world[i], up) > low[k] + 0.03f) continue;
                fore[k] += Vector3.Dot(world[i] - o, ahead); fn[k]++;
            }
            for (int k = 0; k < 2; k++) fore[k] /= Mathf.Max(1, fn[k]);
            int moved = 0;
            var outV = (Vector3[])verts.Clone();
            for (int i = 0; i < world.Length; i++)
            {
                float sd = Vector3.Dot(world[i] - o, right);
                int k = sd >= 0f ? 1 : 0;
                if (Mathf.Abs(sd) < 0.3f * maxSide[k]) continue;           // the seat, the girth under the belly
                float above = Vector3.Dot(world[i], up) - low[k];
                float share = above <= IronHeight ? 1f : 1f - Mathf.Clamp01((above - IronHeight) / LeatherSpan);
                if (share <= 0f) continue;
                share = share < 1f ? share * share * (3f - 2f * share) : 1f;
                float along = Mathf.Abs(Vector3.Dot(world[i] - o, ahead) - fore[k]);
                float near = 1f - Mathf.Clamp01((along - IronReach) / ReachFade);
                share *= near * near * (3f - 2f * near);
                if (share <= 0.001f) continue;
                var inv = skin[i].inverse;
                outV[i] = verts[i] + inv.MultiplyVector(up * (StirrupLift * share));
                moved++;
            }
            var copy = UnityEngine.Object.Instantiate(src);
            copy.name = src.name + "_StirrupsUp";
            copy.vertices = outV;
            copy.RecalculateBounds();
            string dir = Gen;
            if (!AssetDatabase.IsValidFolder(dir)) AssetDatabase.CreateFolder("Assets/Ranch", "Generated");
            AssetDatabase.CreateAsset(copy, $"{dir}/Saddle_{horse.name}_{smr.name}_StirrupsUp.asset");
            Debug.Log($"[Ranch] stirrups raised on {smr.name} of {horse.name}: {moved} of {verts.Length} points moved");
            return copy;
        }
    }
}
