using System.Collections.Generic;
using UnityEngine;

namespace Backlog.EditorTools
{
    /// <summary>Lays the muck on a stall's own straw (B1984). The bed is uneven, 4 to 12 cm deep where the muck lies, and no
    /// two stalls are alike, so one flat model either floated or sank. Every point of the muck is moved to the height of the
    /// straw under it, plus its own height in the model, where 0 is the top of the straw.</summary>
    public static class MuckOnStraw
    {
        /// <summary>Moves `points` (world) onto the bed, whose triangles come three corners at a time (world). `zero` is the
        /// world height of the model's own 0, and a point with no straw under it keeps its height. Returns how many found
        /// straw. Of several layers the lowest counts: loose straws lie on the bed in the same mesh.</summary>
        public static int Lay(Vector3[] points, List<Vector3> bed, float zero)
        {
            int found = 0;
            for (int i = 0; i < points.Length; i++)
            {
                if (!Height(points[i].x, points[i].z, bed, out float h)) continue;
                points[i].y += h - zero;
                found++;
            }
            return found;
        }

        public static bool Height(float x, float z, List<Vector3> bed, out float height)
        {
            bool any = false;
            height = 0f;
            for (int t = 0; t + 2 < bed.Count; t += 3)
            {
                Vector3 a = bed[t], b = bed[t + 1], c = bed[t + 2];
                float d = (b.z - c.z) * (a.x - c.x) + (c.x - b.x) * (a.z - c.z);
                if (d > -1e-5f && d < 1e-5f) continue;
                float u = ((b.z - c.z) * (x - c.x) + (c.x - b.x) * (z - c.z)) / d, v = ((c.z - a.z) * (x - c.x) + (a.x - c.x) * (z - c.z)) / d;
                if (u < -1e-4f || v < -1e-4f || u + v > 1.0001f) continue;
                float y = u * a.y + v * b.y + (1f - u - v) * c.y;
                if (any && y >= height) continue;
                height = y;
                any = true;
            }
            return any;
        }

        /// <summary>The triangles of the straw under `barn` that lie within `reach` of a stall's middle, in world places; not the muck itself.</summary>
        public static List<Vector3> Bed(Transform barn, Transform muck, Vector3 middle, float reach)
        {
            var bed = new List<Vector3>();
            foreach (var mf in barn.GetComponentsInChildren<MeshFilter>(true))
            {
                var mesh = mf.sharedMesh;
                var r = mf.GetComponent<MeshRenderer>();
                if (mesh == null || r == null || mf.transform.IsChildOf(muck) || mesh.name.StartsWith("StallMuck")) continue;      // muck has loose straws of the same material
                var mats = r.sharedMaterials;
                Vector3[] verts = null;
                for (int s = 0; s < mesh.subMeshCount && s < mats.Length; s++)
                {
                    if (mats[s] == null || !mats[s].name.StartsWith("straw_bed")) continue;
                    if (verts == null)
                    {
                        verts = mesh.vertices;
                        for (int i = 0; i < verts.Length; i++) verts[i] = mf.transform.TransformPoint(verts[i]);
                    }
                    var tris = mesh.GetTriangles(s);
                    for (int i = 0; i + 2 < tris.Length; i += 3)
                    {
                        Vector3 a = verts[tris[i]], b = verts[tris[i + 1]], c = verts[tris[i + 2]], m = (a + b + c) / 3f - middle;
                        if (m.x * m.x + m.z * m.z > reach * reach || m.y < -0.3f || m.y > 0.6f) continue;
                        bed.Add(a); bed.Add(b); bed.Add(c);
                    }
                }
            }
            return bed;
        }
    }
}
