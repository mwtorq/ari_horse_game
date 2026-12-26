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

        public static readonly List<DiveSite> All = new List<DiveSite>();

        void OnEnable() { All.Add(this); }
        void OnDisable() { All.Remove(this); }

        void Update()
        {
            if (buoy == null) return;
            float t = Time.time, k = transform.position.x * 0.37f;
            Vector3 p = buoy.position;
            p.y = World.WorldSea.SeaLevel + Mathf.Sin(t * 1.1f + k) * 0.05f;
            buoy.position = p;
            buoy.rotation = Quaternion.Euler(Mathf.Sin(t * 0.9f + k) * 5f, buoy.eulerAngles.y, Mathf.Cos(t * 0.75f + k) * 5f);
        }
    }
}
