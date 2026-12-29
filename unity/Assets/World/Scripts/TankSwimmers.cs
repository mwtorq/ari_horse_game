using UnityEngine;

namespace World
{
    /// <summary>
    /// Fish, sharks and rays that swim inside a landmark's tanks (B1427, user Dec 25, 2026: "fish in aquarium don't
    /// move"). The scene builder (WorldTown.AddSwimmers) puts copies of Swimmers.fbx under this object, one list entry
    /// each, and gives every tank its water box in the landmark's local space (Tools/world/build_landmarks.py swim()).
    /// Fish swim in small schools toward a goal that moves every few seconds, turning gently, with a tail wiggle and
    /// varied speeds; jellyfish drift and pulse; sharks and rays glide slower and turn wider. Nothing moves while the camera is farther than
    /// <see cref="wakeDistance"/> from every tank, so far aquariums cost no time on the 3 GB iPad.
    /// </summary>
    public class TankSwimmers : MonoBehaviour
    {
        public const int Fish = 0, Shark = 1, Ray = 2, Jelly = 3;

        /// <summary>Each tank's water, min and max corners, in this object's local space.</summary>
        public Vector3[] lo, hi;
        /// <summary>Per swimmer: its object, its tank, its kind (Fish, Shark, Ray, Jelly), its school and its cruising speed.</summary>
        public Transform[] swimmers;
        public int[] tankOf, kindOf, schoolOf;
        public float[] speedOf;
        /// <summary>Per school: the tank it swims in.</summary>
        public int[] schoolTank;
        public float wakeDistance = 40f;
        /// <summary>Open water (the sea city, B1569): how far a school spreads, as a multiple of a tank school's.</summary>
        public float spread = 1f;
        /// <summary>Open water: swimmers are not drawn at all while the camera is far, as well as not moved.</summary>
        public bool hideAsleep;

        Vector3[] dir, offset, goal, full;
        float[] phase, goalAt;
        Vector3[] centers;
        float checkAt;
        bool awake, shown = true;

        void Start()
        {
            int n = swimmers != null ? swimmers.Length : 0, ns = schoolTank != null ? schoolTank.Length : 0;
            dir = new Vector3[n];
            offset = new Vector3[n];
            full = new Vector3[n];
            phase = new float[n];
            goal = new Vector3[ns];
            goalAt = new float[ns];
            for (int i = 0; i < n; i++)
            {
                if (swimmers[i] == null) continue;
                dir[i] = swimmers[i].localRotation * Vector3.forward;
                phase[i] = Random.value * 10f;
                full[i] = swimmers[i].localScale;
                var size = hi[tankOf[i]] - lo[tankOf[i]];
                offset[i] = Vector3.Scale(Random.insideUnitSphere, Vector3.Min(size * 0.25f, new Vector3(0.6f, 0.35f, 0.6f) * spread));
            }
            for (int s = 0; s < ns; s++) { goal[s] = Pick(schoolTank[s]); goalAt[s] = Time.time + Random.Range(0f, 4f); }
            centers = new Vector3[lo != null ? lo.Length : 0];
            for (int t = 0; t < centers.Length; t++) centers[t] = transform.TransformPoint((lo[t] + hi[t]) * 0.5f);
        }

        Vector3 Pick(int t)
        {
            return new Vector3(Random.Range(lo[t].x, hi[t].x), Random.Range(lo[t].y, hi[t].y), Random.Range(lo[t].z, hi[t].z));
        }

        void Update()
        {
            if (Time.time >= checkAt)
            {
                checkAt = Time.time + 0.5f;
                var cam = Camera.main;
                awake = false;
                if (cam != null)
                {
                    float d2 = wakeDistance * wakeDistance;
                    var p = cam.transform.position;
                    for (int t = 0; t < centers.Length && !awake; t++) awake = (centers[t] - p).sqrMagnitude < d2;
                }
            }
            if (hideAsleep && awake != shown && swimmers != null)
            {
                shown = awake;
                foreach (var sw in swimmers) if (sw != null) sw.gameObject.SetActive(awake);
            }
            if (!awake || swimmers == null) return;
            float dt = Mathf.Min(Time.deltaTime, 0.1f), now = Time.time;
            for (int s = 0; s < goal.Length; s++)
                if (now >= goalAt[s]) { goal[s] = Pick(schoolTank[s]); goalAt[s] = now + Random.Range(3f, 8f); }
            for (int i = 0; i < swimmers.Length; i++)
            {
                var tr = swimmers[i];
                if (tr == null) continue;
                int t = tankOf[i], k = kindOf[i];
                Vector3 a = lo[t], b = hi[t], pos = tr.localPosition;
                Vector3 want = goal[schoolOf[i]] + offset[i];
                want = new Vector3(Mathf.Clamp(want.x, a.x, b.x), Mathf.Clamp(want.y, a.y, b.y), Mathf.Clamp(want.z, a.z, b.z));
                Vector3 to = want - pos;
                if (to.sqrMagnitude > 1e-4f)
                {
                    float turn = (k == Fish ? 80f : 22f) * Mathf.Deg2Rad * dt;          // gentle turns, wider for big ones
                    dir[i] = Vector3.RotateTowards(dir[i], to.normalized, turn, 0f);
                }
                phase[i] += dt * (k == Fish ? 7f : 2.2f);
                // speed swells and eases, and slows as the fish nears its place in the school
                float near = Mathf.Clamp01(to.magnitude / 0.8f);
                float v = speedOf[i] * (0.75f + 0.25f * Mathf.Sin(phase[i] * 0.23f)) * (0.35f + 0.65f * near);
                pos += dir[i] * v * dt;
                pos = new Vector3(Mathf.Clamp(pos.x, a.x, b.x), Mathf.Clamp(pos.y, a.y, b.y), Mathf.Clamp(pos.z, a.z, b.z));
                if (k == Jelly)
                {
                    // B1681: a jellyfish drifts; its bell squeezes in, which lifts it, then opens again and it sinks a little
                    float beat = Mathf.Sin(phase[i]);
                    pos.y = Mathf.Clamp(pos.y + (beat > 0f ? 0.11f : -0.055f) * Mathf.Abs(beat) * dt, a.y, b.y);
                    tr.localPosition = pos;
                    float squeeze = 1f - 0.09f * Mathf.Max(0f, beat);
                    tr.localScale = Vector3.Scale(full[i], new Vector3(squeeze, 2f - squeeze, squeeze));
                    tr.localRotation = Quaternion.Euler(Mathf.Sin(phase[i] * 0.31f) * 8f, phase[i] * 3f, Mathf.Cos(phase[i] * 0.27f) * 8f);
                    continue;
                }
                tr.localPosition = pos;
                var flat = dir[i];
                flat.y *= 0.4f;                                                      // keep bodies near level
                if (flat.sqrMagnitude < 1e-6f) continue;
                var look = Quaternion.LookRotation(flat.normalized, Vector3.up);
                if (k == Fish) look *= Quaternion.Euler(0f, Mathf.Sin(phase[i]) * 9f, 0f);          // tail wiggle
                else if (k == Shark) look *= Quaternion.Euler(0f, Mathf.Sin(phase[i]) * 4f, 0f);    // slow sweep
                else look *= Quaternion.Euler(0f, 0f, Mathf.Sin(phase[i]) * 6f);                    // ray: wings rock
                tr.localRotation = look;
            }
        }
    }
}
