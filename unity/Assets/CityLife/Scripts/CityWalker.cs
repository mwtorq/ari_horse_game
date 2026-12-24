using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// One person walking the city sidewalks (B1051): round the block from corner to corner, and now and then across
    /// the street to the next block, waiting at the curb while a car is close. Steps come from the walk clip's own root
    /// motion, so the feet match the ground. Each walker keeps a little nearer the curb or the shop fronts than the
    /// next, walks at their own pace, stops for the player, and now and then stands a moment at a corner.
    /// </summary>
    [RequireComponent(typeof(Animator))]
    public class CityWalker : MonoBehaviour
    {
        public bool child;
        [System.NonSerialized] public CityLife life;

        static readonly int SpeedId = Animator.StringToHash("Speed"), WalkVarId = Animator.StringToHash("WalkVar"), IdleVarId = Animator.StringToHash("IdleVar");
        Animator anim;
        bool hasVar, hasIdle;
        int from, to;
        bool cross, waiting;
        float s, len, inset, waitUntil, waitedFor, standUntil;
        Vector3 a, b;

        void Awake()
        {
            anim = GetComponent<Animator>();
            anim.applyRootMotion = true;
            anim.cullingMode = AnimatorCullingMode.CullUpdateTransforms;
            foreach (var p in anim.parameters)
            {
                if (p.nameHash == WalkVarId) hasVar = true;
                if (p.nameHash == IdleVarId) hasIdle = true;
            }
        }

        /// <summary>Starts on the sidewalk piece from corner c0 to c1, at fraction t of the way.</summary>
        public void Begin(int c0, int c1, float t)
        {
            inset = Random.Range(-0.35f, 0.55f);
            from = c0; to = c1;
            cross = false; waiting = false; standUntil = 0f;
            Leg();
            s = len * Mathf.Clamp01(t);
            if (hasVar) { float r = Random.value; anim.SetInteger(WalkVarId, r < 0.5f ? 0 : r < 0.8f ? 1 : 2); }
            if (hasIdle) anim.SetInteger(IdleVarId, Random.Range(0, 2));
            anim.speed = Random.Range(0.93f, 1.07f);
            Place(true);
        }

        Vector3 Corner(int c)
        {
            Vector3 p = life.CornerPos(c);
            Vector2 n = life.cornerIn[c];
            return p + new Vector3(n.x, 0f, n.y) * inset;
        }

        void Leg()
        {
            a = Corner(from); b = Corner(to);
            len = Mathf.Max(0.1f, CityLife.Flat(b - a).magnitude);
            s = 0f;
        }

        void Update()
        {
            if (life == null) return;
            bool stop = false;
            if (waiting)
            {
                // At the curb: go once no car is close (or after a long wait; the cars stop for walkers anyway).
                waitedFor += Time.deltaTime;
                if (Time.time >= waitUntil)
                {
                    waitUntil = Time.time + 0.5f;
                    if (!life.CarClose(a, b, 24f) || waitedFor > 12f) waiting = false;
                }
                stop = waiting;
            }
            if (Time.time < standUntil) stop = true;
            // The player (or a horse) right in front: wait for them to pass.
            Vector3 f = CityLife.Flat(transform.forward);
            foreach (var o in life.Obstacles)
            {
                if (o.who == this || o.who is CityWalker) continue;
                Vector3 v = CityLife.Flat(o.pos - transform.position);
                float ahead = Vector3.Dot(v, f);
                if (ahead > 0.2f && ahead < 1.4f + o.r && Mathf.Abs(Vector3.Dot(v, new Vector3(f.z, 0f, -f.x))) < 0.5f + o.r) { stop = true; break; }
            }
            anim.SetFloat(SpeedId, stop ? 0f : 1.15f, 0.15f, Time.deltaTime);
        }

        void OnAnimatorMove()
        {
            if (life == null || anim == null) return;
            float step = Mathf.Max(0f, Vector3.Dot(anim.deltaPosition, transform.forward));
            Vector3 want = CityLife.Flat(b - a).normalized;
            float off = Vector3.Angle(CityLife.Flat(transform.forward), want);
            if (off > 60f) step *= 0.3f;                                    // turn the corner before walking on
            s += step;
            if (s >= len)
            {
                bool wasCross = cross;
                int next = life.NextCorner(from, to, out cross);
                from = to; to = next;
                Leg();
                if (cross) { waiting = true; waitedFor = 0f; waitUntil = 0f; }
                else if (!wasCross && Random.value < 0.12f) standUntil = Time.time + Random.Range(1.5f, 5f);
            }
            Place(false);
        }

        void Place(bool snap)
        {
            Vector3 p = a + CityLife.Flat(b - a).normalized * s;
            p.y = cross ? life.roadY : life.walkY;
            if (cross && (s < 0.6f || s > len - 0.6f)) p.y = life.walkY;   // up and down the curb
            Vector3 dir = CityLife.Flat(b - a);
            var rot = dir.sqrMagnitude > 1e-4f ? Quaternion.LookRotation(dir, Vector3.up) : transform.rotation;
            if (!snap)
            {
                p.y = Mathf.Lerp(transform.position.y, p.y, 1f - Mathf.Exp(-12f * Time.deltaTime));
                rot = Quaternion.RotateTowards(transform.rotation, rot, 220f * Time.deltaTime);
            }
            transform.SetPositionAndRotation(p, rot);
        }

        /// <summary>For the CI stills: stands the walker on the sidewalk piece c0 to c1 at fraction t, mid-step.</summary>
        public void Pose(CityLife l, int c0, int c1, float t)
        {
            life = l;
            if (anim == null) Awake();
            enabled = false;
            inset = Random.Range(-0.35f, 0.55f);
            from = c0; to = c1; cross = false;
            Leg();
            s = len * t;
            Place(true);
            try
            {
                anim.applyRootMotion = false;
                anim.Rebind();
                anim.SetFloat(SpeedId, 1.15f);
                anim.Update(0f);
                anim.Update(Random.Range(0.3f, 0.9f));
            }
            catch (System.Exception e) { Debug.LogWarning("[CityLife] walker pose failed: " + e.Message); }
            Place(true);
            anim.applyRootMotion = true;
            enabled = true;
        }
    }
}
