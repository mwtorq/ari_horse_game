using UnityEngine;

namespace Ranch
{
    /// <summary>The player's own figure on foot, seen from behind (B1526; user, Dec 25, 2026: "Camera angle for person
    /// should be behind, just like horse - not first person like currently"). RanchPlayer moves and turns; each frame
    /// this stands the rider figure where the player is and picks its movement: standing, walking, running, sitting on
    /// a seat, swimming, jumping, and hands on a wheelbarrow, a mower or the hose.
    /// Not a component, so copies of the figure (the opening story, the map) never move by themselves.</summary>
    public sealed partial class WalkFigure
    {
        static readonly int PaceId = Animator.StringToHash("Pace"), MoveRateId = Animator.StringToHash("MoveRate"),
            OnFootId = Animator.StringToHash("OnFoot"), SeatedId = Animator.StringToHash("Seated"),
            RidingId = Animator.StringToHash("Riding"), SpeedId = Animator.StringToHash("Speed");

        /// <summary>What the player is doing this frame.</summary>
        public struct Doing
        {
            public Vector3 feet;
            public float yaw;
            /// <summary>Speed along the way you face (backing up is negative) and turning, m/s and degrees a second.</summary>
            public float speed, turn;
            public bool airborne, swimming, sitting;
            /// <summary>Swimming at the top of the water, where strokes splash.</summary>
            public bool surface;
            /// <summary>Rising (over 0) or falling, m/s; only read while airborne.</summary>
            public float rise;
            /// <summary>In a dive (B1677), and how far the body is tipped: 0 upright, 90 lying, more is head down.</summary>
            public bool diving;
            public float divePitch;
            /// <summary>On a ladder, whose top edge at the deck is `ladder`; the figure faces it.</summary>
            public bool climbing;
            public Vector3 ladder;
            /// <summary>Meters from the camera's focus to the camera: right up against the figure it is not drawn.</summary>
            public float camera;
            public Vector3 seat;           // where the hips go, on the seat's top
            public float floor;            // the floor under the seat
            public bool holdL, holdR;
            /// <summary>Rented ice skates to wear, or null; on the ice in them, and how hard the skater pushes, 0 to 1 (B1808).</summary>
            public GameObject skates;
            public bool skating;
            public float skateEffort;
            /// <summary>Down a water slide, sitting, and the way it goes (B1809).</summary>
            public bool sliding;
            public Vector3 slideWay;
            /// <summary>Astride a carousel horse, the saddle at `seat` (B1816).</summary>
            public bool astride;
            public Vector3 handL, handR;
        }

        Transform fig;
        Animator anim;
        bool ready, moves, hidden;
        Transform hips, spine, neck, head;
        Transform toesL, toesR;
        float ankleUp, toesUp;       // how high the ankle and toe joints are over the sole, m; 0 when not known
        Quaternion levelL, levelR;   // the feet standing level, in the figure's axes
        Vector3 crown;               // the way out of the top of the head, in the head's own axes
        Transform thighL, thighR, calfL, calfR, footL, footR, armL, armR, foreL, foreR, handL, handR;
        Renderer[] rends;
        float pace, footY, air, land, swim, under, plunge, climb, stroke, seated, holdL, holdR;
        bool footFresh = true, wasAir;
        readonly Vector3[] acrossL = new Vector3[3], acrossR = new Vector3[3];      // straight across each thigh, shin and foot, in the bone's own axes; zero when not known

        const float SlowGirl = 1.02f, SlowBoy = 0.95f, Jog = 2.72f, Fast = 5.6f;     // the clips' own ground speeds, as in PeopleBuilder.OnFootStates; the last two are 3.4 and 7 m/s (B1623)
        static readonly int MoveId = Animator.StringToHash("Move");
        bool Girl => !fig.name.EndsWith("M");

        public bool Shown => fig != null && fig.gameObject.activeSelf;

        void Find(Transform figure)
        {
            fig = figure;
            anim = fig.GetComponent<Animator>();
            ready = anim != null && anim.isHuman;
            moves = false;
            rends = fig.GetComponentsInChildren<Renderer>(true);
            hidden = false;
            foreach (var r in rends) if (r != null && r.forceRenderingOff) hidden = true;      // left hidden by whoever had it before
            if (!ready) return;
            hips = Bone(HumanBodyBones.Hips); spine = Bone(HumanBodyBones.Spine); neck = Bone(HumanBodyBones.Neck); head = Bone(HumanBodyBones.Head);
            thighL = Bone(HumanBodyBones.LeftUpperLeg); thighR = Bone(HumanBodyBones.RightUpperLeg);
            calfL = Bone(HumanBodyBones.LeftLowerLeg); calfR = Bone(HumanBodyBones.RightLowerLeg);
            footL = Bone(HumanBodyBones.LeftFoot); footR = Bone(HumanBodyBones.RightFoot);
            armL = Bone(HumanBodyBones.LeftUpperArm); armR = Bone(HumanBodyBones.RightUpperArm);
            foreL = Bone(HumanBodyBones.LeftLowerArm); foreR = Bone(HumanBodyBones.RightLowerArm);
            handL = Bone(HumanBodyBones.LeftHand); handR = Bone(HumanBodyBones.RightHand);
            ready = hips != null && thighL != null && thighR != null && calfL != null && calfR != null && footL != null && footR != null
                    && armL != null && armR != null && foreL != null && foreR != null && handL != null && handR != null;
            toesL = Bone(HumanBodyBones.LeftToes); toesR = Bone(HumanBodyBones.RightToes);
            ankleUp = toesUp = 0f; crown = Vector3.zero;
            if (ready && Rest(footL, out var ankle) && Rest(footR, out var other))
            {
                ankleUp = ankle.GetColumn(3).y;
                levelL = ankle.rotation; levelR = other.rotation;
            }
            if (ready && toesL != null && toesR != null && Rest(toesL, out var toe)) toesUp = toe.GetColumn(3).y;
            if (ready && head != null && Rest(head, out var top)) crown = top.inverse.MultiplyVector(Vector3.up).normalized;
            for (int i = 0; i < 3; i++)
            {
                acrossL[i] = ready ? Across(i == 0 ? thighL : i == 1 ? calfL : footL) : Vector3.zero;
                acrossR[i] = ready ? Across(i == 0 ? thighR : i == 1 ? calfR : footR) : Vector3.zero;
            }
        }

        /// <summary>The way from the left hip to the right one, in the axes of a leg bone, with the figure standing straight
        /// as its avatar has it.</summary>
        Vector3 Across(Transform bone)
        {
            if (!Rest(bone, out var f) || !Rest(thighL, out var l) || !Rest(thighR, out var r)) return Vector3.zero;
            Vector3 way = f.inverse.MultiplyVector((Vector3)r.GetColumn(3) - (Vector3)l.GetColumn(3));
            return way.normalized;
        }

        bool Rest(Transform bone, out Matrix4x4 at)
        {
            at = Matrix4x4.identity;
            var skeleton = anim.avatar.humanDescription.skeleton;
            if (skeleton == null) return false;
            for (Transform t = bone; t != null && t != fig; t = t.parent)
            {
                int k = System.Array.FindIndex(skeleton, b => b.name == t.name);
                if (k < 0) return false;
                at = Matrix4x4.TRS(skeleton[k].position, skeleton[k].rotation, skeleton[k].scale) * at;
            }
            return true;
        }

        /// <summary>Unity turned the shin of a nearly straight leg half round, which pinched the knee and pointed the foot
        /// sideways (B1589): turn the thigh, the shin and the foot back, each round its own length, leaving a natural few
        /// degrees. No joint moves.</summary>
        void Straighten(Transform thigh, Transform calf, Transform foot, Vector3[] across, float w)
        {
            if (across[0] == Vector3.zero || w <= 0f) return;
            Quaternion shinWas = calf.rotation, footWas = foot.rotation;
            Unturn(thigh, calf.position - thigh.position, across[0], w); calf.rotation = shinWas;
            Unturn(calf, foot.position - calf.position, across[1], w); foot.rotation = footWas;
            // The foot also rolled at the ankle, so it is set level across, not only turned round the shin.
            Vector3 side = foot.rotation * across[2], axis = Vector3.Cross(side, fig.right);
            float off = Vector3.Angle(side, fig.right);
            if (axis.sqrMagnitude > 1e-8f) foot.rotation = Quaternion.AngleAxis((off - Natural * (float)System.Math.Tanh(off / Natural)) * w, axis.normalized) * foot.rotation;
        }

        const float Natural = 12f;

        /// <summary>The runner's own lean, but no deeper than a real one's, and eyes on the way ahead, not on the ground.</summary>
        void Carry()
        {
            if (spine == null || neck == null) return;
            Vector3 right = fig.right;
            float lean = Vector3.SignedAngle(Vector3.up, Vector3.ProjectOnPlane(neck.position - hips.position, right), right);
            // Nobody walks leaning back: the chest comes over the hips, a touch forward, and the head stays as it was.
            const float Upright = 2.5f;
            float walk = Mathf.InverseLerp(0.2f, 1f, pace), up = Mathf.Max(0f, Upright - lean) * walk;
            if (up > 0f) { Bend(spine, up, right); Bend(neck, -up, right); lean += up; }
            float w = Mathf.InverseLerp(1.9f, 3f, pace);
            if (w <= 0f) return;
            const float Deep = 11f;
            if (lean > Deep) Bend(spine, (Deep - lean) * 0.8f * w, right);
            // A runner's hands: thumbs up, palms in, fingers loosely closed.
            for (int k = 0; k < 2; k++)
            {
                Vector3 palm = (k == 0 ? right : -right) - Vector3.up * 0.25f;
                Paddle(k == 0, palm, w * 0.85f); Fist(k == 0, palm, w * 0.6f);
            }
            if (crown == Vector3.zero) return;
            float nod = Vector3.SignedAngle(Vector3.up, Vector3.ProjectOnPlane(head.rotation * crown, right), right);
            Bend(neck, -nod * 0.35f * w, right); Bend(head, -nod * 0.4f * w, right);
        }

        /// <summary>The feet are tipped as the walkers' and runners' were (RunFeet). The clips are blended and the player's
        /// legs are longer than the walkers', which leaves a foot a little off level without this (B1623).</summary>
        void Tip(float w)
        {
            if (toesUp <= 0f || ankleUp <= 0f || w <= 0f) return;
            // How far into the stride, and how much of the Move state is showing.
            var state = anim.GetCurrentAnimatorStateInfo(0);
            float shown = 1f;
            if (anim.IsInTransition(0))
            {
                shown = anim.GetAnimatorTransitionInfo(0).normalizedTime;
                var next = anim.GetNextAnimatorStateInfo(0);
                if (next.shortNameHash == MoveId) state = next; else shown = 1f - shown;
            }
            if (state.shortNameHash != MoveId) return;
            bool girl = Girl;
            float at = anim.GetFloat(PaceId), part = Mathf.InverseLerp(girl ? SlowGirl : SlowBoy, Jog, at) + Mathf.InverseLerp(Jog, Fast, at);
            int gait = part < 1f ? 0 : 1;      // between the walk and the jog, or between the jog and the run
            w *= shown;
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                Transform foot = left ? footL : footR;
                float tip = Mathf.Lerp(RunFeet.Tip(girl, gait, left, state.normalizedTime), RunFeet.Tip(girl, gait + 1, left, state.normalizedTime), part - gait);
                Quaternion to = Quaternion.AngleAxis(left ? -5f : 5f, fig.up) * Quaternion.AngleAxis(-tip, fig.right) * fig.rotation * (left ? levelL : levelR);
                foot.rotation = Quaternion.Slerp(foot.rotation, to, w);
            }
        }

        Vector3 pinL, pinR, slipL, slipR;      // where each foot's toes came down, and how far the foot is held from where the clip has it
        bool downL, downR;
        float hang, sink;                      // how far over the floor the lower foot stays at its lowest, and what of it is taken off, m

        /// <summary>A foot that is on the ground stays where it came down until it lifts again (B1623). The clip keeps it close to
        /// that already; this takes out the rest, at every speed between the clips' own and in turns.</summary>
        void Plant(in Doing d, float dt)
        {
            if (dt <= 0f) return;
            bool can = toesUp > 0f && !d.airborne && seated < 0.01f && pace > 0.3f;
            float w = 1f - land;
            Pin(thighL, calfL, footL, toesL, ref downL, ref pinL, ref slipL, can, w, dt);
            Pin(thighR, calfR, footR, toesR, ref downR, ref pinR, ref slipR, can, w, dt);
        }

        void Pin(Transform thigh, Transform calf, Transform foot, Transform toes, ref bool down, ref Vector3 pin, ref Vector3 slip, bool can, float w, float dt)
        {
            if (toes == null) return;
            float over = toes.position.y - footY - toesUp * fig.lossyScale.y;
            bool on = can && over < (down ? 0.028f : 0.018f);
            if (on)
            {
                // It comes down where it is drawn, with what is left of the last step's hold.
                if (!down) pin = toes.position + slip;
                slip = Vector3.ProjectOnPlane(pin - toes.position, Vector3.up);
                // Too far to hold (a sharp turn, a sudden stop): the foot gives and takes a new hold.
                const float Most = 0.12f;
                if (slip.magnitude > Most) { slip = slip.normalized * Most; pin = toes.position + slip; }
            }
            else slip *= Mathf.Exp(-14f * dt);
            down = on;
            if (slip.sqrMagnitude < 1e-7f || w <= 0f) return;
            Quaternion was = foot.rotation;
            Vector3 bend = calf.position - (thigh.position + foot.position) * 0.5f;
            if (bend.sqrMagnitude < 1e-5f) bend = fig.forward;
            Limb(thigh, calf, foot, foot.position + slip * w, bend);
            foot.rotation = was;
        }

        // Going to a seat and back up from it: where the figure was, eased to where the player now is (shift 1 to 0).
        Vector3 baseAt, shiftFrom, seatAt;
        Quaternion baseRot = Quaternion.identity, shiftRot = Quaternion.identity;
        float shift, seatFloor;
        bool satWas;
        float rise;             // the last speed up or down in the air, m/s: the landing pose fades out from it
        bool leadL = true;      // the leg that was ahead at the takeoff leads the jump
        float room = 1f;        // 1 = open ahead, 0 = a wall right in front: how far the jump pose may reach forward

        // The jump at takeoff, at its top and as it comes down, in degrees: each thigh and upper arm forward of straight down, each
        // knee and elbow bent, each foot tipped up (+) or down (-). First from a run, one leg ahead and the arms opposite, then from standing.
        //                                          lead leg       other leg      arm by it   other arm   arms out, lean
        static readonly float[,] RunLeap =
        {
            { 72f, 82f, -12f,  -28f, 12f, -62f,  -38f, 70f,  52f, 85f,  8f, 7f },
            { 62f, 62f, -14f,   -8f, 74f, -70f,  -12f, 62f,  40f, 72f, 24f, 9f },
            { 30f, 12f,   4f,    2f, 40f, -40f,   18f, 48f,  26f, 52f, 34f, 8f },
        };
        static readonly float[,] StandLeap =
        {
            { -2f,  6f, -48f,   -5f,  6f, -50f,  118f, 38f, 112f, 38f, 14f, 1f },
            { 46f, 72f, -28f,   36f, 64f, -34f,   72f, 48f,  66f, 48f, 24f, 8f },
            { 20f, 22f,  -8f,   14f, 22f, -10f,   34f, 46f,  30f, 46f, 34f, 9f },
        };

        /// <summary>Through the air the body has its own pose, not the stride's: it pushes off the back leg, folds at the top and
        /// reaches down for the ground.</summary>
        void Leap(in Doing d, Vector3 right)
        {
            if (d.airborne) rise = d.rise;
            float down = Mathf.InverseLerp(4.6f, -4.6f, rise) * 2f, run = Mathf.InverseLerp(1f, 3.5f, Mathf.Abs(d.speed));
            int at = down < 1f ? 0 : 1;
            float part = Mathf.SmoothStep(0f, 1f, down - at);
            float P(int k) => Mathf.Lerp(Mathf.Lerp(StandLeap[at, k], StandLeap[at + 1, k], part), Mathf.Lerp(RunLeap[at, k], RunLeap[at + 1, k], part), run);
            Vector3 up = fig.up;
            // Beside a wall the knee and the raised arms went into it (user, Dec 30, 2026: "Jumping - leg goes through
            // wall", B1972). Whatever swings forward is pulled in by how little room there is ahead of the hips.
            float ahead = Physics.Raycast(hips.position, Vector3.ProjectOnPlane(fig.forward, Vector3.up).normalized, out var wall, 0.8f, ~0, QueryTriggerInteraction.Ignore)
                && !wall.collider.transform.IsChildOf(fig) ? wall.distance : 0.8f;
            room = Mathf.MoveTowards(room, Mathf.InverseLerp(0.22f, 0.75f, ahead), Time.deltaTime * 6f);
            float In(float deg) => deg > 0f ? deg * room : deg;
            if (spine != null && neck != null)
            {
                float lean = Vector3.SignedAngle(up, Vector3.ProjectOnPlane(neck.position - hips.position, right), right), more = (P(11) - lean) * air;
                Bend(spine, more, right); Bend(neck, -more * 0.7f, right);
            }
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                int n = left == leadL ? 0 : 1;
                Transform thigh = left ? thighL : thighR, calf = left ? calfL : calfR, foot = left ? footL : footR;
                Transform arm = left ? armL : armR, fore = left ? foreL : foreR, hand = left ? handL : handR;
                Vector3 side = left ? -right : right;
                float fwd = In(P(n * 3)), knee = P(n * 3) > 0f ? P(n * 3 + 1) * Mathf.Lerp(0.45f, 1f, room) : P(n * 3 + 1);
                Aim(thigh, calf.position, Quaternion.AngleAxis(-fwd, right) * -up + side * 0.06f, air);
                Aim(calf, foot.position, Quaternion.AngleAxis(knee - fwd, right) * -up, air);
                if (ankleUp > 0f)
                    foot.rotation = Quaternion.Slerp(foot.rotation, Quaternion.AngleAxis(-P(n * 3 + 2), right) * fig.rotation * (left ? levelL : levelR), air);
                float swing = In(P(6 + n * 2)), bent = P(7 + n * 2);
                Vector3 outward = side * Mathf.Tan(P(10) * Mathf.Deg2Rad);
                Aim(arm, fore.position, Quaternion.AngleAxis(-swing, right) * -up + outward, air);
                Aim(fore, hand.position, Quaternion.AngleAxis(-swing - bent, right) * -up + outward * 0.4f, air);
                Paddle(left, -side - up * 0.4f, air * 0.7f);
            }
        }

        /// <summary>No sole goes under the floor: the figure is lifted by as much as its lower foot would sink.</summary>
        void OutOfTheGround(float floor, float dt)
        {
            if (ankleUp <= 0f || toesUp <= 0f) return;
            float size = fig.lossyScale.y;
            float under = Mathf.Min(Mathf.Min(footL.position.y, footR.position.y) - ankleUp * size, Mathf.Min(toesL.position.y, toesR.position.y) - toesUp * size) - floor;
            // And no higher over it than it has to be: what the lower foot misses the floor by, step after step, comes off (B1623).
            // The lowest it has been lately, which creeps up a centimeter a second, so a runner's flight does not count.
            hang = pace > 0.3f ? Mathf.Clamp(Mathf.Min(hang + 0.01f * dt, under), 0f, 0.05f) : 0f;
            sink = Mathf.Lerp(sink, hang, 1f - Mathf.Exp(-5f * dt));
            under -= sink;
            hips.position += Vector3.up * (Mathf.Clamp(-under, 0f, 0.15f) - sink);
        }

        void Unturn(Transform bone, Vector3 along, Vector3 across, float w)
        {
            along.Normalize();
            float off = Vector3.SignedAngle(Vector3.ProjectOnPlane(fig.right, along), Vector3.ProjectOnPlane(bone.rotation * across, along), along);
            float keep = Natural * (float)System.Math.Tanh(off / Natural);
            bone.rotation = Quaternion.AngleAxis((keep - off) * w, along) * bone.rotation;
        }

        Transform Bone(HumanBodyBones b) => anim.GetBoneTransform(b);

        /// <summary>For the build's check of the walk: the way out of the top of a figure's head, in the head's own axes.</summary>
        public static Vector3 CrownOf(Transform figure)
        {
            var look = new WalkFigure();
            look.Find(figure);
            return look.crown;
        }

        /// <summary>Puts the figure away (getting on a horse, driving, a menu): the rider code or the menu has it now.</summary>
        public void Release(bool hide)
        {
            if (fig == null) return;
            Draw(true);
            Unlace();
            shadow.Stop();
            if (moves && anim != null && anim.isActiveAndEnabled)
            {
                anim.SetBool(OnFootId, false);
                anim.SetBool(SeatedId, false);
                anim.SetFloat(PaceId, 0f);
            }
            if (hide && fig.parent == null) fig.gameObject.SetActive(false);
            fig = null;
        }

        /// <summary>After a jump elsewhere (travel, a passage): no easing across the gap.</summary>
        public void Jumped() => footFresh = true;

        void Draw(bool on)
        {
            if (on != hidden) return;
            hidden = !on;
            // Read afresh each time: outfits, hats and coats come and go.
            rends = fig.GetComponentsInChildren<Renderer>(true);
            foreach (var r in rends) if (r != null) r.forceRenderingOff = hidden;
        }

        /// <summary>One frame, after the Animator has posed the figure.</summary>
        public void Step(Transform figure, in Doing d, float dt)
        {
            if (figure == null) return;
            if (fig != figure) { if (fig != null) Release(true); Find(figure); footFresh = true; }
            Lace(d.skates);
            if (fig.parent != null) fig.SetParent(null, true);
            if (!fig.gameObject.activeSelf) { fig.gameObject.SetActive(true); fig.localScale = Vector3.one; footFresh = true; moves = false; }
            Animate(d, dt);
            Place(d, dt);
            if (ready) Pose(d, dt);
            // Backed into a corner, the camera comes right up to the figure: it would fill the screen from inside.
            Draw(d.camera > (hidden ? 0.75f : 0.62f));
        }

        void Animate(in Doing d, float dt)
        {
            if (anim == null || !anim.isActiveAndEnabled || anim.runtimeAnimatorController == null) return;
            if (!moves)
            {
                foreach (var p in anim.parameters) if (p.nameHash == PaceId) moves = true;
                if (!moves) return;
                anim.SetBool(RidingId, false);
                anim.SetFloat(SpeedId, 0f);
            }
            anim.SetBool(OnFootId, true);
            anim.SetBool(SeatedId, d.sitting);
            float go = d.swimming || d.sitting || d.skating || d.sliding || d.astride ? 0f : Mathf.Abs(d.speed);
            // Turning on the spot: small steps instead of spinning like a top.
            bool stepping = go < 0.3f && (Mathf.Abs(d.turn) > 35f || shift > 0.1f) && !d.swimming && !d.sitting && !d.airborne && !d.skating && !d.sliding && !d.astride;
            if (stepping) go = 0.8f;
            pace = Mathf.MoveTowards(pace, go, 12f * dt);
            // The clips play at five quarters of their stored rate (they were recorded at 30 frames a second and are
            // stored at 24), so Pace, in the clips' own meters a second, is that much under the real speed. Slower than
            // the walk or faster than the fast run, the steps themselves slow down or quicken, and feet don't slide.
            const float Quick = 1.25f;
            float slow = Girl ? SlowGirl : SlowBoy, jog = Jog, fast = Fast;
            // A walk stays a walk up to a brisk 1.9 m/s, its steps quickening, and changes to a run over the next half meter
            // a second: half of each at once is neither, and the legs look lost (B1589).
            float want = pace / Quick, at = want < jog ? Mathf.Lerp(slow, jog, Mathf.InverseLerp(1.9f, 2.5f, pace)) : Mathf.Min(want, fast);
            float rate = pace < 0.15f ? 1f : Mathf.Clamp(pace / at, 0.55f, 2.2f);
            if (d.airborne) rate *= 0.35f;
            anim.SetFloat(PaceId, pace < 0.15f ? 0f : at);
            anim.SetFloat(MoveRateId, d.speed < -0.2f ? -rate : rate);
        }

        static readonly RaycastHit[] below = new RaycastHit[12];

        void Place(in Doing d, float dt)
        {
            Quaternion face = Quaternion.Euler(0f, d.yaw, 0f);
            float y = d.feet.y;
            if (!d.airborne && !d.swimming && !d.sitting && !d.diving && !d.climbing && !d.sliding && !d.astride)
            {
                // Feet on the floor itself: the walking capsule rides a few centimeters over it, more on a slope.
                int n = Physics.RaycastNonAlloc(d.feet + Vector3.up * 0.6f, Vector3.down, below, 1.0f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore);
                float best = float.MinValue;
                for (int i = 0; i < n; i++)
                    if (!(below[i].collider is CharacterController) && below[i].collider.GetComponentInParent<CharacterController>() == null)
                        best = Mathf.Max(best, below[i].point.y);
                if (best > d.feet.y - 0.4f && best < d.feet.y + 0.12f) y = best;
                y += SkateLift;                      // up on the blades
                // Steps and curbs are eased, not popped.
                footY = footFresh || Mathf.Abs(footY - y) > 0.6f ? y : Mathf.Lerp(footY, y, 1f - Mathf.Exp(-16f * dt));
            }
            else footY = y;
            bool fresh = footFresh;
            if (footFresh) { downL = downR = false; slipL = slipR = Vector3.zero; hang = sink = 0f; }
            footFresh = false;
            Vector3 at = new Vector3(d.feet.x, footY, d.feet.z);
            if (d.sitting != satWas)
            {
                satWas = d.sitting;
                bool near = !fresh && (at - baseAt).sqrMagnitude < 6.25f;          // not carried off somewhere else
                shift = near ? 1f : 0f;
                shiftFrom = baseAt; shiftRot = baseRot;
                if (!near && !d.sitting) seated = 0f;
            }
            if (d.sitting) { seatAt = d.seat; seatFloor = d.floor; }
            if (fresh || d.airborne || d.swimming || d.diving) shift = 0f;
            shift = Mathf.MoveTowards(shift, 0f, dt * 2.2f);
            float k = Mathf.SmoothStep(0f, 1f, shift);
            baseAt = Vector3.Lerp(at, shiftFrom, k);
            baseRot = Quaternion.Slerp(face, shiftRot, k);
            fig.SetPositionAndRotation(baseAt, baseRot);
        }

        void Pose(in Doing d, float dt)
        {
            // How far into each pose, eased.
            if (wasAir && !d.airborne) land = 1f;
            if (d.airborne && !wasAir && ready) leadL = Vector3.Dot(calfL.position - calfR.position, fig.forward) >= 0f;
            wasAir = d.airborne;
            air = Mathf.MoveTowards(air, d.airborne ? 1f : 0f, dt * (d.airborne ? 10f : 6f));
            land = Mathf.MoveTowards(land, 0f, dt * 3.6f);
            swim = Mathf.MoveTowards(swim, d.swimming ? 1f : 0f, dt * 2.5f);
            seated = Mathf.MoveTowards(seated, d.sitting ? 1f : 0f, dt * 3.2f);
            plunge = Mathf.MoveTowards(plunge, d.diving ? 1f : 0f, dt * (d.diving ? 4f : 2.5f));
            climb = Mathf.MoveTowards(climb, d.climbing ? 1f : 0f, dt * 3f);
            skate = Mathf.MoveTowards(skate, d.skating && !d.airborne ? 1f : 0f, dt * 4f);
            slideBy = Mathf.MoveTowards(slideBy, d.sliding ? 1f : 0f, dt * 3.5f);
            astride = Mathf.MoveTowards(astride, d.astride ? 1f : 0f, dt * 2f);
            Apply(d, dt);
        }

        /// <summary>For the build's stills: the figure in one pose at once, on top of whatever clip it is in.</summary>
        public void PoseForStill(Transform figure, in Doing d, float strokeAt)
        {
            Find(figure);
            footFresh = true;
            Lace(d.skates);
            if (fig.parent != null) fig.SetParent(null, true);
            fig.gameObject.SetActive(true);
            Place(d, 0f);
            air = d.airborne ? 1f : 0f; swim = d.swimming ? 1f : 0f; under = d.surface ? 0f : 1f; seated = d.sitting ? 1f : 0f; land = 0f; stroke = strokeAt;
            plunge = d.diving ? 1f : 0f; climb = d.climbing ? 1f : 0f;
            skate = d.skating ? 1f : 0f; effort = d.skateEffort; skatePhase = strokeAt; slideBy = d.sliding ? 1f : 0f; astride = d.astride ? 1f : 0f;
            holdL = d.holdL ? 1f : 0f; holdR = d.holdR ? 1f : 0f;
            // A clip sampled in the editor carries its own travel; in the game the figure stays over its feet.
            if (ready && !d.sitting && !d.swimming && !d.diving && !d.climbing && !d.sliding && !d.astride) fig.position += Vector3.ProjectOnPlane(d.feet - hips.position, Vector3.up);
            if (ready) Apply(d, 0f);
            Draw(d.camera > 0.62f);
        }

        void Apply(in Doing d, float dt)
        {
            Vector3 right = fig.right, fwd = fig.forward;
            if (seated > 0.001f && !d.swimming) Sit(d);
            if (swim > 0.001f || plunge > 0.001f || climb > 0.001f || slideBy > 0.001f || astride > 0.001f)
            {
                if (swim > 0.001f) Swim(d, dt);
                else { Straighten(thighL, calfL, footL, acrossL, 1f); Straighten(thighR, calfR, footR, acrossR, 1f); }
                if (plunge > 0.001f) Plunge(d);
                if (climb > 0.001f) Climb(d);
                if (slideBy > 0.001f) SlideDown(d);
                if (astride > 0.001f) Astride(d, dt);
                if (swim > 0.001f) Shade(); else shadow.Stop();
                return;
            }
            shadow.Stop();
            if (!d.sitting)
            {
                Straighten(thighL, calfL, footL, acrossL, 1f - seated); Straighten(thighR, calfR, footR, acrossR, 1f - seated);
                Tip(1f - seated);
                Carry();
                if (skate > 0.001f) Skate(d, dt);
                else if (!d.airborne && seated < 0.01f) OutOfTheGround(footY, dt);
                Plant(d, dt);
            }
            if (air > 0.001f) Leap(d, right);
            if (land > 0.001f && !d.airborne)
            {
                // The knees give on landing, with the feet staying where they are.
                float give = Mathf.Sin(land * Mathf.PI) * 0.13f;
                Vector3 l = footL.position, r = footR.position;
                Quaternion lr = footL.rotation, rr = footR.rotation;
                hips.position += Vector3.down * give;
                if (spine != null) Bend(spine, give * 80f, right);
                Limb(thighL, calfL, footL, l, fwd); Limb(thighR, calfR, footR, r, fwd);
                footL.rotation = lr; footR.rotation = rr;
            }
            holdL = Mathf.MoveTowards(holdL, d.holdL ? 1f : 0f, dt * 5f);
            holdR = Mathf.MoveTowards(holdR, d.holdR ? 1f : 0f, dt * 5f);
            if (holdL > 0.001f && d.holdL) Hold(true, d.handL, holdL, !d.holdR);
            if (holdR > 0.001f && d.holdR) Hold(false, d.handR, holdR, !d.holdL);
        }

        /// <summary>A hand on a handle: the wrist stops a hand's half short of it, the palm lies on it (from above on a bar
        /// at the waist, from the side on a handle lower down or a hose), and the fingers close round it.</summary>
        void Hold(bool left, Vector3 grip, float w, bool alone)
        {
            Vector3 outward = left ? -fig.right : fig.right, elbow = -fig.forward + outward * 0.4f - Vector3.up * 0.5f;
            Transform arm = left ? armL : armR, fore = left ? foreL : foreR, hand = left ? handL : handR;
            float above = alone ? 0f : Mathf.InverseLerp(0.8f, 0.95f, grip.y - fig.position.y);
            Vector3 palm = Vector3.Slerp(-outward, Vector3.down, above).normalized, free = hand.position;
            Limb(arm, fore, hand, Vector3.Lerp(free, grip, w), elbow);
            Vector3 along = (hand.position - fore.position).normalized;
            Limb(arm, fore, hand, Vector3.Lerp(free, grip - along * 0.085f - palm * 0.01f, w), elbow);
            Paddle(left, palm, w);
            Fist(left, palm, w);
            // The bar runs through the closed fingers: the hand goes where the hollow of the fist is on the grip.
            Transform knuckle = Bone(left ? HumanBodyBones.LeftMiddleProximal : HumanBodyBones.RightMiddleProximal);
            if (knuckle == null) return;
            Vector3 hollow = Vector3.zero; int joints = 0;
            for (var t = knuckle; t != null && joints < 4; t = t.childCount > 0 ? t.GetChild(0) : null) { hollow += t.position; joints++; }
            Quaternion held = hand.rotation;
            Limb(arm, fore, hand, hand.position + (grip - hollow / joints) * w, elbow);
            hand.rotation = held;
        }

        /// <summary>The fingers curl toward the palm: 1 is closed round a handle, a runner's hand is about half that.</summary>
        void Fist(bool left, Vector3 palm, float w)
        {
            Transform index = Bone(left ? HumanBodyBones.LeftIndexProximal : HumanBodyBones.RightIndexProximal);
            if (index == null || index.childCount == 0) return;
            Vector3 axis = Vector3.Cross(index.GetChild(0).position - index.position, palm);
            if (axis.sqrMagnitude < 1e-10f) return;
            axis.Normalize();
            foreach (var first in new[] { index, Bone(left ? HumanBodyBones.LeftMiddleProximal : HumanBodyBones.RightMiddleProximal),
                Bone(left ? HumanBodyBones.LeftRingProximal : HumanBodyBones.RightRingProximal), Bone(left ? HumanBodyBones.LeftLittleProximal : HumanBodyBones.RightLittleProximal) })
            {
                var joint = first;
                for (int k = 0; k < 3 && joint != null; k++)
                {
                    Bend(joint, (k == 0 ? 58f : k == 1 ? 72f : 38f) * w, axis);
                    joint = joint.childCount > 0 ? joint.GetChild(0) : null;
                }
            }
        }

        /// <summary>Hips on the seat, feet on the floor (or hanging, on a high stool).</summary>
        void Sit(in Doing d)
        {
            // On the way down once the figure is over the seat; getting up, the hips leave the seat they were on.
            float w = Mathf.SmoothStep(0f, 1f, d.sitting ? Mathf.Min(seated, 1f - shift) : seated);
            // The hip joints sit about 10 cm over whatever you sit on.
            Vector3 want = (d.sitting ? d.seat : seatAt) + Vector3.up * 0.1f;
            Vector3 by = (want - hips.position) * w;
            fig.position += by;
            Vector3 fwd = fig.forward;
            foreach (bool left in new[] { true, false })
            {
                Transform thigh = left ? thighL : thighR, calf = left ? calfL : calfR, foot = left ? footL : footR;
                float over = foot.position.y - ((d.sitting ? d.floor : seatFloor) + 0.09f + SkateLift);
                if (over > 0.28f) continue;                                  // out of reach of the floor: hanging
                Quaternion flat = foot.rotation;
                Limb(thigh, calf, foot, foot.position + Vector3.down * (over * w), fwd + Vector3.up * 0.3f);
                foot.rotation = flat;
            }
            LapHand(true, d.holdL ? 0f : w);
            LapHand(false, d.holdR ? 0f : w);
        }

        /// <summary>A sitter's hand lies on the thigh, palm down, the fingers toward the knee.</summary>
        void LapHand(bool left, float w)
        {
            if (w < 0.001f) return;
            Transform thigh = left ? thighL : thighR, calf = left ? calfL : calfR;
            Transform arm = left ? armL : armR, fore = left ? foreL : foreR, hand = left ? handL : handR;
            Vector3 along = calf.position - thigh.position, outward = left ? -fig.right : fig.right;
            Vector3 up = Vector3.ProjectOnPlane(Vector3.up, along).normalized;
            Vector3 wrist = thigh.position + along * 0.48f + up * 0.105f;      // a thigh's half and a wrist's half
            Limb(arm, fore, hand, Vector3.Lerp(hand.position, wrist, w), -fig.forward + outward * 0.7f - Vector3.up * 0.3f);
            Paddle(left, -up, w);
            Transform middle = Bone(left ? HumanBodyBones.LeftMiddleProximal : HumanBodyBones.RightMiddleProximal);
            if (middle != null) Aim(hand, middle.position, along.normalized - up * 0.08f, w);
        }

        /// <summary>A front crawl at the top of the water, a breaststroke under it (B1667), treading water when still.</summary>
        void Swim(in Doing d, float dt)
        {
            float go = Mathf.Clamp01(Mathf.Abs(d.speed) / 1.2f);
            // Under water with fins (B1573): long and narrow like a diver, the arms back along the body, driven by the legs.
            float dash = d.surface ? 0f : Mathf.InverseLerp(5.3f, 6.5f, Mathf.Abs(d.speed));
            under = Mathf.MoveTowards(under, d.surface ? 0f : 1f, dt * 2.5f);
            float breast = Mathf.SmoothStep(0f, 1f, under) * (1f - dash);
            float was = stroke;
            stroke += dt * Mathf.Lerp(Mathf.Lerp(0.55f, 0.65f, go), Mathf.Lerp(0.5f, 0.85f, Mathf.InverseLerp(1f, 5f, Mathf.Abs(d.speed))), breast);
            // A splash as each hand goes in ahead, at the surface (not down in the sea city).
            if (go > 0.4f && d.surface && Mathf.Floor(was * 2f) != Mathf.Floor(stroke * 2f))
                GameSound.SoundOut.Play(GameSound.SoundBank.PickFirst("Foot/Water/walk"), fig.position + Vector3.up * 1.2f + fig.forward * 0.5f, GameSound.Bus.Footsteps, 0.55f, 0.1f, 0.2f, 1f, 20f);
            float w = Mathf.SmoothStep(0f, 1f, swim);
            // Lie forward in the water about the chest, which stays where the player floats.
            Vector3 chest = fig.position + Vector3.up * 1.2f;
            Quaternion lie = fig.rotation * Quaternion.Euler(Mathf.Lerp(Mathf.Lerp(12f, 76f, go), 84f, Mathf.Max(dash, breast * go)) * w, 0f, 0f);
            Vector3 up = lie * Vector3.up, front = lie * Vector3.forward, right = lie * Vector3.right;   // toward the head, the chest, the right
            // The body rolls with each stroke, the shoulder of the arm that comes back over the water up; the head stays level.
            float roll = SwimCrawl.Roll(stroke) * go * (1f - Mathf.Max(dash, breast)) * w;
            lie *= Quaternion.Euler(0f, roll, 0f);
            fig.SetPositionAndRotation(chest - up * 1.2f, lie);
            Vector3 side = lie * Vector3.right, chestward = lie * Vector3.forward;
            if (neck != null) Bend(neck, -roll * 0.4f, up);
            if (head != null) Bend(head, -roll * 0.5f, up);
            // Looking ahead over the water.
            float lift = Mathf.Lerp(0f, 48f, go) * w;
            if (neck != null) Bend(neck, -lift * 0.5f, right);
            if (head != null) Bend(head, -lift * 0.5f, right);
            float kick = stroke * Mathf.PI * 2f * Mathf.Lerp(1.4f, 3f, go), size = Mathf.Lerp(Mathf.Lerp(22f, 10f, go), 21f, dash);
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                float s = Mathf.Sin(kick + (left ? 0f : Mathf.PI));
                Transform thigh = left ? thighL : thighR, calf = left ? calfL : calfR, foot = left ? footL : footR;
                Vector3 outward = left ? -side : side;
                float frog = breast * go;
                Vector3 thighTo = Quaternion.AngleAxis(s * size - (1f - go) * 28f, right) * -up,
                    calfTo = Quaternion.AngleAxis(s * size * 0.6f + 8f + (1f - go) * 34f, right) * -up;
                Aim(thigh, calf.position, Vector3.Slerp(thighTo, SwimBreast.Limb(SwimBreast.Thigh, stroke, outward * 0.7f, up, chestward), frog), w);
                Aim(calf, foot.position, Vector3.Slerp(calfTo, SwimBreast.Limb(SwimBreast.Shin, stroke, outward * 0.7f, up, chestward), frog), w);
                Bend(foot, 40f * go * (1f - frog) * w, right);               // toes pointed
                Transform toes = left ? toesL : toesR;
                if (toes != null && frog > 0f)
                {
                    // Turned out for the kick; in the glide, with the legs straight and together, the toes point back.
                    Vector3 shin = SwimBreast.Limb(SwimBreast.Shin, stroke, Vector3.right, Vector3.up, Vector3.forward);
                    float glide = Mathf.InverseLerp(0.8f, 0.96f, -shin.y);
                    Aim(foot, toes.position, Vector3.Slerp(SwimBreast.Limb(SwimBreast.Foot, stroke, outward, up, chestward), (chestward * 0.25f - up).normalized, glide), frog * w);
                }
                // Arms: a real swimmer's crawl (SwimCrawl, B1667), the right arm half a stroke behind the left.
                float phase = stroke + (left ? 0f : 0.5f);
                Vector3 upper = Vector3.Slerp(SwimCrawl.Arm(0, phase, outward, up, chestward), SwimBreast.Limb(SwimBreast.UpperArm, stroke, outward, up, chestward), breast),
                    fore = Vector3.Slerp(SwimCrawl.Arm(1, phase, outward, up, chestward), SwimBreast.Limb(SwimBreast.Forearm, stroke, outward, up, chestward), breast);
                // Still: elbows a little out, hands sculling to and fro in front of the chest.
                float scull = Mathf.Sin(stroke * Mathf.PI * 4f) * 0.35f;
                Vector3 restU = (outward * 0.45f - up * 0.8f + front * 0.4f).normalized;
                Vector3 restF = (front * 0.8f + outward * (0.35f + scull) - up * 0.1f).normalized;
                Transform arm = left ? armL : armR, lower = left ? foreL : foreR, hand = left ? handL : handR;
                Vector3 backU = (outward * 0.3f - up + front * 0.05f).normalized, backF = (outward * 0.02f - up + front * 0.1f).normalized;
                Aim(arm, lower.position, Vector3.Slerp(Vector3.Slerp(restU, upper, go), backU, dash), w);
                Aim(lower, hand.position, Vector3.Slerp(Vector3.Slerp(restF, fore, go), backF, dash), w);
                // The palm pushes the water back and goes in flat, never turned up; still, it presses down on the water.
                Paddle(left, Vector3.Slerp(Vector3.Slerp(front * 0.5f - up, front - up, go).normalized, -outward, dash).normalized, w);
            }
            Afloat(d, w * (1f - go));
        }

        /// <summary>A dive (B1677): the body long and straight about the chest, arms stretched ahead with the head between them,
        /// legs together and toes pointed.</summary>
        void Plunge(in Doing d)
        {
            float w = Mathf.SmoothStep(0f, 1f, plunge);
            if (d.diving) diveTip = d.divePitch;
            Vector3 chest = baseAt + Vector3.up * 1.2f;
            Quaternion lie = Quaternion.Slerp(fig.rotation, baseRot * Quaternion.Euler(diveTip, 0f, 0f), w);
            fig.SetPositionAndRotation(chest - lie * Vector3.up * 1.2f, lie);
            Vector3 up = lie * Vector3.up, front = lie * Vector3.forward, right = lie * Vector3.right;
            if (spine != null && neck != null) Bend(spine, -Vector3.SignedAngle(up, Vector3.ProjectOnPlane(neck.position - hips.position, right), right) * w, right);
            if (head != null && crown != Vector3.zero) Bend(head, -Vector3.SignedAngle(up, Vector3.ProjectOnPlane(head.rotation * crown, right), right) * 0.7f * w, right);
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                Vector3 outward = left ? -right : right;
                Transform thigh = left ? thighL : thighR, calf = left ? calfL : calfR, foot = left ? footL : footR, toes = left ? toesL : toesR;
                Aim(thigh, calf.position, -up + front * 0.05f, w);
                Aim(calf, foot.position, -up - front * 0.04f - outward * 0.03f, w);
                if (toes != null) Aim(foot, toes.position, -up + front * 0.3f, w);
                Transform arm = left ? armL : armR, fore = left ? foreL : foreR, hand = left ? handL : handR;
                Aim(arm, fore.position, up + front * 0.22f - outward * 0.12f, w);
                Aim(fore, hand.position, up + front * 0.12f - outward * 0.42f, w);
                Paddle(left, front, w);
            }
        }

        float diveTip;

        /// <summary>How far out from a ladder's rungs the climber stands.</summary>
        public const float LadderStand = 0.36f;

        /// <summary>Up a ladder hand over hand (B1677): each hand and the other side's foot stay on a rung while the body rises
        /// past, then reach for the next but one. Rungs are 0.3 m apart, the top one 0.3 m over the deck.</summary>
        void Climb(in Doing d)
        {
            float w = Mathf.SmoothStep(0f, 1f, climb);
            if (d.climbing) rungs = d.ladder;
            Vector3 right = baseRot * Vector3.right, fwd = baseRot * Vector3.forward, plane = rungs - fwd * 0.04f;
            float risen = baseAt.y - rungs.y;
            if (spine != null) Bend(spine, 7f * w, right);
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                Vector3 outward = left ? -right : right;
                float Rung(float reach, bool first, out float moving)
                {
                    float s = (risen + reach) / 0.6f + (first ? 0f : 0.5f), i = Mathf.Floor(s);
                    float go = Mathf.Clamp01((s - i - 0.55f) / 0.45f);
                    moving = Mathf.Sin(go * Mathf.PI);
                    return (i + Mathf.SmoothStep(0f, 1f, go)) * 0.6f - (first ? 0f : 0.3f) - 0.6f;
                }
                float y = Mathf.Min(0f, Rung(1.2f, !left, out float step));
                Transform thigh = left ? thighL : thighR, calf = left ? calfL : calfR, foot = left ? footL : footR;
                Vector3 sole = plane + outward * 0.11f - fwd * (0.12f + 0.1f * step) + Vector3.up * (y + Mathf.Max(0.08f, ankleUp));
                Limb(thigh, calf, foot, Vector3.Lerp(foot.position, sole, w), fwd + outward * 0.3f);
                foot.rotation = Quaternion.Slerp(foot.rotation, fig.rotation * (left ? levelL : levelR), w);
                float grip = Mathf.Min(0.3f, Rung(2.05f, left, out step));
                Hold(left, plane + outward * 0.17f - fwd * (0.09f * step) + Vector3.up * grip, w * Mathf.InverseLerp(0.45f, 0.7f, grip - risen), false);
            }
        }

        Vector3 rungs;

        static readonly SwimShadow shadow = new SwimShadow();      // one player, one shadow

        /// <summary>The swimmer's soft shadow on the bottom (B1673).</summary>
        void Shade()
        {
            if (!shadow.Begin(fig, neck != null ? neck.position : fig.position + Vector3.up, swim)) return;
            if (neck != null) shadow.Part(hips.position, neck.position, 0.16f);
            if (head != null) shadow.Part(head.position, head.position + (head.position - neck.position).normalized * 0.16f, 0.09f);
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                Transform thigh = left ? thighL : thighR, calf = left ? calfL : calfR, foot = left ? footL : footR;
                Transform arm = left ? armL : armR, fore = left ? foreL : foreR, hand = left ? handL : handR;
                shadow.Part(thigh.position, calf.position, 0.08f);
                shadow.Part(calf.position, foot.position + (foot.position - calf.position) * 0.25f, 0.055f);
                shadow.Part(arm.position, fore.position, 0.05f);
                shadow.Part(fore.position, hand.position + (hand.position - fore.position) * 0.5f, 0.045f);
            }
            shadow.End();
        }

        /// <summary>A swimmer's hand: straight on from the arm, the palm turned toward `palm` (half in the forearm, half at
        /// the wrist, as a real one turns), the fingers closed.</summary>
        void Paddle(bool left, Vector3 palm, float w)
        {
            Transform fore = left ? foreL : foreR, hand = left ? handL : handR;
            Transform index = Bone(left ? HumanBodyBones.LeftIndexProximal : HumanBodyBones.RightIndexProximal),
                middle = Bone(left ? HumanBodyBones.LeftMiddleProximal : HumanBodyBones.RightMiddleProximal),
                ring = Bone(left ? HumanBodyBones.LeftRingProximal : HumanBodyBones.RightRingProximal),
                little = Bone(left ? HumanBodyBones.LeftLittleProximal : HumanBodyBones.RightLittleProximal);
            if (index == null || middle == null || little == null) return;
            Aim(hand, middle.position, hand.position - fore.position, w * 0.8f);
            for (int pass = 0; pass < 2; pass++)
            {
                Vector3 along = (hand.position - fore.position).normalized;
                Vector3 now = Vector3.Cross(middle.position - hand.position, index.position - little.position) * (left ? -1f : 1f);
                now = Vector3.ProjectOnPlane(now, along);
                Vector3 to = Vector3.ProjectOnPlane(palm, along);
                if (now.sqrMagnitude < 1e-10f || to.sqrMagnitude < 1e-4f) break;
                float turn = Vector3.SignedAngle(now, to, along) * w;
                Bend(pass == 0 ? fore : hand, pass == 0 ? turn * 0.5f : turn, along);
            }
            // Each finger lies along the middle one.
            if (middle.childCount == 0) return;
            Vector3 straight = middle.GetChild(0).position - middle.position;
            foreach (var f in new[] { index, ring, little })
                if (f != null && f.childCount > 0) Aim(f, f.GetChild(0).position, straight, w * 0.85f);
        }

        static void Bend(Transform bone, float degrees, Vector3 axis)
        {
            if (bone != null) bone.rotation = Quaternion.AngleAxis(degrees, axis) * bone.rotation;
        }

        /// <summary>Turns a bone so its child lies along dir, by weight w.</summary>
        static void Aim(Transform bone, Vector3 child, Vector3 dir, float w)
        {
            Vector3 now = child - bone.position;
            if (now.sqrMagnitude < 1e-8f || dir.sqrMagnitude < 1e-8f) return;
            bone.rotation = Quaternion.Slerp(Quaternion.identity, Quaternion.FromToRotation(now, dir), w) * bone.rotation;
        }

        /// <summary>Two bones to a point, the joint between them bending toward `toward`.</summary>
        static void Limb(Transform a, Transform b, Transform c, Vector3 target, Vector3 toward)
        {
            float ab = (b.position - a.position).magnitude, bc = (c.position - b.position).magnitude;
            Vector3 to = target - a.position;
            float len = Mathf.Clamp(to.magnitude, Mathf.Abs(ab - bc) + 0.01f, ab + bc - 0.002f);
            if (to.sqrMagnitude < 1e-8f || ab < 1e-4f || bc < 1e-4f) return;
            Vector3 dir = to.normalized, side = Vector3.ProjectOnPlane(toward, dir);
            if (side.sqrMagnitude < 1e-6f) return;
            side.Normalize();
            float cos = Mathf.Clamp((ab * ab + len * len - bc * bc) / (2f * ab * len), -1f, 1f);
            Vector3 joint = a.position + dir * (ab * cos) + side * (ab * Mathf.Sqrt(1f - cos * cos));
            Vector3 end = a.position + dir * len;
            Aim(a, b.position, joint - a.position, 1f);
            Aim(b, c.position, end - b.position, 1f);
        }
    }
}
