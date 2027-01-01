using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A neighbor farm's house (B1763): the ranch's house model with its rooms finished and furnished. Its furniture and
    /// lamps are off while the camera is far away, so they cost nothing across the fields, and its lamps are turned
    /// low by day. Your own house has RanchHouse, which also knows the bed, the rooms and the indoor camera; only one
    /// house in the game may have that.
    /// </summary>
    public class FarmHouse : MonoBehaviour
    {
        public GameObject inside;
        public Light[] lamps = new Light[0];
        public float showDistance = 45f;
        public float dayLampLevel = 0.35f;

        Camera cam;
        float[] lampBase;
        float nextLook;

        void Awake()
        {
            lampBase = new float[lamps.Length];
            for (int i = 0; i < lamps.Length; i++) lampBase[i] = lamps[i] != null ? lamps[i].intensity : 0f;
        }

        void OnDisable() { if (RanchClock.Visiting == this) RanchClock.Visiting = null; }

        void Update()
        {
            if (Time.unscaledTime < nextLook) return;
            nextLook = Time.unscaledTime + 0.25f;
            if (cam == null) cam = Camera.main;
            if (cam == null || inside == null) return;
            bool show = (cam.transform.position - transform.position).sqrMagnitude < showDistance * showDistance;
            if (inside.activeSelf != show) inside.SetActive(show);
            // In its rooms the light is that of your own house (B2151).
            Vector3 p = transform.InverseTransformPoint(cam.transform.position);
            bool within = show && Mathf.Abs(p.x) < 5.2f && Mathf.Abs(p.z) < 3.7f && p.y > 0.6f && p.y < 6.2f;
            if (within) RanchClock.Visiting = this;
            else if (RanchClock.Visiting == this) RanchClock.Visiting = null;
            if (!show) return;
            var clock = RanchClock.Instance;
            float level = clock != null ? Mathf.Lerp(1f, dayLampLevel, clock.Daylight) : 1f;
            for (int i = 0; i < lamps.Length; i++) if (lamps[i] != null) lamps[i].intensity = lampBase[i] * level;
        }
    }
}
