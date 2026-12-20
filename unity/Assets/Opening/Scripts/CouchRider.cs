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
        Transform midL, midR;
        Transform[][] fingersL, fingersR;  // index, middle, ring, little: proximal, intermediate, distal
        Transform[] thumbChainL, thumbChainR;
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
            midL = anim.GetBoneTransform(HumanBodyBones.LeftMiddleProximal);
            midR = anim.GetBoneTransform(HumanBodyBones.RightMiddleProximal);
            fingersL = Fingers(HumanBodyBones.LeftIndexProximal);
            fingersR = Fingers(HumanBodyBones.RightIndexProximal);
            thumbChainL = Chain(HumanBodyBones.LeftThumbProximal);
            thumbChainR = Chain(HumanBodyBones.RightThumbProximal);
            if (fingersL == null || fingersR == null) Debug.LogWarning("[Opening] rider has no finger bones; hands stay as the clip has them");
        }

        // Humanoid finger bones run proximal, intermediate, distal, index to little finger, in HumanBodyBones order.
        Transform[] Chain(HumanBodyBones first)
        {
            var c = new Transform[3];
            for (int i = 0; i < 3; i++) c[i] = anim.GetBoneTransform(first + i);
            return c[0] != null && c[1] != null ? c : null;
        }

        Transform[][] Fingers(HumanBodyBones indexProximal)
        {
            var f = new Transform[4][];
            for (int k = 0; k < 4; k++) { f[k] = Chain(indexProximal + k * 3); if (f[k] == null) return null; }
            return f;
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

            // Both hands hold the lower half of the phone the way people do: each palm against the back of the
            // phone at its side, fingers laid flat across the back toward the middle, and the thumbs coming round
            // the edges onto the bottom corners of the screen. Nothing but the thumb tips is in front of the glass.
            if (phone != null)
            {
                Vector3 pr = phone.right, pu = phone.up, pf = phone.forward;   // phone.forward points out of the screen
                const float hw = 0.038f, thick = 0.006f;                         // half width and half thickness
                Vector3 sideL = -pr, sideR = pr;
                // Which hand is which depends on how the phone faces the rider: put each hand on its own side.
                if (Vector3.Dot(sideL, right) > 0f) { sideL = pr; sideR = -pr; }
                Vector3 elbowL = armL.position - right * 0.3f - up * 0.5f - f * 0.05f;
                Vector3 elbowR = armR.position + right * 0.3f - up * 0.5f - f * 0.05f;
                HoldSide(armL, foreL, handL, midL, fingersL, thumbChainL, false, sideL, pu, pf, hw, thick, -0.05f, elbowL);
                HoldSide(armR, foreR, handR, midR, fingersR, thumbChainR, true, sideR, pu, pf, hw, thick, -0.035f, elbowR);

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

        /// <summary>One hand on its side of the phone: wrist placed so the palm sits behind the phone's edge,
        /// fingers across the back, thumb round the edge onto the screen's bottom corner.</summary>
        void HoldSide(Transform arm, Transform fore, Transform hand, Transform mid, Transform[][] fingers, Transform[] thumb,
                      bool isRight, Vector3 side, Vector3 pu, Vector3 pf, float hw, float half, float down, Vector3 elbow)
        {
            Vector3 along = (-side * 0.85f + pu * 0.5f).normalized;       // knuckles point across the back, a bit up
            float palm = mid != null ? Mathf.Clamp((mid.position - hand.position).magnitude, 0.06f, 0.12f) : 0.09f;
            // The palm's centre just behind the phone at its edge (the hand bone runs about 1.2 cm inside the palm).
            Vector3 palmAt = phone.position + side * (hw - 0.012f) + pu * down - pf * (half + 0.013f);
            Vector3 wrist = palmAt - along * palm * 0.5f;
            Limb(arm, fore, hand, wrist, elbow);
            Orient(hand, mid, fingers, isRight, along, pf);
            if (fingers != null)
            {
                Vector3 n = PalmNormal(hand, mid, fingers, isRight);
                Vector3 midDir = (fingers[1][1].position - fingers[1][0].position).normalized;
                foreach (var ch in fingers)
                {
                    // Fingers together (no fan), then a light curl so the tips press on the back of the phone.
                    Vector3 d = (ch[1].position - ch[0].position).normalized;
                    Vector3 a = Vector3.ProjectOnPlane(d, n), b = Vector3.ProjectOnPlane(midDir, n);
                    if (a.sqrMagnitude > 1e-6f && b.sqrMagnitude > 1e-6f)
                        ch[0].rotation = Quaternion.Slerp(Quaternion.identity, Quaternion.FromToRotation(a, b), 0.8f) * ch[0].rotation;
                    Curl(ch[0], ch[1], n, 10f);
                    Curl(ch[1], ch[2], n, 16f);
                    if (ch[2] != null) Curl(ch[2], null, n, 10f);
                }
            }
            if (thumb != null)
            {
                // The thumb tip on the glass near the bottom corner, a few millimetres in from the edge.
                Vector3 tip = phone.position + side * (hw - 0.014f) - pu * 0.05f + pu * (down + 0.05f) * 0.3f + pf * (half + 0.006f);
                for (int it = 0; it < 3; it++)
                    for (int j = thumb.Length - 1; j >= 0; j--)
                    {
                        var jt = thumb[j];
                        if (jt == null) continue;
                        Vector3 end = ThumbTip(thumb);
                        Vector3 from = end - jt.position, to = tip - jt.position;
                        if (from.sqrMagnitude < 1e-8f || to.sqrMagnitude < 1e-8f) continue;
                        jt.rotation = Quaternion.Slerp(Quaternion.identity, Quaternion.FromToRotation(from, to), 0.7f) * jt.rotation;
                    }
            }
        }

        static Vector3 ThumbTip(Transform[] t)
        {
            var last = t[2] != null ? t[2] : t[1];
            var prev = t[2] != null ? t[1] : t[0];
            return last.position + (last.position - prev.position) * 0.85f;
        }

        /// <summary>The palm's facing: from the knuckle line and the hand's length; flipped for the right hand.</summary>
        static Vector3 PalmNormal(Transform hand, Transform mid, Transform[][] fingers, bool isRight)
        {
            Vector3 across = fingers[0][0].position - fingers[3][0].position;     // little finger to index
            Vector3 d = (mid != null ? mid.position : fingers[1][0].position) - hand.position;
            Vector3 n = Vector3.Cross(across, d).normalized;
            return isRight ? -n : n;
        }

        /// <summary>Points the hand (wrist to middle knuckle) along `along` and turns its palm toward `palmTo`.</summary>
        static void Orient(Transform hand, Transform mid, Transform[][] fingers, bool isRight, Vector3 along, Vector3 palmTo)
        {
            if (mid == null) return;
            Vector3 now = mid.position - hand.position;
            if (now.sqrMagnitude < 1e-8f) return;
            hand.rotation = Quaternion.FromToRotation(now.normalized, along) * hand.rotation;
            if (fingers == null) return;
            Vector3 n = Vector3.ProjectOnPlane(PalmNormal(hand, mid, fingers, isRight), along);
            Vector3 w = Vector3.ProjectOnPlane(palmTo, along);
            if (n.sqrMagnitude < 1e-8f || w.sqrMagnitude < 1e-8f) return;
            hand.rotation = Quaternion.AngleAxis(Vector3.SignedAngle(n, w, along), along) * hand.rotation;
        }

        /// <summary>Bends a finger joint toward the palm side by deg.</summary>
        static void Curl(Transform joint, Transform child, Vector3 palm, float deg)
        {
            if (joint == null) return;
            Vector3 d = child != null ? child.position - joint.position : joint.rotation * Vector3.forward;
            if (child == null && joint.childCount > 0) d = joint.GetChild(0).position - joint.position;
            Vector3 axis = Vector3.Cross(d, palm);
            if (axis.sqrMagnitude < 1e-8f) return;
            joint.rotation = Quaternion.AngleAxis(deg, axis.normalized) * joint.rotation;
        }

        void Leg(Transform a, Transform b, Transform c, Vector3 target, Vector3 pole)
        {
            Quaternion footRot = c.rotation;
            TwoBone(a, b, c, target, pole);
            c.rotation = footRot;   // keep the foot flat as the clip had it
        }

        void Limb(Transform a, Transform b, Transform c, Vector3 target, Vector3 pole) => TwoBone(a, b, c, target, pole);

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
