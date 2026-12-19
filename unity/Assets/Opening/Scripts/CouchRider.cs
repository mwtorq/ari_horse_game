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
        Vector3 faceLocal;
        bool ready;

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

            // Hands on the phone's long edges, a little behind its face.
            if (phone != null)
            {
                Vector3 pr = phone.right, pu = phone.up, back = -phone.forward;   // phone.forward points out of the screen
                float hw = 0.042f;
                Vector3 tl = phone.position - pr * hw - pu * 0.012f + back * 0.01f;
                Vector3 tr = phone.position + pr * hw - pu * 0.02f + back * 0.01f;
                // Which hand is which depends on how the phone faces the rider: put each hand on its own side.
                if (Vector3.Dot(tl - tr, right) > 0f) { var x = tl; tl = tr; tr = x; }
                Vector3 elbowL = armL.position - right * 0.35f - up * 0.45f - f * 0.05f;
                Vector3 elbowR = armR.position + right * 0.35f - up * 0.45f - f * 0.05f;
                Limb(armL, foreL, handL, tl, elbowL);
                Limb(armR, foreR, handR, tr, elbowR);
                // Palms toward the phone: turn each hand so its back faces outward.
                AimHand(handL, foreL, phone.position, -right);
                AimHand(handR, foreR, phone.position, right);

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

        static void AimHand(Transform hand, Transform fore, Vector3 toward, Vector3 outward)
        {
            // Keep the hand along the forearm; only roll it so the palm side faces the phone.
            Vector3 along = (hand.position - fore.position).normalized;
            Vector3 palmWant = Vector3.ProjectOnPlane(toward - hand.position, along);
            if (palmWant.sqrMagnitude < 1e-6f) return;
            Vector3 outNow = Vector3.ProjectOnPlane(outward, along);
            if (outNow.sqrMagnitude < 1e-6f) return;
            float roll = Vector3.SignedAngle(-outNow, palmWant, along);
            hand.rotation = Quaternion.AngleAxis(roll * 0.5f, along) * hand.rotation;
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
