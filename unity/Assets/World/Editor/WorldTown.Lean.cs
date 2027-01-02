using System.Collections.Generic;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Stones, boulders, fallen branches, ferns and bank plants lie with the slope of the ground (B2519). Each of them is a
    /// group a few meters across that was set down level, so on a brook's bank the stones on its low side hung in the air,
    /// by as much as 3.4 m. This turns the group to the slope under it, then lowers it by what is still open below.
    /// Worked out when the scene is built, so the world data stays as it is.
    /// </summary>
    public static partial class WorldTown
    {
        /// <summary>How far each group follows the slope (1: lies flat on it; plants mostly stand up) and how far it may be lowered, in meters.</summary>
        static readonly Dictionary<string, (float lean, float drop)> Leaners = new Dictionary<string, (float, float)>
        {
            { "BrookStones", (1f, 0.35f) }, { "RedBoulders", (1f, 0.6f) }, { "RedSlab", (1f, 0.6f) }, { "BeachRock", (1f, 0.35f) }, { "SnowRocks", (1f, 0.35f) },
            { "DeadFall", (1f, 0.2f) }, { "BankGravel", (1f, 0.1f) }, { "FernPatch", (1f, 0.12f) }, { "MarramClump", (1f, 0.15f) }, { "SaltPatch", (1f, 0.1f) }, { "Driftwood", (1f, 0.25f) },
            { "BankWillow", (0.35f, 0.3f) }, { "Cairn", (0f, 0.3f) },
        };
        const float SteepestLean = 0.8f;                                            // rise over run: about 39 degrees
        static readonly Dictionary<string, Vector3[]> feetOf = new Dictionary<string, Vector3[]>();
        static int leaned, airBefore, airAfter;

        /// <summary>Where a model meets the ground: its lowest point in every 40 cm square that comes within 12 cm of its base.</summary>
        static Vector3[] Feet(string model, GameObject prefab)
        {
            if (feetOf.TryGetValue(model, out var known)) return known;
            var low = new Dictionary<Vector2Int, Vector3>();
            foreach (var mf in prefab.GetComponentsInChildren<MeshFilter>(true))
            {
                if (mf.sharedMesh == null || mf.name.Contains("_LOD1") || mf.name.Contains("_LOD2") || mf.name.EndsWith("_Far")) continue;
                foreach (var v in mf.sharedMesh.vertices)
                {
                    Vector3 q = mf.transform.TransformPoint(v) - prefab.transform.position;
                    if (q.y > 0.12f) continue;
                    var cell = new Vector2Int(Mathf.RoundToInt(q.x / 0.4f), Mathf.RoundToInt(q.z / 0.4f));
                    if (!low.TryGetValue(cell, out var was) || q.y < was.y) low[cell] = q;
                }
            }
            var feet = new Vector3[low.Count];
            low.Values.CopyTo(feet, 0);
            return feetOf[model] = feet;
        }

        /// <summary>The most open air under any foot of a placed group, and the least (below 0: in the ground).</summary>
        static void Air(Transform h, Vector3[] feet, out float most, out float least)
        {
            most = float.MinValue; least = float.MaxValue;
            foreach (var f in feet)
            {
                Vector3 w = h.TransformPoint(f);
                float air = w.y - WorldBuilder.GroundAt(w.x, w.z);
                most = Mathf.Max(most, air);
                least = Mathf.Min(least, air);
            }
        }

        static void LieOnSlope(Transform h, string model, GameObject prefab)
        {
            if (!Leaners.TryGetValue(model, out var how)) return;
            var feet = Feet(prefab.name, prefab);                                     // by shape: driftwood comes in three
            if (feet.Length == 0) return;
            Air(h, feet, out float before, out float least);
            if (least > 0.12f) return;                                              // it stands on something else: a ledge, a cave's floor
            if (before > 0.3f) airBefore++;
            if (how.lean > 0f)
            {
                float reach = 0.8f;
                foreach (var f in feet) { Vector3 w = h.TransformPoint(f) - h.position; reach = Mathf.Max(reach, new Vector2(w.x, w.z).magnitude); }
                // The plane that fits eight points of the ground around it best.
                Vector2 rise = Vector2.zero;
                for (int i = 0; i < 8; i++)
                {
                    var d = new Vector2(Mathf.Cos(i * Mathf.PI / 4f), Mathf.Sin(i * Mathf.PI / 4f));
                    rise += d * (WorldBuilder.GroundAt(h.position.x + d.x * reach, h.position.z + d.y * reach) / (4f * reach));
                }
                rise = Vector2.ClampMagnitude(rise * how.lean, SteepestLean);
                h.rotation = Quaternion.FromToRotation(Vector3.up, new Vector3(-rise.x, 1f, -rise.y)) * h.rotation;
            }
            Air(h, feet, out float after, out _);
            float down = Mathf.Clamp(after - 0.04f, 0f, how.drop);
            h.position += Vector3.down * down;
            if (after - down > 0.3f) airAfter++;
            leaned++;
        }
    }
}
