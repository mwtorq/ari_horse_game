using UnityEngine;
using UnityEngine.SceneManagement;

namespace World
{
    /// <summary>
    /// B1539: the light bounced round inside a city hall or shop. Outdoors the fill light is the sky's, cool and, at
    /// night, almost none; the same fill in a room of white floors and lamps left it gray by day and black after dark.
    /// While the camera is under a landmark's or shop's roof with its walls around, this eases RanchClock.Hall to 1,
    /// and the day clock gives a warm, even fill in place of the sky's. The ranch house keeps its own (RanchHouse).
    /// </summary>
    public class HallLight : MonoBehaviour
    {
        const float LookEvery = 0.25f;                              // seconds between looks
        const float EaseIn = 1.6f, EaseOut = 1.6f;                  // share of the way per second
        static readonly Vector3[] Around =
        {
            new Vector3(1f, 0.3f, 0f).normalized, new Vector3(-1f, 0.3f, 0f).normalized,
            new Vector3(0f, 0.3f, 1f).normalized, new Vector3(0f, 0.3f, -1f).normalized,
        };

        float nextLook, want, red, wood;
        ForestMist mist;
        bool seen;

        // With every scene that has the player in it: made once at the start, it went away with the loading scene
        // (RanchBootLoader), so halls never got their light on a device.
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            if (FindFirstObjectByType<Ranch.RanchPlayer>() == null || FindFirstObjectByType<HallLight>() != null) return;
            new GameObject("Hall Light").AddComponent<HallLight>();
        }

        void OnDisable() { Ranch.RanchClock.Hall = 0f; Ranch.RanchClock.RedDay = Ranch.RanchClock.WoodDay = 0f; seen = false; Mirror(false); }

        void Update()
        {
            if (Time.unscaledTime >= nextLook)
            {
                nextLook = Time.unscaledTime + LookEvery;
                var cam = Camera.main;
                want = cam != null ? Measure(cam.transform.position) : 0f;
                float land = cam != null ? Ranch.RanchClock.RedLand(cam.transform.position) : 0f;
                if (!seen || Mathf.Abs(land - red) > 0.5f) Ranch.RanchClock.RedDay = land;             // just arrived from somewhere else
                if (mist == null) mist = FindFirstObjectByType<ForestMist>();
                float pines = cam != null && mist != null ? mist.Under(cam.transform.position) : 0f;
                if (!seen || Mathf.Abs(pines - wood) > 0.5f) Ranch.RanchClock.WoodDay = pines;
                wood = pines;
                seen = true;
                red = land;
            }
            Ranch.RanchClock.RedDay = Mathf.MoveTowards(Ranch.RanchClock.RedDay, red, 0.35f * Time.unscaledDeltaTime);
            Ranch.RanchClock.WoodDay = Mathf.MoveTowards(Ranch.RanchClock.WoodDay, wood, 0.2f * Time.unscaledDeltaTime);       // as an eye gets used to it
            float rate = want > Ranch.RanchClock.Hall ? EaseIn : EaseOut;
            Ranch.RanchClock.Hall = Mathf.MoveTowards(Ranch.RanchClock.Hall, want, rate * Time.unscaledDeltaTime);
            Mirror(Ranch.RanchClock.Hall > 0.5f);
        }

        static Texture outdoors;
        static Cubemap room;

        /// <summary>What shiny things mirror (B2410): a lit room while you are inside one, the sky outdoors. Waxed wood, leather and
        /// brass mirrored the open sky in every hall and shop, a blue sheen that turned dark wood purple. Stills call it too.</summary>
        public static void Mirror(bool inside)
        {
            var now = RenderSettings.customReflectionTexture;
            if (inside)
            {
                if (now == null || (room != null && now == room)) return;       // a scene without a sky picture keeps what it has
                outdoors = now;
                RenderSettings.customReflectionTexture = Room();
            }
            else if (room != null && now == room && outdoors != null) RenderSettings.customReflectionTexture = outdoors;
        }

        /// <summary>A plain lit room, painted in code: pale ceiling with lamps, cream walls, dark paneling, a wood floor.</summary>
        static Cubemap Room()
        {
            if (room != null) return room;
            const int n = 64;                                                     // 7 steps down to one pixel, as URP's blur expects
            room = new Cubemap(n, TextureFormat.RGBAHalf, true) { name = "Hall Mirror", filterMode = FilterMode.Trilinear };
            var px = new Color[n * n];
            for (int face = 0; face < 6; face++)
            {
                for (int y = 0; y < n; y++)
                    for (int x = 0; x < n; x++)
                    {
                        float u = 2f * (x + 0.5f) / n - 1f, v = 2f * (y + 0.5f) / n - 1f;
                        Vector3 d = face == 0 ? new Vector3(1f, -v, -u) : face == 1 ? new Vector3(-1f, -v, u)
                                  : face == 2 ? new Vector3(u, 1f, v) : face == 3 ? new Vector3(u, -1f, -v)
                                  : face == 4 ? new Vector3(u, -v, 1f) : new Vector3(-u, -v, -1f);
                        px[y * n + x] = RoomLight(d.normalized);
                    }
                room.SetPixels(px, (CubemapFace)face);
            }
            room.Apply(true, true);
            return room;
        }

        /// <summary>The light that comes from one direction in that room, as true light and not as a screen color.</summary>
        static Color RoomLight(Vector3 d)
        {
            Color ceiling = new Color(0.72f, 0.68f, 0.62f), wall = new Color(0.60f, 0.56f, 0.49f),
                  panel = new Color(0.17f, 0.12f, 0.085f), floor = new Color(0.28f, 0.24f, 0.20f), lamp = new Color(3.6f, 3.2f, 2.6f);
            Color c = Color.Lerp(floor, panel, Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(-0.42f, -0.34f, d.y)));
            c = Color.Lerp(c, wall, Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(-0.12f, -0.04f, d.y)));
            c = Color.Lerp(c, ceiling, Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.34f, 0.42f, d.y)));
            if (d.y > 0.42f)
            {
                float across = Mathf.Abs(d.x / d.y) - 0.9f, along = Mathf.Abs(d.z / d.y) - 0.9f;       // four lamps overhead
                c = Color.Lerp(c, lamp, Mathf.SmoothStep(1f, 0f, Mathf.InverseLerp(0.16f, 0.34f, Mathf.Sqrt(across * across + along * along))));
            }
            c.a = 1f;
            return c;
        }

        /// <summary>How far inside a hall a point is, 0 to 1: 0 without a building's roof overhead, 1 with its walls or
        /// ceiling on at least three sides. An awning, a gate or an open stand counts for little.</summary>
        public static float Measure(Vector3 p)
        {
            if (p.y < -100f || Ranch.RanchHouse.CameraInside) return 0f;                              // the sea and the opening's own stage
            if (!Building(p, Vector3.up, 60f)) return 0f;
            int sides = 0;
            foreach (var d in Around) if (Building(p, d, 60f)) sides++;
            return Mathf.Clamp01((sides - 1) / 2f);
        }

        // Homes, cabins, the depot, the lighthouse and the chapel too (B1663): after dark their rooms were as black as the ranch house's.
        static readonly string[] Kinds = { "LM_", "Lm", "Shop_", "House", "WinterHouse", "DesertHouse", "MountainHut", "Lighthouse", "RailStation", "RidgeChapel", "IceHut" };

        static bool Building(Vector3 p, Vector3 dir, float reach)
        {
            if (!Physics.Raycast(p, dir, out var hit, reach, ~0, QueryTriggerInteraction.Ignore)) return false;
            for (var t = hit.collider.transform; t != null; t = t.parent)
                foreach (var kind in Kinds) if (t.name.StartsWith(kind)) return true;
            return false;
        }
    }
}
