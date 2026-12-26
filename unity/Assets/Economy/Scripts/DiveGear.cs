using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// What the scuba set looks and sounds like (B1524, user: "If you buy scuba gear, you can go deep underwater and
    /// find seaweed and other items"). Walking and swimming are first person, so the gear is seen from inside: the
    /// mask's rubber rim round the corners of the view, silver bubbles that rise past the mask with every breath out,
    /// and the sound of the regulator. Also tells a swimmer by a dive buoy what it is for, and marks the dive sites on
    /// the world map with the diver's flag. The diving itself is Ranch.RanchPlayer's swimming. No platform code.
    /// </summary>
    public class DiveGear : MonoBehaviour
    {
        const int Bubbles = 30;
        const float Breath = 5.2f, OutFrom = 2.4f, OutFor = 1.5f;       // one breath: in, a pause, then bubbles out
        const float NoteReach = 22f;

        class Bubble { public Transform t; public float born = -100f, life, size, phase; public Vector3 at; }

        RanchPlayer player;
        Camera cam;
        Transform rim;
        Mesh rimMesh;
        Bubble[] bubbles;
        Mesh ball;
        Material rubber, silver;
        float fov, aspect, clip;
        float breath, nextBubble, noteAt, lookAt;
        bool diving, breathedOut;
        int turn;
        static Texture2D flag;

        void Awake()
        {
            player = GetComponent<RanchPlayer>();
            World.WorldMap.ExtraMarkers += MapFlags;
        }

        void OnDestroy()
        {
            World.WorldMap.ExtraMarkers -= MapFlags;
            if (rim != null) Destroy(rim.gameObject);
            if (bubbles != null) foreach (var b in bubbles) if (b.t != null) Destroy(b.t.gameObject);
            Destroy(rimMesh);
            Destroy(ball);
            Destroy(rubber);
            Destroy(silver);
        }

        void LateUpdate()
        {
            bool now = player != null && player.Diving;
            if (now != diving)
            {
                diving = now;
                if (diving) { breath = OutFrom - 0.3f; breathedOut = false; }
                if (rim != null) rim.gameObject.SetActive(diving);
            }
            if (diving)
            {
                if (cam == null) cam = Camera.main;
                if (cam != null) { Mask(); Breathe(Time.deltaTime); }
            }
            Rise(Time.deltaTime);
            if (Time.time >= lookAt) { lookAt = Time.time + 0.5f; BuoyNote(); }
        }

        // ------------------------------------------------------------------ the mask

        void Mask()
        {
            if (rim == null)
            {
                rubber = Lit(new Color(0.012f, 0.013f, 0.015f), 0.25f);
                rimMesh = new Mesh { name = "Dive mask rim" };
                rimMesh.MarkDynamic();
                rim = Hang("Dive mask", rimMesh, rubber);
                fov = 0f;
            }
            if (rim.parent != cam.transform) { rim.SetParent(cam.transform, false); rim.localPosition = Vector3.zero; rim.localRotation = Quaternion.identity; }
            if (Mathf.Abs(fov - cam.fieldOfView) < 0.05f && Mathf.Abs(aspect - cam.aspect) < 0.001f && Mathf.Abs(clip - cam.nearClipPlane) < 0.001f) return;
            fov = cam.fieldOfView; aspect = cam.aspect; clip = cam.nearClipPlane;
            ShapeRim(rimMesh, fov, aspect, clip);
        }

        /// <summary>The rim as a flat ring just past the near plane: open to the edges of the screen, closing in only at
        /// the corners, as a real mask's rounded window does.</summary>
        public static void ShapeRim(Mesh m, float fov, float aspect, float near)
        {
            const int n = 64;
            float d = near * 1.4f + 0.03f, h = Mathf.Tan(fov * 0.5f * Mathf.Deg2Rad) * d, w = h * aspect;
            var v = new Vector3[n * 2];
            var tri = new int[n * 6];
            for (int i = 0; i < n; i++)
            {
                float a = i * Mathf.PI * 2f / n, c = Mathf.Cos(a), s = Mathf.Sin(a);
                float k = Mathf.Pow(Mathf.Pow(Mathf.Abs(c), 5f) + Mathf.Pow(Mathf.Abs(s), 5f), -0.2f);
                v[i * 2] = new Vector3(c * k * w * 1.03f, s * k * h * 1.03f, d);
                v[i * 2 + 1] = new Vector3(c * k * w * 1.9f, s * k * h * 1.9f, d);
                int j = (i + 1) % n, q = i * 6;
                // clockwise as the camera sees it
                tri[q] = i * 2; tri[q + 1] = j * 2; tri[q + 2] = i * 2 + 1;
                tri[q + 3] = j * 2; tri[q + 4] = j * 2 + 1; tri[q + 5] = i * 2 + 1;
            }
            m.Clear();
            m.vertices = v;
            m.triangles = tri;
            m.RecalculateNormals();
            m.RecalculateBounds();
        }

        static Transform Hang(string name, Mesh mesh, Material mat)
        {
            var go = new GameObject(name);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = go.AddComponent<MeshRenderer>();
            r.sharedMaterial = mat;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            r.receiveShadows = false;
            return go.transform;
        }

        static Material Lit(Color c, float smooth)
        {
            var sh = Shader.Find("Universal Render Pipeline/Lit");
            var m = new Material(sh != null ? sh : Shader.Find("Sprites/Default")) { name = "Dive gear" };
            if (m.HasProperty("_BaseColor")) m.SetColor("_BaseColor", c); else m.color = c;
            if (m.HasProperty("_Smoothness")) m.SetFloat("_Smoothness", smooth);
            if (m.HasProperty("_Metallic")) m.SetFloat("_Metallic", 0f);
            if (m.HasProperty("_Cull")) m.SetFloat("_Cull", 0f);
            return m;
        }

        // ------------------------------------------------------------------ breath and bubbles

        void Breathe(float dt)
        {
            breath += dt;
            if (breath >= Breath)
            {
                breath -= Breath;
                breathedOut = false;
                GameSound.GameSounds.Play("Dive/breathe", cam.transform.position, 0.35f);
            }
            if (breath < OutFrom || breath > OutFrom + OutFor) return;
            if (!breathedOut)
            {
                breathedOut = true;
                nextBubble = 0f;
                GameSound.GameSounds.Play("Dive/bubbles", cam.transform.position, 0.55f);
            }
            nextBubble -= dt;
            if (nextBubble > 0f) return;
            nextBubble = Random.Range(0.05f, 0.12f);
            Blow();
        }

        void Blow()
        {
            if (bubbles == null)
            {
                silver = Lit(new Color(0.72f, 0.90f, 0.95f), 0.95f);
                ball = Ball();
                bubbles = new Bubble[Bubbles];
                for (int i = 0; i < Bubbles; i++)
                {
                    bubbles[i] = new Bubble { t = Hang("Dive bubble", ball, silver) };
                    bubbles[i].t.gameObject.SetActive(false);
                }
            }
            var b = bubbles[turn];
            turn = (turn + 1) % Bubbles;
            // the exhaust sits either side of the mouthpiece, under the mask
            float side = Random.value < 0.5f ? -1f : 1f;
            var c = cam.transform;
            b.at = c.position + c.forward * Random.Range(0.42f, 0.62f) + c.right * side * Random.Range(0.14f, 0.30f) - Vector3.up * Random.Range(0.26f, 0.34f);
            b.size = Mathf.Lerp(0.006f, 0.030f, Random.value * Random.value);
            b.phase = Random.value * 6.28f;
            b.life = Random.Range(1.8f, 3.2f);
            b.born = Time.time;
            b.t.gameObject.SetActive(true);
        }

        void Rise(float dt)
        {
            if (bubbles == null) return;
            foreach (var b in bubbles)
            {
                if (!b.t.gameObject.activeSelf) continue;
                float age = Time.time - b.born;
                // gone at the end of its life or at the surface
                if (age > b.life || b.at.y > World.WorldSea.SeaLevel - 0.05f) { b.t.gameObject.SetActive(false); continue; }
                b.at.y += (0.55f + b.size * 14f) * dt;
                float w = b.phase + age * 9f, s = b.size * (1f + age * 0.25f);
                b.t.position = b.at + new Vector3(Mathf.Sin(w), 0f, Mathf.Cos(w * 0.8f)) * 0.018f * Mathf.Min(1f, age * 3f);
                // bigger ones flatten and wobble as they climb
                float squash = 1f - Mathf.InverseLerp(0.01f, 0.03f, b.size) * (0.30f + 0.10f * Mathf.Sin(w * 2f));
                b.t.localScale = new Vector3(s, s * squash, s);
            }
        }

        static Mesh Ball()
        {
            const int seg = 12, rows = 8;
            var v = new Vector3[seg * (rows + 1)];
            var tri = new int[seg * rows * 6];
            int q = 0;
            for (int j = 0; j <= rows; j++)
                for (int i = 0; i < seg; i++)
                {
                    float ph = Mathf.PI * j / rows, a = Mathf.PI * 2f * i / seg;
                    v[j * seg + i] = new Vector3(Mathf.Sin(ph) * Mathf.Cos(a), Mathf.Cos(ph), Mathf.Sin(ph) * Mathf.Sin(a));
                    if (j == rows) continue;
                    int k = (i + 1) % seg, p0 = j * seg + i, p1 = j * seg + k;
                    tri[q++] = p0; tri[q++] = p1; tri[q++] = p0 + seg;
                    tri[q++] = p1; tri[q++] = p1 + seg; tri[q++] = p0 + seg;
                }
            var m = new Mesh { name = "Dive bubble", vertices = v, normals = v, triangles = tri };
            m.RecalculateBounds();
            return m;
        }

        /// <summary>For editor stills: the mask rim and a breath of bubbles in front of a camera. Destroy the result after.</summary>
        public static GameObject StillShow(Camera c)
        {
            var root = new GameObject("Dive gear still");
            var m = new Mesh();
            ShapeRim(m, c.fieldOfView, c.aspect, c.nearClipPlane);
            var r = Hang("rim", m, Lit(new Color(0.012f, 0.013f, 0.015f), 0.25f));
            r.SetParent(root.transform, false);
            r.SetPositionAndRotation(c.transform.position, c.transform.rotation);
            var ball = Ball();
            var silver = Lit(new Color(0.72f, 0.90f, 0.95f), 0.95f);
            var rnd = new System.Random(7);
            for (int i = 0; i < 26; i++)
            {
                float side = rnd.NextDouble() < 0.5 ? -1f : 1f, up = (float)rnd.NextDouble();
                var b = Hang("bubble", ball, silver);
                b.SetParent(root.transform, false);
                b.position = c.transform.position + c.transform.forward * (0.45f + 0.25f * (float)rnd.NextDouble())
                             + c.transform.right * side * (0.14f + 0.18f * (float)rnd.NextDouble()) + Vector3.up * (up * 0.75f - 0.32f);
                float s = Mathf.Lerp(0.006f, 0.030f, (float)(rnd.NextDouble() * rnd.NextDouble()));
                b.localScale = new Vector3(s, s * 0.75f, s);
            }
            return root;
        }

        // ------------------------------------------------------------------ the buoys

        void BuoyNote()
        {
            if (player == null || Time.time < noteAt || !player.Swimming || player.Riding || player.Diving) return;
            foreach (var s in DiveSite.All)
            {
                if (s == null) continue;
                Vector3 d = s.transform.position - transform.position;
                if (d.x * d.x + d.z * d.z > NoteReach * NoteReach) continue;
                noteAt = Time.time + 60f;
                Gathering.Note(RanchWallet.Count("scuba") > 0
                    ? s.title + ": hold Dive to go down, and look for the sparkles."
                    : s.title + ": a dive buoy. Mark's Equipment sells a scuba set.");
                return;
            }
        }

        /// <summary>The diver's flag on the world map at each dive site: red with a white slash.</summary>
        void MapFlags(System.Func<float, float, Vector2> toScreen, float u)
        {
            if (Event.current.type != EventType.Repaint) return;
            if (flag == null)
            {
                const int n = 32;
                flag = new Texture2D(n, n, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp };
                var px = new Color32[n * n];
                for (int y = 0; y < n; y++)
                    for (int x = 0; x < n; x++)
                    {
                        bool edge = x < 2 || y < 2 || x >= n - 2 || y >= n - 2;
                        px[y * n + x] = edge ? new Color32(20, 16, 14, 255) : Mathf.Abs(x + y - n + 1) < 6 ? new Color32(245, 243, 236, 255) : new Color32(196, 28, 22, 255);
                    }
                flag.SetPixels32(px);
                flag.Apply();
            }
            GUI.color = Color.white;
            float d = u * 0.32f;
            foreach (var at in Places)
            {
                Vector2 s = toScreen(at.x, at.y);
                if (!World.WorldMap.MapBox.Contains(s)) continue;
                RanchHud.Shape(new Rect(s.x - d, s.y - d, 2f * d, 2f * d), flag);
            }
        }

        /// <summary>Where the dive sites are (x, z): kept here too, because a site far away is switched off (RanchMemory).
        /// Economy/Editor/DiveBuild builds one at each.</summary>
        public static readonly Vector2[] Places =
        {
            new Vector2(-1905f, 2060f),     // Beach Reef, 260 m out from the Beach
            new Vector2(-3900f, 1960f),     // Harbor Bank, off Westport Harbor
            new Vector2(-2900f, 1960f),     // Driftwood Shelf
            new Vector2(-1960f, 3010f),     // Gull Bank, off Gull Harbor
            new Vector2(-3450f, 2960f),     // Lighthouse Reef, under Point Lookout Light
            new Vector2(-3080f, 2280f),     // The Deep
        };
    }
}
