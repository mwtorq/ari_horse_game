using System.Collections.Generic;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace CameraView
{
    /// <summary>
    /// Where the leafy part of each tree is, so the camera can keep out of branches (B561). Trees only have a
    /// trunk collider (the horse rides under the crowns), so a ray never sees the leaves: this keeps a rough
    /// shape for each crown instead. Broadleaf crowns are upright cylinders from the lowest branches to the top,
    /// pines are cones. The sizes were measured from the tree models in Blender (Dec 23, 2026).
    /// World trees come from the terrain tiles near the camera (indexed the first time the camera comes near a
    /// tile, and dropped again when many tiles are held); the ranch's own trees from their trunk colliders.
    /// </summary>
    public static class Canopy
    {
        struct Crown
        {
            public float x, z, low, high, r, ground, trunk;
            public bool cone;
        }

        // Model sizes in meters at scale 1: lowest leafy height, top, crown radius (at its base for pines). The radius
        // is where 90% of the leaves are inside (the first try used the median and the CI still showed leaves
        // filling the frame under the yard tree).
        static void Shape(string kind, out float low, out float high, out float r, out bool cone)
        {
            cone = false;
            switch (kind)
            {
                case "TreeA": low = 1.6f; high = 13.3f; r = 6.2f; return;
                case "TreeB": low = 1.6f; high = 14.5f; r = 7.4f; return;
                case "TreeC": low = 1.3f; high = 11.2f; r = 6.0f; return;
                case "TreeStreet": low = 2.3f; high = 7.0f; r = 2.0f; return;
                case "TreePark": low = 3.9f; high = 11.0f; r = 5.6f; return;
                case "TreeHero": low = 1.6f; high = 14.0f; r = 7.1f; return;
                case "TreeFarA": case "AutumnA": low = 1.6f; high = 15.0f; r = 7.6f; return;
                case "TreeFarB": low = 1.3f; high = 12.3f; r = 8.0f; return;
                case "Juniper": low = 0.7f; high = 4.3f; r = 2.2f; return;
                case "PineA": low = 3.1f; high = 19.6f; r = 3.6f; cone = true; return;
                case "PineB": low = 2.4f; high = 15.6f; r = 3.2f; cone = true; return;
            }
            bool pine = kind.Contains("Pine");
            low = pine ? 1.0f : 1.6f; high = pine ? 16f : 13f; r = pine ? 3.4f : 6.8f; cone = pine;
        }

        static readonly HashSet<string> Kinds = new HashSet<string> { "TreeA", "TreeB", "TreeC", "TreeStreet", "TreePark", "TreeHero", "TreeFarA", "TreeFarB", "AutumnA", "PineA", "PineB" };
        /// <summary>Trees placed as objects that were found (for the CI log).</summary>
        public static int Count { get; private set; }

        const float Cell = 16f;              // a crown is never wider than 8 m in radius, so 2 x 2 cells cover it
        const int MaxTiles = 12;             // terrain tiles held at once before the index starts over
        static readonly Dictionary<long, List<Crown>> cells = new Dictionary<long, List<Crown>>();
        static readonly HashSet<Terrain> tiles = new HashSet<Terrain>();
        static bool ranchDone, hooked;
        static float nextLook;
        internal static void LookNow() { nextLook = -1f; }

        static long Key(int cx, int cz) => ((long)cx << 32) ^ (uint)cz;

        static void Add(float x, float z, float ground, string kind, float width, float height)
        {
            if (kind == "Sagebrush") return;                          // knee-high brush has no crown or trunk to keep clear of (B1984)
            Shape(kind, out float low, out float high, out float r, out bool cone);
            var c = new Crown
            {
                x = x, z = z,
                low = ground + low * height,
                high = ground + high * height,
                r = Mathf.Min(8f, r * width),
                ground = ground,
                trunk = Mathf.Clamp(0.32f * width, 0.2f, 0.7f),     // the trunk's radius near the ground
                cone = cone,
            };
            long k = Key(Mathf.FloorToInt(x / Cell), Mathf.FloorToInt(z / Cell));
            if (!cells.TryGetValue(k, out var list)) cells[k] = list = new List<Crown>(8);
            list.Add(c);
        }

        static readonly List<(Vector3 at, string kind, float w, float h)> placed = new List<(Vector3 at, string kind, float w, float h)>();

        static void Clear()
        {
            placed.Clear();
            cells.Clear();
            tiles.Clear();
            ranchDone = false;
            Count = 0;
        }

        /// <summary>Indexes the trees near a point: the ranch's trees once, terrain tiles as the camera reaches them.</summary>
        static void Prepare(Vector3 near)
        {
            if (!hooked) { hooked = true; SceneManager.sceneLoaded += (s, m) => Clear(); }
            if (!ranchDone)
            {
                ranchDone = true;
                // Every placed tree, by its holder's name (the model's name). Far ranch trees have no collider, so
                // looking only at trunk colliders (the first try) missed them and the camera sat in their leaves.
                foreach (var t in Object.FindObjectsByType<Transform>(FindObjectsSortMode.None))
                {
                    if (t == null || !Kinds.Contains(t.name)) continue;
                    if (t.parent != null && Kinds.Contains(t.parent.name)) continue;      // the model inside a holder
                    Add(t.position.x, t.position.z, t.position.y, t.name, t.lossyScale.x, t.lossyScale.y);
                    placed.Add((t.position, t.name, t.lossyScale.x, t.lossyScale.y));
                    Count++;
                }
            }
            // Real time: it also moves in the editor's CI stills, where the game clock stands still (the town still had the
            // camera in a street tree's leaves because the town tile was never looked at).
            if (ViewSolver.Now < nextLook) return;
            nextLook = ViewSolver.Now + 0.5f;
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null || tiles.Contains(t)) continue;
                Vector3 o = t.GetPosition(), size = t.terrainData.size;
                const float margin = 40f;
                if (near.x < o.x - margin || near.x > o.x + size.x + margin || near.z < o.z - margin || near.z > o.z + size.z + margin) continue;
                if (tiles.Count >= MaxTiles)
                {
                    // Start the terrain part over, but keep the placed trees: dropping them (as this did) left the
                    // camera in the ranch's and town's leaves again after any long ride or drive (CI run 51391866932).
                    cells.Clear();
                    tiles.Clear();
                    foreach (var pt in placed) Add(pt.at.x, pt.at.z, pt.at.y, pt.kind, pt.w, pt.h);
                }
                tiles.Add(t);
                var td = t.terrainData;
                var protos = td.treePrototypes;
                var names = new string[protos.Length];
                for (int i = 0; i < protos.Length; i++) names[i] = protos[i].prefab != null ? protos[i].prefab.name : "";
                foreach (var inst in td.treeInstances)
                {
                    if (inst.prototypeIndex < 0 || inst.prototypeIndex >= names.Length) continue;
                    float x = o.x + inst.position.x * size.x, z = o.z + inst.position.z * size.z;
                    float ground = o.y + t.SampleHeight(new Vector3(x, 0f, z));
                    Add(x, z, ground, names[inst.prototypeIndex], inst.widthScale, inst.heightScale);
                }
            }
        }

        /// <summary>A tree near a spot, for the leaves on the ground (B1915).</summary>
        public struct Tree { public Vector3 at; public float radius; public bool needles; }

        /// <summary>The trees whose trunks stand within this distance.</summary>
        public static void Around(Vector3 p, float reach, List<Tree> found)
        {
            found.Clear();
            Prepare(p);
            int x0 = Mathf.FloorToInt((p.x - reach) / Cell), x1 = Mathf.FloorToInt((p.x + reach) / Cell);
            int z0 = Mathf.FloorToInt((p.z - reach) / Cell), z1 = Mathf.FloorToInt((p.z + reach) / Cell);
            for (int cx = x0; cx <= x1; cx++)
                for (int cz = z0; cz <= z1; cz++)
                    if (cells.TryGetValue(Key(cx, cz), out var list))
                        foreach (var c in list)
                            if ((c.x - p.x) * (c.x - p.x) + (c.z - p.z) * (c.z - p.z) < reach * reach)
                                found.Add(new Tree { at = new Vector3(c.x, c.ground, c.z), radius = c.r, needles = c.cone });
        }

        /// <summary>How deep a point is inside a tree crown, in meters (0 when it is in the open).</summary>
        public static float Depth(Vector3 p)
        {
            int cx = Mathf.FloorToInt((p.x - Cell * 0.5f) / Cell), cz = Mathf.FloorToInt((p.z - Cell * 0.5f) / Cell);
            float deepest = 0f;
            for (int i = 0; i < 2; i++)
                for (int j = 0; j < 2; j++)
                {
                    if (!cells.TryGetValue(Key(cx + i, cz + j), out var list)) continue;
                    for (int n = 0; n < list.Count; n++)
                    {
                        Crown c = list[n];
                        if (p.y < c.low || p.y > c.high) continue;
                        float r = c.cone ? c.r * (1f - (p.y - c.low) / (c.high - c.low)) : c.r;
                        float dx = p.x - c.x, dz = p.z - c.z;
                        float d2 = dx * dx + dz * dz;
                        if (d2 >= r * r) continue;
                        float depth = r - Mathf.Sqrt(d2);
                        if (depth > deepest) deepest = depth;
                    }
                }
            return deepest;
        }

        /// <summary>The distance out along dir (up to length) at which a ball of radius ball would touch a tree
        /// trunk (B1407). Terrain trees have no colliders, so the camera went straight into trunks in a wood.</summary>
        public static float TrunkFree(Vector3 focus, Vector3 dir, float length, float ball)
        {
            Prepare(focus);
            if (cells.Count == 0) return length;
            Vector3 end = focus + dir * length;
            int x0 = Mathf.FloorToInt((Mathf.Min(focus.x, end.x) - 1f) / Cell), x1 = Mathf.FloorToInt((Mathf.Max(focus.x, end.x) + 1f) / Cell);
            int z0 = Mathf.FloorToInt((Mathf.Min(focus.z, end.z) - 1f) / Cell), z1 = Mathf.FloorToInt((Mathf.Max(focus.z, end.z) + 1f) / Cell);
            float best = length;
            Vector2 o = new Vector2(focus.x, focus.z), v = new Vector2(dir.x, dir.z);
            float vv = v.sqrMagnitude;
            if (vv < 1e-6f) return length;
            for (int cx = x0; cx <= x1; cx++)
                for (int cz = z0; cz <= z1; cz++)
                {
                    if (!cells.TryGetValue(Key(cx, cz), out var list)) continue;
                    for (int n = 0; n < list.Count; n++)
                    {
                        Crown c = list[n];
                        float rr = c.trunk + ball;
                        // Ray against the trunk's circle on the ground plane: |o + v t - centre| = rr.
                        Vector2 w = o - new Vector2(c.x, c.z);
                        float b = Vector2.Dot(w, v), cc = w.sqrMagnitude - rr * rr;
                        float disc = b * b - vv * cc;
                        if (disc < 0f) continue;
                        float t = (-b - Mathf.Sqrt(disc)) / vv;
                        if (t < 0f) { if (cc < 0f) continue; else continue; }     // behind, or the rider is at the trunk already
                        if (t >= best) continue;
                        float y = focus.y + dir.y * t;
                        if (y < c.ground - 0.5f || y > c.low + 1.5f) continue;   // above the trunk, inside the crown
                        best = t;
                    }
                }
            return best;
        }

        /// <summary>How much of the sight line from focus out along dir (length metres) runs through leaves,
        /// 0 (clear) to about 1.65 (all leaves), weighted toward the camera's end, where branches fill the frame.</summary>
        public static float Blocked(Vector3 focus, Vector3 dir, float length)
        {
            Prepare(focus);
            if (cells.Count == 0) return 0f;
            float sum = 0f;
            sum += Depth(focus + dir * (length * 0.45f)) > 0f ? 0.15f : 0f;
            sum += Depth(focus + dir * (length * 0.65f)) > 0f ? 0.2f : 0f;
            sum += Depth(focus + dir * (length * 0.85f)) > 0f ? 0.25f : 0f;
            Vector3 cam = focus + dir * length;
            sum += Depth(cam) > 0f ? 0.4f : 0f;
            // Leaves just in front of the camera fill the frame even when the line to the rider is clear (the yard
            // tree still, run 51276257883: camera 0 m deep in leaves, frame half leaves). Look at the near part
            // of the view: ahead, ahead-left, ahead-right and ahead-up.
            Vector3 ahead = -dir;
            Vector3 side = Vector3.Cross(Vector3.up, ahead);
            side = side.sqrMagnitude > 0.001f ? side.normalized : Vector3.right;
            Vector3 near = cam + ahead * 1.4f;
            sum += Depth(near) > 0f ? 0.2f : 0f;
            sum += Depth(near + side * 1.3f + Vector3.up * 0.5f) > 0f ? 0.15f : 0f;
            sum += Depth(near - side * 1.3f + Vector3.up * 0.5f) > 0f ? 0.15f : 0f;
            sum += Depth(near + Vector3.up * 1.1f) > 0f ? 0.15f : 0f;
            return sum;
        }

        /// <summary>The farthest distance out along dir, up to length, where the camera is out of the leaves
        /// (never nearer than shortest; shortest itself when the rider is deep under a crown).</summary>
        public static float FreeDistance(Vector3 focus, Vector3 dir, float length, float shortest)
        {
            if (cells.Count == 0) return length;
            for (float d = length; d > shortest; d -= 0.35f)
                if (Depth(focus + dir * d) <= 0f) return d;
            return Mathf.Min(length, shortest);
        }
    }
}
