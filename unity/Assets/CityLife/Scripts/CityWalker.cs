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
        static readonly int TalkingId = Animator.StringToHash("Talking"), TalkVarId = Animator.StringToHash("TalkVar");
        Animator anim;
        bool hasVar, hasIdle, hasTalk, hasTalkVar;

        // Sidewalk life: two people who know each other stop to chat a while (one talks, one listens), and now and
        // then someone stops to look in a shop window.
        [System.NonSerialized] public CityWalker chatWith;
        float chatUntil, chatAgainAt, lookCheckAt;
        Vector3 faceDir;
        bool facing;
        public bool Chatting => chatWith != null;
        int from, to;
        bool cross, waiting;
        float s, len, inset, waitUntil, waitedFor, standUntil;
        // Steering around a solid right ahead (B2015; user, Dec 31, 2026: "Apply to everyone?", "Fix it all in new pr"):
        // the walker eases off its line to the free side, then back once past. A hard stop would leave them frozen.
        float aside, asideWant, asideUntil, asideCheckAt;
        Vector3 a, b;
        // Getting on or off a bus (B1059): a short straight walk between the sidewalk and the bus door.
        bool detour, boarding;
        // On the bus: switched off in the next Update, never inside OnAnimatorMove. Unity goes on using the animator when
        // that callback returns, and one whose object was switched off in it closes the game (iPhone crash report,
        // Dec 26, 2026).
        bool aboard;
        int afterFrom, afterTo;
        float afterT;

        /// <summary>Busy on the way to or from a bus: nobody else should send them anywhere.</summary>
        public bool OnBusTrip => detour || aboard;

        // Waiting at a bus shelter (B1165): about one walker in four who passes a shelter stops there a while, and gets
        // on if a bus comes.
        int lastStop = -1;
        float stopCheckAt, busWaitUntil;
        public bool WaitingForBus => Time.time < busWaitUntil && !detour;

        // A child walking with a parent (B1416): keeps beside the parent, a step behind, and stops, crosses and gets on
        // the bus with them.
        [System.NonSerialized] public CityWalker leader, follower;
        public bool Stopped { get; private set; }

        public void Follow(CityWalker parent)
        {
            life = parent.life;
            if (anim == null) Awake();
            if (parent.follower != null && parent.follower != this) parent.follower.leader = null;
            leader = parent; parent.follower = this;
            if (hasVar) anim.SetInteger(WalkVarId, 0);
            anim.speed = 1.12f;                                            // shorter legs, quicker steps
            detour = false; waiting = false; standUntil = 0f; busWaitUntil = 0f;
            inset = Mathf.Clamp(parent.inset + (parent.inset > 0.1f ? -0.7f : 0.7f), -0.6f, 0.9f);
            from = parent.from; to = parent.to; cross = parent.cross;
            Leg();
            s = Mathf.Clamp(parent.s - 0.5f, 0f, len);
            Place(true);
        }

        /// <summary>Keeps to the parent's leg of the walk, half a step behind.</summary>
        void Mirror()
        {
            if (from != leader.from || to != leader.to) { from = leader.from; to = leader.to; Leg(); }
            cross = leader.cross;
            // Caught up at a walk, not in a jump, after it stood for you while its parent went on (B2035).
            s = Mathf.MoveTowards(s, Mathf.Clamp(leader.s - 0.5f, 0f, len), 2.5f * Time.deltaTime);
            Place(false);
        }

        /// <summary>Walks from here to the bus door and gets on (the walker leaves the street).</summary>
        public void Board(Vector3 door)
        {
            if (follower != null && follower.leader == this && follower.gameObject.activeSelf) follower.Board(door + (transform.position - door).normalized * 0.8f);
            follower = null;
            detour = true; boarding = true; waiting = false; standUntil = 0f; busWaitUntil = 0f;
            a = transform.position; b = door; b.y = life.walkY;            // the bus stands at the curb (B2181)
            len = Mathf.Max(0.1f, CityLife.Flat(b - a).magnitude);
            s = 0f; cross = true;
        }

        /// <summary>Steps off a bus at the door and walks to the sidewalk piece c0 to c1 (fraction t), then on as usual.</summary>
        public void Alight(Vector3 door, int c0, int c1, float t)
        {
            inset = Random.Range(-0.35f, 0.55f);
            if (hasVar) { float r = Random.value; anim.SetInteger(WalkVarId, r < 0.5f ? 0 : r < 0.8f ? 1 : 2); }
            if (hasIdle) anim.SetInteger(IdleVarId, Random.Range(0, 2));
            anim.speed = Random.Range(0.93f, 1.07f);
            afterFrom = c0; afterTo = c1; afterT = t;
            from = c0; to = c1;
            detour = true; boarding = false; waiting = false; standUntil = 0f; cross = true;
            Vector3 onWalk = Vector3.Lerp(Corner(c0), Corner(c1), t);
            a = door; a.y = life.walkY; b = onWalk;
            len = Mathf.Max(0.1f, CityLife.Flat(b - a).magnitude);
            s = 0f;
            transform.SetPositionAndRotation(a, Quaternion.LookRotation(CityLife.Flat(b - a).sqrMagnitude > 1e-4f ? CityLife.Flat(b - a) : transform.forward, Vector3.up));
        }

        void Awake()
        {
            anim = GetComponent<Animator>();
            anim.applyRootMotion = true;
            anim.cullingMode = AnimatorCullingMode.CullUpdateTransforms;
            foreach (var p in anim.parameters)
            {
                if (p.nameHash == WalkVarId) hasVar = true;
                if (p.nameHash == IdleVarId) hasIdle = true;
                if (p.nameHash == TalkingId) hasTalk = true;
                if (p.nameHash == TalkVarId) hasTalkVar = true;
            }
        }

        /// <summary>Starts on the sidewalk piece from corner c0 to c1, at fraction t of the way.</summary>
        public void Begin(int c0, int c1, float t)
        {
            inset = Random.Range(-0.35f, 0.55f);
            from = c0; to = c1;
            cross = false; waiting = false; standUntil = 0f; detour = false; busWaitUntil = 0f; lastStop = -1;
            EndChat(); facing = false; chatAgainAt = Time.time + Random.Range(5f, 20f);
            if (follower != null && follower.leader == this) follower.leader = null;
            follower = null; leader = null;
            Leg();
            s = len * Mathf.Clamp01(t);
            if (hasVar) { float r = Random.value; anim.SetInteger(WalkVarId, r < 0.5f ? 0 : r < 0.8f ? 1 : 2); }
            if (hasIdle) anim.SetInteger(IdleVarId, Random.Range(0, 2));
            anim.speed = Random.Range(0.93f, 1.07f);
            Place(true);
        }

        void Browse()
        {
            lookCheckAt = Time.time + 1.3f;
            if (follower != null || leader != null) return;
            // Someone coming the other way, close by: now and then they know each other and stop to talk.
            if (Time.time >= chatAgainAt && hasTalk)
            {
                foreach (var o in life.walkers)
                {
                    if (o == null || o == this || !o.gameObject.activeSelf || o.child || o.detour || o.cross || o.waiting) continue;
                    if (o.chatWith != null || o.leader != null || o.follower != null || Time.time < o.chatAgainAt || Time.time < o.standUntil) continue;
                    Vector3 d = CityLife.Flat(o.transform.position - transform.position);
                    if (d.sqrMagnitude > 2.6f * 2.6f || d.sqrMagnitude < 0.5f) continue;
                    if (Vector3.Dot(transform.forward, o.transform.forward) > -0.5f) continue;
                    chatAgainAt = o.chatAgainAt = Time.time + Random.Range(30f, 60f);
                    if (Random.value > 0.22f) break;
                    float until = Time.time + Random.Range(7f, 16f);
                    StartChat(o, until, 0); o.StartChat(this, until, 1);
                    return;
                }
            }
            // A look in a shop window: turn to the building side and stand a few seconds.
            if (Random.value < 0.035f)
            {
                Vector3 f = CityLife.Flat(b - a).normalized, side = new Vector3(f.z, 0f, -f.x);
                Vector3 eye = transform.position + Vector3.up * 1.2f;
                foreach (var dir in new[] { side, -side })
                    if (Physics.Raycast(eye, dir, out var hit, 5f, ~(1 << 2), QueryTriggerInteraction.Ignore) && hit.collider.GetComponentInParent<Animator>() == null)
                    {
                        faceDir = dir; facing = true;
                        standUntil = Time.time + Random.Range(3f, 7f);
                        return;
                    }
            }
        }

        void StartChat(CityWalker o, float until, int part)
        {
            chatWith = o; chatUntil = until; standUntil = until;
            faceDir = CityLife.Flat(o.transform.position - transform.position).normalized; facing = true;
            if (hasTalkVar) anim.SetInteger(TalkVarId, part);
            if (hasTalk) anim.SetBool(TalkingId, true);
        }

        void EndChat()
        {
            if (chatWith != null && chatWith.chatWith == this) { chatWith.chatWith = null; chatWith.facing = false; if (chatWith.hasTalk) chatWith.anim.SetBool(TalkingId, false); chatWith.standUntil = 0f; }
            if (chatWith != null) standUntil = 0f;
            chatWith = null; facing = false;
            if (hasTalk && anim != null) anim.SetBool(TalkingId, false);
        }

        void OnDisable()
        {
            aboard = false;
            if (chatWith != null) EndChat();
            if (hiddenNear) { hiddenNear = false; foreach (var r in looks) if (r != null) r.forceRenderingOff = false; }
        }

        /// <summary>For the CI stills: two walkers stood facing each other, talking.</summary>
        public static void PoseChat(CityWalker a, CityWalker b)
        {
            a.faceDir = CityLife.Flat(b.transform.position - a.transform.position).normalized;
            b.faceDir = -a.faceDir;
            a.transform.rotation = Quaternion.LookRotation(a.faceDir, Vector3.up);
            b.transform.rotation = Quaternion.LookRotation(b.faceDir, Vector3.up);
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

        Renderer[] looks;
        bool hiddenNear;
        float camWait;
        /// <summary>You, your horse or another solid mover (a car, a horse, a rider) is right against the way this walker is
        /// going: it stands until the way is clear, whatever else it is doing (B2035; user: "Other person too", after a
        /// walker walked through you outside the library). Set each frame in Update, kept to in OnAnimatorMove.</summary>
        bool blocked;
        float blockedFor;

        bool SomeoneAgainst()
        {
            Vector3 me = transform.position, f = CityLife.Flat(transform.forward);
            if (f.sqrMagnitude < 1e-4f) return false;
            f.Normalize();
            foreach (var o in life.Obstacles)
            {
                if (o.who == this || o.who is CityWalker) continue;
                Vector3 v = CityLife.Flat(o.pos - me);
                float far = v.magnitude;
                if (far < o.r + 0.7f && Vector3.Dot(v, f) > -0.1f * far) return true;
            }
            return false;
        }

        /// <summary>
        /// Nobody walks into the player's camera (user photo, Dec 25, 2026, B1450: a walker's face filled the screen).
        /// A walker the camera is right inside is not drawn until it is clear again.
        /// </summary>
        void NearCamera()
        {
            var cam = Camera.main;
            if (cam == null) return;
            Vector3 v = cam.transform.position - transform.position;
            bool near = CityLife.Flat(v).sqrMagnitude < (hiddenNear ? 0.95f * 0.95f : 0.7f * 0.7f) && v.y > -0.3f && v.y < 2.3f;
            if (near == hiddenNear) return;
            hiddenNear = near;
            looks ??= GetComponentsInChildren<Renderer>(true);
            foreach (var r in looks) if (r != null) r.forceRenderingOff = near;
        }

        // Android spent 34 ms a frame in scripts at the Bandshell (B2043): a walker more than 45 m from the camera thinks
        // on one frame in three (its own third, so they don't all land on the same frame) and keeps walking between.
        const float FarThink = 45f;
        float farCheckAt, skipped;
        bool farAway;
        int slot = -1;

        void Update() { long t0 = DeviceFit.ScriptClock.Start(); try { TimedUpdate(); } finally { DeviceFit.ScriptClock.Stop(DeviceFit.ScriptClock.Walkers, t0); } }      // B2042
        void TimedUpdate()
        {
            if (life == null) return;
            if (aboard) { gameObject.SetActive(false); return; }
            if (Time.time >= farCheckAt)
            {
                farCheckAt = Time.time + 0.5f + 0.1f * (slot < 0 ? 0 : slot);
                var eye = Camera.main;
                float d2 = eye != null ? CityLife.Flat(eye.transform.position - transform.position).sqrMagnitude : 0f;
                // far, or out of view past 20 m (behind you or off to the side): nobody sees the difference
                farAway = eye != null && (d2 > FarThink * FarThink || (d2 > 400f && !CityLife.Seen(eye, transform.position + Vector3.up, 200f)));
            }
            if (!farAway) NearCamera();
            if (leader != null && !detour)
            {
                // With a parent: go home with them, and walk when they walk.
                if (!leader.gameObject.activeSelf || leader.leader != null) { leader = null; gameObject.SetActive(false); return; }
                blocked = SomeoneAgainst();
                anim.SetFloat(SpeedId, leader.Stopped || blocked ? 0f : 1.15f, 0.15f, Time.deltaTime);
                return;
            }
            if (slot < 0) slot = (GetInstanceID() & 0x7fffffff) % 3;
            if (farAway && (Time.frameCount + slot) % 3 != 0)
            {
                skipped += Time.deltaTime;
                anim.SetFloat(SpeedId, Stopped ? 0f : 1.15f, 0.15f, Time.deltaTime);
                return;
            }
            float dt = Time.deltaTime + skipped;
            skipped = 0f;
            bool stop = false;
            if (waiting)
            {
                // At the curb: go once the walk head shows the walking person (B2056) and no car is close (or after a
                // long wait; the cars stop for walkers anyway).
                waitedFor += dt;
                if (Time.time >= waitUntil)
                {
                    waitUntil = Time.time + 0.5f;
                    bool walk = life.WalkOn(a, b);
                    if (walk && (!life.CarClose(a, b, 24f) || waitedFor > 12f)) waiting = false;
                    else if (waitedFor > CityLife.Cycle * 1.5f) waiting = false;
                }
                stop = waiting;
            }
            if (chatWith != null && (Time.time >= chatUntil || !chatWith.gameObject.activeSelf || chatWith.chatWith != this)) EndChat();
            if (facing && Time.time >= standUntil && chatWith == null) facing = false;
            if (Time.time < standUntil) stop = true;
            if (!detour && !cross && !waiting && chatWith == null && Time.time >= lookCheckAt && Time.time >= standUntil) Browse();
            if (!detour && !cross && !waiting && Time.time >= stopCheckAt && life.busStops.Length > 0)
            {
                stopCheckAt = Time.time + 1f;
                int at = life.StopNear(transform.position, 3f);
                if (at >= 0 && at != lastStop)
                {
                    lastStop = at;
                    if (Random.value < 0.25f) { busWaitUntil = Time.time + Random.Range(25f, 70f); standUntil = busWaitUntil; }
                }
            }
            blocked = SomeoneAgainst();
            blockedFor = blocked ? blockedFor + dt : 0f;
            if (blocked && blockedFor > 4f && !detour && !cross && chatWith == null)
            {
                // You stay put in the way: after a few seconds it turns back along the sidewalk rather than wait for ever.
                int was = from; from = to; to = was;
                float back = s;
                Leg();
                s = Mathf.Clamp(len - back, 0f, len);
                blocked = false; blockedFor = 0f;
            }
            if (blocked) { Stopped = true; anim.SetFloat(SpeedId, 0f, 0.15f, Time.deltaTime); return; }
            if (detour) { Stopped = false; anim.SetFloat(SpeedId, 1.15f, 0.15f, Time.deltaTime); return; }
            // The player (or a horse) right in front: wait for them to pass.
            Vector3 f = CityLife.Flat(transform.forward);
            foreach (var o in life.Obstacles)
            {
                if (o.who == this || o.who is CityWalker) continue;
                Vector3 v = CityLife.Flat(o.pos - transform.position);
                float ahead = Vector3.Dot(v, f);
                if (ahead > 0.2f && ahead < 1.4f + o.r && Mathf.Abs(Vector3.Dot(v, new Vector3(f.z, 0f, -f.x))) < 0.5f + o.r) { stop = true; break; }
            }
            // Nor into the camera behind the player: wait well short of it, where the camera doesn't see them.
            var view = Camera.main;
            if (!stop && view != null && !farAway)
            {
                Vector3 v = CityLife.Flat(view.transform.position - transform.position);
                float ahead = Vector3.Dot(v, f);
                bool inWay = ahead > -0.2f && ahead < 2.2f && Mathf.Abs(Vector3.Dot(v, new Vector3(f.z, 0f, -f.x))) < 0.8f;
                camWait = inWay ? camWait + dt : 0f;
                if (inWay && camWait < 5f) stop = true;      // a player who stands still: after 5 s they pass (unseen as they do)
            }
            if (!stop) SteerAround(dt);
            Stopped = stop;
            anim.SetFloat(SpeedId, stop ? 0f : 1.15f, 0.15f, Time.deltaTime);
        }

        void SteerAround(float dt)
        {
            if (Time.time >= asideCheckAt)
            {
                asideCheckAt = Time.time + 0.25f;
                Vector3 f = CityLife.Flat(b - a).normalized, chest = transform.position + Vector3.up * 1.0f;
                if (f.sqrMagnitude > 0.5f && People.BodyAhead.Touching(chest, f, 0.28f, transform, 0.45f))
                {
                    Vector3 right = new Vector3(f.z, 0f, -f.x);
                    bool rightFree = !People.BodyAhead.Touching(chest, (f + right).normalized, 0.28f, transform, 0.6f);
                    bool leftFree = !People.BodyAhead.Touching(chest, (f - right).normalized, 0.28f, transform, 0.6f);
                    if (asideWant == 0f || !(asideWant > 0f ? rightFree : leftFree))
                        asideWant = rightFree ? 0.8f : leftFree ? -0.8f : 0f;
                    asideUntil = Time.time + 1.5f;
                }
                else if (Time.time >= asideUntil) asideWant = 0f;
            }
            aside = Mathf.MoveTowards(aside, asideWant, 0.9f * dt);
        }

        void OnAnimatorMove()
        {
            if (life == null || anim == null || aboard) return;
            if (blocked) { Place(false); return; }                            // waits for you to step aside (B2035)
            if (leader != null && !detour) { if (leader.gameObject.activeSelf) Mirror(); return; }
            float step = Mathf.Max(0f, Vector3.Dot(anim.deltaPosition, transform.forward));
            Vector3 want = CityLife.Flat(b - a).normalized;
            float off = Vector3.Angle(CityLife.Flat(transform.forward), want);
            if (off > 60f) step *= 0.3f;                                    // turn the corner before walking on
            s += step;
            if (detour && s >= len)
            {
                detour = false;
                if (boarding) { aboard = true; return; }
                from = afterFrom; to = afterTo; cross = false;
                Leg();
                s = len * afterT;
                Place(false);
                return;
            }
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
            if (aside != 0f && !snap) { var f = CityLife.Flat(b - a).normalized; p += new Vector3(f.z, 0f, -f.x) * aside; }
            p.y = cross ? life.roadY : life.walkY - life.RampDip(p);       // down and up across a curb ramp (B2172)
            if (cross && (s < 0.33f || s > len - 0.33f)) p.y = life.walkY;   // up and down the curb, which the round corner sets back
            if (detour) p.y = life.walkY;                                  // on and off a bus: the sidewalk all the way (B2181)
            Vector3 dir = CityLife.Flat(b - a);
            var rot = dir.sqrMagnitude > 1e-4f ? Quaternion.LookRotation(dir, Vector3.up) : transform.rotation;
            if (facing && faceDir.sqrMagnitude > 1e-4f) rot = Quaternion.LookRotation(faceDir, Vector3.up);
            if (!snap)
            {
                p.y = Mathf.Lerp(transform.position.y, p.y, 1f - Mathf.Exp(-12f * Time.deltaTime));
                rot = Quaternion.RotateTowards(transform.rotation, rot, 220f * Time.deltaTime);
            }
            transform.SetPositionAndRotation(p, rot);
        }

        /// <summary>For the CI stills: stands the walker on the sidewalk piece c0 to c1 at fraction t (the editor
        /// then poses the walk and bakes the skin, since skinning only runs in the player loop).</summary>
        public void Pose(CityLife l, int c0, int c1, float t)
        {
            life = l;
            if (anim == null) Awake();
            inset = Random.Range(-0.35f, 0.55f);
            from = c0; to = c1; cross = false;
            Leg();
            s = len * t;
            Place(true);
        }
    }
}
