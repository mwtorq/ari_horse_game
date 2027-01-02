using UnityEngine;

namespace Jobs
{
    /// <summary>One job actor: stands (turning to face you when you come near), follows you, walks to a spot, or rides
    /// a bicycle up and down a path. Moves its own transform on the ground (JobHorses.Ground); the people's Animator
    /// plays Idle or Walk from its Speed, and the cyclist sits in the riders' RideSit pose (Riding).</summary>
    [DefaultExecutionOrder(50)]          // after RelaxedPose, and after the cart has moved
    public class JobActor : MonoBehaviour
    {
        [Tooltip("Turns to face the player who comes within 10 m while standing (people, not things).")]
        public bool facePlayer = true;
        [Tooltip("Sits in the riders' RideSit pose (the cyclist).")]
        public bool riding;
        [Tooltip("With riding: each person sits on the ground, knees up and feet in front (the picnic).")]
        public bool groundSit;
        /// <summary>Work the actor does while you are not beside them (a JobTask move, such as "counter" for cutting
        /// grapes), facing workYaw, with the hands at workHeight. Null stands at ease.</summary>
        public string work;
        public float workHeight = 1.05f, workYaw = float.NaN;
        JobTask worker;
        bool atWork;
        public Transform[] wheels = new Transform[0];
        public float wheelRadius = 0.34f;
        [Tooltip("The cyclist's crank (turns with the wheels), its pedals and the handlebar grips, in the bike's own space.")]
        public Transform crank, bike;
        public Vector3 pedalL, pedalR, gripL, gripR;
        [Tooltip("Walk clip ground speed at Animator speed 1, m/s.")]
        public float stride = 1.15f;

        enum Mode { Stand, Follow, Walk, Ride, Cart }
        Mode mode;
        Transform target;
        Vector3 goal, a, b;
        float speed, gap, heading, talkUntil;
        bool toB;
        Animator[] anims = new Animator[0];
        static readonly int SpeedId = Animator.StringToHash("Speed"), RidingId = Animator.StringToHash("Riding"), TalkingId = Animator.StringToHash("Talking");

        public bool Shown => gameObject.activeSelf;

        void Grab()
        {
            anims = GetComponentsInChildren<Animator>(true);
            foreach (var an in anims) { an.applyRootMotion = false; an.cullingMode = AnimatorCullingMode.CullUpdateTransforms; }
        }

        void OnEnable()
        {
            Grab();
            foreach (var an in anims) if (riding && Has(an, RidingId)) an.SetBool(RidingId, true);
        }

        static bool Has(Animator an, int id)
        {
            if (an == null || an.runtimeAnimatorController == null) return false;
            foreach (var p in an.parameters) if (p.nameHash == id) return true;
            return false;
        }

        static Vector3 OnGround(Vector3 p) { p.y = JobHorses.Ground(p); return p; }

        /// <summary>Shows the actor standing at a spot, facing yaw (degrees).</summary>
        public void Show(Vector3 at, float yaw)
        {
            transform.SetPositionAndRotation(OnGround(at), Quaternion.Euler(0f, yaw, 0f));
            heading = yaw;
            mode = Mode.Stand;
            target = null;
            cart = null;
            horse = null; saddle = null;
            Leaving = false;
            gameObject.SetActive(true);
            Move(0f);
        }

        public void Hide() { target = null; cart = null; horse = null; saddle = null; Leaving = false;  mode = Mode.Stand; gameObject.SetActive(false); }

        /// <summary>Keeps about gap meters behind t, walking or running to catch up.</summary>
        public void Follow(Transform t, float gapMeters = 2.4f) { target = t; gap = gapMeters; mode = Mode.Follow; }

        /// <summary>Walks to a spot at v m/s, then stands.</summary>
        public void WalkTo(Vector3 p, float v) { goal = p; speed = v; mode = Mode.Walk; target = null; }

        /// <summary>Walks off to a spot and is gone when it gets there (a fan with a new jersey, a customer with the lunch).</summary>
        public void WalkAway(Vector3 p) { WalkTo(p, 1.4f); Leaving = true; }

        // ------------------------------------------------------------------ a child riding behind your saddle (pony rides)

        Transform horse, saddle;
        float sat;                 // 0 standing beside the horse, 1 seated
        bool gettingOff;
        Vector3 offTo;
        /// <summary>On your horse, behind the saddle (or on the way up or down).</summary>
        public bool Saddled => horse != null;

        /// <summary>Gets up behind the rider's saddle: astride, hands at the rider's sides.</summary>
        public void Saddle(Transform mount, Transform seat) { horse = mount; saddle = seat != null ? seat : mount; sat = 0f; gettingOff = false; target = null; cart = null; mode = Mode.Stand; offTo = transform.position; }

        /// <summary>Gets down and stands at a spot.</summary>
        public void GetOff(Vector3 to) { if (horse == null) return; gettingOff = true; offTo = OnGround(to); }

        /// <summary>For the build's stills: seated behind the saddle at once, with no game running.</summary>
        public void PoseBehindForStill() { if (horse == null) return; if (anims.Length == 0) Grab(); sat = 1f; RideBehind(); }

        void RideBehind()
        {
            float dt = Time.deltaTime;
            sat = Mathf.MoveTowards(sat, gettingOff ? 0f : 1f, dt / 1.2f);
            Vector3 fwd = horse.forward, up = horse.up, right = horse.right;
            Vector3 beside = OnGround(offTo);        // where the child stood, or will stand again
            if (gettingOff && sat <= 0f)
            {
                horse = null; saddle = null; gettingOff = false;
                transform.SetPositionAndRotation(beside, Quaternion.Euler(0f, heading, 0f));
                mode = Mode.Stand;
                return;
            }
            Move(0f);
            float k = Mathf.SmoothStep(0f, 1f, sat);
            heading = horse.eulerAngles.y;
            transform.rotation = Quaternion.Slerp(Quaternion.Euler(0f, heading, 0f), horse.rotation, k);
            foreach (var an in anims)
            {
                if (an == null || !an.isHuman) continue;
                Transform tl = Bone(an, HumanBodyBones.LeftUpperLeg), tr = Bone(an, HumanBodyBones.RightUpperLeg);
                if (tl == null || tr == null) continue;
                transform.position = beside;
                Vector3 joints = (tl.position + tr.position) * 0.5f;
                // Just behind the saddle's cantle, the hip joints a hand over the horse's back.
                Vector3 onBack = saddle.position - fwd * 0.42f + up * 0.06f;
                transform.position += (onBack - joints) * k + up * (Mathf.Sin(k * Mathf.PI) * 0.35f);
                if (k < 0.02f) continue;
                for (int i = 0; i < 2; i++)
                {
                    float side = i == 0 ? -1f : 1f;
                    Transform thigh = i == 0 ? tl : tr, calf = Bone(an, i == 0 ? HumanBodyBones.LeftLowerLeg : HumanBodyBones.RightLowerLeg), sole = Bone(an, i == 0 ? HumanBodyBones.LeftFoot : HumanBodyBones.RightFoot);
                    if (calf == null || sole == null) continue;
                    // Astride: each leg down its own side of the horse, the knee forward and out.
                    float leg = Vector3.Distance(thigh.position, calf.position) + Vector3.Distance(calf.position, sole.position);
                    Vector3 foot = thigh.position + (right * (side * 0.5f) - up * 0.78f + fwd * 0.22f).normalized * (leg * 0.9f);
                    CityLife.CityPlay.IK(thigh, calf, sole, Vector3.Lerp(sole.position, foot, k), fwd + right * (side * 0.9f));
                    Transform arm = Bone(an, i == 0 ? HumanBodyBones.LeftUpperArm : HumanBodyBones.RightUpperArm), fore = Bone(an, i == 0 ? HumanBodyBones.LeftLowerArm : HumanBodyBones.RightLowerArm), hand = Bone(an, i == 0 ? HumanBodyBones.LeftHand : HumanBodyBones.RightHand);
                    if (arm == null || fore == null || hand == null) continue;
                    // Holding on to the rider in front.
                    Vector3 hold = arm.position + fwd * 0.3f - up * 0.16f + right * (side * 0.02f);
                    CityLife.CityPlay.IK(arm, fore, hand, Vector3.Lerp(hand.position, hold, k), -fwd * 0.4f - up * 0.6f + right * (side * 0.5f));
                }
            }
        }

        /// <summary>Rides up and down between two points at v m/s, turning round at each end.</summary>
        public void RideBetween(Vector3 from, Vector3 to, float v)
        {
            a = from; b = to; speed = v; toB = true; mode = Mode.Ride;
            var d = b - transform.position; d.y = 0f;
            if (d.sqrMagnitude > 0.01f) heading = Mathf.Atan2(d.x, d.z) * Mathf.Rad2Deg;
        }

        /// <summary>Slows the ride (the ranger asked him to).</summary>
        public void SetSpeed(float v) { speed = v; }

        /// <summary>Plays the talking clip for a few seconds, where the person has one.</summary>
        public void Talk(float seconds = 3f)
        {
            talkUntil = Time.time + seconds;
            foreach (var an in anims) if (Has(an, TalkingId)) an.SetBool(TalkingId, true);
        }

        /// <summary>How far the actor is from what it follows (0 when it isn't following).</summary>
        public float Behind => mode == Mode.Follow && target != null ? Flat(target.position - transform.position).magnitude : 0f;

        static Vector3 Flat(Vector3 v) { v.y = 0f; return v; }

        void Move(float v)
        {
            foreach (var an in anims)
            {
                if (an == null || an.runtimeAnimatorController == null) continue;
                if (Has(an, SpeedId)) an.SetFloat(SpeedId, v, 0.15f, Time.deltaTime);
                if (!riding) an.speed = v > 0.2f ? Mathf.Clamp(v / stride, 0.7f, 2.3f) : 1f;
            }
            if (wheels.Length > 0 && v > 0f)
            {
                foreach (var w in wheels) if (w != null) w.Rotate(Vector3.right, v * Time.deltaTime / wheelRadius * Mathf.Rad2Deg, Space.Self);
                // The cranks turn at about a third of the wheels' rate (the gearing), so his legs pedal at his speed.
                if (crank != null) crank.Rotate(Vector3.right, 0.4f * v * Time.deltaTime / wheelRadius * Mathf.Rad2Deg, Space.Self);
            }
        }

        void Step(Vector3 dest, float v, float turnRate)
        {
            Vector3 d = Flat(dest - transform.position);
            if (d.sqrMagnitude > 0.0004f)
                heading = Mathf.MoveTowardsAngle(heading, Mathf.Atan2(d.x, d.z) * Mathf.Rad2Deg, turnRate * Time.deltaTime);
            var fwd = Quaternion.Euler(0f, heading, 0f) * Vector3.forward;
            var p = transform.position + fwd * Mathf.Min(v * Time.deltaTime, riding ? 99f : d.magnitude);
            transform.SetPositionAndRotation(OnGround(p), Quaternion.Euler(0f, heading, 0f));
            Move(v);
        }

        void Update()
        {
            if (talkUntil > 0f && Time.time > talkUntil)
            {
                talkUntil = 0f;
                foreach (var an in anims) if (Has(an, TalkingId)) an.SetBool(TalkingId, false);
            }
            if (horse != null) return;       // on your horse: RideBehind moves it
            switch (mode)
            {
                case Mode.Stand:
                    Move(0f);
                    atWork = false;
                    if (!facePlayer || Camera.main == null) break;
                    var cam = CityJobs.Instance != null ? CityJobs.Instance.transform : null;
                    if (cam == null) break;
                    var d = Flat(cam.position - transform.position);
                    // At work until you come over to talk, then turned to you (B1984).
                    if (work != null && !riding && d.sqrMagnitude > 12f)
                    {
                        atWork = true;
                        if (!float.IsNaN(workYaw))
                        {
                            heading = Mathf.MoveTowardsAngle(heading, workYaw, 140f * Time.deltaTime);
                            transform.rotation = Quaternion.Euler(0f, heading, 0f);
                        }
                        break;
                    }
                    if (d.sqrMagnitude < 100f && d.sqrMagnitude > 0.25f)
                    {
                        heading = Mathf.MoveTowardsAngle(heading, Mathf.Atan2(d.x, d.z) * Mathf.Rad2Deg, 140f * Time.deltaTime);
                        transform.rotation = Quaternion.Euler(0f, heading, 0f);
                    }
                    break;
                case Mode.Follow:
                {
                    if (target == null) { mode = Mode.Stand; break; }
                    float dist = Flat(target.position - transform.position).magnitude;
                    // Fallen far behind and out of sight (the player rode off): catch up unseen, a few meters behind.
                    if (dist > 70f && !InView())
                    {
                        var back = Flat(-target.forward).normalized;
                        transform.position = OnGround(target.position + back * (gap + 3f));
                        break;
                    }
                    float v = Mathf.Clamp((dist - gap) * 1.4f, 0f, 3.4f);
                    if (v < 0.15f) { Move(0f); break; }
                    Step(target.position, v, 360f);
                    break;
                }
                case Mode.Walk:
                {
                    float dist = Flat(goal - transform.position).magnitude;
                    if (dist < 0.3f) { if (Leaving) { Hide(); break; } mode = Mode.Stand; Move(0f); break; }
                    Step(goal, Mathf.Min(speed, dist * 2f + 0.3f), 300f);
                    break;
                }
                case Mode.Ride:
                {
                    var dest = toB ? b : a;
                    if (Flat(dest - transform.position).magnitude < 3f) toB = !toB;
                    Step(dest, speed, Mathf.Max(40f, speed * 22f));
                    break;
                }
            }
        }

        void LateUpdate()
        {
            if (riding) ApplyPose();
            if (atWork && mode == Mode.Stand) WorkPose(Time.time);
            if (cart != null) RideCart();
            if (horse != null) RideBehind();
        }

        /// <summary>Poses the actor's arms at their work, t seconds in; the stills call it once.</summary>
        public void WorkPose(float t)
        {
            if (work == null) return;
            if (worker == null) worker = JobTask.Worker(transform);
            if (worker != null) worker.WorkNow(work, t, workHeight);
        }

        // ------------------------------------------------------------------ a passenger on the horse cart (B1812)

        /// <summary>Walking off to a door after a ride; goes in by itself, so the end of a shift leaves it be.</summary>
        public bool Leaving { get; private set; }

        Transform cart;
        Vector3 seatAt, restAt, stepAt, walkAt;     // in the cart's own space, so the cart can move meanwhile
        Vector3 downAt, door;
        float up;                                   // 0 on the ground beside the cart, 1 on the bench
        bool climbing, downward;
        const float ClimbTime = 1.3f, WalkSpeed = 1.7f;

        /// <summary>Walks to the side of the cart and gets up on its back bench, facing the road behind. Seconds until seated.</summary>
        public float Board(Transform on, Vector3 seat, Vector3 rest, Vector3 step)
        {
            cart = on; seatAt = seat; restAt = rest; stepAt = step;
            walkAt = on.InverseTransformPoint(transform.position);
            up = 0f;
            climbing = downward = false;
            mode = Mode.Cart;
            target = null;
            return Flat(on.TransformVector(step - walkAt)).magnitude / WalkSpeed + ClimbTime;
        }

        /// <summary>Gets down to a spot beside the cart, then walks to a door and goes in.</summary>
        public void GetDown(Vector3 beside, Vector3 toDoor)
        {
            if (cart == null) { Hide(); return; }
            downAt = OnGround(beside);
            door = toDoor;
            climbing = downward = true;
            Leaving = true;
        }

        /// <summary>For the build's stills, which run no frames: seated on the cart, over the pose the person's clip was just sampled to.</summary>
        public void PoseOnCart() { if (cart == null) return; if (anims.Length == 0) Grab(); climbing = true; up = 1f; RideCart(); }

        Transform Bone(Animator an, HumanBodyBones b) => an.GetBoneTransform(b);

        void RideCart()
        {
            float dt = Time.deltaTime;
            Quaternion seated = cart.rotation * Quaternion.Euler(0f, 180f, 0f);
            if (!climbing)
            {
                Vector3 left = Flat(cart.TransformVector(stepAt - walkAt));
                float d = left.magnitude, v = Mathf.Min(WalkSpeed, d / Mathf.Max(dt, 1e-4f));
                if (d < 0.05f) { climbing = true; heading = seated.eulerAngles.y; }
                else
                {
                    walkAt = cart.InverseTransformPoint(cart.TransformPoint(walkAt) + left / d * (v * dt));
                    heading = Mathf.MoveTowardsAngle(heading, Mathf.Atan2(left.x, left.z) * Mathf.Rad2Deg, 400f * dt);
                    transform.SetPositionAndRotation(OnGround(cart.TransformPoint(walkAt)), Quaternion.Euler(0f, heading, 0f));
                    Move(v);
                    return;
                }
            }
            Move(0f);
            up = Mathf.MoveTowards(up, downward ? 0f : 1f, dt / ClimbTime);
            Vector3 foot = downward ? downAt : OnGround(cart.TransformPoint(stepAt));
            if (downward && up <= 0f)
            {
                cart = null;
                downward = false;
                transform.SetPositionAndRotation(foot, Quaternion.Euler(0f, heading, 0f));
                WalkTo(door, 1.4f);
                return;
            }
            float k = Mathf.SmoothStep(0f, 1f, up);
            transform.rotation = Quaternion.Slerp(Quaternion.Euler(0f, seated.eulerAngles.y, 0f), seated, k);
            heading = seated.eulerAngles.y;
            foreach (var an in anims)
            {
                if (an == null || !an.isHuman) continue;
                Transform hips = Bone(an, HumanBodyBones.Hips), tl = Bone(an, HumanBodyBones.LeftUpperLeg), tr = Bone(an, HumanBodyBones.RightUpperLeg);
                if (hips == null || tl == null || tr == null) continue;
                // The hip joints sit a hand over the cushion, whatever the person's size.
                transform.position = foot;
                Vector3 joints = (tl.position + tr.position) * 0.5f;
                Vector3 onSeat = cart.TransformPoint(seatAt) + cart.up * 0.085f;
                // Up over the edge of the bench, not through it.
                Vector3 over = cart.up * (Mathf.Sin(k * Mathf.PI) * 0.22f);
                transform.position += (onSeat - joints) * k + over;
                if (k < 0.02f) continue;
                Vector3 fwd = transform.forward, upw = transform.up, right = transform.right;
                for (int i = 0; i < 2; i++)
                {
                    float side = i == 0 ? -1f : 1f;
                    Transform thigh = i == 0 ? tl : tr, calf = Bone(an, i == 0 ? HumanBodyBones.LeftLowerLeg : HumanBodyBones.RightLowerLeg), sole = Bone(an, i == 0 ? HumanBodyBones.LeftFoot : HumanBodyBones.RightFoot);
                    if (calf == null || sole == null) continue;
                    // One foot goes up after the other.
                    float kk = Mathf.SmoothStep(0f, 1f, Mathf.Clamp01(up * 1.5f - (i == 0 ? 0f : 0.5f)));
                    Quaternion flat = sole.rotation;
                    Vector3 rest = cart.TransformPoint(restAt) + right * (0.09f * side) + upw * 0.085f;
                    CityLife.CityPlay.IK(thigh, calf, sole, Vector3.Lerp(sole.position, rest, kk), fwd + upw * 0.6f);
                    sole.rotation = flat;
                    // Hands together in the lap.
                    Transform arm = Bone(an, i == 0 ? HumanBodyBones.LeftUpperArm : HumanBodyBones.RightUpperArm), fore = Bone(an, i == 0 ? HumanBodyBones.LeftLowerArm : HumanBodyBones.RightLowerArm), hand = Bone(an, i == 0 ? HumanBodyBones.LeftHand : HumanBodyBones.RightHand);
                    if (arm == null || fore == null || hand == null) continue;
                    float reach = Vector3.Distance(thigh.position, calf.position);
                    Vector3 lap = Vector3.Lerp(thigh.position, calf.position, 0.62f) + upw * 0.1f - right * (side * 0.035f);
                    if (reach > 0.05f) CityLife.CityPlay.IK(arm, fore, hand, Vector3.Lerp(hand.position, lap, k), -fwd * 0.5f - upw * 0.6f + right * (side * 0.35f));
                }
            }
        }

        /// <summary>The cyclist's feet on the pedals and hands on the grips, over the riders' seated pose (two-bone IK
        /// on the Humanoid bones, as CityLife.CityPlay seats the playground's children). Also used by the editor stills.</summary>
        public void ApplyPose()
        {
            if (groundSit) { SitOnGround(); return; }
            if (crank == null || bike == null) return;
            if (anims.Length == 0) Grab();
            foreach (var an in anims)
            {
                if (an == null || !an.isHuman) continue;
                var fwd = bike.forward; var up = bike.up; var right = bike.right;
                // A cyclist leans to the bars; a horse rider sits bolt upright (the pose this starts from).
                var back = an.GetBoneTransform(HumanBodyBones.Spine);
                if (back != null) back.rotation = Quaternion.AngleAxis(16f, right) * back.rotation;
                Vector3 pl = crank.TransformPoint(pedalL) + up * 0.08f, pr = crank.TransformPoint(pedalR) + up * 0.08f;
                for (int i = 0; i < 2; i++)
                {
                    bool left = i == 0;
                    Transform thigh = an.GetBoneTransform(left ? HumanBodyBones.LeftUpperLeg : HumanBodyBones.RightUpperLeg), calf = an.GetBoneTransform(left ? HumanBodyBones.LeftLowerLeg : HumanBodyBones.RightLowerLeg),
                        foot = an.GetBoneTransform(left ? HumanBodyBones.LeftFoot : HumanBodyBones.RightFoot), toes = an.GetBoneTransform(left ? HumanBodyBones.LeftToes : HumanBodyBones.RightToes);
                    // Knees straight ahead over the pedals, not out around a horse's barrel.
                    CityLife.CityPlay.IK(thigh, calf, foot, left ? pl : pr, fwd + up * 0.2f);
                    // The foot lies level on the pedal, toes to the front (the riding pose has heels down and toes out).
                    if (foot != null && toes != null)
                    {
                        Vector3 toe = toes.position - foot.position;
                        if (toe.sqrMagnitude > 1e-6f) foot.rotation = Quaternion.FromToRotation(toe, fwd - up * 0.3f) * foot.rotation;
                    }
                }
                Vector3 elbow = -fwd * 0.6f - up * 0.4f;
                CityLife.CityPlay.IK(an.GetBoneTransform(HumanBodyBones.LeftUpperArm), an.GetBoneTransform(HumanBodyBones.LeftLowerArm), an.GetBoneTransform(HumanBodyBones.LeftHand), bike.TransformPoint(gripL), elbow - right * 0.3f);
                CityLife.CityPlay.IK(an.GetBoneTransform(HumanBodyBones.RightUpperArm), an.GetBoneTransform(HumanBodyBones.RightLowerArm), an.GetBoneTransform(HumanBodyBones.RightHand), bike.TransformPoint(gripR), elbow + right * 0.3f);
            }
        }

        /// <summary>Each person down on the ground from the riders' seated pose: hips just over it, knees up, feet flat in
        /// front (B1984, build 3757: the picnic's mother and son stood on the blanket). Also used by the editor stills.</summary>
        void SitOnGround()
        {
            if (anims.Length == 0) Grab();
            foreach (var an in anims)
            {
                if (an == null || !an.isHuman) continue;
                var body = an.transform;
                Vector3 fwd = body.forward, up = Vector3.up, right = body.right;
                float ground = body.position.y;
                var hips = an.GetBoneTransform(HumanBodyBones.Hips);
                if (hips == null) continue;
                hips.position += up * (ground + 0.13f - hips.position.y) - fwd * 0.05f;
                var back = an.GetBoneTransform(HumanBodyBones.Spine);
                if (back != null) back.rotation = Quaternion.AngleAxis(-6f, right) * back.rotation;      // leaning back a little
                for (int i = 0; i < 2; i++)
                {
                    bool left = i == 0;
                    float side = left ? -1f : 1f;
                    Transform thigh = an.GetBoneTransform(left ? HumanBodyBones.LeftUpperLeg : HumanBodyBones.RightUpperLeg),
                        calf = an.GetBoneTransform(left ? HumanBodyBones.LeftLowerLeg : HumanBodyBones.RightLowerLeg),
                        foot = an.GetBoneTransform(left ? HumanBodyBones.LeftFoot : HumanBodyBones.RightFoot),
                        toes = an.GetBoneTransform(left ? HumanBodyBones.LeftToes : HumanBodyBones.RightToes);
                    if (thigh == null || calf == null || foot == null) continue;
                    float len = Vector3.Distance(thigh.position, calf.position) + Vector3.Distance(calf.position, foot.position);
                    Vector3 at = hips.position + fwd * (len * 0.68f) + right * (side * 0.13f);
                    at.y = ground + 0.08f;
                    CityLife.CityPlay.IK(thigh, calf, foot, at, up + fwd * 0.3f + right * (side * 0.25f));
                    if (toes != null)
                    {
                        Vector3 toe = toes.position - foot.position;
                        if (toe.sqrMagnitude > 1e-6f) foot.rotation = Quaternion.FromToRotation(toe, fwd) * foot.rotation;
                    }
                    // A hand resting on the knee.
                    Transform arm = an.GetBoneTransform(left ? HumanBodyBones.LeftUpperArm : HumanBodyBones.RightUpperArm),
                        fore = an.GetBoneTransform(left ? HumanBodyBones.LeftLowerArm : HumanBodyBones.RightLowerArm),
                        hand = an.GetBoneTransform(left ? HumanBodyBones.LeftHand : HumanBodyBones.RightHand);
                    if (arm != null && fore != null && hand != null)
                        CityLife.CityPlay.IK(arm, fore, hand, calf.position + up * 0.04f - fwd * 0.03f, -fwd * 0.4f - up * 0.5f + right * (side * 0.6f));
                }
            }
        }

        bool InView()
        {
            var cam = Camera.main;
            if (cam == null) return false;
            var vp = cam.WorldToViewportPoint(transform.position + Vector3.up);
            return vp.z > 0f && vp.x > -0.1f && vp.x < 1.1f && vp.y > -0.1f && vp.y < 1.1f;
        }
    }
}
