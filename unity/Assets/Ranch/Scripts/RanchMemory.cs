using System;
using System.Runtime.InteropServices;
using Unity.Profiling;
using UnityEngine;
using UnityEngine.Profiling;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace Ranch
{
    /// <summary>
    /// Keeps the game inside the memory iOS (and Android) allows it (B233: the 3 GB iPad closed in play, last in the house).
    /// Unity's own count showed about 750 MB at the time, far under the limit, so most of what iOS counts is
    /// outside that number. This reads the two figures iOS itself goes by (the app's footprint and how much it
    /// may still take), puts them in the crash line, and sheds load in three steps when the room runs short or
    /// iOS sends a warning: smaller textures first, then shadows, distance detail and render size.
    /// </summary>
    [DefaultExecutionOrder(-1000)]       // land under the player is loaded before anything moves this frame
    public class RanchMemory : MonoBehaviour
    {
#if UNITY_IOS && !UNITY_EDITOR
        [DllImport("__Internal")] static extern long AHC_MemoryFootprint();
        [DllImport("__Internal")] static extern long AHC_MemoryAvailable();
#endif

        /// <summary>What iOS counts against the app's limit, in MB; -1 where it can't be read.</summary>
        public static int FootprintMb()
        {
#if UNITY_IOS && !UNITY_EDITOR
            try { long v = AHC_MemoryFootprint(); return v < 0 ? -1 : (int)(v / (1024 * 1024)); } catch (Exception) { return -1; }
#elif UNITY_ANDROID && !UNITY_EDITOR
            long kb = ProcKb("/proc/self/status", "VmRSS:");                  // what the app holds in memory
            return kb < 0 ? -1 : (int)(kb / 1024);
#else
            return -1;
#endif
        }

        /// <summary>How much more the app may take before iOS closes it, in MB; -1 where it can't be read.</summary>
        public static int AvailableMb()
        {
#if UNITY_IOS && !UNITY_EDITOR
            try { long v = AHC_MemoryAvailable(); return v <= 0 ? -1 : (int)(v / (1024 * 1024)); } catch (Exception) { return -1; }
#elif UNITY_ANDROID && !UNITY_EDITOR
            // Android's match for the iOS reading (B660): what the system can still hand out, less a margin,
            // because Android starts closing background apps, and then the game, before that reaches zero
            // (the margin is our estimate, not a figure Android publishes for every phone).
            long kb = ProcKb("/proc/meminfo", "MemAvailable:");
            return kb < 0 ? -1 : Mathf.Max(1, (int)(kb / 1024) - AndroidKillMarginMb);
#else
            return -1;
#endif
        }

#if UNITY_ANDROID && !UNITY_EDITOR
        const int AndroidKillMarginMb = 256;

        /// <summary>One "Name:   123 kB" line of a /proc file, in kB; -1 where it can't be read.</summary>
        static long ProcKb(string file, string key)
        {
            try
            {
                foreach (string line in System.IO.File.ReadLines(file))
                {
                    if (!line.StartsWith(key, StringComparison.Ordinal)) continue;
                    string rest = line.Substring(key.Length).Trim();
                    int sp = rest.IndexOf(' ');
                    long v;
                    return long.TryParse(sp > 0 ? rest.Substring(0, sp) : rest, out v) ? v : -1;
                }
            }
            catch (Exception) { }
            return -1;
        }
#endif

        /// <summary>How far the load has been cut: 0 none, 3 everything.</summary>
        public static int Shed { get; private set; }
        static int lowestFree = int.MaxValue;

        /// <summary>The readings for the crash line.</summary>
        public static string Report()
        {
            int foot = FootprintMb(), free = AvailableMb();
            long heap = 0;
            try { heap = Profiler.GetMonoHeapSizeLong() / (1024 * 1024); } catch (Exception) { }
            string s = "heap " + heap;
            // named for the system the game runs on (B1448: an Android phone read "iOS counts")
            if (foot >= 0) s += (Application.platform == RuntimePlatform.Android ? ", Android counts " : ", iOS counts ") + foot;
            if (free >= 0) s += ", free " + free + (lowestFree < int.MaxValue ? " (low " + lowestFree + ")" : "");
            long gfx = Read(gfxUsed), gc = Read(gcReserved);
            if (gfx > 0) s += ", gfx " + gfx;
            if (gc > 0) s += ", gc " + gc;
            // Where the footprint goes (B809): what Unity itself tracks (graphics and sound included), and the rest (the graphics
            // driver's own copies, compiled shaders, code and system libraries), which only the footprint shows.
            long unity = Read(totalUsed), audio = Read(audioUsed);
            if (unity > 0) s += ", unity " + unity;
            if (audio > 0) s += ", audio " + audio;
            // B804: memory Unity has taken from the device but is not using right now (freed places leave it behind).
            // It is part of "outside unity" below, so this says how much of that is Unity's own spare room.
            long held = Read(totalHeld);
            if (held > unity && unity > 0) s += ", unity spare " + (held - unity);
            if (foot > 0 && unity > 0) s += ", outside unity " + Mathf.Max(0, foot - (int)unity);
            try { if (QualitySettings.streamingMipmapsActive) s += ", tex " + (Texture.currentTextureMemory / (1024 * 1024)) + "/" + (Texture.desiredTextureMemory / (1024 * 1024)); } catch (Exception) { }
            if (foot >= 0 && firstFoot > 0 && Time.realtimeSinceStartup - firstAt > 30f)
                s += ", grew " + (foot - firstFoot) + " in " + Mathf.RoundToInt((Time.realtimeSinceStartup - firstAt) / 60f) + " min";
            if (RanchPlaceStream.LoadedCount > 0) s += ", places " + RanchPlaceStream.LoadedCount;
            // B2042: wall shapes built away from the main thread as buildings streamed in, and on every core at once after a jump.
            if (RanchWallBake.Built + RanchWallBake.BuiltAtOnce > 0) s += ", walls built aside " + RanchWallBake.Built + " + " + RanchWallBake.BuiltAtOnce;
            if (Freed > 0) s += ", cleanups " + Freed;
            if (room < float.MaxValue) s += ", real within " + Mathf.RoundToInt(room);
            if (cleanups > 0) s += ", cleaned " + cleanups + "x";
            if (Shed > 0) s += ", shed " + Shed;
            if (routine > 0) s += ", warnings passed over " + routine;
            return s;
        }

        // How many meshes, materials, textures, render targets, sound clips and objects are in memory, and how many
        // more than once play had settled (B809). Something made during play and never let go shows as a count that
        // keeps climbing; refreshed at most every 5 s, since the count walks every object.
        static readonly string[] kindNames = { "meshes", "materials", "textures", "render targets", "sounds", "objects" };
        static int[] firstKinds;
        static string kindsText = "";
        static float kindsAt = -10f;

        static int[] CountKinds()
        {
            try
            {
                return new[]
                {
                    Resources.FindObjectsOfTypeAll<Mesh>().Length, Resources.FindObjectsOfTypeAll<Material>().Length,
                    Resources.FindObjectsOfTypeAll<Texture2D>().Length, Resources.FindObjectsOfTypeAll<RenderTexture>().Length,
                    Resources.FindObjectsOfTypeAll<AudioClip>().Length, Resources.FindObjectsOfTypeAll<GameObject>().Length,
                };
            }
            catch (Exception) { return null; }
        }

        /// <summary>For the Memory page: counts in memory now, with the change since play settled.</summary>
        public static string Kinds()
        {
            if (Time.unscaledTime - kindsAt < 5f) return kindsText;
            kindsAt = Time.unscaledTime;
            var now = CountKinds();
            if (now == null) return kindsText = "";
            // Where the footprint can't be read (so the settle point below is never noted), the first look is the base.
            if (firstKinds == null && firstFoot < 0 && Time.realtimeSinceStartup > 20f) firstKinds = now;
            var sb = new System.Text.StringBuilder();
            for (int i = 0; i < now.Length; i++)
            {
                if (i > 0) sb.Append(", ");
                sb.Append(kindNames[i]).Append(' ').Append(now[i]);
                if (firstKinds != null) { int d = now[i] - firstKinds[i]; if (d != 0) sb.Append(d > 0 ? " (+" : " (").Append(d).Append(')'); }
            }
            return kindsText = sb.ToString();
        }

        // Unity's own counters for graphics memory and the script heap; both work in release builds.
        static ProfilerRecorder gfxUsed, gcReserved, totalUsed, audioUsed, totalHeld;
        static int firstFoot = -1, cleanups;
        static float firstAt;

        static long Read(ProfilerRecorder r)
        {
            try { return r.Valid ? r.LastValue / (1024 * 1024) : 0; } catch (Exception) { return 0; }
        }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Begin()
        {
            try
            {
                if (!gfxUsed.Valid) gfxUsed = ProfilerRecorder.StartNew(ProfilerCategory.Memory, "Gfx Used Memory");
                if (!gcReserved.Valid) gcReserved = ProfilerRecorder.StartNew(ProfilerCategory.Memory, "GC Reserved Memory");
                if (!totalUsed.Valid) totalUsed = ProfilerRecorder.StartNew(ProfilerCategory.Memory, "Total Used Memory");
                if (!totalHeld.Valid) totalHeld = ProfilerRecorder.StartNew(ProfilerCategory.Memory, "Total Reserved Memory");
                if (!audioUsed.Valid) audioUsed = ProfilerRecorder.StartNew(ProfilerCategory.Memory, "Audio Used Memory");
            }
            catch (Exception) { }
            if (FindFirstObjectByType<RanchMemory>() != null) return;
            var go = new GameObject("Memory guard");
            DontDestroyOnLoad(go);
            go.AddComponent<RanchMemory>();
        }

        // ---------------------------------------------------------------- the world, near part only
        // On 3 GB devices (and on any device once the load has been cut to step 2) only the land near the
        // player is drawn. All 146 pieces of the world used to be set up for drawing at once, each with its own
        // height and surface maps on the graphics chip. The ground stays solid everywhere (the colliders stay),
        // so people and horses far away keep standing; land beyond the reach simply is not drawn.
        const float NearReach = 900f, NearReachShed = 700f, ReachSlack = 150f;
        /// <summary>A device with 3 GB of memory.</summary>
        public static bool Tiny => tiny ?? (tiny = SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200).Value;
        static bool? tiny;      // asked once: it was read several times for each of 11,700 places at every look (B2042)
        Terrain[] land;
        float landAt;
        Transform player;
        Vector3 lastSpot;

        // Far land is not kept in memory at all (B540: "what is not visible should not be kept in memory for the
        // sake of devices like low memory ipad"). The build moves each world piece's land data (heights, ground
        // maps, trees) into Resources and leaves the piece switched off (Ranch.EditorTools.RanchTileStream). Here
        // the pieces within reach are loaded and switched on, and pieces left behind are switched off and their
        // data let go. The reach is what the camera can see (it draws to 1500 m), or less on a 3 GB device.
        const float SeeReach = 1650f;
        // Fast travel: places this near the arrival point come on before the search (B1251). It was 300 m, which in the city
        // is hundreds of buildings loaded and their walls built in one frame, on a black screen for 10 seconds or more on an
        // Android phone (user, Dec 31, 2026: "Still took 10+ secs of black screen to teleport to horse market"). The search
        // for open ground looks only near the place; the rest follows in the background under the loading card (B1974).
        const float PlaceNear = 150f;
        static RanchMemory instance;
        RanchTileData[] streamed;
        RanchTileData loading;
        ResourceRequest loadReq;
        int loadedCount = -1;

        /// <summary>Loads the land at a point now (fast travel looks for open ground there before moving you).</summary>
        public static void EnsureLand(float x, float z)
        {
            if (instance == null) return;
            instance.FindStreamed();
            var at = new Vector3(x, 0f, z);
            if (instance.streamed != null)
                foreach (var tile in instance.streamed)
                    if (tile != null && Gap(at, tile.transform.position, tile.size) < 40f) instance.LoadNow(tile);
            // The home ranch keeps its ground but stops being drawn from afar, and land that isn't drawn is missing from
            // Terrain.activeTerrains: draw it again before anything looks for ground there (B1510).
            if (instance.land != null)
                foreach (var t in instance.land)
                {
                    if (t == null || t.terrainData == null || Gap(at, t.transform.position, t.terrainData.size) >= 40f) continue;
                    if (!t.enabled) t.enabled = true;
                    if (!t.gameObject.activeSelf) t.gameObject.SetActive(true);     // a world piece kept in the scene, switched off by distance
                }
            // The places there come on too, with their walls (user, Dec 25: "teleport to Central Park put person in a
            // fountain / a second teleport was outside the fountain"; B1251): a far place is switched off with its
            // colliders, so the search for open ground saw only grass where the fountain basin stands.
            if (instance.things == null) instance.CollectThings();
            nowPlaces.Clear();
            foreach (var th in instance.things)
            {
                float d = th.go != null ? Flat(at, th.at) : float.MaxValue;
                if (d > PlaceNear) continue;
                if (!th.keep && !th.go.activeSelf) th.go.SetActive(true);
                // On 3 GB only what could stand at the arrival point itself: the area being left is still in memory (B1143).
                if (th.stream != null && !th.stream.Ready && (!Tiny || d < NowReachSmall)) nowPlaces.Add(th.stream);
            }
            // All of them together: their walls' shapes are built on every core at once, not one place after the other (B2042).
            RanchPlaceStream.LoadNow(nowPlaces);
            nowPlaces.Clear();
            Physics.SyncTransforms();
        }

#if UNITY_EDITOR
        // The build's check of trips from far away (WorldBuilder.FarTripCheck, B1510): puts land and places in the
        // state they are in for a player standing at a start on a small device, and back again afterward.
        static RanchMemory checker;
        static bool[] landOn, landDrawnThen, thingOn;

        /// <summary>phone: also find the simple shapes for far buildings (CheckFar), which a PC goes without.</summary>
        public static void CheckBegin(bool phone = false)
        {
            checkLight = phone ? false : (bool?)null;
            checker = new GameObject("Far trip check") { hideFlags = HideFlags.HideAndDontSave }.AddComponent<RanchMemory>();
            instance = checker;
            checker.land = FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None);
            checker.CollectThings();
            landOn = Array.ConvertAll(checker.land, t => t.gameObject.activeSelf);
            landDrawnThen = Array.ConvertAll(checker.land, t => t.enabled);
            thingOn = Array.ConvertAll(checker.things, th => th.go.activeSelf);
        }

        /// <summary>Everything far from this start off, as in play.</summary>
        public static void CheckStart(Vector3 start, float landReach = NearReach, float placeReach = 650f)
        {
            for (int i = 0; i < checker.land.Length; i++)
            {
                var t = checker.land[i];
                if (t.terrainData == null) continue;
                bool near = Gap(start, t.transform.position, t.terrainData.size) < landReach;
                if (t.name.StartsWith("World Tile", StringComparison.Ordinal))
                {
                    bool on = near && landOn[i];
                    if (t.gameObject.activeSelf != on) t.gameObject.SetActive(on);
                }
                else if (t.enabled != (near && landDrawnThen[i])) t.enabled = near && landDrawnThen[i];
            }
            for (int i = 0; i < checker.things.Length; i++)
            {
                var th = checker.things[i];
                if (th.keep) continue;
                bool on = thingOn[i] && Flat(start, th.at) < placeReach;
                if (th.go.activeSelf != on) th.go.SetActive(on);
            }
            Physics.SyncTransforms();
        }

        public static void CheckEnd()
        {
            CheckFarEnd();
            if (checker == null) return;
            if (landOn != null)
                for (int i = 0; i < landOn.Length; i++)
                {
                    checker.land[i].gameObject.SetActive(landOn[i]);
                    checker.land[i].enabled = landDrawnThen[i];
                }
            if (thingOn != null)
                for (int i = 0; i < thingOn.Length; i++) checker.things[i].go.SetActive(thingOn[i]);
            instance = null;
            DestroyImmediate(checker.gameObject);
            checker = null;
            landOn = landDrawnThen = thingOn = null;
            Physics.SyncTransforms();
        }
#endif

        void FindStreamed()
        {
            if (streamed != null && (streamed.Length == 0 || streamed[0] != null)) return;
            streamed = FindObjectsByType<RanchTileData>(FindObjectsInactive.Include, FindObjectsSortMode.None);
        }

        void LoadNow(RanchTileData tile)
        {
            if (tile.Loaded) { if (!tile.gameObject.activeSelf) tile.gameObject.SetActive(true); return; }
            if (loading == tile && loadReq != null) { Attach(tile, loadReq.asset as TerrainData); loading = null; loadReq = null; return; }
            Attach(tile, Resources.Load<TerrainData>(tile.resource));
        }

        static void Attach(RanchTileData tile, TerrainData td)
        {
            if (tile == null) return;
            if (td == null) { Debug.LogWarning("[Ranch] land piece missing: " + tile.resource); tile.missing = true; return; }
            var t = tile.GetComponent<Terrain>();
            var col = tile.GetComponent<TerrainCollider>();
            if (t != null) t.terrainData = td;
            if (col != null) col.terrainData = td;
            tile.data = td;
            tile.gameObject.SetActive(true);
            // The ground layers are shared by many pieces and carry the season's and the drawn style's textures.
            // Held here, they are never let go while every piece using them is away, so a piece that comes back
            // finds the same layers, already dressed (user, Dec 23: ground all white by Mossy Cave).
            foreach (var l in td.terrainLayers) if (l != null) KeptLayers.Add(l);
            if (t != null && Tiny) RanchBootstrap.FitTerrain(t);
            if (Rider.Seasons.Instance != null) Rider.Seasons.Instance.Refresh();
        }

        static readonly System.Collections.Generic.HashSet<TerrainLayer> KeptLayers = new System.Collections.Generic.HashSet<TerrainLayer>();
        static int letGo;

        /// <summary>For a script that has just released meshes of its own (the inside of the bus, B804): they are
        /// freed at the next cleanup, with whatever else was let go.</summary>
        public static void LetGo() { letGo += 3; }
        float freeAt;

        static void Detach(RanchTileData tile)
        {
            tile.gameObject.SetActive(false);
            var td = tile.data;
            var t = tile.GetComponent<Terrain>();
            var col = tile.GetComponent<TerrainCollider>();
            if (col != null) col.terrainData = null;
            if (t != null) t.terrainData = null;
            tile.data = null;
            Rider.Seasons.Look.Forget(td);
            World.WorldFarTrees.Forget(td);
            // No Resources.UnloadAsset here: it dropped the land piece alone and left its splat maps behind, so a
            // piece loaded again could come back with no ground texture. The piece and everything inside it are
            // let go together by UnloadUnusedAssets below, and come back together from the build.
            if (td != null) letGo++;
        }

        // After a jump the area left behind is let go at once, not up to 30 s later, and far places of the new area
        // wait until it is gone, so the two areas are never in memory together (B809: the Memory page showed highs
        // about 700 MB over steady play in every area).
        bool freeSoon;
        AsyncOperation freeing;
        bool Freeing => freeing != null && !freeing.isDone;

        // The cleanup looks through everything the game holds, and the picture stands still while it does: a few tenths
        // of a second on a phone, every 30 s of a ride through town (B2042: "unstable and keeps going low"). A device
        // with memory to spare now waits two minutes between cleanups, or until 400 places are waiting to be freed. A
        // 3 GB device, one that has had to give memory back, or one with under 700 MB free keeps the 30 s.
        const float FreeGap = 30f, FreeGapRoomy = 120f;
        const int FreeRoomyMb = 700, FreeMany = 400;
        int freeNow = -1;                        // free memory at the last look, in MB (-1: the device does not say)

        void FreeLetGo()
        {
            if (letGo == 0) { freeSoon = false; return; }
            if (!freeSoon)
            {
                if (letGo < 3) return;
                bool roomy = !Tiny && Shed == 0 && letGo < FreeMany && (freeNow < 0 || freeNow >= FreeRoomyMb);
                if (Time.unscaledTime < freeAt + (roomy ? FreeGapRoomy - FreeGap : 0f)) return;
            }
            freeSoon = false;
            letGo = 0;
            freeAt = Time.unscaledTime + FreeGap;
            Freed++;
            try { freeing = Resources.UnloadUnusedAssets(); } catch (Exception) { }
        }

        /// <summary>How many cleanups there have been (the Memory page).</summary>
        public static int Freed { get; private set; }

        bool firstStream = true;

        void StreamTiles(Vector3 a, Vector3 b, float reach, bool jumped)
        {
            // At the start and after a jump (fast travel, a call home) the land around is loaded at once, so no horse,
            // person or player stands over missing ground while it streams in; farther pieces follow one at a time.
            float now = firstStream ? reach : jumped ? Mathf.Min(reach, 700f) : 30f;
            FindStreamed();
            if (streamed == null || streamed.Length == 0) return;
            if (loadReq != null && loadReq.isDone)
            {
                if (loading != null && !loading.Loaded) Attach(loading, loadReq.asset as TerrainData);
                loading = null; loadReq = null;
            }
            RanchTileData next = null;
            float nextD = float.MaxValue;
            int count = 0;
            foreach (var tile in streamed)
            {
                if (tile == null || tile.missing) continue;
                Vector3 o = tile.transform.position;
                float d = Mathf.Min(Gap(a, o, tile.size), Gap(b, o, tile.size));
                if (tile.Loaded)
                {
                    if (d > reach + ReachSlack && tile != loading) { Detach(tile); continue; }
                    count++;
                    continue;
                }
                if (d < now) { LoadNow(tile); count++; continue; }
                if (d < reach && d < nextD && tile != loading) { next = tile; nextD = d; }
            }
            if (streamed.Length > 0) firstStream = false;
            if (next != null && loadReq == null)
            {
                loading = next;
                loadReq = Resources.LoadAsync<TerrainData>(next.resource);
            }
            if (count != loadedCount) { loadedCount = count; Debug.Log($"[Ranch] land loaded: {count} of {streamed.Length} pieces"); }
        }

        void StreamLand()
        {
            instance = this;
            bool streaming = streamed == null || streamed.Length > 0;
            if (!streaming && !Tiny && Shed < 2) return;
            // Every quarter second, and at once after a jump in position (fast travel, trailer, a call to the barn).
            bool jumped = player != null && (player.position - lastSpot).sqrMagnitude > 30f * 30f;
            if (Time.unscaledTime < landAt && !jumped)
            {
                // Places put off for time at the last look are switched on in the pictures before the next one (B2042).
                if (thingsLate && things != null) StreamThings(lastSpot, lastEye, true);
                return;
            }
            landAt = Time.unscaledTime + 0.25f;
            if (jumped) { thingsAt = 0f; thingsNow = true; freeSoon = true; }
            if (land == null || land.Length == 0 || land[0] == null)
            {
                land = FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None);
                if (land.Length < 6) { land = null; landAt = Time.unscaledTime + 2f; return; }      // not the world map
                player = null;
                RanchWallBake.Fresh();
                things = null;          // a freshly loaded scene: its places, people and horses are found again
                lateThings.Clear(); thingsLate = false;
                thingsNow = true; Arriving = true;
                horses = null;
            }
            if (player == null)
            {
                var p = FindFirstObjectByType<RanchPlayer>();
                if (p != null) player = p.transform;
            }
            Camera cam = Camera.main;
            if (player == null && cam == null) return;
            Vector3 a = player != null ? player.position : cam.transform.position;
            lastSpot = a;
            Vector3 b = cam != null ? cam.transform.position : a;
            lastEye = b;
            float reach = Shed >= 2 ? NearReachShed : NearReach;
            if (!Tiny && Shed < 2) reach = SeeReach;
            StreamTiles(a, b, reach, jumped);
            int drawn = 0;
            foreach (var t in land)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 o = t.transform.position, size = t.terrainData.size;
                float d = Mathf.Min(Gap(a, o, size), Gap(b, o, size));
                // The whole piece is switched off, not only its drawing: its ground collider and tree colliders go
                // too (B410). Nothing walks out there: far herds sleep, and far people stand still (below).
                // The home ranch keeps its ground whatever happens (its horses live on it): only its drawing stops.
                var piece = t.gameObject;
                if (!piece.name.StartsWith("World Tile", StringComparison.Ordinal))
                {
                    bool draw = t.enabled ? d < reach + ReachSlack : d < reach;
                    if (t.enabled != draw) t.enabled = draw;
                    if (draw) drawn++;
                    continue;
                }
                if (piece.GetComponent<RanchTileData>() != null) { if (piece.activeSelf) drawn++; continue; }   // streamed above
                bool on = piece.activeSelf ? d < reach + ReachSlack : d < reach;
                if (piece.activeSelf != on) piece.SetActive(on);
                if (on) drawn++;
            }
            StreamThings(a, b);
            FitSmallShadows();
            FreeLetGo();
            if (drawn != landDrawn) { landDrawn = drawn; Debug.Log($"[Ranch] land drawn: {drawn} of {land.Length} pieces"); }
        }
        int landDrawn = -1;

        // Small things (lamp posts, benches, pots, signs) cast no shadow while the phone is drawing less (B2042): each
        // shadow caster is drawn again for the shadow map, and their shadows are too small to miss on a phone screen.
        // Set again only when the Cooler state changes; each renderer's own setting comes back after.
        bool? smallShadowsLight;
        System.Collections.Generic.Dictionary<MeshRenderer, UnityEngine.Rendering.ShadowCastingMode> smallShadowWas;

        void FitSmallShadows()
        {
            if (things == null) return;
            bool light = Light;
            if (smallShadowsLight == light) return;
            smallShadowsLight = light;
            if (light && smallShadowWas == null)
            {
                smallShadowWas = new System.Collections.Generic.Dictionary<MeshRenderer, UnityEngine.Rendering.ShadowCastingMode>();
                foreach (var th in things)
                    if (th != null && th.small && th.go != null)
                        foreach (var mr in th.go.GetComponentsInChildren<MeshRenderer>(true))
                            if (mr.shadowCastingMode == UnityEngine.Rendering.ShadowCastingMode.On) smallShadowWas[mr] = mr.shadowCastingMode;
            }
            if (smallShadowWas == null) return;
            foreach (var kv in smallShadowWas)
                if (kv.Key != null) kv.Key.shadowCastingMode = light ? UnityEngine.Rendering.ShadowCastingMode.Off : kv.Value;
        }

        // Buildings, props and people of the wider world, by distance (B410). A building far away keeps nothing
        // loaded but its shared model; a person far away is neither animated nor skinned.
        const float ThingSlack = 120f, PersonReach = 260f, PersonSlack = 60f;
        // Buildings stay out to what the camera sees on bigger devices; 650 m on a 3 GB one.
        static float ThingReach => Small || Shed >= 2 ? 650f : 1450f;

        // Heat (B1728: "iPhone still getting hot on 'cooler' mode"). At the City Horse Market a phone had 3,128 places
        // drawn in full, out to 1450 m: 963 street lamps, benches and barrels a few pixels high, and every shop and landmark
        // with its rooms and furniture. Now a small thing is drawn only as far as it can be made out, and a building far
        // off is drawn as its simple shape (World.WorldFarPlaces), with the real one out of memory. A PC draws them all.
        const float FarFrom = 650f, FarFromLight = 450f;            // real buildings out to here (tall ones farther)
        const float SmallBy = 160f, SmallByLight = 110f;            // times a small thing's size
        // A 3 GB device draws them nearer, where they are still about 1% of the screen high: the red stones round Canyon
        // Camp alone were some 900 draws and 925,000 triangles all round out to 455 m (counted from the world data, B2042).
        const float SmallBySmall = 90f, SmallBySmallLight = 75f, SmallByLeast = 44f;       // never nearer than a struggling phone draws them
        const float ShapeBy = 250f;                                 // a simple shape is dropped past this times its size
        // A 3 GB device (B1143: "teleport on ipad is crashing", at the Pet Adoption Center). Within 650 m of that door stand
        // 327 MB of buildings, many held twice for their walls, and the iPad had 358 MB left when it arrived. So there the
        // real ones end much nearer, and the simple shapes (11 MB for the whole world) stand in for the rest.
        const float FarFromSmall = 200f, FarFromSmallLight = 170f;
        const float NowReachSmall = 160f;                           // after a jump, loaded at once on a 3 GB device
        const int LoadsSmall = 12;                                  // and no more than this many on their way at a time
        static bool Small => checkSmall || Tiny;
        static bool checkSmall;                                     // the build's stills of what a 3 GB device draws

        // Whatever fills the memory, buildings give way before iOS closes the game (B1143): when little is left, real ones
        // are kept only this near, and the distance grows back once there is room again.
        const int RoomShort = 260, RoomPlenty = 450;
        const float RoomLeast = 110f;
        static float room = float.MaxValue;
        float roomAt;

        void KeepRoom(int free)
        {
            if (free < 0 || !(Tiny || Shed >= 2) || Time.unscaledTime < roomAt) return;
            if (free < RoomShort && room > RoomLeast)
            {
                room = Mathf.Max(RoomLeast, Mathf.Min(room, 320f) * 0.7f);
                roomAt = Time.unscaledTime + 3f;                    // time for what was let go to be freed
                thingsAt = 0f;
                freeSoon = true;
                Debug.Log($"[Ranch] memory short (free {free} MB): real buildings within {room:0} m");
            }
            else if (free > RoomPlenty && room < float.MaxValue)
            {
                room = room > 500f ? float.MaxValue : room * 1.25f;
                roomAt = Time.unscaledTime + 15f;
            }
        }

        static bool Light => checkLight ?? DeviceFit.HeatGuard.Lighter;
        static bool? checkLight;                                    // the build's stills pick it themselves

        static float ReachOf(Thing th)
        {
            float most = ThingReach;
            if (th.stream != null) most = Mathf.Min(most, room);
            float less = checkLight == null ? DeviceFit.HeatGuard.Squeeze : 1f;      // a device that can't keep its pace draws nearer still (B1974)
            if (th.model >= 0 && Small) return Mathf.Min(most, less * (Light ? FarFromSmallLight : FarFromSmall) * Mathf.Clamp(th.wide / 70f, 1f, 1.6f));
            if (th.model >= 0) return Mathf.Min(most, less * (Light ? FarFromLight : FarFrom) * Mathf.Clamp(th.wide / 70f, 1f, 2.2f));
            if (th.small)
            {
                float by = less * (Light ? SmallByLight : SmallBy);
                if (Small) by = Mathf.Max(Mathf.Min(by, SmallByLeast), less * (Light ? SmallBySmallLight : SmallBySmall));
                return Mathf.Clamp(th.seen * by, 60f * less, most);
            }
            return most;
        }

        World.WorldFarPlaces shapes;
        Material shapeMat;
        Transform shapeRoot;

        /// <summary>Notes a place's size and its simple shape, if it has one.</summary>
        static void Measure(Thing th, Vector3 size, System.Collections.Generic.Dictionary<Vector3Int, int> known)
        {
            float a = Mathf.Max(size.x, Mathf.Max(size.y, size.z)), c = Mathf.Min(size.x, Mathf.Min(size.y, size.z)), b = size.x + size.y + size.z - a - c;
            th.wide = size.magnitude;
            th.seen = Mathf.Sqrt(a * b);                            // the side it shows: a lamp post is tall but thin
            if (known != null && known.TryGetValue(World.WorldFarPlaces.Key(th.go.transform.position), out int m)) { th.model = m; return; }
            if (a > 12f || known == null) return;
            foreach (var mb in th.go.GetComponentsInChildren<MonoBehaviour>(true))
                if (mb != null && !(mb is RanchPlaceStream)) return;        // something the game uses: only the usual distance
            th.small = true;
        }

        /// <summary>Which spots have a simple shape; null where everything is drawn in full (a PC).</summary>
        System.Collections.Generic.Dictionary<Vector3Int, int> Shapes()
        {
            if (PcPlay.PcInput.On && checkLight == null) return null;
            var known = new System.Collections.Generic.Dictionary<Vector3Int, int>();
            shapes = Resources.Load<World.WorldFarPlaces>(World.WorldFarPlaces.Asset);
            var paint = Resources.Load<Shader>(World.WorldFarPlaces.Paint);
            if (shapes == null || paint == null) { Debug.LogWarning("[Ranch] no simple shapes for far buildings: the real ones are drawn"); return known; }
            if (shapeMat == null)
            {
                shapeMat = new Material(paint) { name = "Far buildings", hideFlags = HideFlags.HideAndDontSave };
                shapeMat.SetFloat("_Near", -1f);
                shapeMat.SetFloat("_Cull", (float)CullMode.Back);
            }
            for (int i = 0; i < shapes.placed.Length; i++) known[World.WorldFarPlaces.Key(shapes.at[i])] = shapes.placed[i];
            return known;
        }

        /// <summary>Puts a building's simple shape up or takes it down. Made the first time it is needed.</summary>
        void ShowShape(Thing th, bool on)
        {
            if (th.shape == null)
            {
                if (!on) return;
                if (shapeRoot == null) shapeRoot = new GameObject("Far buildings") { hideFlags = HideFlags.DontSave }.transform;
                var go = new GameObject(th.go.name) { hideFlags = HideFlags.DontSave };
                var t = th.go.transform;
                go.transform.SetParent(shapeRoot, false);
                go.transform.SetPositionAndRotation(t.position, t.rotation);
                go.transform.localScale = t.lossyScale;
                go.AddComponent<MeshFilter>().sharedMesh = shapes.models[th.model];
                th.shape = go.AddComponent<MeshRenderer>();
                th.shape.sharedMaterial = shapeMat;
                th.shape.shadowCastingMode = ShadowCastingMode.Off;
                th.shape.receiveShadows = false;
                th.shape.reflectionProbeUsage = ReflectionProbeUsage.Off;
            }
            if (th.shape.enabled != on) th.shape.enabled = on;
        }

#if UNITY_EDITOR
        /// <summary>The build's stills: small things and far buildings as a phone draws them from here, on Cooler or not.
        /// Call after CheckBegin(true) and CheckStart. small: as a 3 GB iPad draws them (B1143).</summary>
        public static void CheckFar(Vector3 start, bool light, bool small = false)
        {
            checkLight = light;
            checkSmall = small;
            int real = 0, simple = 0;
            for (int i = 0; i < checker.things.Length; i++)
            {
                var th = checker.things[i];
                float d = Flat(start, th.at);
                bool on = th.go.activeSelf && d < ReachOf(th);
                if (!th.keep && th.go.activeSelf != on) th.go.SetActive(on);
                bool shape = th.model >= 0 && !on && d < Mathf.Min(ThingReach, th.seen * ShapeBy);
                checker.ShowShape(th, shape);
                if (on) real++;
                if (shape) simple++;
            }
            Debug.Log($"[Ranch] far places check at {start.x:0},{start.z:0}{(light ? " (cooler)" : "")}{(small ? " (3 GB)" : "")}: {real} real, {simple} as simple shapes");
        }

        static void CheckFarEnd()
        {
            checkLight = null;
            checkSmall = false;
            if (checker == null) return;
            if (checker.shapeRoot != null) DestroyImmediate(checker.shapeRoot.gameObject);
            if (checker.shapeMat != null) DestroyImmediate(checker.shapeMat);
        }
#endif
        /// <summary>How far out buildings are drawn on this device now, real or as simple shapes (World.WorldLookout draws its stand-ins past this).</summary>
        public static float PlaceReach => ThingReach;
        class Thing { public GameObject go; public Vector3 at; public RanchPlaceStream stream; public bool keep, small; public int model = -1; public float seen, wide; public MeshRenderer shape; }
        class Body { public Transform root; public Animator[] animators; public SkinnedMeshRenderer[] skins; public bool[] wasOn; public bool far; public RanchPlaceStream stream; }
        Thing[] things;
        Body[] bodies;
        float thingsAt;
        const float NowReach = 150f;    // after a jump, places this near load at once; farther ones follow in the background (was 400 m, B1974)
        // Places this near always load at once, so you never walk into a wall that isn't there yet. It was 120 m, which is
        // farther than most small things are drawn at all: every bench and lamp post coming into view was read from the
        // device on the main thread, and such a read also waits for every building still on its way in (B2042).
        const float LoadNear = 25f;
        const float LoadNearWalls = 120f;   // a place with mesh walls of its own (a landmark), measured to its edge: as before
        // Switching places on costs time (their parts wake, their pictures and walls are put on). So many at once, as when
        // the drawing distance changes or a street comes into view, were all done in one picture; now a few milliseconds'
        // worth a picture, and the rest in the pictures after. Places this near are never put off.
        const float StreamMs = 4f, NeverLate = 60f;
        static readonly System.Collections.Generic.List<RanchPlaceStream> nowPlaces = new System.Collections.Generic.List<RanchPlaceStream>();
        static readonly System.Collections.Generic.List<Thing> nowThings = new System.Collections.Generic.List<Thing>();
        bool thingsNow = true;          // load near places at once (start of play, after a jump), not in the background
        /// <summary>Places near you are still on their way in (the loading card waits a moment for them, B2042).</summary>
        public static bool Arriving { get; private set; } = true;
        bool thingsLate;                // places were put off for time at the last look (B2042)
        System.Collections.Generic.List<Thing> lateThings = new System.Collections.Generic.List<Thing>(), lateNext = new System.Collections.Generic.List<Thing>();
        float loadedLogAt;
        Vector3 lastEye;
        int thingsOff = -1, horseRoster = -1, placesLoaded = -1;
        RanchHorse[] horses;
        bool[] farHorse;

        void CollectThings()
        {
            var list = new System.Collections.Generic.List<Thing>();
            var known = Shapes();
            var world = GameObject.Find("World");
            var places = world != null ? world.transform.Find("Places") : null;
            if (places != null)
                foreach (Transform child in places)
                {
                    // A place whose meshes the build moved to Resources (B801): its size was noted then, because
                    // its parts have no mesh to measure until it is loaded.
                    var ps = child.GetComponent<RanchPlaceStream>();
                    if (ps != null)
                    {
                        var far = new Thing { go = child.gameObject, at = ps.center, stream = ps };
                        Measure(far, ps.size, known);
                        list.Add(far);
                        continue;
                    }
                    if (child.GetComponentInChildren<Animator>(true) != null) continue;        // people and animals look after themselves
                    var rs = child.GetComponentsInChildren<Renderer>(true);
                    if (rs.Length == 0) continue;                                             // markers and doors are found by name: they stay
                    Bounds box = rs[0].bounds;
                    for (int i = 1; i < rs.Length; i++) box.Encapsulate(rs[i].bounds);
                    if (box.size.x > 500f || box.size.z > 500f) continue;                     // spread-out groups stay whole
                    var th = new Thing { go = child.gameObject, at = box.center };
                    Measure(th, box.size, known);
                    list.Add(th);
                }
            // Far buildings elsewhere in the scene whose meshes stream but which stay switched on (B808).
            foreach (var ps in FindObjectsByType<RanchPlaceStream>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                if (ps.keepActive) list.Add(new Thing { go = ps.gameObject, at = ps.center, stream = ps, keep = true });
            things = list.ToArray();
            var folk = new System.Collections.Generic.List<Body>();
            foreach (var mb in FindObjectsByType<MonoBehaviour>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (mb == null || mb.GetType().FullName != "People.PersonWander") continue;
                folk.Add(new Body
                {
                    root = mb.transform,
                    animators = mb.GetComponentsInChildren<Animator>(true),
                    skins = mb.GetComponentsInChildren<SkinnedMeshRenderer>(true),
                    stream = mb.GetComponent<RanchPlaceStream>(),
                });
            }
            bodies = folk.ToArray();
            int simple = 0, small = 0;
            foreach (var th in things) { if (th.model >= 0) simple++; if (th.small) small++; }
            Debug.Log($"[Ranch] by distance: {things.Length} places ({simple} with a simple shape for far off, {small} small), {bodies.Length} people");
        }

        // rest: a short look between two full ones, only at the places that were put off for time (B2042).
        void StreamThings(Vector3 a, Vector3 b, bool rest = false)
        {
            if (!rest)
            {
                if (Time.unscaledTime < thingsAt) return;
                thingsAt = Time.unscaledTime + 1f;
                if (things == null) CollectThings();
            }
            bool now = !rest && thingsNow;
            if (!rest) thingsNow = false;
            int off = 0;
            bool pending = false;
            float at = Tiny ? NowReachSmall : NowReach;
            int loadsLeft = Tiny ? LoadsSmall : int.MaxValue;
            if (!rest && shapes != null) Shader.SetGlobalFloat("_VistaNight", RanchClock.Instance != null ? 1f - RanchClock.Instance.Daylight : 0f);
            RanchWallBake.Pump();
            // The time a look may spend switching places on and reading them at once (B2042); what is left over waits for
            // the next picture. Only that work is counted, not the walk over the list.
            long spent = 0, t0;
            long most = Application.isPlaying ? (long)(System.Diagnostics.Stopwatch.Frequency * (StreamMs / 1000.0)) : long.MaxValue;
            bool late = false;
            nowPlaces.Clear(); nowThings.Clear(); lateNext.Clear();
            int count = rest ? lateThings.Count : things.Length;
            for (int k = 0; k < count; k++)
            {
                var th = rest ? lateThings[k] : things[k];
                if (th.go == null) continue;
                float d = Mathf.Min(Flat(a, th.at), Flat(b, th.at));
                bool was = th.keep ? th.stream.Loaded || th.stream.Loading : th.go.activeSelf;
                float reach = ReachOf(th);
                bool on = was ? d < reach + Mathf.Min(ThingSlack, reach * 0.15f) : d < reach;
                var ps = th.stream;
                // How near its edge is, not its middle: the biggest landmarks are 130 m across. A place with walls of its
                // own (a landmark) is in, walls and all, before anyone is within 120 m of it, as it always was: townsfolk
                // move about that far from you, and stand on its floors.
                bool walled = ps != null && ps.walls != null && ps.walls.Length > 0;
                float edge = Mathf.Max(0f, d - th.wide * 0.5f);
                // Out of time for this picture: a place not yet on stays off a moment longer, unless it is near.
                if (on && !was && late && edge > (walled ? LoadNearWalls : NeverLate) && !(now && d < at)) { on = false; lateNext.Add(th); }
                if (!th.keep && th.go.activeSelf != on)
                {
                    if (!on) th.go.SetActive(false);
                    else
                    {
                        t0 = System.Diagnostics.Stopwatch.GetTimestamp();
                        th.go.SetActive(true);
                        spent += System.Diagnostics.Stopwatch.GetTimestamp() - t0;
                        late = spent > most;
                    }
                }
                if (!on) off++;
                if (ps == null) { if (th.model >= 0) ShowShape(th, !on && d < Mathf.Min(ThingReach, th.seen * ShapeBy)); continue; }
                // Its meshes come in with it and go out with it (B801): a place out of reach holds no mesh memory.
                if (on && !ps.Ready)
                {
                    if (now && d < at) { nowPlaces.Add(ps); nowThings.Add(th); continue; }      // all of these together, below
                    if (edge < (walled ? LoadNearWalls : LoadNear))
                    {
                        t0 = System.Diagnostics.Stopwatch.GetTimestamp();
                        ps.LoadNow();
                        spent += System.Diagnostics.Stopwatch.GetTimestamp() - t0;
                        late = spent > most;
                    }
                    else if (ps.Loaded) { if (!ps.Poll()) pending = true; }     // showing; its walls are on their way
                    else if (Freeing || freeSoon) pending = true;          // the area left behind goes first
                    else if (loadsLeft-- <= 0) pending = true;             // a few at a time, so their loading never piles up
                    else { ps.Begin(); if (!ps.Poll()) pending = true; }
                }
                else if (!on && (ps.Loaded || ps.Loading)) { ps.Release(); letGo++; }
                // The simple shape stays up until the real one is in, so no building blinks out.
                if (th.model >= 0) ShowShape(th, !(on && ps.Loaded) && d < Mathf.Min(ThingReach, th.seen * ShapeBy));
            }
            var swap = lateThings; lateThings = lateNext; lateNext = swap;
            thingsLate = lateThings.Count > 0;
            if (nowPlaces.Count > 0)
            {
                // At the start and after a jump, the places around come in together: their walls' shapes are built on every core at once.
                RanchPlaceStream.LoadNow(nowPlaces);
                foreach (var th in nowThings)
                    if (th.model >= 0) ShowShape(th, !th.stream.Loaded && Mathf.Min(Flat(a, th.at), Flat(b, th.at)) < Mathf.Min(ThingReach, th.seen * ShapeBy));
                nowPlaces.Clear(); nowThings.Clear();
            }
            if (rest)
            {
                if (pending) thingsAt = Mathf.Min(thingsAt, Time.unscaledTime + 0.25f);
                return;
            }
            if (RanchPlaceStream.LoadedCount != placesLoaded && Time.unscaledTime >= loadedLogAt)
            {
                loadedLogAt = Time.unscaledTime + 1f;       // once a second at most: a log line is not free on a phone
                placesLoaded = RanchPlaceStream.LoadedCount;
                Debug.Log($"[Ranch] place meshes loaded: {placesLoaded}");
            }
            foreach (var body in bodies)
            {
                if (body.root == null) continue;
                float d = Mathf.Min(Flat(a, body.root.position), Flat(b, body.root.position));
                bool far = body.far ? d > PersonReach : d > PersonReach + PersonSlack;
                // Body meshes back first (B803). At the start, after a jump and up close they are read at once; otherwise in
                // the background, and the person stays as they were until the meshes are in (B2042: a read on the main
                // thread also waits for every building still on its way in).
                if (!far && body.stream != null && !body.stream.Loaded && !body.stream.missing)
                {
                    if (now || d < LoadNear) body.stream.LoadNow();
                    else { body.stream.Begin(); if (!body.stream.Poll() && !body.stream.missing) { pending = true; continue; } }
                }
                if (far == body.far) continue;
                body.far = far;
                if (far)
                {
                    // Remember what was showing: clothes a person does not wear are switched off on purpose.
                    body.wasOn = new bool[body.skins.Length];
                    for (int i = 0; i < body.skins.Length; i++)
                        if (body.skins[i] != null) { body.wasOn[i] = body.skins[i].enabled; body.skins[i].enabled = false; }
                    foreach (var an in body.animators) if (an != null) an.enabled = false;
                    if (body.stream != null && body.stream.Loaded) { body.stream.Release(); letGo++; }
                }
                else
                {
                    for (int i = 0; i < body.skins.Length; i++)
                        if (body.skins[i] != null && body.wasOn != null && body.wasOn[i]) body.skins[i].enabled = true;
                    foreach (var an in body.animators) if (an != null) an.enabled = true;
                }
            }
            // A horse of yours left far behind (not in a herd, which sleeps by itself) stops where it stands, so
            // it neither costs anything nor walks onto ground that is switched off.
            if (horseRoster != RanchHorse.Roster || horses == null) { horseRoster = RanchHorse.Roster; horses = FindObjectsByType<RanchHorse>(FindObjectsInactive.Include, FindObjectsSortMode.None); farHorse = new bool[horses.Length]; for (int k = 0; k < horses.Length; k++) farHorse[k] = horses[k] != null && horses[k].herd == null && !horses[k].enabled; }
            for (int i = 0; i < horses.Length; i++)
            {
                var h = horses[i];
                if (h == null || h.herd != null || h.Ridden || h.Leader != null || h.Stabling) continue;
                float d = Mathf.Min(Flat(a, h.transform.position), Flat(b, h.transform.position));
                bool far = farHorse[i] ? d > 500f : d > 600f;
                if (far == farHorse[i]) continue;
                farHorse[i] = far;
                h.SetDetail(!far, !far);
            }
            // Look again soon, to put the meshes on as they arrive; and at the next picture, for the places put off for time.
            if (pending) thingsAt = Time.unscaledTime + 0.25f;
            Arriving = pending || thingsLate;
            if (!thingsLate && off != thingsOff) { thingsOff = off; Debug.Log($"[Ranch] places switched off: {off} of {things.Length}"); }
        }

        static float Flat(Vector3 p, Vector3 q)
        {
            float dx = p.x - q.x, dz = p.z - q.z;
            return Mathf.Sqrt(dx * dx + dz * dz);
        }

        // Distance on the ground from a point to a piece of land (0 over it).
        static float Gap(Vector3 p, Vector3 o, Vector3 size)
        {
            float dx = Mathf.Max(0f, Mathf.Max(o.x - p.x, p.x - (o.x + size.x)));
            float dz = Mathf.Max(0f, Mathf.Max(o.z - p.z, p.z - (o.z + size.z)));
            return Mathf.Sqrt(dx * dx + dz * dz);
        }

        const int AndroidPlentyMb = 600;     // well clear of the first step's 380 MB
        static int routine;                  // Android warnings passed over, for the Memory page

        float checkAt, shedAt = -100f;
        bool warned;

        void OnEnable() { instance = this; Application.lowMemory += Warned; }
        void OnDisable() { Application.lowMemory -= Warned; }
        void Warned() { warned = true; }

        void Update()
        {
            long t0 = DeviceFit.ScriptClock.Start();
            try { StreamLand(); } finally { DeviceFit.ScriptClock.Stop(DeviceFit.ScriptClock.Places, t0); }      // B2042
            if (Time.unscaledTime < checkAt && !warned) return;
            checkAt = Time.unscaledTime + 1f;
            int free = AvailableMb();
            freeNow = free;
            if (free >= 0 && free < lowestFree) lowestFree = free;
            if (free >= 0 && free < 400) Saves.Breadcrumb.Again();         // running short: the crash line stays a second old at most
            Tidy();
            KeepRoom(free);
            int want = Shed;
            if (free >= 0)
            {
                if (free < 140) want = 3;
                else if (free < 240) want = Mathf.Max(want, 2);
                else if (free < 380) want = Mathf.Max(want, 1);
            }
            // Android sends the same warning to every app whenever the whole phone is busy, even with plenty left for the
            // game (B1694: it walked a phone down to textures a sixteenth of their size). There the reading decides.
            if (warned && Application.platform == RuntimePlatform.Android && free >= AndroidPlentyMb)
            {
                warned = false;
                routine++;
            }
            // A warning from iOS always moves one step on, but not twice within a few seconds.
            if (warned && Time.unscaledTime - shedAt > 4f) want = Mathf.Max(want, Shed + 1);
            warned = false;
            want = Mathf.Min(want, 3);
            if (want > Shed) Apply(want, free);
        }

        // A slow leak (objects made in play and dropped without being destroyed) fills a 3 GB device in
        // minutes, whatever is cut elsewhere. So there the game notes what iOS counts once play has settled,
        // and each time the count has climbed 30 MB above the last tidy level it lets go of everything that
        // is no longer used. Nothing happens while the count holds still, so a game without a leak never pauses.
        float tidyAt;
        int tidyFoot = -1;

        void Tidy()
        {
            int foot = FootprintMb();
            if (foot < 0) return;
            if (firstFoot < 0)
            {
                if (Time.realtimeSinceStartup < 20f) return;
                firstFoot = foot;
                firstAt = Time.realtimeSinceStartup;
                firstKinds = CountKinds();
                tidyFoot = foot;
            }
            if (!Tiny && Shed < 1) return;
            if (foot < tidyFoot) tidyFoot = foot;
            if (foot - tidyFoot < 30 || Time.unscaledTime < tidyAt) return;
            tidyAt = Time.unscaledTime + 20f;
            cleanups++;
            try { Resources.UnloadUnusedAssets(); GC.Collect(); } catch (Exception) { }
            tidyFoot = foot;        // the level the next climb is measured from; lowered above once the tidy shows
            Debug.Log($"[Ranch] memory tidy {cleanups}: iOS counted {foot} MB");
        }

        void Apply(int level, int free)
        {
            shedAt = Time.unscaledTime;
            try
            {
                if (level >= 1 && Shed < 1)
                {
                    QualitySettings.streamingMipmapsMemoryBudget = Mathf.Min(QualitySettings.streamingMipmapsMemoryBudget, 64f);   // B807
                    QualitySettings.globalTextureMipmapLimit = Mathf.Max(QualitySettings.globalTextureMipmapLimit, 3);
                    QualitySettings.antiAliasing = 0;
                }
                if (level >= 2 && Shed < 2)
                {
                    QualitySettings.lodBias = Mathf.Min(QualitySettings.lodBias, 0.45f);
                    QualitySettings.skinWeights = SkinWeights.OneBone;
                    var urp = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
                    if (urp != null)
                    {
                        urp.shadowDistance = 0f;
                        urp.msaaSampleCount = 1;
                        urp.renderScale = Mathf.Max(0.5f, urp.renderScale * 0.8f);
                    }
                    foreach (var t in Terrain.activeTerrains)
                    {
                        if (t == null) continue;
                        t.treeDistance = Mathf.Min(t.treeDistance, 150f);
                        t.detailObjectDistance = 0f;
                        t.heightmapPixelError = Mathf.Max(t.heightmapPixelError, 20f);
                        t.shadowCastingMode = ShadowCastingMode.Off;
                    }
                }
                if (level >= 3 && Shed < 3)
                {
                    QualitySettings.globalTextureMipmapLimit = Mathf.Max(QualitySettings.globalTextureMipmapLimit, 4);
                    var urp = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
                    if (urp != null) urp.renderScale = Mathf.Max(0.45f, urp.renderScale * 0.8f);
                }
            }
            catch (Exception e) { Debug.LogWarning("[Ranch] memory shed step failed: " + e.Message); }
            Shed = level;
            Debug.Log($"[Ranch] memory short (free {free} MB): shed level {level}");
            try { Resources.UnloadUnusedAssets(); GC.Collect(); } catch (Exception) { }
        }
    }
}
