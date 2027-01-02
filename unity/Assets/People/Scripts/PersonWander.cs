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
        [Tooltip("Meters from the home spot this person strolls. 0 = stand still.")]
        public float radius = 4f;
        [Tooltip("Sidewalk walker: half-length (m) of a straight lane along the home facing that this person paces up and down, instead of a circle (0 = off).")]
        public float lane = 0f;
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
        public float calmArms = 0.8f;
        [Tooltip("Game hours this person is out (from, to). Negative = pick from the role at start (B306).")]
        public Vector2 hours = new Vector2(-1f, -1f);
        [Tooltip("No updates beyond this distance from the main camera.")]
        public float activeDistance = 120f;

        Vector3 home, target;
        float wait, yawHome, faceYaw, nextShift; bool turning;
        bool walking, hasTalking;
        bool turnFirst;   // turn on the spot to face the target before the next step
        float moveSpeed;
        bool engaged, greetTalking;
        float greetUntil, nextGreet, lookWeight, lift;
        bool hasVars; float nextIdle, nextTalk, calm;
        // Daily hours (B306): out of hours a person walks off and is hidden once out of view, and comes back the
        // same way. Shopkeepers, hosts and owners keep working hours; children go home first.
        bool hidden, leaving, outNow = true;
        // Neighbours chatting (B576): two people standing near each other turn to each other and take turns talking.
        static readonly System.Collections.Generic.List<PersonWander> All = new System.Collections.Generic.List<PersonWander>();
        PersonWander partner;
        bool chatLead;
        float chatUntil, nextChat, nextTurn;
        // Glances (B644): someone nearby to look at for a few seconds, and where the head is looking now.
        PersonWander glanceAt; float glanceUntil, nextGlance; Vector3 lookAt, glancePoint;
        [Tooltip("Two people standing this close (m) may stop for a chat.")]
        public float chatDistance = 2.6f;
        float nextClock, baseFrom, baseTo; int seed;
        // Shopkeepers keep their door's exact hours; show hosts keep the show grounds' hours, and stay from an hour
        // before a championship or grand final opens (B1301).
        bool exactHours, showHost;
        Renderer[] rends; Collider[] cols;
        static System.Func<float> clockHour; static System.Func<int> clockDay; static bool clockLooked;
        static readonly System.Collections.Generic.Dictionary<string, PersonWander> byName = new System.Collections.Generic.Dictionary<string, PersonWander>();

        /// <summary>False only while the named person (PersonInfo.displayName) is really gone: hidden away off duty, or
        /// not yet back. Someone still standing or walking in view counts as around even after their hours, so the
        /// game never calls a person away while they are visibly there (B1260). True for anyone unknown.</summary>
        public static bool IsAround(string displayName) =>
            string.IsNullOrEmpty(displayName) || !byName.TryGetValue(displayName, out var p) || p == null || !p.hidden;
        /// <summary>True while this person is not there to talk to: hidden away off duty (B1938).</summary>
        public bool Away => hidden;
        /// <summary>For someone who stays at their place, such as a clerk behind a counter: the way they were placed to face.</summary>
        public bool Facing(out Vector3 front)
        {
            front = Quaternion.Euler(0f, yawHome, 0f) * Vector3.forward;
            return radius <= 0.05f;
        }
        /// <summary>This person's hours today (from, to), in game hours.</summary>
        public Vector2 Hours => new Vector2(baseFrom, baseTo);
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
            // Natural standing (B643): nobody moves in step with their neighbour. Each person starts their idle at
            // their own point in the clip and moves a little quicker or slower overall (feet still match the
            // ground: the walk step comes from the clip's own root motion).
            if (anim != null && anim.runtimeAnimatorController != null)
            {
                anim.speed = Random.Range(0.9f, 1.1f);
                var st = anim.GetCurrentAnimatorStateInfo(0);
                anim.Play(st.fullPathHash, 0, Random.value);
            }
            home = transform.position;
            yawHome = transform.eulerAngles.y;
            if (lane > 0.05f) idleSeconds = new Vector2(1.5f, 6f);   // walkers stop briefly, then walk on
            rends = GetComponentsInChildren<Renderer>(true);
            cols = GetComponentsInChildren<Collider>(true);
            var info = GetComponent<PersonInfo>();
            if (info != null && !string.IsNullOrEmpty(info.displayName)) byName[info.displayName] = this;
            seed = (name + Mathf.RoundToInt(home.x) + "," + Mathf.RoundToInt(home.z)).GetHashCode();
            PickHours(info != null ? info.role : "", name.Contains("Child"));
            // Shopkeepers keep their shop's hours to the minute (B1070, B1900; user, Dec 29, 2026: "People still standing at
            // counter of shops when closed"), so a closed door (Economy.ClosedDoors) never has its keeper inside, and the
            // other way round.
            if (info != null && Economy.ShopHours.IsShopOwner(info.displayName) && hours.x < 0f)
            {
                Economy.ShopHours.For(info.displayName, out float open, out float close);
                baseFrom = open; baseTo = close;
                exactHours = true;
            }
            // Clerks behind the city landmarks' counters (B1418) keep the landmark's hours to the minute, set by CastPlacer.
            if (info != null && info.role == "clerk") exactHours = true;
            showHost = info != null && info.role != null && info.role.EndsWith(" host");
            // Show hosts keep the show grounds' hours (8 AM to 8 PM, RanchQuests.ShowOpen/ShowClose): in by 7:50 and
            // out after 8:10 every day, so a show is never open with its host gone home (B1302).
            if (showHost && hours.x < 0f) { baseFrom = Ranch.RanchQuests.ShowOpen - 0.5f; baseTo = Ranch.RanchQuests.ShowClose + 0.5f; }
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

        void OnEnable() { if (!All.Contains(this)) All.Add(this); nextChat = Time.time + Random.Range(4f, 30f); }
        void OnDisable() { All.Remove(this); if (partner != null) EndChat(); }

        bool FreeToChat() =>
            isActiveAndEnabled && hasTalking && hasVars && partner == null && !walking && !leaving && !hidden && !greetTalking && !engaged && !Talking();

        /// <summary>Chat with a neighbour: true while chatting (the person stands, faces them and talks or listens).</summary>
        bool Chat()
        {
            if (partner != null)
            {
                bool over = partner.partner != this || !partner.isActiveAndEnabled || partner.leaving || partner.hidden || leaving || hidden || Time.time > chatUntil;
                if (over) { EndChat(); return false; }
                var to = partner.transform.position - transform.position; to.y = 0f;
                if (to.sqrMagnitude > 0.01f)
                    transform.rotation = Quaternion.RotateTowards(transform.rotation, Quaternion.LookRotation(to.normalized, Vector3.up), 110f * Dt);
                SetSpeed(0f);
                if (chatLead && Time.time > nextTurn)
                {
                    // One speaks, the other listens; the turn passes now and then (mostly short turns, B307).
                    bool meSpeak = anim.GetInteger(TalkVarId) == 1;
                    anim.SetInteger(TalkVarId, meSpeak ? 0 : 1);
                    partner.anim.SetInteger(TalkVarId, meSpeak ? 1 : 0);
                    nextTurn = Time.time + Random.Range(2.5f, 6f);
                }
                return true;
            }
            if (Time.time < nextChat || !FreeToChat()) return false;
            nextChat = Time.time + Random.Range(4f, 9f);
            PersonWander best = null;
            float bestD = chatDistance * chatDistance;
            foreach (var o in All)
            {
                if (o == this || o == null || !o.FreeToChat() || Time.time < o.nextChat - 3f) continue;
                float d = (o.transform.position - transform.position).sqrMagnitude;
                if (d < bestD && d > 0.5f) { bestD = d; best = o; }
            }
            if (best == null) return false;
            float until = Time.time + Random.Range(12f, 35f);
            foreach (var (a, b, lead) in new[] { (this, best, true), (best, this, false) })
            {
                a.partner = b; a.chatLead = lead; a.chatUntil = until;
                a.anim.SetBool(TalkingId, true);
                a.anim.SetInteger(TalkVarId, lead ? 0 : 1);
                a.anim.SetFloat(TalkOffsetId, Random.value);
            }
            nextTurn = Time.time + Random.Range(2f, 4.5f);
            return true;
        }

        void EndChat()
        {
            var p = partner;
            partner = null;
            if (anim != null && hasTalking && !greetTalking) anim.SetBool(TalkingId, false);
            nextChat = Time.time + Random.Range(25f, 90f);
            wait = Random.Range(1f, 4f);
            if (p != null && p.partner == this) p.EndChat();
        }

        void Update() { long t0 = DeviceFit.ScriptClock.Start(); try { TimedUpdate(); } finally { DeviceFit.ScriptClock.Stop(DeviceFit.ScriptClock.People, t0); } }      // B2042
        // Townsfolk farther than 40 m from the camera think on one picture in three, each on its own picture so the work
        // is spread out, with the time since their last turn to think (B2042). Between turns a walker keeps walking the
        // way it was heading, a step a picture as before, so it never moves in jumps. Off screen their animators stop
        // altogether (the walk then uses the scripted step, as it always did for a culled animator); an animator that
        // something else set to always animate (a performer on stage) is left as it is.
        const float ThinkFar = 40f;
        float Dt, skipped;
        bool farNow, farCulled, coasting;
        AnimatorCullingMode nearMode = AnimatorCullingMode.CullUpdateTransforms;

        void TimedUpdate()
        {
            var cam = Camera.main;
            farNow = cam != null && (cam.transform.position - transform.position).sqrMagnitude > ThinkFar * ThinkFar;
            if (anim != null && farNow != farCulled)
            {
                farCulled = farNow;
                if (farNow)
                {
                    nearMode = anim.cullingMode;
                    if (nearMode != AnimatorCullingMode.AlwaysAnimate) anim.cullingMode = AnimatorCullingMode.CullCompletely;
                }
                else if (anim.cullingMode == AnimatorCullingMode.CullCompletely) anim.cullingMode = nearMode;
            }
            if (farNow && ((Time.frameCount + (seed & 0xffff)) % 3) != 0)
            {
                skipped += Time.deltaTime;
                if (coasting) Coast();
                return;
            }
            Dt = Time.deltaTime + skipped; skipped = 0f;
            coasting = false;
            ThinkNow(cam);
        }

        /// <summary>A far walker's step on a picture between its turns to think: on along the way it faces at the speed
        /// it had, over the ground, until something is in the way or it is nearly there.</summary>
        void Coast()
        {
            var to = target - transform.position; to.y = 0f;
            if (to.sqrMagnitude < 0.3f * 0.3f) { coasting = false; return; }
            float step = RootStep(moveSpeed * Time.deltaTime);
            if (step <= 0f) return;
            if (BlockedAhead()) { coasting = false; return; }
            var next = transform.position + transform.forward * step;
            if (GroundNear(next, out float y)) next.y = y;
            transform.position = next;
        }

        void ThinkNow(Camera cam)
        {
            if (Schedule(cam)) return;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude > activeDistance * activeDistance) return;
            Vary();
            Glance();
            if (!leaving && cam != null && Greet(Ranch.RanchPlayer.HeadOr(cam.transform.position))) return;
            if (Chat()) return;
            if (radius <= 0.05f || Talking())
            {
                SetSpeed(0f); turning = false;
                return;
            }

            if (!walking)
            {
                SetSpeed(0f);
                Shift();
                wait -= Dt;
                if (wait > 0f) return;
                turning = false;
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
                // Turned to over a second or so, not snapped.
                if ((home - transform.position).sqrMagnitude < 1f) { faceYaw = yawHome; turning = true; }
                nextShift = Time.time + Random.Range(6f, 16f);
                return;
            }

            var dir = to / dist;
            var want = Quaternion.LookRotation(dir, Vector3.up);
            float facing = Vector3.Dot(transform.forward, dir);
            // People walk in gentle curves: with the target ahead (within about 75 degrees) they keep walking and
            // bend the path; only a target behind them, or one close by, makes them stop and turn first (B574).
            bool far = dist > 1.6f;
            bool go = facing > (turnFirst ? 0.95f : far ? 0.25f : 0.7f);
            if (go) turnFirst = false;
            float turnRate = moveSpeed > 0.2f ? 80f : 95f;
            transform.rotation = Quaternion.RotateTowards(transform.rotation, want, turnRate * Dt);
            float speed = go ? walkSpeed : 0f;
            // Ease in and out with the animator's Idle-Walk blend, so the first and last steps don't skate.
            moveSpeed = Mathf.MoveTowards(moveSpeed, speed, walkSpeed * 4f * Dt);
            // Step length comes from the walk clip itself when the animator gives it (root motion), so the body
            // moves exactly as far as the feet do, including through the idle/walk cross-fades (B574).
            float step = RootStep(moveSpeed * Time.deltaTime);      // a picture's worth: the pictures between turns to think have had theirs (Coast)
            if (!go && moveSpeed <= 0f) step = 0f;
            var next = transform.position + transform.forward * step;
            if (step > 0f && BlockedAhead())
            {
                // In a tight place (the barn aisle) the curve toward the target can point at a wall or a horse while
                // the straight way is clear. Then turn on the spot and walk straight, instead of stopping, picking
                // again and starting over and over, which left the legs half way between standing and walking (B1971).
                if (!turnFirst && facing < 0.95f && !Blocked(transform.position, dir, Mathf.Min(dist, 0.5f)))
                {
                    turnFirst = true; moveSpeed = 0f;
                    aheadAt = 0f;                 // look again once turned: the way ahead will be another one
                    SetSpeed(0f);
                    return;
                }
                turnFirst = false;
                walking = false; moveSpeed = 0f;
                wait = Random.Range(1f, 3f);
                SetSpeed(0f);
                return;
            }
            if (GroundNear(next, out float y)) next.y = y;
            transform.position = next;
            coasting = go && step > 0f;
            SetSpeed(go ? walkSpeed : 0f);
        }

        // Root motion of the last animator step, projected on the facing (B574). The clips keep their forward travel
        // (PeopleImportRules: lockRootPositionXZ off for walks), so this is the distance the feet actually covered.
        float rootForward, rootSpeed; float rootAt = -10f;

        void OnAnimatorMove()
        {
            if (anim == null) return;
            var d = anim.deltaPosition;
            rootForward = Mathf.Max(0f, Vector3.Dot(d, transform.forward));
            if (rootForward > 1e-5f) rootAt = Time.time;
            // Learn this person's real walk speed from the clip, for frames when the animator is culled off screen.
            if (walking && moveSpeed >= walkSpeed * 0.99f && Time.deltaTime > 0f)
                rootSpeed = rootSpeed <= 0f ? rootForward / Time.deltaTime : Mathf.Lerp(rootSpeed, rootForward / Time.deltaTime, 0.05f);
            // Rotation and height stay with PersonWander and the ground probe.
        }

        /// <summary>The forward step for this frame: the walk clip's own root travel while the animator is producing
        /// it, else the scripted step (animator culled off screen, or a clip without root motion).</summary>
        float RootStep(float scripted)
        {
            if (anim == null || !anim.isHuman || Time.time - rootAt > 0.5f)
                return rootSpeed > 0.3f && walkSpeed > 0f ? scripted * Mathf.Clamp(rootSpeed / walkSpeed, 0.6f, 1.2f) : scripted;
            // Sane bounds: never more than a brisk stride's worth, never runaway on a hitch frame.
            return Mathf.Min(rootForward, walkSpeed * 1.5f * Time.deltaTime);
        }

        static float Rand01(int a, int b)
        {
            unchecked
            {
                uint h = (uint)(a * 73856093) ^ (uint)(b * 19349663);
                h ^= h >> 13; h *= 0x5bd1e995; h ^= h >> 15;
                return (h & 0xFFFF) / 65535f;
            }
        }

        void PickHours(string role, bool child)
        {
            if (hours.x >= 0f && hours.y >= 0f) { baseFrom = hours.x; baseTo = hours.y; return; }
            var h = HoursFor(role, child, seed); baseFrom = h.x; baseTo = h.y;
        }

        /// <summary>The hours (from, to) a person of this role keeps; seed picks where in the range they fall.</summary>
        public static Vector2 HoursFor(string role, bool child, int seed)
        {
            float a = Rand01(seed, 1), b = Rand01(seed, 2);
            role = role ?? "";
            if (child) return new Vector2(8.5f + a, 16.5f + b * 1.5f);
            // Passers-by: out from 7 to 9:30, home between 4:30 PM and 9:30 PM (most by 7), so the streets thin out
            // through the evening and are empty by 10 PM.
            if (role == "background") return new Vector2(7f + a * 2.5f, 16.5f + b * b * 5f);
            if (role == "stablehand") return new Vector2(6.5f + a * 0.5f, 18f + b * 0.5f);
            return new Vector2(7.5f + a * 0.5f, 18.5f + b * 0.5f);               // shopkeepers, hosts, farm owners
        }

        static void FindClock()
        {
            clockLooked = true;
            foreach (var asm in System.AppDomain.CurrentDomain.GetAssemblies())
            {
                var t = asm.GetType("Ranch.RanchClock");
                if (t == null) continue;
                var inst = t.GetProperty("Instance"); var fh = t.GetField("hour"); var fd = t.GetField("day");
                if (inst == null || fh == null || fd == null) return;
                clockHour = () => { var c = inst.GetValue(null); return c != null ? (float)fh.GetValue(c) : 10f; };
                clockDay = () => { var c = inst.GetValue(null); return c != null ? (int)fd.GetValue(c) : 1; };
                return;
            }
        }

        /// <summary>True when a championship or grand final is held on this game day, with its opening hours.</summary>
        static bool ChampionshipDay(int day, out float from, out float to)
        {
            from = to = 0f;
            try
            {
                var e = Ranch.RanchChampionship.Current();
                if (e.day != day) e = Ranch.RanchChampionship.Previous();
                if (e.index < 0 || e.day != day) return false;
                from = e.hour; to = e.hour + Ranch.RanchChampionship.OpenHours;
                return true;
            }
            catch (System.Exception) { return false; }
        }

        bool Seen(Camera cam)
        {
            if (cam == null) return false;
            var to = transform.position - cam.transform.position;
            float d = to.magnitude;
            if (d > 45f) return false;
            return d < 4f || Vector3.Dot(cam.transform.forward, to / d) > 0.1f;
        }

        /// <summary>This close to the counter (m) you are in the shop with its keeper; the porch and the windows are farther off.</summary>
        const float InShop = 4.2f;

        /// <summary>True when this frame needs nothing more (hidden, or waiting at a counter to slip away).</summary>
        bool Schedule(Camera cam)
        {
            if (Time.time >= nextClock)
            {
                nextClock = Time.time + 1f + Rand01(seed, 3) * 0.5f;
                if (!clockLooked) FindClock();
                if (clockHour != null)
                {
                    float h = Mathf.Repeat(clockHour(), 24f);
                    int d = clockDay();
                    // a little different each day: up to 20 minutes either way (none for shopkeepers, whose door
                    // opens and shuts on the hour)
                    float jit = exactHours ? 0f : 0.7f;
                    float from = baseFrom + (Rand01(seed, d * 7 + 4) - 0.5f) * jit, to = baseTo + (Rand01(seed, d * 7 + 5) - 0.5f) * jit;
                    if (showHost && ChampionshipDay(d, out float cFrom, out float cTo))
                    {
                        from = Mathf.Min(from, cFrom - 1f);
                        to = Mathf.Max(to, Mathf.Max(cTo + 0.5f, 20.25f));    // the show grounds close at 8 PM
                    }
                    outNow = h >= from && h < to;
                }
            }
            // Behind a counter, with the shop shut, being looked at from the street must not keep anyone standing there (B1900):
            // only a customer still in the shop does, until they look away. The same way round at opening time.
            bool counter = exactHours && (cam == null || (Ranch.RanchPlayer.HeadOr(cam.transform.position) - home).sqrMagnitude > InShop * InShop);
            if (outNow)
            {
                if (hidden) { if (!counter && Seen(cam)) return true; Show(); }
                leaving = false;
                return false;
            }
            if (hidden) return true;
            if (counter || !Seen(cam)) { Hide(); return true; }
            // Off duty in view: finish the sentence and head off, away from the player.
            if (!leaving)
            {
                leaving = true;
                if (hasTalking) anim.SetBool(TalkingId, false);
                greetTalking = false; engaged = false; walking = false;
            }
            if (radius <= 0.05f) { SetSpeed(0f); return true; }     // behind a counter: slips out once unseen
            if (!walking && cam != null)
            {
                var away = transform.position - cam.transform.position; away.y = 0f;
                if (away.sqrMagnitude < 0.01f) away = transform.forward;
                away = Quaternion.Euler(0f, (Random.value - 0.5f) * 80f, 0f) * away.normalized;
                target = transform.position + away * 25f;
                walking = true; wait = 0f;
            }
            return false;
        }

        void Hide()
        {
            hidden = true; leaving = false; walking = false; moveSpeed = 0f;
            foreach (var r in rends) if (r != null) r.enabled = false;
            foreach (var c in cols) if (c != null) c.enabled = false;
            if (anim != null) anim.enabled = false;
        }

        void Show()
        {
            hidden = false;
            transform.SetPositionAndRotation(home, Quaternion.Euler(0f, yawHome, 0f));
            foreach (var r in rends) if (r != null) r.enabled = true;
            foreach (var c in cols) if (c != null) c.enabled = true;
            if (anim != null) anim.enabled = true;
            wait = Random.Range(1f, idleSeconds.y);
        }

        /// <summary>Small changes that keep a crowd from looking like copies (B303): a standing person shifts between
        /// idles now and then (looking around only briefly), a person in a conversation alternates talking and
        /// listening, and talk gestures are toned down by the arms-only Calm layer.</summary>
        void Vary()
        {
            if (!hasVars) return;
            bool talking = Talking();
            if (talking && partner == null)
            {
                if (Time.time > nextTalk)
                {
                    // Mostly listening, short turns at talking (B307: gestures toned right down).
                    bool speak = anim.GetInteger(TalkVarId) == 1 ? Random.value < 0.45f : Random.value < 0.2f;
                    anim.SetInteger(TalkVarId, speak ? 0 : 1);
                    nextTalk = Time.time + (speak ? Random.Range(2f, 4.5f) : Random.Range(4f, 9f));
                }
            }
            else if (Time.time > nextIdle && !walking)
            {
                float r = Random.value;
                int v = r < 0.5f ? 0 : r < 0.82f ? 1 : 2;
                anim.SetInteger(IdleVarId, v);
                nextIdle = Time.time + (v == 2 ? 4.4f / Mathf.Max(0.5f, anim.speed) : Random.Range(6f, 15f));   // the look-around clip is 4.5 s
            }
            float was = calm;
            calm = Mathf.MoveTowards(calm, talking ? calmArms : 0f, Dt * 1.5f);
            if (calm != was && anim.layerCount > 1) anim.SetLayerWeight(1, calm);     // only when it changes (B2042)
        }

        /// <summary>Standing people don't hold one heading for minutes: now and then they shift round a little
        /// (12 to 30 degrees), slowly, the way someone waiting on a sidewalk changes what they face.</summary>
        void Shift()
        {
            if (!turning && Time.time > nextShift)
            {
                nextShift = Time.time + Random.Range(9f, 24f);
                if (Random.value < 0.6f)
                {
                    float d = Random.Range(12f, 30f) * (Random.value < 0.5f ? -1f : 1f);
                    faceYaw = transform.eulerAngles.y + d;
                    // Near their own spot people stay roughly facing the way they were placed.
                    if ((home - transform.position).sqrMagnitude < 1f)
                        faceYaw = yawHome + Mathf.Clamp(Mathf.DeltaAngle(yawHome, faceYaw), -35f, 35f);
                    turning = true;
                }
            }
            if (!turning) return;
            float y = Mathf.MoveTowardsAngle(transform.eulerAngles.y, faceYaw, 45f * Dt);
            transform.rotation = Quaternion.Euler(0f, y, 0f);
            if (Mathf.Abs(Mathf.DeltaAngle(y, faceYaw)) < 0.5f) turning = false;
        }

        /// <summary>Every 8 to 20 s a standing person may glance at someone within 7 m in front of them for 1.5 to 4 s.</summary>
        void Glance()
        {
            if (Time.time < nextGlance) return;
            nextGlance = Time.time + Random.Range(8f, 20f);
            glanceAt = null; glancePoint = Vector3.zero;
            if (walking || partner != null || Random.value < 0.35f) return;
            float best = 49f;
            foreach (var o in All)
            {
                if (o == this || o == null || !o.isActiveAndEnabled) continue;
                var d = o.transform.position - transform.position;
                float sq = d.sqrMagnitude;
                if (sq > best || sq < 0.5f || Vector3.Dot(transform.forward, d.normalized) < 0.3f) continue;
                if (Random.value < 0.5f) { best = sq; glanceAt = o; }
            }
            if (glanceAt != null) glanceUntil = Time.time + Random.Range(1.5f, 4f);
            else if (Random.value < 0.6f)
            {
                // Nobody near: let the eyes wander over the street, a window or the ground ahead for a moment.
                var dir = Quaternion.Euler(0f, Random.Range(-55f, 55f), 0f) * transform.forward;
                glancePoint = transform.position + dir * Random.Range(5f, 12f) + Vector3.up * Random.Range(1.45f, 1.7f);   // about eye level: a turn of the head, not a tilt
                glanceUntil = Time.time + Random.Range(2f, 5f);
            }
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
                walking = false; moveSpeed = 0f; turning = false;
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
                transform.rotation = Quaternion.RotateTowards(transform.rotation, Quaternion.LookRotation(to / d, Vector3.up), 110f * Dt);
            return true;
        }

        void OnAnimatorIK(int layer)
        {
            if (anim == null || !anim.isHuman) return;
            KeepFeetOnGround();
            var to = player - transform.position;
            float d = to.magnitude;
            bool look = player != Vector3.zero && d < lookDistance && Vector3.Dot(transform.forward, to.normalized) > 0.15f;
            var at = player;
            // Otherwise people look at whoever they are chatting with, and now and then glance at someone nearby
            // (B644: natural standing, not a fixed stare ahead).
            if (!look)
            {
                var other = partner != null ? partner : (Time.time < glanceUntil ? glanceAt : null);
                if (other != null && other.isActiveAndEnabled)
                {
                    at = other.transform.position + Vector3.up * 1.55f;
                    look = Vector3.Dot(transform.forward, (at - transform.position).normalized) > 0.1f;
                }
                else if (partner == null && !walking && Time.time < glanceUntil && glancePoint != Vector3.zero)
                {
                    at = glancePoint;
                    look = true;
                }
            }
            // Keep the look level (B644 follow-up: "head tilts are not appropriate"): the target sits at this
            // person's own eye height unless it is the player, and pitch toward a target is capped at about 8 degrees.
            if (look && at != player)
            {
                float eye = transform.position.y + 1.58f, flat = new Vector2(at.x - transform.position.x, at.z - transform.position.z).magnitude;
                at.y = eye + Mathf.Clamp(at.y - eye, -0.14f * flat, 0.14f * flat);
            }
            if (look) lookAt = Vector3.Lerp(lookAt == Vector3.zero ? at : lookAt, at, Time.deltaTime * 4f);
            lookWeight = Mathf.MoveTowards(lookWeight, look ? 1f : 0f, Time.deltaTime * 1.5f);
            if (lookWeight <= 0.001f) return;
            // B1436 ("weird head tilts"): a calm turn of the head only, no body, eyes or lean, and the clamp keeps it
            // well short of a twist, so a look never cocks or tips the head.
            anim.SetLookAtWeight(lookWeight * 0.7f, 0f, 0.4f, 0f, 0.6f);
            anim.SetLookAtPosition(lookAt);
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
            // The foot goals come on gradually over the first centimeter and each knee is told to stay in front of
            // its hip (B1971). Before, the goals switched fully on and off with every stride and the solver chose the
            // knee's side by itself, so on bodies that need the lift (Danny, Joe) the knees wobbled as they walked.
            float w = Mathf.Clamp01(lift / 0.01f);
            anim.bodyPosition += up;
            anim.SetIKPositionWeight(AvatarIKGoal.LeftFoot, w);
            anim.SetIKPositionWeight(AvatarIKGoal.RightFoot, w);
            anim.SetIKRotationWeight(AvatarIKGoal.LeftFoot, w);
            anim.SetIKRotationWeight(AvatarIKGoal.RightFoot, w);
            anim.SetIKRotation(AvatarIKGoal.LeftFoot, anim.GetIKRotation(AvatarIKGoal.LeftFoot));
            anim.SetIKRotation(AvatarIKGoal.RightFoot, anim.GetIKRotation(AvatarIKGoal.RightFoot));
            anim.SetIKPosition(AvatarIKGoal.LeftFoot, l + up);
            anim.SetIKPosition(AvatarIKGoal.RightFoot, r + up);
            Knee(AvatarIKHint.LeftKnee, HumanBodyBones.LeftUpperLeg, l + up, w);
            Knee(AvatarIKHint.RightKnee, HumanBodyBones.RightUpperLeg, r + up, w);
        }

        void Knee(AvatarIKHint knee, HumanBodyBones thigh, Vector3 foot, float w)
        {
            var hip = anim.GetBoneTransform(thigh);
            if (hip == null) return;
            anim.SetIKHintPosition(knee, (hip.position + foot) * 0.5f + transform.forward * 0.6f);
            anim.SetIKHintPositionWeight(knee, w);
        }

        void SetSpeed(float s)
        {
            if (anim != null && anim.runtimeAnimatorController != null) anim.SetFloat(SpeedId, s, 0.15f, Dt);
        }

        bool PickTarget(out Vector3 p)
        {
            if (lane > 0.05f) return PickLane(out p);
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
                if (Blocked(transform.position, d.normalized, d.magnitude) || !Room(q)) continue;
                p = q;
                return true;
            }
            p = home;
            return false;
        }

        // A point on the lane, mostly near its far ends, so the person walks the length of the sidewalk.
        bool PickLane(out Vector3 p)
        {
            var axis = Quaternion.Euler(0f, yawHome, 0f) * Vector3.forward;
            var side = Vector3.Cross(Vector3.up, axis);
            float along = Vector3.Dot(transform.position - home, axis);
            for (int i = 0; i < 6; i++)
            {
                float t = (along > 0f ? -1f : 1f) * Random.Range(0.4f, 1f) * lane;
                var q = home + axis * t + side * Random.Range(-0.25f, 0.25f);
                var d = q - transform.position;
                d.y = 0f;
                if (d.magnitude < 1f) continue;
                if (!Ground(q, out float y) || Mathf.Abs(y - home.y) > 0.6f) continue;
                q.y = y;
                if (Blocked(transform.position, d.normalized, d.magnitude) || !Room(q)) continue;
                p = q;
                return true;
            }
            p = home;
            return false;
        }

        bool Mine(Collider c) => c != null && c.transform.IsChildOf(transform);

        // The way ahead while walking, looked at five times a second rather than every picture (B2042): two physics queries
        // a frame for every walking person was the heaviest part of a picture in a crowd. In a fifth of a second a walker
        // moves about 25 cm, inside the half meter looked ahead.
        float aheadAt;
        bool aheadBlocked;

        bool BlockedAhead()
        {
            if (Time.time < aheadAt) return aheadBlocked;
            aheadAt = Time.time + 0.2f;
            aheadBlocked = Blocked(transform.position, transform.forward, 0.5f);
            return aheadBlocked;
        }

        bool Blocked(Vector3 from, Vector3 dir, float dist)
        {
            int n = Physics.SphereCastNonAlloc(from + Vector3.up * 0.9f, 0.3f, dir, Hits, dist, ~0, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++)
            {
                var c = Hits[i].collider;
                if (Mine(c) || c is TerrainCollider) continue;
                return true;
            }
            // A solid already touching the front of the body (Danny at the barn's back wall, B2015): see BodyAhead.
            if (People.BodyAhead.Touching(from + Vector3.up * 0.9f, dir, 0.28f, transform, Mathf.Min(dist, 0.3f))) return true;
            return false;
        }

        static readonly Collider[] Near = new Collider[16];

        /// <summary>Room for a body at a spot: nothing solid where the person would stand (a wall, the pump, a tank).
        /// Before, a stroll could end with the spot half inside a wall, so the person walked up to it and pressed
        /// into it.</summary>
        bool Room(Vector3 at)
        {
            int m = Physics.OverlapCapsuleNonAlloc(at + Vector3.up * 0.5f, at + Vector3.up * 1.6f, 0.3f, Near, ~0, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < m; i++)
                if (!Mine(Near[i]) && !(Near[i] is TerrainCollider)) return false;
            return true;
        }

        // The floor is probed again only after a walker has moved on across it (B2042): 4 cm for someone within 40 m,
        // which at a walk is every picture or two, and 12 cm for someone farther off. A ray every picture for every
        // walker in a crowd was a large part of the scripts' time; over 12 cm a path rises at most a couple of
        // centimeters except at a step, which the next probe finds.
        Vector3 groundAt = new Vector3(float.NaN, 0f, 0f); float groundY; bool groundHit;

        bool GroundNear(Vector3 at, out float y)
        {
            float dx = at.x - groundAt.x, dz = at.z - groundAt.z, grid = farNow ? 0.12f : 0.04f;
            if (!(dx * dx + dz * dz < grid * grid))
            {
                groundHit = Ground(at, out groundY);
                groundAt = at;
            }
            y = groundHit ? groundY : at.y;
            return groundHit;
        }

        // Whether a collider belongs to something with an animator (a horse, a person, a pet), kept per collider so the
        // floor probe doesn't climb the hierarchy on every hit (B2042).
        static readonly System.Collections.Generic.Dictionary<int, bool> Living = new System.Collections.Generic.Dictionary<int, bool>();

        static bool IsLiving(Collider c)
        {
            int id = c.GetInstanceID();
            if (!Living.TryGetValue(id, out bool v))
            {
                if (Living.Count > 4096) Living.Clear();
                v = c.GetComponentInParent<Animator>() != null;
                Living[id] = v;
            }
            return v;
        }

        /// <summary>The floor under a spot. Only what a person can step onto counts (B1971): nothing more than a step
        /// (0.45 m) above where they are, and never a horse, a person or a pet. Before, the highest thing under the
        /// spot won, so beside a horse, a trough or under a low beam the body jumped up and down as it walked.</summary>
        bool Ground(Vector3 at, out float y)
        {
            y = at.y;
            int n = Physics.RaycastNonAlloc(at + Vector3.up * 3f, Vector3.down, Hits, 8f, ~0, QueryTriggerInteraction.Ignore);
            float best = float.NegativeInfinity, any = float.NegativeInfinity;
            for (int i = 0; i < n; i++)
            {
                var c = Hits[i].collider;
                if (Mine(c)) continue;
                float h = Hits[i].point.y;
                if (h > any) any = h;
                if (h > at.y + 0.45f) continue;
                if (!(c is TerrainCollider) && IsLiving(c)) continue;
                if (h > best) best = h;
            }
            if (float.IsNegativeInfinity(best)) best = any;
            if (float.IsNegativeInfinity(best)) return false;
            y = best;
            return true;
        }
    }
}
