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
    /// Keeps the game inside the memory iOS allows it (B233: the 3 GB iPad closed in play, last in the house).
    /// Unity's own count showed about 750 MB at the time, far under the limit, so most of what iOS counts is
    /// outside that number. This reads the two figures iOS itself goes by (the app's footprint and how much it
    /// may still take), puts them in the crash line, and sheds load in three steps when the room runs short or
    /// iOS sends a warning: smaller textures first, then shadows, distance detail and render size.
    /// </summary>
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
#else
            return -1;
#endif
        }

        /// <summary>How much more the app may take before iOS closes it, in MB; -1 where it can't be read.</summary>
        public static int AvailableMb()
        {
#if UNITY_IOS && !UNITY_EDITOR
            try { long v = AHC_MemoryAvailable(); return v <= 0 ? -1 : (int)(v / (1024 * 1024)); } catch (Exception) { return -1; }
#else
            return -1;
#endif
        }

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
            if (foot >= 0) s += ", iOS counts " + foot;
            if (free >= 0) s += ", free " + free + (lowestFree < int.MaxValue ? " (low " + lowestFree + ")" : "");
            long gfx = Read(gfxUsed), gc = Read(gcReserved);
            if (gfx > 0) s += ", gfx " + gfx;
            if (gc > 0) s += ", gc " + gc;
            if (foot >= 0 && firstFoot > 0 && Time.realtimeSinceStartup - firstAt > 30f)
                s += ", grew " + (foot - firstFoot) + " in " + Mathf.RoundToInt((Time.realtimeSinceStartup - firstAt) / 60f) + " min";
            if (cleanups > 0) s += ", cleaned " + cleanups + "x";
            if (Shed > 0) s += ", shed " + Shed;
            return s;
        }

        // Unity's own counters for graphics memory and the script heap; both work in release builds.
        static ProfilerRecorder gfxUsed, gcReserved;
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
        static bool Tiny => SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200;
        Terrain[] land;
        float landAt;
        Transform player;
        Vector3 lastSpot;

        void StreamLand()
        {
            if (!Tiny && Shed < 2) return;
            // Every quarter second, and at once after a jump in position (fast travel, trailer, a call to the barn).
            bool jumped = player != null && (player.position - lastSpot).sqrMagnitude > 30f * 30f;
            if (Time.unscaledTime < landAt && !jumped) return;
            landAt = Time.unscaledTime + 0.25f;
            if (jumped) thingsAt = 0f;
            if (land == null || land.Length == 0 || land[0] == null)
            {
                land = FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None);
                if (land.Length < 6) { land = null; landAt = Time.unscaledTime + 2f; return; }      // not the world map
                player = null;
                things = null;          // a freshly loaded scene: its places, people and horses are found again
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
            float reach = Shed >= 2 ? NearReachShed : NearReach;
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
                bool on = piece.activeSelf ? d < reach + ReachSlack : d < reach;
                if (piece.activeSelf != on) piece.SetActive(on);
                if (on) drawn++;
            }
            StreamThings(a, b);
            if (drawn != landDrawn) { landDrawn = drawn; Debug.Log($"[Ranch] land drawn: {drawn} of {land.Length} pieces"); }
        }
        int landDrawn = -1;

        // Buildings, props and people of the wider world, by distance (B410). A building far away keeps nothing
        // loaded but its shared model; a person far away is neither animated nor skinned.
        const float ThingReach = 650f, ThingSlack = 120f, PersonReach = 260f, PersonSlack = 60f;
        class Thing { public GameObject go; public Vector3 at; }
        class Body { public Transform root; public Animator[] animators; public SkinnedMeshRenderer[] skins; public bool[] wasOn; public bool far; }
        Thing[] things;
        Body[] bodies;
        float thingsAt;
        int thingsOff = -1, horseRoster = -1;
        RanchHorse[] horses;
        bool[] farHorse;

        void CollectThings()
        {
            var list = new System.Collections.Generic.List<Thing>();
            var world = GameObject.Find("World");
            var places = world != null ? world.transform.Find("Places") : null;
            if (places != null)
                foreach (Transform child in places)
                {
                    if (child.GetComponentInChildren<Animator>(true) != null) continue;        // people and animals look after themselves
                    var rs = child.GetComponentsInChildren<Renderer>(true);
                    if (rs.Length == 0) continue;                                             // markers and doors are found by name: they stay
                    Bounds box = rs[0].bounds;
                    for (int i = 1; i < rs.Length; i++) box.Encapsulate(rs[i].bounds);
                    if (box.size.x > 500f || box.size.z > 500f) continue;                     // spread-out groups stay whole
                    list.Add(new Thing { go = child.gameObject, at = box.center });
                }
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
                });
            }
            bodies = folk.ToArray();
            Debug.Log($"[Ranch] by distance: {things.Length} places, {bodies.Length} people");
        }

        void StreamThings(Vector3 a, Vector3 b)
        {
            if (Time.unscaledTime < thingsAt) return;
            thingsAt = Time.unscaledTime + 1f;
            if (things == null) CollectThings();
            int off = 0;
            foreach (var th in things)
            {
                if (th.go == null) continue;
                float d = Mathf.Min(Flat(a, th.at), Flat(b, th.at));
                bool on = th.go.activeSelf ? d < ThingReach + ThingSlack : d < ThingReach;
                if (th.go.activeSelf != on) th.go.SetActive(on);
                if (!on) off++;
            }
            foreach (var body in bodies)
            {
                if (body.root == null) continue;
                float d = Mathf.Min(Flat(a, body.root.position), Flat(b, body.root.position));
                bool far = body.far ? d > PersonReach : d > PersonReach + PersonSlack;
                if (far == body.far) continue;
                body.far = far;
                if (far)
                {
                    // Remember what was showing: clothes a person does not wear are switched off on purpose.
                    body.wasOn = new bool[body.skins.Length];
                    for (int i = 0; i < body.skins.Length; i++)
                        if (body.skins[i] != null) { body.wasOn[i] = body.skins[i].enabled; body.skins[i].enabled = false; }
                    foreach (var an in body.animators) if (an != null) an.enabled = false;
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
            if (off != thingsOff) { thingsOff = off; Debug.Log($"[Ranch] places switched off: {off} of {things.Length}"); }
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

        float checkAt, shedAt = -100f;
        bool warned;

        void OnEnable() { Application.lowMemory += Warned; }
        void OnDisable() { Application.lowMemory -= Warned; }
        void Warned() { warned = true; }

        void Update()
        {
            StreamLand();
            if (Time.unscaledTime < checkAt && !warned) return;
            checkAt = Time.unscaledTime + 1f;
            int free = AvailableMb();
            if (free >= 0 && free < lowestFree) lowestFree = free;
            Tidy();
            int want = Shed;
            if (free >= 0)
            {
                if (free < 140) want = 3;
                else if (free < 240) want = Mathf.Max(want, 2);
                else if (free < 380) want = Mathf.Max(want, 1);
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
