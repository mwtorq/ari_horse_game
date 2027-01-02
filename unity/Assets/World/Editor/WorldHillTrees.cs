using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Woods on the mountain north-west of the city (B1556). It had almost no trees, so from the Observation Tower it
    /// showed as a smooth gray dome. Pines and a few broadleaf trees stand on it now, real terrain trees like all the
    /// others, so they take the seasons and the far billboards. Made here from the ground itself, so new world data
    /// from Tools/world/make_world.py needs nothing extra.
    /// </summary>
    public static partial class WorldBuilder
    {
        [Serializable] class PlacedAt { public float x, z; }
        [Serializable] class PlacedFile { public PlacedAt[] props; }

        static Vector2[] PlacedSpots() =>
            JsonUtility.FromJson<PlacedFile>(File.ReadAllText(Path.GetFullPath(Data + "/props.json"))).props.Select(p => new Vector2(p.x, p.z)).ToArray();

        static float[] HillTrees(float[] trees, byte[] splat, Vector2[] placed)
        {
            const float cityFloor = 34.9f;
            int path = Array.IndexOf(meta.layers, "path"), rock = Array.IndexOf(meta.layers, "rock"), L = meta.layers.Length, cells = meta.tiles * meta.splatRes;
            int pineA = Array.IndexOf(meta.protos, "PineA"), pineB = Array.IndexOf(meta.protos, "PineB");
            int[] broad = { Array.IndexOf(meta.protos, "TreeFarA"), Array.IndexOf(meta.protos, "TreeC"), Array.IndexOf(meta.protos, "TreeA") };
            var rnd = new System.Random(1556);
            var made = new List<float>(trees.Length + 40000);
            for (int i = 0; i + 4 < trees.Length; i += 5)               // the few on the steep edge would stand inside its rock face
                if (!UnderBluff(trees[i], trees[i + 1])) for (int k = 0; k < 5; k++) made.Add(trees[i + k]);
            var keep = placed.Where(p => p.x > 1500f && p.y > 2300f).ToArray();
            int before = made.Count;

            // from x0, z0 to x1, z1, one try in every square of this size
            void Plant(float x0, float z0, float x1, float z1, float step, float chance)
            {
                for (float z = z0; z < z1; z += step)
                    for (float x = x0; x < x1; x += step)
                    {
                        float px = x + (float)rnd.NextDouble() * step, pz = z + (float)rnd.NextDouble() * step;
                        double roll = rnd.NextDouble(), kind = rnd.NextDouble(), size = rnd.NextDouble(), turn = rnd.NextDouble();
                        if (Mathf.Max(px, pz) > meta.half - 1.5f || roll > chance || UnderBluff(px, pz)) continue;
                        float y = GroundAt(px, pz);
                        if (y < cityFloor + 5f) continue;                       // the city's own floor and its streets
                        float slope = Mathf.Max(Mathf.Abs(GroundAt(px + 3f, pz) - GroundAt(px - 3f, pz)), Mathf.Abs(GroundAt(px, pz + 3f) - GroundAt(px, pz - 3f))) / 6f;
                        if (slope < 0.12f) continue;
                        // glades: whole patches stay open, and the woods thin out toward the snow
                        float grove = Mathf.PerlinNoise(px / 130f + 7f, pz / 130f + 3f);
                        if (slope < 1.3f && grove < 0.27f + 0.3f * Mathf.InverseLerp(200f, 300f, y)) continue;
                        int c = Mathf.Clamp((int)((px + meta.half) / (2f * meta.half) * cells), 0, cells - 1), r = Mathf.Clamp((int)((pz + meta.half) / (2f * meta.half) * cells), 0, cells - 1);
                        if (splat[(r * cells + c) * L + path] > 25) continue;
                        if (keep.Any(p => (p.x - px) * (p.x - px) + (p.y - pz) * (p.y - pz) < 14f * 14f)) continue;
                        // The Old Quarry's cut benches (B1984, build 3769): bright round trees stood along its rock faces. Nothing
                        // but a few pines grows there, and broadleaf trees want soil, not rock, anywhere on the mountain.
                        bool rocky = splat[(r * cells + c) * L + rock] > 90;
                        float pit = Vector2.Distance(new Vector2(px, pz), new Vector2(1722f, 3800f));
                        if (pit < 150f && rocky && (slope > 0.7f || kind > 0.3)) continue;
                        bool leafy = y < 120f && kind > 0.78 && !rocky && pit > 150f;
                        made.Add(px);
                        made.Add(pz);
                        made.Add(leafy ? broad[(int)(kind * 1000) % broad.Length] : kind < 0.45 ? pineA : pineB);
                        made.Add(leafy ? 0.6f + 0.35f * (float)size : 0.6f + 0.65f * (float)size);
                        made.Add((float)turn * 360f);
                    }
            }
            float h = meta.half;
            Plant(1650f, 3650f, 2560f, h, 7.5f, 0.9f);            // the mountain north-west of the city
            Debug.Log($"[World] {(made.Count - before) / 5} trees on the mountain north-west of the city");
            return made.ToArray();
        }
    }
}
