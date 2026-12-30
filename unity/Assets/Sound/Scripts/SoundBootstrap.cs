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
        // Ranch script type names this listens for (matched by name so neither side depends on the other).
        const string HorseType = "RanchHorse", PlayerType = "RanchPlayer", GateType = "RanchGate", DoorType = "RanchDoor", StationType = "RanchStation";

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

        void Scan()
        {
            PlayerLink player = null;
            var stations = new List<MonoBehaviour>();
            foreach (var mb in FindObjectsByType<MonoBehaviour>(FindObjectsSortMode.None))
            {
                if (mb == null) continue;
                string type = mb.GetType().Name;
                if (type == StationType) stations.Add(mb);
                if (type == PlayerType && player == null) player = new PlayerLink(mb);
                if (!seen.Add(mb)) continue;

                if (type == HorseType)
                {
                    var link = new HorseLink(mb);
                    var hooves = mb.gameObject.AddComponent<HoofSounds>();
                    hooves.Init(link);
                    var voice = mb.gameObject.AddComponent<HorseVoice>();
                    voice.Init(link, hooves);
                    mb.gameObject.AddComponent<HorseBlowing>().Init(link, hooves, voice);
                }
                else if (type == PlayerType)
                {
                    mb.gameObject.AddComponent<FootstepSounds>().Init(new PlayerLink(mb));
                }
                else if (type == GateType)
                {
                    mb.gameObject.AddComponent<GateSounds>();
                }
                else if (type == DoorType)
                {
                    mb.gameObject.AddComponent<GateSounds>().door = true;      // house doors creak and shut too (B141)
                }
            }

            if (stations.Count > 0 && GetComponent<CareSounds>() == null)
                gameObject.AddComponent<CareSounds>().Init(player, stations.ToArray());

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
