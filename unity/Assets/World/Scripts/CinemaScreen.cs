using System;
using UnityEngine;
using UnityEngine.Rendering;

namespace World
{
    /// <summary>
    /// A screen at the Majestic Cinema that plays its own silly horse cartoon (B1715, user, Dec 26, 2026: "make a silly
    /// short film you can watch at the city Cinema", "horse related", "two different ones - one for each screen").
    /// The film is not a video: Tools/world/make_films.py writes one sheet of paper puppets, a timeline of how each piece
    /// moves and the music (Resources/Cinema/film_*.png, .json and .ogg), and this draws the pieces for the moment as one
    /// mesh, the same on iOS and Android. It starts from the title when you walk into its hall, plays round again after
    /// a short pause, stops while the game is paused, and is let go of when you leave, so it costs nothing elsewhere.
    /// </summary>
    public class CinemaScreen : MonoBehaviour
    {
        /// <summary>The picture's size in its own units; this object's scale makes that the screen's size.</summary>
        public const float Wide = 16f, High = 9f;
        const float Units = 100f;                       // sheet pixels in one unit
        const float Rest = 3f;                          // THE END stays up this long before the film starts again
        const float Near = 9f;                          // the picture is already up this far outside the hall, for the doorway
        const float Loud = 0.75f;

        /// <summary>The film's name in Resources/Cinema. In play it is picked from Films each time the hall fills (B1982).</summary>
        public string film = "film_a";
        /// <summary>Which of the cinema's screens this is: 0 or 1. The two never show the same film.</summary>
        public int seat;
        /// <summary>The board over this screen's door: its texture holds one row a film, in Films order.</summary>
        public Material title;
        string shownTitle;

        /// <summary>The six films (B1982, user, Dec 30, 2026: "Create 4 more 1-2 min silly movies, and randomly rotate
        /// which 2 of the 6 total show at the Majestic Cinema at any given time").</summary>
        public static readonly string[] Films = { "film_a", "film_b", "film_c", "film_d", "film_e", "film_f" };
        const double Turn = 600.0;                      // a new pair of films every ten minutes by the clock on the wall
        static readonly int[] pair = { 0, 1 };
        static long pairSlot = -1;
        static int showing;                             // screens with a film up; the pair never changes under them
        bool held;

        /// <summary>The film for a screen right now. The pair is drawn afresh for each ten minutes, and only while no
        /// screen is showing, so a film is never swapped in front of you and the two screens always differ.</summary>
        static string Pick(int seat)
        {
            long slot = (long)((DateTime.UtcNow - new DateTime(2026, 1, 1)).TotalSeconds / Turn);
            if (showing <= 0 && slot != pairSlot)
            {
                pairSlot = slot;
                var draw = new System.Random((int)(slot % 2000000000L) * 7919 + 13);
                pair[0] = draw.Next(Films.Length);
                pair[1] = (pair[0] + 1 + draw.Next(Films.Length - 1)) % Films.Length;
            }
            return Films[pair[seat & 1]];
        }

        /// <summary>For the build's check: the films whose sheet or timeline is missing from Resources/Cinema.</summary>
        public static string Missing()
        {
            string lost = "";
            foreach (string f in Films)
            {
                var text = Resources.Load<TextAsset>("Cinema/" + f);
                var art = Resources.Load<Texture2D>("Cinema/" + f);
                if (text == null || art == null) lost += (lost.Length > 0 ? ", " : "") + f;
            }
            return lost;
        }

        /// <summary>Shows this screen's film on the board over its door (user, Dec 31, 2026: "Doesn't reflect
        /// randomized movies showing").</summary>
        public void ShowTitle()
        {
            if (title == null) return;
            shownTitle = film;
            int row = Mathf.Max(0, Array.IndexOf(Films, film));
            title.SetTextureScale("_BaseMap", new Vector2(1f, 1f / Films.Length));
            title.SetTextureOffset("_BaseMap", new Vector2(0f, 1f - (row + 1f) / Films.Length));
        }

        static Color GlowOf(string film)
        {
            switch (film.Length > 0 ? film[film.Length - 1] : 'a')
            {
                case 'a': return new Color(0.86f, 0.95f, 0.86f);
                case 'b': return new Color(0.62f, 0.68f, 1f);
                case 'c': return new Color(0.8f, 0.9f, 1f);
                case 'd': return new Color(0.9f, 0.92f, 0.8f);
                case 'e': return new Color(0.8f, 0.82f, 0.95f);
                default: return new Color(1f, 0.8f, 0.88f);
            }
        }
        /// <summary>The hall's floor plan (x, z) in the building's local space.</summary>
        public Vector2 hallMin, hallMax;
        /// <summary>The people in the seats, there while the film plays (B1806).</summary>
        public CinemaCrowd crowd;

        [Serializable] class Sprite { public string n; public float x, y, w, h, px, py; }
        [Serializable]
        class Piece
        {
            public int s, p, e;                         // the sprite (-1 for a joint), the piece it hangs on, eased or steady
            public float t0, t1, r, g, b;
            public float ra, rf, rp, ya, yf, yp, xa, xf;
            public float[] k;                           // time, x, y, turn, width, height, see-through; and so on
        }
        [Serializable] class Reel { public float length, size; public Sprite[] sprites; public Piece[] nodes; }

        struct Pose { public float a, b, c, d, x, y, alpha; public bool on; }

        Reel reel;
        Pose[] poses;
        Vector3[] verts;
        Vector2[] uvs;
        Color32[] tints;
        Mesh mesh;
        Material paint;
        Texture2D sheet;
        AudioClip tune;
        AudioSource speaker;
        Light glow;
        MeshRenderer show;
        float clock, lookAt;
        bool near, inside;

        void Update()
        {
            if (Time.unscaledTime >= lookAt)
            {
                lookAt = Time.unscaledTime + 0.3f;
                Look();
            }
            if (!near) return;
            bool paused = Time.timeScale <= 0f;
            if (!paused)
            {
                clock += Mathf.Min(Time.unscaledDeltaTime, 0.25f);
                if (clock >= reel.length + Rest) Restart();
            }
            if (speaker != null)
            {
                float want = inside && !paused ? Loud * GameSound.SoundOut.BusVolume(GameSound.Bus.Actions) : 0f;
                speaker.volume = Mathf.MoveTowards(speaker.volume, want, Time.unscaledDeltaTime * 1.5f);
                if (paused && speaker.isPlaying) speaker.Pause();
                else if (!paused && !speaker.isPlaying && clock < reel.length - 0.5f && speaker.clip != null)
                {
                    speaker.Play();
                    speaker.time = Mathf.Min(clock, speaker.clip.length - 0.1f);
                }
                if (speaker.isPlaying && Mathf.Abs(speaker.time - clock) > 0.15f) clock = speaker.time;      // the picture follows the music
            }
            Draw(clock);
        }

        /// <summary>Is the viewer in the hall, or near enough to see in through its doorway?</summary>
        void Look()
        {
            var cam = Camera.main;
            float away = float.MaxValue;
            if (cam != null)
            {
                var p = transform.parent != null ? transform.parent.InverseTransformPoint(cam.transform.position) : cam.transform.position;
                float dx = Mathf.Max(hallMin.x - p.x, 0f, p.x - hallMax.x), dz = Mathf.Max(hallMin.y - p.z, 0f, p.z - hallMax.y);
                away = p.y < -1f || p.y > 12f ? float.MaxValue : Mathf.Max(dx, dz);
            }
            bool wasInside = inside;
            inside = away <= 0f;
            if (away <= Near && !near) near = Load();
            else if (away > Near + 4f && near) Unload();
            if (near && inside && !wasInside) Restart();                       // you never miss the title
            if (!held && Application.isPlaying && title != null)                // the board names the next film even from across the lobby
            {
                string next = Pick(seat);
                if (next != shownTitle) { string was = film; film = next; ShowTitle(); film = was; }
            }
        }

        void Restart()
        {
            clock = 0f;
            if (speaker == null) return;
            speaker.Stop();
            speaker.time = 0f;
        }

        bool Load()
        {
            if (Application.isPlaying && !held)
            {
                string now = Pick(seat);
                if (now != film)
                {
                    // another film than last time: let go of the old one's timeline and mesh
                    film = now;
                    reel = null;
                    if (mesh != null) { Destroy(mesh); mesh = null; }
                    tune = null;
                }
                ShowTitle();
                held = true;
                showing++;
            }
            if (reel == null)
            {
                var text = Resources.Load<TextAsset>("Cinema/" + film);
                if (text == null) { enabled = false; Release(); return false; }
                reel = JsonUtility.FromJson<Reel>(text.text);
                Resources.UnloadAsset(text);
                poses = new Pose[reel.nodes.Length];
                verts = new Vector3[reel.nodes.Length * 4];
                uvs = new Vector2[verts.Length];
                tints = new Color32[verts.Length];
            }
            sheet = Resources.Load<Texture2D>("Cinema/" + film);
            var shader = Resources.Load<Shader>("Cinema/CinemaFilm");
            if (sheet == null || shader == null) { enabled = false; Release(); return false; }
            if (paint == null) paint = new Material(shader) { hideFlags = HideFlags.DontSave };
            paint.mainTexture = sheet;
            if (mesh == null)
            {
                mesh = new Mesh { name = film, hideFlags = HideFlags.DontSave };
                mesh.MarkDynamic();
                var tris = new int[reel.nodes.Length * 6];
                for (int i = 0; i < reel.nodes.Length; i++)
                {
                    int v = i * 4, t = i * 6;
                    tris[t] = v; tris[t + 1] = v + 1; tris[t + 2] = v + 2;
                    tris[t + 3] = v + 2; tris[t + 4] = v + 1; tris[t + 5] = v + 3;
                }
                mesh.vertices = verts;
                mesh.triangles = tris;
                mesh.bounds = new Bounds(Vector3.zero, new Vector3(Wide, High, 0.1f));
                var filter = GetComponent<MeshFilter>();
                if (filter != null) filter.sharedMesh = mesh;
            }
            if (show == null)
            {
                gameObject.AddComponent<MeshFilter>().sharedMesh = mesh;
                show = gameObject.AddComponent<MeshRenderer>();
                show.shadowCastingMode = ShadowCastingMode.Off;
                show.receiveShadows = false;
                show.lightProbeUsage = LightProbeUsage.Off;
                show.reflectionProbeUsage = ReflectionProbeUsage.Off;
                show.sharedMaterial = paint;
            }
            show.enabled = true;
            if (glow == null)
            {
                // the light of the picture on the front rows
                var go = new GameObject("ScreenGlow");
                go.transform.SetParent(transform, false);
                go.transform.localPosition = new Vector3(0f, 0f, -4.5f);
                glow = go.AddComponent<Light>();
                glow.type = LightType.Point;
                glow.range = 15f;
                glow.intensity = 1.3f;
                glow.shadows = LightShadows.None;
            }
            glow.color = GlowOf(film);
            glow.enabled = true;
            if (crowd != null) crowd.Show(true);
            if (Application.isPlaying)
            {
                if (tune == null) tune = Resources.Load<AudioClip>("Cinema/" + film + "_music");
                if (speaker == null)
                {
                    speaker = gameObject.AddComponent<AudioSource>();
                    speaker.playOnAwake = false;
                    speaker.spatialBlend = 0f;                                 // the whole hall, wherever you sit
                    speaker.priority = 60;
                    speaker.volume = 0f;
                }
                speaker.clip = tune;
            }
            return true;
        }

        void Unload()
        {
            near = false;
            Release();
            if (crowd != null) crowd.Show(false);
            if (speaker != null) { speaker.Stop(); speaker.clip = null; }
            if (show != null) show.enabled = false;
            if (glow != null) glow.enabled = false;
            if (paint != null) paint.mainTexture = null;
            if (tune != null) { Resources.UnloadAsset(tune); tune = null; }
            if (sheet != null) { Resources.UnloadAsset(sheet); sheet = null; }
        }

        void Release()
        {
            if (!held) return;
            held = false;
            showing = Mathf.Max(0, showing - 1);
        }

        void OnDestroy()
        {
            Release();
            if (mesh != null) DestroyImmediate(mesh);
            if (paint != null) DestroyImmediate(paint);
        }

        /// <summary>For the build's stills: puts the picture of one moment on the screen.</summary>
        public void ShowStill(float at)
        {
            if (Load()) Draw(at);
            else Debug.LogWarning("[World] cinema film FAIL: " + film + " did not load");
        }

        /// <summary>Where a piece is at time t; pieces come after the ones they hang on. make_films.py pose() does the same sums.</summary>
        void Place(int i, float t)
        {
            var n = reel.nodes[i];
            poses[i].on = false;
            if (t < n.t0 || t >= n.t1 || (n.p >= 0 && !poses[n.p].on)) return;
            var k = n.k;
            int count = k.Length / 7, a = 0;
            while (a < count - 1 && t >= k[(a + 1) * 7]) a++;
            int q = a * 7, r = a < count - 1 && t > k[q] ? q + 7 : q;
            float u = r == q ? 0f : (t - k[q]) / Mathf.Max(1e-5f, k[r] - k[q]);
            if (n.e != 0) u = u * u * (3f - 2f * u);
            float V(int j) => k[q + j] + (k[r + j] - k[q + j]) * u;
            const float Turn = Mathf.PI * 2f;
            float x = V(1) + n.xa * Mathf.Sin(Turn * n.xf * t);
            float y = V(2) + n.ya * Mathf.Abs(Mathf.Sin(Mathf.PI * (n.yf * t + n.yp)));
            float angle = (V(3) + n.ra * Mathf.Sin(Turn * (n.rf * t + n.rp))) * Mathf.Deg2Rad;
            float c = Mathf.Cos(angle), s = Mathf.Sin(angle), sx = V(4), sy = V(5);
            var me = new Pose { a = c * sx, b = -s * sy, c = s * sx, d = c * sy, x = x, y = y, alpha = V(6), on = true };
            if (n.p >= 0)
            {
                var up = poses[n.p];
                me = new Pose
                {
                    a = up.a * me.a + up.b * me.c, b = up.a * me.b + up.b * me.d,
                    c = up.c * me.a + up.d * me.c, d = up.c * me.b + up.d * me.d,
                    x = up.a * me.x + up.b * me.y + up.x, y = up.c * me.x + up.d * me.y + up.y,
                    alpha = up.alpha * me.alpha, on = true
                };
            }
            poses[i] = me;
        }

        void Draw(float at)
        {
            float t = Mathf.Clamp(at, 0f, reel.length - 0.05f);
            for (int i = 0; i < reel.nodes.Length; i++)
            {
                Place(i, t);
                var n = reel.nodes[i];
                var p = poses[i];
                int v = i * 4;
                if (!p.on || n.s < 0 || p.alpha <= 0.003f)
                {
                    verts[v] = verts[v + 1] = verts[v + 2] = verts[v + 3] = Vector3.zero;      // nothing to draw
                    continue;
                }
                var s = reel.sprites[n.s];
                float x0 = -s.px / Units, x1 = (s.w - s.px) / Units, y1 = s.py / Units, y0 = (s.py - s.h) / Units;
                verts[v] = Corner(p, x0, y0); verts[v + 1] = Corner(p, x0, y1);
                verts[v + 2] = Corner(p, x1, y0); verts[v + 3] = Corner(p, x1, y1);
                float half = 0.5f / reel.size;
                float u0 = s.x / reel.size + half, u1 = (s.x + s.w) / reel.size - half;
                float v1 = 1f - s.y / reel.size - half, v0 = 1f - (s.y + s.h) / reel.size + half;
                uvs[v] = new Vector2(u0, v0); uvs[v + 1] = new Vector2(u0, v1);
                uvs[v + 2] = new Vector2(u1, v0); uvs[v + 3] = new Vector2(u1, v1);
                var tint = (Color32)new Color(n.r, n.g, n.b, Mathf.Clamp01(p.alpha));
                tints[v] = tints[v + 1] = tints[v + 2] = tints[v + 3] = tint;
            }
            mesh.vertices = verts;
            mesh.uv = uvs;
            mesh.colors32 = tints;
        }

        static Vector3 Corner(in Pose p, float x, float y)
        {
            return new Vector3(p.a * x + p.b * y + p.x - Wide * 0.5f, p.c * x + p.d * y + p.y - High * 0.5f, 0f);
        }
    }
}
