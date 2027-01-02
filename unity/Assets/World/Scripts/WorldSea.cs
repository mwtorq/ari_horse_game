using UnityEngine;

namespace World
{
    /// <summary>
    /// The sea, for movement and for the camera.
    ///
    /// Movement (ranch thread, by reflection): <see cref="DepthAt"/> gives the depth of water over the ground at a
    /// point (0 on land). Wade from <see cref="WadeDepth"/>, swim at the surface from <see cref="SwimDepth"/>.
    /// Inside the hidden mer-city (reached through the cave) it returns 0, because there the sea floor is the
    /// street and walking on it is right.
    ///
    /// Camera: when the view dips below the surface the scene turns to underwater light: thick blue-green haze,
    /// no sky, dimmer and bluer sun. Restored when the camera comes back up.
    /// </summary>
    public class WorldSea : MonoBehaviour
    {
        public const float SeaLevel = 0f;
        public const float WadeDepth = 0.35f;      // knee deep: slow down, splash
        public const float SwimDepth = 1.25f;      // chest deep for a horse: swim at the surface from here

        [Tooltip("Center (x, z) and radius of the mer-city, where the sea floor is walkable")]
        public Vector3 cityCenter;
        public float cityRadius = 0f;
        [Tooltip("River points (x, surface y, z, half width) every few meters, from make_world.py (B677)")]
        public Vector4[] river;
        public Color hazeShallow = new Color(0.10f, 0.42f, 0.48f);
        public Color hazeDeep = new Color(0.05f, 0.30f, 0.40f);

        static WorldSea instance;

        // Hooves and feet in the sea splash (B515): the sea has no collider for the sound probe to hit.
        void Awake()
        {
            GameSound.SurfaceProbe.InWater = p => p.y < SurfaceAt(p) + 0.05f && DepthAt(p) > 0.06f;
        }
        static WorldSea Instance
        {
            get
            {
                if (instance == null) instance = FindFirstObjectByType<WorldSea>();
                return instance;
            }
        }

        /// <summary>True inside the mer-city, where walking on the sea floor is intended.</summary>
        public static bool InMerCity(Vector3 worldPos)
        {
            var s = Instance;
            if (s == null || s.cityRadius <= 0f) return false;
            float dx = worldPos.x - s.cityCenter.x, dz = worldPos.z - s.cityCenter.z;
            return dx * dx + dz * dz < s.cityRadius * s.cityRadius;
        }

        /// <summary>Below this height over the mer-city's ground a swimmer is in the city, not in the open sea over it.</summary>
        public const float CityRoof = -18f;

        // The mer-city must be found through its cave, not from the water over it (user, Dec 19; B151). Until then the
        // sea round it is too murky to see or dive down through (B1524): full murk to 240 m from its middle, gone at 340 m.
        const float MurkInner = 240f, MurkOuter = 340f;

        /// <summary>0 in clear water, 1 where the hidden mer-city would show.</summary>
        public static float MurkAt(Vector3 p)
        {
            var s = Instance;
            if (s == null || s.cityRadius <= 0f) return 0f;
            float dx = p.x - s.cityCenter.x, dz = p.z - s.cityCenter.z, d2 = dx * dx + dz * dz;
            if (d2 > MurkOuter * MurkOuter || WorldMap.SeaCityFound) return 0f;
            return 1f - Mathf.InverseLerp(MurkInner, MurkOuter, Mathf.Sqrt(d2));
        }

        /// <summary>How deep a diver may go here, in meters under the swimming level (B1524).</summary>
        public static float DiveLimitAt(Vector3 p)
        {
            float murk = MurkAt(p);
            return murk <= 0f ? 1000f : Mathf.Lerp(42f, 2f, murk);
        }

        /// <summary>Ground height (world y) under a point, or a deep sea floor where no land tile exists.</summary>
        public static float GroundAt(Vector3 worldPos)
        {
            return LandHeight(worldPos.x, worldPos.z, out float y) ? y : -40f;
        }

        /// <summary>Height of the land at (x, z); false where no land is loaded. The home ranch counts also while it is
        /// too far away to be drawn: its drawing is then off (RanchMemory), which takes it out of
        /// Terrain.activeTerrains though its ground is still there. It used to read as 40 m under the sea, so a trip
        /// home from the city found only "water" and no ground to arrive on (user, Dec 25; B1510).</summary>
        public static bool LandHeight(float x, float z, out float y)
        {
            foreach (var t in Terrain.activeTerrains)
            {
                if (!Covers(t, x, z)) continue;
                y = t.SampleHeight(new Vector3(x, 0f, z)) + t.transform.position.y;
                return true;
            }
            bool stale = home == null;
            if (home != null) foreach (var t in home) if (t == null) stale = true;
            if (stale || (home.Length == 0 && Time.realtimeSinceStartup > homeAt))
            {
                homeAt = Time.realtimeSinceStartup + 2f;
                home = System.Array.FindAll(FindObjectsByType<Terrain>(FindObjectsInactive.Exclude, FindObjectsSortMode.None),
                    t => !t.name.StartsWith("World Tile", System.StringComparison.Ordinal));
            }
            foreach (var t in home)
            {
                if (!t.gameObject.activeInHierarchy || !Covers(t, x, z)) continue;
                Vector3 o = t.transform.position, sz = t.terrainData.size;
                y = t.terrainData.GetInterpolatedHeight((x - o.x) / sz.x, (z - o.z) / sz.z) + o.y;
                return true;
            }
            y = 0f;
            return false;
        }

        static Terrain[] home;          // land that is not a streamed world piece: the home ranch
        static float homeAt;

        static bool Covers(Terrain t, float x, float z)
        {
            if (t == null || t.terrainData == null) return false;
            Vector3 o = t.transform.position, sz = t.terrainData.size;
            return x >= o.x && z >= o.z && x <= o.x + sz.x && z <= o.z + sz.z;
        }

        /// <summary>Depth of water (sea or river) over the ground at a point, in meters; 0 on land and inside the mer-city.</summary>
        public static float DepthAt(Vector3 worldPos)
        {
            if (InMerCity(worldPos)) return 0f;
            if (WorldPool.At(worldPos, out _, out float pool) != null) return pool;          // a swimming pool (B1809)
            float g = GroundAt(worldPos);
            return Mathf.Max(0f, Mathf.Max(SeaLevel, RiverSurface(worldPos, g)) - g);
        }

        /// <summary>Height of the water surface at a point: the river's where it runs, the sea level elsewhere.</summary>
        public static float SurfaceAt(Vector3 worldPos)
        {
            if (WorldPool.At(worldPos, out float top, out _) != null) return top;
            return Mathf.Max(SeaLevel, RiverSurface(worldPos, float.MaxValue));
        }

        /// <summary>How deep a spot stands in a lake, river or the sea, by a plain look at every water strip with none of
        /// the shortcuts of <see cref="DepthAt"/>: for the build's check of where map travel sets you down (B1678).</summary>
        public static float DepthChecked(Vector3 spot)
        {
            if (InMerCity(spot) || !LandHeight(spot.x, spot.z, out float land) || spot.y < land - 2f) return 0f;     // the sea city, a cave under the hill
            float top = SeaLevel, near = 0.9f;
            var s = Instance;
            if (s != null && s.river != null)
                foreach (var q in s.river)
                {
                    // the water the spot is nearest the middle of: a brook running downhill stands higher upstream
                    float dx = spot.x - q.x, dz = spot.z - q.z, share = q.w > 0.01f ? (dx * dx + dz * dz) / (q.w * q.w) : 1f;
                    if (share < near && q.y < spot.y + 6f) { near = share; top = Mathf.Max(SeaLevel, q.y); }     // not the stream at the head of a waterfall
                }
            return Mathf.Max(0f, top - Mathf.Max(land, spot.y - 0.3f));
        }

        const float JoinGap = 25f;          // neighboring points of one river lie at most this far apart

        // Surface of the river within its banks at a point, or -infinity, measured to the line between each two
        // neighboring points. Measured to the points alone, a creek with points 9 m apart, or the canal's 19 m apart,
        // had dry gaps between them where nobody waded and map travel could set you down on the canal (B1530).
        static float RiverSurface(Vector3 p, float ground)
        {
            var s = Instance;
            if (s == null || s.river == null) return float.NegativeInfinity;
            // Of the strips the point lies within, the one whose middle it is nearest to for that strip's width. Mirror
            // Lake is one strip up to 110 m to each side: with everything past 40 m skipped, most of the lake counted as
            // dry land, and map travel set you down in it (user, Dec 26: "teleport to Mirror Lake dropped me in the middle
            // of the lake"; B1678).
            float best = 1f, y = float.NegativeInfinity;
            var r = s.river;
            for (int i = 0; i < r.Length; i++)
            {
                float dx = p.x - r[i].x, dz = p.z - r[i].z;
                float reach = Mathf.Max(r[i].w, i + 1 < r.Length ? r[i + 1].w : 0f) + JoinGap;
                if (dx > reach || dx < -reach || dz > reach || dz < -reach) continue;
                float d2 = dx * dx + dz * dz, w = r[i].w, top = r[i].y;
                if (i + 1 < r.Length)
                {
                    float ex = r[i + 1].x - r[i].x, ez = r[i + 1].z - r[i].z, len2 = ex * ex + ez * ez;
                    if (len2 > 0.01f && len2 < JoinGap * JoinGap)             // farther apart: the next river's first point
                    {
                        float t = Mathf.Clamp01((dx * ex + dz * ez) / len2);
                        float ox = dx - ex * t, oz = dz - ez * t;
                        d2 = ox * ox + oz * oz;
                        w = Mathf.Lerp(w, r[i + 1].w, t);
                        top = Mathf.Lerp(top, r[i + 1].y, t);
                    }
                }
                float share = w > 0.01f ? d2 / (w * w) : 1f;
                if (share < best) { best = share; y = top; }
            }
            return y;
        }

        // ------------------------------------------------------------------ underwater look
        bool under;
        bool savedFog;
        FogMode savedMode;
        Color savedFogColor, savedBack, savedSun, savedSky, savedEq, savedGround;
        float savedDensity, savedSunIntensity;
        CameraClearFlags savedClear;
        Camera cam;
        Light sun;

        void LateUpdate()
        {
            if (cam == null) cam = Camera.main;
            if (cam == null) return;
            float y = cam.transform.position.y;
            // only where there is water over the camera: below sea level and over the sea bed, not in a cellar
            bool now = y < SeaLevel - 0.05f && GroundAt(cam.transform.position) < SeaLevel - 0.3f;
            if (now != under) Apply(cam, now);
            if (under) Tune(SeaLevel - y);
        }

        void OnDisable()
        {
            if (under && cam != null) Apply(cam, false);
        }

        /// <summary>Turns the underwater look on or off for a camera (also used by the editor screenshots).</summary>
        public void Apply(Camera c, bool on)
        {
            if (on == under) return;
            under = on;
            cam = c;
            if (sun == null) sun = RenderSettings.sun;
            if (on)
            {
                savedFog = RenderSettings.fog;
                savedMode = RenderSettings.fogMode;
                savedFogColor = RenderSettings.fogColor;
                savedDensity = RenderSettings.fogDensity;
                savedClear = c.clearFlags;
                savedBack = c.backgroundColor;
                savedSky = RenderSettings.ambientSkyColor;
                savedEq = RenderSettings.ambientEquatorColor;
                savedGround = RenderSettings.ambientGroundColor;
                if (sun != null) { savedSun = sun.color; savedSunIntensity = sun.intensity; }
                RenderSettings.fog = true;
                RenderSettings.fogMode = FogMode.Exponential;
                c.clearFlags = CameraClearFlags.SolidColor;
                Tune(SeaLevel - c.transform.position.y);
            }
            else
            {
                RenderSettings.fog = savedFog;
                RenderSettings.fogMode = savedMode;
                RenderSettings.fogColor = savedFogColor;
                RenderSettings.fogDensity = savedDensity;
                c.clearFlags = savedClear;
                c.backgroundColor = savedBack;
                RenderSettings.ambientSkyColor = savedSky;
                RenderSettings.ambientEquatorColor = savedEq;
                RenderSettings.ambientGroundColor = savedGround;
                if (sun != null) { sun.color = savedSun; sun.intensity = savedSunIntensity; }
                SeaLight.Off();
            }
        }

        /// <summary>The color of the light under water, from just under the surface (k 0) to 25 m down (k 1): the three ambient
        /// fills and the sun. Also lights the merfolk's studio stills (PeopleShots.MerIdle).</summary>
        public static void WaterLight(float k, Light sun)
        {
            // Enough red in the light for skin, sand and coral to keep their own colors close by, as they do to eyes used to
            // the dark (B1984, build 3765: merfolk were pale green and the whole sea city one teal). The haze still turns everything blue with distance.
            // (Build 3769, the first stills in linear color: these are screen colors, so 0.38 was only an eighth of full red
            // and fair skin was gray, dark skin near black. More red, and a stronger sun so bodies have a lit and a shaded side.)
            RenderSettings.ambientSkyColor = Color.Lerp(new Color(0.51f, 0.71f, 0.75f), new Color(0.47f, 0.66f, 0.72f), k);
            RenderSettings.ambientEquatorColor = Color.Lerp(new Color(0.40f, 0.55f, 0.58f), new Color(0.37f, 0.54f, 0.61f), k);
            RenderSettings.ambientGroundColor = Color.Lerp(new Color(0.23f, 0.33f, 0.35f), new Color(0.23f, 0.34f, 0.40f), k);
            if (sun != null) sun.color = Color.Lerp(new Color(0.86f, 0.95f, 0.95f), new Color(0.65f, 0.80f, 0.88f), k);
        }

        void Tune(float depth)
        {
            float k = Mathf.Clamp01(depth / 25f);
            Color haze = Color.Lerp(hazeShallow, hazeDeep, k);
            RenderSettings.fogColor = haze;
            RenderSettings.fogDensity = Mathf.Lerp(0.030f, 0.016f, k);       // murkier near the surface chop, clearer deep (0.012 left the far sand as a hard line, build 3770)
            if (cam != null && Application.isPlaying && !(depth > -CityRoof && InMerCity(cam.transform.position)))   // in the city itself it is clear
                RenderSettings.fogDensity = Mathf.Max(RenderSettings.fogDensity, 0.22f * MurkAt(cam.transform.position));
            if (cam != null) cam.backgroundColor = haze;
            WaterLight(k, sun);
            if (sun != null)
            {
                sun.intensity = savedSunIntensity * Mathf.Lerp(0.9f, 0.8f, k) * SeaLight.Wear(sun, depth, Application.isPlaying ? Time.time : 7f);      // the net of light the waves throw (B1984)
            }
        }
    }
}
