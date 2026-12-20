using System;
using System.Collections.Generic;
using UnityEngine;

namespace World
{
    /// <summary>
    /// How many people are out and about in a place follows the clock (B290): nobody in the small hours, a few early,
    /// most around lunch and after work, and a different number and different faces from one day and hour to the
    /// next. People come and go only while the player cannot see them. Shopkeepers are left alone (they belong to
    /// their counters); stablehands keep working hours. Reads the ranch clock by name, so World stands alone.
    /// </summary>
    public class WorldCrowd : MonoBehaviour
    {
        public Vector3 center;
        public float radius = 70f;
        [Tooltip("Share of the passers-by who are still out in the dead of night (0 for a country town).")]
        public float nightShare = 0f;
        [Tooltip("Game hours one mix of people lasts.")]
        public float slotHours = 2f;
        [Tooltip("People switch only farther than this from the camera, or behind it.")]
        public float unseenDistance = 38f;

        class Person { public GameObject go; public bool child, worker, want; public int id; }
        readonly List<Person> people = new List<Person>();
        Func<float> hour = () => 10f;
        Func<int> day = () => 1;
        int slotNow = int.MinValue;
        float nextCheck;
        bool first = true;

        void Start()
        {
            foreach (var mb in FindObjectsByType<MonoBehaviour>(FindObjectsSortMode.None))
            {
                var t = mb.GetType();
                if (t.FullName != "People.PersonWander") continue;
                var d = mb.transform.position - center;
                d.y = 0f;
                if (d.sqrMagnitude > radius * radius) continue;
                string n = mb.gameObject.name;
                bool background = n.StartsWith("Background_", StringComparison.Ordinal);
                bool worker = n == "Townsfolk_Danny" || n == "Townsfolk_Joe" || n == "Townsfolk_Addie" || n == "Townsfolk_Caroline";
                if (!background && !worker) continue;                    // shopkeepers, hosts and owners stay
                people.Add(new Person { go = mb.gameObject, child = n.Contains("Child"), worker = worker, id = Hash(n) });
            }
            try
            {
                foreach (var asm in AppDomain.CurrentDomain.GetAssemblies())
                {
                    var t = asm.GetType("Ranch.RanchClock");
                    if (t == null) continue;
                    var inst = t.GetProperty("Instance");
                    var fh = t.GetField("hour");
                    var fd = t.GetField("day");
                    if (inst != null && fh != null && fd != null)
                    {
                        hour = () => { var c = inst.GetValue(null); return c != null ? (float)fh.GetValue(c) : 10f; };
                        day = () => { var c = inst.GetValue(null); return c != null ? (int)fd.GetValue(c) : 1; };
                    }
                    break;
                }
            }
            catch (Exception) { }
            if (people.Count == 0) enabled = false;
        }

        static int Hash(string s)
        {
            unchecked
            {
                int h = 17;
                foreach (char c in s) h = h * 31 + c;
                return h;
            }
        }

        static float Rand(int a, int b)
        {
            unchecked
            {
                uint h = (uint)(a * 73856093) ^ (uint)(b * 19349663);
                h ^= h >> 13; h *= 0x5bd1e995; h ^= h >> 15;
                return (h & 0xFFFF) / 65535f;
            }
        }

        /// <summary>Lowest and highest share of the passers-by who are out at an hour of the day.</summary>
        public static Vector2 Share(float h)
        {
            if (h < 5.5f) return Vector2.zero;
            if (h < 7f) return new Vector2(0f, 0.15f);
            if (h < 9f) return new Vector2(0.15f, 0.4f);
            if (h < 11.5f) return new Vector2(0.3f, 0.6f);
            if (h < 13.5f) return new Vector2(0.5f, 0.85f);              // lunch
            if (h < 16.5f) return new Vector2(0.25f, 0.6f);
            if (h < 19f) return new Vector2(0.4f, 0.75f);                // after work
            if (h < 21f) return new Vector2(0.1f, 0.3f);
            if (h < 22.5f) return new Vector2(0f, 0.12f);
            return Vector2.zero;
        }

        void Plan(float h, int d)
        {
            int slot = Mathf.FloorToInt(h / Mathf.Max(0.5f, slotHours));
            int seed = d * 97 + slot;
            var share = Share(h);
            float s = Mathf.Max(nightShare, Mathf.Lerp(share.x, share.y, Rand(seed, 1)));
            var pool = new List<Person>();
            foreach (var p in people)
            {
                p.want = false;
                if (p.worker)
                {
                    // a working day, with the odd half day off
                    p.want = h >= 7f && h < 18.5f && Rand(d * 13 + (h < 12.5f ? 0 : 1), p.id) > 0.2f;
                    continue;
                }
                if (p.child && (h < 8f || h >= 19f)) continue;           // children are home early
                pool.Add(p);
            }
            pool.Sort((a, b) => Rand(seed, a.id).CompareTo(Rand(seed, b.id)));
            int passers = 0;
            foreach (var p in people) if (!p.worker) passers++;
            int count = Mathf.Min(pool.Count, Mathf.RoundToInt(s * passers));
            for (int i = 0; i < count; i++) pool[i].want = true;
        }

        void Update()
        {
            if (Time.unscaledTime < nextCheck) return;
            nextCheck = Time.unscaledTime + 1f;
            float h = Mathf.Repeat(hour(), 24f);
            int d = day();
            int slot = d * 64 + Mathf.FloorToInt(h / Mathf.Max(0.5f, slotHours));
            if (slot != slotNow) { slotNow = slot; Plan(h, d); }

            var cam = Camera.main;
            foreach (var p in people)
            {
                if (p.go == null || p.go.activeSelf == p.want) continue;
                if (!first && cam != null)
                {
                    var to = p.go.transform.position - cam.transform.position;
                    float dist = to.magnitude;
                    bool behind = dist > 6f && Vector3.Dot(cam.transform.forward, to / dist) < 0.15f;
                    if (dist < unseenDistance && !behind) continue;      // in view: wait until the player looks away
                }
                p.go.SetActive(p.want);
            }
            first = false;
        }
    }
}
