using System.Collections.Generic;
using UnityEngine;

namespace Style
{
    /// <summary>Winter snow that horses and people visibly tromp through (user, Dec 23, 2026: "Horse/person noticeably
    /// tromp through it"): every step on snowy ground leaves a blue-shaded print and kicks up a puff of snow.
    /// Memory is fixed and small for the 3 GB iPad (user: "Do not maintain the tracks memory for long for the sake
    /// of ipad"): one mesh of 48 prints and one of 28 puffs, reused in a ring; a print fades in 9 seconds, a puff in
    /// under a second, and nothing is kept after that. Only walkers near the camera leave tracks.
    /// Runs in winter while the drawn style shows its snow (SnowInClassic lets the classic look join once it has snow).</summary>
    [DefaultExecutionOrder(110)]        // after RanchHoofIK (100), so the snow lies round the hooves as they are drawn
    public class SnowTracks : MonoBehaviour
    {
        /// <summary>Set true by the seasons code once the classic look also shows snow in winter.</summary>
        public static bool SnowInClassic;

        const int Prints = 48, Puffs = 28;
        const float PrintLife = 9f, PuffLife = 0.75f, Reach = 45f;

        class Walker
        {
            public Transform t;
            public Ranch.RanchHorse horse;      // null for a person on foot
            public Vector3 last;
            public int step;
            public Terrain snow;                // the snowy land it stands on, or null
            public List<Hoof> hooves;
        }

        class Hoof { public Transform t; public float sole, ahead; }      // ahead: from the hoof's bone to the middle of its sole

        // The snow around a standing hoof (B1984): the hoof has broken through, so it stands in a hole with a shaded inside, and
        // the snow it pushed out lies around it in a low uneven collar that runs out into the smooth snow. One mesh of
        // these for the hooves nearest the camera, shaded here by the sun's direction. The shader writes no
        // depth, so each collar is built from its far side to its near side: the near rim covers the hoof and the far rim.
        const int Feet = 40, Sides = 28, Rings = 8;          // fewer made sharp little peaks
        const float FeetReach = 28f;
        static readonly float[] RingAt = { 0.048f, 0.060f, 0.074f, 0.092f, 0.116f, 0.147f, 0.188f, 0.242f };      // meters from the middle of the hoof
        static readonly float[] RingUp = { 0.016f, 0.040f, 0.052f, 0.050f, 0.037f, 0.021f, 0.009f, 0.001f };
        static readonly float[] RingSeen = { 1f, 1f, 1f, 0.93f, 0.74f, 0.46f, 0.19f, 0f };
        Mesh feetMesh;
        GameObject feetGo;
        readonly Vector3[] feetVerts = new Vector3[Feet * Sides * Rings];
        readonly Color32[] feetCols = new Color32[Feet * Sides * Rings];
        static readonly float[] heights = new float[Sides * Rings];
        static readonly RaycastHit[] hits = new RaycastHit[16];

        readonly List<Walker> walkers = new List<Walker>();
        float nextLook, nextSeason;
        bool winter;
        Ranch.RanchPlayer player;

        Mesh printMesh, puffMesh;
        readonly Vector3[] printVerts = new Vector3[Prints * 4];
        readonly Color32[] printCols = new Color32[Prints * 4];
        readonly float[] printBorn = new float[Prints];
        readonly Vector3[] puffVerts = new Vector3[Puffs * 4];
        readonly Color32[] puffCols = new Color32[Puffs * 4];
        readonly float[] puffBorn = new float[Puffs];
        readonly Vector3[] puffAt = new Vector3[Puffs], puffGo = new Vector3[Puffs];
        readonly float[] puffSize = new float[Puffs];
        int printNext, puffNext;
        bool printsLive, puffsLive;
        GameObject printGo, puffGo2;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Boot()
        {
            var go = new GameObject("SnowTracks");
            DontDestroyOnLoad(go);
            go.AddComponent<SnowTracks>();
        }

        void Start()
        {
            var shader = Resources.Load<Shader>("Style/SnowPrint");
            if (shader == null || !shader.isSupported) { enabled = false; return; }
            printMesh = Build(Prints, printVerts, printCols, out printGo, "Snow prints", shader, new Color(0.56f, 0.67f, 0.88f, 0.85f), 0.45f);
            puffMesh = Build(Puffs, puffVerts, puffCols, out puffGo2, "Snow puffs", shader, new Color(0.97f, 0.98f, 1f, 0.8f), 0.9f);
            feetMesh = Collars(feetVerts, feetCols, out feetGo, shader);
            for (int i = 0; i < Prints; i++) printBorn[i] = -100f;
            for (int i = 0; i < Puffs; i++) puffBorn[i] = -100f;
        }

        Mesh Build(int count, Vector3[] verts, Color32[] cols, out GameObject go, string name, Shader shader, Color color, float soft)
        {
            var mesh = new Mesh { name = name };
            mesh.MarkDynamic();
            var uv = new Vector2[count * 4];
            var tris = new int[count * 6];
            for (int i = 0; i < count; i++)
            {
                uv[i * 4] = new Vector2(0f, 0f); uv[i * 4 + 1] = new Vector2(1f, 0f);
                uv[i * 4 + 2] = new Vector2(1f, 1f); uv[i * 4 + 3] = new Vector2(0f, 1f);
                tris[i * 6] = i * 4; tris[i * 6 + 1] = i * 4 + 1; tris[i * 6 + 2] = i * 4 + 2;
                tris[i * 6 + 3] = i * 4; tris[i * 6 + 4] = i * 4 + 2; tris[i * 6 + 5] = i * 4 + 3;
            }
            mesh.vertices = verts;
            mesh.uv = uv;
            mesh.colors32 = cols;
            mesh.triangles = tris;
            mesh.bounds = new Bounds(Vector3.zero, Vector3.one * 20000f);     // world-space quads anywhere on the map
            go = new GameObject(name);
            go.transform.SetParent(transform, false);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mat = new Material(shader) { name = name };
            mat.SetColor("_Color", color);
            mat.SetFloat("_Soft", soft);
            mat.SetFloat("_Grounded", name == "Snow puffs" ? 0f : 1f);
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            mr.receiveShadows = false;
            go.SetActive(false);
            return mesh;
        }

        void Update()
        {
            float now = Time.time;
            if (now >= nextSeason)
            {
                nextSeason = now + 2f;
                winter = Rider.Seasons.Now == Rider.Seasons.Season.Winter && (StyleLook.On || SnowInClassic);
            }
            var cam = Camera.main;
            if (winter && cam != null)
            {
                if (now >= nextLook) { nextLook = now + 1.5f; Look(cam.transform.position); }
                for (int i = 0; i < walkers.Count; i++) Walk(walkers[i]);
            }
            else if (walkers.Count > 0) walkers.Clear();
            if (printsLive) FadePrints(now);
            if (puffsLive && cam != null) DrawPuffs(now, cam.transform);
        }

        void LateUpdate()
        {
            if (feetMesh == null) return;
            var cam = Camera.main;
            int n = winter && cam != null ? SettleFeet(walkers, cam.transform.position, feetVerts, feetCols) : 0;
            if (feetGo.activeSelf != n > 0) feetGo.SetActive(n > 0);
            if (n == 0) return;
            feetMesh.vertices = feetVerts;
            feetMesh.colors32 = feetCols;
        }

        Mesh Collars(Vector3[] verts, Color32[] cols, out GameObject go, Shader shader)
        {
            var mesh = Build(0, new Vector3[0], new Color32[0], out go, "Snow around the hooves", shader, new Color(0.97f, 0.98f, 1f, 1f), 1f);
            var uv = new Vector2[verts.Length];
            for (int i = 0; i < uv.Length; i++) uv[i] = new Vector2(0.5f, 0.5f);      // the middle of the shader's soft spot: all there
            var tris = new int[Feet * Sides * (Rings - 1) * 6];
            int t = 0;
            for (int f = 0; f < Feet; f++)
                for (int n = 0; n < Sides; n++)
                {
                    // Side 0 is the far one; then one step to either side in turn, up to the near one.
                    int k = (n & 1) == 0 ? n / 2 : Sides - 1 - n / 2;
                    bool far = k < Sides / 4 || k >= Sides - Sides / 4;
                    for (int m = 0; m < Rings - 1; m++)
                    {
                        int q = far ? Rings - 2 - m : m, a = (f * Sides + k) * Rings + q, b = (f * Sides + (k + 1) % Sides) * Rings + q;
                        tris[t++] = a; tris[t++] = a + 1; tris[t++] = b + 1;
                        tris[t++] = a; tris[t++] = b + 1; tris[t++] = b;
                    }
                }
            mesh.vertices = verts;
            mesh.uv = uv;
            mesh.colors32 = cols;
            mesh.triangles = tris;
            mesh.bounds = new Bounds(Vector3.zero, Vector3.one * 20000f);
            return mesh;
        }

        /// <summary>Lays the snow around every hoof that is down, for the horses near the eye. Returns how many hooves.</summary>
        static int SettleFeet(List<Walker> walkers, Vector3 eye, Vector3[] verts, Color32[] cols)
        {
            int n = 0;
            var sun = RenderSettings.sun;
            Vector3 light = sun != null && sun.transform.forward.y < -0.05f ? -sun.transform.forward : new Vector3(0.4f, 0.8f, 0.45f);
            foreach (var w in walkers)
            {
                if (w.horse == null || w.t == null || w.snow == null || w.hooves == null) continue;
                if ((w.t.position - eye).sqrMagnitude > FeetReach * FeetReach || w.horse.Jumping || w.horse.lying > 0.1f) continue;
                float size = w.t.lossyScale.y;
                foreach (var f in w.hooves)
                {
                    if (n >= Feet || f.t == null) break;
                    Vector3 g = f.t.position;
                    float land = w.snow.SampleHeight(g) + w.snow.transform.position.y, up = g.y - f.sole * size - land;
                    if (up > 0.05f || up < -0.12f) continue;            // in its stride, or standing on something else
                    g += w.t.forward * (f.ahead * size);                // laid around the bone, the toe stuck out through the rim
                    g.y = w.snow.SampleHeight(g) + w.snow.transform.position.y;
                    Collar(verts, cols, n * Sides * Rings, g, size, eye, light);
                    n++;
                }
            }
            for (int i = n * Sides * Rings; i < verts.Length; i++) verts[i] = Vector3.zero;
            return n;
        }

        static void Collar(Vector3[] verts, Color32[] cols, int first, Vector3 at, float size, Vector3 eye, Vector3 light)
        {
            float away = Mathf.Atan2(at.z - eye.z, at.x - eye.x);
            for (int k = 0; k < Sides; k++)
            {
                float a = away + (k + 0.5f) * (2f * Mathf.PI / Sides), c = Mathf.Cos(a), s = Mathf.Sin(a);
                for (int q = 0; q < Rings; q++)
                {
                    // Lumps that stay put on the ground while the camera turns around them, no two hooves alike.
                    float wide = 1f + 0.16f * Mathf.Sin(a * 3f + at.x * 41f) + 0.10f * Mathf.Sin(a * 5f + at.z * 37f);
                    float r = RingAt[q] * size * Mathf.Lerp(1f, wide, (q - 1) / 3f);
                    float x = at.x + c * r, z = at.z + s * r;
                    float lump = 1f + 0.24f * Mathf.Sin(a * 2f + at.x * 29f + at.z * 31f) + 0.12f * Mathf.Sin(x * 47f) * Mathf.Sin(z * 43f);
                    heights[k * Rings + q] = RingUp[q] * size * lump;
                    verts[first + k * Rings + q] = new Vector3(x, at.y + heights[k * Rings + q], z);
                }
            }
            for (int k = 0; k < Sides; k++)
                for (int q = 0; q < Rings; q++)
                {
                    int i = first + k * Rings + q;
                    Vector3 down = verts[first + k * Rings + Mathf.Min(q + 1, Rings - 1)] - verts[first + k * Rings + Mathf.Max(q - 1, 0)];
                    Vector3 along = verts[first + (k + 1) % Sides * Rings + q] - verts[first + (k + Sides - 1) % Sides * Rings + q];
                    Vector3 up = Vector3.Cross(along, down);
                    up = (up.y < 0f ? -up : up).normalized;
                    // As bright as level snow where it lies level, a cool gray on the side away from the sun, darkest in the hole.
                    float lit = Mathf.Clamp(Vector3.Dot(up, light) / Mathf.Max(0.25f, light.y), 0f, 1.06f);
                    float deep = q == 0 ? 0.45f : q == 1 ? 0.74f : q == 2 ? 0.94f : 1f;
                    // Snow lights itself from all sides, so its shaded side is a pale blue, never a gray or tan band (build 3765).
                    float red = Mathf.Lerp(0.80f, 0.985f, lit) * deep, green = Mathf.Lerp(0.86f, 0.99f, lit) * Mathf.Lerp(deep, 1f, 0.06f), blue = Mathf.Lerp(0.95f, 1f, lit) * Mathf.Lerp(deep, 1f, 0.16f);
                    var col = new Color(red, green, blue).linear;       // a mesh's colors are used as they are, a material's are not
                    col.a = RingSeen[q];
                    cols[i] = col;
                }
        }

        static List<Hoof> HoovesOf(Transform root)
        {
            var found = new List<Hoof>();
            foreach (var t in root.GetComponentsInChildren<Transform>(true))
            {
                if (t.parent == null || t.parent.parent == null || !Ranch.RanchHoofIK.IsHoof(t, out bool front, out float sole)) continue;
                found.Add(new Hoof { t = t, sole = sole, ahead = front ? 0.045f : 0.018f });
            }
            return found.Count == 4 ? found : null;
        }

        /// <summary>The first thing under a point that is not a person or an animal.</summary>
        static Terrain Land(Vector3 at, out Vector3 point, out Vector3 normal)
        {
            point = at;
            normal = Vector3.up;
            int n = Physics.RaycastNonAlloc(at + Vector3.up * 2f, Vector3.down, hits, 5f, ~0, QueryTriggerInteraction.Ignore), best = -1;
            for (int i = 0; i < n; i++)
                if ((best < 0 || hits[i].distance < hits[best].distance) && !Ranch.RanchHorse.Alive(hits[i].collider)) best = i;
            if (best < 0) return null;
            point = hits[best].point;
            normal = hits[best].normal;
            return hits[best].collider.GetComponent<Terrain>();
        }

        /// <summary>Is there snow on the ground under this point, in the look that is drawn now?</summary>
        public static bool OnSnow(Vector3 at)
        {
            // (Editor stills have no clock: the ground's own picture says it there.)
            if (Application.isPlaying && (Rider.Seasons.Now != Rider.Seasons.Season.Winter || !(StyleLook.On || SnowInClassic))) return false;
            var land = Land(at, out Vector3 p, out _);
            return land != null && Snowy(land, p);
        }

        static void Stand(Walker w)
        {
            if (w.horse == null) return;
            if (w.hooves == null) w.hooves = HoovesOf(w.t);
            var land = Land(w.t.position, out Vector3 p, out _);
            w.snow = land != null && Snowy(land, p) ? land : null;
        }

        /// <summary>Editor stills, which run no frames: the snow round the hooves of these horses for one camera. Destroy the
        /// result after the picture.</summary>
        public static GameObject PoseForStill(IEnumerable<Ranch.RanchHorse> horses, Vector3 eye)
        {
            var shader = Resources.Load<Shader>("Style/SnowPrint");
            if (shader == null) return null;
            var made = new GameObject("Snow around the hooves (still)");
            var maker = made.AddComponent<SnowTracks>();
            var all = new List<Walker>();
            foreach (var h in horses)
            {
                if (h == null || (h.transform.position - eye).sqrMagnitude > FeetReach * FeetReach) continue;
                var w = new Walker { t = h.transform, horse = h };
                Stand(w);
                all.Add(w);
            }
            int n = SettleFeet(all, eye, maker.feetVerts, maker.feetCols);
            maker.Collars(maker.feetVerts, maker.feetCols, out var go, shader);
            go.SetActive(n > 0);
            Debug.Log($"[Style] snow round the hooves: {n} hooves of {all.Count} horses");
            return made;
        }

        /// <summary>Who can leave tracks right now: the horses near the camera, and the player when on foot.</summary>
        void Look(Vector3 eye)
        {
            var keep = new List<Walker>(walkers);
            walkers.Clear();
            void Add(Transform t, Ranch.RanchHorse horse)
            {
                if (t == null || (t.position - eye).sqrMagnitude > Reach * Reach) return;
                foreach (var w in keep)
                    if (w.t == t) { w.horse = horse; walkers.Add(w); return; }
                walkers.Add(new Walker { t = t, horse = horse, last = t.position });
            }
            foreach (var h in FindObjectsByType<Ranch.RanchHorse>(FindObjectsSortMode.None)) Add(h.transform, h);
            if (player == null) player = FindFirstObjectByType<Ranch.RanchPlayer>();
            if (player != null && !player.Riding) Add(player.transform, null);
            foreach (var w in walkers) Stand(w);
        }

        void Walk(Walker w)
        {
            if (w.t == null) return;
            Vector3 p = w.t.position, moved = p - w.last;
            moved.y = 0f;
            float stride = w.horse != null ? 0.42f : 0.62f;      // a horse sets down four hooves to a person's two feet
            float dist = moved.magnitude;
            if (dist < stride) return;
            if (dist > 6f) { w.last = p; return; }               // carried or placed somewhere else: no trail across the map
            w.last = p;
            w.step++;
            Vector3 fwd = moved / dist, right = new Vector3(fwd.z, 0f, -fwd.x);
            Vector3 at;
            float wide, long_;
            if (w.horse != null)
            {
                bool left = (w.step & 1) == 0, front = (w.step & 2) == 0;
                at = p + right * (left ? -0.2f : 0.2f) + fwd * (front ? 0.55f : -0.5f);
                wide = 0.2f; long_ = 0.24f;
            }
            else
            {
                at = p + right * ((w.step & 1) == 0 ? -0.11f : 0.11f);
                wide = 0.15f; long_ = 0.31f;
            }
            // Past the horse's own body: it stood between the ray and the ground, so most of its steps left no print.
            var terrain = Land(at, out Vector3 point, out Vector3 normal);
            if (terrain == null || !Snowy(terrain, point)) return;
            Print(point, normal, fwd, right, wide, long_);
            float speed = w.horse != null ? w.horse.Speed : dist / Mathf.Max(Time.deltaTime, 0.001f);
            int puffs = w.horse != null ? (speed > 5f ? 3 : 2) : 1;
            for (int i = 0; i < puffs; i++)
                Puff(point + Vector3.up * 0.05f, -fwd * Random.Range(0.3f, 1.1f) + right * Random.Range(-0.5f, 0.5f) + Vector3.up * Random.Range(0.7f, 1.5f),
                     w.horse != null ? Random.Range(0.22f, 0.4f) : Random.Range(0.14f, 0.24f));
        }

        /// <summary>Snow lies where a winter ground texture is the main layer under the point (grass, meadow and
        /// forest floor; not paths, sand, rock or fields, which the seasons leave alone).</summary>
        static bool Snowy(Terrain terrain, Vector3 at)
        {
            var td = terrain.terrainData;
            if (td == null || td.alphamapLayers == 0) return false;
            Vector3 local = at - terrain.transform.position, size = td.size;
            int ax = Mathf.Clamp(Mathf.FloorToInt(local.x / size.x * td.alphamapWidth), 0, td.alphamapWidth - 1);
            int ay = Mathf.Clamp(Mathf.FloorToInt(local.z / size.z * td.alphamapHeight), 0, td.alphamapHeight - 1);
            float[,,] mix = td.GetAlphamaps(ax, ay, 1, 1);
            int best = 0;
            for (int i = 1; i < td.alphamapLayers; i++)
                if (mix[0, 0, i] > mix[0, 0, best]) best = i;
            var layers = td.terrainLayers;
            if (best >= layers.Length || layers[best] == null || layers[best].diffuseTexture == null) return false;
            return layers[best].diffuseTexture.name.Contains("winter");
        }

        void Print(Vector3 at, Vector3 normal, Vector3 fwd, Vector3 right, float wide, float long_)
        {
            int i = printNext;
            printNext = (printNext + 1) % Prints;
            Vector3 f = Vector3.ProjectOnPlane(fwd, normal).normalized * long_ * 0.5f;
            Vector3 r = Vector3.ProjectOnPlane(right, normal).normalized * wide * 0.5f;
            Vector3 c = at + normal * 0.03f;
            printVerts[i * 4] = c - r - f; printVerts[i * 4 + 1] = c + r - f;
            printVerts[i * 4 + 2] = c + r + f; printVerts[i * 4 + 3] = c - r + f;
            printBorn[i] = Time.time;
            printMesh.vertices = printVerts;
            if (!printsLive) { printsLive = true; printGo.SetActive(true); }
        }

        void FadePrints(float now)
        {
            bool any = false;
            for (int i = 0; i < Prints; i++)
            {
                float age = now - printBorn[i];
                // full for the first two thirds of its life, then it fills in
                float a = age >= PrintLife ? 0f : Mathf.Clamp01((PrintLife - age) / (PrintLife * 0.35f));
                if (a > 0f) any = true;
                var col = new Color32(255, 255, 255, (byte)(a * 255f));
                printCols[i * 4] = col; printCols[i * 4 + 1] = col; printCols[i * 4 + 2] = col; printCols[i * 4 + 3] = col;
            }
            printMesh.colors32 = printCols;
            if (!any) { printsLive = false; printGo.SetActive(false); }
        }

        void Puff(Vector3 at, Vector3 go, float size)
        {
            int i = puffNext;
            puffNext = (puffNext + 1) % Puffs;
            puffAt[i] = at; puffGo[i] = go; puffSize[i] = size; puffBorn[i] = Time.time;
            if (!puffsLive) { puffsLive = true; puffGo2.SetActive(true); }
        }

        void DrawPuffs(float now, Transform eye)
        {
            bool any = false;
            Vector3 right = eye.right, up = eye.up;
            for (int i = 0; i < Puffs; i++)
            {
                float age = now - puffBorn[i];
                float k = age / PuffLife;
                byte alpha = 0;
                Vector3 c = puffAt[i];
                float half = 0f;
                if (k < 1f)
                {
                    any = true;
                    // thrown up and back, slowing and falling, growing as it thins out
                    c += puffGo[i] * age + Vector3.down * (2.6f * age * age);
                    half = puffSize[i] * (0.5f + 0.7f * k);
                    alpha = (byte)(255f * (1f - k) * (1f - k));
                }
                Vector3 r = right * half, u = up * half;
                puffVerts[i * 4] = c - r - u; puffVerts[i * 4 + 1] = c + r - u;
                puffVerts[i * 4 + 2] = c + r + u; puffVerts[i * 4 + 3] = c - r + u;
                var col = new Color32(255, 255, 255, alpha);
                puffCols[i * 4] = col; puffCols[i * 4 + 1] = col; puffCols[i * 4 + 2] = col; puffCols[i * 4 + 3] = col;
            }
            puffMesh.vertices = puffVerts;
            puffMesh.colors32 = puffCols;
            if (!any) { puffsLive = false; puffGo2.SetActive(false); }
        }
    }
}
