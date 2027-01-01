using System.Collections.Generic;
using CameraView;
using Ranch;
using UnityEngine;

namespace Rider
{
    /// <summary>
    /// Leaves lying on the ground in fall (B1915; user, Dec 29, 2026: "Leaves gather randomly on the ground in fall"). They fall under
    /// the broadleaf trees and the wind gathers them in drifts against curbs, walls, steps and fences near those trees. Where each
    /// patch lies is random, and another place every year. A few lie there on the first day of fall and more each day until the
    /// tenth; the winter snow covers them.
    /// Only the ground within 45 m of you has any: 16 m squares, made a few patches a frame as you come near and dropped behind you,
    /// one small mesh each (about 12,000 triangles in all at the most, one 1 MB texture), without shadows of their own, so an old
    /// iPad and a warm phone hardly notice. None lie under a roof, on water, or on anyone.
    /// </summary>
    public class FallenLeaves : MonoBehaviour
    {
        const float Cell = 16f, Reach = 45f, Drop = 62f;
        const int RaysAFrame = 90;                                       // ground probes; a patch takes about 25
        const float Lift = 0.012f;

        class Square { public GameObject go; public Mesh mesh; public int stage; }

        readonly Dictionary<(int, int), Square> squares = new Dictionary<(int, int), Square>();
        readonly List<Canopy.Tree> trees = new List<Canopy.Tree>();
        readonly List<Vector3> verts = new List<Vector3>(), normals = new List<Vector3>();
        readonly List<Vector2> uvs = new List<Vector2>();
        readonly List<int> tris = new List<int>();
        static Material mat;
        IEnumerator<int> work;
        (int, int) working;
        float lookAt, matAt;

        void Update()
        {
            int stage = Seasons.Now == Seasons.Season.Fall && RanchClock.Instance != null ? Mathf.Clamp(Seasons.DayOfSeason(RanchClock.Instance.day), 1, 10) : 0;
            if (stage == 0) { if (squares.Count > 0) Clear(); return; }
            if (mat == null)
            {
                if (Time.unscaledTime < matAt) return;
                matAt = Time.unscaledTime + 3f;
                if (!MakeMaterial()) return;
            }
            Vector3 you = transform.position;
            if (work == null)
            {
                if (Time.time < lookAt) return;
                if (!Next(you, stage, out working)) { lookAt = Time.time + 0.5f; Forget(you); return; }
                work = Lay(working.Item1, working.Item2, stage, you.y);
            }
            int rays = 0;
            int budget = DeviceFit.HeatGuard.Lighter ? RaysAFrame / 3 : RaysAFrame;    // a warm or slow phone lays them more slowly (B2042)
            while (rays < budget)
            {
                if (!work.MoveNext()) { Finish(stage); work = null; break; }
                rays += work.Current;
            }
        }

        void OnDestroy() => Clear();

        void Clear()
        {
            foreach (var s in squares.Values) Free(s);
            squares.Clear();
            work = null;
        }

        static void Free(Square s) { if (s.go != null) Destroy(s.go); if (s.mesh != null) Destroy(s.mesh); }

        /// <summary>The nearest square in reach that has not been laid yet, or not since yesterday.</summary>
        bool Next(Vector3 you, int stage, out (int, int) best)
        {
            best = default;
            float least = float.MaxValue;
            int cx = Mathf.FloorToInt(you.x / Cell), cz = Mathf.FloorToInt(you.z / Cell), n = Mathf.CeilToInt(Reach / Cell);
            for (int x = cx - n; x <= cx + n; x++)
                for (int z = cz - n; z <= cz + n; z++)
                {
                    float d = new Vector2((x + 0.5f) * Cell - you.x, (z + 0.5f) * Cell - you.z).magnitude;
                    if (d > Reach || squares.TryGetValue((x, z), out var s) && s.stage == stage) continue;
                    if (d < least) { least = d; best = (x, z); }
                }
            return least < float.MaxValue;
        }

        void Forget(Vector3 you)
        {
            List<(int, int)> gone = null;
            foreach (var kv in squares)
                if (new Vector2((kv.Key.Item1 + 0.5f) * Cell - you.x, (kv.Key.Item2 + 0.5f) * Cell - you.z).magnitude > Drop) (gone ??= new List<(int, int)>()).Add(kv.Key);
            if (gone != null) foreach (var k in gone) { Free(squares[k]); squares.Remove(k); }
        }

        /// <summary>The trees' own leaf material (alpha-tested, two-sided, in the build with the right shader) with these leaves on it.</summary>
        static bool MakeMaterial()
        {
            var tex = Resources.Load<Texture2D>("Seasons/fallen_leaves_atlas");
            if (tex == null) return false;
            foreach (var m in Resources.FindObjectsOfTypeAll<Material>())
            {
                if (m == null || !m.name.StartsWith("leaf_cards") || !m.HasProperty("_BaseMap")) continue;
                mat = new Material(m) { name = "fallen_leaves", hideFlags = HideFlags.DontSave };
                mat.SetTexture("_BaseMap", tex);
                if (mat.HasProperty("_MainTex")) mat.SetTexture("_MainTex", tex);
                if (mat.HasProperty("_BaseColor")) mat.SetColor("_BaseColor", new Color(0.92f, 0.9f, 0.88f));
                if (mat.HasProperty("_Smoothness")) mat.SetFloat("_Smoothness", 0.08f);
                if (mat.HasProperty("_Cutoff")) mat.SetFloat("_Cutoff", 0.35f);
                if (mat.HasProperty("_BumpMap")) { mat.SetTexture("_BumpMap", null); mat.DisableKeyword("_NORMALMAP"); }
                return true;
            }
            return false;
        }

        // ------------------------------------------------------------------ laying

        static Terrain land;

        /// <summary>The open ground here: the terrain or paving, a step or a curb on it. Not a roof, a car, water, or anything alive.</summary>
        static bool Ground(float x, float z, out Vector3 at, out Vector3 up)
        {
            at = up = default;
            Vector3 p = new Vector3(x, 0f, z);
            if (land == null || !On(land, p))
            {
                land = null;
                foreach (var t in Terrain.activeTerrains) if (t != null && t.terrainData != null && On(t, p)) { land = t; break; }
                if (land == null) return false;
            }
            float y = land.GetPosition().y + land.SampleHeight(p);
            if (y < 0.4f || !Physics.Raycast(new Vector3(x, y + 1.7f, z), Vector3.down, out var hit, 2.6f, ~0, QueryTriggerInteraction.Ignore)) return false;
            if (hit.normal.y < 0.75f || hit.point.y > y + 0.75f || hit.collider.attachedRigidbody != null || !(hit.collider is TerrainCollider) && RanchHorse.Alive(hit.collider)) return false;
            at = hit.point;
            up = hit.normal;
            return true;
        }

        static bool On(Terrain t, Vector3 p)
        {
            Vector3 o = t.GetPosition(), s = t.terrainData.size;
            return p.x >= o.x && p.z >= o.z && p.x < o.x + s.x && p.z < o.z + s.z;
        }

        /// <summary>One square's leaves, a patch at a time; gives the number of probes each took.</summary>
        IEnumerator<int> Lay(int cx, int cz, int stage, float height)
        {
            verts.Clear(); normals.Clear(); uvs.Clear(); tris.Clear();
            int year = RanchClock.Instance != null ? Seasons.Year(RanchClock.Instance.day) : 1;
            var rng = new System.Random(cx * 73856093 ^ cz * 19349663 ^ year * 83492791);
            float R() => (float)rng.NextDouble();
            float much = Mathf.Lerp(0.18f, 1f, (stage - 1) / 9f);          // how much has come down by today
            float x0 = cx * Cell, z0 = cz * Cell;
            Canopy.Around(new Vector3(x0 + Cell / 2f, height, z0 + Cell / 2f), 30f, trees);
            trees.RemoveAll(t => t.needles);
            yield return 4;
            if (trees.Count == 0) yield break;                             // no leaves blow this far out into a field

            // Under the crowns. The number is per tree and thins toward the edge; only those that land in this square are laid here.
            foreach (var t in trees.ToArray())
            {
                float r = t.radius * 1.15f;
                if (t.at.x + r < x0 || t.at.x - r > x0 + Cell || t.at.z + r < z0 || t.at.z - r > z0 + Cell) continue;
                var own = new System.Random(Mathf.RoundToInt(t.at.x * 13f) ^ Mathf.RoundToInt(t.at.z * 29f) * 7919 ^ year);
                int patches = Mathf.RoundToInt(Mathf.Clamp(t.radius * t.radius * 0.42f, 4f, 20f)), loose = patches * 9;
                for (int i = 0; i < patches + loose; i++)
                {
                    float a = (float)own.NextDouble() * Mathf.PI * 2f, d = Mathf.Pow((float)own.NextDouble(), 0.6f) * r, when = (float)own.NextDouble();
                    float size = 0.75f + 0.75f * (float)own.NextDouble(), turn = (float)own.NextDouble() * 360f;
                    int look = own.Next(32);
                    float x = t.at.x + Mathf.Cos(a) * d, z = t.at.z + Mathf.Sin(a) * d;
                    if (when > much || x < x0 || x >= x0 + Cell || z < z0 || z >= z0 + Cell) continue;
                    if (i < patches) yield return Litter(x, z, size, turn, look & 1, null);
                    else yield return Leaf(x, z, turn, look);
                }
            }

            // Drifts: a random spot with something low and solid beside it, a curb, a wall, a fence board, gathers a line of leaves.
            for (int i = 0; i < 26; i++)
            {
                float x = x0 + R() * Cell, z = z0 + R() * Cell, when = R(), a = R() * 360f, size = 0.7f + 0.5f * R(), turn = R() * 360f;
                int look = rng.Next(32), pick = rng.Next(1 << 20);
                if (when > much * 0.9f || !Ground(x, z, out var g, out _)) { yield return 1; continue; }
                RaycastHit wall = default;
                bool found = false;
                for (int k = 0; k < 6 && !found; k++)
                    found = Physics.Raycast(g + Vector3.up * 0.07f, Quaternion.Euler(0f, a + k * 60f, 0f) * Vector3.forward, out wall, 2.2f, ~0, QueryTriggerInteraction.Ignore)
                            && Mathf.Abs(wall.normal.y) < 0.35f && !RanchHorse.Alive(wall.collider) && wall.collider.attachedRigidbody == null;
                if (!found || World.WorldCamp.WalledIn(g)) { yield return 9; continue; }
                Vector3 off = wall.normal; off.y = 0f; off.Normalize();
                Vector3 along = Vector3.Cross(Vector3.up, off);
                var more = new System.Random(pick);
                int run = 1 + more.Next(3);
                for (int k = 0; k < run; k++)
                {
                    Vector3 at = wall.point + off * (size * 0.36f) + along * ((k - (run - 1) / 2f) * size * 0.8f);
                    yield return 7 + Litter(at.x, at.z, size, turn + k * 97f, (look + k) & 1, off);
                }
                for (int k = 0; k < 10; k++)
                {
                    float f = (float)more.NextDouble();
                    Vector3 at = wall.point + off * (0.08f + 1.2f * f * f) + along * (((float)more.NextDouble() - 0.5f) * (run + 1.2f) * size);
                    yield return Leaf(at.x, at.z, (float)more.NextDouble() * 360f, more.Next(32));
                }
            }
        }

        /// <summary>A litter of leaves laid over the ground on a 3 x 3 net, so it follows a slope or a curbstone's edge. against: the way out
        /// from a wall it lies along, or null.</summary>
        int Litter(float x, float z, float size, float turn, int which, Vector3? against)
        {
            if (!Ground(x, z, out var mid, out var up)) return 1;
            // Not under a roof, a porch or a bridge, and not in a house whose roof is only looks (B1780).
            if (World.WorldCamp.WalledIn(mid)) return 9;
            if (Physics.Raycast(mid + Vector3.up * 0.3f, Vector3.up, 25f, ~0, QueryTriggerInteraction.Ignore)) return 2;
            if (RanchWater.Surface(mid) > mid.y - 0.03f) return 2;
            Quaternion q = Quaternion.Euler(0f, turn, 0f);
            int first = verts.Count, rays = 2;
            var on = new bool[9];
            for (int j = 0; j < 3; j++)
                for (int i = 0; i < 3; i++)
                {
                    Vector3 p = new Vector3(mid.x, 0f, mid.z) + q * new Vector3((i - 1) * size * 0.5f, 0f, (j - 1) * size * 0.5f);
                    int n = j * 3 + i;
                    rays++;
                    on[n] = Ground(p.x, p.z, out var g, out var gn) && Mathf.Abs(g.y - mid.y) < 0.09f + size * 0.3f * (1f - up.y) * 4f;
                    // A corner up on the curb, in the wall or off an edge: that part of the litter is left out below.
                    verts.Add((on[n] ? g : new Vector3(p.x, mid.y, p.z)) + Vector3.up * (Lift + (first % 7) * 0.0015f));
                    normals.Add(on[n] ? gn : up);
                    uvs.Add(new Vector2((which + 0.004f + i * 0.496f) * 0.5f, (0.004f + j * 0.496f) * 0.5f));
                }
            int laid = 0;
            for (int j = 0; j < 2; j++)
                for (int i = 0; i < 2; i++)
                {
                    int a = j * 3 + i;
                    if (!on[a] || !on[a + 1] || !on[a + 3] || !on[a + 4]) continue;
                    int v = first + a;
                    tris.Add(v); tris.Add(v + 3); tris.Add(v + 1);
                    tris.Add(v + 1); tris.Add(v + 3); tris.Add(v + 4);
                    laid++;
                }
            if (laid == 0) { verts.RemoveRange(first, 9); normals.RemoveRange(first, 9); uvs.RemoveRange(first, 9); }
            return rays;
        }

        /// <summary>One leaf, curled up a little at one side.</summary>
        int Leaf(float x, float z, float turn, int look)
        {
            if (!Ground(x, z, out var g, out var up)) return 1;
            if (Physics.Raycast(g + Vector3.up * 0.3f, Vector3.up, 25f, ~0, QueryTriggerInteraction.Ignore)) return 2;
            if (RanchWater.Surface(g) > g.y - 0.03f) return 2;
            float half = 0.055f + 0.025f * ((look * 7 % 11) / 10f), curl = 0.012f + 0.03f * ((look * 5 % 9) / 8f);
            Quaternion q = Quaternion.FromToRotation(Vector3.up, up) * Quaternion.Euler(0f, turn, 0f);
            Vector3 r = q * Vector3.right * half, f = q * Vector3.forward * half;
            int v = verts.Count;
            Vector3 c = g + up * Lift;
            verts.Add(c - r - f); verts.Add(c + r - f + up * curl); verts.Add(c + r + f + up * curl); verts.Add(c - r + f);
            for (int k = 0; k < 4; k++) normals.Add(up);
            float u0 = (look % 8) / 8f, v0 = 1f - (look / 8 + 1) / 8f;
            const float s = 1f / 8f, m = 0.004f;
            uvs.Add(new Vector2(u0 + m, v0 + m)); uvs.Add(new Vector2(u0 + s - m, v0 + m)); uvs.Add(new Vector2(u0 + s - m, v0 + s - m)); uvs.Add(new Vector2(u0 + m, v0 + s - m));
            tris.Add(v); tris.Add(v + 2); tris.Add(v + 1);
            tris.Add(v); tris.Add(v + 3); tris.Add(v + 2);
            return 2;
        }

        void Finish(int stage)
        {
            if (squares.TryGetValue(working, out var old)) Free(old);
            var s = new Square { stage = stage };
            squares[working] = s;
            if (tris.Count == 0) return;
            s.mesh = new Mesh { name = "Fallen leaves", hideFlags = HideFlags.DontSave };
            Vector3 o = new Vector3(working.Item1 * Cell, verts[0].y, working.Item2 * Cell);      // near its own middle, so far out in the world it stays exact
            for (int i = 0; i < verts.Count; i++) verts[i] -= o;
            s.mesh.SetVertices(verts);
            s.mesh.SetNormals(normals);
            s.mesh.SetUVs(0, uvs);
            s.mesh.SetTriangles(tris, 0);
            s.mesh.RecalculateBounds();
            s.go = new GameObject("Fallen leaves") { hideFlags = HideFlags.DontSave };
            s.go.transform.position = o;
            s.go.AddComponent<MeshFilter>().sharedMesh = s.mesh;
            var r = s.go.AddComponent<MeshRenderer>();
            r.sharedMaterial = mat;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
        }

        /// <summary>For the build's stills: the leaves of this day of fall around a spot. The caller destroys the object it returns.</summary>
        public static GameObject Still(Vector3 at, int day)
        {
            if (mat == null && !MakeMaterial()) return null;
            var hold = new GameObject("Fallen leaves still") { hideFlags = HideFlags.DontSave };
            var me = hold.AddComponent<FallenLeaves>();
            while (me.Next(at, day, out me.working))
            {
                var w = me.Lay(me.working.Item1, me.working.Item2, day, at.y);
                while (w.MoveNext()) { }
                me.Finish(day);
            }
            foreach (var s in me.squares.Values) if (s.go != null) s.go.transform.SetParent(hold.transform, true);
            return hold;
        }
    }
}
