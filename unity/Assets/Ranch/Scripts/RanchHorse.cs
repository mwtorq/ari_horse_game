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
        [Tooltip("Spine bone under the saddle; the rider's seat follows it.")]
        public Transform backBone;
        [Tooltip("Degrees the rider's thighs open to wrap this horse's barrel.")]
        public float riderLegSpread = 13f;
        public Vector3 home;
        public float homeRadius = 14f;
        /// <summary>Ground speed of each gait in meters per second: halt, walk, trot, canter, gallop.</summary>
        public float[] gaitSpeeds = { 0f, 1.7f, 3.8f, 6.6f, 11.5f };
        /// <summary>The built part of the ranch: the horse is turned back at this circle and never leaves it.</summary>
        public Vector3 boundsCenter;
        public float boundsRadius = 240f;
        public bool AtEdge { get; private set; }
        public float chestAhead = 1.0f;
        public float bodyRadius = 0.5f;

        public int Gait { get; private set; }
        public float Speed { get; private set; }
        public bool Ridden { get; private set; }

        public HorseNeeds Needs { get; private set; }

        CharacterController body;
        Animator animator;
        RanchStation trough;
        bool toTrough;
        Vector3 safeSpot;
        float safeAt;
        float eatUntil;
        float heading, steer, fallSpeed, lean, pitchTilt;
        float restUntil;
        Vector3 wanderGoal;
        bool wandering, grazing;
        int layerMask;

        static readonly int SpeedId = Animator.StringToHash("Speed");
        static readonly int TurnId = Animator.StringToHash("Turn");
        static readonly int GrazeId = Animator.StringToHash("Graze");

        static readonly int JumpRateId = Animator.StringToHash("JumpRate");

        // The jump is a clip that carries its own rise, tuck and landing (times in seconds at the clip's own
        // pace, set by the scene builder from the horse's data file). The body stays on the ground track and
        // passes the rails while the clip is in the air; there is no second, physical hop on top.
        public float jumpClipSpeed = 5f, jumpStart = 0f, jumpTakeoff = 1f, jumpAir = 0.4f, jumpLength = 2f;
        public bool Airborne { get; private set; }
        public bool Jumping { get; private set; }
        float jumpClock, jumpRate, jumpPace;
        Collider[] rails = new Collider[0];

        /// <summary>Distance before a jump at which takeoff puts the middle of the flight over the rails.</summary>
        public float JumpDistance => jumpClipSpeed * (jumpTakeoff - jumpStart + jumpAir * 0.5f);

        /// <summary>Jump from a trot or faster. Returns false when the horse is too slow or already jumping.</summary>
        public bool Jump()
        {
            if (Jumping || animator == null || !body.isGrounded || Speed < gaitSpeeds[2] * 0.8f) return false;
            Jumping = true;
            jumpPace = Mathf.Clamp(Speed, jumpClipSpeed * 0.9f, jumpClipSpeed * 1.35f);
            jumpRate = jumpPace / Mathf.Max(0.1f, jumpClipSpeed);
            jumpClock = jumpStart;
            animator.SetFloat(JumpRateId, jumpRate);
            animator.CrossFadeInFixedTime("Jump", 0.12f, 0, jumpStart);
            foreach (var rail in rails) if (rail != null) Physics.IgnoreCollision(body, rail, true);
            return true;
        }

        void UpdateJump(float dt)
        {
            if (!Jumping)
            {
                // Coming at a jump: take off by itself when the rails reach takeoff distance.
                if (Ridden && Gait >= 2 && Speed >= gaitSpeeds[2] * 0.8f &&
                    Physics.Raycast(transform.position + Vector3.up * 0.45f, transform.forward, out RaycastHit ahead,
                        JumpDistance, layerMask, QueryTriggerInteraction.Ignore) &&
                    ahead.collider.GetComponentInParent<RanchJump>() != null && ahead.distance > JumpDistance - 1.6f)
                    Jump();
                return;
            }
            jumpClock += dt * jumpRate;
            Airborne = jumpClock >= jumpTakeoff && jumpClock <= jumpTakeoff + jumpAir;
            if (jumpClock >= jumpLength * 0.9f)
            {
                Jumping = false;
                Airborne = false;
                foreach (var rail in rails) if (rail != null) Physics.IgnoreCollision(body, rail, false);
            }
        }

        void Start()
        {
            body = GetComponent<CharacterController>();
            body.minMoveDistance = 0f;   // the default drops moves under a millimeter, which is every first step
            animator = GetComponentInChildren<Animator>();
            Needs = GetComponent<HorseNeeds>();
            foreach (var st in FindObjectsByType<RanchStation>(FindObjectsSortMode.None))
                if (st.kind == RanchStation.Kind.Trough) trough = st;
            var jumps = FindObjectsByType<RanchJump>(FindObjectsSortMode.None);
            var found = new System.Collections.Generic.List<Collider>();
            foreach (var j in jumps) found.AddRange(j.GetComponentsInChildren<Collider>());
            rails = found.ToArray();
            heading = transform.eulerAngles.y;
            if (home == Vector3.zero) home = transform.position;
            safeSpot = transform.position + Vector3.up * 0.2f;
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

        /// <summary>Top gait right now: a hungry or thirsty horse will canter but not gallop.</summary>
        public int MaxGait => Needs != null && !Needs.Fit ? gaitSpeeds.Length - 2 : gaitSpeeds.Length - 1;

        public void StepGait(int delta) { Gait = Mathf.Clamp(Gait + delta, 0, MaxGait); }

        /// <summary>Head down to eat for a few seconds (hand feeding).</summary>
        public void Eat(float seconds)
        {
            if (Ridden) return;
            wandering = false;
            grazing = true;
            eatUntil = Time.time + seconds;
            restUntil = Mathf.Max(restUntil, eatUntil + 2f);
        }

        // ---------------------------------------------------------------- update
        void Update()
        {
            float dt = Time.deltaTime;
            if (dt <= 0f) return;
            if (!Ridden) Wander();
            if (Needs != null)
            {
                Needs.Tick(dt, Mathf.InverseLerp(0f, gaitSpeeds[gaitSpeeds.Length - 1], Speed));
                if (Gait > MaxGait) Gait = MaxGait;
            }

            // Speed eases toward the gait; horses pick up pace slower than they pull up.
            UpdateJump(dt);
            float want = Jumping ? jumpPace : gaitSpeeds[Gait];
            float rate = want > Speed ? 2.6f : 4.2f;
            if (!Ridden) rate = want > Speed ? 1.1f : 1.6f;          // a loose horse eases off and on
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
                    QueryTriggerInteraction.Ignore) && !hit.collider.transform.IsChildOf(transform) && !(hit.collider is TerrainCollider) &&
                !(Jumping && hit.collider.GetComponentInParent<RanchJump>() != null))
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

            KeepOnRanch(dt);
            TiltToGround(dt);

            if (animator != null)
            {
                // The pace the horse means to go, not the measured one: frame-to-frame noise in the measured
                // speed made the blend between standing and walking flicker, which read as twitching.
                animator.SetFloat(SpeedId, Speed, 0.1f, dt);
                animator.SetFloat(TurnId, Speed > 0.3f ? steer : 0f, 0.2f, dt);
                animator.SetBool(GrazeId, grazing && Speed < 0.05f);
            }
        }

        void KeepOnRanch(float dt)
        {
            // Edge of the built land: push back inside, slow down, and turn the horse along the edge.
            Vector3 flat = transform.position - boundsCenter;
            flat.y = 0f;
            float over = flat.magnitude - boundsRadius;
            AtEdge = over > -4f && Vector3.Dot(transform.forward, flat.normalized) > 0.2f;
            if (over > 0f)
            {
                body.Move(-flat.normalized * over);
                Speed = Mathf.Min(Speed, gaitSpeeds[1]);
                if (Gait > 1) Gait = 1;
                float side = Vector3.Dot(transform.right, flat.normalized) > 0f ? -1f : 1f;
                heading += side * 120f * dt;
            }
            // Safety net: anything that ever drops below the land goes back to where it lives.
            if (transform.position.y < home.y - 40f || float.IsNaN(transform.position.y))
            {
                body.enabled = false;
                transform.position = safeSpot;
                body.enabled = true;
                fallSpeed = 0f;
                Speed = 0f;
                Gait = 0;
                Airborne = false;
                Jumping = false;
            }
            else if (body.isGrounded && over < -2f && Time.time > safeAt)
            {
                safeSpot = transform.position + Vector3.up * 0.2f;      // last good ground, refreshed every few seconds
                safeAt = Time.time + 3f;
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
            pitchTilt = Mathf.Lerp(pitchTilt, Mathf.Clamp(want, -24f, 24f), 1f - Mathf.Exp(-6f * dt));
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
                // A thirsty horse goes to the trough when there is water in it; otherwise it drifts around home.
                toTrough = Needs != null && Needs.thirst < 0.5f && trough != null && trough.level > 0.08f;
                if (toTrough)
                {
                    Vector3 side = trough.transform.position - transform.position;
                    side.y = 0f;
                    wanderGoal = trough.transform.position - side.normalized * 1.55f;
                }
                else
                {
                    Vector2 r = Random.insideUnitCircle * homeRadius;
                    wanderGoal = home + new Vector3(r.x, 0f, r.y);
                }
                wandering = true;
                grazing = false;
                return;
            }
            Vector3 to = wanderGoal - transform.position;
            to.y = 0f;
            if (to.magnitude < 1.2f)
            {
                wandering = false;
                if (toTrough && trough != null && trough.level > 0.05f)
                {
                    float sip = Mathf.Min(0.3f, trough.level);
                    trough.Take(sip);
                    Needs.Drink(sip * 2f);
                    grazing = true;                                   // head down at the water
                    restUntil = Time.time + 8f;
                    toTrough = false;
                    return;
                }
                grazing = Random.value < 0.7f;
                restUntil = Time.time + Random.Range(7f, 16f);
                return;
            }
            float want = Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg;
            float off = Mathf.DeltaAngle(heading, want);
            // A loose horse ambles: it comes round in a wide, unhurried arc instead of snapping onto its line.
            float aim = Mathf.Clamp(off / 60f, -0.55f, 0.55f);
            steer = Mathf.MoveTowards(steer, aim, 0.9f * Time.deltaTime);
            Gait = 1;
        }
    }
}
