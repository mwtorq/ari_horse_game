using System.Collections.Generic;
using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// A place with its own background sound: Ranch, Forest, Beach, Town, Desert, Tundra, City, Underwater, Cave,
    /// Racetrack, or an indoor space such as Barn. Inside the radius the zone plays at full strength; it fades out
    /// over <see cref="blend"/> meters beyond it. Where zones overlap, the higher priority wins, so a barn zone
    /// (priority 10) inside the ranch zone (priority 0) takes over when you walk in.
    ///
    /// The world builder can add zones with AmbientZone.Create(...). Sounds come from
    /// Resources/Sound/Ambient/{biome}/: bed_day*, bed_night* (or bed*), detail*, and spot* one-shots.
    /// </summary>
    public class AmbientZone : MonoBehaviour
    {
        public static readonly List<AmbientZone> All = new List<AmbientZone>();

        public string biome = "Ranch";
        public float radius = 200f;
        public float blend = 60f;
        public int priority;
        /// <summary>Ground sound to assume here when nothing better is known (sand on a beach, snow on the tundra).</summary>
        public bool setsGround;
        public Surface ground = Surface.Dirt;
        /// <summary>Indoors: outside sounds are muffled by this much (0 none, 1 fully).</summary>
        [Range(0f, 1f)] public float muffleOutside;
        /// <summary>Underwater: everything is heard through water.</summary>
        public bool underwater;
        /// <summary>When above 0, the zone only counts within this many meters above or below its center (a cave
        /// under a hill must not be heard by a rider on the hilltop).</summary>
        public float halfHeight;

        void OnEnable() { All.Add(this); }
        void OnDisable() { All.Remove(this); }

        /// <summary>0 outside, 1 well inside.</summary>
        public float Weight(Vector3 at)
        {
            Vector3 d = at - transform.position;
            if (halfHeight > 0f && Mathf.Abs(d.y) > halfHeight) return 0f;
            if (!underwater) d.y = 0f;
            float dist = d.magnitude;
            if (dist <= radius) return 1f;
            if (blend <= 0f) return 0f;
            float t = 1f - (dist - radius) / blend;
            return t <= 0f ? 0f : t * t * (3f - 2f * t);
        }

        public static AmbientZone Create(string biome, Vector3 center, float radius, float blend = 60f, int priority = 0,
            Transform parent = null)
        {
            var go = new GameObject("Ambient " + biome);
            if (parent != null) go.transform.SetParent(parent, true);
            go.transform.position = center;
            var z = go.AddComponent<AmbientZone>();
            z.biome = biome;
            z.radius = radius;
            z.blend = blend;
            z.priority = priority;
            z.ApplyBiomeDefaults();
            return z;
        }

        /// <summary>Sensible ground and indoor settings per biome name.</summary>
        public void ApplyBiomeDefaults()
        {
            switch (biome)
            {
                case "Beach": setsGround = true; ground = Surface.Sand; break;
                case "Desert": setsGround = true; ground = Surface.Sand; break;
                case "Tundra": setsGround = true; ground = Surface.Snow; break;
                case "City": case "Town": setsGround = true; ground = Surface.Stone; break;
                case "Cave": setsGround = true; ground = Surface.Stone; muffleOutside = 0.8f; break;
                case "Barn": setsGround = true; ground = Surface.Straw; muffleOutside = 0.5f; break;
                case "Underwater": setsGround = true; ground = Surface.Sand; underwater = true; break;
                case "Racetrack": setsGround = true; ground = Surface.Dirt; break;
            }
        }
    }
}
