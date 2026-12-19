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

        /// <summary>True while the camera is in one of the rooms.</summary>
        public static bool CameraInside { get; private set; }

        Camera cam;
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
            CameraInside = inRoom;
            cam.nearClipPlane = inRoom ? indoorNear : outdoorNear;
            indoor = Mathf.MoveTowards(indoor, inRoom ? 1f : 0f, Time.deltaTime * 1.5f);
            RanchClock.Indoor = indoor;
            if (inside != null)
            {
                bool show = inRoom || (p - transform.position).sqrMagnitude < showDistance * showDistance;
                if (inside.activeSelf != show) inside.SetActive(show);
            }
        }

        void OnDisable()
        {
            CameraInside = false;
            RanchClock.Indoor = 0f;
        }
    }
}
