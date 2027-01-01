using UnityEngine;

namespace World
{
    /// <summary>
    /// The people watching the sale from the stands of the City Horse Market's sale hall (B1388). They are the same
    /// seated townsfolk as the Majestic Cinema's audience (CinemaCrowd turns their heads, and leaves half of them out
    /// on the oldest iPads); this shows them while the market is open, 8 AM to 8 PM, and you are near the hall, and
    /// lets them go at night or when you are far away. The open stands at the Polo Field and the Rodeo Grounds hold their
    /// crowds the same way (B1984). The same on iOS, Android and Windows.
    /// </summary>
    public class SaleCrowd : MonoBehaviour
    {
        public CinemaCrowd crowd;
        public float open = 8f, close = 20f, near = 60f;                 // B1946: only from just outside the hall, not across the grounds

        float next;

        void Start()
        {
            if (crowd != null) crowd.Show(false);                           // Update shows them, with the right number for the device
        }

        void Update()
        {
            if (crowd == null || Time.time < next) return;
            next = Time.time + 0.5f;
            var cam = Camera.main;
            var clock = Ranch.RanchClock.Instance;
            bool hours = clock == null || (clock.hour >= open && clock.hour < close);
            float reach = crowd.gameObject.activeSelf ? near + 10f : near;       // no flicker at the edge
            bool here = cam != null && (cam.transform.position - transform.position).sqrMagnitude < reach * reach;
            crowd.Show(hours && here);
        }

        /// <summary>For the build's stills, which are taken without the game running: everyone in their seats.</summary>
        public static void StillShow(bool on)
        {
            foreach (var s in FindObjectsByType<SaleCrowd>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                if (s.crowd != null) s.crowd.Show(on);
        }
    }
}
