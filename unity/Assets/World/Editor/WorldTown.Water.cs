using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEngine;

namespace World.EditorTools
{
    public static partial class WorldTown
    {
        // B1808, B1809: pools, slides and rinks (landmarks.json, written by Tools/world/build_landmarks.py)
        static readonly Dictionary<string, LmSet> ModelWater = new Dictionary<string, LmSet>();

        /// <summary>A pool's water, ladders and slide (B1809) and a rink's ice and skates (B1808) on a placed landmark.</summary>
        static void AddWater(GameObject inst, string model)
        {
            if (!ModelWater.TryGetValue(model, out var lm)) return;
            Transform Child(string name)
            {
                var t = new GameObject(name).transform;
                t.SetParent(inst.transform, false);
                return t;
            }
            var f = lm.poolsFlat;
            for (int i = 0; f != null && i + 8 < f.Length; i += 9)
            {
                var pool = Child("Pool " + (i / 9 + 1)).gameObject.AddComponent<WorldPool>();
                pool.plan = new Vector4(f[i], f[i + 1], f[i + 2], f[i + 3]);
                pool.surface = f[i + 4];
                pool.bed = new Vector4(f[i + 5], f[i + 6], f[i + 7], f[i + 8]);
            }
            f = lm.laddersFlat;
            for (int i = 0; f != null && i + 4 < f.Length; i += 5)              // RanchPlayer.Dive.cs climbs out at anything of this name
            {
                var rungs = Child("PierLadder (pool)");
                rungs.localPosition = new Vector3(f[i], f[i + 1], f[i + 2]);
                rungs.localRotation = Quaternion.LookRotation(new Vector3(f[i + 3], 0f, f[i + 4]));
            }
            f = lm.slideFlat;
            if (f != null && f.Length >= 6)
            {
                var slide = Child("Slide").gameObject.AddComponent<WorldSlide>();
                slide.path = new Vector3[f.Length / 3];
                for (int i = 0; i < slide.path.Length; i++) slide.path[i] = new Vector3(f[i * 3], f[i * 3 + 1], f[i * 3 + 2]);
            }
            f = lm.rinkFlat;
            if (f != null && f.Length >= 8)
            {
                var rink = Child("Rink").gameObject.AddComponent<WorldRink>();
                rink.middle = new Vector3(f[0], f[1], f[2]);
                rink.halfStraight = f[3];
                rink.endRadius = f[4];
                rink.counter = new Vector3(f[5], f[6], f[7]);
                foreach (var t in inst.GetComponentsInChildren<Transform>(true))
                    if (t.name.StartsWith("SkateBoot", StringComparison.Ordinal)) rink.skate = t.gameObject;
                if (rink.skate != null) rink.skate.SetActive(false);
                else Debug.LogError("[World] rink FAIL: no SkateBoot in " + model);
            }
            Debug.Log($"[World] water: {model} has {inst.GetComponentsInChildren<WorldPool>(true).Length} pools, {inst.GetComponentsInChildren<WorldSlide>(true).Length} slides, {inst.GetComponentsInChildren<WorldRink>(true).Length} rinks");
        }

        /// <summary>Nothing collides with a pool's water or with the skate that is waiting to be rented.</summary>
        static bool NotSolid(Transform t) => t.name.StartsWith("PoolWater", StringComparison.Ordinal) || t.name.StartsWith("SkateBoot", StringComparison.Ordinal)
            || t.name.StartsWith("CavePool", StringComparison.Ordinal)       // cave pools: you wade through the water and its wet brim (B1924)
            || t.name.StartsWith("ChimneySmoke", StringComparison.Ordinal)   // smoke; its cards move, so it also stays out of the joined still meshes
            || t.name.StartsWith("FallWater", StringComparison.Ordinal);     // the hidden waterfall: you go through it (B1984)

        [Serializable] class SpotAt { public string m; public float x, z, r; }
        [Serializable] class SpotFile { public SpotAt[] props; }

        /// <summary>Where the ground is open for a pool's basins (B1809): grid cells (row along z, column along x) of `cell` meters,
        /// as the cave openings in world.json have them. The landmark's paving and basin cover every cell that is taken out.</summary>
        public static int[] PoolHoles(float half, float cell)
        {
            var cells = new List<int>();
            string marks = Path.GetFullPath(Data + "/landmarks.json"), spots = Path.GetFullPath(Data + "/props.json");
            if (!File.Exists(marks) || !File.Exists(spots)) return cells.ToArray();
            var pools = new Dictionary<string, float[]>();
            foreach (var lm in JsonUtility.FromJson<LmFile>(File.ReadAllText(marks)).landmarks ?? new LmSet[0])
                if (lm.poolsFlat != null && lm.poolsFlat.Length >= 9) pools[lm.m] = lm.poolsFlat;
            var done = new HashSet<Vector2Int>();
            foreach (var p in JsonUtility.FromJson<SpotFile>(File.ReadAllText(spots)).props)
            {
                if (!pools.TryGetValue(p.m, out var f)) continue;
                var turn = Quaternion.Euler(0f, p.r, 0f);
                for (int i = 0; i + 8 < f.Length; i += 9)
                {
                    const float wall = 0.35f;
                    Vector3 a = turn * new Vector3(f[i] - wall, 0f, f[i + 1] - wall), b = turn * new Vector3(f[i + 2] + wall, 0f, f[i + 3] + wall);
                    int c0 = Mathf.FloorToInt((p.x + Mathf.Min(a.x, b.x) + half) / cell), c1 = Mathf.FloorToInt((p.x + Mathf.Max(a.x, b.x) + half) / cell);
                    int r0 = Mathf.FloorToInt((p.z + Mathf.Min(a.z, b.z) + half) / cell), r1 = Mathf.FloorToInt((p.z + Mathf.Max(a.z, b.z) + half) / cell);
                    for (int r = r0; r <= r1; r++)
                        for (int c = c0; c <= c1; c++)
                            if (done.Add(new Vector2Int(r, c))) { cells.Add(r); cells.Add(c); }
                }
            }
            Debug.Log($"[World] pools: {done.Count} cells of ground open");
            return cells.ToArray();
        }

        /// <summary>The street block a prop stands for: under a landmark with a pool, the one that is open for its basins,
        /// turned the way the landmark is (build 3596: the landmark faces the other way, and its pools lay over solid street).
        /// poolsAt: x, turn and z of each landmark with a pool.</summary>
        static string BlockFor(string model, float x, float z, List<Vector3> poolsAt, ref float turn)
        {
            if (model == "Driftwood")                            // three shapes of driftwood, picked by place (B1984, build 3770)
                return new[] { "Driftwood", "DriftwoodB", "DriftwoodC", "DriftwoodB" }[Mathf.Abs(Mathf.FloorToInt(x * 7.3f) + Mathf.FloorToInt(z * 3.1f)) % 4];
            if (model != "CityBlock") return model;
            foreach (var p in poolsAt)
                if (Mathf.Abs(p.x - x) < 1f && Mathf.Abs(p.z - z) < 1f) { turn = p.y; return "CityBlockPool"; }
            return model;
        }
    }
}
