using UnityEngine;

namespace Jobs
{
    /// <summary>One job actor: stands (turning to face you when you come near), follows you, walks to a spot, or rides
    /// a bicycle up and down a path. Moves its own transform on the ground (JobHorses.Ground); the people's Animator
    /// plays Idle or Walk from its Speed, and the cyclist sits in the riders' RideSit pose (Riding).</summary>
    public class JobActor : MonoBehaviour
    {
        [Tooltip("Turns to face the player who comes within 10 m while standing (people, not things).")]
        public bool facePlayer = true;
        [Tooltip("Sits in the riders' RideSit pose (the cyclist).")]
        public bool riding;
        public Transform[] wheels = new Transform[0];
        public float wheelRadius = 0.34f;
        [Tooltip("The cyclist's crank (turns with the wheels), its pedals and the handlebar grips, in the bike's own space.")]
        public Transform crank, bike;
        public Vector3 pedalL, pedalR, gripL, gripR;
        [Tooltip("Walk clip ground speed at Animator speed 1, m/s.")]
        public float stride = 1.15f;

        enum Mode { Stand, Follow, Walk, Ride }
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
            gameObject.SetActive(true);
            Move(0f);
        }

        public void Hide() { target = null; mode = Mode.Stand; gameObject.SetActive(false); }

        /// <summary>Keeps about gap meters behind t, walking or running to catch up.</summary>
        public void Follow(Transform t, float gapMeters = 2.4f) { target = t; gap = gapMeters; mode = Mode.Follow; }

        /// <summary>Walks to a spot at v m/s, then stands.</summary>
        public void WalkTo(Vector3 p, float v) { goal = p; speed = v; mode = Mode.Walk; target = null; }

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
            switch (mode)
            {
                case Mode.Stand:
                    Move(0f);
                    if (!facePlayer || Camera.main == null) break;
                    var cam = CityJobs.Instance != null ? CityJobs.Instance.transform : null;
                    if (cam == null) break;
                    var d = Flat(cam.position - transform.position);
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
                    if (dist < 0.3f) { mode = Mode.Stand; Move(0f); break; }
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

        void LateUpdate() { if (riding) ApplyPose(); }

        /// <summary>The cyclist's feet on the pedals and hands on the grips, over the riders' seated pose (two-bone IK
        /// on the Humanoid bones, as CityLife.CityPlay seats the playground's children). Also used by the editor stills.</summary>
        public void ApplyPose()
        {
            if (crank == null || bike == null) return;
            if (anims.Length == 0) Grab();
            foreach (var an in anims)
            {
                if (an == null || !an.isHuman) continue;
                var fwd = bike.forward; var up = bike.up;
                Vector3 pl = crank.TransformPoint(pedalL) + up * 0.08f, pr = crank.TransformPoint(pedalR) + up * 0.08f;
                CityLife.CityPlay.IK(an.GetBoneTransform(HumanBodyBones.LeftUpperLeg), an.GetBoneTransform(HumanBodyBones.LeftLowerLeg), an.GetBoneTransform(HumanBodyBones.LeftFoot), pl, fwd);
                CityLife.CityPlay.IK(an.GetBoneTransform(HumanBodyBones.RightUpperLeg), an.GetBoneTransform(HumanBodyBones.RightLowerLeg), an.GetBoneTransform(HumanBodyBones.RightFoot), pr, fwd);
                Vector3 elbow = -fwd * 0.6f - up * 0.4f;
                CityLife.CityPlay.IK(an.GetBoneTransform(HumanBodyBones.LeftUpperArm), an.GetBoneTransform(HumanBodyBones.LeftLowerArm), an.GetBoneTransform(HumanBodyBones.LeftHand), bike.TransformPoint(gripL), elbow - bike.right * 0.3f);
                CityLife.CityPlay.IK(an.GetBoneTransform(HumanBodyBones.RightUpperArm), an.GetBoneTransform(HumanBodyBones.RightLowerArm), an.GetBoneTransform(HumanBodyBones.RightHand), bike.TransformPoint(gripR), elbow + bike.right * 0.3f);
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
