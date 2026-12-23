using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The rider figure in the saddle. The seat point follows the horse's moving back (not a rigid point),
    /// the legs open to wrap the horse's barrel, and the upper body leans and gives with the gait.
    /// </summary>
    public class RanchRider : MonoBehaviour
    {
        public Transform anchor;
        [Tooltip("Share of the back's movement the seat follows.")]
        public float follow = 0.9f;

        RanchHorse horse;
        Transform seat, back, thighL, thighR, calfL, calfR, spine, pelvis;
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
            spine = Bone(HumanBodyBones.Spine, "spine_01");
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

        public void Sit(RanchHorse h)
        {
            FindBones();
            horse = h;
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
            bounce = 0f;
            if (anim != null) anim.SetBool("Riding", true);
        }

        public void Stand()
        {
            if (seat != null) seat.localPosition = seatRest;
            horse = null;
            seat = null;
            transform.SetParent(null, true);
            gameObject.SetActive(false);
        }

        static readonly int RidingId = Animator.StringToHash("Riding");
        static readonly int RideSitId = Animator.StringToHash("RideSit");
        float notSitting;

        // Keeps the sitting pose on. An Animator forgets its parameters whenever its object is switched off and
        // on again (outfit, hat or look changes, memory saving), and the rider then stood in the stirrups with
        // straight legs through the horse ("the person's legs look like they're going into the horse", user,
        // Dec 22, 2026; B532). So the Riding flag is set every frame, and the sit clip is started directly if
        // the animator still has not reached it after half a second.
        void Update()
        {
            if (horse == null || seat == null || anim == null || !anim.isActiveAndEnabled) return;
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

            // Seat rides the back: the same rise, fall and surge as the spine under the saddle.
            float backSpeed = 0f;
            if (back != null && seat.parent != null)
            {
                Vector3 now = seat.parent.InverseTransformPoint(back.position);
                // The back's resting place is read again at every halt. It used to be read once, on getting on:
                // from a horse with its head down or mid-stride, the rider then sat above the saddle for the whole
                // ride ("not sitting on the saddle - hovering above", user, Dec 22, 2026; B472).
                if (horse.Speed < 0.05f && !horse.Jumping) backRest = Vector3.Lerp(backRest, now, 1f - Mathf.Exp(-dt / 0.5f));
                Vector3 delta = now - backRest;
                delta.x = 0f;
                delta.y = Mathf.Clamp(delta.y, -0.4f, 2.5f);     // a jump lifts the back well over a meter
                delta.z = Mathf.Clamp(delta.z, -0.5f, 0.5f);
                seat.localPosition = seatRest + delta * follow;
                backSpeed = (now.y - lastBackY) / dt;
                lastBackY = now.y;
            }

            // Posting trot: the rider rises out of the saddle on every other beat of the trot and sits on the
            // one between, with the legs opening at hip and knee so the feet stay where they were.
            bool trotting = horse.Gait == 2 && !Breeds.HorseBreed.Racks(horse) && !horse.Jumping && Mathf.Abs(horse.Speed - horse.gaitSpeeds[2]) < horse.gaitSpeeds[2] * 0.35f;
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

            // Legs wrap the barrel.
            Spread(thighL, calfL);
            Spread(thighR, calfR);

            // Upper body: forward with pace, back when slowing, and a little give against the back's motion.
            float pace = Mathf.InverseLerp(0f, horse.gaitSpeeds[horse.gaitSpeeds.Length - 1], horse.Speed);
            float wantLean = Mathf.Lerp(0f, 13f, pace) + (horse.Airborne ? 9f : 0f) + 7f * up;
            lean = Mathf.Lerp(lean, wantLean, 1f - Mathf.Exp(-5f * dt));
            // A posting rider takes the trot in the legs, so the upper body stays quieter than when sitting.
            float give = trotting ? 3.5f : 9f;
            bounce = Mathf.Lerp(bounce, Mathf.Clamp(-backSpeed * give, -7f, 7f), 1f - Mathf.Exp(-14f * dt));
            if (spine != null)
                spine.rotation = Quaternion.AngleAxis(lean + bounce, transform.right) * spine.rotation;
            if (pelvis != null)
                pelvis.rotation = Quaternion.AngleAxis(-bounce * 0.5f, transform.right) * pelvis.rotation;
        }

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
