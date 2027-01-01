using System.Collections.Generic;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// A place to dive with the scuba set (B1524), put in the scene by Economy/Editor/DiveBuild: a red and white buoy
    /// with the diver's flag at the surface, and under it kelp, coral, rocks and things to gather on the sea bed. This
    /// rocks the buoy on the waves, and Economy.DiveGear finds the sites through <see cref="All"/>.
    /// </summary>
    public class DiveSite : MonoBehaviour
    {
        public string title = "Dive site";
        public Transform buoy;
        /// <summary>The kelp, coral and sea grass. Several hundred pieces, so they are only drawn near the site.</summary>
        public GameObject life;
        /// <summary>A merperson visiting the reef (B1574), there once the sea city has been found, so nobody gives it away.</summary>
        public GameObject visitor;
        const float LifeDistance = 150f;       // farther than anyone sees under water

        public static readonly List<DiveSite> All = new List<DiveSite>();

        void OnEnable() { All.Add(this); }
        void OnDisable() { All.Remove(this); }

        float checkAt;
        bool nearBuoy = true;

        void Update()
        {
            // Twice a second: is the camera near? Away from the site nothing else runs, not even the buoy's bobbing.
            if (Time.time < checkAt) { if (!nearBuoy) return; }
            else
            {
            checkAt = Time.time + 0.5f;
            var cam = Camera.main;
            nearBuoy = cam == null || (cam.transform.position - transform.position).sqrMagnitude < 400f * 400f;
            if (life != null && cam != null)
            {
                Vector3 off = cam.transform.position - transform.position;
                off.y = 0f;
                float far = life.activeSelf ? LifeDistance + 10f : LifeDistance;       // no flicker at the edge
                bool near = off.sqrMagnitude < far * far;
                if (life.activeSelf != near) life.SetActive(near);
                bool visit = near && World.WorldMap.SeaCityFound;
                if (visitor != null && visitor.activeSelf != visit) visitor.SetActive(visit);
            }
            }
            if (buoy == null || !nearBuoy) return;
            float t = Time.time, k = transform.position.x * 0.37f;
            Vector3 p = buoy.position;
            p.y = World.WorldSea.SeaLevel + Mathf.Sin(t * 1.1f + k) * 0.05f;
            buoy.position = p;
            buoy.rotation = Quaternion.Euler(Mathf.Sin(t * 0.9f + k) * 5f, buoy.eulerAngles.y, Mathf.Cos(t * 0.75f + k) * 5f);
        }
    }
}
