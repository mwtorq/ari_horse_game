using UnityEngine;

namespace People
{
    /// <summary>
    /// Idle-and-stroll behaviour for townsfolk, show hosts, farm owners, stablehands and background people.
    /// The person stands for a while, then walks to a random free spot within <see cref="radius"/> of home,
    /// turns, and stands again. Walking feeds the animator's Speed parameter (Idle/Walk states from PeopleBuilder).
    /// A person who is talking (animator bool "Talking"), or whose radius is 0, stays put.
    /// Far from the camera nothing is updated, so a town full of people costs little.
    /// </summary>
    public class PersonWander : MonoBehaviour
    {
        [Tooltip("Metres from the home spot this person strolls. 0 = stand still.")]
        public float radius = 4f;
        public float walkSpeed = 1.15f;
        [Tooltip("Ground speed of the walk clip on the skeleton it was recorded on (m/s), measured in Blender.")]
        public float strideSpeed = 0f;
        [Tooltip("Hip height of that skeleton (m). The walk speed is scaled by this person's hip height, so feet don't slide.")]
        public float strideHip = 0.91f;
        public Vector2 idleSeconds = new Vector2(4f, 12f);
        [Tooltip("Within this distance of the player the person stops, turns to them and says hello (talk gesture).")]
        public float greetDistance = 3.2f;
        [Tooltip("Within this distance the person's head follows the player (Animator look-at IK).")]
        public float lookDistance = 9f;
        [Tooltip("Ground speed of walk styles 1 and 2 (stroll, brisk) relative to style 0, measured on the clips.")]
        public float strollSpeed = 0.77f, briskSpeed = 1.07f;
        [Tooltip("Weight of the arms-only calm layer while talking: lower = bigger gestures.")]
        public float calmArms = 0.45f;
        [Tooltip("No updates beyond this distance from the main camera.")]
        public float activeDistance = 120f;

        Vector3 home, target;
        float wait, yawHome;
        bool walking, hasTalking;
        float moveSpeed;
        bool engaged, greetTalking;
        float greetUntil, nextGreet, lookWeight, lift;
        bool hasVars; float nextIdle, nextTalk, calm;
        static readonly int IdleVarId = Animator.StringToHash("IdleVar"), WalkVarId = Animator.StringToHash("WalkVar"),
            TalkVarId = Animator.StringToHash("TalkVar"), TalkOffsetId = Animator.StringToHash("TalkOffset");
        Vector3 player;
        Animator anim;
        static readonly int SpeedId = Animator.StringToHash("Speed");
        static readonly int TalkingId = Animator.StringToHash("Talking");
        static readonly RaycastHit[] Hits = new RaycastHit[8];

        void Start()
        {
            anim = GetComponent<Animator>();
            if (anim != null && anim.runtimeAnimatorController != null)
                foreach (var p in anim.parameters)
                {
                    if (p.nameHash == TalkingId) hasTalking = true;
                    if (p.nameHash == WalkVarId) hasVars = true;
                }
            // Match ground speed to the stride: a Humanoid walk scales with the person's hip height.
            if (strideSpeed > 0f && anim != null && anim.isHuman)
            {
                var hips = anim.GetBoneTransform(HumanBodyBones.Hips);
                float hip = hips != null ? (hips.position.y - transform.position.y) : 0f;
                if (hip > 0.3f) walkSpeed = strideSpeed * hip / strideHip;
            }
            // Each person has their own walk: mostly the usual one, some stroll, a few walk briskly (B303).
            if (hasVars)
            {
                float r = Random.value;
                int style = r < 0.5f ? 0 : r < 0.8f ? 1 : 2;
                anim.SetInteger(WalkVarId, style);
                walkSpeed *= style == 1 ? strollSpeed : style == 2 ? briskSpeed : 1f;
                anim.SetInteger(IdleVarId, Random.Range(0, 2));
                anim.SetFloat(TalkOffsetId, Random.value);
                nextIdle = Time.time + Random.Range(3f, 12f);
            }
            home = transform.position;
            yawHome = transform.eulerAngles.y;
            // Different people should not all start walking on the same frame.
            wait = Random.Range(0.5f, idleSeconds.y);
        }

        /// <summary>Move the home spot (e.g. after placing the person by script).</summary>
        public void SetHome(Vector3 p, float yaw)
        {
            home = p;
            yawHome = yaw;
            transform.SetPositionAndRotation(p, Quaternion.Euler(0f, yaw, 0f));
            walking = false; moveSpeed = 0f;
        }

        bool Talking() => hasTalking && anim.GetBool(TalkingId);

        void Update()
        {
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude > activeDistance * activeDistance) return;
            Vary();
            if (cam != null && Greet(cam.transform.position)) return;
            if (radius <= 0.05f || Talking())
            {
                SetSpeed(0f);
                return;
            }

            if (!walking)
            {
                SetSpeed(0f);
                wait -= Time.deltaTime;
                if (wait > 0f) return;
                if (PickTarget(out target)) walking = true;
                else wait = 2f;
                return;
            }

            var to = target - transform.position;
            to.y = 0f;
            float dist = to.magnitude;
            if (dist < 0.25f)
            {
                walking = false; moveSpeed = 0f;
                wait = Random.Range(idleSeconds.x, idleSeconds.y);
                // Back home, face the way the person was placed (at the shop counter, the arena, the yard).
                if ((home - transform.position).sqrMagnitude < 1f) transform.rotation = Quaternion.Euler(0f, yawHome, 0f);
                return;
            }

            var dir = to / dist;
            var want = Quaternion.LookRotation(dir, Vector3.up);
            transform.rotation = Quaternion.RotateTowards(transform.rotation, want, 110f * Time.deltaTime);
            // Only walk once roughly facing the way; a person turns before stepping off.
            float facing = Vector3.Dot(transform.forward, dir);
            float speed = facing > 0.7f ? walkSpeed : 0f;
            // Ease in and out with the animator's Idle-Walk blend, so the first and last steps don't skate.
            moveSpeed = Mathf.MoveTowards(moveSpeed, speed, walkSpeed * 4f * Time.deltaTime);
            speed = moveSpeed;
            var next = transform.position + transform.forward * speed * Time.deltaTime;
            if (speed > 0f && Blocked(transform.position, transform.forward, 0.5f))
            {
                walking = false; moveSpeed = 0f;
                wait = Random.Range(1f, 3f);
                SetSpeed(0f);
                return;
            }
            if (Ground(next, out float y)) next.y = y;
            transform.position = next;
            SetSpeed(facing > 0.7f ? walkSpeed : 0f);
        }

        /// <summary>Small changes that keep a crowd from looking like copies (B303): a standing person shifts between
        /// idles now and then (looking around only briefly), a person in a conversation alternates talking and
        /// listening, and talk gestures are toned down by the arms-only Calm layer.</summary>
        void Vary()
        {
            if (!hasVars) return;
            bool talking = Talking();
            if (talking)
            {
                if (Time.time > nextTalk)
                {
                    bool speak = anim.GetInteger(TalkVarId) == 1 ? Random.value < 0.7f : Random.value < 0.35f;
                    anim.SetInteger(TalkVarId, speak ? 0 : 1);
                    nextTalk = Time.time + (speak ? Random.Range(3f, 8f) : Random.Range(2.5f, 6f));
                }
            }
            else if (Time.time > nextIdle && !walking)
            {
                float r = Random.value;
                int v = r < 0.5f ? 0 : r < 0.82f ? 1 : 2;
                anim.SetInteger(IdleVarId, v);
                nextIdle = Time.time + (v == 2 ? 4.4f : Random.Range(6f, 15f));   // the look-around clip is 4.5 s
            }
            calm = Mathf.MoveTowards(calm, talking ? calmArms : 0f, Time.deltaTime * 1.5f);
            if (anim.layerCount > 1) anim.SetLayerWeight(1, calm);
        }

        /// <summary>Stop, turn to the player and say hello when they come close. True while engaged.</summary>
        bool Greet(Vector3 camPos)
        {
            player = camPos;
            var to = camPos - transform.position; to.y = 0f;
            float d = to.magnitude;
            if (greetTalking && Time.time > greetUntil) { anim.SetBool(TalkingId, false); greetTalking = false; }
            if (!engaged && d > greetDistance) return false;
            if (engaged && d > greetDistance + 1.2f)
            {
                engaged = false;
                wait = Random.Range(1f, 3f);
                return false;
            }
            bool busyTalking = Talking() && !greetTalking;   // already chatting with a neighbour: just look over
            if (!engaged)
            {
                engaged = true;
                walking = false; moveSpeed = 0f;
                if (hasTalking && !busyTalking && Time.time > nextGreet)
                {
                    anim.SetBool(TalkingId, true);
                    if (hasVars) { anim.SetInteger(TalkVarId, 0); anim.SetFloat(TalkOffsetId, Random.value); nextTalk = Time.time + 10f; }
                    greetTalking = true;
                    greetUntil = Time.time + Random.Range(2f, 3.2f);
                    nextGreet = Time.time + 25f;
                }
            }
            SetSpeed(0f);
            if (!busyTalking && d > 0.3f)
                transform.rotation = Quaternion.RotateTowards(transform.rotation, Quaternion.LookRotation(to / d, Vector3.up), 110f * Time.deltaTime);
            return true;
        }

        void OnAnimatorIK(int layer)
        {
            if (anim == null || !anim.isHuman) return;
            KeepFeetOnGround();
            var to = player - transform.position;
            float d = to.magnitude;
            bool look = player != Vector3.zero && d < lookDistance && Vector3.Dot(transform.forward, to.normalized) > 0.15f;
            lookWeight = Mathf.MoveTowards(lookWeight, look ? 1f : 0f, Time.deltaTime * 1.5f);
            if (lookWeight <= 0.001f) return;
            anim.SetLookAtWeight(lookWeight, 0.15f, 0.8f, 0f, 0.6f);
            anim.SetLookAtPosition(player);
        }

        /// <summary>Ground lift (B300). The shared clips were recorded on other bodies; on some people (Frank) the
        /// lower foot dips a few centimetres into the ground during the walk. Lift the body and both foot goals so the
        /// lower sole never goes below this person's ground (the root, which stands on the terrain). At most 12 cm.</summary>
        void KeepFeetOnGround()
        {
            var l = anim.GetIKPosition(AvatarIKGoal.LeftFoot);
            var r = anim.GetIKPosition(AvatarIKGoal.RightFoot);
            float sole = Mathf.Min(l.y - anim.leftFeetBottomHeight, r.y - anim.rightFeetBottomHeight);
            float need = Mathf.Clamp(transform.position.y - sole, 0f, 0.12f);
            lift = Mathf.MoveTowards(lift, need, Time.deltaTime * 0.6f);
            if (lift < 0.0005f) return;
            var up = Vector3.up * lift;
            anim.bodyPosition += up;
            anim.SetIKPositionWeight(AvatarIKGoal.LeftFoot, 1f);
            anim.SetIKPositionWeight(AvatarIKGoal.RightFoot, 1f);
            anim.SetIKRotationWeight(AvatarIKGoal.LeftFoot, 1f);
            anim.SetIKRotationWeight(AvatarIKGoal.RightFoot, 1f);
            anim.SetIKRotation(AvatarIKGoal.LeftFoot, anim.GetIKRotation(AvatarIKGoal.LeftFoot));
            anim.SetIKRotation(AvatarIKGoal.RightFoot, anim.GetIKRotation(AvatarIKGoal.RightFoot));
            anim.SetIKPosition(AvatarIKGoal.LeftFoot, l + up);
            anim.SetIKPosition(AvatarIKGoal.RightFoot, r + up);
        }

        void SetSpeed(float s)
        {
            if (anim != null && anim.runtimeAnimatorController != null) anim.SetFloat(SpeedId, s, 0.15f, Time.deltaTime);
        }

        bool PickTarget(out Vector3 p)
        {
            // Every few strolls, head back to the home spot.
            if (Random.value < 0.35f && (home - transform.position).sqrMagnitude > 1f)
            {
                p = home;
                return true;
            }
            for (int i = 0; i < 6; i++)
            {
                var c = Random.insideUnitCircle * radius;
                var q = home + new Vector3(c.x, 0f, c.y);
                var d = q - transform.position;
                d.y = 0f;
                if (d.magnitude < 1f) continue;
                if (!Ground(q, out float y)) continue;
                if (Mathf.Abs(y - home.y) > 1.2f) continue;   // no wandering up banks or down into ditches
                q.y = y;
                if (Blocked(transform.position, d.normalized, d.magnitude)) continue;
                p = q;
                return true;
            }
            p = home;
            return false;
        }

        bool Mine(Collider c) => c != null && c.transform.IsChildOf(transform);

        bool Blocked(Vector3 from, Vector3 dir, float dist)
        {
            int n = Physics.SphereCastNonAlloc(from + Vector3.up * 0.9f, 0.3f, dir, Hits, dist, ~0, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++)
            {
                var c = Hits[i].collider;
                if (Mine(c) || c is TerrainCollider) continue;
                return true;
            }
            return false;
        }

        bool Ground(Vector3 at, out float y)
        {
            y = at.y;
            int n = Physics.RaycastNonAlloc(at + Vector3.up * 3f, Vector3.down, Hits, 8f, ~0, QueryTriggerInteraction.Ignore);
            float best = float.NegativeInfinity;
            for (int i = 0; i < n; i++)
            {
                if (Mine(Hits[i].collider)) continue;
                if (Hits[i].point.y > best) best = Hits[i].point.y;
            }
            if (float.IsNegativeInfinity(best)) return false;
            y = best;
            return true;
        }
    }
}
