using UnityEngine;

namespace World
{
    /// <summary>
    /// A pond or lake that freezes over in winter (B759): WorldTown puts this on each pond's water surface and gives
    /// it the water and ice materials. Running rivers and brooks keep flowing, and the desert oasis and the canyon
    /// pools never freeze. Horses can still drink here (they break the ice): WorldSea's depth is not changed.
    /// </summary>
    public class WorldIce : MonoBehaviour
    {
        public Material water;
        public Material ice;
        float nextCheck;
        bool frozen;

        void Update()
        {
            if (Time.unscaledTime < nextCheck) return;
            nextCheck = Time.unscaledTime + 2f;
            Set(global::Rider.Seasons.Now == global::Rider.Seasons.Season.Winter);
        }

        /// <summary>Shows the ice (true) or the open water (false).</summary>
        public void Set(bool freeze)
        {
            if (freeze == frozen && nextCheck > 0f) return;
            frozen = freeze;
            var mr = GetComponent<MeshRenderer>();
            var m = freeze ? ice : water;
            if (mr != null && m != null && mr.sharedMaterial != m) mr.sharedMaterial = m;
        }

        /// <summary>Freezes or thaws every pond at once (the editor's winter stills).</summary>
        public static void SetAll(bool freeze)
        {
            foreach (var w in FindObjectsByType<WorldIce>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                w.nextCheck = 0f;
                w.frozen = !freeze;
                w.Set(freeze);
            }
        }
    }
}
