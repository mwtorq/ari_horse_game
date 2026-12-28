using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A horse with a physics body. Loose, it grazes and wanders near home. Ridden, it takes steering and gait
    /// requests from the rider. It collides with the ground, fences, buildings and trees in both cases, and the
    /// animator blends idle, walk, trot, canter and gallop from the real ground speed.
    /// </summary>
    [RequireComponent(typeof(CharacterController))]
    public class RanchHorse : MonoBehaviour, IRiderMount
    {
        // The rider figure reads these through IRiderMount (shared with the travelers' horses, B790).
        Transform IRiderMount.seat => seat;
        Transform IRiderMount.backBone => backBone;
        float IRiderMount.riderLegSpread => riderLegSpread;
        float[] IRiderMount.gaitSpeeds => gaitSpeeds;

        /// <summary>Goes up when horses are added at run time (Backlog.HorseDealer), so cached horse lists refresh.</summary>
        public static int Roster;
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
        [Tooltip("Ground the rein-back clip covers per second at x1 (set by the scene builder).")]
        public float reinBackClipSpeed = 1.8f;
        /// <summary>Rein back pace: about a diagonal step every 0.7 s, a little over half a meter a second.</summary>
        const float ReinBackPace = 0.55f;
        /// <summary>The built part of the ranch: the horse is turned back at this circle and never leaves it.</summary>
        public Vector3 boundsCenter;
        public float boundsRadius = 240f;
        public bool AtEdge { get; private set; }
        public float chestAhead = 1.0f;
        public float bodyRadius = 0.5f;

        public int Gait { get; private set; }
        public float Speed { get; private set; }
        public bool Ridden { get; private set; }
        /// <summary>True while the horse is afloat in deep water.</summary>
        public bool Swimming { get; private set; }
        const float SwimBack = 1.42f;                 // height of the back above the hooves
        float sea, seaAt, seaSurface;
        // Grip underfoot (Rider.Footing): 1 on ground, low on ice, where the horse slides (B1221).
        float grip = 1f, gripAt;
        Vector3 slideVel;
        /// <summary>True while the horse stands or moves on ice.</summary>
        public bool OnIce => grip < 1f;

        public HorseNeeds Needs { get; private set; }
        /// <summary>For the HUD stills: the needs without a running game.</summary>
        public void NeedsForStill() { if (Needs == null) Needs = GetComponent<HorseNeeds>(); }

        [Header("Wild horses")]
        [Tooltip("Born wild: lives in a herd until it trusts the player enough to be ridden.")]
        public bool wild;
        [Tooltip("Coat color multiplier, so herd horses do not all look alike.")]
        public Color coatTint = Color.white;
        [Tooltip("Coats a herd horse can be born with: a coat texture (none = the model's own), a tint on it, a tint for mane and tail, and its plain name.")]
        public Texture2D[] coatTextures;
        public Color[] coatTints;
        public Color[] hairTints;
        public string[] coatNames;
        [Tooltip("Which of those coats this horse has. A wild horse draws one at random the first time a game sees it.")]
        public int coatIndex = -1;
        [Tooltip("Mare, colt and so on: with the coat it makes the name of a horse nobody has named yet.")]
        public string kind = "";
        [Tooltip("Where this horse lives once it has been brought home to the ranch.")]
        public Vector3 ranchHome;
        [System.NonSerialized] public RanchHerd herd;
        /// <summary>0 (bolts from you) to 1 (lets you ride). Petting alone gets it there; treats and hay speed it up (B412).</summary>
        public float Trust { get; private set; }
        public bool Tamed { get; private set; } = true;
        /// <summary>One of your own horses: not wild, or a wild one that has a home (the ranch, or the sea for a
        /// mer-horse, which can never be ridden home; user, Dec 27, 2026: "can't fully tame a merhorse?").</summary>
        public bool Yours => !wild || (Tamed && (AtRanch || seaOnly));
        public bool AtRanch { get; private set; } = true;
        float fleeUntil;
        Renderer[] skins;

        string WildKey => "ranch_wild_" + gameObject.name;
        string StallKey => "ranch_stall_" + gameObject.name;
        /// <summary>Number of this horse's stall in the barn, or 0 when it has none.</summary>
        public int StallNumber { get; private set; }
        float roamRadius;

        /// <summary>Foaling and young foals (Backlog.Breeding, B1514). held: stands where it is put and does not
        /// wander. keepIn: stays in its stall, so it can't be led, called or turned out. stepping: steps round on the
        /// spot while it is moved a little. lying: 0 on its feet, 1 lying down (Backlog.HorseLying).</summary>
        [System.NonSerialized] public bool held, keepIn, stepping;
        [System.NonSerialized] public float lying;

        /// <summary>The horse was left in this stall: it is the horse's own from now on.</summary>
        public void TakeStall(RanchStall stall)
        {
            StallNumber = stall.number;
            RanchStore.SetInt(StallKey, stall.number);
            if (wild && Tamed && !AtRanch)
            {
                AtRanch = true;                                   // a stall is a home at the ranch
                RanchStore.SetInt(WildKey, 1);
            }
            RanchStore.Flush();
            home = stall.transform.position;
            homeRadius = 0.8f;
        }

        /// <summary>True when this wild horse was brought home in an earlier game.</summary>
        public bool LoadTamed()
        {
            if (!wild) return true;
            bool was = RanchStore.GetInt(WildKey, 0) == 1;
            Tamed = was;
            AtRanch = was;
            Trust = was ? 1f : 0f;
            SetTack(was);
            if (was) herd = null;
            else if (RanchStore.GetInt(TameKey, 0) == 1)
            {
                // Tamed in an earlier session but not ridden home yet: it still trusts you and has left its herd.
                Tamed = true;
                Trust = 1f;
                SetTack(true);
                herd = null;
                homeRadius = 10f;
            }
            return was;
        }

        string TameKey => "ranch_tame_" + gameObject.name;

        /// <summary>Where a tamed horse that is not home yet was last seen, if it was saved.</summary>
        public bool LooseSpot(out Vector3 spot, out float yaw)
        {
            spot = Vector3.zero;
            yaw = RanchStore.GetFloat(TameKey + "_yaw", 0f);
            if (!Tamed || AtRanch || RanchStore.GetInt(TameKey + "_spot", 0) != 1) return false;
            spot = new Vector3(RanchStore.GetFloat(TameKey + "_x", 0f), 0f, RanchStore.GetFloat(TameKey + "_z", 0f));
            return true;
        }

        float looseSaveAt;

        void SaveLooseSpot()
        {
            looseSaveAt = Time.unscaledTime + 5f;
            RanchStore.SetInt(TameKey + "_spot", 1);
            RanchStore.SetFloat(TameKey + "_x", transform.position.x);
            RanchStore.SetFloat(TameKey + "_z", transform.position.z);
            RanchStore.SetFloat(TameKey + "_yaw", transform.eulerAngles.y);
        }

        /// <summary>Builds trust by an amount, up to a cap.</summary>
        public void Befriend(float amount, float cap)
        {
            cap = Mathf.Min(cap, trustCap);
            bool was = Trust >= 0.999f;
            if (Trust < cap) Trust = Mathf.Min(cap, Trust + amount);
            // Won over: you can name it on the spot (user, Dec 27, 2026: "Can't name tamed wild horses").
            if (was || Trust < 0.999f || !wild || askedName || Needs == null || Needs.Named || !Application.isPlaying) return;
            askedName = true;
            NameBox.AskHorse(this, Needs.displayName + " trusts you now. What will you name this horse?", false, null, "Not now");
        }

        bool askedName;

        /// <summary>Set by Backlog.MerHorses (B1537). trustCap: strokes and land food can't win more trust than
        /// this (a mer-horse needs its own treats). seaOnly: it can't be sent to a stall. seaPace: above 0, it keeps every
        /// gait under the sea and swims them this many times faster; other horses stay at a trot's pace there.</summary>
        [System.NonSerialized] public float trustCap = 1f, seaPace;
        /// <summary>Above 0 (a mer-horse; B1819): it always swims this far off the floor, wherever it is.</summary>
        [System.NonSerialized] public float seaLift;
        [System.NonSerialized] public bool seaOnly;

        /// <summary>Saddle, bridle and shoes: a wild horse wears none until it is tamed.</summary>
        public void SetTack(bool on)
        {
            foreach (var r in GetComponentsInChildren<Renderer>(true))
            {
                // The other sets and the martingale only come off here: the tack room (Backlog.BarnChores) puts on the
                // set this horse wears, and all of them at once would lie on top of each other.
                if (on && (r.gameObject.name.StartsWith("Tack_") || r.gameObject.name == "Martingale")) continue;
                var mats = r.sharedMaterials;
                if (mats.Length == 0) continue;
                bool allTack = true;
                foreach (var m in mats)
                {
                    string n = m != null ? m.name.ToLowerInvariant() : "";
                    if (!n.Contains("tack") && !n.Contains("shoe")) allTack = false;
                }
                if (allTack) r.gameObject.SetActive(on);
            }
        }

        /// <summary>First ride: the horse leaves its herd for good.</summary>
        public void Tame()
        {
            if (Tamed) return;
            SetTack(true);
            Tamed = true;
            Trust = 1f;
            herd = null;
            homeRadius = 10f;
            RanchStore.SetInt(TameKey, 1);
            SaveLooseSpot();
            RanchStore.Flush();
        }

        /// <summary>A sea horse's home is the sea: takes away a ranch stall it was once sent to by mistake (user, Dec 27,
        /// 2026: "it said merhorses couldn't go to city - but they're in the ranch stable"; B1824). It stays tame.</summary>
        public void SeaHome()
        {
            if (!wild) return;
            AtRanch = false;
            StallNumber = 0;
            RanchStore.SetInt(WildKey, 0);
            RanchStore.SetInt(StallKey, 0);
            if (Tamed) RanchStore.SetInt(TameKey, 1);
            herd = null;
        }

        /// <summary>Ridden to the ranch: it has a home now, also in later games.</summary>
        public bool TryAdopt()
        {
            if (!wild || !Tamed || AtRanch) return false;
            Vector3 d = transform.position - ranchHome;
            d.y = 0f;
            if (d.magnitude > 45f) return false;
            AtRanch = true;
            RanchStore.SetInt(WildKey, 1);
            RanchStore.Flush();
            return true;
        }

        /// <summary>Something rushed the herd: canter to a place away from it.</summary>
        public void Startle(Vector3 to)
        {
            if (Ridden) return;
            wanderGoal = to;
            wandering = true;
            grazing = false;
            toTrough = false;
            fleeUntil = Time.time + 7f;
            Trust = Mathf.Max(0f, Trust - 0.15f);
        }

        /// <summary>Far-away herd horses stop thinking and animating, and farther yet are not drawn.</summary>
        public void SetDetail(bool awake, bool shown)
        {
            if (Ridden) return;
            enabled = awake;
            if (animator != null) animator.enabled = awake;
            if (skins != null) foreach (var r in skins) if (r != null) r.enabled = shown;
        }

        // Only the horse you ride or lead is posed and skinned while the camera looks elsewhere. The ranch, sale and
        // market horses were built to do so always, up to 600 m away behind your back, which cost the phone heat for
        // nothing (B1728). Wild and travelers' horses have been like this since they were made.
        Animator culledFor;
        bool culledFull;

        void FitCulling()
        {
            bool full = Ridden || Leader != null;
            if (animator == null || (culledFor == animator && culledFull == full)) return;
            culledFor = animator; culledFull = full;
            animator.cullingMode = full ? AnimatorCullingMode.AlwaysAnimate : AnimatorCullingMode.CullUpdateTransforms;
            foreach (var smr in animator.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.updateWhenOffscreen = full;
        }

        CharacterController body;
        Animator animator;
        RanchStation trough;
        Vector3 finalGoal;
        bool viaDoor;
        bool toTrough;
        Vector3 safeSpot;
        float safeAt;
        float eatUntil;
        float heading, steer, fallSpeed, lean, pitchTilt, groundedAt;
        float leanYaw, yawSmooth;
        bool leanSeen;
        float surge, surgeSpeed;
        bool surgeSeen;
        int shownGait = 1;
        float wetUntil, sipAt;
        bool seaDrinking, troughDrinking;

        /// <summary>True when the horse's muzzle is over the trough: close, facing it, and on the same side of the
        /// stall walls (not from inside a stall).</summary>
        bool AtTrough(Transform at, float reach)
        {
            Vector3 muzzle = transform.position + transform.forward * 1.1f;
            Vector3 d = at.position - muzzle;
            d.y = 0f;
            if (d.magnitude > Mathf.Max(1.6f, reach * 0.75f)) return false;
            Vector3 ahead = at.position - transform.position;
            ahead.y = 0f;
            return Vector3.Dot(ahead.normalized, transform.forward) > 0.2f && !InStall;
        }
        /// <summary>Counts the drinks taken from the sea, so the rider can be told.</summary>
        public int SeaSips { get; private set; }
        /// <summary>True in the sea and for a few seconds after leaving it.</summary>
        public bool AtWater => Time.time < wetUntil;
        float strideTempo = 1f, neckBend, straight;
        Transform[] neck;
        float restUntil;
        float amble;
        Vector3 wanderGoal;
        bool wandering, grazing;
        int layerMask;

        static readonly int SpeedId = Animator.StringToHash("Speed");
        static readonly int TurnId = Animator.StringToHash("Turn");
        static readonly int GrazeId = Animator.StringToHash("Graze");
        static readonly int BackingId = Animator.StringToHash("Backing");
        static readonly int BackRateId = Animator.StringToHash("BackRate");

        static readonly int JumpRateId = Animator.StringToHash("JumpRate");
        static readonly int HaltingId = Animator.StringToHash("Halting");

        // Hard halt (B1000): pulled up to a halt from a canter or faster, the horse plays the model's own RunStop clip,
        // hind legs planted under it and the front end coming up, and stops within about half the clip instead of
        // rolling down through trot and walk. haltClip is the clip's length in seconds (0 when the model has none).
        float haltClip, haltClock, haltRate;
        RuntimeAnimatorController haltCtrl;
        bool halting;
        /// <summary>True while the horse is in a hard halt (the rider sits deep and braces).</summary>
        public bool HardHalting => halting;

        // The jump is a clip that carries its own rise, tuck and landing (times in seconds at the clip's own
        // pace, set by the scene builder from the horse's data file). The body stays on the ground track and
        // passes the rails while the clip is in the air; there is no second, physical hop on top.
        public float jumpClipSpeed = 5f, jumpStart = 0f, jumpTakeoff = 1f, jumpAir = 0.4f, jumpLength = 2f;
        public bool Airborne { get; private set; }
        public bool Jumping { get; private set; }
        float jumpClock, jumpRate, jumpPace;
        Collider[] rails = new Collider[0];
        static readonly RaycastHit[] sweep = new RaycastHit[24];

        /// <summary>Distance before a jump at which takeoff puts the middle of the flight over the rails.</summary>
        public float JumpDistance => jumpClipSpeed * (jumpTakeoff - jumpStart + jumpAir * 0.5f);

        /// <summary>Jump from a trot or faster. Returns false when the horse is too slow or already jumping.</summary>
        /// <summary>The jump the ridden horse is coming at (within 16 m, straight ahead), or null.</summary>
        public RanchJump JumpAhead { get; private set; }
        /// <summary>Meters to that jump's rails.</summary>
        public float JumpAheadDistance { get; private set; }
        /// <summary>How far from the ideal takeoff point a clean jump may start, in meters.</summary>
        public const float CleanWindow = 0.9f;
        /// <summary>This horse's own window: wider for a trained jumper (HorseNeeds.jumping).</summary>
        public float JumpWindow => CleanWindow * (Needs != null ? Needs.JumpFactor : 1f) * jumpBoost;
        /// <summary>Counts jumps taken at a RanchJump; LastJumpClean and LastJumpError describe the latest.</summary>
        public int JumpsTaken { get; private set; }
        /// <summary>The fence of the latest jump.</summary>
        public RanchJump LastJump { get; private set; }
        public bool LastJumpClean { get; private set; }
        /// <summary>Meters from the ideal takeoff: positive took off too early, negative too late.</summary>
        public float LastJumpError { get; private set; }
        RanchJump knockAt;

        /// <summary>True when the rider asked for the latest jump; false when the horse took the fence by itself.</summary>
        public bool LastJumpTimed { get; private set; }
        /// <summary>Why the latest Jump() did nothing, in words for the rider.</summary>
        public string JumpNote { get; private set; }
        /// <summary>A press this far before the green zone is ignored instead of wasting the jump in front of the fence.</summary>
        public const float EarlyReach = 3f;

        public bool Jump() { return Jump(true); }

        bool Jump(bool asked)
        {
            JumpNote = null;
            if (HeldAtStart) return false;
            if (cart != null) { JumpNote = "No jumping with the cart behind you."; return false; }
            if (Jumping || animator == null || (!body.isGrounded && Time.time - groundedAt > 0.3f)) return false;
            // The Jump button jumps at once (user, Dec 22, 2026; B469): from any pace, the horse springs forward
            // into the jump and carries on at a canter. Only the horse's own jumps still need a trot or more.
            if (Speed < gaitSpeeds[2] * 0.8f)
            {
                if (!(asked && Ridden && !Swimming)) { JumpNote = "Pick up a trot or faster to jump."; return false; }
                if (Gait < 3 && MaxGait >= 3) Gait = 3;
            }
            // A press well before the fence is a jump on the flat: it does not count against that fence.
            if (JumpAhead != null && !(asked && JumpAheadDistance - JumpDistance > JumpWindow + EarlyReach))
            {
                // Takeoff too far out or too close in and a rail comes down.
                float error = JumpAheadDistance - JumpDistance;
                LastJumpError = error;
                LastJumpClean = Mathf.Abs(LastJumpError) <= JumpWindow;
                LastJumpTimed = asked;
                if (LastJumpClean && asked && Ridden && Needs != null) Needs.TrainJumping(0.012f);
                knockAt = LastJumpClean ? null : JumpAhead;
                LastJump = JumpAhead;
                JumpsTaken++;
            }
            // A clean jump visibly clears the top rail (user, Dec 23: "clearly jump over them if you don't knock
            // them down"): the body is carried up over the fence by what the clip's own arc lacks. A knocked rail
            // gets no lift, so the legs are seen to hit it.
            jumpLift = 0f;
            if (JumpAhead != null && LastJumpClean)
                jumpLift = Mathf.Clamp(JumpAhead.TopY - transform.position.y - 0.55f, 0.12f, 0.6f);
            // Out on the land a ridden horse jumps what lies ahead too: a fallen log, a rock, a paddock fence or a
            // hedge up to about 4 ft, met at the right distance (B1223). The horse passes over it in the clip's flight.
            if (JumpAhead == null && asked && Ridden && FindWildJump(out float wildTop))
            {
                jumpLift = Mathf.Clamp(wildTop - 0.55f, 0.12f, 0.6f);
                foreach (var w in wildCols) if (w != null) Physics.IgnoreCollision(body, w, true);
                WildJumps++;
            }
            Jumping = true;
            jumpPace = Mathf.Clamp(Speed, jumpClipSpeed * 0.9f, jumpClipSpeed * 1.35f);
            jumpRate = jumpPace / Mathf.Max(0.1f, jumpClipSpeed);
            jumpClock = jumpStart;
            animator.SetFloat(JumpRateId, jumpRate);
            animator.CrossFadeInFixedTime("Jump", 0.03f, 0, jumpStart);
            foreach (var rail in rails) if (rail != null) Physics.IgnoreCollision(body, rail, true);
            // A fence of a far place that was switched off when this horse started is not among its rails (B1690).
            if (JumpAhead != null)
                foreach (var part in JumpAhead.GetComponentsInChildren<Collider>())
                    if (System.Array.IndexOf(rails, part) < 0)
                    {
                        System.Array.Resize(ref rails, rails.Length + 1);
                        rails[rails.Length - 1] = part;
                        Physics.IgnoreCollision(body, part, true);
                    }
            return true;
        }

        void UpdateJump(float dt)
        {
            if (!Jumping)
            {
                // Coming at a jump: the rider picks the takeoff (the player's timing bar). Left too late, the
                // horse takes off by itself, close in, and brings a rail down.
                JumpAhead = null;
                if (Ridden && Gait >= 2 && Speed >= gaitSpeeds[2] * 0.8f)
                {
                    // A wide sweep, and the nearest fence in it: a thin ray missed the rails when the line was a
                    // little off, and stopped at rising ground in front of them (B413).
                    int found = Physics.SphereCastNonAlloc(transform.position + Vector3.up * 0.75f, 0.45f, transform.forward, sweep,
                        16f, layerMask, QueryTriggerInteraction.Ignore);
                    float nearest = float.MaxValue;
                    Vector3 face = Vector3.zero;
                    for (int i = 0; i < found; i++)
                    {
                        if (sweep[i].collider == null || sweep[i].distance <= 0f || sweep[i].distance >= nearest) continue;
                        var jump = sweep[i].collider.GetComponentInParent<RanchJump>();
                        if (jump == null) continue;
                        nearest = sweep[i].distance;
                        JumpAhead = jump;
                        face = -sweep[i].normal;
                    }
                    if (JumpAhead != null)
                    {
                        JumpAheadDistance = nearest;
                        // The horse squares itself to the fence over the last strides.
                        face.y = 0f;
                        if (nearest < 10f && face.sqrMagnitude > 0.25f)
                        {
                            float off = Mathf.DeltaAngle(heading, Mathf.Atan2(face.x, face.z) * Mathf.Rad2Deg);
                            if (Mathf.Abs(off) < 35f) heading += Mathf.Clamp(off, -22f * dt, 22f * dt);
                        }
                        // Not asked by the middle of the green: the horse takes the fence by itself, cleanly.
                        // A timed press earns more (the player's note and the show score).
                        if (nearest < JumpDistance - JumpWindow * 0.5f && nearest > JumpDistance - 2.4f) Jump(false);
                    }
                }
                return;
            }
            jumpClock += dt * jumpRate;
            Airborne = jumpClock >= jumpTakeoff && jumpClock <= jumpTakeoff + jumpAir;
            if (knockAt != null && jumpClock >= jumpTakeoff + jumpAir * (LastJumpError > 0f ? 0.8f : 0.35f))
            {
                // Early takeoff: the hind legs catch it coming down. Late: the fore legs hit it going up.
                knockAt.Knock(transform.forward, Speed);
                knockAt = null;
            }
            if (jumpClock >= jumpLength * 0.9f)
            {
                Jumping = false;
                Airborne = false;
                foreach (var rail in rails) if (rail != null) Physics.IgnoreCollision(body, rail, false);
                foreach (var w in wildCols) if (w != null) Physics.IgnoreCollision(body, w, false);
                wildCols.Clear();
            }
        }

        // ------------------------------------------------------------------ jumps out on the land (B1223)
        readonly System.Collections.Generic.List<Collider> wildCols = new System.Collections.Generic.List<Collider>();
        /// <summary>Jumps taken over logs, rocks and fences outside the arenas.</summary>
        public int WildJumps { get; private set; }
        /// <summary>The tallest thing a horse jumps outside an arena, in meters over the hooves.</summary>
        public const float WildJumpMax = 1.3f;

        /// <summary>Something to jump straight ahead, where the flight of a jump started now passes over it: its
        /// height over the hooves, and its colliders in <see cref="wildCols"/>. Public for the build checks.</summary>
        public bool FindWildJump(out float top)
        {
            top = 0f;
            wildCols.Clear();
            Vector3 fwd = transform.forward;
            fwd.y = 0f;
            if (fwd.sqrMagnitude < 1e-4f) return false;
            fwd.Normalize();
            Vector3 feet = transform.position;
            float reach = JumpDistance + 2f, near = float.MaxValue;
            Collider hitCol = null;
            foreach (float up in new[] { 0.6f, 1.0f })
            {
                int n = Physics.SphereCastNonAlloc(feet + Vector3.up * up, 0.3f, fwd, sweep, reach, layerMask, QueryTriggerInteraction.Ignore);
                for (int i = 0; i < n; i++)
                {
                    var c = sweep[i].collider;
                    if (c == null || sweep[i].distance <= 0f || sweep[i].distance >= near || c is TerrainCollider) continue;
                    if (c.transform.IsChildOf(transform) || c.GetComponentInParent<CharacterController>() != null || c.GetComponentInParent<RanchHorse>() != null) continue;
                    near = sweep[i].distance;
                    hitCol = c;
                }
                if (hitCol != null) break;
            }
            // Too close in, the flight would come down beyond it: no jump over it from here.
            if (hitCol == null || near < JumpDistance - 2.5f) return false;
            float face = near + 0.3f, past = -1f, topY = float.MinValue;
            for (float k = 0.02f; k <= 3f; k += 0.12f)
            {
                Vector3 p = feet + fwd * (face + k) + Vector3.up * 2.8f;
                if (!Physics.Raycast(p, Vector3.down, out RaycastHit dn, 4f, layerMask, QueryTriggerInteraction.Ignore)) return false;
                if (dn.collider is TerrainCollider || dn.point.y < feet.y + 0.25f) { past = k; break; }
                topY = Mathf.Max(topY, dn.point.y);
                if (!wildCols.Contains(dn.collider)) wildCols.Add(dn.collider);
            }
            if (past < 0f || topY == float.MinValue) { wildCols.Clear(); return false; }
            top = topY - feet.y;
            if (top < 0.3f || top > WildJumpMax) { wildCols.Clear(); return false; }
            // Room to land: ground not far up or down a couple of meters past it, and nothing standing there.
            Vector3 lp = feet + fwd * (face + past + 2f);
            if (!Physics.Raycast(lp + Vector3.up * 2f, Vector3.down, out RaycastHit g, 4.5f, layerMask, QueryTriggerInteraction.Ignore)
                || Mathf.Abs(g.point.y - feet.y) > 1.2f
                || Physics.CheckCapsule(g.point + Vector3.up * 0.55f, g.point + Vector3.up * 1.7f, 0.4f, layerMask, QueryTriggerInteraction.Ignore))
            {
                wildCols.Clear();
                return false;
            }
            // Nothing standing over it: a tall one-sided wall is missed by the rays from above, which find only its foot
            // (a person went through one that way, B1572).
            int m = Physics.CapsuleCastNonAlloc(feet + Vector3.up * (top + 0.75f), feet + Vector3.up * (top + 1.5f), 0.3f, fwd, sweep,
                face + past + 2f, layerMask, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < m; i++)
            {
                var c = sweep[i].collider;
                if (c == null || sweep[i].distance <= 0f || c is TerrainCollider || c.transform.IsChildOf(transform)
                    || c.GetComponentInParent<CharacterController>() != null || c.GetComponentInParent<RanchHorse>() != null) continue;
                wildCols.Clear();
                return false;
            }
            if (!wildCols.Contains(hitCol)) wildCols.Add(hitCol);
            return true;
        }

        /// <summary>Tints the coat materials of this horse only (herd horses share models and materials).</summary>
        public void ApplyCoat()
        {
            skins = GetComponentsInChildren<Renderer>(true);
            Texture2D tex = null;
            Color hair = Color.white;
            if (coatNames != null && coatIndex >= 0 && coatIndex < coatNames.Length)
            {
                if (coatTextures != null && coatIndex < coatTextures.Length) tex = coatTextures[coatIndex];
                if (coatTints != null && coatIndex < coatTints.Length) coatTint = coatTints[coatIndex];
                if (hairTints != null && coatIndex < hairTints.Length) hair = hairTints[coatIndex];
            }
            if (coatTint != Color.white || tex != null || hair != Color.white)
            {
                var block = new MaterialPropertyBlock();
                foreach (var r in skins)
                {
                    var mats = r.sharedMaterials;
                    for (int i = 0; i < mats.Length; i++)
                    {
                        if (mats[i] == null) continue;
                        string mn = mats[i].name.ToLowerInvariant();
                        bool isCoat = mn.Contains("coat"), isHair = mn.Contains("hair");
                        if (!isCoat && !(isHair && hair != Color.white)) continue;
                        r.GetPropertyBlock(block, i);
                        Color c = mats[i].HasProperty("_BaseColor") ? mats[i].GetColor("_BaseColor") : Color.white;
                        block.SetColor("_BaseColor", c * (isCoat ? coatTint : hair));
                        if (isCoat && tex != null) block.SetTexture("_BaseMap", tex);
                        r.SetPropertyBlock(block, i);
                    }
                }
            }
        }

        void Start()
        {
            if (GetComponent<RanchHoofIK>() == null) gameObject.AddComponent<RanchHoofIK>();     // hooves on hills (B518)
            if (GetComponent<RanchHorseFace>() == null) gameObject.AddComponent<RanchHorseFace>();   // blinks and ears (B656)
            if (GetComponent<RanchHorseRest>() == null) gameObject.AddComponent<RanchHorseRest>();   // resting a hind leg (B1002)
            // "Jump is still delayed" (user, Dec 23, 2026; B621): the clips gather for up to 0.58 s before the
            // forelegs leave the ground. Start no more than 0.2 s before takeoff, so the horse is in the air at once.
            // Still "too slow after you hit the button" with 0.2 s (user, Dec 23, build 510): now the clip starts
            // just 0.06 s before the forelegs leave the ground.
            jumpStart = Mathf.Max(jumpStart, jumpTakeoff - 0.06f);
            body = GetComponent<CharacterController>();
            body.minMoveDistance = 0f;   // the default drops moves under a millimeter, which is every first step
            animator = GetComponentInChildren<Animator>();
            FindHaltClip();
            Needs = GetComponent<HorseNeeds>();
            FindNeck();
            foreach (var st in FindObjectsByType<RanchStation>(FindObjectsSortMode.None))
                if (st.kind == RanchStation.Kind.Trough) trough = st;
            var jumps = FindObjectsByType<RanchJump>(FindObjectsSortMode.None);
            var found = new System.Collections.Generic.List<Collider>();
            foreach (var j in jumps) found.AddRange(j.GetComponentsInChildren<Collider>());
            rails = found.ToArray();
            if (wild && coatNames != null && coatNames.Length > 0)
            {
                // Herd colors are drawn fresh for each new game and then stay with the horse.
                int saved = RanchStore.GetInt("ranch_coat_" + gameObject.name, -1);
                if (saved < 0 || saved >= coatNames.Length)
                {
                    saved = Random.Range(0, coatNames.Length);
                    RanchStore.SetInt("ranch_coat_" + gameObject.name, saved);
                }
                coatIndex = saved;
                if (Needs != null && !Needs.Named) Needs.displayName = (coatNames[coatIndex] + " " + kind).Trim();
            }
            ApplyCoat();
            if (home == Vector3.zero) home = transform.position;
            roamRadius = homeRadius;
            // A horse with a stall starts the day in it.
            StallNumber = RanchStore.GetInt(StallKey, 0);
            var ownStall = StallNumber > 0 && Tamed && AtRanch ? RanchStall.Numbered(StallNumber) : null;
            if (ownStall != null)
            {
                body.enabled = false;
                transform.SetPositionAndRotation(ownStall.transform.position + Vector3.up * 0.1f, ownStall.transform.rotation);
                body.enabled = true;
                home = ownStall.transform.position;
                homeRadius = 0.8f;
            }
            heading = transform.eulerAngles.y;
            safeSpot = transform.position + Vector3.up * 0.2f;
            restUntil = Time.time + Random.Range(3f, 7f);
            layerMask = ~0;
        }

        // ---------------------------------------------------------------- rider
        public void Mount()
        {
            CancelStall();
            staying = null;
            Backing = false;
            Ridden = true;
            Tame();
            fleeUntil = 0f;
            wandering = false;
            grazing = false;
            Gait = 0;
            steer = 0f;
        }

        public void Dismount()
        {
            CancelStall();
            Backing = false;
            Sprinting = false;
            Ridden = false;
            Gait = 0;
            steer = 0f;
            home = transform.position;
            if (roamRadius > 0f) homeRadius = roamRadius;
            restUntil = Time.time + Random.Range(6f, 12f);
        }

        /// <summary>The turn being asked for now, -1 (left) to 1 (right).</summary>
        public float Steering => steer;

        /// <summary>Rider input: steer is -1 (left) to 1 (right).</summary>
        public void Steer(float amount)
        {
            if (route != null) { if (Mathf.Abs(amount) > 0.6f) CancelStall(); else return; }     // a firm steer takes the horse back
            steer = Mathf.Clamp(amount, -1f, 1f);
        }

        /// <summary>Top gait right now: a hungry or thirsty horse will canter but not gallop.</summary>
        // "If hungry or thirsty, just can't sprint" (user, Dec 23, 2026; B620): every gait up to the gallop works
        // whatever the horse's needs; only the sprint needs a fed and watered horse.
        public int MaxGait => cart != null ? Mathf.Min(Jobs.HorseCart.MostGait, gaitSpeeds.Length - 1) : gaitSpeeds.Length - 1;
        /// <summary>The cart it is hitched to (the cart driver job, B1812), or null. In the shafts it does not gallop, jump or step back.</summary>
        [System.NonSerialized] public Jobs.HorseCart cart;
        /// <summary>False while the horse is too hungry or thirsty to sprint.</summary>
        public bool CanSprint => Needs == null || Needs.Fit || RaceSprint;
        /// <summary>True during a race lap or barrel round (set by RanchRace): the horse can always sprint there, hungry
        /// or thirsty or not (user, Dec 25, 2026, B1214: "need to always be able to sprint when doing a race competition -
        /// regardless of hungry/thirsty"), but an unfit horse's sprint runs out sooner ("if hungry/thirsty, sprint resets
        /// faster, though"): it lasts UnfitSprintShare as long.</summary>
        public static bool RaceSprint;
        public const float UnfitSprintShare = 0.6f;
        /// <summary>Held on the start line until this time (B1213: "should not be able to move in a jumping competition
        /// before time starts"): no pace, no turning, no rein back and no jump. Set by the shows when Start is pressed.</summary>
        [System.NonSerialized] public float holdUntil;
        public bool HeldAtStart => Ridden && !Jumping && Time.time < holdUntil;

        /// <summary>The end of a competition: the horse pulls up by itself and stands a moment (user, Dec 25, 2026,
        /// B1582: "horses should automatically stop at finish gate of all competitions"). From a canter or gallop it
        /// sits down into the hard halt, so it stops within a few metres of the line.</summary>
        public void PullUp()
        {
            if (!Ridden) return;
            Sprint(false);
            Backing = false;
            Gait = 0;
            holdUntil = Time.time + 2.5f;
        }

        /// <summary>What the chest last ran up against, and when (RanchRace: a barrel hit).</summary>
        public Collider Bumped { get; private set; }
        public float BumpedAt { get; private set; } = -10f;
        /// <summary>Barrel horse turns (B1215: "tight turns don't work well in barrel racing"): set by RanchRace during a
        /// barrel round. At a lope or gallop a full rein then turns on a circle of about BarrelRadius meters, the way a
        /// barrel horse wraps a barrel, and the horse rates (checks its speed) into the turn.</summary>
        public static bool BarrelTurns;
        public const float BarrelRadius = 3.2f;

        public void StepGait(int delta)
        {
            CancelStall();
            // Slower from a halt is a rein back: the horse steps backward until asked to stop (B454).
            if (HeldAtStart) { Gait = 0; Backing = false; Sprinting = false; return; }
            if (delta < 0 && Gait == 0 && Ridden && !Swimming && !Jumping) { Backing = cart == null; return; }
            if (Backing) { Backing = false; if (delta > 0) return; }          // faster from a rein back is a halt
            Gait = Mathf.Clamp(Gait + delta, 0, MaxGait);
            if (delta < 0) Sprinting = false;
        }

        /// <summary>True while the horse turns round on the spot (it steps round at a slow walk).</summary>
        public bool Pivoting => stepping || (routeField && Speed < 0.3f && Mathf.Abs(routeTurn) > 12f) || Mathf.Abs(pivot) > 0.15f || (Ridden || route != null || Time.time < turnAwayUntil) && Speed < 0.3f && !Backing && !Jumping && !Swimming && !grazing && (Mathf.Abs(steer) > 0.15f || (Ridden && Mathf.Abs(spin) > 1f));

        // Turn on the haunches (user, Dec 26, 2026, B1724: "Horse needs to be able to pivot while walking or halt").
        // At a halt any rein turns the horse in place. At a walk the rein held over all the way for a moment does: the
        // walk shortens to almost nothing and the forehand steps round the hindquarters; let the rein back and it walks
        // on. Less rein at a walk is the ordinary curve.
        const float PivotRate = 85f, PivotRein = 0.85f, PivotAfter = 0.3f, PivotBack = 0.5f;
        float pivot, fullRein;

        /// <summary>How hard the ridden horse is turning on its haunches: -1 (left) to 1 (right), 0 when it is not.</summary>
        public float Pivot => pivot;

        void StepPivot(float dt)
        {
            fullRein = Mathf.Abs(steer) >= PivotRein ? fullRein + dt : 0f;
            bool can = Ridden && route == null && Gait <= 1 && Speed < gaitSpeeds[1] * 1.25f && !Backing && !Jumping && !halting && !Swimming && !UnderSea
                && !HeldAtStart && paceOverride < 0f && Mathf.Abs(spin) < 1f;
            float ask = !can ? 0f : Gait == 0 ? (Speed < 0.4f ? steer : 0f) : fullRein >= PivotAfter ? steer : 0f;
            // It eases in and out: a horse shifts its weight back before the forehand swings.
            pivot = Mathf.MoveTowards(pivot, ask, (ask == 0f ? 4f : 2.8f) * dt);
        }

        static readonly Collider[] beside = new Collider[8];

        // Something the shoulder would swing into: a fence, a wall, another horse. What it already touches does not
        // count, so a horse standing at a rail can still turn away from it.
        bool ShoulderBlocked(Vector3 from, Vector3 to)
        {
            float r = bodyRadius * 0.7f;
            int n = Physics.OverlapSphereNonAlloc(to, r, beside, layerMask, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++)
            {
                var c = beside[i];
                if (c == null || c is TerrainCollider || c.transform.IsChildOf(transform)) continue;
                if (c is MeshCollider m && !m.convex) { if (!Physics.CheckSphere(from, r, layerMask, QueryTriggerInteraction.Ignore)) return true; continue; }
                if ((c.ClosestPoint(from) - from).sqrMagnitude > r * r) return true;
            }
            return false;
        }

        // Turns by this many degrees about a point under the haunches, half a metre behind the middle.
        void SwingForehand(float degrees)
        {
            Vector3 old = Quaternion.Euler(0f, heading, 0f) * Vector3.forward, now = Quaternion.Euler(0f, heading + degrees, 0f) * Vector3.forward;
            float size = Mathf.Max(0.3f, transform.lossyScale.y);
            float pivotBack = cart != null ? cart.AxleBehind / size : PivotBack;      // in the shafts it steps around the cart's wheels (B1812)
            Vector3 haunch = transform.position - old * (pivotBack * size), up = Vector3.up * size;
            float reach = (chestAhead - bodyRadius + pivotBack) * size;
            // looked for a hand's breadth further round, so it stops before the fence and not in it
            Vector3 ahead = Quaternion.Euler(0f, heading + degrees + Mathf.Sign(degrees) * 6f, 0f) * Vector3.forward;
            if (ShoulderBlocked(haunch + old * reach + up, haunch + ahead * reach + up)) return;
            heading += degrees;
            if (body != null && body.enabled) body.Move((now - old) * (pivotBack * size));
        }

        /// <summary>True while the ridden horse is stepping backward.</summary>
        public bool Backing { get; private set; }

        /// <summary>True when the horse stands in a stall of the home barn.</summary>
        public bool InStall
        {
            get
            {
                var barn = RanchBarn.Home;
                return barn != null && barn.Contains(transform.position) && Mathf.Abs(barn.transform.InverseTransformPoint(transform.position).x) > 1.6f;
            }
        }

        /// <summary>Sprint energy, 1 (fresh) to 0 (blown). A sprint spends it in about 12 seconds; it comes back
        /// quickly standing or walking, slowly at a trot, and hardly at all while still galloping.</summary>
        public float Stamina { get; private set; } = 1f;
        public bool Sprinting { get; private set; }

        /// <summary>Dressage (Backlog.Dressage, design point 40): set each frame while a move is held, reset to -1 / 1 / 0.
        /// paceOverride is the ground speed (m/s), animPace the speed the gait blend is shown at (a trot in place for
        /// piaffe), animRate the stride tempo (slow and suspended for passage), spin degrees a second (pirouette), and
        /// noSprint keeps the horse from sprinting (design point 42).</summary>
        [System.NonSerialized] public float paceOverride = -1f, animPace = -1f, animRate = 1f, spin;
        [System.NonSerialized] public bool noSprint;
        /// <summary>Horse stats (Backlog.HorseStats, design point 16): turnFactor scales how quickly the horse turns
        /// (its "turn" stat), staminaFactor how long a sprint lasts (a calm horse wastes less energy).</summary>
        [System.NonSerialized] public float turnFactor = 1f, staminaFactor = 1f;
        /// <summary>Lifts from shop items (Economy.Kit: elixirs and tack sets): gallop speed, the clean-jump window,
        /// turning, and extra points on a dressage test. All 1 (or 0) when nothing is working.</summary>
        [System.NonSerialized] public float speedBoost = 1f, jumpBoost = 1f, turnBoost = 1f, showPoints;
        /// <summary>Fills the sprint energy (Economy.Kit: power grain, energy mash, comfort stall mats).</summary>
        public void Refill() => Stamina = 1f;
        /// <summary>Shown in place of the gait name while a dressage move or collected gait is held ("Piaffe").</summary>
        [System.NonSerialized] public string styleName;
        public const float SprintPace = 1.3f, SprintSeconds = 12f;
        /// <summary>How much longer a sprint lasts than normal: 1.33 during a race lap or barrel round (user, Dec 22,
        /// 2026: "when racing, sprint needs to last longer than normal", "33% longer"; B482). Set by RanchRace.</summary>
        public static float SprintLast = 1f;

        /// <summary>Flat out, or back to a gallop. Needs a fit horse with some energy left; goes straight up to a gallop.</summary>
        public bool Sprint(bool on)
        {
            if (!on) { Sprinting = false; return true; }
            if (!Ridden || Swimming || Stamina < 0.2f || !CanSprint || HeldAtStart) return false;
            Gait = MaxGait;
            Sprinting = true;
            return true;
        }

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
            FitCulling();
            if (route != null) { if (Ridden) { Leader = null; called = false; } StallRoute(dt); }
            else if (Ridden) { Leader = null; called = false; }
            else if (held) { Leader = null; called = false; wandering = false; grazing = Time.time < eatUntil; Gait = 0; steer = 0f; }
            else if (Leader != null) { if (called) ComeToCall(); else Follow(); }
            else if (staying != null) StayClose();
            else Wander();
            if (wild && Tamed && !AtRanch && Time.unscaledTime > looseSaveAt) SaveLooseSpot();
            if (Needs != null && Tamed)
            {
                if (!RanchClock.Held) Needs.Tick(dt, Mathf.InverseLerp(0f, gaitSpeeds[gaitSpeeds.Length - 1], Speed));
                if (Gait > MaxGait) Gait = MaxGait;
            }

            // Speed eases toward the gait; horses pick up pace slower than they pull up.
            if (body.isGrounded) groundedAt = Time.time;
            UpdateJump(dt);
            float want = Jumping ? jumpPace : gaitSpeeds[Gait];
            if (Needs != null && Tamed && Gait >= 3 && !Jumping)
            {
                want *= Needs.SpeedFactor * speedBoost;
                if (Ridden && Gait == gaitSpeeds.Length - 1) Needs.TrainSpeed(dt * 0.0003f);      // about ten minutes of gallop for two points
            }
            // Sprint: faster than a gallop while the energy lasts; then the horse drops back by itself.
            if (Sprinting && (!Ridden || Swimming || noSprint || !CanSprint || Gait < gaitSpeeds.Length - 1)) Sprinting = false;
            if (Sprinting)
            {
                if (!Jumping) want *= SprintPace;
                float unfit = Needs != null && !Needs.Fit ? UnfitSprintShare : 1f;
                Stamina = Mathf.Max(0f, Stamina - dt / (SprintSeconds * SprintLast * unfit * Mathf.Max(0.5f, staminaFactor)));
                if (Stamina <= 0f) Sprinting = false;
            }
            else
            {
                float rest = Gait <= 1 ? 10f : Gait == 2 ? 22f : 60f;          // seconds for a full recharge
                Stamina = Mathf.Min(1f, Stamina + dt / rest);
            }
            // Water: wading slows the horse; past swimming depth it floats with its back at the surface and swims.
            if (Ridden || Time.time >= seaAt)
            {
                seaAt = Time.time + 0.4f;
                sea = RanchWater.SurfaceDepth(transform.position);
                seaSurface = sea > 0.01f ? Mathf.Max(0f, RanchWater.Surface(transform.position)) : 0f;   // a lake's or a river's, inland (B1222)
            }
            Swimming = sea > RanchWater.SwimDepth && !Jumping;
            // In the water a steep bank must not trap the horse: it can climb out anywhere short of a wall.
            // The bank above the waterline counts too: the easy climb lasts a few seconds after the last water.
            if (sea > 0.05f) wetUntil = Time.time + 4f;
            // Standing in shallow water, a thirsty horse of yours lowers its head and drinks (B326).
            bool drinking = Tamed && Needs != null && sea > 0.05f && !Swimming && Speed < 0.2f && Needs.thirst < 0.97f;
            if (drinking && Time.time >= sipAt)
            {
                sipAt = Time.time + 1f;
                Needs.Drink(0.1f);
                SeaSips++;
            }
            seaDrinking = drinking;
            // At a trough with water in it, a horse of yours that isn't full lowers its head and drinks, whether it
            // walked there itself, was led there or is ridden up to it (user, Dec 25, 2026, B1216: "when trough
            // filled, horse doesn't drink water"; only loose horses on their own trough trip used to drink).
            bool canDrink = !drinking && Tamed && Needs != null && !Swimming && !Jumping && Speed < 0.2f && Needs.thirst < 0.97f;
            bool atBarnTrough = canDrink && trough != null && trough.level > 0.05f && AtTrough(trough.transform, trough.reach);
            // The pasture trough is always full (a float valve), so it never runs down (B1331).
            bool atPastureTrough = canDrink && !atBarnTrough && RanchPasture.Home != null && RanchPasture.Home.water != null
                && AtTrough(RanchPasture.Home.water, 2.4f);
            troughDrinking = atBarnTrough || atPastureTrough;
            if (troughDrinking && Time.time >= sipAt)
            {
                sipAt = Time.time + 1f;
                float sip = atBarnTrough ? Mathf.Min(0.08f, trough.level) : 0.08f;
                if (atBarnTrough) trough.Take(sip * 0.5f);
                Needs.Drink(sip);
            }
            body.slopeLimit = Time.time < wetUntil ? 80f : 45f;
            if (!Jumping) want = Swimming ? Mathf.Min(want, RanchWater.SwimSpeed) : want * RanchWater.Slow(sea);
            if (paceOverride >= 0f && Ridden && !Jumping && !Swimming) want = paceOverride;
            // Hills (B518, "did we fix the horse walking on/down hills/tundra?"): a horse slows on a steep grade, up or
            // down, and picks its way down at no more than a canter. pitchTilt is the body's slope, negative uphill.
            if (!Jumping && !Swimming && Mathf.Abs(pitchTilt) > 10f)
            {
                float grade = Mathf.Abs(pitchTilt);
                want *= Mathf.Lerp(1f, pitchTilt > 0f ? 0.6f : 0.72f, Mathf.InverseLerp(10f, 26f, grade));
                if (pitchTilt > 14f && gaitSpeeds.Length > 3) want = Mathf.Min(want, gaitSpeeds[3]);
            }
            if (route != null && routePace >= 0f && !Jumping) want = Mathf.Min(want, routePace);      // the short walk through a stall turn
            bool seaSwimmer = seaPace > 0f && UnderSea;
            if (seaSwimmer) { if (Gait >= 2) want *= seaPace; }                                          // a mer-horse (B1537)
            else if (UnderSea && gaitSpeeds.Length > 2) want = Mathf.Min(want, gaitSpeeds[2]);            // swimming, not galloping
            // Wild horses amble, each at its own pace (user, Dec 23: "wild horses need to walk around a little slower",
            // "randomize that"): 52 to 80% of a walk while they wander, more when they hurry after the herd.
            if (wild && !Tamed && !Ridden && Time.time >= fleeUntil)
            {
                if (amble <= 0f) amble = Random.Range(0.52f, 0.8f);
                // Hurrying after the herd it trots properly: a slow share of a trot fell between the two gaits and showed as a
                // walk with racing legs (user, Dec 28, 2026: "they do walk a little unnaturally", B1848).
                want *= Gait <= 1 ? amble : 0.85f + (amble - 0.5f) * 0.4f;
            }
            if ((Ridden || Speed > 0.1f) && Time.time >= gripAt)
            {
                gripAt = Time.time + 0.25f;
                grip = Swimming || Jumping ? 1f : Rider.Footing.Grip(transform.position, transform);
            }
            float rate = want > Speed ? 2.6f : 4.2f;
            if (!Ridden && Time.time >= fleeUntil) rate = want > Speed ? 1.1f : 1.6f;          // a loose horse eases off and on
            if (route != null) rate = want > Speed ? 1.6f : 2.2f;
            if (seaSwimmer && Ridden) rate *= 2.2f;                                                       // off like a dolphin
            // Hard halt (B1000): asked to halt while still above a trot, the horse sits down on its hocks and stops
            // in about a second (half the RunStop clip), then steps up square for the rest of the clip.
            if (animator != null && animator.runtimeAnimatorController != haltCtrl) FindHaltClip();   // a breed swapped the model
            bool canHalt = haltClip > 0f && cart == null && Ridden && Gait == 0 && want < 0.05f && !Jumping && !Swimming && !UnderSea && !Backing
                && route == null && paceOverride < 0f && animPace < 0f && gaitSpeeds.Length > 3;
            if (!halting && canHalt && Speed > gaitSpeeds[2] * 1.15f)
            {
                halting = true;
                haltClock = 0f;
                haltRate = Speed / (haltClip * 0.5f);
            }
            if (halting)
            {
                haltClock += dt;
                if (!canHalt || haltClock >= haltClip * 0.92f) halting = false;
                else rate = haltRate;
            }
            // Rating into a barrel: a hard turn at a lope or gallop checks the pace to about 70% (B1215).
            if (BarrelTurns && Ridden && Gait >= 3 && !Jumping) want *= Mathf.Lerp(1f, 0.7f, Mathf.InverseLerp(0.4f, 1f, Mathf.Abs(steer)));
            if (HeldAtStart) want = 0f;
            StepPivot(dt);
            if (Gait == 1) want *= Mathf.Lerp(1f, 0.1f, Mathf.Abs(pivot));
            // On ice the horse picks up pace and pulls up about three times slower, and cannot sit down to a hard halt.
            if (grip < 1f) { rate *= 0.32f; halting = false; }
            Speed = Mathf.MoveTowards(Speed, want, rate * dt);

            // Tight at a walk, wide at a gallop. A halted horse can still pivot slowly.
            float turnRate = Mathf.Lerp(75f, 38f, Mathf.InverseLerp(1.5f, 11f, Speed));
            if (Speed < 0.3f) turnRate = Ridden && !Backing && !Swimming && !UnderSea ? 0f : 40f;       // ridden, StepPivot turns it in place
            // A barrel horse wraps the barrel at speed: yaw rate = speed / radius, up to 200 degrees a second.
            if (BarrelTurns && Ridden && !Swimming && !Jumping && Speed > gaitSpeeds[2])
                turnRate = Mathf.Max(turnRate, Mathf.Min(200f, Speed / BarrelRadius * Mathf.Rad2Deg));
            if (HeldAtStart) { Backing = false; Gait = 0; Sprinting = false; }
            else
            {
                // The curve gives way to the turn on the haunches as that comes in.
                if (cart != null) turnRate = Mathf.Min(turnRate, Jobs.HorseCart.TurnRate(Speed));
                heading += steer * turnRate * (1f - Mathf.Abs(pivot)) * turnFactor * turnBoost * dt;
                if (pivot != 0f) SwingForehand(pivot * PivotRate * (cart != null ? 0.3f : 1f) * turnFactor * turnBoost * dt);
                if (Ridden && !Swimming) heading += spin * dt;
            }
            transform.rotation = Quaternion.Euler(0f, heading, 0f);

            // Rein back: short steps backward at a slow walk, until asked to stop or something is behind.
            if (Backing)
            {
                if (!Ridden || Gait != 0 || Swimming || Jumping) Backing = false;
                else
                {
                    Vector3 rear = -transform.forward;
                    bool behind = Physics.SphereCast(transform.position + Vector3.up * 1.0f, bodyRadius * 0.8f, rear, out RaycastHit rearHit, 1.5f, layerMask,
                            QueryTriggerInteraction.Ignore) && !rearHit.collider.transform.IsChildOf(transform) && !(rearHit.collider is TerrainCollider);
                    if (behind) Backing = false;
                    else body.Move(rear * ReinBackPace * dt);
                }
            }

            // The body is long: stop the chest at fences before the controller capsule gets there.
            Vector3 fwd = transform.forward;
            float step = Speed * dt;
            Vector3 chest = transform.position + Vector3.up * 1.0f + fwd * (chestAhead - bodyRadius);
            if (Speed > 0.05f && Physics.SphereCast(chest, bodyRadius * 0.8f, fwd, out RaycastHit hit, step + 0.35f, layerMask,
                    QueryTriggerInteraction.Ignore) && !hit.collider.transform.IsChildOf(transform) && !(hit.collider is TerrainCollider) &&
                !(Jumping && (hit.collider.GetComponentInParent<RanchJump>() != null || wildCols.Contains(hit.collider))))
            {
                Bumped = hit.collider;
                BumpedAt = Time.time;
                Speed = Mathf.MoveTowards(Speed, 0f, 14f * dt);
                step = Mathf.Min(step, Mathf.Max(0f, hit.distance - 0.3f));
                if (Ridden && Speed < 0.4f) Gait = 0;
                if (!Ridden)
                {
                    // Loose, it stands a moment and then turns away from what is in front of it. It used to set off again at
                    // once, straight ahead, and stayed there nodding against a fence, a door post or another horse (B1847).
                    if (wandering && route == null && Leader == null && Time.time >= fleeUntil)
                    {
                        balked = true;
                        restUntil = Mathf.Max(restUntil, Time.time + Random.Range(0.8f, 2.5f));
                    }
                    wandering = false;
                }
            }

            // Grounded: press down as hard as the horse moves forward, so it follows the ground down a slope instead of
            // running off it and floating down (B518, tundra downhill). Slopes up to 45 degrees drop at most 1 m per m.
            if (body.isGrounded && fallSpeed < 0f) fallSpeed = Swimming ? -2f : -2f - Mathf.Abs(Speed) * 1.05f;
            fallSpeed -= 18f * dt;
            if (Swimming)
            {
                // Hold the back at the water's surface (the sea's at 0, or a lake's or a river's inland) with a slow
                // bob; the bed stops the body while the water is still shallow enough to stand in.
                float level = seaSurface - SwimBack + Mathf.Sin(Time.time * 1.8f) * 0.05f;
                fallSpeed = Mathf.Clamp((level - transform.position.y) * 3f, -2.5f, 2.5f);
            }
            Vector3 before = transform.position;
            // On ice the horse keeps sliding the way it was going: its travel turns toward its heading slowly.
            Vector3 travel = fwd * step;
            if (grip < 1f && !Jumping && !Swimming)
            {
                slideVel = Vector3.MoveTowards(slideVel, fwd * (step / dt), 14f * grip * dt);
                travel = slideVel * dt;
            }
            else slideVel = fwd * (step / dt);
            // Loose and outside, it never goes into the barn on its own (B1211).
            if (route == null && !Ridden && Leader == null && !held && RanchBarn.Home != null)
            {
                travel = RanchBarn.Home.KeepOut(transform.position, travel, out bool atDoor);
                if (atDoor && Gait > 1) Gait = 1;
            }
            body.Move(travel + Vector3.up * fallSpeed * dt);
            // Over a crest or down a steep grade the controller can lose the ground for a few frames and drift down
            // through the air (the floating look on tundra hills). Within 0.6 m, set the hooves straight back down.
            if (!body.isGrounded && !Jumping && !Swimming && fallSpeed <= 0f && SnapToGround(0.6f)) fallSpeed = -2f;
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
                bool dressage = Ridden && !Jumping && !Swimming && animPace >= 0f;
                if (dressage)
                {
                    animator.SetFloat(SpeedId, animPace, 0.1f, dt);
                    animator.speed = animRate;
                }
                else
                {
                    // A horse is always in one gait. The blend shows the gait whose pace is nearest the ground
                    // speed (with a margin, so it does not flip back and forth), and the stride tempo makes up
                    // the difference, so the hooves keep pace with the ground between gaits instead of the legs
                    // showing a mix of walk and trot.
                    int topGait = gaitSpeeds.Length - 1;
                    shownGait = Mathf.Clamp(shownGait, 1, topGait);
                    while (shownGait < topGait && Speed > Mathf.Sqrt(gaitSpeeds[shownGait] * gaitSpeeds[shownGait + 1]) * 1.06f) shownGait++;
                    while (shownGait > 1 && Speed < Mathf.Sqrt(gaitSpeeds[shownGait - 1] * gaitSpeeds[shownGait]) * 0.94f) shownGait--;
                    float pace = Mathf.Max(0.1f, gaitSpeeds[shownGait]);
                    // Moving off and pulling up: the walk fades in over the first half of its pace.
                    float shown = shownGait == 1 ? pace * Mathf.SmoothStep(0f, 1f, Speed / (pace * 0.5f)) : pace;
                    if (Backing) shown = gaitSpeeds[1] * 0.6f;          // short steps while it backs
                    // Turning on the spot: a horse steps round, it does not slide round on still legs.
                    if (Pivoting) shown = gaitSpeeds[1] * 0.55f;
                    animator.SetFloat(SpeedId, shown, 0.14f, dt);
                    float tempo = Speed < pace * 0.5f ? 0.75f : Mathf.Clamp(Speed / pace, 0.68f, 1.5f);
                    // A loose horse ambling at half a walk takes slow steps: at the quicker tempo its hooves slid (B1848).
                    if (!Ridden && route == null && Leader == null && !Pivoting) tempo = Mathf.Clamp(Speed / pace, 0.5f, 1.5f);
                    strideTempo = Mathf.MoveTowards(strideTempo, tempo, 2.5f * dt);
                    animator.speed = Jumping ? 1f : strideTempo;
                    // Backing plays the rein-back clip (diagonal pairs stepping back) at the pace the body moves.
                    animator.SetBool(BackingId, Backing);
                    if (haltClip > 0f)
                    {
                        animator.SetBool(HaltingId, halting);
                        if (halting) animator.speed = 1f;          // the clip carries its own timing
                    }
                    if (Backing)
                    {
                        animator.SetFloat(BackRateId, Mathf.Clamp(ReinBackPace / Mathf.Max(0.2f, reinBackClipSpeed), 0.15f, 1f));
                        animator.speed = 1f;
                    }
                    // Under the sea the legs paddle in slow, long strokes, and no faster than a trot.
                    if (UnderSea)
                    {
                        // A mer-horse's legs do not run under it: they stay folded and paddle (Backlog.MerSwimPose).
                        animator.SetFloat(SpeedId, seaLift > 0f ? 0f : Speed > 0.3f ? gaitSpeeds[2] : 0f, 0.3f, dt);
                        animator.speed = 0.6f;
                    }
                }
                animator.SetFloat(TurnId, Mathf.Abs(spin) > 1f && Ridden ? Mathf.Sign(spin) * 0.7f : Mathf.Abs(pivot) > 0.05f ? pivot * 0.8f : Speed > 0.3f ? steer : 0f, 0.2f, dt);
                animator.SetBool(GrazeId, (grazing || seaDrinking || troughDrinking) && Speed < 0.05f);
            }
        }

        // The RunStop clip's length, when the model has one and its controller has the Halting state (B1000).
        void FindHaltClip()
        {
            haltClip = 0f;
            haltCtrl = animator != null ? animator.runtimeAnimatorController : null;
            if (animator == null || animator.runtimeAnimatorController == null) return;
            bool param = false;
            foreach (var p in animator.parameters) if (p.nameHash == HaltingId) param = true;
            if (!param) return;
            foreach (var c in animator.runtimeAnimatorController.animationClips)
                if (c != null && (c.name == "RunStop" || c.name.EndsWith("|RunStop"))) { haltClip = c.length; break; }
        }

        /// <summary>Puts the horse on a spot at a halt, facing that way (used by the horse call, Summon/HorseCall).</summary>
        public void PlaceAt(Vector3 spot, float yaw)
        {
            PlaceAt(spot);
            heading = yaw;
            transform.rotation = Quaternion.Euler(0f, heading, 0f);
            Airborne = false;
            Jumping = false;
        }

        /// <summary>Puts the horse on a spot at a halt (used by "Exit water").</summary>
        public void PlaceAt(Vector3 spot)
        {
            body.enabled = false;
            transform.position = spot;
            body.enabled = true;
            fallSpeed = 0f;
            Speed = 0f;
            sea = 0f;
            Swimming = false;
            SetSafeSpot(spot);
        }

        /// <summary>Last good ground after a jump elsewhere (cave passage, map travel): the safety net measures from it.</summary>
        public void SetSafeSpot(Vector3 spot)
        {
            safeSpot = spot + Vector3.up * 0.2f;
            safeAt = Time.time + 3f;
        }

        /// <summary>How far out from the middle of the world anyone can go, along x or z: 45 m short of the last ground,
        /// up in the mountains that close the world off (WorldBuilder.RaiseRim; B1553).</summary>
        public const float WorldEdge = 4455f;

        /// <summary>Meters past the edge of the land a rider may use (negative inside it), and the way out from there: the
        /// circle set on the player and the horses, and in the big world its square edge too.</summary>
        public static float PastEdge(Vector3 p, Vector3 center, float radius, out Vector3 outward)
        {
            Vector3 flat = p - center;
            flat.y = 0f;
            float over = flat.magnitude - radius;
            outward = flat.normalized;
            if (radius <= 1000f) return over;
            float ax = Mathf.Abs(p.x), az = Mathf.Abs(p.z), square = Mathf.Max(ax, az) - WorldEdge;
            if (square <= over) return over;
            outward = ax >= az ? new Vector3(Mathf.Sign(p.x), 0f, 0f) : new Vector3(0f, 0f, Mathf.Sign(p.z));
            return square;
        }

        void KeepOnRanch(float dt)
        {
            // Edge of the built land: push back inside, slow down, and turn the horse along the edge.
            float over = PastEdge(transform.position, boundsCenter, boundsRadius, out Vector3 outward);
            float toward = Vector3.Dot(transform.forward, outward);
            AtEdge = over > -4f && toward > 0.2f;
            // The world's edge stops a horse gently (B1553): it comes down to a trot, then a walk, over the last 40 m.
            if (boundsRadius > 1000f && over > -40f && toward > 0.2f)
            {
                int most = over > -15f ? 1 : 2;
                if (Gait > most) Gait = most;
                Speed = Mathf.MoveTowards(Speed, Mathf.Min(Speed, gaitSpeeds[most]), 9f * dt);
            }
            if (over > 0f)
            {
                body.Move(-outward * over);
                Speed = Mathf.Min(Speed, gaitSpeeds[1]);
                if (Gait > 1) Gait = 1;
                float side = Vector3.Dot(transform.right, outward) > 0f ? -1f : 1f;
                heading += side * 120f * dt;
            }
            // Safety net: anything that ever drops below the land goes back to where it lives.
            if (transform.position.y < Mathf.Min(home.y, safeSpot.y) - 40f || float.IsNaN(transform.position.y))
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

        void FindNeck()
        {
            // The neck chain, from the withers to the head, by bone name (both horse rigs name them neck and head).
            var chain = new System.Collections.Generic.List<Transform>();
            foreach (var t in GetComponentsInChildren<Transform>())
            {
                if (t.parent == null || t.name.IndexOf("head", System.StringComparison.OrdinalIgnoreCase) < 0 ||
                    t.parent.name.IndexOf("neck", System.StringComparison.OrdinalIgnoreCase) < 0) continue;
                chain.Add(t);
                for (var n = t.parent; n != null && n.name.IndexOf("neck", System.StringComparison.OrdinalIgnoreCase) >= 0; n = n.parent) chain.Add(n);
                break;
            }
            neck = chain.ToArray();
        }

        /// <summary>After the animation has posed the horse: a slight look into a real turn. Kept small (7 degrees
        /// at a walk, 4 at a gallop) and only past a clear steer: the first version bent up to 26 degrees for any
        /// small sideways push of the finger, which held the head turned sideways while riding (B322).</summary>
        float jumpLift, liftShown, strokeClock;
        /// <summary>Under the sea (the sea city): more than 3 m below the surface and not swimming at it.</summary>
        public bool UnderSea
        {
            get
            {
                if (seaLift > 0f) return true;                      // a mer-horse never leaves the sea (B1819)
                if (transform.position.y > -3f || Swimming) return false;
                if (Time.time >= underSeaAt) { underSeaAt = Time.time + 0.5f; underSea = RanchWater.SeaBed(transform.position); }
                return underSea;
            }
        }
        bool underSea;
        float underSeaAt;

        void LiftOverFence()
        {
            if (model == null || model == transform) return;
            float lift = 0f;
            // In the sea city (under the sea, where the world has no water so people can walk): the horse swims a
            // little off the sea bed, rising and sinking with its strokes (user, Dec 23: "needs to look like horse
            // is swimming in sea city"; B632).
            // The stroke keeps its own clock: as a multiple of the game time, every small change of speed threw the
            // rise and fall to another point of the stroke, which shook the horse up and down (user, Dec 27, 2026:
            // "merhorse gaits are jittery").
            bool sea = seaLift > 0f || UnderSea;
            if (sea) strokeClock += Time.deltaTime * (1.6f + Mathf.Min(Speed, 8f) * 0.2f);
            if (seaLift > 0f) lift = seaLift + Mathf.Sin(strokeClock) * 0.06f;
            else if (sea) lift = 0.45f + Mathf.Sin(strokeClock) * 0.09f;
            if (Jumping && jumpLift > 0f)
            {
                float a = jumpTakeoff - 0.08f, b = jumpTakeoff + jumpAir + 0.12f;
                float p = Mathf.InverseLerp(a, b, jumpClock);
                if (p > 0f && p < 1f) lift = jumpLift * Mathf.Sin(p * Mathf.PI);
            }
            // Added as a change on what is there (a foal's own height offset also moves this node).
            if (lift == liftShown) return;
            model.localPosition += Vector3.up * (lift - liftShown);
            liftShown = lift;
        }

        Quaternion[] neckFinal;
        bool neckFinalKept;

        /// <summary>Called last in the frame (RanchHoofIK): the neck as every script left it.</summary>
        public void NoteBonesFinal()
        {
            if (neck == null) return;
            if (neckFinal == null || neckFinal.Length != neck.Length) neckFinal = new Quaternion[neck.Length];
            for (int i = 0; i < neck.Length; i++) if (neck[i] != null) neckFinal[i] = neck[i].localRotation;
            neckFinalKept = true;
        }

        bool NeckUntouched()
        {
            if (!neckFinalKept || neckFinal == null || neckFinal.Length != neck.Length) return false;
            for (int i = 0; i < neck.Length; i++)
            {
                if (neck[i] == null) continue;
                Quaternion q = neck[i].localRotation, w = neckFinal[i];
                if (q.x != w.x || q.y != w.y || q.z != w.z || q.w != w.w) return false;
            }
            return true;
        }

        void LateUpdate()
        {
            LiftOverFence();
            if (neck == null || neck.Length == 0 || animator == null || !animator.enabled) return;
            // The Animator did not pose the neck this frame (culled, or far away): what we turned last frame is
            // still in place, and turning it again stacked up into twisted heads on the wild herds (user, Dec 23:
            // "the wild herd heads look messed up").
            if (NeckUntouched()) return;
            float dt = Time.deltaTime;
            if (dt <= 0f) return;          // paused: the animation is not re-posing the bones, so nothing may be added
            // Standing, the head is carried straight: the standing pose of the model held the head and neck off
            // to one side ("paint head is still crooked at an unnatural angle when standing", user, Dec 22, 2026;
            // B473). Each neck joint, from the withers out, is turned until the next one lies on the horse's
            // midline, on every horse; a pose that is already straight is left as it is.
            // Moving too (user, Dec 23: "When riding horse head is still angled unnaturally"): the clips carry the
            // head turned off the line at every gait, so the same pull runs while ridden, at 60%, under the small
            // look into a turn added below. The head bone itself is the last joint of the chain.
            float straightWant = Jumping || route != null ? 0f : Speed < 0.3f ? 1f : 0.6f;
            straight = Mathf.MoveTowards(straight, straightWant, dt * 2.5f);
            if (straight > 0.01f)
            {
                Vector3 mid = transform.up, side = transform.right, ahead = transform.forward;
                for (int i = neck.Length - 1; i >= 0; i--)
                {
                    Vector3 next;
                    if (i > 0) next = neck[i - 1].position;
                    else
                    {
                        // The head: toward its farthest child (the muzzle end), not the middle of all its children,
                        // which the ears and jaw pull up and back.
                        if (neck[0].childCount == 0) break;
                        next = neck[0].position;
                        float far = 0f;
                        foreach (Transform c in neck[0])
                        {
                            float d = (c.position - neck[0].position).sqrMagnitude;
                            if (d > far) { far = d; next = c.position; }
                        }
                    }
                    Vector3 v = next - neck[i].position;
                    float f = Vector3.Dot(v, ahead), l = Vector3.Dot(v, side);
                    // Only a joint that points well forward is turned about the upright. One pointing up (a head
                    // carried high by the breed's shape) has almost no forward reach, and turning it by the full
                    // angle wrenched the head round and up (user, Dec 23: "Head messed up").
                    float flat = Mathf.Sqrt(f * f + l * l), len = v.magnitude;
                    if (f < 0.03f || len < 1e-4f) continue;
                    float trust = Mathf.InverseLerp(0.45f, 0.8f, flat / len);
                    if (trust <= 0f) continue;
                    neck[i].Rotate(mid, -Mathf.Clamp(Mathf.Atan2(l, f) * Mathf.Rad2Deg, -20f, 20f) * straight * trust, Space.World);
                }
            }
            // The head looks into the turn and the neck bends with it: plainly at a walk or when turning on the spot,
            // less at speed, where a horse stays straighter through the neck.
            float hard = Mathf.InverseLerp(0.15f, 1f, Mathf.Abs(steer)) * Mathf.Sign(steer);
            float want = (Speed > 0.3f || Pivoting) && !Jumping && !grazing ? hard * Mathf.Lerp(12f, 5f, Mathf.InverseLerp(1.5f, 9f, Speed)) : 0f;
            // On the walk to its stall the head leads each turn: the neck bends well into it (B453).
            if (route != null && !Jumping) want = Mathf.Clamp(routeTurn / 50f, -1f, 1f) * 16f;
            neckBend = Mathf.Lerp(neckBend, want, 1f - Mathf.Exp(-3f * dt));
            if (Mathf.Abs(neckBend) < 0.3f) return;
            Vector3 up = transform.up;
            float each = neckBend / neck.Length;
            // From the withers outward, so each joint adds its share on top of the one before.
            for (int i = neck.Length - 1; i >= 0; i--) neck[i].Rotate(up, each, Space.World);
        }

        static readonly RaycastHit[] snapHits = new RaycastHit[8];

        /// <summary>Moves the horse down onto the ground when it is no more than reach meters below the hooves.</summary>
        bool SnapToGround(float reach)
        {
            Vector3 from = transform.position + Vector3.up * 0.4f;
            int n = Physics.RaycastNonAlloc(from, Vector3.down, snapHits, reach + 0.4f, layerMask, QueryTriggerInteraction.Ignore);
            float best = float.MaxValue;
            for (int i = 0; i < n; i++)
            {
                if (snapHits[i].collider == null || snapHits[i].collider.transform.IsChildOf(transform)) continue;
                if (snapHits[i].distance < best) best = snapHits[i].distance;
            }
            if (best == float.MaxValue) return false;
            float drop = best - 0.4f;
            if (drop < 0.02f || drop > reach) return false;
            body.Move(Vector3.down * (drop + 0.01f));
            return true;
        }

        void TiltToGround(float dt)
        {
            if (model == null) return;
            bool afloat = Swimming && !body.isGrounded;
            // Pitch with the slope under the fore and hind feet, and lean a little into turns at speed.
            Vector3 p = transform.position + Vector3.up * 1.5f;
            float want = 0f;
            if (!afloat && Physics.Raycast(p + transform.forward * 0.9f, Vector3.down, out RaycastHit a, 4f, layerMask, QueryTriggerInteraction.Ignore) &&
                Physics.Raycast(p - transform.forward * 0.9f, Vector3.down, out RaycastHit b, 4f, layerMask, QueryTriggerInteraction.Ignore))
            {
                want = -Mathf.Atan2(a.point.y - b.point.y, 1.8f) * Mathf.Rad2Deg;
            }
            // Sitting back to slow down (B787): a horse pulled up from speed drops its quarters and lifts its forehand, and
            // one sent on from a halt drops a little in front as it pushes off. Up to 6 degrees up and 2.5 down.
            float accel = dt > 0f && surgeSeen ? (Speed - surgeSpeed) / dt : 0f;
            surgeSpeed = Speed; surgeSeen = true;
            surge = Mathf.Lerp(surge, Mathf.Clamp(accel, -6f, 6f), 1f - Mathf.Exp(-5f * dt));
            if (!afloat && !Jumping) want += surge < 0f ? Mathf.Max(surge * 1.5f, -6f) : Mathf.Min(surge * 1.2f, 2.5f);
            pitchTilt = Mathf.Lerp(pitchTilt, Mathf.Clamp(want, -24f, 24f), 1f - Mathf.Exp(-6f * dt));
            // Banking (B786): a horse turning at speed leans in, by about what balances the turn (speed times turning
            // rate against gravity), taken from how fast it is really turning, not from the stick. A gallop round a
            // tight turn banks up to 20 degrees; a walk stays upright. Before, the most was 9 degrees at a flat gallop.
            float yawNow = transform.eulerAngles.y;
            float yawRate = dt > 0f && leanSeen ? Mathf.DeltaAngle(leanYaw, yawNow) / dt : 0f;
            leanYaw = yawNow; leanSeen = true;
            yawSmooth = Mathf.Lerp(yawSmooth, Mathf.Clamp(yawRate, -120f, 120f), 1f - Mathf.Exp(-6f * dt));
            float balance = Mathf.Atan(Speed * yawSmooth * Mathf.Deg2Rad / 9.81f) * Mathf.Rad2Deg;
            float wantLean = Jumping || afloat ? 0f : -Mathf.Clamp(balance * 0.75f, -20f, 20f) * Mathf.InverseLerp(1.6f, 4f, Speed);
            lean = Mathf.Lerp(lean, wantLean, 1f - Mathf.Exp(-4f * dt));
            model.localRotation = Quaternion.Euler(pitchTilt, 0f, lean);
        }

        // ---------------------------------------------------------------- into a stall (B411)
        // Turning a horse off the aisle through a stall gate by hand is fiddly, and a loose horse could not do
        // it at all. So a horse can be sent: it walks the aisle to the gate, turns square to it, walks in, and
        // turns to face the aisle. Ridden, led or loose alike; the rider stays on and can take over by steering.
        Vector3[] route;
        int routeAt;
        RanchStall routeStall;
        float routeStuck;
        Vector3 routeWas;
        int routePhase;                  // 0 on the way, 1 turning round in the stall
        float routeTurn, routePace = -1f;
        bool routeOut;                   // walking out of a stall to the aisle, not into one

        /// <summary>True while the horse is walking itself to a stall.</summary>
        public bool Stabling => route != null;
        /// <summary>Counts arrivals in a stall by GoToStall, so the player can be told.</summary>
        public int StallArrivals { get; private set; }

        public void CancelStall() { route = null; routeStall = null; routePhase = 0; routeTurn = 0f; routePace = -1f; routeOut = false; routeField = false; }

        /// <summary>Walk to this stall of the home barn and stand in it. False when it can't start now.</summary>
        public bool GoToStall(RanchStall stall)
        {
            var barn = RanchBarn.Home;
            if (stall == null || barn == null || Jumping || Swimming || body == null) return false;
            if (Leader != null) Lead(null);
            called = false;
            staying = null;
            Transform b = barn.transform;
            Vector3 me = b.InverseTransformPoint(transform.position), st = b.InverseTransformPoint(stall.transform.position);
            var points = new System.Collections.Generic.List<Vector3>();
            bool inside = barn.Contains(transform.position);
            bool inIt = inside && Mathf.Abs(me.x) > 1.6f && me.x * st.x > 0f && Mathf.Abs(me.z - st.z) < 1.2f;
            float y = st.y;
            float side = Mathf.Sign(st.x);                       // which side of the aisle the stall is on
            if (!inIt)
            {
                Vector3 start = me;
                if (!inside)
                {
                    // In through the doorway, down the middle.
                    Vector3 door = b.InverseTransformPoint(barn.DoorOutside);
                    points.Add(new Vector3(door.x, y, door.z));
                    start = new Vector3(0f, y, door.z - 1.8f);
                    points.Add(start);
                }
                else if (Mathf.Abs(me.x) > 1.6f)
                {
                    // Out of the stall it stands in, onto the aisle.
                    start = new Vector3(Mathf.Sign(me.x) * 0.4f, y, me.z);
                    points.Add(start);
                }
                // A horse does not turn a square corner. It walks up the far side of the aisle and swings into
                // the gate on a wide curve, as wide as the aisle and the distance left allow.
                float along = Mathf.Abs(start.z - st.z);
                float dir = start.z >= st.z ? 1f : -1f;
                float radius = Mathf.Clamp(along - 0.3f, 0f, 2.0f);
                if (radius >= 0.9f)
                {
                    float far = -side * Mathf.Min(1.1f, Mathf.Max(0f, radius - 0.8f));     // start of the curve, across the aisle
                    for (int k = 0; k <= 6; k++)
                    {
                        float a = k * 15f * Mathf.Deg2Rad;
                        points.Add(new Vector3(far + side * radius * (1f - Mathf.Cos(a)), y, st.z + dir * radius * (1f - Mathf.Sin(a))));
                    }
                }
                points.Add(new Vector3(side * 2.2f, y, st.z));                              // the gate
            }
            // The middle of the stall, a little to the left as the horse comes in: it turns round to its right in
            // a small circle and ends in the middle.
            points.Add(new Vector3(side * (Mathf.Abs(st.x) + 0.1f), y, st.z + side * 0.28f));
            points = Dense(b, me, points, y);
            route = points.ToArray();
            routeAt = 0;
            routeStall = stall;
            routeOut = false;
            routeStuck = 0f;
            routePhase = 0;
            routeTurn = 0f;
            routePace = -1f;
            routeWas = transform.position;
            wandering = false;
            grazing = false;
            toTrough = false;
            fleeUntil = 0f;
            Sprinting = false;
            return true;
        }

        // Points close together along the way, so the horse always has one a stride ahead to walk at.
        static System.Collections.Generic.List<Vector3> Dense(Transform b, Vector3 me, System.Collections.Generic.List<Vector3> points, float y)
        {
            var dense = new System.Collections.Generic.List<Vector3>();
            Vector3 last = me;
            last.y = y;
            foreach (var pt in points)
            {
                int steps = Mathf.Max(1, Mathf.CeilToInt(Vector3.Distance(last, pt) / 0.3f));
                for (int k = 1; k <= steps; k++) dense.Add(b.TransformPoint(Vector3.Lerp(last, pt, k / (float)steps)));
                last = pt;
            }
            return dense;
        }

        /// <summary>Walk out of the stall the horse stands in, through the gate and onto the aisle toward the barn
        /// door, and stand there (B454). Ridden or loose. False when it is not in a stall.</summary>
        public bool LeaveStall()
        {
            var barn = RanchBarn.Home;
            if (barn == null || body == null || Jumping || Swimming || !InStall) return false;
            if (Leader != null) Lead(null);
            called = false;
            Transform b = barn.transform;
            Vector3 me = b.InverseTransformPoint(transform.position);
            RanchStall here = null;
            float nearest = float.MaxValue;
            foreach (var stall in RanchStall.All())
            {
                if (stall == null) continue;
                float d = (stall.transform.position - transform.position).sqrMagnitude;
                if (d < nearest) { nearest = d; here = stall; }
            }
            if (here == null) return false;
            Vector3 st = b.InverseTransformPoint(here.transform.position);
            float y = st.y, side = Mathf.Sign(st.x);
            float toDoor = b.InverseTransformPoint(barn.DoorOutside).z >= st.z ? 1f : -1f;
            var points = new System.Collections.Generic.List<Vector3>
            {
                new Vector3(side * (Mathf.Abs(st.x) - 0.3f), y, st.z),          // the middle of the stall, lined up on the gate
                new Vector3(side * 2.2f, y, st.z),                              // the gate
            };
            // A curve onto the aisle, toward the barn door.
            for (int k = 0; k <= 6; k++)
            {
                float a = k * 15f * Mathf.Deg2Rad;
                points.Add(new Vector3(side * (0.2f + 1.3f * (1f - Mathf.Sin(a))), y, st.z + toDoor * 1.3f * (1f - Mathf.Cos(a))));
            }
            points.Add(new Vector3(side * 0.1f, y, st.z + toDoor * 2.6f));
            route = Dense(b, me, points, y).ToArray();
            routeAt = 0;
            routeStall = here;
            routeOut = true;
            routeStuck = 0f;
            routePhase = 0;
            routeTurn = 0f;
            routePace = -1f;
            routeWas = transform.position;
            wandering = false;
            grazing = false;
            toTrough = false;
            fleeUntil = 0f;
            Sprinting = false;
            Backing = false;
            return true;
        }

        // Let out of the barn, a horse kicks up its heels and canters off across the pasture before it settles to
        // graze, as a stabled horse does when turned out (B1332). Two legs at a canter, a buck at the first.
        int frolicLegs;
        bool canBuck, buckChecked;
        static readonly int BuckId = Animator.StringToHash("Buck");

        /// <summary>A point in the pasture well away from the horse, for a frolic leg; the pasture middle if none fits.</summary>
        Vector3 FarPastureSpot()
        {
            var p = RanchPasture.Home;
            Vector3 best = p.transform.position;
            float far = -1f;
            for (int i = 0; i < 10; i++)
            {
                Vector2 r = Random.insideUnitCircle * 18f;
                Vector3 at = p.transform.position + new Vector3(r.x, 0f, r.y);
                if (!p.Contains(at)) continue;
                Vector3 d = at - transform.position;
                d.y = 0f;
                if (d.magnitude > far) { far = d.magnitude; best = at; }
            }
            return best;
        }

        void Buck()
        {
            if (animator == null) return;
            if (!buckChecked)
            {
                buckChecked = true;
                foreach (var prm in animator.parameters) if (prm.nameHash == BuckId && prm.type == AnimatorControllerParameterType.Trigger) canBuck = true;
            }
            if (canBuck) animator.SetTrigger(BuckId);
        }

        /// <summary>Turn the horse out in the home pasture (user, Dec 25, 2026, B1218: "need to be able to let horses out
        /// from stalls to pasture"): from a stall or the aisle it walks out of the barn door into the pasture, one horse after another (B1847),
        /// where it grazes and stays out (B1211) until bedtime (B1217). False when it can't go now.</summary>
        public bool TurnOut()
        {
            if (keepIn || RanchPasture.Home == null || Ridden || Jumping || Swimming || body == null) return false;
            if (Leader != null) Lead(null);
            staying = null;
            called = false;
            CancelStall();
            GoOutToPasture();           // from inside the barn it walks out when it is its turn (Wander, WalkOut)
            return true;
        }

        /// <summary>Out of its stall and on the aisle: a wait there for you, and then on out to the pasture (B1218).
        /// It used to walk back into its stall after the wait (B1211). Ridden, it only stands.</summary>
        void AfterStall()
        {
            if (Ridden || !Tamed) return;
            if (RanchPasture.Home != null) GoOutToPasture();
            restUntil = Time.time + Random.Range(20f, 30f);
        }

        void GoOutToPasture()
        {
            var p = RanchPasture.Home;
            if (p == null) return;
            Vector2 r = Random.insideUnitCircle * 6f;
            home = p.transform.position + new Vector3(r.x, 0f, r.y);
            homeRadius = 12f;
            restUntil = 0f;
            wandering = false;
            grazing = false;
            frolicLegs = 2;
            outTurnSince = -1f;
        }

        // ---------------------------------------------------------------- out of the barn (B1847)
        // User, Dec 28, 2026: "“Turn out all” and horses stay at entrance to barn". All of them used to leave their stalls at
        // once for the same two spots on the aisle and then for one spot at the door; they met there nose to nose, and a horse
        // with something in front of it never turned. Now each walks one path from where it stands to the grass, and they go
        // one after another: those on the aisle first, then the stalls from the door inward.
        bool routeField;                 // walking out of the barn into the pasture
        bool balked;                     // stopped by something in front of it: turn away next
        float turnAwayUntil, outTurnSince = -1f;
        const float OutWaitMost = 75f;

        bool WaitingOut(RanchBarn barn) => enabled && Tamed && !Ridden && !held && !keepIn && Leader == null && staying == null && route == null
            && restUntil <= Time.time + 1f && homeRadius > 1f && RanchPasture.TurnedOut(home) && barn.Contains(transform.position);

        // How soon a horse goes: the aisle before the stalls, and nearer the door before farther from it.
        static float OutRank(Vector3 local, float door) => local.z * door + (Mathf.Abs(local.x) < 1.6f ? 100f : 0f);

        bool MyTurnOut(RanchBarn barn)
        {
            if (outTurnSince < 0f) outTurnSince = Time.time;
            if (Time.time - outTurnSince > OutWaitMost) return true;
            Transform b = barn.transform;
            float door = Mathf.Sign(barn.doorOutside.z);
            Vector3 me = b.InverseTransformPoint(transform.position);
            float mine = OutRank(me, door);
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                if (h == null || h == this) continue;
                Vector3 at = b.InverseTransformPoint(h.transform.position);
                if (Mathf.Abs(at.x) > barn.half.x || Mathf.Abs(at.z) > barn.half.y + 4f) continue;
                float ahead = (at.z - me.z) * door;
                if (h.routeField) { if (ahead > -5f && ahead < 3.8f) return false; continue; }      // passing by, or not yet clear of the way
                if (!h.WaitingOut(barn)) continue;
                float its = OutRank(at, door);
                if (its > mine + 0.3f || (Mathf.Abs(its - mine) <= 0.3f && h.GetInstanceID() < GetInstanceID())) return false;
            }
            return true;
        }

        /// <summary>Turned out and nobody with it: on its way out of the barn or in the pasture. It wears no tack then (B1850).</summary>
        public bool LooseAtGrass
        {
            get
            {
                if (Ridden || Leader != null || staying != null || !RanchPasture.TurnedOut(home)) return false;
                return routeField || RanchPasture.Home.Contains(transform.position) || (RanchBarn.Home != null && WaitingOut(RanchBarn.Home));
            }
        }

        /// <summary>Walk from here, in a stall or on the aisle, out of the door and some way into the pasture.</summary>
        void WalkOut(RanchBarn barn)
        {
            Transform b = barn.transform;
            float door = Mathf.Sign(barn.doorOutside.z);
            Vector3 me = b.InverseTransformPoint(transform.position);
            float y = me.y, front = barn.half.y * door;
            var points = new System.Collections.Generic.List<Vector3>();
            float x = 0f, z = me.z;
            if (Mathf.Abs(me.x) > 1.6f)
            {
                RanchStall here = null;
                float nearest = float.MaxValue;
                foreach (var stall in RanchStall.All())
                {
                    if (stall == null) continue;
                    float d = (stall.transform.position - transform.position).sqrMagnitude;
                    if (d < nearest) { nearest = d; here = stall; }
                }
                Vector3 st = here != null ? b.InverseTransformPoint(here.transform.position) : me;
                float side = Mathf.Sign(st.x);
                points.Add(new Vector3(side * (Mathf.Abs(st.x) - 0.3f), y, st.z));
                points.Add(new Vector3(side * 2.2f, y, st.z));
                for (int k = 0; k <= 6; k++)
                {
                    float a = k * 15f * Mathf.Deg2Rad;
                    points.Add(new Vector3(side * (0.2f + 1.3f * (1f - Mathf.Sin(a))), y, st.z + door * 1.3f * (1f - Mathf.Cos(a))));
                }
                z = st.z + door * 1.3f;
            }
            // Down the middle of the aisle, straight through the doorway, and round onto the grass on a wide curve.
            if ((front - z) * door > 2.4f) points.Add(new Vector3(x, y, z + door * 1.8f));
            Vector3 start = new Vector3(0f, y, front + door * 2f);
            points.Add(start);
            Vector3 mid = b.InverseTransformPoint(RanchPasture.Home.transform.position) - start;
            mid.y = 0f;
            Vector3 way = mid.normalized, across = new Vector3(way.z, 0f, -way.x);
            Vector3 end = start + way * Random.Range(8f, 12f) + across * Random.Range(-2f, 2f);
            Vector3 bend = start + new Vector3(0f, 0f, door * 3.5f);
            for (int k = 1; k <= 8; k++)
            {
                float t = k / 8f;
                points.Add(Vector3.Lerp(Vector3.Lerp(start, bend, t), Vector3.Lerp(bend, end, t), t));
            }
            route = Dense(b, me, points, y).ToArray();
            routeAt = 0;
            routeStall = null;
            routeOut = true;
            routeField = true;
            routeStuck = 0f;
            routePhase = 0;
            routeTurn = 0f;
            routePace = -1f;
            routeWas = transform.position;
            wandering = false;
            grazing = false;
            toTrough = false;
            balked = false;
            fleeUntil = 0f;
        }

        // Nothing moved for a while (you stand in the aisle, a horse you left there): it is set down on the grass.
        void SetOutside()
        {
            Vector3 to = route[route.Length - 1] + Vector3.up * 3f;
            CancelStall();
            float ground = float.MinValue;
            foreach (var hit in Physics.RaycastAll(to, Vector3.down, 12f, layerMask, QueryTriggerInteraction.Ignore))
                if (hit.collider.GetComponentInParent<RanchHorse>() == null && hit.point.y > ground) ground = hit.point.y;
            if (ground > float.MinValue) to.y = ground;
            else to.y -= 3f;
            PlaceAt(to + Vector3.up * 0.1f);
            Gait = 0;
            wandering = false;
            restUntil = Time.time + 1f;
        }

        // The walk to the stall (B450, redone as B453). The path is a row of close points along a wide curve;
        // the horse walks at the point a stride ahead of it, so its line is always a curve, never a corner.
        // It turns the way a horse does: the forehand swings round the hindquarters (the turn is taken about a
        // point under the haunches, not the middle of the body) and the neck bends into the turn and leads it.
        // In the stall it turns round in a small circle with short steps and stands.
        void StallRoute(float dt)
        {
            if ((routeStall == null && !routeField) || Jumping || Swimming) { CancelStall(); return; }
            steer = 0f;
            // No headway for a while (something in the way): a loose horse is put in its stall; a rider takes over.
            if ((transform.position - routeWas).sqrMagnitude > 0.09f) { routeWas = transform.position; routeStuck = 0f; }
            if (routePhase == 0) routeStuck += dt;
            // Behind another horse on its way out it waits, three times as long.
            if (routeField && Bumped != null && Time.time - BumpedAt < 0.3f && Bumped.GetComponentInParent<RanchHorse>() is RanchHorse front && front.routeField) routeStuck -= dt * 0.67f;
            if (routeStuck > 7f)
            {
                if (Ridden) { CancelStall(); return; }
                if (routeField) { SetOutside(); return; }
                if (routeOut) { Vector3 aisle = route[route.Length - 1]; CancelStall(); PlaceAt(aisle + Vector3.up * 0.1f); Gait = 0; AfterStall(); return; }
                var stall = routeStall;
                PlaceAt(stall.transform.position + Vector3.up * 0.1f, stall.transform.eulerAngles.y);
                routeStall = stall;
                ArriveInStall();
                return;
            }

            float turnTo;        // degrees a second wanted
            Gait = 1;
            if (routePhase == 0)
            {
                // The point to walk at: the first one at least a stride ahead.
                int end = route.Length - 1;
                Vector3 to = route[routeAt] - transform.position;
                to.y = 0f;
                while (routeAt < end && to.magnitude < 1.1f)
                {
                    routeAt++;
                    to = route[routeAt] - transform.position;
                    to.y = 0f;
                }
                float gap = to.magnitude;
                if (routeField && routeAt == end)
                {
                    // On the grass: away it goes (the frolic in Wander).
                    CancelStall();
                    wandering = false;
                    restUntil = 0f;
                    return;
                }
                if (routeAt == end && gap < 0.4f)
                {
                    if (!routeOut) { routePhase = 1; return; }
                    // Out on the aisle: stand, and wait there a while before wandering off.
                    CancelStall();
                    Gait = 0;
                    wandering = false;
                    AfterStall();
                    return;
                }
                float off = Mathf.DeltaAngle(heading, Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg);
                float wide = Mathf.Abs(off);
                // The arc that passes through that point, at the pace the horse is going.
                float arc = Speed * 2f * Mathf.Sin(off * Mathf.Deg2Rad) / Mathf.Max(0.5f, gap) * Mathf.Rad2Deg;
                turnTo = wide > 75f ? Mathf.Sign(off) * 48f : Mathf.Clamp(arc, -55f, 55f);
                // A trot on the way to the barn from far off; a walk from there; shorter steps the more it has to turn.
                float left = (route.Length - 1 - routeAt) * 0.3f + gap;
                if (left > 16f && wide < 30f) Gait = 2;
                if (routeField) Gait = wide < 30f && RanchBarn.Home != null && !RanchBarn.Home.Contains(transform.position) ? 2 : 1;      // a walk indoors
                routePace = wide > 75f ? 0.4f : wide > 40f ? 0.9f : left < 1.2f && !routeField ? 0.6f + left * 0.5f : -1f;
            }
            else
            {
                // Round on the haunches, to face the aisle; then stand.
                float off = Mathf.DeltaAngle(heading, routeStall.transform.eulerAngles.y);
                routePace = 0.25f;
                turnTo = Mathf.Abs(off) > 120f ? 50f : Mathf.Clamp(off * 1.6f, -50f, 50f);          // round to the right
                if (Mathf.Abs(off) < 6f)
                {
                    Gait = 0;
                    routePace = 0f;
                    turnTo = 0f;
                    if (Speed < 0.12f) { ArriveInStall(); return; }
                }
            }

            // The turn eases in and out, and a standing horse steps off before it swings.
            routeTurn = Mathf.MoveTowards(routeTurn, turnTo, 150f * dt);
            // On its way out and faced the wrong way, it steps round where it stands, even nose to nose with the next one.
            float going = Mathf.Clamp01(Speed / 0.3f);
            if (routeField && Mathf.Abs(turnTo) > 47f) going = Mathf.Max(going, 0.8f);
            float step = routeTurn * going * dt;
            if (Mathf.Abs(step) > 0.0001f)
            {
                Vector3 before = Quaternion.Euler(0f, heading, 0f) * Vector3.forward;
                heading += step;
                Vector3 after = Quaternion.Euler(0f, heading, 0f) * Vector3.forward;
                // About the haunches: the point half a metre behind the middle stays where it is.
                if (routePhase == 0 && body != null && body.enabled) body.Move((after - before) * 0.5f);
            }
        }

        /// <summary>Stands the horse in this stall at once (a horse too far off to walk in; B479).</summary>
        public void PutInStall(RanchStall stall)
        {
            if (stall == null || Ridden) return;
            if (Leader != null) Lead(null);
            CancelStall();
            staying = null;
            PlaceAt(stall.transform.position + Vector3.up * 0.1f, heading);
            routeStall = stall;
            ArriveInStall();
        }

        void ArriveInStall()
        {
            var stall = routeStall;
            CancelStall();
            Gait = 0;
            Speed = 0f;
            steer = 0f;
            wandering = false;
            grazing = false;
            restUntil = Time.time + Random.Range(8f, 14f);
            StallArrivals++;
            if (stall == null || Ridden) return;          // a ridden horse takes the stall when the rider gets off
            bool taken = false;
            foreach (var other in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                if (other != null && other != this && other.StallNumber == stall.number && (!other.wild || (other.Tamed && other.AtRanch))) taken = true;
            if (!taken) TakeStall(stall);
            else { home = stall.transform.position; homeRadius = 0.8f; }
        }

        // ---------------------------------------------------------------- loose behavior
        /// <summary>Who is leading this horse on foot, or null.</summary>
        public Transform Leader { get; private set; }

        /// <summary>Take the horse on a lead (it walks behind that person), or let it go with null. Where it
        /// is let go becomes the middle of its turnout: it grazes around that spot.</summary>
        public void Lead(Transform who)
        {
            called = false;
            if (who != null) { CancelStall(); staying = null; }
            if (who == null && Leader != null)
            {
                home = transform.position;
                homeRadius = Mathf.Max(roamRadius, 10f);
                wandering = false;
                grazing = true;
                restUntil = Time.time + 5f;
                Gait = 0;
                steer = 0f;
            }
            Leader = who;
            if (who != null) { wandering = false; grazing = false; fleeUntil = 0f; }
        }

        /// <summary>True while the horse is answering a whistle (Summon/HorseCall, B280). It goes to its Leader at
        /// whatever pace the gap needs, does not drop off like a lead rope, and at your side it stops and waits.</summary>
        [System.NonSerialized] public bool called;

        /// <summary>Answer a whistle from this person (null cancels).</summary>
        public void Call(Transform who)
        {
            if (Ridden) return;
            if (who == null) { if (called) { called = false; Lead(null); } return; }
            Lead(who);
            called = true;
            restUntil = 0f;
        }

        void ComeToCall()
        {
            Vector3 to = Leader.position - transform.position;
            to.y = 0f;
            float gap = to.magnitude;
            if (gap < 3.2f)
            {
                // Arrived: stand here, close by, and stay with the person who called.
                Transform caller = Leader;
                Lead(null);
                staying = caller;
                tagAlong = false;
                homeRadius = Mathf.Min(homeRadius, 5f);
                restUntil = Time.time + Random.Range(14f, 22f);
                return;
            }
            float want = Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg;
            float off = Mathf.DeltaAngle(heading, want);
            steer = Mathf.MoveTowards(steer, Mathf.Clamp(off / 30f, -1f, 1f), 5f * Time.deltaTime);
            // Gallop in from far off, ease to a canter and a trot as it nears you, and walk the last steps.
            // Facing away and close, it walks round instead of wheeling at speed.
            Gait = Mathf.Abs(off) > 110f && gap < 10f ? 1 : gap > 45f ? 4 : gap > 16f ? 3 : gap > 7f ? 2 : 1;
        }

        // A horse you got off stands where you left it until you call it, ride it, lead it or send it to a stall
        // (user, Dec 25, 2026, B1584: "horses should not follow you around unless you call them"; it used to walk after
        // you, B471). Only a theater act asks a horse to walk after someone.
        Transform staying;
        bool tagAlong;

        /// <summary>Wait here for this person, or with follow walk after them (null: turned loose to graze as before).</summary>
        public void StayWith(Transform who, bool follow = false) { staying = who; tagAlong = follow; if (who != null) { wandering = false; grazing = false; } }
        public bool Staying => staying != null;

        /// <summary>Until this time your horses that stay close keep 8-10 m back (set by RanchPlayer near an untamed wild horse).</summary>
        public static float StandOffUntil;

        void StayClose()
        {
            Vector3 to = staying.position - transform.position;
            float climb = Mathf.Abs(to.y);
            to.y = 0f;
            float gap = to.magnitude;
            home = transform.position;
            // Indoors (the house, a shop) it waits outside; so it does across a drop or a climb.
            // Near an untamed wild horse it hangs back, so it isn't in the way when you stroke or get on that one (B1219).
            float stop = Time.time < StandOffUntil ? (Gait > 0 ? 8f : 10f) : (Gait > 0 ? 3f : 6f);
            if (Time.time < StandOffUntil && gap < 4.5f && climb < 2f && RanchClock.Indoor < 0.5f)
            {
                // Right at your side: it steps away a few strides first.
                float away = Mathf.Atan2(-to.x, -to.z) * Mathf.Rad2Deg;
                steer = Mathf.MoveTowards(steer, Mathf.Clamp(Mathf.DeltaAngle(heading, away) / 35f, -1f, 1f), 4f * Time.deltaTime);
                Gait = 1;
                return;
            }
            if (!tagAlong || gap < stop || RanchClock.Indoor > 0.5f || climb > 6f) { Gait = 0; steer = 0f; return; }
            float want = Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg;
            float off = Mathf.DeltaAngle(heading, want);
            steer = Mathf.MoveTowards(steer, Mathf.Clamp(off / 35f, -1f, 1f), 4f * Time.deltaTime);
            Gait = Mathf.Abs(off) > 100f && gap < 8f ? 1 : gap > 30f ? 3 : gap > 9f ? 2 : 1;
        }

        void Follow()
        {
            Vector3 to = Leader.position - transform.position;
            float climb = Mathf.Abs(to.y);
            to.y = 0f;
            float gap = to.magnitude;
            // The lead rope is short: the horse stops a step behind you, and the rope slips if you get far ahead.
            if (gap > 28f || climb > 6f) { Lead(null); return; }
            if (gap < 2.3f) { Gait = 0; steer = 0f; return; }
            float want = Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg;
            float off = Mathf.DeltaAngle(heading, want);
            steer = Mathf.MoveTowards(steer, Mathf.Clamp(off / 35f, -1f, 1f), 4f * Time.deltaTime);
            // Walk beside a walking person, trot to keep up with a run, and wait for the turn when facing away.
            Gait = Mathf.Abs(off) > 100f && gap < 5f ? 1 : gap > 9f ? 3 : gap > 4.2f ? 2 : 1;
        }

        void Wander()
        {
            if (!wandering)
            {
                Gait = 0;
                steer = 0f;
                // A herd horse whose place has moved on does not finish its nap first.
                Vector3 gap = home - transform.position;
                gap.y = 0f;
                if (herd != null && gap.magnitude > homeRadius + 7f) restUntil = 0f;
                if (Time.time < restUntil) return;
                // Out of the barn, in the pasture or anywhere else, it stays out: no walking in on its own, for water or for
                // the night (B1211; user, Dec 27, 2026: "when you let out horses, they should not be able to come back into
                // barn on their own"). At bedtime every horse is stabled (B1217).
                var barnNow = RanchBarn.Home;
                bool outside = barnNow != null && !barnNow.Contains(transform.position);
                bool outInPasture = homeRadius > 1f && RanchPasture.TurnedOut(home);
                // Evening: a horse with a stall, loose on the barn's aisle, takes itself into it for the night (B411).
                if (!outside && !outInPasture && Tamed && AtRanch && herd == null && StallNumber > 0 && homeRadius > 1f && RanchBarn.Home != null)
                {
                    var clock = RanchClock.Instance;
                    Vector3 toBarn = RanchBarn.Home.transform.position - transform.position;
                    toBarn.y = 0f;
                    if (clock != null && (clock.hour >= 20f || clock.hour < 5f) && toBarn.magnitude < 150f)
                    {
                        var own = RanchStall.Numbered(StallNumber);
                        if (own != null && GoToStall(own)) return;
                    }
                }
                // Let out and still in the barn: it walks out when the way is clear (B1847).
                if (outInPasture && barnNow != null && !outside && Leader == null)
                {
                    if (!MyTurnOut(barnNow)) { restUntil = Time.time + 0.4f; return; }
                    WalkOut(barnNow);
                    return;
                }
                // Something was in its way: it steps round and walks off to one side (B1847).
                if (balked)
                {
                    balked = false;
                    for (int tries = 0; tries < 12; tries++)
                    {
                        float turn = heading + Random.Range(75f, 170f) * (Random.value < 0.5f ? -1f : 1f);
                        Vector3 spot = transform.position + Quaternion.Euler(0f, turn, 0f) * Vector3.forward * 5f;
                        if (outInPasture && RanchPasture.Home.Contains(transform.position) && !RanchPasture.Home.Contains(spot)) continue;
                        if (outside && barnNow.Contains(spot)) continue;
                        if (Physics.Raycast(transform.position + Vector3.up, spot - transform.position, out RaycastHit near, 4f, layerMask, QueryTriggerInteraction.Ignore)
                            && !near.collider.transform.IsChildOf(transform) && !(near.collider is TerrainCollider)) continue;
                        wanderGoal = finalGoal = spot;
                        viaDoor = toTrough = false;
                        wandering = true;
                        grazing = false;
                        turnAwayUntil = Time.time + 5f;
                        return;
                    }
                }
                // Just let out (B1332): once inside the fence it bucks and canters off, twice, then settles.
                if (frolicLegs > 0 && (!outInPasture || Ridden || Leader != null)) frolicLegs = 0;
                if (frolicLegs > 0 && RanchPasture.Home.Contains(transform.position))
                {
                    if (frolicLegs == 2) Buck();
                    wanderGoal = FarPastureSpot();
                    finalGoal = wanderGoal;
                    viaDoor = false;
                    toTrough = false;
                    wandering = true;
                    grazing = false;
                    return;
                }
                // A thirsty horse goes to the trough when there is water in it; otherwise it drifts around home.
                bool thirsty = Tamed && AtRanch && homeRadius > 1f && Needs != null && Needs.thirst < 0.7f;
                bool troughIndoors = trough != null && barnNow != null && barnNow.Contains(trough.transform.position);
                toTrough = thirsty && !outInPasture && trough != null && trough.level > 0.08f && !(outside && troughIndoors);
                if (thirsty && outInPasture && RanchPasture.Home.water != null)
                {
                    // The pasture trough (B1331): walk up to its long side and drink there.
                    Transform w = RanchPasture.Home.water;
                    Vector3 side = w.forward * (Vector3.Dot(transform.position - w.position, w.forward) >= 0f ? 1f : -1f);
                    wanderGoal = w.position + side * 1.5f + w.right * Random.Range(-0.6f, 0.6f);
                }
                else if (thirsty && outInPasture)
                {
                    // No trough out here: a thirsty pasture horse waits by the gate to be brought in.
                    Vector2 r = Random.insideUnitCircle * 1.5f;
                    wanderGoal = RanchPasture.Home.gateInside + new Vector3(r.x, 0f, r.y);
                }
                else if (thirsty && outside && troughIndoors && (barnNow.DoorOutside - transform.position).magnitude < 60f)
                {
                    // The water is indoors: it waits before the barn door to be brought in.
                    Vector2 r = Random.insideUnitCircle * 2f;
                    wanderGoal = barnNow.DoorOutside + new Vector3(r.x, 0f, r.y);
                }
                else if (toTrough)
                {
                    Vector3 side = trough.transform.position - transform.position;
                    side.y = 0f;
                    wanderGoal = trough.transform.position - side.normalized * 1.55f;
                }
                else
                {
                    Vector2 r = Random.insideUnitCircle * homeRadius;
                    wanderGoal = home + new Vector3(r.x, 0f, r.y);
                    // Grazing ground that reaches past the fence: a pasture horse keeps to the pasture.
                    for (int tries = 0; outInPasture && tries < 6 && !RanchPasture.Home.Contains(wanderGoal); tries++)
                    {
                        r = Random.insideUnitCircle * homeRadius;
                        wanderGoal = home + new Vector3(r.x, 0f, r.y);
                    }
                    if (outInPasture && !RanchPasture.Home.Contains(wanderGoal)) wanderGoal = home;
                    // Grazing ground beside the barn: outside it, never in it.
                    for (int tries = 0; outside && tries < 6 && barnNow.Contains(wanderGoal); tries++)
                    {
                        r = Random.insideUnitCircle * homeRadius;
                        wanderGoal = home + new Vector3(r.x, 0f, r.y);
                    }
                    if (outside && barnNow.Contains(wanderGoal)) wanderGoal = transform.position;
                }
                // The trough is in the barn: in or out goes by way of the doorway, not at the walls.
                finalGoal = wanderGoal;
                var barn = RanchBarn.Home;
                viaDoor = barn != null && barn.Contains(transform.position) != barn.Contains(finalGoal);
                if (viaDoor) wanderGoal = barn.DoorOutside;
                wandering = true;
                grazing = false;
                return;
            }
            Vector3 to = wanderGoal - transform.position;
            to.y = 0f;
            bool fleeing = Time.time < fleeUntil;
            if (viaDoor && to.magnitude < 2f)
            {
                viaDoor = false;
                wanderGoal = finalGoal;
                if (toTrough && trough != null)
                {
                    Vector3 side = trough.transform.position - transform.position;
                    side.y = 0f;
                    wanderGoal = trough.transform.position - side.normalized * 1.55f;
                }
                return;
            }
            // The gentle steering below turns in about two meters, so a loose horse counts as arrived a little
            // sooner than that (it used to circle a goal it could not turn onto).
            if (to.magnitude < (toTrough ? 1.2f : 2.4f) || (frolicLegs > 0 && to.magnitude < 4f))
            {
                wandering = false;
                fleeUntil = 0f;
                if (frolicLegs > 0 && RanchPasture.Home != null && RanchPasture.Home.Contains(transform.position))
                {
                    // One frolic leg done: a short blow, then the next, or down to graze after the last.
                    frolicLegs--;
                    grazing = frolicLegs == 0;
                    restUntil = Time.time + (frolicLegs > 0 ? 1.5f : Random.Range(10f, 18f));
                    return;
                }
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
            bool frolic = frolicLegs > 0 && RanchPasture.Home != null && RanchPasture.Home.Contains(transform.position);
            // A wild one at its slow walk turns slower still, or it spins about its own middle (B1848).
            float limit = fleeing || toTrough || frolic ? 1f : herd != null ? 0.42f : 0.55f;
            if (Time.time < turnAwayUntil)
            {
                // Stepping round on the spot, before it walks on.
                if (fleeing || Mathf.Abs(off) < 30f) turnAwayUntil = 0f;
                else { steer = Mathf.MoveTowards(steer, Mathf.Sign(off) * 0.9f, 1.5f * Time.deltaTime); Gait = 0; return; }
            }
            float aim = Mathf.Clamp(off / 60f, -limit, limit);
            steer = Mathf.MoveTowards(steer, aim, (fleeing || frolic ? 3f : 0.9f) * Time.deltaTime);
            // Walk; trot to catch up with the herd; canter when startled, or kicking up its heels when let out.
            Gait = fleeing || frolic ? 3 : herd != null && to.magnitude > 14f ? 2 : 1;
        }
    }
}
