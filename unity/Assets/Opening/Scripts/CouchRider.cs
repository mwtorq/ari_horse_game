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

            // One hand holds the phone the way people read one: the phone resting diagonally in her right palm,
            // fingers across the back and curled round the far edge, the thumb up the near edge onto the glass.
            // The other hand rests on her lap.
            if (phone != null)
            {
                Vector3 pr = phone.right, pu = phone.up, pf = phone.forward;   // phone.forward points out of the screen
                const float hw = 0.038f, thick = 0.006f;                         // half width and half thickness
                Vector3 sideR = Vector3.Dot(pr, right) > 0f ? pr : -pr;          // the phone's edge on her right
                Vector3 elbowR = armR.position + right * 0.3f - up * 0.5f - f * 0.05f;
                HoldOne(armR, foreR, handR, midR, fingersR, thumbChainR, true, sideR, pu, pf, hw, thick, elbowR);
                RestOnLap(armL, foreL, handL, midL, fingersL, thighL, calfL, -right, f, up);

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

        /// <summary>The holding hand: knuckles behind the phone near its own edge, the hand running diagonally up
        /// across the back, each finger laid on the case and wrapped round the far edge (it never reaches the
        /// glass), the thumb tip on the glass by the near edge.</summary>
        void HoldOne(Transform arm, Transform fore, Transform hand, Transform mid, Transform[][] fingers, Transform[] thumb,
                     bool isRight, Vector3 side, Vector3 pu, Vector3 pf, float hw, float half, Vector3 elbow)
        {
            const float pad = 0.012f;                                      // finger half-thickness, plus 3 mm so the pads clear the case
            Vector3 c = phone.position;
            Vector3 along = (-side * 0.8f + pu * 0.6f).normalized;        // wrist low and outside, knuckles up and in
            float palm = mid != null ? Mathf.Clamp((mid.position - hand.position).magnitude, 0.06f, 0.12f) : 0.09f;
            Vector3 knuckles = c + side * (hw - 0.008f) - pu * 0.028f - pf * (half + pad + 0.006f);
            Vector3 wrist = knuckles - along * palm - pf * 0.018f;
            Limb(arm, fore, hand, wrist, elbow);
            Orient(hand, mid, fingers, along, pu);
            if (fingers != null)
            {
                Vector3 backAt = c - pf * (half + pad);
                for (int i = 0; i < fingers.Length; i++)
                {
                    var ch = fingers[i];
                    if (ch == null || ch[0] == null || ch[1] == null) continue;
                    Vector3 k = ch[0].position;
                    Vector3 kOn = k + pf * Vector3.Dot(backAt - k, pf);
                    // Close to the hand's own line, fanned a little (index highest).
                    Vector3 dir = Vector3.ProjectOnPlane(along + pu * (0.07f - 0.045f * i), pf).normalized;
                    float l0 = (ch[1].position - ch[0].position).magnitude;
                    float l1 = ch[2] != null ? (ch[2].position - ch[1].position).magnitude : l0 * 0.6f;
                    float l2 = l1 * 0.85f;
                    float h2 = (k - kOn).sqrMagnitude;
                    Vector3 p1 = kOn + dir * Mathf.Sqrt(Mathf.Max(0f, l0 * l0 - h2));
                    // Along the back to the far edge, then round it onto the edge's side.
                    Vector3 far = -side;
                    float toEdge = Vector3.Dot(dir, far);
                    float t = toEdge > 0.05f ? Mathf.Max(0f, (hw - Vector3.Dot(p1 - c, far)) / toEdge) : 1f;
                    Vector3 e = p1 + dir * t;
                    Vector3 w = e + far * pad + pf * (pad + half);
                    Vector3 p2 = Along(p1, e, w, l1);
                    Vector3 p3 = Along(p1, e, w, l1 + l2);
                    // Nothing of a finger may sit inside the phone: any point over the case is kept on the back.
                    p1 = KeepBehind(p1, side, pu, pf, hw, half, pad);
                    p2 = KeepBehind(p2, side, pu, pf, hw, half, pad);
                    p3 = KeepBehind(p3, side, pu, pf, hw, half, pad + 0.002f);
                    Aim(ch[0], ch[1].position, p1);
                    if (ch[2] != null) { Aim(ch[1], ch[2].position, p2); Aim(ch[2], ch[2].position + (ch[2].position - ch[1].position), p3); }
                    else Aim(ch[1], ch[1].position + (ch[1].position - ch[0].position), p2);
                }
            }
            if (thumb != null)
            {
                // Just inside the near edge, low on the screen: the thumb rests along the edge, not across the picture.
                Vector3 tip = c + side * (hw - 0.008f) - pu * 0.03f + pf * (half + 0.006f);
                for (int it = 0; it < 4; it++)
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
            if (logHands > 0) LogHand(isRight ? "R" : "L", hand, fingers, thumb, pu, pf, half);
        }

        /// <summary>A point over the phone's footprint is moved back to `pad` behind its back face.</summary>
        Vector3 KeepBehind(Vector3 p, Vector3 side, Vector3 pu, Vector3 pf, float hw, float half, float pad)
        {
            const float hh = 0.078f;                                       // half height of the case
            Vector3 d = p - phone.position;
            float x = Vector3.Dot(d, side), y = Vector3.Dot(d, pu), z = Vector3.Dot(d, pf);
            if (Mathf.Abs(x) > hw + pad * 0.5f || Mathf.Abs(y) > hh + pad * 0.5f) return p;
            float zMax = -(half + pad);
            return z > zMax ? p + pf * (zMax - z) : p;
        }

        /// <summary>CI check: how many skin vertices of the hands sit inside the phone or in front of its glass,
        /// over the screen (a finger showing through the phone). Logged by the opening shots.</summary>
        public string SkinThroughPhone(float hw, float hh, float half)
        {
            if (phone == null) return "no phone";
            int inside = 0, front = 0;
            Vector3 lo = Vector3.one * 9f, hi = -Vector3.one * 9f;
            foreach (var smr in GetComponentsInChildren<SkinnedMeshRenderer>())
            {
                if (smr == null || smr.sharedMesh == null || !smr.name.StartsWith("Body")) continue;
                var mesh = new Mesh();
                smr.BakeMesh(mesh, true);
                var v = mesh.vertices;
                var m = smr.transform.localToWorldMatrix;
                // BakeMesh with useScale already holds the scale: place it with position and rotation only.
                m = Matrix4x4.TRS(smr.transform.position, smr.transform.rotation, Vector3.one);
                foreach (var lv in v)
                {
                    Vector3 l = phone.InverseTransformPoint(m.MultiplyPoint3x4(lv));
                    if (Mathf.Abs(l.x) > hw - 0.004f || Mathf.Abs(l.y) > hh - 0.004f) continue;
                    bool inP = l.z > -half && l.z < half + 0.0007f, inF = !inP && l.z >= half + 0.0007f && l.z < half + 0.03f;
                    if (inP) inside++; else if (inF) front++;
                    if (inP || inF) { lo = Vector3.Min(lo, l); hi = Vector3.Max(hi, l); }
                }
                Object.DestroyImmediate(mesh);
            }
            Vector3 sc = phone.lossyScale;
            return $"{inside} skin vertices inside the phone, {front} in front of the screen" +
                   (inside + front > 0 ? $", phone-space box {lo.ToString("F3")} to {hi.ToString("F3")}" : "") +
                   $", phone scale {sc.ToString("F3")}";
        }

        /// <summary>The point `d` along the path a -> b -> c (past c, straight on).</summary>
        static Vector3 Along(Vector3 a, Vector3 b, Vector3 c, float d)
        {
            float ab = (b - a).magnitude;
            if (d <= ab || ab < 1e-5f && d <= 0f) return ab < 1e-5f ? a : a + (b - a) * (d / ab);
            d -= ab;
            Vector3 bc = c - b;
            float n = bc.magnitude;
            return n < 1e-5f ? b : b + bc / n * d;
        }

        /// <summary>The free hand resting palm down on the top of her thigh, fingers relaxed.</summary>
        void RestOnLap(Transform arm, Transform fore, Transform hand, Transform mid, Transform[][] fingers,
                       Transform thigh, Transform calf, Vector3 outward, Vector3 f, Vector3 up)
        {
            if (thigh == null || calf == null) return;
            Vector3 lap = Vector3.Lerp(thigh.position, calf.position, 0.5f) + up * 0.085f - outward * 0.02f;
            Vector3 elbow = arm.position + outward * 0.22f - up * 0.45f - f * 0.08f;
            Vector3 along = Vector3.ProjectOnPlane(f * 0.9f - outward * 0.35f, up).normalized;
            float palm = mid != null ? Mathf.Clamp((mid.position - hand.position).magnitude, 0.06f, 0.12f) : 0.09f;
            Limb(arm, fore, hand, lap - along * palm * 0.5f, elbow);
            Orient(hand, mid, fingers, along, -outward);      // palm down: the index toward her middle
            if (fingers == null) return;
            foreach (var ch in fingers)
            {
                if (ch == null) continue;
                Bend(ch[0], ch[1], -up, 14f);
                Bend(ch[1], ch[2], -up, 20f);
                if (ch[2] != null) Bend(ch[2], null, -up, 12f);
            }
        }

        /// <summary>Bends a finger joint toward the palm side (palm = the way the palm faces) by deg.</summary>
        static void Bend(Transform joint, Transform child, Vector3 palm, float deg)
        {
            if (joint == null) return;
            Vector3 d = child != null ? child.position - joint.position
                      : joint.childCount > 0 ? joint.GetChild(0).position - joint.position : joint.rotation * Vector3.forward;
            Vector3 axis = Vector3.Cross(d, palm);
            if (axis.sqrMagnitude < 1e-8f) return;
            joint.rotation = Quaternion.AngleAxis(deg, axis.normalized) * joint.rotation;
        }

        /// <summary>One hand on its side of the phone: wrist placed so the palm sits behind the phone's edge,
        /// fingers laid on the back toward the middle, thumb round the edge onto the screen's bottom corner.
        /// Nothing here relies on which way a bone's local axes point: the hand is twisted by its knuckle line
        /// (index up, little finger down) and every finger joint is aimed at a point on the back of the phone.</summary>
        void HoldSide(Transform arm, Transform fore, Transform hand, Transform mid, Transform[][] fingers, Transform[] thumb,
                      bool isRight, Vector3 side, Vector3 pu, Vector3 pf, float hw, float half, float down, Vector3 elbow)
        {
            Vector3 along = (-side * 0.8f + pu * 0.6f).normalized;        // knuckles point across the back, a bit up
            float palm = mid != null ? Mathf.Clamp((mid.position - hand.position).magnitude, 0.06f, 0.12f) : 0.09f;
            const float pad = 0.011f;                                      // finger half-thickness: pads on the case
            // The knuckles just inside the edge, behind the phone; the wrist below and outside it.
            Vector3 knuckles = phone.position + side * (hw - 0.016f) + pu * down - pf * (half + pad + 0.004f);
            Vector3 wrist = knuckles - along * palm - pf * 0.012f;
            Limb(arm, fore, hand, wrist, elbow);
            Orient(hand, mid, fingers, along, pu);
            if (fingers != null)
            {
                // Each finger on the back of the phone, side by side up the case (index highest), pointing at the
                // middle with a slight curl. Joints are aimed at points on that plane, so they cannot fan or poke
                // round onto the glass.
                Vector3 backAt = phone.position - pf * (half + pad);
                for (int i = 0; i < fingers.Length; i++)
                {
                    var ch = fingers[i];
                    if (ch == null || ch[0] == null || ch[1] == null) continue;
                    Vector3 k = ch[0].position;
                    Vector3 kOn = k + pf * Vector3.Dot(backAt - k, pf);       // knuckle dropped onto the back plane
                    Vector3 dir = Vector3.ProjectOnPlane(-side * 0.92f + pu * (0.38f - 0.12f * i), pf).normalized;
                    float l0 = (ch[1].position - ch[0].position).magnitude;
                    float l1 = ch[2] != null ? (ch[2].position - ch[1].position).magnitude : l0 * 0.6f;
                    // Proximal joint: from the knuckle down onto the case; then along the case; tip pressed in 3 mm.
                    Vector3 p1 = kOn + dir * Mathf.Sqrt(Mathf.Max(1e-6f, l0 * l0 - (k - kOn).sqrMagnitude));
                    Vector3 p2 = p1 + dir * l1;
                    Vector3 p3 = p2 + (dir + pf * 0.15f).normalized * l1 * 0.8f;
                    Aim(ch[0], ch[1].position, p1);
                    if (ch[2] != null) { Aim(ch[1], ch[2].position, p2); Aim(ch[2], ch[2].position + (ch[2].position - ch[1].position), p3); }
                    else Aim(ch[1], ch[1].position + (ch[1].position - ch[0].position), p2);
                }
            }
            if (thumb != null)
            {
                // The thumb tip on the glass near the bottom corner, a few millimetres in from the edge.
                Vector3 tip = phone.position + side * (hw - 0.016f) + pu * (down + 0.012f) + pf * (half + 0.007f);
                for (int it = 0; it < 4; it++)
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
            if (logHands > 0) LogHand(isRight ? "R" : "L", hand, fingers, thumb, pu, pf, half);
        }

        /// <summary>Turns `joint` so its child (at `childNow`) lies toward `target`.</summary>
        static void Aim(Transform joint, Vector3 childNow, Vector3 target)
        {
            if (joint == null) return;
            Vector3 from = childNow - joint.position, to = target - joint.position;
            if (from.sqrMagnitude < 1e-10f || to.sqrMagnitude < 1e-10f) return;
            joint.rotation = Quaternion.FromToRotation(from, to) * joint.rotation;
        }

        /// <summary>Editor check: where the finger tips and the thumb tip sit relative to the glass
        /// (negative = behind the phone, the screen is at +half).</summary>
        public int logHands;
        void LogHand(string tag, Transform hand, Transform[][] fingers, Transform[] thumb, Vector3 pu, Vector3 pf, float half)
        {
            var sb = new System.Text.StringBuilder("[Opening] hand " + tag + ":");
            if (fingers != null)
                foreach (var ch in fingers)
                {
                    var t = ch[2] != null ? ch[2] : ch[1];
                    Vector3 d = t.position - phone.position;
                    sb.AppendFormat(" tip x={0:F3} y={1:F3} z={2:F3}", Vector3.Dot(d, phone.right), Vector3.Dot(d, pu), Vector3.Dot(d, pf));
                }
            if (thumb != null)
            {
                Vector3 d = ThumbTip(thumb) - phone.position;
                sb.AppendFormat(" thumb x={0:F3} y={1:F3} z={2:F3}", Vector3.Dot(d, phone.right), Vector3.Dot(d, pu), Vector3.Dot(d, pf));
            }
            if (fingers != null)
            {
                Vector3 across = fingers[0][0].position - fingers[3][0].position;
                Vector3 d = fingers[1][0].position - hand.position;
                sb.AppendFormat(" knuckleUp={0:F2} wristToKnuckle.z={1:F3}", Vector3.Dot(across.normalized, pu), Vector3.Dot(d, pf));
            }
            Debug.Log(sb.ToString());
            logHands--;
        }

        static Vector3 ThumbTip(Transform[] t)
        {
            var last = t[2] != null ? t[2] : t[1];
            var prev = t[2] != null ? t[1] : t[0];
            return last.position + (last.position - prev.position) * 0.85f;
        }

        /// <summary>Points the hand (wrist to middle knuckle) along `along`, then twists it about that line so the
        /// knuckle line runs little finger to index toward `up`.</summary>
        static void Orient(Transform hand, Transform mid, Transform[][] fingers, Vector3 along, Vector3 up)
        {
            if (mid == null) return;
            Vector3 now = mid.position - hand.position;
            if (now.sqrMagnitude < 1e-8f) return;
            hand.rotation = Quaternion.FromToRotation(now.normalized, along) * hand.rotation;
            if (fingers == null || fingers[0] == null || fingers[3] == null) return;
            Vector3 n = Vector3.ProjectOnPlane(fingers[0][0].position - fingers[3][0].position, along);
            Vector3 w = Vector3.ProjectOnPlane(up, along);
            if (n.sqrMagnitude < 1e-8f || w.sqrMagnitude < 1e-8f) return;
            hand.rotation = Quaternion.AngleAxis(Vector3.SignedAngle(n, w, along), along) * hand.rotation;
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
