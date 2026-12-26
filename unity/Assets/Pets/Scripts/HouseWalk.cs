using System.Collections;
using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Pets
{
    /// <summary>
    /// Where a pet can walk in the ranch house: a grid of 15 cm squares over both floors and the stairs, found by looking
    /// down from above and leaving out every square a wall or a piece of furniture is too near to. Each square knows how
    /// far it is from the nearest edge, so a Great Dane keeps clear of corners a kitten can cut.
    /// Tested on the house's own model: all three ground floor rooms, the hall, the mudroom, the stairs and upstairs join up.
    /// </summary>
    public class HouseWalk
    {
        public const float Cell = 0.15f;
        const float BodyRadius = 0.16f, Climb = 0.32f;

        // House floors and stairs, in the house's own space (Assets/Ranch/Data/house.json; x is mirrored there).
        const float Ground = 0.72f, Upstairs = 3.3f;
        static readonly Rect Stairs = Rect.MinMaxRect(-1.1f, -2.45f, 0f, 1.4f);

        struct Node { public Vector3 at; public int i, j; public int edge; public int[] next; }

        readonly Transform house;
        readonly List<Node> nodes = new List<Node>();
        readonly List<int> main = new List<int>();
        int nx, nz;
        float x0, z0;
        int[] low, high;
        public bool Ready { get; private set; }
        public int Count => main.Count;

        public HouseWalk(RanchHouse h) { house = h.transform; }

        static readonly RaycastHit[] hits = new RaycastHit[16];

        /// <summary>The first solid thing under a point that is not a person or a pet; NaN when there is none.</summary>
        static bool Floor(Vector3 from, float reach, out float y)
        {
            y = 0f;
            int n = Physics.RaycastNonAlloc(from, Vector3.down, hits, reach, ~0, QueryTriggerInteraction.Ignore);
            float best = float.MaxValue;
            for (int k = 0; k < n; k++)
            {
                if (hits[k].distance >= best || Moving(hits[k].collider)) continue;
                best = hits[k].distance;
                y = hits[k].point.y;
            }
            return best < float.MaxValue;
        }

        static bool Moving(Collider c) => c is CharacterController || c.attachedRigidbody != null || c.GetComponentInParent<RanchPlayer>() != null || c.GetComponentInParent<RanchDoor>() != null;

        static readonly Collider[] near = new Collider[16];
        static bool Free(Vector3 at)
        {
            int n = Physics.OverlapCapsuleNonAlloc(at + Vector3.up * 0.39f, at + Vector3.up * 0.5f, BodyRadius, near, ~0, QueryTriggerInteraction.Ignore);
            for (int k = 0; k < n; k++) if (!Moving(near[k])) return false;
            return true;
        }

        /// <summary>Looks the house over, a few hundred squares a frame.</summary>
        public IEnumerator Build(RanchHouse h, int perFrame)
        {
            Vector3 min = Vector3.positiveInfinity, max = Vector3.negativeInfinity;
            for (int r = 0; r < h.roomMin.Length; r++) { min = Vector3.Min(min, h.roomMin[r]); max = Vector3.Max(max, h.roomMax[r]); }
            x0 = min.x; z0 = min.z;
            nx = Mathf.CeilToInt((max.x - min.x) / Cell); nz = Mathf.CeilToInt((max.z - min.z) / Cell);
            low = new int[nx * nz]; high = new int[nx * nz];
            int looked = 0;
            for (int i = 0; i < nx; i++)
                for (int j = 0; j < nz; j++)
                {
                    low[i * nz + j] = high[i * nz + j] = -1;
                    var p = new Vector3(x0 + (i + 0.5f) * Cell, 0f, z0 + (j + 0.5f) * Cell);
                    bool ground = false, up = false;
                    for (int r = 0; r < h.roomMin.Length; r++)
                    {
                        if (p.x < h.roomMin[r].x || p.x > h.roomMax[r].x || p.z < h.roomMin[r].z || p.z > h.roomMax[r].z) continue;
                        ground = true;
                        if (h.roomMax[r].y > 5f) up = true;
                    }
                    if (!ground) continue;
                    bool stairs = Stairs.Contains(new Vector2(p.x, p.z));
                    // Upstairs from under its ceiling; downstairs from under the tops of the doorways; the stairs from between.
                    float upY = float.NaN;
                    if (up) upY = Add(p, 5f, stairs, i, j, high);
                    float downY = stairs ? 3f : 1.95f;
                    if (float.IsNaN(upY) || upY > downY) Add(p, downY, stairs, i, j, low);
                    if (perFrame > 0 && ++looked >= perFrame) { looked = 0; yield return null; }
                }
            Link();
            Ready = main.Count > 100;
            Debug.Log($"[Pets] ranch house: {nodes.Count} squares to stand on, {main.Count} joined up");
        }

        float Add(Vector3 p, float from, bool stairs, int i, int j, int[] level)
        {
            var top = house.TransformPoint(new Vector3(p.x, from, p.z));
            if (!Floor(top, from, out float y)) return float.NaN;
            float ly = y - house.position.y;
            bool floor = Mathf.Abs(ly - Ground) < 0.12f || Mathf.Abs(ly - Upstairs) < 0.12f || (stairs && ly > Ground && ly < Upstairs + 0.05f);
            if (!floor) return ly;
            var at = new Vector3(top.x, y, top.z);
            if (!Free(at)) return ly;
            level[i * nz + j] = nodes.Count;
            nodes.Add(new Node { at = at, i = i, j = j });
            return ly;
        }

        static readonly int[] Di = { 1, -1, 0, 0, 1, 1, -1, -1 }, Dj = { 0, 0, 1, -1, 1, -1, 1, -1 };

        int Beside(int n, int d)
        {
            int i = nodes[n].i + Di[d], j = nodes[n].j + Dj[d];
            if (i < 0 || j < 0 || i >= nx || j >= nz) return -1;
            int a = low[i * nz + j], b = high[i * nz + j];
            if (a >= 0 && Mathf.Abs(nodes[a].at.y - nodes[n].at.y) < Climb) return a;
            if (b >= 0 && Mathf.Abs(nodes[b].at.y - nodes[n].at.y) < Climb) return b;
            return -1;
        }

        void Link()
        {
            int count = nodes.Count;
            var links = new int[count][];
            for (int n = 0; n < count; n++)
            {
                var l = new int[8];
                for (int d = 0; d < 8; d++) l[d] = Beside(n, d);
                for (int d = 4; d < 8; d++)          // a corner is cut only when both squares beside it are free
                    if (l[Di[d] > 0 ? 0 : 1] < 0 || l[Dj[d] > 0 ? 2 : 3] < 0) l[d] = -1;
                links[n] = l;
            }
            for (int n = 0; n < count; n++) { var v = nodes[n]; v.next = links[n]; nodes[n] = v; }

            // The biggest piece that joins up is the house; a pocket behind a bookshelf is not.
            var part = new int[count];
            int parts = 0, best = 0, bestSize = 0;
            var queue = new Queue<int>();
            for (int s = 0; s < count; s++)
            {
                if (part[s] != 0) continue;
                part[s] = ++parts;
                int size = 0;
                queue.Enqueue(s);
                while (queue.Count > 0)
                {
                    int n = queue.Dequeue(); size++;
                    for (int d = 0; d < 4; d++) { int k = links[n][d]; if (k >= 0 && part[k] == 0) { part[k] = parts; queue.Enqueue(k); } }
                }
                if (size > bestSize) { bestSize = size; best = parts; }
            }
            // How many squares to the nearest edge.
            var edge = new int[count];
            for (int n = 0; n < count; n++)
            {
                if (part[n] != best) continue;
                main.Add(n);
                bool rim = false;
                for (int d = 0; d < 4; d++) if (links[n][d] < 0) rim = true;
                if (rim) { edge[n] = 1; queue.Enqueue(n); }
            }
            while (queue.Count > 0)
            {
                int n = queue.Dequeue();
                for (int d = 0; d < 4; d++) { int k = links[n][d]; if (k >= 0 && edge[k] == 0) { edge[k] = edge[n] + 1; queue.Enqueue(k); } }
            }
            for (int n = 0; n < count; n++) { var v = nodes[n]; v.edge = edge[n]; nodes[n] = v; }
        }

        /// <summary>Room to every side of a square, in meters.</summary>
        static float Room(int edge) => (edge - 0.5f) * Cell + BodyRadius;

        int Nearest(Vector3 at, float room)
        {
            int best = -1; float bd = float.MaxValue;
            foreach (int n in main)
            {
                var d = nodes[n].at - at;
                float s = d.x * d.x + d.z * d.z + d.y * d.y * 4f;
                if (Room(nodes[n].edge) < room) s += 4f;
                if (s < bd) { bd = s; best = n; }
            }
            return best;
        }

        /// <summary>The nearest free place to a point with this much room round it.</summary>
        public Vector3 Near(Vector3 at, float room) { int n = Nearest(at, room); return n < 0 ? at : nodes[n].at; }

        /// <summary>Any free place with this much room round it (or the roomiest of thirty tries), never on the stairs.</summary>
        public Vector3 Anywhere(float room)
        {
            int best = main[0];
            for (int k = 0; k < 30; k++)
            {
                int n = main[Random.Range(0, main.Count)];
                float y = nodes[n].at.y - house.position.y;
                if (Mathf.Abs(y - Ground) > 0.12f && Mathf.Abs(y - Upstairs) > 0.12f) continue;
                if (nodes[n].edge > nodes[best].edge) best = n;
                if (Room(nodes[n].edge) >= room) return nodes[n].at;
            }
            return nodes[best].at;
        }

        float[] cost; int[] came; int[] seen; int run;

        /// <summary>The way from one place to another for a pet of this half width; false when there is none.</summary>
        public bool Way(Vector3 from, Vector3 to, float half, List<Vector3> path)
        {
            path.Clear();
            int a = Nearest(from, 0f), b = Nearest(to, 0f);
            if (a < 0 || b < 0) return false;
            if (cost == null) { cost = new float[nodes.Count]; came = new int[nodes.Count]; seen = new int[nodes.Count]; }
            run++;
            var open = new SortedSet<(float f, int n)>();
            cost[a] = 0f; came[a] = -1; seen[a] = run;
            open.Add((0f, a));
            var end = nodes[b].at;
            bool found = false;
            while (open.Count > 0)
            {
                var top = open.Min;
                open.Remove(top);
                int n = top.n;
                if (n == b) { found = true; break; }
                if (top.f > cost[n] + Vector3.Distance(nodes[n].at, end) + 0.001f) continue;
                for (int d = 0; d < 8; d++)
                {
                    int k = nodes[n].next[d];
                    if (k < 0) continue;
                    // Tight squares cost a big dog more, so it takes the middle of a doorway and goes round a chair.
                    float room = Room(nodes[k].edge), tight = room < half ? 1f + (half - room) * 14f : 1f;
                    float c = cost[n] + Vector3.Distance(nodes[n].at, nodes[k].at) * tight + (nodes[k].edge == 1 ? 0.06f : 0f);
                    if (seen[k] == run && c >= cost[k]) continue;
                    seen[k] = run; cost[k] = c; came[k] = n;
                    open.Add((c + Vector3.Distance(nodes[k].at, end), k));
                }
            }
            if (!found) return false;
            var steps = new List<int>();
            for (int n = b; n >= 0; n = came[n]) steps.Add(n);
            steps.Reverse();
            // Straight lines where the floor is level and free.
            int at = 0;
            while (at < steps.Count - 1)
            {
                int far = at + 1;
                for (int k = Mathf.Min(steps.Count - 1, at + 40); k > at + 1; k--) if (Straight(steps[at], steps[k], half)) { far = k; break; }
                path.Add(nodes[steps[far]].at);
                at = far;
            }
            if (path.Count == 0) path.Add(end);
            return true;
        }

        bool Straight(int a, int b, float half)
        {
            Vector3 p = nodes[a].at, q = nodes[b].at;
            if (Mathf.Abs(p.y - q.y) > 0.06f) return false;
            int need = Mathf.Min(2, Mathf.Min(nodes[a].edge, nodes[b].edge));
            float d = Vector3.Distance(p, q);
            int n = Mathf.CeilToInt(d / (Cell * 0.5f));
            for (int k = 1; k < n; k++)
            {
                var l = house.InverseTransformPoint(Vector3.Lerp(p, q, k / (float)n));
                int i = Mathf.FloorToInt((l.x - x0) / Cell), j = Mathf.FloorToInt((l.z - z0) / Cell);
                if (i < 0 || j < 0 || i >= nx || j >= nz) return false;
                int c = low[i * nz + j];
                if (c < 0 || Mathf.Abs(nodes[c].at.y - p.y) > 0.1f) c = high[i * nz + j];
                if (c < 0 || Mathf.Abs(nodes[c].at.y - p.y) > 0.1f || nodes[c].edge < need) return false;
            }
            return true;
        }
    }
}
