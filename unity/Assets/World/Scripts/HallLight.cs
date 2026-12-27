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

        float nextLook, want;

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

        void OnDisable() { Ranch.RanchClock.Hall = 0f; }

        void Update()
        {
            if (Time.unscaledTime >= nextLook)
            {
                nextLook = Time.unscaledTime + LookEvery;
                var cam = Camera.main;
                want = cam != null ? Measure(cam.transform.position) : 0f;
            }
            float rate = want > Ranch.RanchClock.Hall ? EaseIn : EaseOut;
            Ranch.RanchClock.Hall = Mathf.MoveTowards(Ranch.RanchClock.Hall, want, rate * Time.unscaledDeltaTime);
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
