using UnityEngine;

namespace Opening
{
    /// <summary>
    /// The player's rider sitting back on the couch with the pink phone in both hands. Starts from the rider's
    /// own RideSit clip (seated, hands forward), then each frame after the Animator: closes the legs and puts the
    /// feet on the floor, leans the back into the cushions, brings both hands to the phone and tips the head to
    /// look at it (two-bone IK, no extra animation clips needed). Works in edit mode for the CI screenshot.
    /// </summary>
    [DefaultExecutionOrder(200)]
    public class CouchRider : MonoBehaviour
    {
        public Transform phone;            // the pink phone: forward is out of the screen, up along its length
        public Vector3 seat;               // world point the seat anchor sits on
        public Vector3 forward = Vector3.back;
        public float floorY;
        [Range(0f, 1f)] public float lookAtPhone = 1f;
        public float recline = 16f;
        public bool animate = true;        // a slow breath and small shifts while playing

        Animator anim;
        Transform anchor, hips, spine, chest, neck, head;
        Transform thighL, calfL, footL, thighR, calfR, footR;
        Transform armL, foreL, handL, armR, foreR, handR;
        Transform midL, midR, thumbL, thumbR;
        Vector3 faceLocal;
        bool ready;
        HumanPoseHandler poser;
        HumanPose hp;
        Transform[] bodyBones;
        float[] fingerWant;                // per muscle: NaN = leave, else the value for a grip on the phone

        public void Setup(Transform anchorChild)
        {
            anim = GetComponent<Animator>();
            anchor = anchorChild;
            if (anim == null || !anim.isHuman) { Debug.LogWarning("[Opening] rider has no humanoid Animator"); return; }
            hips = anim.GetBoneTransform(HumanBodyBones.Hips);
            spine = anim.GetBoneTransform(HumanBodyBones.Spine);
            chest = anim.GetBoneTransform(HumanBodyBones.Chest) ?? spine;
            neck = anim.GetBoneTransform(HumanBodyBones.Neck);
            head = anim.GetBoneTransform(HumanBodyBones.Head);
            thighL = anim.GetBoneTransform(HumanBodyBones.LeftUpperLeg);
            calfL = anim.GetBoneTransform(HumanBodyBones.LeftLowerLeg);
            footL = anim.GetBoneTransform(HumanBodyBones.LeftFoot);
            thighR = anim.GetBoneTransform(HumanBodyBones.RightUpperLeg);
            calfR = anim.GetBoneTransform(HumanBodyBones.RightLowerLeg);
            footR = anim.GetBoneTransform(HumanBodyBones.RightFoot);
            armL = anim.GetBoneTransform(HumanBodyBones.LeftUpperArm);
            foreL = anim.GetBoneTransform(HumanBodyBones.LeftLowerArm);
            handL = anim.GetBoneTransform(HumanBodyBones.LeftHand);
            armR = anim.GetBoneTransform(HumanBodyBones.RightUpperArm);
            foreR = anim.GetBoneTransform(HumanBodyBones.RightLowerArm);
            handR = anim.GetBoneTransform(HumanBodyBones.RightHand);
            ready = hips != null && head != null && thighL != null && calfL != null && footL != null && thighR != null &&
                    calfR != null && footR != null && armL != null && foreL != null && handL != null && armR != null &&
                    foreR != null && handR != null;
            if (!ready) Debug.LogWarning("[Opening] rider is missing humanoid bones; couch pose skipped");
            midL = anim.GetBoneTransform(HumanBodyBones.LeftMiddleProximal);
            midR = anim.GetBoneTransform(HumanBodyBones.RightMiddleProximal);
            thumbL = anim.GetBoneTransform(HumanBodyBones.LeftThumbProximal);
            thumbR = anim.GetBoneTransform(HumanBodyBones.RightThumbProximal);
            SetupGrip();
        }

        /// <summary>Finger muscles for holding a phone: fingers curled behind it, together, thumbs out over the screen.</summary>
        void SetupGrip()
        {
            try
            {
                poser = new HumanPoseHandler(anim.avatar, anim.transform);
                var names = HumanTrait.MuscleName;
                fingerWant = new float[names.Length];
                int set = 0;
                for (int i = 0; i < names.Length; i++)
                {
                    string n = names[i];
                    float v = float.NaN;
                    bool finger = n.Contains("Index") || n.Contains("Middle") || n.Contains("Ring") || n.Contains("Little");
                    if (n.Contains("Thumb"))
                        v = n.Contains("Spread") ? -0.2f : n.Contains("1") ? 0.1f : 0.2f;
                    else if (finger && n.Contains("Spread")) v = -0.35f;
                    else if (finger && n.Contains("Stretched"))
                    {
                        float k = n.Contains("Index") ? 0.75f : n.Contains("Middle") ? 0.9f : n.Contains("Ring") ? 1f : 1.05f;
                        v = (n.Contains("1") ? -0.45f : n.Contains("2") ? -0.55f : -0.4f) * k;
                    }
                    fingerWant[i] = v;
                    if (!float.IsNaN(v)) set++;
                }
                var bones = new System.Collections.Generic.List<Transform>();
                for (int b = 0; b < (int)HumanBodyBones.LastBone; b++)
                {
                    var hb = (HumanBodyBones)b;
                    string bn = hb.ToString();
                    if (bn.Contains("Thumb") || bn.Contains("Index") || bn.Contains("Middle") || bn.Contains("Ring") || bn.Contains("Little")) continue;
                    var t = anim.GetBoneTransform(hb);
                    if (t != null) bones.Add(t);
                }
                bodyBones = bones.ToArray();
                if (set == 0) { poser = null; Debug.LogWarning("[Opening] no finger muscles found; hands stay open"); }
            }
            catch (System.Exception e) { poser = null; Debug.LogWarning("[Opening] finger grip off: " + e.Message); }
        }

        /// <summary>Curls the fingers (local rotations only); every other bone and the root are put back as they were.</summary>
        void Grip()
        {
            if (poser == null) return;
            var pos = new Vector3[bodyBones.Length];
            var rot = new Quaternion[bodyBones.Length];
            for (int i = 0; i < bodyBones.Length; i++) { pos[i] = bodyBones[i].localPosition; rot[i] = bodyBones[i].localRotation; }
            Vector3 rp = transform.position; Quaternion rr = transform.rotation;
            poser.GetHumanPose(ref hp);
            for (int i = 0; i < fingerWant.Length && i < hp.muscles.Length; i++)
                if (!float.IsNaN(fingerWant[i])) hp.muscles[i] = fingerWant[i];
            poser.SetHumanPose(ref hp);
            transform.SetPositionAndRotation(rp, rr);
            for (int i = 0; i < bodyBones.Length; i++) { bodyBones[i].localPosition = pos[i]; bodyBones[i].localRotation = rot[i]; }
        }

        /// <summary>Plays the seated clip (Riding on) and steps it so the pose is in place, then poses once.</summary>
        public void StepAnimator(float seconds)
        {
            if (anim == null) return;
            anim.applyRootMotion = false;
            anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
            if (HasParam("Riding")) anim.SetBool("Riding", true);
            if (HasParam("Speed")) anim.SetFloat("Speed", 0f);
            anim.Update(0f);
            anim.Update(seconds);
        }

        bool HasParam(string n)
        {
            foreach (var p in anim.parameters) if (p.name == n) return true;
            return false;
        }

        void LateUpdate() { Pose(Application.isPlaying ? Time.time : 0f); }

        public void Pose(float t)
        {
            if (!ready) return;
            // In edit mode nothing re-poses the bones between calls, so start from the clip each time.
            if (!Application.isPlaying && anim != null) anim.Update(0f);
            Vector3 f = forward; f.y = 0f; f = f.sqrMagnitude > 0.001f ? f.normalized : Vector3.forward;
            Vector3 up = Vector3.up, right = Vector3.Cross(up, f);
            transform.rotation = Quaternion.LookRotation(f, up);
            // Seat the figure: its seat anchor (a fixed child) on the cushion, sunk a little into it.
            if (anchor != null) transform.position += seat + up * -0.03f - anchor.position;

            float breath = animate ? Mathf.Sin(t * 1.7f) : 0f;
            float shift = animate ? Mathf.Sin(t * 0.23f) * 0.5f + Mathf.Sin(t * 0.61f + 1.3f) * 0.5f : 0f;

            // Back into the cushions; a slow breath in the chest.
            // Set the torso's lean outright (whatever the riding clip had): hips-to-head tipped back by `recline`.
            if (spine != null)
            {
                Vector3 torso = (head.position - spine.position).normalized;
                Vector3 want = Quaternion.AngleAxis(-recline, right) * up;    // +angle about right tips up toward forward
                Vector3 tSide = Vector3.ProjectOnPlane(torso, right), wSide = Vector3.ProjectOnPlane(want, right);
                if (tSide.sqrMagnitude > 1e-6f) spine.rotation = Quaternion.FromToRotation(tSide.normalized, wSide.normalized) * spine.rotation;
            }
            if (chest != null && chest != spine) chest.rotation = Quaternion.AngleAxis(breath * 0.8f, right) * chest.rotation;

            // Feet on the floor in front of the couch, knees together, a little apart at the ankles.
            Vector3 hipC = (thighL.position + thighR.position) * 0.5f;
            float knee = Mathf.Max(0.3f, (calfL.position - thighL.position).magnitude);
            Vector3 footBase = hipC + f * (knee * 1.02f + 0.04f);
            footBase.y = floorY + 0.075f;
            Leg(thighL, calfL, footL, footBase - right * 0.1f + f * shift * 0.02f, hipC + f * 1f + up * 0.6f - right * 0.04f);
            Leg(thighR, calfR, footR, footBase + right * 0.12f - f * 0.03f, hipC + f * 1f + up * 0.6f + right * 0.04f);

            // Both hands hold the lower half of the phone: wrists below and behind its bottom corners, fingers
            // pointing up its sides and curled round the back, thumbs over the screen.
            if (phone != null)
            {
                Grip();
                Vector3 pr = phone.right, pu = phone.up, back = -phone.forward;   // phone.forward points out of the screen
                float hw = 0.042f;   // palms against the phone's sides (half width 0.038)
                Vector3 sideL = -pr, sideR = pr;
                // Which hand is which depends on how the phone faces the rider: put each hand on its own side.
                if (Vector3.Dot(sideL, right) > 0f) { sideL = pr; sideR = -pr; }
                Vector3 tl = phone.position + sideL * (hw - 0.005f) - pu * 0.075f + back * 0.035f;
                Vector3 tr = phone.position + sideR * (hw - 0.005f) - pu * 0.078f + back * 0.035f;
                Vector3 elbowL = armL.position - right * 0.3f - up * 0.5f - f * 0.05f;
                Vector3 elbowR = armR.position + right * 0.3f - up * 0.5f - f * 0.05f;
                Limb(armL, foreL, handL, tl, elbowL);
                Limb(armR, foreR, handR, tr, elbowR);
                // Fingers up the back of the phone, thumbs along its outer edges: nothing crosses the screen.
                AimHand(handL, midL, thumbL, pu * 0.9f - sideL * 0.15f + back * 0.35f, sideL * 0.7f + phone.forward * 0.3f);
                AimHand(handR, midR, thumbR, pu * 0.9f - sideR * 0.15f + back * 0.35f, sideR * 0.7f + phone.forward * 0.3f);

                if (head != null && lookAtPhone > 0f)
                {
                    if (faceLocal == Vector3.zero) faceLocal = Quaternion.Inverse(head.rotation) * f;
                    Vector3 face = head.rotation * faceLocal;
                    Vector3 want = (phone.position - head.position).normalized;
                    Quaternion turn = Quaternion.FromToRotation(face, want);
                    turn = Quaternion.Slerp(Quaternion.identity, turn, 0.75f * lookAtPhone);
                    if (neck != null)
                    {
                        Quaternion half = Quaternion.Slerp(Quaternion.identity, turn, 0.4f);
                        neck.rotation = half * neck.rotation;
                        face = head.rotation * faceLocal;
                        turn = Quaternion.Slerp(Quaternion.identity, Quaternion.FromToRotation(face, want), 0.6f * lookAtPhone);
                    }
                    head.rotation = turn * head.rotation;
                }
            }
        }

        void Leg(Transform a, Transform b, Transform c, Vector3 target, Vector3 pole)
        {
            Quaternion footRot = c.rotation;
            TwoBone(a, b, c, target, pole);
            c.rotation = footRot;   // keep the foot flat as the clip had it
        }

        void Limb(Transform a, Transform b, Transform c, Vector3 target, Vector3 pole) => TwoBone(a, b, c, target, pole);

        /// <summary>Points the hand (wrist to middle knuckle) along `along`, then rolls it so the thumb side faces `thumbSide`.</summary>
        static void AimHand(Transform hand, Transform mid, Transform thumb, Vector3 along, Vector3 thumbSide)
        {
            if (mid == null) return;
            Vector3 now = mid.position - hand.position;
            if (now.sqrMagnitude < 1e-8f || along.sqrMagnitude < 1e-8f) return;
            along.Normalize();
            hand.rotation = Quaternion.FromToRotation(now.normalized, along) * hand.rotation;
            if (thumb == null) return;
            Vector3 tNow = Vector3.ProjectOnPlane(thumb.position - hand.position, along);
            Vector3 tWant = Vector3.ProjectOnPlane(thumbSide, along);
            if (tNow.sqrMagnitude < 1e-8f || tWant.sqrMagnitude < 1e-8f) return;
            hand.rotation = Quaternion.AngleAxis(Vector3.SignedAngle(tNow, tWant, along), along) * hand.rotation;
        }

        /// <summary>Two-bone IK: a (upper) -> b (lower) -> c (end) reaching target, bending toward pole.</summary>
        public static void TwoBone(Transform a, Transform b, Transform c, Vector3 target, Vector3 pole)
        {
            Vector3 ap = a.position;
            float lab = (b.position - ap).magnitude, lbc = (c.position - b.position).magnitude;
            if (lab < 1e-4f || lbc < 1e-4f) return;
            Vector3 toT = target - ap;
            float d = Mathf.Clamp(toT.magnitude, Mathf.Abs(lab - lbc) + 1e-3f, lab + lbc - 1e-3f);
            Vector3 dir = toT.sqrMagnitude > 1e-8f ? toT.normalized : (c.position - ap).normalized;
            Vector3 bend = Vector3.ProjectOnPlane(pole - ap, dir);
            if (bend.sqrMagnitude < 1e-8f) bend = Vector3.ProjectOnPlane(b.position - ap, dir);
            bend.Normalize();
            float cosA = Mathf.Clamp((lab * lab + d * d - lbc * lbc) / (2f * lab * d), -1f, 1f);
            float sinA = Mathf.Sqrt(1f - cosA * cosA);
            Vector3 bWant = ap + dir * (lab * cosA) + bend * (lab * sinA);
            a.rotation = Quaternion.FromToRotation(b.position - ap, bWant - ap) * a.rotation;
            Vector3 endWant = ap + dir * d;
            b.rotation = Quaternion.FromToRotation(c.position - b.position, endWant - b.position) * b.rotation;
        }
    }
}
