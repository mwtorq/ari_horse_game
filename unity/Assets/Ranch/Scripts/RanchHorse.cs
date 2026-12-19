using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A horse with a physics body. Loose, it grazes and wanders near home. Ridden, it takes steering and gait
    /// requests from the rider. It collides with the ground, fences, buildings and trees in both cases, and the
    /// animator blends idle, walk, trot, canter and gallop from the real ground speed.
    /// </summary>
    [RequireComponent(typeof(CharacterController))]
    public class RanchHorse : MonoBehaviour
    {
        public static readonly string[] GaitNames = { "Halt", "Walk", "Trot", "Canter", "Gallop" };

        public Transform model;
        public Transform seat;
        public Vector3 home;
        public float homeRadius = 14f;
        /// <summary>Ground speed of each gait in meters per second: halt, walk, trot, canter, gallop.</summary>
        public float[] gaitSpeeds = { 0f, 1.7f, 3.8f, 6.6f, 11.5f };
        public float chestAhead = 1.0f;
        public float bodyRadius = 0.5f;

        public int Gait { get; private set; }
        public float Speed { get; private set; }
        public bool Ridden { get; private set; }

        CharacterController body;
        Animator animator;
        float heading, steer, fallSpeed, lean, pitchTilt;
        float restUntil;
        Vector3 wanderGoal;
        bool wandering, grazing;
        int layerMask;

        static readonly int SpeedId = Animator.StringToHash("Speed");
        static readonly int TurnId = Animator.StringToHash("Turn");
        static readonly int GrazeId = Animator.StringToHash("Graze");

        void Start()
        {
            body = GetComponent<CharacterController>();
            body.minMoveDistance = 0f;   // the default drops moves under a millimeter, which is every first step
            animator = GetComponentInChildren<Animator>();
            heading = transform.eulerAngles.y;
            if (home == Vector3.zero) home = transform.position;
            restUntil = Time.time + Random.Range(3f, 7f);
            layerMask = ~0;
        }

        // ---------------------------------------------------------------- rider
        public void Mount()
        {
            Ridden = true;
            wandering = false;
            grazing = false;
            Gait = 0;
            steer = 0f;
        }

        public void Dismount()
        {
            Ridden = false;
            Gait = 0;
            steer = 0f;
            home = transform.position;
            restUntil = Time.time + Random.Range(6f, 12f);
        }

        /// <summary>Rider input: steer is -1 (left) to 1 (right).</summary>
        public void Steer(float amount) { steer = Mathf.Clamp(amount, -1f, 1f); }

        public void StepGait(int delta) { Gait = Mathf.Clamp(Gait + delta, 0, gaitSpeeds.Length - 1); }

        // ---------------------------------------------------------------- update
        void Update()
        {
            float dt = Time.deltaTime;
            if (dt <= 0f) return;
            if (!Ridden) Wander();

            // Speed eases toward the gait; horses pick up pace slower than they pull up.
            float want = gaitSpeeds[Gait];
            float rate = want > Speed ? 2.6f : 4.2f;
            Speed = Mathf.MoveTowards(Speed, want, rate * dt);

            // Tight at a walk, wide at a gallop. A halted horse can still pivot slowly.
            float turnRate = Mathf.Lerp(75f, 38f, Mathf.InverseLerp(1.5f, 11f, Speed));
            if (Speed < 0.3f) turnRate = 40f;
            heading += steer * turnRate * dt;
            transform.rotation = Quaternion.Euler(0f, heading, 0f);

            // The body is long: stop the chest at fences before the controller capsule gets there.
            Vector3 fwd = transform.forward;
            float step = Speed * dt;
            Vector3 chest = transform.position + Vector3.up * 1.0f + fwd * (chestAhead - bodyRadius);
            if (Speed > 0.05f && Physics.SphereCast(chest, bodyRadius * 0.8f, fwd, out RaycastHit hit, step + 0.35f, layerMask,
                    QueryTriggerInteraction.Ignore) && !hit.collider.transform.IsChildOf(transform) && !(hit.collider is TerrainCollider))
            {
                Speed = Mathf.MoveTowards(Speed, 0f, 14f * dt);
                step = Mathf.Min(step, Mathf.Max(0f, hit.distance - 0.3f));
                if (Ridden && Speed < 0.4f) Gait = 0;
                if (!Ridden) wandering = false;
            }

            if (body.isGrounded && fallSpeed < 0f) fallSpeed = -2f;
            fallSpeed -= 18f * dt;
            Vector3 before = transform.position;
            body.Move(fwd * step + Vector3.up * fallSpeed * dt);
            Vector3 moved = transform.position - before;
            moved.y = 0f;
            float real = moved.magnitude / dt;
            // Only a horse that is already moving can be stalled by an obstacle. From a standstill the first
            // steps are tiny, and treating them as "blocked" would hold the horse at zero forever.
            if (Speed > 0.8f && real < Speed * 0.4f) Speed = Mathf.MoveTowards(Speed, Mathf.Max(real, 0.6f), 10f * dt);

            TiltToGround(dt);

            if (animator != null)
            {
                animator.SetFloat(SpeedId, real, 0.12f, dt);
                animator.SetFloat(TurnId, Speed > 0.3f ? steer : 0f, 0.2f, dt);
                animator.SetBool(GrazeId, grazing && Speed < 0.05f);
            }
        }

        void TiltToGround(float dt)
        {
            if (model == null) return;
            // Pitch with the slope under the fore and hind feet, and lean a little into turns at speed.
            Vector3 p = transform.position + Vector3.up * 1.5f;
            float want = 0f;
            if (Physics.Raycast(p + transform.forward * 0.9f, Vector3.down, out RaycastHit a, 4f, layerMask, QueryTriggerInteraction.Ignore) &&
                Physics.Raycast(p - transform.forward * 0.9f, Vector3.down, out RaycastHit b, 4f, layerMask, QueryTriggerInteraction.Ignore))
            {
                want = -Mathf.Atan2(a.point.y - b.point.y, 1.8f) * Mathf.Rad2Deg;
            }
            pitchTilt = Mathf.Lerp(pitchTilt, Mathf.Clamp(want, -18f, 18f), 1f - Mathf.Exp(-6f * dt));
            float wantLean = -steer * Mathf.InverseLerp(3f, 11f, Speed) * 9f;
            lean = Mathf.Lerp(lean, wantLean, 1f - Mathf.Exp(-4f * dt));
            model.localRotation = Quaternion.Euler(pitchTilt, 0f, lean);
        }

        // ---------------------------------------------------------------- loose behavior
        void Wander()
        {
            if (!wandering)
            {
                Gait = 0;
                steer = 0f;
                if (Time.time < restUntil) return;
                Vector2 r = Random.insideUnitCircle * homeRadius;
                wanderGoal = home + new Vector3(r.x, 0f, r.y);
                wandering = true;
                grazing = false;
                return;
            }
            Vector3 to = wanderGoal - transform.position;
            to.y = 0f;
            if (to.magnitude < 1.2f)
            {
                wandering = false;
                grazing = Random.value < 0.7f;
                restUntil = Time.time + Random.Range(7f, 16f);
                return;
            }
            float want = Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg;
            float off = Mathf.DeltaAngle(heading, want);
            steer = Mathf.Clamp(off / 35f, -1f, 1f);
            Gait = 1;
        }
    }
}
