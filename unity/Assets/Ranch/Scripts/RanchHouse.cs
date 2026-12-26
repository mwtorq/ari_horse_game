using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The ranch house (B191). Knows its rooms (boxes in the house's local space) and tells when the camera is
    /// inside: then the camera's near plane comes in close so walls and doorways don't cut into the view, and
    /// the day clock dims the outdoor ambient light. The furniture and lamps are hidden while the camera is far
    /// away, so they cost nothing out on the ranch.
    /// </summary>
    public class RanchHouse : MonoBehaviour
    {
        public Vector3[] roomMin = new Vector3[0], roomMax = new Vector3[0];
        public GameObject inside;
        public float showDistance = 70f;
        public float indoorNear = 0.05f;
        /// <summary>The house lamps: turned low in daylight, full at night.</summary>
        public Light[] lamps = new Light[0];
        public float dayLampLevel = 0.35f;
        float[] lampBase;

        /// <summary>True while the camera, or the player on foot, is in one of the rooms.</summary>
        public static bool CameraInside { get; private set; }

        Camera cam;
        RanchPlayer player;
        float outdoorNear = -1f, indoor;

        public bool Contains(Vector3 world)
        {
            Vector3 p = transform.InverseTransformPoint(world);
            for (int i = 0; i < roomMin.Length && i < roomMax.Length; i++)
            {
                Vector3 a = roomMin[i], b = roomMax[i];
                if (p.x >= a.x && p.x <= b.x && p.y >= a.y && p.y <= b.y && p.z >= a.z && p.z <= b.z) return true;
            }
            return false;
        }

        void Update()
        {
            if (cam == null) cam = Camera.main;
            if (cam == null) return;
            if (outdoorNear < 0f) outdoorNear = cam.nearClipPlane;
            Vector3 p = cam.transform.position;
            bool inRoom = Contains(p);
            // The player counts too: walking in, the camera follows a few steps behind (B1526).
            if (player == null) player = FindFirstObjectByType<RanchPlayer>();
            CameraInside = inRoom || (player != null && player.isActiveAndEnabled && !player.Riding && Contains(player.transform.position + Vector3.up * 1.2f));
            cam.nearClipPlane = inRoom ? indoorNear : Mathf.Max(outdoorNear, CameraView.ViewComfort.NearWanted);   // raised by the riding camera under trees
            indoor = Mathf.MoveTowards(indoor, inRoom ? 1f : 0f, Time.deltaTime * 1.5f);
            RanchClock.Indoor = indoor;
            RanchClock.Lamplit = Mathf.MoveTowards(RanchClock.Lamplit, Lamplight(p), Time.deltaTime * 1.5f);
            DimLamps();
            if (inside != null)
            {
                bool show = inRoom || (p - transform.position).sqrMagnitude < showDistance * showDistance;
                if (inside.activeSelf != show) inside.SetActive(show);
            }
        }

        /// <summary>How much the house's lamplight fills the view from a point (B1663): all of it indoors, and fading out
        /// over a few steps from the porch, so the doorway isn't a bright room behind a black figure.</summary>
        public float Lamplight(Vector3 world)
        {
            Vector3 p = transform.InverseTransformPoint(world);
            float near = float.MaxValue;
            for (int i = 0; i < roomMin.Length && i < roomMax.Length; i++)
            {
                Vector3 a = roomMin[i], b = roomMax[i];
                var gap = new Vector3(Mathf.Max(a.x - p.x, 0f, p.x - b.x), Mathf.Max(a.y - p.y, 0f, p.y - b.y), Mathf.Max(a.z - p.z, 0f, p.z - b.z));
                near = Mathf.Min(near, gap.magnitude);
            }
            return near <= 0f ? 1f : 0.7f * (1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(2.5f, 9f, near)));
        }

        void DimLamps()
        {
            if (lamps == null || lamps.Length == 0) return;
            if (lampBase == null || lampBase.Length != lamps.Length)
            {
                lampBase = new float[lamps.Length];
                for (int i = 0; i < lamps.Length; i++) lampBase[i] = lamps[i] != null ? lamps[i].intensity : 0f;
            }
            var clock = RanchClock.Instance;
            float level = clock != null ? Mathf.Lerp(1f, dayLampLevel, clock.Daylight) : 1f;
            for (int i = 0; i < lamps.Length; i++)
                if (lamps[i] != null) lamps[i].intensity = lampBase[i] * level;
        }

        void OnDisable()
        {
            CameraInside = false;
            RanchClock.Indoor = 0f;
            RanchClock.Lamplit = 0f;
        }
    }
}
