using Ranch;
using UnityEngine;

namespace World
{
    /// <summary>
    /// The city canal is to look at, not to walk, ride or swim in (user, Dec 25: "Shouldn't be able to walk in
    /// canal"). Railings close its whole edge (WorldTown.BuildCanalGuard). This is the second lock: anyone who is in
    /// the canal all the same (a game saved there, a jump, a horse that followed) is set back on the quay beside it.
    /// </summary>
    public class CanalGuard : MonoBehaviour
    {
        [Tooltip("World x and z the canal runs between, with the steps cut into its quays")]
        public float x0, x1, z0, z1;
        [Tooltip("Height of the quay paving")]
        public float quayY;
        [Tooltip("The x of each bridge over the canal; nobody is set down on its approach")]
        public float[] bridges;

        static CanalGuard instance;
        RanchPlayer player;
        float nextLook, nextHorses;

        void OnEnable() { instance = this; }
        void OnDisable() { if (instance == this) instance = null; }

        /// <summary>True for feet down in the canal; false on its quays and on the bridges over it.</summary>
        public static bool Inside(Vector3 feet)
        {
            if (instance == null && !Application.isPlaying) instance = FindFirstObjectByType<CanalGuard>();   // the build's checks
            return instance != null && instance.Holds(feet);
        }

        public bool Holds(Vector3 p) => p.x > x0 && p.x < x1 && p.z > z0 && p.z < z1 && p.y < quayY - 0.5f && p.y > quayY - 8f;

        /// <summary>The nearest clear spot on the quay for someone in the canal.</summary>
        public Vector3 Quay(Vector3 p)
        {
            float mid = (z0 + z1) * 0.5f;
            float side = p.z >= mid ? 1f : -1f;
            float z = mid + side * ((z1 - z0) * 0.5f + 3f);
            for (int k = 0; k < 24; k++)
            {
                float x = Mathf.Clamp(p.x + (k % 2 == 0 ? 1f : -1f) * ((k + 1) / 2) * 2.5f, x0 + 2f, x1 - 2f);
                bool onBridge = false;
                if (bridges != null) foreach (float b in bridges) if (Mathf.Abs(x - b) < 9f) onBridge = true;
                if (onBridge) continue;
                var from = new Vector3(x, quayY + 2.5f, z);
                if (!Physics.Raycast(from, Vector3.down, out RaycastHit hit, 4f, ~0, QueryTriggerInteraction.Ignore)) continue;
                if (Mathf.Abs(hit.point.y - quayY) > 0.5f) continue;
                if (Physics.CheckCapsule(hit.point + Vector3.up * 0.8f, hit.point + Vector3.up * 1.8f, 0.6f, ~0, QueryTriggerInteraction.Ignore)) continue;
                return hit.point + Vector3.up * 0.1f;
            }
            return new Vector3(Mathf.Clamp(p.x, x0 + 2f, x1 - 2f), quayY + 0.3f, z);
        }

        void Update()
        {
            if (Time.time < nextLook) return;
            nextLook = Time.time + 0.4f;
            if (player == null) player = FindFirstObjectByType<RanchPlayer>();
            if (player == null) return;
            Vector3 at = player.Mount != null ? player.Mount.transform.position : player.transform.position;
            if (at.x < x0 - 150f || at.x > x1 + 150f || at.z < z0 - 150f || at.z > z1 + 150f) return;
            if (Vehicles.VehicleDrive.Current == null && !CityLife.BusRide.Riding && Holds(at))
            {
                Vector3 spot = Quay(at);
                if (player.Mount != null) player.Mount.PlaceAt(spot);
                else player.StandAt(spot);
            }
            if (Time.time < nextHorses) return;
            nextHorses = Time.time + 2f;
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                if (h != player.Mount && Holds(h.transform.position)) h.PlaceAt(Quay(h.transform.position));
        }
    }
}
