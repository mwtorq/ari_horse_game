using System;
using UnityEngine;

namespace World
{
    /// <summary>
    /// The player's world map: a painted map of the whole world under cloud that clears where the player has been.
    /// Place names show once their spot is uncovered; the sea city shows only after it has been entered (B151).
    /// The HUD (ranch thread) opens it with <see cref="Toggle"/>; while <see cref="IsOpen"/> the game should not
    /// read movement input. What is uncovered is kept through Ranch.RanchStore when it is there (per profile).
    /// Places the player has reached are remembered too: tapping one on the map travels there (B240), with the
    /// horse when riding. The sea city can be traveled to only after it has been found.
    /// </summary>
    public class WorldMap : MonoBehaviour
    {
        [Serializable] public class Place
        {
            public string name; public float x, z; public bool hidden;
            public bool cave;        // caves are marked on the map from the start, all alike (B345)
            public string label;     // name shown to the player when it differs from the data name
            public float r;          // regions (forest, desert, city ...): found on stepping inside this radius (B675)
            public bool door;        // a city landmark: arrive outside its door (B1250)
            public float doorX, doorZ;
            public string Shown => string.IsNullOrEmpty(label) ? name : label;
        }

        public Texture2D map;                      // north up, covers [-half, half] on x and z
        public float half = 3900f;
        public Place[] places = new Place[0];
        /// <summary>Other features draw their own small badges on the map here, after the place markers: given the
        /// world-to-screen mapping of the map as drawn and the map's text unit (Jobs.CityJobs marks the workplaces, B748).</summary>
        public static System.Action<System.Func<float, float, Vector2>, float> ExtraMarkers;
        /// <summary>The map picture on screen, for ExtraMarkers: a place outside it is out of the zoomed-in view.</summary>
        public static Rect MapBox { get; private set; }
        public float revealRadius = 260f;          // cleared around the player as they travel
        public float startRadius = 430f;           // cleared around the ranch at the start
        public float nearSpan = 2400f;             // width of the zoomed view (m)

        public const int Cells = 64;               // fog grid; one cell is about 122 m
        const string Key = "world_map_fog_", FoundKey = "world_map_found_sea_city", UnlockKey = "world_map_unlock_all", PlacesKey = "world_map_places";
        // One rule for every place (user, Dec 23: "make it all 165ft and in view. regions found when you step inside
        // them"): a place is found within 50 m (165 ft) when nothing blocks the view to it; a region when you are inside it.
        public const float FindRadius = 50f;

        public static bool IsOpen { get; private set; }
        /// <summary>True when the scene has a map to show (the HUD draws its Map button only then).</summary>
        public static bool Available => Find() != null && instance.map != null;
        static WorldMap instance;

        public static void Open() { if (Find() != null) { IsOpen = true; instance.whole = false; instance.zoom = 1f; instance.pan = Vector2.zero; } }
        public static void Close() { IsOpen = false; if (instance != null) instance.Save(); }
        public static void Toggle() { if (IsOpen) Close(); else Open(); }

        /// <summary>Editor HUD stills (hud-worldmap-DEVICE.png): the whole world with every place found, so crowded
        /// names show how they make room for each other. Nothing is saved.</summary>
        public static bool StillAll { get; private set; }
        public static void StillShow(bool show) => StillShow(show, 1f, 0f, 0f);
        /// <summary>The same, zoomed in on (x, z) of the world (hud-worldmap-zoom-DEVICE.png, B1496).</summary>
        public static void StillShow(bool show, float zoomBy, float x, float z)
        {
            if (Find() == null) return;
            StillAll = show;
            if (show && !instance.loaded) instance.Load();
            IsOpen = show;
            instance.whole = show;
            instance.zoom = show ? Mathf.Clamp(zoomBy, 1f, MaxZoom) : 1f;
            instance.pan = show ? new Vector2(x, z) : Vector2.zero;
            // The HUD under the map stays covered for the whole still, not just a quarter second after the map last
            // drew: a slow still let the clock draw under the map's names in its second pass (B1443).
            Ranch.RanchHud.CoverForStill(show);
        }

        static WorldMap Find()
        {
            if (instance == null) instance = FindFirstObjectByType<WorldMap>();
            return instance;
        }

        readonly bool[] seen = new bool[Cells * Cells];
        Texture2D fog, dot, pixel;
        Color32[] fogPixels;
        bool fogDirty, dirtySave, whole, foundSeaCity, loaded;
        float nextScan;
        int found, found2, found3, found4, found5, found6, found7;   // bit i: places[i] has been reached (30 a block, B674/B688/B750: 210 places)
        public const int MaxPlaces = 210;
        int picked = -1;                           // place chosen on the map, waiting for "Travel"
        // Zoom and pan (B1496, user, Dec 25, iPhone: "Landmark names missing"): the whole world on an upright phone has
        // room for few names, so the map zooms in (pinch, or the + and - buttons) and pans (drag), and the names come
        // in as there is room for them.
        float zoom = 1f;
        Vector2 pan;                               // meters from the view's own middle
        Vector2 downAt;
        bool downInBox, dragged;
        float pinchFrom = -1f, pinchZoom = 1f;
        bool traveling;                            // a trip is being looked for over the next frames (B1495)
        string travelName;
        public const float MaxZoom = 8f;
        string toast;
        float toastUntil, fadeUntil;
        GUIStyle title, label, button;

        // Save hooks: Ranch.RanchStore by reflection (other assembly, set per profile), else PlayerPrefs.
        Func<string, int, int> getInt = (k, d) => PlayerPrefs.GetInt(k, d);
        Action<string, int> setInt = (k, v) => PlayerPrefs.SetInt(k, v);

        void Awake()
        {
            instance = this;
            IsOpen = false;
        }

        void Load()
        {
            loaded = true;
            try
            {
                foreach (var asm in AppDomain.CurrentDomain.GetAssemblies())
                {
                    var t = asm.GetType("Ranch.RanchStore");
                    if (t == null) continue;
                    var g = t.GetField("GetInt")?.GetValue(null) as Func<string, int, int>;
                    var s = t.GetField("SetInt")?.GetValue(null) as Action<string, int>;
                    if (g != null && s != null) { getInt = g; setInt = s; }
                    break;
                }
            }
            catch (Exception) { }
            for (int w = 0; w < (Cells * Cells + 29) / 30; w++)
            {
                int bits = getInt(Key + w, 0);
                for (int b = 0; b < 30; b++)
                {
                    int i = w * 30 + b;
                    if (i < seen.Length) seen[i] = (bits & (1 << b)) != 0;
                }
            }
            RemapFog(getInt(Key + "half", 3900));
            foundSeaCity = getInt(FoundKey, 0) != 0;
            unlockAll = getInt(UnlockKey, 0) != 0;
            Reveal(Vector3.zero, startRadius);
            found2 = getInt(PlacesKey + "_b", 0);
            found3 = getInt(PlacesKey + "_c", 0);
            found4 = getInt(PlacesKey + "_d", 0);
            found5 = getInt(PlacesKey + "_e", 0);
            found6 = getInt(PlacesKey + "_f", 0);
            found7 = getInt(PlacesKey + "_g", 0);
            found = getInt(PlacesKey, -1);
            if (found < 0)
            {
                // first run with travel: what the map already names counts as found
                found = 0;
                for (int i = 0; i < places.Length && i < MaxPlaces; i++)
                    if (!places[i].hidden && Seen(places[i].x, places[i].z)) Mark(i);
                dirtySave = true;
            }
            for (int i = 0; i < places.Length && i < MaxPlaces; i++)
            {
                var pl = places[i];
                if (pl.hidden && foundSeaCity) Mark(i);
                if (pl.x * pl.x + pl.z * pl.z < 1f) Mark(i);          // home
                // Wild Oaks is on the map, by name, from the first day (user, Dec 28, 2026, B1887: "Make Wild Oaks town
                // visible on map when game begins"); a saved game gets it the same way
                if (pl.name == "Town") { Mark(i); Reveal(new Vector3(pl.x, 0f, pl.z), startRadius); }
            }

            fog = new Texture2D(Cells, Cells, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp, filterMode = FilterMode.Bilinear };
            fogPixels = new Color32[Cells * Cells];
            fogDirty = true;
            pixel = new Texture2D(1, 1, TextureFormat.RGBA32, false);
            pixel.SetPixel(0, 0, Color.white);
            pixel.Apply();
            const int D = 32;
            dot = new Texture2D(D, D, TextureFormat.RGBA32, false) { filterMode = FilterMode.Bilinear };
            for (int y = 0; y < D; y++)
                for (int x = 0; x < D; x++)
                {
                    // an arrowhead pointing up (north) with a white rim
                    float u = (x + 0.5f) / D * 2f - 1f, v = (y + 0.5f) / D * 2f - 1f;
                    float w = Mathf.Lerp(0.78f, 0.0f, Mathf.InverseLerp(-0.75f, 0.9f, v));
                    float inside = v > -0.75f && v < 0.9f ? w - Mathf.Abs(u) : -1f;
                    var c = inside > 0.16f ? new Color(0.86f, 0.16f, 0.12f, 1f) : inside > 0f ? Color.white : new Color(1f, 1f, 1f, 0f);
                    dot.SetPixel(x, y, c);
                }
            dot.Apply();
        }

        void Save()
        {
            if (!dirtySave) return;
            dirtySave = false;
            for (int w = 0; w < (Cells * Cells + 29) / 30; w++)
            {
                int bits = 0;
                for (int b = 0; b < 30; b++)
                {
                    int i = w * 30 + b;
                    if (i < seen.Length && seen[i]) bits |= 1 << b;
                }
                setInt(Key + w, bits);
            }
            setInt(FoundKey, foundSeaCity ? 1 : 0);
            setInt(PlacesKey, found);
            setInt(PlacesKey + "_b", found2);
            setInt(PlacesKey + "_c", found3);
            setInt(PlacesKey + "_d", found4);
            setInt(PlacesKey + "_e", found5);
            setInt(PlacesKey + "_f", found6);
            setInt(PlacesKey + "_g", found7);
            setInt(Key + "half", Mathf.RoundToInt(half));
        }

        readonly System.Collections.Generic.List<int> cluster = new System.Collections.Generic.List<int>();     // found places under one tap
        readonly System.Collections.Generic.List<Rect> labelRects = new System.Collections.Generic.List<Rect>();
        readonly System.Collections.Generic.List<Rect> markerRects = new System.Collections.Generic.List<Rect>();
        readonly Rect[] labelTry = new Rect[6];         // where a name may go round its marker

        Rect ClusterRect(Rect box, float u)
        {
            float w = Mathf.Min(box.width - u, u * 16f), h = u * 2.4f * (cluster.Count + 1) + u * 0.3f;
            return new Rect(box.x + (box.width - w) / 2f, box.y + Mathf.Max(0f, (box.height - h) / 2f), w, h);
        }

        // found places: 30 per saved number (places 30 and up were added with the homesteads, B406)
        // Found: shown on the map and open to travel; Have: really found by the player (kept apart so the secret
        // unlock, B1102/B1104, never changes what was found)
        bool Found(int i) => i >= 0 && i < MaxPlaces && (StillAll || Have(i) || (unlockAll && i < places.Length && places[i] != null && !places[i].hidden));
        bool Have(int i) => i >= 0 && i < MaxPlaces && (((i < 30 ? found : i < 60 ? found2 : i < 90 ? found3 : i < 120 ? found4 : i < 150 ? found5 : i < 180 ? found6 : found7) & (1 << (i % 30))) != 0);
        int secretTaps;
        bool unlockAll;
        float secretLast;

        /// <summary>Seven quick taps on the map's title row show every place on the map as found and clear the fog,
        /// so you can travel anywhere (B1102). Seven more go back to only what you really found (B1104). What you find
        /// is kept the whole time, unlocked or not; the hidden sea city stays secret.</summary>
        void SecretTap()
        {
            if (Time.unscaledTime - secretLast > 1.2f) secretTaps = 0;
            secretLast = Time.unscaledTime;
            if (++secretTaps < 7) return;
            secretTaps = 0;
            unlockAll = !unlockAll;
            int had = 0, all = 0;
            for (int i = 0; i < places.Length && i < MaxPlaces; i++)
            {
                if (places[i] == null || places[i].hidden) continue;
                all++;
                if (Have(i)) had++;
            }
            if (!Found(picked)) picked = -1;
            cluster.Clear();
            setInt(UnlockKey, unlockAll ? 1 : 0);
            fogDirty = true;
            toast = unlockAll
                ? $"Every place on the map is unlocked. You have found {had} of {all} yourself. Tap the title 7 times again to show only those."
                : $"The map shows only the places you have found: {had} of {all}.";
            toastUntil = Time.unscaledTime + 5f;
        }

        void Mark(int i)
        {
            if (i < 0 || i >= MaxPlaces) return;
            int bit = 1 << (i % 30);
            if (i < 30) found |= bit; else if (i < 60) found2 |= bit; else if (i < 90) found3 |= bit; else if (i < 120) found4 |= bit; else if (i < 150) found5 |= bit; else if (i < 180) found6 |= bit; else found7 |= bit;
        }

        // farms, homesteads and villages are big yards: riding past the gate counts (B513)
        // In view: a line from eye height to 2 m above the place's ground is not blocked short of the place itself
        // (the last 8 m, where its own walls and fences stand, don't count).
        static bool InView(Vector3 p, float x, float z)
        {
            float gy = p.y;
            if (Physics.Raycast(new Vector3(x, p.y + 400f, z), Vector3.down, out var down, 900f, ~0, QueryTriggerInteraction.Ignore)) gy = down.point.y;
            Vector3 eye = p + Vector3.up * 1.7f, at = new Vector3(x, gy + 2f, z);
            Vector3 d = at - eye;
            float len = d.magnitude;
            if (len < 8.5f) return true;
            return !Physics.Raycast(eye, d / len, len - 8f, ~0, QueryTriggerInteraction.Ignore);
        }

        void FindPlaces(Vector3 p)
        {
            for (int i = 0; i < places.Length && i < MaxPlaces; i++)
            {
                if (Have(i)) continue;
                var pl = places[i];
                bool here;
                if (pl.hidden) here = foundSeaCity;
                else
                {
                    float dx = pl.x - p.x, dz = pl.z - p.z, d2 = dx * dx + dz * dz;
                    here = pl.r > 0f ? d2 < pl.r * pl.r : d2 < FindRadius * FindRadius && InView(p, pl.x, pl.z);
                }
                if (!here) continue;
                Mark(i);
                dirtySave = true;
                toast = "You found " + (pl.Shown.StartsWith("the ", StringComparison.OrdinalIgnoreCase) ? pl.Shown : Article(pl.Shown)) +
                        ". You can travel here from the map now.";
                toastUntil = Time.unscaledTime + 6f;
                Save();
            }
        }

        static string Article(string name) =>
            name.Contains("'s ") || name == "Town" || name == "Wild Oaks" || name.StartsWith("Your ") ? name : "the " + name;

        // ------------------------------------------------------------------ travel
        /// <summary>A clear, dry, fairly level spot of open ground at or near a place.</summary>
        bool ArrivalSpot(Place pl, out Vector3 spot, out float yaw)
        {
            bool ok = ArrivalGround(pl, out spot, out yaw);
            if (ok) yaw = FaceLandmark(pl, spot, yaw);
            return ok;
        }

        /// <summary>Every arrival faces the landmark (user rule, Dec 25, 2026, B1477: "when teleporting, you should land
        /// facing the landmark so you don't have to look around to find it"): a city landmark's door, or else the place's
        /// own map point. Only when the arrival is right on that point (an open meadow) does the spot's own facing stay.</summary>
        public static float FaceLandmark(Place pl, Vector3 spot, float yaw)
        {
            float lx = pl.door ? pl.doorX : pl.x, lz = pl.door ? pl.doorZ : pl.z;
            float dx = lx - spot.x, dz = lz - spot.z;
            if (dx * dx + dz * dz < 3f * 3f) return yaw;
            return Mathf.Atan2(dx, dz) * Mathf.Rad2Deg;
        }

        bool ArrivalGround(Place pl, out Vector3 spot, out float yaw)
        {
            yaw = 0f;
            // Far land is loaded only near the player (ranch thread, B540): load the ground at the place first.
            Ranch.RanchMemory.EnsureLand(pl.x, pl.z);
            // a landmark of the sea city: arrive on the sea bed beside it (user, Dec 25: "Can't teleport to kelp stables /
            // Takes me to my ranch"; B1534). The search for dry ground can never find anything down there.
            bool inSeaCity = WorldSea.InMerCity(new Vector3(pl.x, 0f, pl.z));
            if (inSeaCity && SeaBedSpot(pl.x, pl.z, out spot)) return true;
            // a place reached through a passage (cave, sea city): arrive where the passage lets you out. Never for a city landmark
            // with a door of its own: the Grand Theater's stage door lets people out on the street 80 m from the City Bank and the
            // Opera House, and trips to those two ended there (user, Dec 27: "teleport to bank takes you to Grand Theater"; B1814).
            if (!pl.door) foreach (var portal in FindObjectsByType<WorldPortal>(FindObjectsSortMode.None))
            {
                float dx = portal.target.x - pl.x, dz = portal.target.z - pl.z;
                if (dx * dx + dz * dz > 100f * 100f && !(inSeaCity && WorldSea.InMerCity(portal.target))) continue;
                spot = portal.target;
                yaw = portal.targetYaw;
                return true;
            }
            // a place whose map point is in its middle but whose way in is at the front (user, Dec 24: "teleport to city
            // horse market should take you to the front of the market"): arrive outside its gate, facing in
            foreach (var f in Fronts)
            {
                if (pl.name != f.name) continue;
                yaw = f.yaw;
                return FindArrival(f.x, f.z, out spot);
            }
            // a city landmark: arrive a few steps out from its door, facing it (B1250)
            if (pl.door)
            {
                var outward = new Vector2(pl.doorX - pl.x, pl.doorZ - pl.z);
                if (outward.sqrMagnitude < 0.01f) outward = Vector2.down;
                outward.Normalize();
                yaw = Mathf.Atan2(-outward.x, -outward.y) * Mathf.Rad2Deg;
                // walk out from the door to the first open ground: a big hall's door can sit deep inside its tunnel or
                // porch (user, Dec 25: "when you go to the stadium, it takes you on the field - and you can't get
                // out"; B1419), and a search around a point there could end on the pitch inside
                for (float d = 3f; d <= 45f; d += 2f)
                    if (OpenSpot(pl.doorX + outward.x * d, pl.doorZ + outward.y * d, out RaycastHit doorHit))
                    {
                        spot = doorHit.point + Vector3.up * 0.3f;
                        return true;
                    }
                if (FindArrival(pl.doorX + outward.x * 12f, pl.doorZ + outward.y * 12f, out spot)) return true;
            }
            return FindArrival(pl.x, pl.z, out spot);
        }

        /// <summary>Arrival spots at the front of places that are walled grounds. The City Horse Market's gate faces west,
        /// where the country road ends (3043, 2943); its fence runs at x = 3053.</summary>
        public static readonly (string name, float x, float z, float yaw)[] Fronts =   // public: the editor lodging placer reads it too
        {
            ("City Horse Market", 3047f, 2943f, 90f),
            ("Old Quarry", 1694f, 3659f, 10f),                // the yard by the lane's end, looking over the pit to the face, not in the pit (B1679)
            ("Aurora Lookout", 3306f, -2496f, 9f),       // south of the tower, so you face it and the northern lights behind it (B1689)
            ("Mirror Lake", 48f, 2756f, -90f),               // the lane's end by the pier and benches, facing the water (B1678)
            (Ranch.CrossCountryLayout.Place, 1507f, -446f, Ranch.CrossCountryLayout.ArriveHeading),      // by the start box, not out in the middle (B1690)
        };

        /// <summary>Ground you can stand on: the terrain, or a flat paved surface lying on it (the city's block plates,
        /// streets and plazas, a small town's square), never a roof, a table or a rock. User, Dec 24: "most landmarks in
        /// the city say this" ("No clear ground to arrive on there"): the city is paved all over, so a terrain-only test
        /// found nothing there (B1100).</summary>
        public static bool Walkable(RaycastHit h)       // public: the truck and trailer park by it too (B1550)
        {
            if (h.collider is TerrainCollider) return true;
            if (h.normal.y < 0.97f) return false;
            float g = TerrainY(h.point.x, h.point.z, out bool found);
            return found && h.point.y - g > -0.6f && h.point.y - g < 0.7f;
        }

        static float TerrainY(float x, float z, out bool found)
        {
            found = WorldSea.LandHeight(x, z, out float y);
            return y;
        }

        /// <summary>A clear, dry, fairly level spot near (x, z), searched in rings out to 112 m. Public for the editor
        /// check that tries every place on the map (WorldBuilder.TravelCheck).</summary>
        public static bool FindArrival(float x, float z, out Vector3 spot)
        {
            bool any = false;
            float bestScore = float.MaxValue;
            spot = Vector3.zero;
            for (int ring = 0; ring <= 16; ring++)                          // out to 112 m: a river place sits on the water (B1100)
            {
                int steps = ring == 0 ? 1 : 10;
                for (int k = 0; k < steps; k++)
                {
                    float a = (k + ring * 0.37f) / steps * Mathf.PI * 2f, r = ring * 7f;
                    if (!OpenSpot(x + Mathf.Cos(a) * r, z + Mathf.Sin(a) * r, out RaycastHit hit)) continue;
                    float score = hit.point.y + r * 0.08f;                      // low ground near the middle
                    if (score >= bestScore) continue;
                    bestScore = score;
                    spot = hit.point + Vector3.up * 0.3f;
                    any = true;
                }
                if (any && ring >= 3) break;
            }
            return any;
        }

        /// <summary>Open sea bed beside a landmark of the sea city, 10 to 38 m from its middle, never on the city's edge or
        /// outside it. False for the city's own map point: that trip arrives at the passage, looking over the city.</summary>
        static bool SeaBedSpot(float x, float z, out Vector3 spot)
        {
            spot = Vector3.zero;
            var sea = FindFirstObjectByType<WorldSea>();
            if (sea == null || new Vector2(x - sea.cityCenter.x, z - sea.cityCenter.z).magnitude < 5f) return false;
            for (float r = 10f; r <= 38f; r += 4f)
                for (int k = 0; k < 12; k++)
                {
                    float a = k * Mathf.PI / 6f;
                    var from = new Vector3(x + Mathf.Cos(a) * r, WorldSea.SeaLevel + 1f, z + Mathf.Sin(a) * r);
                    if (!WorldSea.InMerCity(from)) continue;
                    if (!Physics.Raycast(from, Vector3.down, out RaycastHit hit, 200f, ~0, QueryTriggerInteraction.Ignore)) continue;
                    if (!Walkable(hit) || hit.normal.y < 0.92f || hit.point.y > WorldSea.SeaLevel - 5f) continue;
                    bool clear = true;
                    foreach (var c in Physics.OverlapSphere(hit.point + Vector3.up * 1.5f, 1.1f, ~0, QueryTriggerInteraction.Ignore))
                        if (!(c is TerrainCollider)) { clear = false; break; }
                    if (!clear || Crowded(hit.point) || !OpenAround(hit.point)) continue;
                    spot = hit.point + Vector3.up * 0.3f;
                    return true;
                }
            return false;
        }

        /// <summary>True when the ground seen from the sky at x, z is a spot to stand on: walkable, flat enough, dry,
        /// nothing in the way and open all round.</summary>
        static bool OpenSpot(float x, float z, out RaycastHit hit)
        {
            var from = new Vector3(x, 900f, z);
            if (!Physics.Raycast(from, Vector3.down, out hit, 1400f, ~0, QueryTriggerInteraction.Ignore)) return false;
            if (!Walkable(hit)) return false;                                  // a roof, a rock, a fence
            if (hit.normal.y < 0.92f) return false;                            // too steep to stand on
            if (hit.point.y < WorldSea.SeaLevel + 0.6f) return false;          // in the water
            if (WorldSea.DepthAt(hit.point) > 0.05f) return false;             // a creek, a pond, the canal
            if (CanalGuard.Inside(hit.point)) return false;
            // nothing in the way from knee height up (the sphere clears the paving it stands on)
            foreach (var c in Physics.OverlapSphere(hit.point + Vector3.up * 1.5f, 1.1f, ~0, QueryTriggerInteraction.Ignore))
                if (!(c is TerrainCollider)) return false;
            if (Crowded(hit.point)) return false;                              // on someone (B2030)
            return OpenAround(hit.point);                                      // inside a fountain basin, a pen, a nook
        }

        /// <summary>True when the ground stays open for 3 m all round: eight rays down must all land on walkable ground
        /// within half a meter of the spot's height (user: "teleport to town puts you IN the fountain": the
        /// middle of a basin is open sky over terrain, but its rim is not).</summary>
        static bool OpenAround(Vector3 p)
        {
            for (int k = 0; k < 8; k++)
            {
                float a = k * Mathf.PI / 4f;
                var from = new Vector3(p.x + Mathf.Cos(a) * 3f, p.y + 40f, p.z + Mathf.Sin(a) * 3f);
                if (!Physics.Raycast(from, Vector3.down, out RaycastHit h, 80f, ~0, QueryTriggerInteraction.Ignore)) return false;
                if (!Walkable(h) || Mathf.Abs(h.point.y - p.y) > 0.5f) return false;
            }
            return true;
        }

        /// <summary>Where to arrive at your own ranch when the search at its map point finds nothing: open ground
        /// beside the stalls (B1108).</summary>
        static bool HomeSpot(out Vector3 spot, out float yaw)
        {
            yaw = 0f;
            spot = Vector3.zero;
            Vector3 c = Vector3.zero;
            int n = 0;
            foreach (var st in Ranch.RanchStall.All()) if (st != null) { c += st.transform.position; n++; }
            if (n == 0) return false;
            c /= n;
            return FindArrival(c.x, c.z, out spot);
        }

        static Texture2D shoe;

        /// <summary>A horseshoe, points down: the mark of a wild herd.</summary>
        static Texture2D Shoe
        {
            get
            {
                if (shoe != null) return shoe;
                const int n = 48;
                shoe = new Texture2D(n, n, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp, filterMode = FilterMode.Bilinear };
                for (int y = 0; y < n; y++)
                    for (int x = 0; x < n; x++)
                    {
                        float a = (x + 0.5f) / n * 2f - 1f, b = (y + 0.5f) / n * 2f - 1f;
                        float d = b > 0f ? Mathf.Sqrt(a * a + b * b) : Mathf.Sqrt(a * a / Mathf.Pow(1f + b * 0.22f, 2f));   // round at the toe, drawn in at the heels
                        float iron = 0.19f - Mathf.Abs(d - 0.66f);
                        if (b < -0.86f) iron = Mathf.Min(iron, b + 0.98f);
                        shoe.SetPixel(x, y, iron > 0.07f ? new Color(0.36f, 0.19f, 0.09f, 1f) : iron > 0f ? new Color(1f, 0.96f, 0.86f, 1f) : new Color(1f, 1f, 1f, 0f));
                    }
                shoe.Apply();
                return shoe;
            }
        }

        /// <summary>The wild herds, where they are now, in the parts of the map you have explored (user, Dec 28, 2026,
        /// B1892). Only a horseshoe: it can't be tapped, there is no travel to
        /// it, and it has no words, because there is no room to name them all (user, Dec 29, 2026: "probably just the horseshoes", B1922).</summary>
        void DrawHerds(Func<float, float, Vector2> toScreen, Rect box, float u)
        {
            foreach (var h in Ranch.RanchHerd.All)
            {
                if (h == null || !h.Whereabouts(out Vector3 at) || !(unlockAll || StillAll || Seen(at.x, at.z))) continue;
                Vector2 s = toScreen(at.x, at.z);
                float d = u * 0.62f;
                if (s.x < box.x + d || s.x > box.xMax - d || s.y < box.y + d || s.y > box.yMax - d) continue;
                GUI.color = Color.white;
                Ranch.RanchHud.Shape(new Rect(s.x - d, s.y - d, 2f * d, 2f * d), Shoe);
            }
            GUI.color = Color.white;
        }

        void TravelTo(int i)
        {
            if (!Found(i) || traveling) return;
            StartCoroutine(Travel(i));
        }

        /// <summary>A trip from anywhere to any found place (user, Dec 25, iPhone: "must be able to teleport to all
        /// places on the map from all places on the map"; B1495). The far land is loaded first, and the search for
        /// open ground is tried again over the next frames while it settles (from Dry Wells the first look at the
        /// ranch found nothing, and the tap ended in silence). If open ground still can't be found, the trip lands
        /// on the plain ground nearest the place instead of not going at all.</summary>
        System.Collections.IEnumerator Travel(int i)
        {
            traveling = true;
            var pl = places[i];
            travelName = pl.Shown;
            // The whole trip is under a card that says where you are going (B1981): the far land loads on the spot, and
            // without it the screen stood still or black for seconds.
            string going = "Traveling to " + Article(travelName) + "...";
            Ranch.LoadCard.Say(going, "Loading the land there", -1f, 60f);
            // a frame for the "Teleporting to ..." note to show before the far land loads (user, Dec 25: "do you show a
            // message like "loading landmark" when traveling to a place that has to be loaded?")
            yield return null;
            bool ok = false;
            Vector3 spot = Vector3.zero;
            float yaw = 0f;
            for (int attempt = 0; attempt < 8 && !ok; attempt++)
            {
                if (attempt > 0)
                {
                    if (attempt < 3) yield return null;
                    else yield return new WaitForSecondsRealtime(0.15f);
                    Physics.SyncTransforms();
                }
                Ranch.LoadCard.Say(going, attempt == 0 ? "Loading the land there" : "Finding open ground", Mathf.Min(0.8f, 0.2f + attempt * 0.1f), 60f);
                if (attempt == 0) yield return null;               // the card is drawn before the land loads
                ok = TryArrival(i, pl, out spot, out yaw);
            }
            Ranch.LoadCard.Say(going, "Arriving", 0.9f, 60f);
            if (!ok)
            {
                try { ok = LooseArrival(pl.x, pl.z, out spot); if (ok) yaw = FaceLandmark(pl, spot, 0f); }
                catch (Exception e) { Debug.LogWarning("[World] travel to " + pl.name + ", plain ground: " + e); ok = false; }
                if (ok) Debug.LogWarning("[World] travel to " + pl.name + ": no open ground, landed on plain ground at " + spot);
            }
            traveling = false;
            if (!ok)
            {
                // Every trip lands (user, Dec 25: "This is a message that should never happen"; B1510): with no land at
                // the place at all, it ends at your own ranch, whose ground is always there.
                Debug.LogWarning("[World] travel to " + pl.name + ": no ground at all, going to the ranch instead");
                i = 0;
                pl = places[0];
                yaw = 0f;
                Ranch.RanchMemory.EnsureLand(pl.x, pl.z);
                if (!LooseArrival(pl.x, pl.z, out spot))
                    spot = new Vector3(pl.x, TerrainY(pl.x, pl.z, out _) + 0.3f, pl.z);
            }
            try { Arrive(i, pl, spot, yaw); }
            catch (Exception e)
            {
                Debug.LogWarning("[World] travel to " + pl.name + ": " + e);
                Close();                                           // never leave the map up over a trip half made
            }
            Ranch.LoadCard.Done(0.7f, 6f);                         // stays while the place is still arriving
        }

#if UNITY_EDITOR
        /// <summary>The build's check of a trip (WorldBuilder.FarTripCheck): where it would land, by the same search as in play.</summary>
        public bool CheckTrip(int i, out Vector3 spot) =>
            TryArrival(i, places[i], out spot, out _) || LooseArrival(places[i].x, places[i].z, out spot);
#endif

        bool TryArrival(int i, Place pl, out Vector3 spot, out float yaw)
        {
            bool ok;
            NoteBodies(pl.x, pl.z);
            try { ok = ArrivalSpot(pl, out spot, out yaw); }
            catch (Exception e)
            {
                Debug.LogWarning("[World] travel to " + pl.name + ": " + e);
                ok = false;
                spot = Vector3.zero;
                yaw = 0f;
            }
            if (!ok && i == 0)
            {
                try { ok = HomeSpot(out spot, out yaw); }
                catch (Exception e) { Debug.LogWarning("[World] travel home: " + e); ok = false; }
            }
            bodies.Clear();
            return ok;
        }

        // Who stands near the place (user, Dec 31, 2026: "Through person after landing on him when teleporting to library",
        // B2030). People, horses and pets have no solid body the ground search can feel, so they are found by their
        // animators and a spot this near one is not taken. Yours and your horse's don't count.
        static readonly System.Collections.Generic.List<Vector3> bodies = new System.Collections.Generic.List<Vector3>();
        const float BodyRoom = 2.5f, BodyNear = 260f;

        static void NoteBodies(float x, float z)
        {
            bodies.Clear();
            var me = Ranch.RanchPlayer.Now;
            Transform mine = me != null ? me.transform : null, horse = me != null && me.Mount != null ? me.Mount.transform : null;
            foreach (var a in FindObjectsByType<Animator>(FindObjectsSortMode.None))
            {
                if (a == null || !a.isActiveAndEnabled) continue;
                var t = a.transform;
                if (mine != null && (t == mine || t.IsChildOf(mine))) continue;
                if (horse != null && (t == horse || t.IsChildOf(horse))) continue;
                Vector3 p = t.position;
                if (Mathf.Abs(p.x - x) < BodyNear && Mathf.Abs(p.z - z) < BodyNear) bodies.Add(p);
            }
        }

        static bool Crowded(Vector3 p)
        {
            foreach (var b in bodies)
                if (Mathf.Abs(b.y - p.y) < 2.5f && (b.x - p.x) * (b.x - p.x) + (b.z - p.z) * (b.z - p.z) < BodyRoom * BodyRoom) return true;
            return false;
        }

        /// <summary>The last way to arrive: the nearest dry, not too steep ground within 200 m, with no test of what
        /// stands round it, or else the ground right at the place.</summary>
        public static bool LooseArrival(float x, float z, out Vector3 spot)
        {
            spot = Vector3.zero;
            for (int ring = 0; ring <= 25; ring++)
            {
                int steps = ring == 0 ? 1 : 12;
                for (int k = 0; k < steps; k++)
                {
                    float a = (k + ring * 0.37f) / steps * Mathf.PI * 2f, r = ring * 8f;
                    float px = x + Mathf.Cos(a) * r, pz = z + Mathf.Sin(a) * r;
                    if (!Physics.Raycast(new Vector3(px, 900f, pz), Vector3.down, out RaycastHit h, 1400f, ~0, QueryTriggerInteraction.Ignore)) continue;
                    if (!Walkable(h) || h.normal.y < 0.8f) continue;
                    if (h.point.y < WorldSea.SeaLevel + 0.6f || WorldSea.DepthAt(h.point) > 0.05f) continue;
                    spot = h.point + Vector3.up * 0.3f;
                    return true;
                }
            }
            float g = TerrainY(x, z, out bool found);
            if (!found || g < WorldSea.SeaLevel + 0.6f) return false;
            spot = new Vector3(x, g + 0.3f, z);
            return true;
        }

        void Arrive(int i, Place pl, Vector3 spot, float yaw)
        {
            bool moved = false;
            try
            {
                // Ranch.RanchPlayer lives in another assembly: a ridden horse is placed (the rider goes with it),
                // on foot the player is, and a horse on the lead rope comes along.
                foreach (var mb in FindObjectsByType<Ranch.RanchPlayer>(FindObjectsSortMode.None))       // by type: not a walk over every script in the world (B2042)
                {
                    var t = mb.GetType();
                    const System.Reflection.BindingFlags F = System.Reflection.BindingFlags.Instance |
                        System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.NonPublic;
                    var mount = t.GetProperty("Mount", F)?.GetValue(mb) as Component;
                    var led = t.GetField("leading", F)?.GetValue(mb) as Component;
                    if (mount != null)
                    {
                        PutHorse(mount, spot, yaw);
                        (mb as Ranch.RanchPlayer)?.SetSafeSpot(spot);   // the rider's safety net moves along too
                        moved = true;
                    }
                    else
                    {
                        MovePlayer(mb.transform, spot, yaw);
                        moved = true;
                        // On foot the horse comes along: the one on the lead rope, or else the one last ridden (B456).
                        if (led == null) led = t.GetProperty("Companion", F)?.GetValue(mb) as Component;
                        if (led != null) PutHorse(led, spot + Quaternion.Euler(0f, yaw, 0f) * new Vector3(1.8f, 0f, -1.2f), yaw);
                    }
                    break;
                }
            }
            catch (Exception e) { Debug.LogWarning("[World] travel: " + e.Message); }
            // the view turns with them: on foot and in the saddle the camera ends up behind, looking at the landmark
            var rp = FindFirstObjectByType<Ranch.RanchPlayer>();
            if (moved && rp != null) rp.FaceArrival(yaw);
            if (!moved)
            {
                var v = Viewer();
                var body = v != null ? v.GetComponentInParent<CharacterController>() : null;
                if (body == null) body = FindFirstObjectByType<CharacterController>();
                if (body != null) { MovePlayer(body.transform, spot, yaw); moved = true; }
            }
            if (!moved)
            {
                toast = "You can't travel from here right now.";
                toastUntil = Time.unscaledTime + 4f;
                return;
            }
            Physics.SyncTransforms();
            Reveal(spot, revealRadius);
            fadeUntil = Time.unscaledTime + 0.7f;
            toast = "You are at " + Article(pl.Shown) + ".";
            toastUntil = Time.unscaledTime + 4f;
            picked = -1;
            Close();
        }

        static void PutHorse(Component horse, Vector3 spot, float yaw)
        {
            // PlaceAt(spot, yaw) also sets the horse's own heading, which it would otherwise turn back to next frame
            var mh = horse.GetType().GetMethod("PlaceAt", new[] { typeof(Vector3), typeof(float) });
            var m = horse.GetType().GetMethod("PlaceAt", new[] { typeof(Vector3) });
            if (mh != null) mh.Invoke(horse, new object[] { spot, yaw });
            else if (m != null) m.Invoke(horse, new object[] { spot });
            else MovePlayer(horse.transform, spot, yaw);
            horse.transform.rotation = Quaternion.Euler(0f, yaw, 0f);
        }

        static void MovePlayer(Transform who, Vector3 spot, float yaw)
        {
            var body = who.GetComponent<CharacterController>();
            bool was = body != null && body.enabled;
            if (body != null) body.enabled = false;                 // a CharacterController ignores position changes while on
            who.SetPositionAndRotation(spot, Quaternion.Euler(0f, yaw, 0f));
            if (body != null) body.enabled = was;
            var player = who.GetComponent<Ranch.RanchPlayer>();
            if (player != null) player.SetSafeSpot(spot);         // or the safety net sends them back (sea city)
        }

        void OnApplicationPause(bool paused) { if (paused) Save(); }
        void OnDestroy() { Save(); if (instance == this) { instance = null; IsOpen = false; } }

        /// <summary>True once the player has been in the hidden sea city (B151). Without a map in the scene: true.</summary>
        public static bool SeaCityFound
        {
            get
            {
                if (Find() == null) return true;
                if (!instance.loaded) instance.Load();
                return instance.foundSeaCity;
            }
        }

        static Transform Viewer()
        {
            var cam = Camera.main;
            return cam != null ? cam.transform : null;
        }

        void Update()
        {
            if (!loaded) Load();
            if (Time.unscaledTime < nextScan) return;
            nextScan = Time.unscaledTime + 0.5f;
            var v = Viewer();
            if (v == null) return;
            Reveal(v.position, revealRadius);
            if (!foundSeaCity && v.position.y < WorldSea.CityRoof && WorldSea.InMerCity(v.position)) {     // in it, not in a boat's place far above (B151)
                foundSeaCity = true; dirtySave = true; }
            FindPlaces(v.position);
        }

        void Reveal(Vector3 p, float radius)
        {
            float cell = 2f * half / Cells;
            int cx = Mathf.FloorToInt((p.x + half) / cell), cz = Mathf.FloorToInt((p.z + half) / cell);
            int r = Mathf.CeilToInt(radius / cell);
            for (int z = cz - r; z <= cz + r; z++)
                for (int x = cx - r; x <= cx + r; x++)
                {
                    if (x < 0 || z < 0 || x >= Cells || z >= Cells) continue;
                    float dx = (x + 0.5f) * cell - half - p.x, dz = (z + 0.5f) * cell - half - p.z;
                    if (dx * dx + dz * dz > radius * radius) continue;
                    int i = z * Cells + x;
                    if (seen[i]) continue;
                    seen[i] = true;
                    fogDirty = true;
                    dirtySave = true;
                }
        }

        // The fog grid spans the whole world, so a save made when the world was a different size (B688: 7.8 km
        // grew to 9 km) is moved cell by cell to the same ground in the new grid.
        void RemapFog(int savedHalf)
        {
            if (savedHalf <= 0 || Mathf.Abs(savedHalf - half) < 1f) return;
            var old = (bool[])seen.Clone();
            System.Array.Clear(seen, 0, seen.Length);
            float oc = 2f * savedHalf / Cells, nc = 2f * half / Cells;
            for (int z = 0; z < Cells; z++)
                for (int x = 0; x < Cells; x++)
                {
                    if (!old[z * Cells + x]) continue;
                    float wx0 = -savedHalf + x * oc, wz0 = -savedHalf + z * oc;
                    int x0 = Mathf.FloorToInt((wx0 + half) / nc), x1 = Mathf.FloorToInt((wx0 + oc - 0.01f + half) / nc);
                    int z0 = Mathf.FloorToInt((wz0 + half) / nc), z1 = Mathf.FloorToInt((wz0 + oc - 0.01f + half) / nc);
                    for (int zz = Mathf.Max(0, z0); zz <= Mathf.Min(Cells - 1, z1); zz++)
                        for (int xx = Mathf.Max(0, x0); xx <= Mathf.Min(Cells - 1, x1); xx++)
                            seen[zz * Cells + xx] = true;
                }
            dirtySave = true;
        }

        bool Seen(float x, float z)
        {
            float cell = 2f * half / Cells;
            int cx = Mathf.FloorToInt((x + half) / cell), cz = Mathf.FloorToInt((z + half) / cell);
            return cx >= 0 && cz >= 0 && cx < Cells && cz < Cells && seen[cz * Cells + cx];
        }

        void OnGUI()
        {
            // Open, the map is a full-screen page: the HUD under it draws nothing, not even its icons (B1170).
            if (!IsOpen) { DrawMap(); return; }
            Ranch.RanchHud.Cover();
            Ranch.RanchHud.MenuDraws(true);
            // The map lays out its own names round their squares; nothing on it is moved by the HUD's free-space
            // search (that put the title and names on top of places, B1443), and a clash still fails the HUD stills.
            HorseChapter.UiLook.HudSpace.Hold = true;
            try { DrawMap(); }
            finally { Ranch.RanchHud.MenuDraws(false); HorseChapter.UiLook.HudSpace.Hold = false; }
        }

        void DrawMap()
        {
            if (!loaded) return;
            GUI.depth = -50;                                      // above the HUD
            if (pixel != null && Time.unscaledTime < fadeUntil)
            {
                GUI.color = new Color(0f, 0f, 0f, Mathf.Clamp01((fadeUntil - Time.unscaledTime) / 0.5f));
                GUI.DrawTexture(new Rect(0, 0, GameScreen.width, GameScreen.height), pixel);
                GUI.color = Color.white;
            }
            if (!IsOpen && toast != null && Time.unscaledTime < toastUntil)
            {
                float tu = Mathf.Max(14f, Ranch.RanchHud.FontBase / 26f);
                var ts = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true, fontSize = Mathf.RoundToInt(tu * 0.85f) };
                var tr = new Rect(GameScreen.width * 0.14f, GameScreen.height * 0.2f, GameScreen.width * 0.72f, tu * 2.6f);
                GUI.color = Color.white;
                Ranch.RanchHud.Notice(tr, toast, ts);
            }
            if (!IsOpen || map == null) { picked = -1; cluster.Clear(); return; }
            if (fogDirty)
            {
                // texture row 0 is the bottom = south, the same as cell row 0
                var cloud = new Color32(226, 222, 208, 255);
                for (int i = 0; i < fogPixels.Length; i++) { cloud.a = (byte)(seen[i] || unlockAll ? 0 : 255); fogPixels[i] = cloud; }
                fog.SetPixels32(fogPixels);
                fog.Apply();
                fogDirty = false;
            }
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold };
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = false };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            float sw = GameScreen.width, sh = GameScreen.height;
            // A solid page under the whole map screen: no game view above or below the map (B1446).
            GUI.color = new Color(0.09f, 0.11f, 0.10f, 1f);
            GUI.DrawTexture(new Rect(0f, 0f, sw, sh), pixel);
            GUI.color = Color.white;
            var safe = GameScreen.safeArea;
            var area = new Rect(safe.x, sh - safe.yMax, safe.width, safe.height);      // GUI space has y down
            // sized from the shorter side, so an upright phone gets the same small header as a sideways one (B512)
            float u = Mathf.Max(13f, Mathf.Min(sh / 26f, sw / 22f));
            title.fontSize = Mathf.RoundToInt(u * 1.1f);
            label.fontSize = Mathf.RoundToInt(u * 0.62f);
            button.fontSize = Mathf.RoundToInt(u * 0.8f);

            GUI.color = new Color(0.07f, 0.09f, 0.08f, 0.94f);
            Ranch.RanchHud.Shape(new Rect(0, 0, sw, sh), pixel);
            GUI.color = Color.white;

            float bar = u * 2.6f;
            float side = Mathf.Min(area.width, area.height - bar - u * 2.8f);
            // The button home (B1891) goes under the travel bar, or at the bottom beside the map where a wide screen leaves
            // room there; where there is neither, the map gives up a row for it.
            float homeW = u * 9f, homeH = u * 1.9f;
            bool homeBeside = area.height - bar - side < u * 2.8f + homeH + u * 0.4f && (area.width - side) / 2f >= homeW + u * 0.8f;
            if (!homeBeside) side = Mathf.Min(side, area.height - bar - u * 2.8f - homeH - u * 0.4f);
            var box = new Rect(area.x + (area.width - side) / 2f, area.y + bar, side, side);
            var homeR = homeBeside ? new Rect(area.x + ((area.width - side) / 2f - homeW) / 2f, area.yMax - homeH - u * 0.4f, homeW, homeH)
                                   : new Rect(area.x + (area.width - homeW) / 2f, box.yMax + u * 2.4f + u * 0.4f, homeW, homeH);

            // the part of the world on screen: everything, or a square around the viewer
            var v = Viewer();
            Vector3 vp = v != null ? v.position : Vector3.zero;
            float baseSpan = whole ? 2f * half : Mathf.Min(nearSpan, 2f * half);
            var ev = Event.current;
            var zoomIn = new Rect(box.xMax - u * 2.6f, box.yMax - u * 2.6f, u * 2.2f, u * 2.2f);
            var zoomOut = new Rect(zoomIn.x - u * 2.5f, zoomIn.y, zoomIn.width, zoomIn.height);
            // two fingers on the map: pinch to zoom
            if (Input.touchCount >= 2)
            {
                float pd = (Input.GetTouch(0).position - Input.GetTouch(1).position).magnitude;
                if (pinchFrom < 0f) { pinchFrom = Mathf.Max(1f, pd); pinchZoom = zoom; }
                else zoom = Mathf.Clamp(pinchZoom * pd / pinchFrom, 1f, MaxZoom);
                dragged = true;                                    // a pinch is never a tap on a place
            }
            else pinchFrom = -1f;
            // a mouse's wheel zooms too (B1701)
            if (ev.type == EventType.ScrollWheel && box.Contains(ev.mousePosition) && cluster.Count == 0)
            {
                zoom = Mathf.Clamp(zoom * Mathf.Pow(1.12f, -ev.delta.y), 1f, MaxZoom);
                ev.Use();
            }
            float span = baseSpan / zoom;
            float cx = whole ? 0f : vp.x, cz = whole ? 0f : vp.z;
            pan.x = Mathf.Clamp(pan.x, -half - cx + span / 2f, half - cx - span / 2f);
            pan.y = Mathf.Clamp(pan.y, -half - cz + span / 2f, half - cz - span / 2f);
            float x0 = Mathf.Clamp(cx + pan.x - span / 2f, -half, half - span);
            float z0 = Mathf.Clamp(cz + pan.y - span / 2f, -half, half - span);
            var uv = new Rect((x0 + half) / (2f * half), (z0 + half) / (2f * half), span / (2f * half), span / (2f * half));
            GUI.DrawTextureWithTexCoords(box, map, uv);
            GUI.DrawTextureWithTexCoords(box, fog, uv);

            Vector2 ToScreen(float x, float z) =>
                new Vector2(box.x + (x - x0) / span * box.width, box.y + (1f - (z - z0) / span) * box.height);

            // Places that sit close together would stack their names and their tap areas (B404). So: a tap is matched
            // to the places under it here, and when it covers more than one a short list opens to choose from; a name
            // is drawn only where it does not run into a name already drawn (the chosen place always shows its name).
            float hitR = u * 1.5f;
            bool onZoom = zoomIn.Contains(ev.mousePosition) || zoomOut.Contains(ev.mousePosition);
            if (cluster.Count > 0 && ev.type == EventType.MouseDown && !ClusterRect(box, u).Contains(ev.mousePosition))
            {
                cluster.Clear();                                    // a tap beside the list closes it
                ev.Use();
            }
            else if (cluster.Count == 0 && ev.type == EventType.MouseDown && box.Contains(ev.mousePosition) && !onZoom)
            {
                downAt = ev.mousePosition;                         // a tap picks on lifting; a drag pans the map
                downInBox = true;
                dragged = Input.touchCount >= 2;
                ev.Use();
            }
            else if (downInBox && ev.type == EventType.MouseDrag)
            {
                if ((ev.mousePosition - downAt).magnitude > u * 0.6f) dragged = true;
                if (dragged && Input.touchCount < 2)
                {
                    pan.x -= ev.delta.x / box.width * span;
                    pan.y += ev.delta.y / box.height * span;
                }
                ev.Use();
            }
            else if (downInBox && ev.type == EventType.MouseUp && (dragged || cluster.Count > 0))
            {
                downInBox = false;
                ev.Use();
            }
            else if (downInBox && ev.type == EventType.MouseUp)
            {
                downInBox = false;
                int best = -1;
                float bestD = float.MaxValue;
                for (int pi = 0; pi < places.Length; pi++)
                {
                    var p = places[pi];
                    if (!Found(pi) || (p.hidden && !foundSeaCity)) continue;
                    if (p.x < x0 || p.x > x0 + span || p.z < z0 || p.z > z0 + span) continue;
                    float dd = (ToScreen(p.x, p.z) - ev.mousePosition).sqrMagnitude;
                    if (dd > hitR * hitR) continue;
                    cluster.Add(pi);
                    if (dd < bestD) { bestD = dd; best = pi; }
                }
                if (cluster.Count == 1) { picked = best; cluster.Clear(); }
                else if (cluster.Count > 1) { picked = -1; if (cluster.Count > 8) cluster.RemoveRange(8, cluster.Count - 8); }
                ev.Use();
            }

            labelRects.Clear();
            markerRects.Clear();
            // two passes: every marker first, then the names on top (the chosen place first, so it always gets its name)
            for (int pi = 0; pi < places.Length; pi++)
            {
                var p = places[pi];
                bool can = Found(pi);
                // Every landmark is marked from the start, also under the unexplored cover, but it is named only once
                // the player has been there (B403). The sea city stays off the map until it has been found.
                if (p.hidden && !foundSeaCity) continue;
                if (p.x < x0 || p.x > x0 + span || p.z < z0 || p.z > z0 + span) continue;
                var s = ToScreen(p.x, p.z);
                float d = u * (can ? 0.34f : 0.24f);
                if (picked == pi)
                {
                    GUI.color = Color.white;
                    Ranch.RanchHud.Shape(new Rect(s.x - d - 4f, s.y - d - 4f, 2f * d + 8f, 2f * d + 8f), pixel);
                }
                markerRects.Add(new Rect(s.x - d - 1f, s.y - d - 1f, 2f * d + 2f, 2f * d + 2f));
                GUI.color = new Color(0f, 0f, 0f, 0.85f);
                Ranch.RanchHud.Shape(new Rect(s.x - d - 1f, s.y - d - 1f, 2f * d + 2f, 2f * d + 2f), pixel);
                GUI.color = can ? new Color(1f, 0.92f, 0.55f, 1f) : new Color(0.72f, 0.72f, 0.7f, 1f);
                Ranch.RanchHud.Shape(new Rect(s.x - d, s.y - d, 2f * d, 2f * d), pixel);
                if (p.cave)
                {
                    // every cave carries the same dark mouth, so none stands out
                    GUI.color = new Color(0.06f, 0.05f, 0.05f, 1f);
                    Ranch.RanchHud.Shape(new Rect(s.x - d * 0.5f, s.y - d * 0.35f, d, d * 1.35f), pixel);
                }
            }
            MapBox = box;
            ExtraMarkers?.Invoke(ToScreen, u);
            markerRects.Add(zoomIn);                               // no name under the zoom buttons
            markerRects.Add(zoomOut);
            // the red arrow that marks you is drawn over the names, so no name goes under it (B1443: it hid Central Park)
            if (v != null && vp.x >= x0 && vp.x <= x0 + span && vp.z >= z0 && vp.z <= z0 + span)
            {
                var me = ToScreen(vp.x, vp.z);
                markerRects.Add(new Rect(me.x - u * 0.8f, me.y - u * 0.8f, u * 1.6f, u * 1.6f));
            }
            for (int k = -1; k < places.Length; k++)
            {
                int pi = k < 0 ? picked : k;
                if (pi < 0 || pi >= places.Length || (k >= 0 && pi == picked)) continue;
                var p = places[pi];
                if (!Found(pi) || (p.hidden && !foundSeaCity)) continue;
                if (p.x < x0 || p.x > x0 + span || p.z < z0 || p.z > z0 + span) continue;
                var s = ToScreen(p.x, p.z);
                float d = u * 0.34f;
                float lw = label.CalcSize(new GUIContent(p.Shown)).x + u * 0.5f, lh = u * 0.9f;
                // Under the marker first; if a nearer name already sits there, above it, then to its right or left
                // (Timber Pond lost its name under Logging Camp's, 265 m north: "Timber Pond disappeared on map?").
                float cxl = Mathf.Clamp(s.x - lw / 2f, box.x, Mathf.Max(box.x, box.xMax - lw));
                float cyl = Mathf.Clamp(s.y - lh / 2f, box.y, Mathf.Max(box.y, box.yMax - lh));
                labelTry[0] = new Rect(cxl, s.y + d, lw, lh);
                labelTry[1] = new Rect(cxl, s.y - d - lh, lw, lh);
                labelTry[2] = new Rect(Mathf.Min(s.x + d + 2f, Mathf.Max(box.x, box.xMax - lw)), cyl, lw, lh);
                labelTry[3] = new Rect(Mathf.Max(box.x, s.x - d - 2f - lw), cyl, lw, lh);
                labelTry[4] = new Rect(cxl, s.y + d + lh, lw, lh);           // a line further out, below or above
                labelTry[5] = new Rect(cxl, s.y - d - 2f * lh, lw, lh);
                // every name stays inside the map, never up in the title row with its buttons (B1443)
                for (int ti = 0; ti < labelTry.Length; ti++)
                    labelTry[ti].y = Mathf.Clamp(labelTry[ti].y, box.y, Mathf.Max(box.y, box.yMax - lh));
                var r = labelTry[0];
                bool clash = pi != picked;
                if (clash)
                    for (int ti = 0; ti < labelTry.Length && clash; ti++)
                    {
                        r = labelTry[ti];
                        clash = false;
                        for (int q = 0; q < labelRects.Count && !clash; q++) clash = labelRects[q].Overlaps(r);
                        // nor on another place's square (B1443: names sat on the City and Racetrack squares)
                        // (your ranch and Wild Oaks, the first two places, may cover a neighbor's square rather than go
                        // unnamed: Wild Oaks lost its name among the arena, racetrack and shops round it, B1496)
                        for (int q = 0; q < markerRects.Count && !clash && pi > 1; q++)
                            clash = markerRects[q].Overlaps(r) && !markerRects[q].Contains(s);
                        if (r.Overlaps(zoomIn) || r.Overlaps(zoomOut)) clash = true;   // never under the zoom buttons
                    }
                if (clash) continue;                                  // no room on any side: its name is in the list a tap opens
                labelRects.Add(r);
                GUI.color = new Color(0f, 0f, 0f, pi == picked ? 0.75f : 0.45f);
                Ranch.RanchHud.Shape(r, pixel);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(r, p.Shown, label);
            }

            if (v != null && vp.x >= x0 && vp.x <= x0 + span && vp.z >= z0 && vp.z <= z0 + span)
            {
                var s = ToScreen(vp.x, vp.z);
                float d = u * 0.75f;
                var m = GUI.matrix;
                GUIUtility.RotateAroundPivot(v.eulerAngles.y, s);
                GUI.color = Color.white;
                Ranch.RanchHud.Shape(new Rect(s.x - d, s.y - d, 2f * d, 2f * d), dot);     // texture's top (v = 1) is the arrow tip
                GUI.matrix = m;
            }

            DrawHerds(ToScreen, box, u);

            GUI.color = Color.white;
            // header: the two buttons on the right, the title in what is left of the row, or no title when it has no
            // room (it used to be drawn under the buttons on an upright phone, B512)
            float bh = Mathf.Min(bar - u * 0.6f, u * 1.9f);
            float bw = Mathf.Min(u * 5.2f, (box.width - u * 0.4f) * 0.3f);
            // a small margin from the screen's edge, so Close is never cut off (B1443)
            var closeR = new Rect(Mathf.Min(box.xMax, area.xMax - u * 0.3f) - bw, area.y + (bar - bh) / 2f, bw, bh);
            var wholeR = new Rect(closeR.x - bw - u * 0.4f, closeR.y, bw, bh);
            float titleX = Mathf.Max(box.x, area.x + u * 0.3f);       // in from the screen's edge (B1443)
            float titleW = wholeR.x - titleX - u * 0.4f;
            if (titleW >= title.CalcSize(new GUIContent("World Map")).x)
                Ranch.RanchHud.Label(new Rect(titleX, area.y + u * 0.2f, titleW, bar - u * 0.4f), "World Map", title);
            // the hidden unlock (B1102, user: "need a secret code ... to unlock all world map landmarks"): tap the
            // title row, left of the buttons, 7 times quickly
            var secretR = new Rect(box.x, area.y, Mathf.Max(0f, wholeR.x - box.x - u * 0.4f), bar);
            // an invisible tap area, not a drawn button
            if (ev.type == EventType.MouseDown && secretR.Contains(ev.mousePosition)) { SecretTap(); ev.Use(); }
            if (Ranch.RanchHud.Button(closeR, "Close", button)) { Close(); Ranch.OpenMenus.BackToList(); }
            if (Ranch.RanchHud.Button(wholeR, whole ? "Nearby" : "Whole world", button))
            {
                whole = !whole;
                zoom = 1f;
                pan = Vector2.zero;
                cluster.Clear();
            }
            if (cluster.Count <= 1)                                // the "Which place?" list hides them while it is open
            {
                if (Ranch.RanchHud.Button(zoomIn, "+", button)) zoom = Mathf.Min(MaxZoom, zoom * 2f);
                if (Ranch.RanchHud.Button(zoomOut, "-", button)) zoom = Mathf.Max(1f, zoom / 2f);
            }
            // a trip that could not be made says why here, on the map, which stays open (B1495: the word used to be
            // drawn only once the map was closed, so a failed "Travel here" looked like a button that did nothing)
            if (traveling || (toast != null && Time.unscaledTime < toastUntil))
            {
                var tr = new Rect(box.x + u * 0.5f, box.y + u * 0.4f, box.width - u, u * 1.8f);
                GUI.color = Color.white;
                Ranch.RanchHud.Notice(tr, traveling ? "Teleporting to " + Article(travelName) + "..." : toast, label);
            }

            // travel bar under the map: what to do, or the chosen place and its button
            var hint = new Rect(box.x, box.yMax, box.width, u * 2.4f);
            GUI.color = new Color(0.05f, 0.07f, 0.06f, 0.78f);
            Ranch.RanchHud.Shape(hint, pixel);
            GUI.color = Color.white;
            if (Found(picked) && picked < places.Length)
            {
                float tw = u * 9f;
                Ranch.RanchHud.Label(new Rect(hint.x + u * 0.6f, hint.y, hint.width - tw - u * 1.6f, hint.height), places[picked].Shown, title);
                if (Ranch.RanchHud.Button(new Rect(hint.xMax - tw - u * 0.5f, hint.y + u * 0.3f, tw, hint.height - u * 0.6f), traveling ? "Teleporting..." : "Travel here", button))
                    TravelTo(picked);
            }
            else Ranch.RanchHud.Label(hint, PcPlay.PcInput.On ? "Click a gold place to travel there. Turn the wheel or + to zoom in" : "Tap a gold place to travel there. Pinch or + to zoom in", label);

            // straight home, from anywhere (user, Dec 28, 2026, B1891: "Add a button at bottom of map to immediately take you
            // to your ranch"); your ranch is the first place of the list
            if (cluster.Count <= 1 && places.Length > 0 && Ranch.RanchHud.Button(homeR, "Go to my ranch", button)) TravelTo(0);

            if (cluster.Count > 1)
            {
                var cr = ClusterRect(box, u);
                GUI.color = new Color(0.05f, 0.07f, 0.06f, 0.96f);
                Ranch.RanchHud.Shape(cr, pixel);
                GUI.color = Color.white;
                float row = u * 2.4f;
                Ranch.RanchHud.Label(new Rect(cr.x + u * 0.6f, cr.y, cr.width - u * 1.2f, row), "Which place?", title);
                int chosen = -1;
                for (int k = 0; k < cluster.Count; k++)
                {
                    var br = new Rect(cr.x + u * 0.5f, cr.y + row * (k + 1), cr.width - u, row - u * 0.3f);
                    if (Ranch.RanchHud.Button(br, places[cluster[k]].Shown, button)) chosen = cluster[k];
                }
                if (chosen >= 0) { picked = chosen; cluster.Clear(); }
            }

            // The map covers the whole screen, so a tap the map itself did not take (on the title, the dark edges, a
            // name) must not reach the HUD under it. It used to: a tap on the title hit the Menu button below, the
            // menu opened hidden behind the map and covered every button, the map's own too, and the game looked
            // locked (user, Dec 24).
            var left = Event.current;
            if (left.type == EventType.MouseDown || left.type == EventType.MouseUp || left.type == EventType.MouseDrag
                || left.type == EventType.ScrollWheel)
                left.Use();
        }
    }
}
