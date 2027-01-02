using System.Collections.Generic;
using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// Starts the sound system when any scene loads, then every two seconds looks for horses, the player, gates
    /// and care stations and gives each the sound components it needs. Nothing in the ranch or world code has to
    /// call this; game code can still call GameSounds.Play for anything the watchers can't see.
    /// </summary>
    public class SoundBootstrap : MonoBehaviour
    {
        static SoundBootstrap instance;
        readonly HashSet<MonoBehaviour> seen = new HashSet<MonoBehaviour>();
        float nextScan;
        bool zonesMade;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Boot()
        {
            if (instance != null) return;
            var go = new GameObject("Sound");
            DontDestroyOnLoad(go);
            instance = go.AddComponent<SoundBootstrap>();
            SoundOut.Init(go.transform);
            go.AddComponent<AmbientDirector>();
        }

        void Update()
        {
            if (Time.unscaledTime < nextScan) return;
            nextScan = Time.unscaledTime + 2f;
            Scan();
        }

        // Every two seconds this used to walk every script in the world (tens of thousands in the city) and compare each
        // one's type name, to find the few horses, gates and doors that were new: a stall every two seconds on a phone, and
        // a megabyte of names thrown away each time (B2042). Now Unity is asked for each kind by its type, which it keeps
        // a list of, so the look costs next to nothing however big the world is.
        void Scan()
        {
            foreach (var mb in FindObjectsByType<Ranch.RanchHorse>(FindObjectsSortMode.None))
            {
                if (mb == null || !seen.Add(mb)) continue;
                var link = new HorseLink(mb);
                var hooves = mb.gameObject.AddComponent<HoofSounds>();
                hooves.Init(link);
                var voice = mb.gameObject.AddComponent<HorseVoice>();
                voice.Init(link, hooves);
                mb.gameObject.AddComponent<HorseBlowing>().Init(link, hooves, voice);
            }
            PlayerLink player = null;
            foreach (var mb in FindObjectsByType<Ranch.RanchPlayer>(FindObjectsSortMode.None))
            {
                if (mb == null) continue;
                if (player == null) player = new PlayerLink(mb);
                if (seen.Add(mb)) mb.gameObject.AddComponent<FootstepSounds>().Init(new PlayerLink(mb));
            }
            foreach (var mb in FindObjectsByType<Ranch.RanchGate>(FindObjectsSortMode.None))
                if (mb != null && seen.Add(mb)) mb.gameObject.AddComponent<GateSounds>();
            foreach (var mb in FindObjectsByType<Ranch.RanchDoor>(FindObjectsSortMode.None))
                if (mb != null && seen.Add(mb)) mb.gameObject.AddComponent<GateSounds>().door = true;      // house doors creak and shut too (B141)

            if (GetComponent<CareSounds>() == null)
            {
                var stations = FindObjectsByType<Ranch.RanchStation>(FindObjectsSortMode.None);
                if (stations.Length > 0)
                {
                    var list = new MonoBehaviour[stations.Length];
                    for (int i = 0; i < stations.Length; i++) list[i] = stations[i];
                    gameObject.AddComponent<CareSounds>().Init(player, list);
                }
            }
            // Horses, gates and doors that went with an earlier world are forgotten, so the list never grows without end.
            if (seen.Count > 400) seen.RemoveWhere(m => m == null);

            if (!zonesMade) MakeDefaultZones();
        }

        /// <summary>
        /// If nobody has placed zones yet: the ranch around the "Ranch" root, and an indoor zone with a wooden-room
        /// echo in the barn. The world builder's own zones (forest, beach, town...) are added alongside these.
        /// </summary>
        void MakeDefaultZones()
        {
            var ranch = GameObject.Find("Ranch");
            if (ranch == null) return;
            zonesMade = true;
            bool hasRanch = false;
            foreach (var z in AmbientZone.All) if (z.biome == "Ranch") hasRanch = true;
            if (!hasRanch) AmbientZone.Create("Ranch", ranch.transform.position, 240f, 120f, 0, transform);

            var barn = FindChild(ranch.transform, "Barn");
            if (barn == null) return;
            if (!BoundsOf(barn, out var b)) return;
            float inner = Mathf.Min(b.extents.x, b.extents.z) * 0.85f;
            var zone = AmbientZone.Create("Barn", b.center, inner, 2.5f, 10, transform);
            var reverb = zone.gameObject.AddComponent<AudioReverbZone>();
            reverb.reverbPreset = AudioReverbPreset.Room;
            reverb.minDistance = inner;
            reverb.maxDistance = inner + 3f;
        }

        static Transform FindChild(Transform root, string name)
        {
            foreach (var t in root.GetComponentsInChildren<Transform>(true))
                if (t.name == name || t.name.StartsWith(name + " ") || t.name.StartsWith(name + "(")) return t;
            return null;
        }

        static bool BoundsOf(Transform t, out Bounds b)
        {
            b = default;
            bool any = false;
            foreach (var r in t.GetComponentsInChildren<Renderer>())
            {
                if (r.GetComponentInParent<Ranch.RanchWing>() != null) continue;          // the barn's wings stand open to the air (B1852)
                if (!any) { b = r.bounds; any = true; } else b.Encapsulate(r.bounds);
            }
            return any;
        }
    }
}
