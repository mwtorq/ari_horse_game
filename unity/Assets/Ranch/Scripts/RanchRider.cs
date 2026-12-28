using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The rider figure in the saddle. The seat point follows the horse's moving back (not a rigid point),
    /// the legs open to wrap the horse's barrel, and the upper body leans and gives with the gait.
    /// </summary>
    public partial class RanchRider : MonoBehaviour
    {
        public Transform anchor;
        [Tooltip("Share of the back's movement the seat follows.")]
        public float follow = 0.9f;

        IRiderMount horse;      // a RanchHorse, or a traveler's horse on the road (B790)
        Transform seat, back, thighL, thighR, calfL, calfR, footL, footR, spine, pelvis;
        Transform armL, armR, foreL, foreR, handL, handR, middleL, middleR, thumbL, thumbR;
        Transform[][] fingersL, fingersR;      // index, middle, ring, little: proximal, middle, tip

        Transform[][] Fingers(bool left)
        {
            string side = left ? "_l" : "_r";
            var ids = left
                ? new[] { HumanBodyBones.LeftIndexProximal, HumanBodyBones.LeftMiddleProximal, HumanBodyBones.LeftRingProximal, HumanBodyBones.LeftLittleProximal }
                : new[] { HumanBodyBones.RightIndexProximal, HumanBodyBones.RightMiddleProximal, HumanBodyBones.RightRingProximal, HumanBodyBones.RightLittleProximal };
            string[] names = { "index", "middle", "ring", "pinky" };
            var all = new Transform[4][];
            for (int f = 0; f < 4; f++)
            {
                var chain = new Transform[3];
                for (int j = 0; j < 3; j++)
                    chain[j] = Bone((HumanBodyBones)((int)ids[f] + j), $"{names[f]}_0{j + 1}{side}");
                all[f] = chain;
            }
            return all;
        }
        Vector3 backRest, seatRest;
        Animator anim;
        float lean, bounce, lastBackY, post, lastBackSpeed;
        bool rising;
        int beat;
        float beatAt;
        bool hasBones;

        void FindBones()
        {
            if (hasBones) return;
            hasBones = true;
            anim = GetComponent<Animator>();
            thighL = Bone(HumanBodyBones.LeftUpperLeg, "thigh_l");
            thighR = Bone(HumanBodyBones.RightUpperLeg, "thigh_r");
            calfL = Bone(HumanBodyBones.LeftLowerLeg, "calf_l");
            calfR = Bone(HumanBodyBones.RightLowerLeg, "calf_r");
            footL = Bone(HumanBodyBones.LeftFoot, "foot_l");
            footR = Bone(HumanBodyBones.RightFoot, "foot_r");
            spine = Bone(HumanBodyBones.Spine, "spine_01");
            armL = Bone(HumanBodyBones.LeftUpperArm, "upperarm_l");
            armR = Bone(HumanBodyBones.RightUpperArm, "upperarm_r");
            foreL = Bone(HumanBodyBones.LeftLowerArm, "lowerarm_l");
            foreR = Bone(HumanBodyBones.RightLowerArm, "lowerarm_r");
            handL = Bone(HumanBodyBones.LeftHand, "hand_l");
            handR = Bone(HumanBodyBones.RightHand, "hand_r");
            fingersL = Fingers(true);
            fingersR = Fingers(false);
            middleL = Bone(HumanBodyBones.LeftMiddleProximal, "middle_01_l");
            middleR = Bone(HumanBodyBones.RightMiddleProximal, "middle_01_r");
            thumbL = Bone(HumanBodyBones.LeftThumbProximal, "thumb_01_l");
            thumbR = Bone(HumanBodyBones.RightThumbProximal, "thumb_01_r");
            pelvis = Bone(HumanBodyBones.Hips, "pelvis");
        }

        Transform Bone(HumanBodyBones id, string name)
        {
            if (anim != null && anim.isHuman)
            {
                Transform t = anim.GetBoneTransform(id);
                if (t != null) return t;
            }
            foreach (Transform t in GetComponentsInChildren<Transform>(true))
                if (t.name == name) return t;
            return null;
        }

        public void Sit(IRiderMount h)
        {
            FindBones();
            horse = h;
            cart = (h as RanchHorse)?.cart;
            ForgetReins();
            seat = h.seat;
            back = h.backBone;
            transform.SetParent(seat, false);
            transform.localRotation = Quaternion.identity;
            transform.localScale = Vector3.one;
            transform.localPosition = anchor != null ? -anchor.localPosition : new Vector3(0f, -0.86f, 0f);
            gameObject.SetActive(true);
            seatRest = seat.localPosition;
            if (back != null && seat.parent != null)
            {
                backRest = seat.parent.InverseTransformPoint(back.position);
                lastBackY = backRest.y;
            }
            lean = 0f;
            halfSeat = 0f;
            brace = 0f;
            canterSeat = 0f;
            hipRoll = 0f;
            bounce = 0f;
            saddle = null;
            hasSaddleSeat = false;
            stirAt = 0f;
            if (anim != null) anim.SetBool("Riding", true);
            climb = 1f;
            seatedLocal = transform.localPosition;
        }

        // ------------------------------------------------------------------ getting on and off
        // Getting on used to be a jump cut from standing to sitting. Now the rider stands at the horse's left side
        // facing the saddle, left hand on the neck and right hand on the saddle, puts her left foot in the iron,
        // stands up in it, then swings over and sits down (B783), in about 1.6 s. Getting off is the same played
        // backward: she stands in the left iron, swings her right leg over and steps down.
        float climb = 1f;
        bool climbOff;
        Vector3 seatedLocal;
        const float ClimbTime = 1.6f, OffTime = 1.3f, FootPart = 0.16f, StepUpPart = 0.42f;

        /// <summary>True while the rider is getting on or off (getting off stays true until she is stood down).</summary>
        public bool Climbing => climb < 1f || climbOff;

        /// <summary>Getting off has played to the end: the player now steps down (RanchPlayer).</summary>
        public bool OffDone => climbOff && climb >= 1f;

        /// <summary>Starts the getting-on movement; call right after Sit. Skipped if the horse is already moving.</summary>
        public void ClimbOn()
        {
            if (horse == null || horse.Speed > 0.5f || cart != null) return;
            climbOff = false;
            climb = 0f;
            if (!hasStir) { try { FindStirrups(); } catch (System.Exception) { hasStir = false; } }
            if (anim != null) anim.SetBool(RidingId, false);
            Climb(0f);
        }

        /// <summary>Starts getting off; true if it plays (the caller then gets off once Climbing is false).</summary>
        public bool ClimbOff()
        {
            if (horse == null || seat == null || cart != null || horse.Speed > 0.5f || climb < 1f || climbOff) return false;
            climbOff = true;
            climb = 0f;
            return true;
        }

        /// <summary>Editor stills: the rider part way through getting on (0 standing beside the horse, 1 seated).</summary>
        public void PoseClimbForStill(float at)
        {
            if (horse == null || seat == null) return;
            if (!hasStir) { try { FindStirrups(); } catch (System.Exception) { hasStir = false; } }
            climbOff = false;
            climb = Mathf.Clamp01(at);
            Climb(0f);
            climb = 1f;
        }

        /// <summary>How far on she is: 0 on the ground, 1 seated (getting off runs it backward).</summary>
        float OnAmount => climbOff ? 1f - climb : climb;

        void Climb(float dt)
        {
            // Asked to move off already while getting on: the rest goes quickly.
            float time = climbOff ? OffTime : ClimbTime;
            climb = Mathf.Min(1f, climb + dt / time * (!climbOff && horse.Speed > 0.6f ? 4f : 1f));
            float p = OnAmount;
            Transform h = horse.transform;
            SeatOnSaddle();
            Vector3 sat = seat.TransformPoint(seatedLocal);
            Quaternion satRot = seat.rotation;
            // Standing on the ground at the left, a little behind the saddle, facing it.
            Vector3 ground = new Vector3(sat.x, h.position.y, sat.z) - h.right * 0.62f - h.forward * 0.1f;
            Quaternion facing = Quaternion.AngleAxis(80f, h.up) * h.rotation;
            // The left iron, where her foot goes; without a saddle (bareback), about where an iron would hang.
            Vector3 iron = hasStir && stirSpace != null ? stirSpace.TransformPoint(stirL) + h.up * 0.075f - h.forward * 0.06f - h.right * 0.04f
                                                        : sat - h.up * 0.55f - h.right * 0.3f;
            // Standing in the iron: her body rises until the left foot bears her weight on it.
            float rise = Mathf.Clamp(iron.y - ground.y - 0.04f, 0.3f, 0.8f);
            Vector3 up = ground + h.up * rise + h.right * 0.16f;
            Vector3 pos;
            Quaternion rot;
            float footW, handW;
            if (p < FootPart)
            {
                // Foot up into the iron, the body still on the ground.
                pos = ground;
                rot = facing;
                footW = Mathf.SmoothStep(0f, 1f, p / FootPart);
                handW = footW;
            }
            else if (p < StepUpPart)
            {
                float u = Mathf.SmoothStep(0f, 1f, (p - FootPart) / (StepUpPart - FootPart));
                pos = Vector3.Lerp(ground, up, u);
                rot = Quaternion.Slerp(facing, Quaternion.AngleAxis(55f, h.up) * h.rotation, u);
                footW = 1f;
                handW = 1f;
            }
            else
            {
                // Over and down: she turns to face ahead early, so her legs are astride by the time she is over the
                // saddle, the left foot still in the iron.
                float u = Mathf.SmoothStep(0f, 1f, (p - StepUpPart) / (1f - StepUpPart));
                pos = Vector3.Lerp(up, sat, u) + h.up * (0.08f * Mathf.Sin(u * Mathf.PI));
                rot = Quaternion.Slerp(Quaternion.AngleAxis(55f, h.up) * h.rotation, satRot, Mathf.SmoothStep(0f, 1f, Mathf.Clamp01(u * 2.2f)));
                footW = 1f - Mathf.SmoothStep(0.7f, 1f, u);       // seated, the stirrup pass takes over
                handW = 1f - Mathf.SmoothStep(0.2f, 0.8f, u);
            }
            transform.SetPositionAndRotation(pos, rot);
            if (climb >= 1f && !climbOff)
            {
                transform.localPosition = seatedLocal;
                transform.localRotation = Quaternion.identity;
                ShowReins(true);
                return;
            }
            ShowReins(false);
            // Left foot in the iron, the knee bending forward toward the horse.
            if (footW > 0.01f && footL != null && thighL != null && calfL != null)
            {
                Vector3 t = Vector3.Lerp(footL.position, iron, footW);
                Place(thighL, calfL, footL, t, transform.forward, false);
            }
            // Left hand on the neck in front of the saddle, right hand on the saddle.
            if (handW > 0.01f && handL != null && handR != null)
            {
                Vector3 neck = sat + h.up * 0.62f + h.forward * 0.42f - h.right * 0.12f;
                Vector3 pommel = sat + h.up * 0.72f + h.forward * 0.08f - h.right * 0.06f;
                Reach(armL, foreL, handL, Vector3.Lerp(handL.position, neck, handW), -h.right);
                Reach(armR, foreR, handR, Vector3.Lerp(handR.position, pommel, handW), h.right);
            }
        }

        public void Stand()
        {
            if (seat != null) seat.localPosition = seatRest;
            climb = 1f;
            climbOff = false;
            horse = null;
            cart = null;
            ForgetReins();
            seat = null;
            transform.SetParent(null, true);
            gameObject.SetActive(false);
        }

        static readonly int RidingId = Animator.StringToHash("Riding");
        static readonly int RideSitId = Animator.StringToHash("RideSit");
        float notSitting, halfSeat, brace, canterSeat, hipRoll, backSwing = 0.3f;

        // Keeps the sitting pose on. An Animator forgets its parameters whenever its object is switched off and
        // on again (outfit, hat or look changes, memory saving), and the rider then stood in the stirrups with
        // straight legs through the horse ("the person's legs look like they're going into the horse", user,
        // Dec 22, 2026; B532). So the Riding flag is set every frame, and the sit clip is started directly if
        // the animator still has not reached it after half a second.
        void Update()
        {
            if (horse == null || seat == null || anim == null || !anim.isActiveAndEnabled) return;
            // Getting on, the legs bend into the sitting pose only as the rider swings over.
            if (Climbing) { anim.SetBool(RidingId, OnAmount > StepUpPart); notSitting = 0f; return; }
            anim.SetBool(RidingId, true);
            if (anim.runtimeAnimatorController == null) return;
            var st = anim.GetCurrentAnimatorStateInfo(0);
            if (st.shortNameHash == RideSitId || anim.IsInTransition(0)) { notSitting = 0f; return; }
            notSitting += Time.deltaTime;
            if (notSitting > 0.5f && anim.HasState(0, RideSitId)) { anim.Play(RideSitId, 0, 0f); notSitting = 0f; }
        }

        // After the animators have posed the horse and the rider for this frame.
        void LateUpdate()
        {
            if (horse == null || seat == null) return;
            float dt = Mathf.Max(Time.deltaTime, 0.0001f);
            if (cart != null) { DriveCart(dt); return; }
            if (Climbing) { Climb(Time.deltaTime); return; }

            // Seat rides the back: the same rise, fall and surge as the spine under the saddle.
            float backSpeed = 0f;
            if (back != null && seat.parent != null)
            {
                Vector3 now = seat.parent.InverseTransformPoint(back.position);
                // The back's resting place is read again at every halt. It used to be read once, on getting on:
                // from a horse with its head down or mid-stride, the rider then sat above the saddle for the whole
                // ride ("not sitting on the saddle - hovering above", user, Dec 22, 2026; B472).
                if (horse.Speed < 0.05f && !horse.Jumping && !(horse is RanchHorse stopping && stopping.HardHalting)) backRest = Vector3.Lerp(backRest, now, 1f - Mathf.Exp(-dt / 0.5f));
                Vector3 delta = now - backRest;
                delta.x = 0f;
                delta.y = Mathf.Clamp(delta.y, -0.4f, 2.5f);     // a jump lifts the back well over a meter
                delta.z = Mathf.Clamp(delta.z, -0.5f, 0.5f);
                // In the hard halt (B1000) the bone she follows, near the withers, swings forward and up as the horse
                // sits down behind; the saddle's seat does not, and following it slid her up onto the pommel
                // (check 51622190444). Braced, she keeps her place in the saddle.
                delta.z *= 1f - brace;
                delta.y *= 1f - 0.6f * brace;
                if (!SeatOnSaddle()) seat.localPosition = seatRest + delta * follow;
                backSpeed = (now.y - lastBackY) / dt;
                lastBackY = now.y;
            }

            // Posting trot: the rider rises out of the saddle on every other beat of the trot and sits on the
            // one between, with the legs opening at hip and knee so the feet stay where they were.
            // Only an English saddle is posted: a Western rider sits the slow jog (travelers thread, Dec 24), and
            // bareback there is nothing to rise from.
            bool trotting = PostsTheTrot && horse.Gait == 2 && !Breeds.HorseBreed.Racks(horse as Component) && !horse.Jumping && Mathf.Abs(horse.Speed - horse.gaitSpeeds[2]) < horse.gaitSpeeds[2] * 0.35f;
            if (back == null || seat.parent == null) seat.localPosition = seatRest;
            if (lastBackSpeed < 0f && backSpeed >= 0f && Time.time - beatAt > 0.2f)
            {
                beatAt = Time.time;
                // The back has just bottomed out and starts up: one beat of the trot.
                beat++;
                rising = trotting && beat % 2 == 0;
            }
            if (!trotting) rising = false;
            lastBackSpeed = backSpeed;
            post = Mathf.MoveTowards(post, rising ? 1f : 0f, dt / (rising ? 0.13f : 0.17f));
            float up = Mathf.SmoothStep(0f, 1f, post);
            if (up > 0.001f)
            {
                seat.localPosition += Vector3.up * (0.085f * up);
                Extend(thighL, calfL, 15f * up);
                Extend(thighR, calfR, 15f * up);
            }

            // Half seat (B788): at a gallop and over a jump a rider gets up off the horse's back, seat just clear of the
            // saddle, weight in the stirrups, body folded forward from the hips. Before, she sat upright in the
            // saddle at a flat gallop. At a canter she still sits.
            float top = horse.gaitSpeeds[horse.gaitSpeeds.Length - 1];
            float canterSpeed = horse.gaitSpeeds.Length > 3 ? horse.gaitSpeeds[3] : top * 0.6f;
            float wantHalf = horse.Jumping ? 1f : Mathf.InverseLerp(Mathf.Lerp(canterSpeed, top, 0.35f), top * 0.92f, horse.Speed);
            // Hard halt (B1000): she sits down deep, shoulders back behind the hips, heels down, instead of staying up
            // in the half seat while the horse plants its hind legs.
            bool halting = horse is RanchHorse ridden && ridden.HardHalting;
            brace = Mathf.Lerp(brace, halting ? 1f : 0f, 1f - Mathf.Exp(-(halting ? 7f : 2.5f) * dt));
            wantHalf *= 1f - brace;
            halfSeat = Mathf.Lerp(halfSeat, wantHalf, 1f - Mathf.Exp(-3.5f * dt));
            if (halfSeat > 0.01f && up < 0.5f)
            {
                seat.localPosition += Vector3.up * (0.065f * halfSeat);
                Extend(thighL, calfL, 11f * halfSeat);
                Extend(thighR, calfR, 11f * halfSeat);
            }

            // Canter seat (B1005): a good rider sits the canter, seat in the saddle and the hips swinging with the
            // horse's rocking back, the pelvis rolling about 6 degrees forward and back in each stride while the
            // shoulders stay quiet and upright. It fades in at canter speed and out as the half seat takes over.
            // The roll follows the back's own rise and fall, scaled by how far it swings, so it keeps time with the clip.
            float wantCanter = horse.Jumping || horse.Airborne ? 0f
                : Mathf.InverseLerp(Mathf.Lerp(horse.gaitSpeeds[2], canterSpeed, 0.55f), canterSpeed, horse.Speed);
            wantCanter *= (1f - halfSeat) * (1f - brace) * (1f - up);
            canterSeat = Mathf.Lerp(canterSeat, wantCanter, 1f - Mathf.Exp(-4f * dt));
            backSwing = Mathf.Max(Mathf.Abs(backSpeed), Mathf.Lerp(backSwing, 0.3f, 1f - Mathf.Exp(-1.5f * dt)));
            // The back coming up rolls the pelvis back under her; going down, the seat swings forward into the stride.
            float wantRoll = -6f * canterSeat * Mathf.Clamp(backSpeed / Mathf.Max(backSwing, 0.05f), -1f, 1f);
            hipRoll = Mathf.Lerp(hipRoll, wantRoll, 1f - Mathf.Exp(-16f * dt));
            // Rolled before the legs are posed, so the feet still find the irons.
            if (pelvis != null)
                pelvis.rotation = Quaternion.AngleAxis(hipRoll, transform.right) * pelvis.rotation;

            // Legs wrap the barrel.
            Spread(thighL, calfL);
            Spread(thighR, calfR);
            // Feet in the irons (user, Dec 23: "Rider not in stirrups").
            Stirrups();

            // Upper body: forward with pace, back when slowing, and a little give against the back's motion.
            float pace = Mathf.InverseLerp(0f, horse.gaitSpeeds[horse.gaitSpeeds.Length - 1], horse.Speed);
            float wantLean = Mathf.Lerp(0f, 13f, pace) + (horse.Airborne ? 9f : 0f) + 7f * up + 12f * halfSeat;
            wantLean = Mathf.Lerp(wantLean, -12f, brace);
            lean = Mathf.Lerp(lean, wantLean, 1f - Mathf.Exp(-5f * dt));
            // A posting rider takes the trot in the legs, so the upper body stays quieter than when sitting.
            // Sitting the canter, the hips take the stride, so the shoulders give only half as much.
            float give = (trotting ? 3.5f : 9f) * (1f - 0.5f * canterSeat);
            bounce = Mathf.Lerp(bounce, Mathf.Clamp(-backSpeed * give, -7f, 7f), 1f - Mathf.Exp(-14f * dt));
            // The spine turns back by the hip roll (the pelvis was rolled above), so the upper body stays upright.
            if (spine != null)
                spine.rotation = Quaternion.AngleAxis(lean + bounce - hipRoll, transform.right) * spine.rotation;
            if (pelvis != null)
                pelvis.rotation = Quaternion.AngleAxis(-bounce * 0.5f, transform.right) * pelvis.rotation;
            LookAhead(dt);
            Hands();
        }

        // ------------------------------------------------------------------ driving the cart (B1812)
        Jobs.HorseCart cart;

        /// <summary>For the build's stills, which run no frames: seated on the cart's bench with the reins.</summary>
        public void PoseCartForStill() { if (cart != null) { FindBones(); DriveCart(10f); } }

        /// <summary>On the cart's front bench: hips on the cushion, knees together and bent, feet on the foot rest, the back
        /// upright and giving a little with the road, and the reins in both hands.</summary>
        void DriveCart(float dt)
        {
            Transform c = cart.transform;
            float s = c.localScale.y;
            if (seat != null) seat.localPosition = seatRest;
            transform.rotation = c.rotation;
            if (pelvis == null) return;
            transform.position += c.TransformPoint(cart.seat) + c.up * 0.075f - pelvis.position;       // the hip joints sit this far over the cushion
            for (int k = 0; k < 2; k++)
            {
                Transform thigh = k == 0 ? thighL : thighR, calf = k == 0 ? calfL : calfR, foot = k == 0 ? footL : footR;
                if (thigh == null || calf == null || foot == null) continue;
                float side = k == 0 ? -1f : 1f;
                Vector3 t = c.TransformPoint(cart.foot + Vector3.right * (0.13f * side / s)) + c.up * 0.075f;
                Quaternion sole = foot.rotation;
                CityLife.CityPlay.IK(thigh, calf, foot, t, c.up + c.forward * 0.5f + c.right * (0.08f * side));
                foot.rotation = sole;
            }
            lean = Mathf.Lerp(lean, 3f + 3f * Mathf.InverseLerp(0f, 6f, horse.Speed), 1f - Mathf.Exp(-4f * dt));
            if (spine != null) spine.rotation = Quaternion.AngleAxis(lean, c.right) * spine.rotation;
            LookAhead(dt);
            Hands();
        }

        // ------------------------------------------------------------------ looking where she rides
        // A rider looks where she is going (B659): into a turn the head turns first and furthest, the shoulders a
        // little after it. Before, she stared straight between the horse's ears through every turn.
        Transform riderHead, riderNeck, riderChest;
        const float ChinDown = 6f;
        float lookTurn;
        bool lookFound;

        void LookAhead(float dt)
        {
            if (!lookFound)
            {
                lookFound = true;
                riderHead = Bone(HumanBodyBones.Head, "head");
                riderNeck = Bone(HumanBodyBones.Neck, "neck_01");
                riderChest = Bone(HumanBodyBones.Chest, "spine_03");
            }
            float want = horse.Speed > 0.2f || horse.Pivoting ? horse.Steering : 0f;
            lookTurn = Mathf.Lerp(lookTurn, want, 1f - Mathf.Exp(-4f * dt));
            // Chin level: the rig's head sits tipped a little up, so it is brought down to look ahead between the
            // ears (travelers thread, Dec 24: "the chin tilts slightly up").
            if (riderHead != null) riderHead.Rotate(transform.right, ChinDown, Space.World);
            // Folded forward in the half seat, she still looks ahead, not down at the mane.
            if (halfSeat > 0.01f)
            {
                if (riderNeck != null) riderNeck.Rotate(transform.right, -7f * halfSeat, Space.World);
                if (riderHead != null) riderHead.Rotate(transform.right, -9f * halfSeat, Space.World);
            }
            if (Mathf.Abs(lookTurn) < 0.01f) return;
            Vector3 up = horse.transform.up;
            if (riderChest != null && riderChest != spine) riderChest.Rotate(up, lookTurn * 7f, Space.World);
            if (riderNeck != null) riderNeck.Rotate(up, lookTurn * 10f, Space.World);
            if (riderHead != null) riderHead.Rotate(up, lookTurn * 16f, Space.World);
        }

        // ------------------------------------------------------------------ hands on the reins
        // A rider carries the hands just above and in front of the withers, a hand's width apart, elbows bent at
        // the sides; the sit pose left them hanging on the thighs. Each arm reaches there, shoulder to elbow to wrist.
        // Measured from the hips: since she sits down in the saddle (B1603) the hands are carried higher over them, clear
        // of the withers and the horn.
        const float HandsAhead = 0.24f, HandsUp = 0.13f, HandsApart = 0.085f;
        Vector3 bitRest;
        bool bitSeen;

        void Hands()
        {
            if (horse == null || pelvis == null) return;
            Transform h = horse.transform;
            Vector3 mid = pelvis.position + h.forward * (cart != null ? 0.33f : HandsAhead) + h.up * (cart != null ? 0.17f : HandsUp);
            // Faster gaits: the hands come a little forward and lower with the rider's forward seat.
            float pace = Mathf.InverseLerp(horse.gaitSpeeds[1], horse.gaitSpeeds[horse.gaitSpeeds.Length - 1], horse.Speed);
            mid += h.forward * (0.05f * pace) - h.up * (0.04f * pace);
            // Following hands (B657): the head nods with every stride (over 20 cm at a canter), and a rider's
            // hands go with it, elbows opening and closing, so the reins neither snatch nor flap. The hands take
            // half of the bit's swing forward and back and a quarter of its rise and fall, about where it rests.
            if (bitBoneL != null && bitBoneR != null)
            {
                Vector3 bit = h.InverseTransformPoint((bitBoneL.TransformPoint(bitLocalL) + bitBoneR.TransformPoint(bitLocalR)) * 0.5f);
                float dt = Time.deltaTime;
                if (!bitSeen || (bit - bitRest).sqrMagnitude > 0.6f * 0.6f) { bitRest = bit; bitSeen = true; }
                else if (dt > 0f) bitRest = Vector3.Lerp(bitRest, bit, 1f - Mathf.Exp(-1.1f * dt));
                Vector3 swing = bit - bitRest;
                mid += h.forward * Mathf.Clamp(swing.z * 0.5f, -0.05f, 0.08f) + h.up * Mathf.Clamp(swing.y * 0.25f, -0.03f, 0.03f);
            }
            Reach(armL, foreL, handL, mid - h.right * HandsApart, -h.right);
            Reach(armR, foreR, handR, mid + h.right * HandsApart, h.right);
            Grip(foreL, handL, middleL, thumbL, fingersL, h.right);
            Grip(foreR, handR, middleR, thumbR, fingersR, -h.right);
            Reins();
        }

        /// <summary>The hand closed on the rein as a rider holds it: thumb on top, fingers closed round the rein,
        /// palm toward the horse's neck, and the wrist straight in line with the forearm, tipped a little down toward
        /// the bit.</summary>
        void Grip(Transform fore, Transform hand, Transform middle, Transform thumb, Transform[][] fingers, Vector3 palm)
        {
            if (fore == null || hand == null || middle == null || thumb == null) return;
            Transform h = horse.transform;
            Vector3 f0 = middle.position - hand.position, t0 = thumb.position - hand.position;
            if (f0.sqrMagnitude < 1e-6f) return;
            Vector3 arm = (hand.position - fore.position).normalized;
            Vector3 want = Vector3.Slerp(arm, (h.forward - h.up * 0.35f).normalized, 0.35f);
            Vector3 up = h.up - want * Vector3.Dot(h.up, want);
            Vector3 thumbSide = t0 - f0.normalized * Vector3.Dot(t0, f0.normalized);
            if (up.sqrMagnitude < 1e-6f || thumbSide.sqrMagnitude < 1e-8f) return;
            hand.rotation = Quaternion.LookRotation(want, up) * Quaternion.Inverse(Quaternion.LookRotation(f0, thumbSide)) * hand.rotation;
            // Close the fingers toward the palm, joint by joint, so each turns about its own bend.
            float[] curl = { 62f, 78f, 48f };
            if (fingers != null)
                foreach (var chain in fingers)
                    for (int j = 0; j < 3; j++)
                    {
                        var b = chain[j];
                        if (b == null) break;
                        Transform next = j < 2 ? chain[j + 1] : (b.childCount > 0 ? b.GetChild(0) : null);
                        Vector3 d = next != null ? next.position - b.position : b.position - (j > 0 ? chain[j - 1].position : hand.position);
                        Vector3 axis = Vector3.Cross(d, palm);
                        if (axis.sqrMagnitude < 1e-8f) continue;
                        b.Rotate(axis.normalized, curl[j], Space.World);
                    }
            // The thumb lies along the top of the closed fingers.
            Transform tn = thumb.childCount > 0 ? thumb.GetChild(0) : null;
            if (tn != null)
            {
                Vector3 axis = Vector3.Cross(tn.position - thumb.position, palm);
                if (axis.sqrMagnitude > 1e-8f) thumb.Rotate(axis.normalized, 22f, Space.World);
            }
        }

        /// <summary>Two-bone reach with the elbow down, back and a little out to the side.</summary>
        void Reach(Transform upper, Transform mid, Transform end, Vector3 t, Vector3 outward)
        {
            if (upper == null || mid == null || end == null) return;
            Transform h = horse.transform;
            Vector3 a = upper.position;
            float l1 = (mid.position - a).magnitude, l2 = (end.position - mid.position).magnitude;
            if (l1 < 0.05f || l2 < 0.05f) return;
            Vector3 to = t - a;
            float d = Mathf.Clamp(to.magnitude, Mathf.Abs(l1 - l2) + 0.01f, l1 + l2 - 0.005f);
            Vector3 dir = to.normalized;
            Vector3 pole = -h.up * 0.6f - h.forward * 0.35f + outward * 0.25f;
            Vector3 n = pole - dir * Vector3.Dot(pole, dir);
            if (n.sqrMagnitude < 1e-6f) return;
            n.Normalize();
            float cosA = Mathf.Clamp((l1 * l1 + d * d - l2 * l2) / (2f * l1 * d), -1f, 1f);
            Vector3 elbow = a + dir * (l1 * cosA) + n * (l1 * Mathf.Sqrt(1f - cosA * cosA));
            upper.rotation = Quaternion.FromToRotation(mid.position - a, elbow - a) * upper.rotation;
            Vector3 wrist = a + dir * d;
            mid.rotation = Quaternion.FromToRotation(end.position - mid.position, wrist - mid.position) * mid.rotation;
        }

        // ------------------------------------------------------------------ feet in the stirrups
        // The stirrups are part of the saddle mesh (the model's western saddle, or the English one built for each
        // coat), skinned to the horse, so their place differs by breed and saddle. On getting on, and whenever the
        // saddle shown changes, the saddle is baked once and the lowest point of each side's outer part (the iron's
        // tread, below the flap or fender) is kept in the horse's back-bone space. Each frame each leg then reaches,
        // hip to knee to ankle, so the ball of the foot sits on the tread. Bareback: the legs hang as before.
        Renderer saddle;
        /// <summary>True with an English saddle on: the only tack a rider rises to the trot in.</summary>
        bool PostsTheTrot => saddle != null && saddle.enabled && saddle.gameObject.activeInHierarchy && saddle.gameObject.name == "Tack_SaddleEnglish";
        Transform stirSpace;
        Vector3 stirL, stirR;
        bool hasStir;
        float stirAt;

        // The dip of the saddle's seat, between cantle and pommel, on the spine bone under it (B1603). The seat point
        // used to be one fixed place on every horse, and she sat up to 30 cm behind the saddle and above it on some
        // breeds and gaits. Kept on the bone, she stays down in the saddle however the horse moves.
        Transform saddleBone;
        Vector3 saddleSeat;
        bool hasSaddleSeat;

        /// <summary>Puts the seat in the dip of the saddle the horse wears; false bareback, or if none was found.</summary>
        bool SeatOnSaddle()
        {
            if (!hasSaddleSeat || saddleBone == null || seat == null || seat.parent == null) return false;
            if (saddle == null || !saddle.enabled || !saddle.gameObject.activeInHierarchy) return false;
            Vector3 at = seat.parent.InverseTransformPoint(saddleBone.TransformPoint(saddleSeat));
            at.x = seatRest.x;
            seat.localPosition = at;
            return true;
        }

        /// <summary>Finds the dip from the saddle's drawn points: along the middle of the horse's back, the lowest place
        /// of the saddle's top between its highest place behind (cantle) and its highest in front (pommel or horn).</summary>
        void FindSaddleSeat(SkinnedMeshRenderer smr, Vector3[] world)
        {
            hasSaddleSeat = false;
            const float Step = 0.025f;
            Transform h = horse.transform;
            Vector3 o = h.position;
            float back0 = float.MaxValue, front0 = float.MinValue, highest = float.MinValue;
            foreach (var w in world)
                if (Mathf.Abs(Vector3.Dot(w - o, h.right)) < 0.06f) highest = Mathf.Max(highest, Vector3.Dot(w - o, h.up));
            foreach (var w in world)
            {
                // Only the top of the saddle: the girth passes under the middle too.
                if (Mathf.Abs(Vector3.Dot(w - o, h.right)) >= 0.06f || Vector3.Dot(w - o, h.up) < highest - 0.35f) continue;
                float f = Vector3.Dot(w - o, h.forward);
                back0 = Mathf.Min(back0, f);
                front0 = Mathf.Max(front0, f);
            }
            int n = Mathf.CeilToInt((front0 - back0) / Step);
            if (highest == float.MinValue || n < 8 || n > 80) return;
            var top = new float[n];
            for (int i = 0; i < n; i++) top[i] = float.MinValue;
            foreach (var w in world)
            {
                float u = Vector3.Dot(w - o, h.up);
                if (Mathf.Abs(Vector3.Dot(w - o, h.right)) >= 0.06f || u < highest - 0.35f) continue;
                int i = Mathf.Clamp((int)((Vector3.Dot(w - o, h.forward) - back0) / Step), 0, n - 1);
                top[i] = Mathf.Max(top[i], u);
            }
            int cantle = -1, pommel = -1, dip = -1;
            for (int i = 0; i < n / 2; i++) if (top[i] > float.MinValue && (cantle < 0 || top[i] > top[cantle])) cantle = i;
            for (int i = n / 2; i < n; i++) if (top[i] > float.MinValue && (pommel < 0 || top[i] > top[pommel])) pommel = i;
            if (cantle < 0 || pommel < 0) return;
            for (int i = cantle; i <= pommel; i++) if (top[i] > float.MinValue && (dip < 0 || top[i] < top[dip])) dip = i;
            // The dip is flat for a hand's width: its middle.
            int from = dip, to = dip;
            while (from > cantle && top[from - 1] < top[dip] + 0.012f) from--;
            while (to < pommel && top[to + 1] < top[dip] + 0.012f) to++;
            float ahead = back0 + ((from + to) * 0.5f + 0.5f) * Step;
            Vector3 at = o + h.forward * ahead + h.up * top[dip];
            // A find far from the horse's own seat point is an odd saddle mesh: she sits as before.
            Vector3 was = seat.parent != null ? seat.parent.TransformPoint(seatRest) : seat.position;
            Vector3 moved = at - was;
            if (!Application.isPlaying)
                Debug.Log($"[Ranch] saddle seat on {horse.name} ({smr.name}): cantle {back0 + cantle * Step:0.00}/{top[cantle]:0.00}, dip {ahead:0.00}/{top[dip]:0.00}, pommel {back0 + pommel * Step:0.00}/{top[pommel]:0.00} m ahead/up; " +
                          $"seat moves {Vector3.Dot(moved, h.forward):0.00} m ahead, {Vector3.Dot(moved, h.up):0.00} m up");
            if (Mathf.Abs(Vector3.Dot(moved, h.forward)) > 0.6f || Mathf.Abs(Vector3.Dot(moved, h.up)) > 0.6f) return;
            Transform best = null;
            float bestD = float.MaxValue;
            for (int pass = 0; pass < 2 && best == null; pass++)
                foreach (var b in smr.bones)
                {
                    if (b == null || (pass == 0 && b.name.IndexOf("spine", System.StringComparison.OrdinalIgnoreCase) < 0)) continue;
                    float d = (b.position - at).sqrMagnitude;
                    if (d < bestD) { bestD = d; best = b; }
                }
            saddleBone = best != null ? best : back;
            if (saddleBone == null) return;
            saddleSeat = saddleBone.InverseTransformPoint(at);
            hasSaddleSeat = true;
        }
        static Mesh bakeMesh;

        Renderer FindSaddle()
        {
            Renderer best = null;
            int bestVerts = 0;
            foreach (var r in horse.GetComponentsInChildren<SkinnedMeshRenderer>(false))
            {
                if (!r.enabled || r.sharedMesh == null) continue;
                string n = r.gameObject.name;
                if (n == "Tack_SaddleEnglish") return r;
                if (n.StartsWith("Tack_") || n == "Martingale") continue;
                var mats = r.sharedMaterials;
                bool tack = mats.Length > 0;
                foreach (var m in mats)
                {
                    string mn = m != null ? m.name.ToLowerInvariant() : "";
                    if (!mn.Contains("tack") || mn.Contains("shoe") || mn.Contains("martingale")) { tack = false; break; }
                }
                if (tack && r.sharedMesh.vertexCount > bestVerts) { best = r; bestVerts = r.sharedMesh.vertexCount; }
            }
            return best;
        }

        void FindStirrups()
        {
            hasStir = false;
            hasSaddleSeat = false;
            saddle = FindSaddle();
            var smr = saddle as SkinnedMeshRenderer;
            if (smr == null) return;
            if (bakeMesh == null) bakeMesh = new Mesh();
            Transform h = horse.transform;
            Vector3[] world = DrawnPoints(smr, horse.name);
            if (world == null) return;
            FindSaddleSeat(smr, world);
            stirSpace = back != null ? back : h;
            Vector3 right = h.right, up = h.up, o = h.position;
            float[] maxSide = new float[2];
            for (int i = 0; i < world.Length; i++)
            {
                float sd = Vector3.Dot(world[i] - o, right);
                int k = sd >= 0f ? 1 : 0;
                maxSide[k] = Mathf.Max(maxSide[k], Mathf.Abs(sd));
            }
            for (int k = 0; k < 2; k++)
            {
                if (maxSide[k] < 0.12f) return;
                float low = float.MaxValue;
                for (int i = 0; i < world.Length; i++)
                {
                    float sd = Vector3.Dot(world[i] - o, right);
                    if ((sd >= 0f ? 1 : 0) != k || Mathf.Abs(sd) < 0.55f * maxSide[k]) continue;
                    low = Mathf.Min(low, Vector3.Dot(world[i], up));
                }
                if (low == float.MaxValue) return;
                // The tread's middle: the points within 2.5 cm of the lowest.
                Vector3 sum = Vector3.zero;
                int n = 0;
                for (int i = 0; i < world.Length; i++)
                {
                    float sd = Vector3.Dot(world[i] - o, right);
                    if ((sd >= 0f ? 1 : 0) != k || Mathf.Abs(sd) < 0.55f * maxSide[k] || Vector3.Dot(world[i], up) > low + 0.025f) continue;
                    sum += world[i]; n++;
                }
                Vector3 tread = stirSpace.InverseTransformPoint(sum / Mathf.Max(1, n));
                if (k == 1) stirR = tread; else stirL = tread;
            }
            hasStir = true;
        }

        /// <summary>A skinned mesh's points where they are drawn now. Skinned by hand from the bones is exact (what
        /// the GPU draws); the bake is the fallback for a mesh the game can't read (the build's meshes aren't), and
        /// it is a few centimeters off on a scaled horse (the Akhal-Teke body). How a baked mesh maps to the world
        /// differs with the model's import scale (the western saddle's model sits under a 100x node): of the three
        /// readings, the one that lands on the drawn mesh is kept. Null if none does.</summary>
        internal static Vector3[] DrawnPoints(SkinnedMeshRenderer smr, string who)
        {
            Transform rt = smr.transform;
            Bounds drawn = smr.bounds;
            Vector3[] world = SkinnedPoints(smr);
            float bestErr = world != null ? 0f : float.MaxValue;
            if (bakeMesh == null) bakeMesh = new Mesh();
            for (int way = world != null ? 3 : 0; way < 3; way++)
            {
                smr.BakeMesh(bakeMesh, way == 0);
                var vs = bakeMesh.vertices;
                if (vs.Length == 0) continue;
                var w = new Vector3[vs.Length];
                Bounds b = new Bounds();
                for (int i = 0; i < vs.Length; i++)
                {
                    w[i] = way == 2 ? rt.localToWorldMatrix.MultiplyPoint3x4(vs[i]) : rt.position + rt.rotation * vs[i];
                    if (i == 0) b = new Bounds(w[i], Vector3.zero); else b.Encapsulate(w[i]);
                }
                // Only the middle is compared: the drawn bounds of a skinned mesh are loose, so their size isn't.
                float err = (b.center - drawn.center).magnitude;
                if (!Application.isPlaying) Debug.Log($"[Ranch] {smr.name} bake way {way} on {who}: middle off {err:0.00} m, size {b.size} vs {drawn.size}");
                if (err < bestErr) { bestErr = err; world = w; }
            }
            return world != null && bestErr <= 1.5f ? world : null;
        }

        /// <summary>The saddle's points where they are drawn now: each point moved by its bones, as the GPU skins it.</summary>
        static Vector3[] SkinnedPoints(SkinnedMeshRenderer smr)
        {
            var mesh = smr.sharedMesh;
            var bones = smr.bones;
            if (mesh == null || !mesh.isReadable || bones == null || bones.Length == 0) return null;
            var bind = mesh.bindposes;
            var weights = mesh.boneWeights;
            var verts = mesh.vertices;
            if (bind.Length != bones.Length || weights.Length != verts.Length) return null;
            // The breed's shape moves the saddle with the coat (B1596).
            for (int b = 0; b < mesh.blendShapeCount; b++)
            {
                float share = smr.GetBlendShapeWeight(b) / Mathf.Max(0.001f, mesh.GetBlendShapeFrameWeight(b, 0));
                if (Mathf.Abs(share) < 0.001f) continue;
                var moved = new Vector3[verts.Length];
                mesh.GetBlendShapeFrameVertices(b, 0, moved, null, null);
                for (int i = 0; i < verts.Length; i++) verts[i] += moved[i] * share;
            }
            var mats = new Matrix4x4[bones.Length];
            for (int i = 0; i < bones.Length; i++)
            {
                if (bones[i] == null) return null;
                mats[i] = bones[i].localToWorldMatrix * bind[i];
            }
            var world = new Vector3[verts.Length];
            for (int i = 0; i < verts.Length; i++)
            {
                var w = weights[i];
                Vector3 v = verts[i];
                world[i] = mats[w.boneIndex0].MultiplyPoint3x4(v) * w.weight0 + mats[w.boneIndex1].MultiplyPoint3x4(v) * w.weight1 +
                           mats[w.boneIndex2].MultiplyPoint3x4(v) * w.weight2 + mats[w.boneIndex3].MultiplyPoint3x4(v) * w.weight3;
            }
            if (!Application.isPlaying) Debug.Log($"[Ranch] saddle skinned by hand: {verts.Length} points, middle {(world.Length > 0 ? world[0] : Vector3.zero)} vs drawn {smr.bounds.center}");
            return world;
        }

        /// <summary>For the build's stills, where LateUpdate does not run: feet into the irons once.</summary>
        /// <summary>Editor stills: the half seat of a flat gallop (call on a freshly posed, seated rider).</summary>
        public void PoseHalfSeatForStill()
        {
            if (horse == null || seat == null) return;
            FindBones();
            if (!hasStir) FindStirrups();
            SeatOnSaddle();
            seat.localPosition += Vector3.up * 0.065f;
            Extend(thighL, calfL, 11f);
            Extend(thighR, calfR, 11f);
            Spread(thighL, calfL);
            Spread(thighR, calfR);
            Stirrups();
            if (spine != null) spine.rotation = Quaternion.AngleAxis(25f, transform.right) * spine.rotation;
            Hands();
            seat.localPosition -= Vector3.up * 0.065f;
        }

        /// <summary>Still of the hard halt (B1000): the seat on the horse's posed back, sat deep, shoulders back. Moves the
        /// horse's seat; the caller puts it back.</summary>
        public void PoseHardHaltForStill()
        {
            if (horse == null || seat == null) return;
            FindBones();
            if (!hasStir) FindStirrups();
            if (back != null && seat.parent != null)
            {
                Vector3 delta = seat.parent.InverseTransformPoint(back.position) - backRest;
                delta.x = 0f;
                delta.y = Mathf.Clamp(delta.y, -0.4f, 2.5f);
                delta.z = 0f;                                  // braced: she keeps her place in the saddle
                delta.y *= 0.4f;
                if (!SeatOnSaddle()) seat.localPosition = seatRest + delta * follow;
            }
            Spread(thighL, calfL);
            Spread(thighR, calfR);
            Stirrups();
            if (spine != null) spine.rotation = Quaternion.AngleAxis(-12f, transform.right) * spine.rotation;
            Hands();
        }

        /// <summary>Still of the canter seat (B1005): sat in the saddle, the pelvis rolled by the stride, the upper body
        /// upright. phase 0..1 runs one stride: 0.25 is the hips furthest forward, 0.75 furthest back.</summary>
        public void PoseCanterSeatForStill(float phase)
        {
            if (horse == null || seat == null) return;
            FindBones();
            if (!hasStir) FindStirrups();
            SeatOnSaddle();
            float roll = 6f * Mathf.Sin(phase * 2f * Mathf.PI);
            if (pelvis != null) pelvis.rotation = Quaternion.AngleAxis(roll, transform.right) * pelvis.rotation;
            Spread(thighL, calfL);
            Spread(thighR, calfR);
            Stirrups();
            if (spine != null) spine.rotation = Quaternion.AngleAxis(6f - roll, transform.right) * spine.rotation;
            Hands();
        }

        public bool PoseStirrupsNow()
        {
            if (horse == null) return false;
            FindBones();
            FindStirrups();
            if (!hasStir) return false;
            stirAt = float.MaxValue;
            // As in play: down in the saddle, and the legs open round the barrel first (LateUpdate does not run for the stills).
            SeatOnSaddle();
            Spread(thighL, calfL);
            Spread(thighR, calfR);
            Vector3 l0 = footL.position, r0 = footR.position;
            Stirrups();
            Hands();
            stirAt = 0f;
            Debug.Log($"[Ranch] stirrups on {horse.name}: saddle {saddle.name}, left tread {stirSpace.TransformPoint(stirL)} foot {l0} -> {footL.position}, " +
                      $"right tread {stirSpace.TransformPoint(stirR)} foot {r0} -> {footR.position}, horse at {horse.transform.position}");
            return true;
        }

        void Stirrups()
        {
            if (horse == null || footL == null || footR == null || thighL == null || thighR == null) return;
            bool saddleGone = saddle == null || !saddle.gameObject.activeInHierarchy || !saddle.enabled;
            if (saddleGone || Time.time > stirAt)
            {
                // Looked for again now and then: tack is changed in the tack room, and a saddle put on later shows.
                if (saddleGone || !hasStir) FindStirrups();
                stirAt = Time.time + 2f;
            }
            if (!hasStir || stirSpace == null) return;
            Transform h = horse.transform;
            // The ankle sits above and a little behind the ball of the foot, which rests on the tread.
            Vector3 lift = h.up * 0.075f - h.forward * 0.06f;
            // A little outside the tread's middle, so the leg comes down outside the fender or flap.
            // A little bend in the knee (travelers thread, Dec 24: the leg hung almost straight). Less is needed since she
            // sits down in the saddle (B1603), so the foot stays on the tread.
            Place(thighL, calfL, footL, UnderHip(thighL, stirSpace.TransformPoint(stirL) + lift - h.right * 0.04f));
            Place(thighR, calfR, footR, UnderHip(thighR, stirSpace.TransformPoint(stirR) + lift + h.right * 0.04f));
        }

        const float KneeTakeUp = 0.015f, HeelToHip = 0.12f;

        Vector3 UnderHip(Transform hip, Vector3 t)
        {
            Transform h = horse.transform;
            float ahead = Vector3.Dot(t - hip.position, h.forward);
            return t + h.up * KneeTakeUp - h.forward * (ahead * HeelToHip);
        }

        void Place(Transform upper, Transform mid, Transform end, Vector3 t) => Place(upper, mid, end, t, horse.transform.forward, true);

        void Place(Transform upper, Transform mid, Transform end, Vector3 t, Vector3 kneeAhead, bool guard)
        {
            if (upper == null || mid == null || end == null) return;
            // A tread found far from the foot is a wrong find (an odd saddle mesh): leave that leg as posed.
            if (guard && (end.position - t).sqrMagnitude > 0.5f * 0.5f) { Debug.Log($"[Ranch] stirrup too far for {end.name}: {(end.position - t).magnitude:0.00} m"); return; }
            Quaternion keepFoot = end.rotation;
            Vector3 a = upper.position, b = mid.position, c = end.position;
            float lab = (b - a).magnitude, lcb = (c - b).magnitude;
            // Out of reach (irons hung for a longer leg): a leg locked straight looks worse than one bent as posed.
            // A few centimeters short is taken up by the leg reaching down straight (heel down) to the iron.
            if (guard && (t - a).magnitude > lab + lcb + 0.05f) return;
            float lat = Mathf.Clamp((t - a).magnitude, 0.05f, lab + lcb - 0.002f);
            Vector3 ca = (c - a).normalized, ba = (b - a).normalized, ab = (a - b).normalized, cb = (c - b).normalized, ta = (t - a).normalized;
            float ac_ab_0 = Mathf.Acos(Mathf.Clamp(Vector3.Dot(ca, ba), -1f, 1f));
            float ba_bc_0 = Mathf.Acos(Mathf.Clamp(Vector3.Dot(ab, cb), -1f, 1f));
            float ac_at_0 = Mathf.Acos(Mathf.Clamp(Vector3.Dot(ca, ta), -1f, 1f));
            float ac_ab_1 = Mathf.Acos(Mathf.Clamp((lcb * lcb - lab * lab - lat * lat) / (-2f * lab * lat), -1f, 1f));
            float ba_bc_1 = Mathf.Acos(Mathf.Clamp((lat * lat - lab * lab - lcb * lcb) / (-2f * lab * lcb), -1f, 1f));
            Vector3 axis0 = Vector3.Cross(c - a, b - a);
            if (axis0.sqrMagnitude < 1e-6f) axis0 = Vector3.Cross(c - a, kneeAhead);   // knee bends forward
            axis0.Normalize();
            Vector3 axis1 = Vector3.Cross(c - a, t - a);
            Quaternion r0 = Quaternion.AngleAxis((ac_ab_1 - ac_ab_0) * Mathf.Rad2Deg, axis0);
            Quaternion r1 = Quaternion.AngleAxis((ba_bc_1 - ba_bc_0) * Mathf.Rad2Deg, axis0);
            Quaternion r2 = axis1.sqrMagnitude < 1e-8f ? Quaternion.identity : Quaternion.AngleAxis(ac_at_0 * Mathf.Rad2Deg, axis1.normalized);
            mid.rotation = r1 * mid.rotation;
            upper.rotation = r2 * r0 * upper.rotation;
            if (guard) KneeForward(upper, mid, t);
            end.rotation = keepFoot;
        }

        /// <summary>In the saddle the knee points ahead and only a little out, the thigh along the flap: a leg bent more to
        /// reach the iron otherwise pushed its knee straight out to the side (B1603). Turns the leg about the line from
        /// hip to iron, so the foot stays.</summary>
        void KneeForward(Transform upper, Transform mid, Vector3 foot)
        {
            Transform h = horse.transform;
            Vector3 line = foot - upper.position;
            if (line.sqrMagnitude < 1e-4f) return;
            line.Normalize();
            float side = Vector3.Dot(upper.position - transform.position, h.right) >= 0f ? 1f : -1f;
            Vector3 knee = Vector3.ProjectOnPlane(mid.position - upper.position, line);
            Vector3 want = Vector3.ProjectOnPlane(h.forward + h.right * (side * KneeOut), line);
            if (knee.sqrMagnitude < 1e-4f || want.sqrMagnitude < 1e-4f) return;
            upper.rotation = Quaternion.AngleAxis(Vector3.SignedAngle(knee, want, line), line) * upper.rotation;
        }

        const float KneeOut = 0.4f;

        /// <summary>Opens the hip so the knee drops (the body has risen) while the lower leg keeps its line.</summary>
        void Extend(Transform thigh, Transform calf, float degrees)
        {
            if (thigh == null || calf == null) return;
            Vector3 right = transform.right;
            Vector3 leg = calf.position - thigh.position;
            // Which way round lowers the knee.
            Vector3 probe = Quaternion.AngleAxis(1f, right) * leg;
            float sign = probe.y < leg.y ? 1f : -1f;
            Quaternion calfKeep = calf.rotation;
            thigh.rotation = Quaternion.AngleAxis(sign * degrees, right) * thigh.rotation;
            calf.rotation = calfKeep;
        }

        void Spread(Transform thigh, Transform calf)
        {
            if (thigh == null || calf == null || horse.riderLegSpread <= 0f) return;
            Vector3 fwd = transform.forward, right = transform.right;
            Vector3 leg = calf.position - thigh.position;
            float side = Vector3.Dot(thigh.position - transform.position, right) >= 0f ? 1f : -1f;
            // Which way round moves this knee away from the horse.
            Vector3 probe = Quaternion.AngleAxis(1f, fwd) * leg;
            float sign = Vector3.Dot(probe - leg, right) * side >= 0f ? 1f : -1f;
            Quaternion open = Quaternion.AngleAxis(sign * horse.riderLegSpread, fwd);
            Quaternion calfKeep = calf.rotation;
            thigh.rotation = open * thigh.rotation;
            // The lower leg keeps hanging straight down the horse's side.
            calf.rotation = calfKeep;
        }
    }
}
