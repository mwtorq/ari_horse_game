using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace Breeds.EditorTools
{
    /// <summary>
    /// A newborn's own body (B1984), as the blend shape "BreedFoal" beside the four breed shapes: a shallow, narrow
    /// chest with the belly tucked up to the flank, a thin neck, slim legs with big joints, small hooves, and a domed
    /// forehead over a small muzzle. Backlog.FoalBuild turns it on at birth and fades it out as the foal grows; it also
    /// scales the bones (longer legs, shorter neck and back). Without this a foal was a grown horse made smaller.
    /// Same maths as Tools/blender/breed_preview.py foal_shape().
    /// </summary>
    public static class FoalShape
    {
        public const string Name = "BreedFoal";
        const float Deep = 0.24f, Tuck = 0.14f, Narrow = 0.08f, Neck = 0.24f, Shaft = 0.30f, Thigh = 0.16f, Hoof = 0.24f,
            Dome = 0.055f, Muzzle = 0.16f, Cheek = 0.10f;

        static float Step(float x) { x = Mathf.Clamp01(x); return x * x * (3f - 2f * x); }

        /// <summary>How far each point moves. cat: 1 body, 2 neck, 3 legs, 0 none of them. rear, front and wide are the
        /// body's own reach along and across the horse, spineUp the height of its back, all in mesh space.</summary>
        public static Vector3[] Make(SkinnedMeshRenderer smr, BreedCatalog.Rig rig, Vector3[] verts, BoneWeight[] weights, Vector3[] head, Vector3[] tail, int[] cat,
            Vector3 side, Vector3 up, Vector3 ahead, float spineUp, float rear, float front, float wide)
        {
            var bones = smr.bones;
            var d = new Vector3[verts.Length];
            // The face: from the head bone to the farthest bone under it (the muzzle), in mesh space. Read from the
            // skeleton and not from this mesh's own bones, so the coat and the hair agree.
            string headName = rig.Bone("head");
            int hi = System.Array.FindIndex(bones, b => b != null && b.name.Contains(headName));
            var onHead = new bool[bones.Length];
            Vector3 face = Vector3.down, brow = ahead;
            float faceLen = 0f;
            if (hi >= 0)
            {
                Vector3 far = Vector3.zero;
                foreach (var t in bones[hi].GetComponentsInChildren<Transform>(true))
                {
                    Vector3 l = bones[hi].InverseTransformPoint(t.position);
                    if (l.sqrMagnitude > far.sqrMagnitude) far = l;
                }
                Vector3 f = smr.sharedMesh.bindposes[hi].inverse.MultiplyVector(far);
                faceLen = f.magnitude;
                if (faceLen > 1e-5f)
                {
                    face = f / faceLen;
                    brow = Vector3.Cross(side, face).normalized;
                    if (Vector3.Dot(brow, up + ahead) < 0f) brow = -brow;
                    for (int i = 0; i < bones.Length; i++) onHead[i] = bones[i] != null && bones[i].IsChildOf(bones[hi]);
                }
            }
            bool Is(int i, string part) => bones[i] != null && bones[i].name.Contains(part);
            float bodyLen = Mathf.Max(1e-4f, front - rear);
            for (int v = 0; v < verts.Length; v++)
            {
                var p = verts[v];
                var bw = weights[v];
                void Add(int bi, float w)
                {
                    if (w < 1e-3f || bi < 0 || bi >= bones.Length) return;
                    if (onHead[bi])
                    {
                        Vector3 q = p - head[hi];
                        float a = Vector3.Dot(q, face) / faceLen, s = Vector3.Dot(q, side), h = Vector3.Dot(q, brow);
                        float mid = Mathf.Max(0f, 1f - s * s / (0.04f * faceLen * faceLen));
                        if (h > 0f) d[v] += w * Dome * faceLen * mid * Mathf.Exp(-(a - 0.30f) * (a - 0.30f) / (0.17f * 0.17f)) * brow;
                        else d[v] -= w * Cheek * h * Step((0.62f - a) / 0.3f) * Step(a / 0.15f) * brow;
                        d[v] -= w * Muzzle * Step((a - 0.5f) / 0.35f) * (s * side + (h - 0.02f * faceLen) * brow);
                        return;
                    }
                    Vector3 ax = tail[bi] - head[bi];
                    float L = Mathf.Max(ax.sqrMagnitude, 1e-9f), u = Mathf.Clamp01(Vector3.Dot(p - head[bi], ax) / L);
                    Vector3 off = p - (head[bi] + ax * u);
                    off -= Vector3.Dot(off, ax) / L * ax;
                    if (cat[bi] == 1)
                    {
                        float ty = Mathf.Clamp01((Vector3.Dot(p, ahead) - rear) / bodyLen), tx = Mathf.Clamp01(Mathf.Abs(Vector3.Dot(p, side)) / wide);
                        float deep = Deep * (1f - 0.45f * Step((ty - 0.7f) / 0.3f)) + Tuck * Step((0.62f - ty) / 0.35f) * Step(ty / 0.12f);
                        d[v] -= w * deep * (1f - 0.35f * tx * tx) * Mathf.Min(0f, Vector3.Dot(p, up) - spineUp) * up;
                        d[v] -= w * Narrow * Vector3.Dot(off, side) * side;
                    }
                    else if (cat[bi] == 2) d[v] -= w * Neck * off;
                    else if (Is(bi, "Toe")) d[v] -= w * Hoof * (off - Vector3.Dot(off, up) * up);
                    else if (cat[bi] == 3)
                        d[v] -= w * (Is(bi, "UpperArm") || Is(bi, "Thing") ? Thigh : Shaft * (0.35f + 0.65f * Mathf.Sin(Mathf.PI * u))) * off;      // thin shafts, big joints
                }
                Add(bw.boneIndex0, bw.weight0); Add(bw.boneIndex1, bw.weight1); Add(bw.boneIndex2, bw.weight2); Add(bw.boneIndex3, bw.weight3);
            }
            return d;
        }
    }
}
