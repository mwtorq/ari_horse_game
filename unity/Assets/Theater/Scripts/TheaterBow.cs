using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Theater
{
    /// <summary>
    /// The bow at the end of an act at the Grand Theater, done on the bones after the Animator has posed them.
    /// A horse lowers its head and neck and stretches one foreleg out in front (the Spanish bow look), holds it, then
    /// comes back up. A rider on foot bows deep from the waist with one arm across the body; a rider in the saddle
    /// bows forward over the horse's neck. Each turn is added on top of the frame's pose, eased in and out, and the
    /// component removes itself when the bow is over. A horse that is moving does not bow (it waits a moment to
    /// halt, then gives up), and a figure whose bones are not found is left alone.
    /// Runs after RanchHorse and RanchRider (order 0) and before the hoof IK (100), which then notes the bowed
    /// pose as the frame's last, so frames the Animator skips are not bowed twice.
    /// </summary>
    [DefaultExecutionOrder(95)]
    public class TheaterBow : MonoBehaviour
    {
        /// <summary>The whole bow: down, held, and back up, in seconds.</summary>
        public const float Duration = In + Hold + Out;
        const float In = 1.0f, Hold = 2.5f, Out = 1.1f;
        public const float WaitForHalt = 2f;

        enum Who { Horse, RiderOnFoot, RiderMounted }

        Who who;
        RanchHorse horse;
        Transform frame;                                // whose forward, right and up the bow is laid out in
        float clock = -1f, waited, weight;
        Vector3 lastPos;
        bool hadPos;

        // Horse: neck chain, withers first, head last; the bowing foreleg.
        Transform[] neck;
        Transform legUpper, legMid, legHoof;
        // Rider: spine chain from the waist up, then neck and head; the arm that comes across.
        Transform[] spine;
        Transform neckBone, headBone, armUpper, armLower, armHand;
        bool armRight = true;

        // Each touched bone's pose before the bow this frame, and the pose we left; a frame where the bone still
        // holds what we left was not re-posed by the Animator, so the bow goes on its earlier pose, not on top.
        readonly List<Transform> touched = new List<Transform>();
        readonly Dictionary<Transform, Quaternion> basePose = new Dictionary<Transform, Quaternion>();
        readonly Dictionary<Transform, Quaternion> leftPose = new Dictionary<Transform, Quaternion>();

        /// <summary>The horse bows where it stands. Nothing happens if it is ridden away, galloping or has no neck.</summary>
        public static void Bow(RanchHorse h)
        {
            if (h == null || !h.isActiveAndEnabled || h.Jumping || h.Swimming) return;
            if (h.GetComponent<TheaterBow>() != null) return;          // already bowing
            var b = h.gameObject.AddComponent<TheaterBow>();
            b.who = Who.Horse;
            b.horse = h;
            b.frame = h.transform;
            if (!b.FindHorse()) Destroy(b);
        }

        /// <summary>The rider figure bows: deep from the waist on foot, forward in the saddle when mounted.</summary>
        public static void Bow(GameObject riderFigure, bool mounted)
        {
            if (riderFigure == null || !riderFigure.activeInHierarchy) return;
            if (riderFigure.GetComponent<TheaterBow>() != null) return;
            var b = riderFigure.AddComponent<TheaterBow>();
            b.who = mounted ? Who.RiderMounted : Who.RiderOnFoot;
            b.frame = riderFigure.transform;
            if (!b.FindRider(riderFigure)) Destroy(b);
        }

        // ------------------------------------------------------------------ bones

        bool FindHorse()
        {
            // The neck chain by name, as RanchHorse finds it: the head bone under a neck bone, and every neck above.
            var root = horse.model != null ? horse.model : horse.transform;
            var chain = new List<Transform>();
            foreach (var t in root.GetComponentsInChildren<Transform>(true))
            {
                if (t.parent == null || t.name.IndexOf("head", System.StringComparison.OrdinalIgnoreCase) < 0 ||
                    t.parent.name.IndexOf("neck", System.StringComparison.OrdinalIgnoreCase) < 0) continue;
                chain.Add(t);
                for (var n = t.parent; n != null && n.name.IndexOf("neck", System.StringComparison.OrdinalIgnoreCase) >= 0; n = n.parent) chain.Add(n);
                break;
            }
            if (chain.Count < 2) return false;
            chain.Reverse();                                            // withers first
            neck = chain.ToArray();

            // The forelegs by the hoof IK's names: Akhal-Teke "DEF-fore_hoof.L" under the pastern; Paint
            // "BN_L_Toe" under "Hand". The leg is hoof, the joint above its parent (mid), and the one above that.
            float best = float.MaxValue;
            foreach (var t in root.GetComponentsInChildren<Transform>(true))
            {
                var p = t.parent;
                if (p == null || p.parent == null || p.parent.parent == null) continue;
                string n = t.name, pn = p.name;
                if (n.IndexOf("end", System.StringComparison.OrdinalIgnoreCase) >= 0) continue;
                bool akhal = n.IndexOf("hoof", System.StringComparison.OrdinalIgnoreCase) >= 0 &&
                             pn.IndexOf("pastern", System.StringComparison.OrdinalIgnoreCase) >= 0 &&
                             n.IndexOf("fore", System.StringComparison.OrdinalIgnoreCase) >= 0;
                bool paint = n.IndexOf("Toe", System.StringComparison.Ordinal) >= 0 &&
                             pn.IndexOf("Hand", System.StringComparison.Ordinal) >= 0;
                if (!akhal && !paint) continue;
                // The left foreleg (the near side, which a horse is taught to bow on).
                float side = Vector3.Dot(t.position - horse.transform.position, horse.transform.right);
                if (side >= best) continue;
                best = side;
                legHoof = t;
                legMid = p.parent;
                legUpper = p.parent.parent;
            }
            Touch(neck);
            if (legUpper != null) Touch(legUpper, legMid);
            return true;
        }

        bool FindRider(GameObject fig)
        {
            var anim = fig.GetComponentInChildren<Animator>();
            Transform Bone(HumanBodyBones id, string name)
            {
                if (anim != null && anim.isHuman)
                {
                    var t = anim.GetBoneTransform(id);
                    if (t != null) return t;
                }
                foreach (var t in fig.GetComponentsInChildren<Transform>(true)) if (t.name == name) return t;
                return null;
            }
            var list = new List<Transform>();
            var s1 = Bone(HumanBodyBones.Spine, "spine_01");
            var s2 = Bone(HumanBodyBones.Chest, "spine_02");
            var s3 = Bone(HumanBodyBones.UpperChest, "spine_03");
            if (s1 != null) list.Add(s1);
            if (s2 != null && s2 != s1) list.Add(s2);
            if (s3 != null && s3 != s2 && s3 != s1) list.Add(s3);
            if (list.Count == 0) return false;
            spine = list.ToArray();
            neckBone = Bone(HumanBodyBones.Neck, "neck_01");
            headBone = Bone(HumanBodyBones.Head, "head");
            Touch(spine);
            if (neckBone != null) Touch(neckBone);
            if (headBone != null) Touch(headBone);
            if (who == Who.RiderOnFoot)
            {
                // The arm toward the audience is the one that comes across; the right if we cannot tell.
                armUpper = Bone(HumanBodyBones.RightUpperArm, "upperarm_r");
                armLower = Bone(HumanBodyBones.RightLowerArm, "lowerarm_r");
                armHand = Bone(HumanBodyBones.RightHand, "hand_r");
                armRight = true;
                if (armUpper == null || armLower == null || armHand == null)
                {
                    armUpper = Bone(HumanBodyBones.LeftUpperArm, "upperarm_l");
                    armLower = Bone(HumanBodyBones.LeftLowerArm, "lowerarm_l");
                    armHand = Bone(HumanBodyBones.LeftHand, "hand_l");
                    armRight = false;
                }
                if (armUpper == null || armLower == null || armHand == null) armUpper = armLower = armHand = null;
                else Touch(armUpper, armLower);
            }
            return true;
        }

        void Touch(params Transform[] bones)
        {
            foreach (var b in bones) if (b != null && !touched.Contains(b)) touched.Add(b);
        }

        // ------------------------------------------------------------------ the bow

        void LateUpdate()
        {
            float dt = Time.deltaTime;
            if (dt <= 0f) return;                                       // paused: nothing is re-posed, add nothing
            if (frame == null) { Done(); return; }

            bool still = Still(dt);
            if (clock < 0f)
            {
                // Wait for a halt before the bow starts (an act often ends on the move).
                waited += dt;
                if (!still) { if (waited > WaitForHalt) Done(); return; }
                clock = 0f;
                CaptureBases(true);
            }
            else if (!still && who == Who.Horse && clock < In + Hold) clock = In + Hold;   // it walked off: come up now

            clock += dt;
            if (clock >= Duration) { RestoreIfUntouched(); Done(); return; }
            weight = clock < In ? Ease(clock / In) : clock < In + Hold ? 1f : 1f - Ease((clock - In - Hold) / Out);

            CaptureBases(false);
            if (who == Who.Horse) PoseHorse(weight);
            else PoseRider(weight, who == Who.RiderMounted);
            foreach (var b in touched) if (b != null) leftPose[b] = b.localRotation;
        }

        // Smooth both ends, as a body moves (no snap at the start of the bend nor at its end).
        static float Ease(float t)
        {
            t = Mathf.Clamp01(t);
            return t * t * t * (t * (6f * t - 15f) + 10f);
        }

        // A slightly later start for the parts further from the body, so the bow rolls out rather than moving as one.
        static float Lag(float w, float lag) => Ease(Mathf.Clamp01((w - lag) / (1f - lag)));

        bool Still(float dt)
        {
            if (who == Who.Horse) return horse != null && horse.Speed < 0.3f && !horse.Jumping && !horse.Swimming;
            // A figure on foot: still when it has not moved more than a stroll this frame; in the saddle, always
            // (it bows with whatever the horse does).
            if (who == Who.RiderMounted) return true;
            Vector3 p = frame.position;
            bool ok = !hadPos || (p - lastPos).magnitude / dt < 0.4f;
            lastPos = p;
            hadPos = true;
            return ok;
        }

        void CaptureBases(bool fresh)
        {
            foreach (var b in touched)
            {
                if (b == null) continue;
                Quaternion now = b.localRotation;
                if (!fresh && leftPose.TryGetValue(b, out var left) && basePose.TryGetValue(b, out var was) && Same(now, left))
                    b.localRotation = was;                              // not re-posed this frame: bow its earlier pose
                else basePose[b] = now;
            }
        }

        void RestoreIfUntouched()
        {
            foreach (var b in touched)
                if (b != null && leftPose.TryGetValue(b, out var left) && basePose.TryGetValue(b, out var was) && Same(b.localRotation, left))
                    b.localRotation = was;
        }

        static bool Same(Quaternion a, Quaternion b) => a.x == b.x && a.y == b.y && a.z == b.z && a.w == b.w;

        void PoseHorse(float w)
        {
            Vector3 right = frame.right, fwd = frame.forward, up = frame.up;
            // Head and neck down: about 34 degrees through the neck, most at the withers, and the head tucked a
            // little more so the nose comes toward the chest.
            float wn = Lag(w, 0f);
            int n = neck.Length;
            float sum = 0f;
            for (int i = 0; i < n; i++) sum += n - i;
            for (int i = 0; i < n; i++)
            {
                if (neck[i] == null) continue;
                float share = (n - i) / sum;
                float a = 34f * share + (i == n - 1 ? 10f : 0f);
                neck[i].Rotate(right, a * wn, Space.World);            // a turn about the horse's right pitches it down
            }
            if (legUpper == null || legMid == null || legHoof == null) return;
            // The foreleg goes out in front, the knee nearly straight and the toe pointed: the leg first comes
            // straight, then swings forward about 28 degrees from the shoulder.
            float wl = Lag(w, 0.2f);
            Aim(legMid, legHoof.position - legMid.position, legMid.position - legUpper.position, 0.6f * wl);
            Vector3 want = (-up * Mathf.Cos(28f * Mathf.Deg2Rad) + fwd * Mathf.Sin(28f * Mathf.Deg2Rad));
            Aim(legUpper, legHoof.position - legUpper.position, want, wl);
        }

        void PoseRider(float w, bool mounted)
        {
            Vector3 right = frame.right, fwd = frame.forward, up = frame.up;
            // From the waist: deep on foot (about 55 degrees), a nod over the horse's neck in the saddle (about 20).
            float total = mounted ? 20f : 55f;
            float[] shares = spine.Length == 1 ? new[] { 1f } : spine.Length == 2 ? new[] { 0.6f, 0.4f } : new[] { 0.45f, 0.32f, 0.23f };
            float ws = Lag(w, 0f);
            for (int i = 0; i < spine.Length; i++) spine[i].Rotate(right, total * shares[i] * ws, Space.World);
            // The head goes down a little more than the back, eyes to the floor, then comes up with it.
            float wh = Lag(w, 0.15f);
            if (neckBone != null) neckBone.Rotate(right, (mounted ? 8f : 10f) * wh, Space.World);
            if (headBone != null) headBone.Rotate(right, (mounted ? 6f : 12f) * wh, Space.World);
            if (mounted || armUpper == null) return;
            // One arm across the body, the hand at the waist: the elbow out at the side and a little forward, the
            // forearm across the front. Laid out in the bowed chest's frame.
            float wa = Lag(w, 0.1f);
            Quaternion bowed = Quaternion.AngleAxis(total * ws, right);
            float s = armRight ? 1f : -1f;
            Vector3 upperWant = bowed * (right * (0.05f * s) - up * 0.88f + fwd * 0.42f);
            Vector3 lowerWant = bowed * (-right * (0.93f * s) - up * 0.12f + fwd * 0.33f);
            Aim(armUpper, armLower.position - armUpper.position, upperWant, wa);
            Aim(armLower, armHand.position - armLower.position, lowerWant, wa);
        }

        // Turns a bone so its direction to the next joint swings toward want, by weight w (in world space, on top
        // of the pose it has).
        static void Aim(Transform bone, Vector3 now, Vector3 want, float w)
        {
            if (bone == null || w <= 0f || now.sqrMagnitude < 1e-8f || want.sqrMagnitude < 1e-8f) return;
            Quaternion q = Quaternion.FromToRotation(now, want);
            bone.rotation = Quaternion.Slerp(Quaternion.identity, q, w) * bone.rotation;
        }

        void Done()
        {
            enabled = false;
            Destroy(this);
        }
    }
}
