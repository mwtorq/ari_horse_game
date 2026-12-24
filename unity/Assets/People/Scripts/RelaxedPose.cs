using System.Collections.Generic;
using UnityEngine;

namespace People
{
    /// <summary>
    /// Relaxed hands, arms and head for the Rocketbox background people, applied after animation every frame.
    /// The shared Rocketbox clips come out of Unity's Humanoid retargeting with fingers curled like claws or held
    /// stiff and spread, arms a little out from the sides at rest, and on the children a head that tips hard to one
    /// side in the talk gesture. This holds:
    /// - fingers in a loose relaxed curl with the thumb resting alongside (a pose built once from the bind pose at
    ///   prefab build time by <see cref="Capture"/>: each joint is bent to a set angle toward the palm, the palm side
    ///   taken from the knuckles and checked against the thumb, so it does not depend on how the clip's fingers retarget);
    ///   while talking the clip's own finger motion keeps a share (<see cref="talkingHands"/>);
    /// - upper arms and forearms that hang no further out from the side than the clips do in Blender;
    /// - collarbones within a few degrees of rest, and head and neck roll (side tilt) capped; turning and nodding,
    ///   including the look-at IK of PersonWander, are left alone.
    /// Every step is a clamp toward a fixed target, so a frame where the animator wrote nothing (culled) is not
    /// corrected twice. Added by PeopleBuilder to every Background_* Rocketbox prefab.
    /// </summary>
    [DisallowMultipleComponent]
    public class RelaxedPose : MonoBehaviour
    {
        [Tooltip("Share of the relaxed finger pose while talking (1 = always relaxed, 0 = the talk clip's own fingers).")]
        [Range(0f, 1f)] public float talkingHands = 0.6f;
        [Tooltip("Furthest the upper arm may hang out from the side (degrees in the front view). The Rocketbox idles in Blender: men about 8, women about 4.")]
        public float maxArmSplay = 9f;
        [Tooltip("Furthest the forearm may hang out from the side (degrees in the front view). Blender: 5 to 8.")]
        public float maxForearmSplay = 10f;
        [Tooltip("Furthest a collarbone may turn from its rest pose (degrees): no shrugged, raised shoulder.")]
        public float maxShoulderTurn = 12f;
        [Tooltip("Largest side tilt (roll) of the neck and of the head, degrees.")]
        public float maxNeckRoll = 4f, maxHeadRoll = 7f;
        [Tooltip("Hold fingers in the relaxed pose (knuckle and middle joints bent to set angles toward the palm).")]
        public bool relaxFingers = true;
        [Tooltip("Turn splayed arms and raised collarbones in. Off: in Unity it bent the elbows forward instead.")]
        public bool capArms = false;
        [Tooltip("Nothing is done beyond this distance from the main camera.")]
        public float activeDistance = 60f;

        // Index i of fingers holds relaxed[i] as its local rotation (made by Capture from the bind pose).
        [SerializeField, HideInInspector] Transform[] fingers = new Transform[0];
        [SerializeField, HideInInspector] Quaternion[] relaxed = new Quaternion[0];
        // Left then right: collarbone, upper arm, forearm, hand.
        [SerializeField, HideInInspector] Transform[] arms = new Transform[8];
        [SerializeField, HideInInspector] Quaternion[] shoulderRest = new Quaternion[2];
        [SerializeField, HideInInspector] Transform neck, head;
        // The bone axes that point up and forward in the bind pose (person upright, facing +Z).
        [SerializeField, HideInInspector] Vector3 neckUp, neckFwd, headUp, headFwd;

        // A loose resting hand, index to little: the knuckle and middle joint are bent to these angles toward the palm
        // (measured from the bind pose, whatever its own curl), the end joint a further few degrees. The first try
        // added a fixed curl to the bind pose, whose little finger is already bent 28 degrees: the fingers fanned
        // into a claw (CI run 51615186782 logged the bends).
        static readonly Vector3[] Bends = { new Vector3(18f, 24f, 8f), new Vector3(23f, 27f, 9f), new Vector3(28f, 30f, 10f), new Vector3(34f, 32f, 11f) };
        const float Unspread = 0.5f;            // share of each finger's spread from the middle finger taken out
        const float ThumbIn = 0.7f;             // share of the thumb's angle to the curled index fingertip taken out
        static readonly Vector2 ThumbFlex = new Vector2(8f, 12f);   // thumb middle and end joint

        static readonly int TalkingId = Animator.StringToHash("Talking");
        Animator anim;
        bool hasTalking, looked;
        float handWeight = 1f;

        void Start() => Look();

        void Look()
        {
            if (looked) return;
            looked = true;
            anim = GetComponent<Animator>();
            if (anim != null && anim.runtimeAnimatorController != null)
                foreach (var p in anim.parameters) if (p.nameHash == TalkingId) hasTalking = true;
        }

        bool Talking() => hasTalking && anim != null && anim.isActiveAndEnabled && anim.GetBool(TalkingId);

        void LateUpdate()
        {
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude > activeDistance * activeDistance) return;
            handWeight = Mathf.MoveTowards(handWeight, Talking() ? talkingHands : 1f, Time.deltaTime * 2f);
            Apply(handWeight);
        }

        /// <summary>Applies the relaxed pose once now, at any distance (editor stills: PeopleShots poses people
        /// without the player loop, so LateUpdate never runs). Call after posing the animator.</summary>
        public void ApplyNow()
        {
            Look();
            string clip = logHands ? Measure() : null;
            Apply(Talking() ? talkingHands : 1f);
            if (logHands) Debug.Log($"[People] RelaxedPose hands {name}: clip {clip} | after {Measure()}");
        }

        /// <summary>Editor stills log the finger bends (PeopleShots): positive is toward the palm.</summary>
        public static bool logHands;

        // Palm normal of a hand from its knuckles, pointing out of the palm: the side the thumb sits on.
        static Vector3 PalmNormal(Transform hand, Transform index, Transform little, Transform thumbTip, bool left)
        {
            var palm = Vector3.Cross(index.position - hand.position, little.position - hand.position).normalized * (left ? 1f : -1f);
            var knuckles = (index.position + little.position) * 0.5f;
            if (thumbTip != null && Vector3.Dot(thumbTip.position - knuckles, palm) < 0f) palm = -palm;
            return palm;
        }

        // Signed bend at a joint from segment a to segment b, toward the palm positive (degrees).
        static float Bend(Vector3 a, Vector3 b, Vector3 palm)
        {
            var axis = Vector3.Cross(a, palm);
            return Vector3.SignedAngle(a, b, axis.sqrMagnitude > 1e-10f ? axis : Vector3.up);
        }

        // "L knuckle/middle/end per finger index..little, thumb flex, palm-to-thigh" for both hands.
        string Measure()
        {
            if (fingers.Length < 30) return "no fingers";
            var sb = new System.Text.StringBuilder();
            for (int s = 0; s < 2; s++)
            {
                var hand = arms[s * 4 + 3];
                if (hand == null) continue;
                Transform F(int k, int j) => fingers[s * 15 + k * 3 + j];
                var palm = PalmNormal(hand, F(1, 0), F(4, 0), F(0, 2), s == 0);
                sb.Append(s == 0 ? "L" : " R");
                for (int k = 1; k < 5; k++)
                {
                    Vector3 meta = F(k, 0).position - hand.position, p0 = F(k, 1).position - F(k, 0).position,
                        p1 = F(k, 2).position - F(k, 1).position;
                    sb.Append($" {Bend(meta, p0, palm):0}/{Bend(p0, p1, palm):0}");
                    var end = F(k, 2);
                    if (end.childCount > 0) sb.Append($"/{Bend(p1, end.GetChild(0).position - end.position, palm):0}");
                }
                var inward = Vector3.ProjectOnPlane(transform.position - hand.position, transform.up).normalized;
                var spread = Vector3.Angle(F(1, 1).position - F(1, 0).position, F(4, 1).position - F(4, 0).position);
                sb.Append($" spread {spread:0} palm.in {Vector3.Dot(palm, inward):0.00}");
            }
            return sb.ToString();
        }

        void Apply(float hands)
        {
            // Collarbones first: everything below hangs from them.
            for (int s = 0; capArms && s < 2; s++)
            {
                var c = arms[s * 4];
                if (c != null && Quaternion.Angle(c.localRotation, shoulderRest[s]) > maxShoulderTurn)
                    c.localRotation = Quaternion.RotateTowards(shoulderRest[s], c.localRotation, maxShoulderTurn);
            }
            for (int s = 0; capArms && s < 2; s++)
            {
                var outward = s == 0 ? -transform.right : transform.right;
                Transform up = arms[s * 4 + 1], fore = arms[s * 4 + 2], hand = arms[s * 4 + 3];
                if (up != null && fore != null) Hang(up, fore.position, outward, maxArmSplay);
                if (fore != null && hand != null) Hang(fore, hand.position, outward, maxForearmSplay);
            }
            if (relaxFingers && hands > 0f)
                for (int i = 0; i < fingers.Length; i++)
                {
                    var f = fingers[i];
                    if (f != null) f.localRotation = hands >= 0.999f ? relaxed[i] : Quaternion.Slerp(f.localRotation, relaxed[i], hands);
                }
            if (neck != null) Level(neck, neckUp, neckFwd, maxNeckRoll);
            if (head != null) Level(head, headUp, headFwd, maxHeadRoll);
        }

        /// <summary>A hanging limb bone (pointing within 60 degrees of straight down) that splays out from the body by
        /// more than max degrees in the front view is turned in to max. Forward and back swing is kept.</summary>
        void Hang(Transform bone, Vector3 tip, Vector3 outward, float max)
        {
            var u = tip - bone.position;
            float len = u.magnitude;
            if (len < 1e-4f) return;
            u /= len;
            Vector3 up = transform.up, fwd = transform.forward;
            float lat = Vector3.Dot(u, outward), down = -Vector3.Dot(u, up);
            if (down <= 0.5f || lat <= 0f) return;
            float ang = Mathf.Atan2(lat, down) * Mathf.Rad2Deg;
            if (ang <= max) return;
            float target = Mathf.Lerp(ang, max, Mathf.Clamp01((down - 0.5f) / 0.3f)) * Mathf.Deg2Rad;   // eased in between 60 and 37 degrees from straight down
            float side = Mathf.Sqrt(lat * lat + down * down);
            var want = fwd * Vector3.Dot(u, fwd) + (outward * Mathf.Sin(target) - up * Mathf.Cos(target)) * side;
            bone.rotation = Quaternion.FromToRotation(u, want) * bone.rotation;
        }

        /// <summary>Caps the side tilt of a neck or head bone: the angle, seen along the face, between the bone's up
        /// and the person's up. Turning and nodding are unchanged.</summary>
        void Level(Transform t, Vector3 upLocal, Vector3 fwdLocal, float max)
        {
            if (upLocal == Vector3.zero || fwdLocal == Vector3.zero) return;
            var f = t.rotation * fwdLocal;
            var cur = Vector3.ProjectOnPlane(t.rotation * upLocal, f);
            var level = Vector3.ProjectOnPlane(transform.up, f);
            if (cur.sqrMagnitude < 1e-6f || level.sqrMagnitude < 1e-6f) return;
            float ang = Vector3.Angle(cur, level);
            if (ang <= max) return;
            t.rotation = Quaternion.Slerp(Quaternion.identity, Quaternion.FromToRotation(cur, level), (ang - max) / ang) * t.rotation;
        }

        static Transform Deep(Transform root, string name)
        {
            if (root.name == name) return root;
            foreach (Transform c in root)
            {
                var t = Deep(c, name);
                if (t != null) return t;
            }
            return null;
        }

        static Transform Bone(Animator a, HumanBodyBones b)
        {
            if (a == null || a.avatar == null || !a.avatar.isHuman) return null;
            // Avatar names read "Left Index Proximal" or "LeftUpperArm"; the enum names have no spaces.
            string human = b.ToString();
            foreach (var hb in a.avatar.humanDescription.human)
                if (hb.humanName != null && hb.humanName.Replace(" ", "") == human)
                {
                    var t = Deep(a.transform, hb.boneName);
                    if (t != null) return t;
                }
            return a.isHuman ? a.GetBoneTransform(b) : null;
        }

        // Turns a joint so its bone d bends deg degrees toward the palm (negative: away from it).
        static void CurlJoint(Transform joint, Vector3 d, Vector3 palm, float deg)
        {
            var toPalm = Vector3.ProjectOnPlane(palm, d);
            if (toPalm.sqrMagnitude < 1e-8f || Mathf.Abs(deg) < 0.01f) return;
            if (deg < 0f) { toPalm = -toPalm; deg = -deg; }
            joint.rotation = Part(Quaternion.FromToRotation(d, toPalm.normalized), deg / 90f) * joint.rotation;
        }

        static Quaternion Part(Quaternion q, float share) => Quaternion.SlerpUnclamped(Quaternion.identity, q, share);

        /// <summary>Builds the relaxed finger pose and stores the rest pose it is measured from. Call in the editor
        /// on a fresh instance of the model, still in its bind pose (PeopleBuilder, before the prefab is saved).</summary>
        public void Capture()
        {
            var a = GetComponent<Animator>();
            var all = GetComponentsInChildren<Transform>(true);
            var saved = new Quaternion[all.Length];
            for (int i = 0; i < all.Length; i++) saved[i] = all[i].localRotation;
            var list = new List<Transform>();
            var rel = new List<Quaternion>();
            try
            {
                for (int s = 0; s < 2; s++)
                {
                    bool left = s == 0;
                    arms[s * 4] = Bone(a, left ? HumanBodyBones.LeftShoulder : HumanBodyBones.RightShoulder);
                    arms[s * 4 + 1] = Bone(a, left ? HumanBodyBones.LeftUpperArm : HumanBodyBones.RightUpperArm);
                    arms[s * 4 + 2] = Bone(a, left ? HumanBodyBones.LeftLowerArm : HumanBodyBones.RightLowerArm);
                    arms[s * 4 + 3] = Bone(a, left ? HumanBodyBones.LeftHand : HumanBodyBones.RightHand);
                    shoulderRest[s] = arms[s * 4] != null ? arms[s * 4].localRotation : Quaternion.identity;
                    var hand = arms[s * 4 + 3];
                    // Thumb, index, middle, ring, little; proximal, intermediate, distal (HumanBodyBones order).
                    int first = (int)(left ? HumanBodyBones.LeftThumbProximal : HumanBodyBones.RightThumbProximal);
                    var ch = new Transform[5][];
                    bool ok = hand != null;
                    for (int k = 0; k < 5; k++)
                    {
                        ch[k] = new Transform[3];
                        for (int j = 0; j < 3; j++) { ch[k][j] = Bone(a, (HumanBodyBones)(first + k * 3 + j)); ok &= ch[k][j] != null; }
                    }
                    if (!ok) { Debug.LogWarning($"[People] RelaxedPose: {name} has no full {(left ? "left" : "right")} hand"); continue; }
                    // Out of the palm. Index-to-little runs the other way round on the two hands, so the sign flips
                    // (left: Cross(index, little) points out of the palm in Unity's left-handed axes).
                    var toIndex = ch[1][0].position - hand.position;
                    var toLittle = ch[4][0].position - hand.position;
                    var palm = PalmNormal(hand, ch[1][0], ch[4][0], ch[0][2], left);
                    if (Vector3.Dot(Vector3.Cross(toIndex, toLittle), palm) * (left ? 1f : -1f) < 0f)
                        Debug.Log($"[People] RelaxedPose {name}: {(left ? "left" : "right")} palm side taken from the thumb (knuckle order disagrees)");
                    var mid = (ch[2][1].position - ch[2][0].position).normalized;
                    foreach (int k in new[] { 1, 3, 4 })   // close the spread toward the middle finger, in the palm's plane
                    {
                        var d = Vector3.ProjectOnPlane(ch[k][1].position - ch[k][0].position, palm);
                        var m = Vector3.ProjectOnPlane(mid, palm);
                        if (d.sqrMagnitude > 1e-8f && m.sqrMagnitude > 1e-8f)
                            ch[k][0].rotation = Part(Quaternion.FromToRotation(d, m), Unspread) * ch[k][0].rotation;
                    }
                    for (int k = 1; k < 5; k++)   // bend the knuckle and middle joint to set angles toward the palm, then the end joint a little
                    {
                        for (int j = 0; j < 2; j++)
                            for (int pass = 0; pass < 2; pass++)
                            {
                                var parent = j == 0 ? ch[k][0].position - hand.position : ch[k][j].position - ch[k][j - 1].position;
                                var d = ch[k][j + 1].position - ch[k][j].position;
                                CurlJoint(ch[k][j], d, palm, Mathf.Clamp(Bends[k - 1][j] - Bend(parent, d, palm), -30f, 45f));
                            }
                        CurlJoint(ch[k][2], ch[k][2].position - ch[k][1].position, palm, Bends[k - 1][2]);
                    }
                    {   // thumb in alongside the curled index finger, its two end joints a little bent
                        var d = ch[0][1].position - ch[0][0].position;
                        var idx = ch[1][2].position - ch[0][0].position;   // toward the curled index finger's last joint
                        ch[0][0].rotation = Part(Quaternion.FromToRotation(d, idx), ThumbIn) * ch[0][0].rotation;
                        for (int j = 1; j < 3; j++)
                        {
                            var e = (ch[0][2].position - ch[0][1].position).normalized;
                            var toPalm = Vector3.ProjectOnPlane(palm, e);
                            if (toPalm.sqrMagnitude < 1e-8f) continue;
                            ch[0][j].rotation = Part(Quaternion.FromToRotation(e, toPalm.normalized), ThumbFlex[j - 1] / 90f) * ch[0][j].rotation;
                        }
                    }
                    for (int k = 0; k < 5; k++)
                        for (int j = 0; j < 3; j++) { list.Add(ch[k][j]); rel.Add(ch[k][j].localRotation); }
                }
                neck = Bone(a, HumanBodyBones.Neck);
                head = Bone(a, HumanBodyBones.Head);
                if (neck != null) { var q = Quaternion.Inverse(neck.rotation); neckUp = q * transform.up; neckFwd = q * transform.forward; }
                if (head != null) { var q = Quaternion.Inverse(head.rotation); headUp = q * transform.up; headFwd = q * transform.forward; }
            }
            finally
            {
                fingers = list.ToArray();
                relaxed = rel.ToArray();
                string built = Measure();
                for (int i = 0; i < all.Length; i++) all[i].localRotation = saved[i];
                Debug.Log($"[People] RelaxedPose built {name}: bind {Measure()} | relaxed {built}");
            }
        }
    }
}
