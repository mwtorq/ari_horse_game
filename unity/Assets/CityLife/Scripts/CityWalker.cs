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
        [Tooltip("The stroller this grown-up pushes (B2387), if any.")]
        public CityStroller push;
        [System.NonSerialized] public CityLife life;

        static readonly int SpeedId = Animator.StringToHash("Speed"), WalkVarId = Animator.StringToHash("WalkVar"), IdleVarId = Animator.StringToHash("IdleVar");
        static readonly int TalkingId = Animator.StringToHash("Talking"), TalkVarId = Animator.StringToHash("TalkVar");
        Animator anim;
        bool hasVar, hasIdle, hasTalk, hasTalkVar;

        // Sidewalk life: two people who know each other stop to chat a while (one talks, one listens), and now and
        // then someone stops to look in a shop window.
        [System.NonSerialized] public CityWalker chatWith;
        float chatUntil, chatAgainAt, lookCheckAt, listenAgainAt;
        Vector3 faceDir;
        bool facing;
        public bool Chatting => chatWith != null;
        int from, to;
        bool cross, waiting;
        float s, len, waitUntil, waitedFor, standUntil;
        // A short walk between two lines (B2198): from the sidewalk's open middle to the curb before crossing, from the
        // curb back to it after, or to the curb at a bus shelter. What comes after it waits in the next* fields.
        bool via, nextCross, toShelter;
        Vector3 nextA, nextB;
        float pace = 1f;                                                   // this walker's own speed; slower behind someone slower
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
        /// <summary>Has a dog on a leash at the right hand (CityDogs, B2379).</summary>
        [System.NonSerialized] public bool dog;
        /// <summary>How much farther ahead this walker reaches with a stroller than without.</summary>
        float Front => push != null ? 0.9f : 0f;
        /// <summary>On a sidewalk with no room for two side by side (B2368).</summary>
        internal bool Narrow => !cross && !via && !detour && life != null && life.WallBeside(from, to) > 0f;
        internal float GroundAt(Vector3 p) => Ground(p);

        public void Follow(CityWalker parent)
        {
            life = parent.life;
            if (anim == null) Awake();
            if (parent.follower != null && parent.follower != this) parent.follower.leader = null;
            leader = parent; parent.follower = this;
            if (hasVar) anim.SetInteger(WalkVarId, 0);
            anim.speed = 1.12f;                                            // shorter legs, quicker steps
            detour = false; waiting = false; via = false; standUntil = 0f; busWaitUntil = 0f;
            Beside(true);
        }

        /// <summary>At the parent's right hand, a third of a step behind, clear of their arm (B2198; the child used to keep
        /// half a meter off on a line of its own, and the two walked with an arm inside each other).</summary>
        void Beside(bool snap)
        {
            from = leader.from; to = leader.to; cross = leader.cross; a = leader.a; b = leader.b;
            Transform t = leader.transform;
            Vector3 f = CityLife.Flat(t.forward).normalized, want = t.position + new Vector3(f.z, 0f, -f.x) * 0.72f - f * 0.3f;
            // No room for two side by side between the shops and the curb: a step behind instead (B2368).
            if (!cross && !leader.via && !leader.detour && life.WallBeside(from, to) > 0f) want = t.position - f * 0.95f;
            // Caught up at a walk, not in a jump, after it stood for you while its parent went on (B2035).
            Vector3 p = snap ? want : Vector3.MoveTowards(CityLife.Flat(transform.position), CityLife.Flat(want), 2.5f * Time.deltaTime);
            p.y = Ground(p);
            var rot = t.rotation;
            if (!snap)
            {
                p.y = Mathf.Lerp(transform.position.y, p.y, 1f - Mathf.Exp(-12f * Time.deltaTime));
                rot = Quaternion.RotateTowards(transform.rotation, rot, 220f * Time.deltaTime);
            }
            transform.SetPositionAndRotation(p, rot);
        }

        /// <summary>Walks from here to the bus door and gets on (the walker leaves the street).</summary>
        public void Board(Vector3 door)
        {
            if (follower != null && follower.leader == this && follower.gameObject.activeSelf) follower.Board(door + (transform.position - door).normalized * 0.8f);
            follower = null;
            detour = true; boarding = true; waiting = false; via = false; standUntil = 0f; busWaitUntil = 0f; aside = asideWant = 0f;
            a = transform.position; b = door; b.y = life.walkY;            // the bus stands at the curb (B2181)
            len = Mathf.Max(0.1f, CityLife.Flat(b - a).magnitude);
            s = 0f; cross = true;
        }

        /// <summary>Steps off a bus at the door and walks to the sidewalk piece c0 to c1 (fraction t), then on as usual.</summary>
        public void Alight(Vector3 door, int c0, int c1, float t)
        {
            if (hasVar) { float r = Random.value; anim.SetInteger(WalkVarId, r < 0.5f ? 0 : r < 0.8f ? 1 : 2); }
            if (hasIdle) anim.SetInteger(IdleVarId, Random.Range(0, 2));
            anim.speed = pace = Random.Range(0.93f, 1.07f);
            afterFrom = c0; afterTo = c1; afterT = t;
            from = c0; to = c1;
            waiting = false; via = false; standUntil = 0f; cross = false; aside = asideWant = 0f;
            Line(out Vector3 la, out Vector3 lb);
            Vector3 onWalk = Vector3.Lerp(la, lb, t);
            detour = true; boarding = false; cross = true;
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
            from = c0; to = c1;
            cross = false; waiting = false; via = false; standUntil = 0f; detour = false; busWaitUntil = 0f; lastStop = -1;
            aside = asideWant = 0f;
            EndChat(); facing = false; chatAgainAt = Time.time + Random.Range(5f, 20f);
            if (follower != null && follower.leader == this) follower.leader = null;
            follower = null; leader = null;
            Leg();
            s = len * Mathf.Clamp01(t);
            if (hasVar) { float r = Random.value; anim.SetInteger(WalkVarId, r < 0.5f ? 0 : r < 0.8f ? 1 : 2); }
            if (hasIdle) anim.SetInteger(IdleVarId, Random.Range(0, 2));
            anim.speed = pace = Random.Range(0.93f, 1.07f);
            Place(true);
        }

        void Browse()
        {
            lookCheckAt = Time.time + 1.3f;
            if (push != null) return;                                       // no turning to a friend or a window with the stroller in the way
            if (follower != null || leader != null) return;
            // Someone coming the other way, close by: now and then they know each other and stop to talk.
            if (Time.time >= chatAgainAt && hasTalk && !CityLife.Raining)          // nobody stands about to talk in the rain (B2503)
            {
                foreach (var o in life.walkers)
                {
                    if (o == null || o == this || !o.gameObject.activeSelf || o.child || o.push != null || o.detour || o.cross || o.via || o.waiting) continue;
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
            // Someone plays the guitar right here: about one in three stops to listen a while (B2536).
            if (Time.time >= listenAgainAt && CityBusker.Near(transform.position, out Vector3 player))
            {
                listenAgainAt = Time.time + 60f;
                if (Random.value < 0.35f)
                {
                    faceDir = CityLife.Flat(player - transform.position).normalized; facing = true;
                    standUntil = Time.time + Random.Range(8f, 20f);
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

        /// <summary>The line this walker takes from corner to corner (B2198): down the open middle of the sidewalk, past the
        /// trees and benches, keeping right, so people coming the other way pass at arm's length; or straight over the
        /// crosswalk. Everyone used to walk the same narrow strip along the curb, and through each other.</summary>
        void Line(out Vector3 from0, out Vector3 to0)
        {
            if (cross && life.CrossingLine(from, to, curbAcross, curbBack, out from0, out to0)) return;
            life.SidewalkLine(from, to, out from0, out to0);
        }

        void Leg()
        {
            via = false;
            Line(out a, out b);
            len = Mathf.Max(0.1f, CityLife.Flat(b - a).magnitude);
            s = 0f;
        }

        // Where at the curb this walker waits to cross: how far along it, and how far back from it.
        float curbAcross = 8.4f, curbBack = 7.6f;

        /// <summary>Finds a free place at the curb: not where someone else stands or a lamp post is.</summary>
        void PickCurb()
        {
            int first = (GetInstanceID() & 0x7fffffff) % 9;
            for (int k = 0; k < 9; k++)
            {
                int q = (first + k) % 9;
                curbAcross = q % 3 == 0 ? 8.4f : q % 3 == 1 ? 9.1f : 7.75f;
                curbBack = (push != null ? 8.5f : 7.6f) + 0.8f * (q / 3);   // a stroller's front wheels wait on the sidewalk too
                if (!life.CrossingLine(from, to, curbAcross, curbBack, out Vector3 at, out _)) return;
                bool free = !Physics.CheckSphere(at + Vector3.up * 1.05f, 0.28f, ~(1 << 2), QueryTriggerInteraction.Ignore);
                foreach (var o in life.walkers)
                    if (free && o != null && o != this && o != follower && o.gameObject.activeSelf && CityLife.Flat((o.via ? o.b : o.transform.position) - at).sqrMagnitude < 0.75f * 0.75f) free = false;
                if (free) return;
            }
        }

        /// <summary>On to the next piece from right here, by a short walk over to where it starts if that is not here.</summary>
        void LegFromHere()
        {
            if (cross) PickCurb();
            Line(out Vector3 la, out Vector3 lb);
            Vector3 here = CityLife.Flat(transform.position);
            aside = asideWant = 0f;
            if (CityLife.Flat(la - here).magnitude < 0.5f) { via = false; a = here; b = lb; waiting = cross; waitedFor = 0f; waitUntil = 0f; }
            else Via(here, la, la, lb, cross);
            len = Mathf.Max(0.1f, CityLife.Flat(b - a).magnitude);
            s = 0f;
        }

        void Via(Vector3 here, Vector3 there, Vector3 na, Vector3 nb, bool thenCross)
        {
            via = true; cross = false; nextCross = thenCross;
            a = here; b = there; nextA = na; nextB = nb;
            len = Mathf.Max(0.1f, CityLife.Flat(b - a).magnitude);
            s = 0f;
            aside = asideWant = 0f;
        }

        /// <summary>Over to the curb beside the shelter to wait for a bus, and afterwards back to the sidewalk's middle.</summary>
        void ToShelter(int stop)
        {
            Vector3 d = new Vector3(life.busStopDir[stop].x, 0f, life.busStopDir[stop].y), r = new Vector3(d.z, 0f, -d.x);
            Vector3 at = new Vector3(life.busStops[stop].x, life.walkY, life.busStops[stop].y);
            for (int k = 0; k < 4; k++)
            {
                Vector3 spot = at + d * (3.3f + 0.8f * k) + r * 1.0f;
                bool free = !Physics.CheckSphere(spot + Vector3.up * 1.05f, 0.3f, ~(1 << 2), QueryTriggerInteraction.Ignore);
                foreach (var o in life.walkers)
                    if (free && o != null && o != this && o != follower && o.gameObject.activeSelf && CityLife.Flat((o.via ? o.b : o.transform.position) - spot).sqrMagnitude < 0.75f * 0.75f) free = false;
                if (!free) continue;
                Vector3 la = a, lb = b, here = CityLife.Flat(transform.position);
                Via(here, spot, la, lb, false);
                toShelter = true;
                return;
            }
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
                if (push != null && Vector3.Dot(v, f) > 0f && CityLife.Flat(o.pos - push.Middle).sqrMagnitude < (o.r + 0.6f) * (o.r + 0.6f)) return true;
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
            if (!detour && !cross && !via && !waiting && chatWith == null && Time.time >= lookCheckAt && Time.time >= standUntil) Browse();
            if (!detour && !cross && !via && !waiting && Time.time >= stopCheckAt && life.busStops.Length > 0)
            {
                stopCheckAt = Time.time + 1f;
                int at = life.StopNear(transform.position, 5.2f);
                if (at >= 0 && at != lastStop)
                {
                    lastStop = at;
                    if (Random.value < 0.25f && push == null) ToShelter(at);
                }
            }
            blocked = SomeoneAgainst();
            blockedFor = blocked ? blockedFor + dt : 0f;
            if (blocked && blockedFor > 4f && !detour && !cross && !via && chatWith == null)
            {
                // You stay put in the way: after a few seconds it turns back along the sidewalk rather than wait for ever.
                int was = from; from = to; to = was;
                float back = s;
                Vector3 here = CityLife.Flat(transform.position);
                Leg();
                s = Mathf.Clamp(len - back, 0f, len);
                Vector3 way = CityLife.Flat(b - a).normalized;                       // from where it stands, easing over to the other side's line
                aside = Vector3.Dot(here - CityLife.Flat(a), new Vector3(way.z, 0f, -way.x)); asideWant = 0f;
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
                if (ahead > 0.2f && ahead < 1.4f + Front + o.r && Mathf.Abs(Vector3.Dot(v, new Vector3(f.z, 0f, -f.x))) < 0.5f + o.r) { stop = true; break; }
            }
            // Nor into the camera behind the player: wait well short of it, where the camera doesn't see them.
            var view = Camera.main;
            if (!stop && view != null && !farAway)
            {
                Vector3 v = CityLife.Flat(view.transform.position - transform.position);
                float ahead = Vector3.Dot(v, f);
                bool inWay = ahead > -0.2f && ahead < 2.2f + Front && Mathf.Abs(Vector3.Dot(v, new Vector3(f.z, 0f, -f.x))) < 0.8f;
                camWait = inWay ? camWait + dt : 0f;
                if (inWay && camWait < 5f) stop = true;      // a player who stands still: after 5 s they pass (unseen as they do)
            }
            if (!stop) SteerAround(dt);
            Stopped = stop;
            anim.SetFloat(SpeedId, stop ? 0f : 1.15f, 0.15f, Time.deltaTime);
        }

        /// <summary>Someone else on foot right ahead (B2198): behind a slower walker it slows to their pace, and round anyone
        /// standing or coming the other way it steps to the free side. True while it is stepping round somebody.</summary>
        bool PassPeople(Vector3 f)
        {
            Vector3 right = new Vector3(f.z, 0f, -f.x);
            CityWalker who = null; float near = 2.4f + Front, lat = 0f;
            foreach (var o in life.walkers)
            {
                if (o == null || o == this || o == follower || o == leader || o == chatWith || !o.gameObject.activeSelf) continue;
                Vector3 v = CityLife.Flat(o.transform.position - transform.position);
                float ahead = Vector3.Dot(v, f), across = Vector3.Dot(v, right);
                if (o.push != null && Vector3.Dot(f, CityLife.Flat(o.transform.forward)) < 0f) ahead -= o.Front;        // their stroller comes first
                if (ahead < 0.05f || ahead > near || Mathf.Abs(across) > ((follower != null || dog) && across > 0f ? 1.35f : 0.68f)) continue;
                near = ahead; who = o; lat = across;
            }
            float want = pace;
            bool step = false;
            if (who != null)
            {
                bool same = Vector3.Dot(f, CityLife.Flat(who.transform.forward)) > 0.3f && !who.Stopped;
                if (same) { if (near < 1.6f + Front) want = Mathf.Min(pace, who.anim.speed * (near < 1f + Front ? 0.7f : 0.95f)); }
                else { asideWant = Mathf.Clamp(aside + (lat > 0.02f ? -0.75f : 0.75f), -0.95f, 0.95f); asideUntil = Time.time + 1.6f; step = true; }
            }
            anim.speed = want;
            return step;
        }

        void SteerAround(float dt)
        {
            if (Time.time >= asideCheckAt)
            {
                asideCheckAt = Time.time + 0.25f;
                Vector3 f = CityLife.Flat(b - a).normalized, chest = transform.position + Vector3.up * 1.0f;
                if (f.sqrMagnitude > 0.5f && !farAway && !waiting && PassPeople(f)) { }
                else
                if (f.sqrMagnitude > 0.5f && People.BodyAhead.Touching(chest, f, 0.28f, transform, 0.45f + Front))
                {
                    Vector3 right = new Vector3(f.z, 0f, -f.x);
                    bool rightFree = !People.BodyAhead.Touching(chest, (f + right).normalized, 0.28f, transform, 0.6f + 0.5f * Front);
                    bool leftFree = !People.BodyAhead.Touching(chest, (f - right).normalized, 0.28f, transform, 0.6f + 0.5f * Front);
                    // Between the shops and the curb a lamp post is passed on the street side: there is no room by the wall (B2368).
                    if (!cross && !via && !detour && life.WallBeside(from, to) > 0f) asideWant = life.ShopsOnRight(from, to) ? -0.8f : 0.8f;
                    else if (asideWant == 0f || !(asideWant > 0f ? rightFree : leftFree))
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
            if (leader != null && !detour) { if (!blocked && leader.gameObject.activeSelf) Beside(false); return; }
            if (blocked) { Place(false); return; }                            // waits for you to step aside (B2035)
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
            if (via && s >= len)
            {
                if (toShelter)
                {
                    // At the curb by the shelter: waits here, then goes back to the line it left, a little farther on.
                    toShelter = false;
                    busWaitUntil = standUntil = Time.time + Random.Range(25f, 70f);
                    Vector3 way = CityLife.Flat(nextB - nextA).normalized, here = CityLife.Flat(transform.position);
                    float on = Mathf.Clamp(Vector3.Dot(here - CityLife.Flat(nextA), way) + 2.5f, 0f, CityLife.Flat(nextB - nextA).magnitude);
                    Via(here, CityLife.Flat(nextA) + way * on, nextA, nextB, false);
                    Place(false);
                    return;
                }
                via = false;
                Vector3 on0 = CityLife.Flat(transform.position), dir0 = CityLife.Flat(nextB - nextA).normalized;
                a = nextA; b = nextB; cross = nextCross;
                len = Mathf.Max(0.1f, CityLife.Flat(b - a).magnitude);
                // from exactly where it stands: whatever it stepped aside eases away as it walks on
                s = Mathf.Clamp(Vector3.Dot(on0 - CityLife.Flat(a), dir0), 0f, len);
                aside = Vector3.Dot(on0 - CityLife.Flat(a), new Vector3(dir0.z, 0f, -dir0.x)); asideWant = 0f;
                if (cross) { waiting = true; waitedFor = 0f; waitUntil = 0f; }
                Place(false);
                return;
            }
            if (s >= len)
            {
                bool wasCross = cross;
                int next = life.NextCorner(from, to, out cross);
                from = to; to = next;
                LegFromHere();
                if (!cross && !via && !wasCross && Random.value < 0.12f) standUntil = Time.time + Random.Range(1.5f, 5f);
            }
            Place(false);
        }

        /// <summary>The height under this walker's feet: the sidewalk with its curb ramps (B2172), the road between the curbs
        /// on a crosswalk, and the sidewalk all the way on and off a bus (B2181).</summary>
        float Ground(Vector3 p) => detour ? life.walkY : cross && life.OnRoad(p, b - a) ? life.roadY : life.walkY - life.RampDip(p);

        void Place(bool snap)
        {
            Vector3 p = a + CityLife.Flat(b - a).normalized * s;
            if (aside != 0f && !snap) { var f = CityLife.Flat(b - a).normalized; p += new Vector3(f.z, 0f, -f.x) * aside; }
            if (aside != 0f && !snap && !cross && !via && !detour) p = life.OffTheWall(from, to, p);
            p.y = Ground(p);
            Vector3 dir = CityLife.Flat(b - a);
            var rot = dir.sqrMagnitude > 1e-4f ? Quaternion.LookRotation(dir, Vector3.up) : transform.rotation;
            if (facing && faceDir.sqrMagnitude > 1e-4f) rot = Quaternion.LookRotation(faceDir, Vector3.up);
            if (!snap)
            {
                p.y = Mathf.Lerp(transform.position.y, p.y, 1f - Mathf.Exp(-12f * Time.deltaTime));
                rot = Quaternion.RotateTowards(transform.rotation, rot, (push != null ? 95f : 220f) * Time.deltaTime);
            }
            transform.SetPositionAndRotation(p, rot);
        }

        /// <summary>For the CI stills: stands the walker on the sidewalk piece c0 to c1 at fraction t (the editor
        /// then poses the walk and bakes the skin, since skinning only runs in the player loop).</summary>
        public void Pose(CityLife l, int c0, int c1, float t)
        {
            life = l;
            if (anim == null) Awake();
            from = c0; to = c1; cross = false; aside = 0f;
            Leg();
            s = len * t;
            Place(true);
        }
    }
}
