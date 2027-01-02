using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// Something a city walker carries in their right hand (B1168): a shopping bag, a briefcase or a coffee cup. A bag
    /// or case hangs from the hooked fingers and swings with the arm; a cup is held in front of the hip with the elbow
    /// bent and the fingers round it (B1653). Either way it stays upright and turned the way the walker faces.
    /// Every bone is turned to a set direction, never by an amount, so frames without animation don't add up.
    /// </summary>
    [DefaultExecutionOrder(50)]           // after RelaxedPose, which loosens the fingers
    public class CityCarry : MonoBehaviour
    {
        public Transform hand;
        public Transform item;
        [Tooltip("Held in front with a bent elbow (a cup), not hanging from the fingers (a bag or case).")]
        public bool cup;

        const float CupRadius = 0.0365f, PalmHalf = 0.0155f;

        Transform upper, lower, middle, index, little;
        Transform[][] fingers;   // four fingers, three joints each
        Transform[] thumb;
        bool looked;

        void LateUpdate() => Place();

        void Find()
        {
            if (looked) return;
            looked = true;
            var a = GetComponent<Animator>();
            if (a == null || !a.isHuman) return;
            upper = a.GetBoneTransform(HumanBodyBones.RightUpperArm);
            lower = a.GetBoneTransform(HumanBodyBones.RightLowerArm);
            int first = (int)HumanBodyBones.RightIndexProximal;   // index, middle, ring, little: three joints each, in a row
            fingers = new Transform[4][];
            for (int f = 0; f < 4; f++)
            {
                fingers[f] = new Transform[3];
                for (int j = 0; j < 3; j++) fingers[f][j] = a.GetBoneTransform((HumanBodyBones)(first + f * 3 + j));
            }
            thumb = new Transform[3];
            for (int j = 0; j < 3; j++) thumb[j] = a.GetBoneTransform((HumanBodyBones)((int)HumanBodyBones.RightThumbProximal + j));
            index = fingers[0][0]; middle = fingers[1][0]; little = fingers[3][0];
        }

        public void Place()
        {
            if (hand == null || item == null) return;
            Find();
            Vector3 f = transform.forward; f.y = 0f;
            f = f.sqrMagnitude < 1e-4f ? Vector3.forward : f.normalized;
            var facing = Quaternion.LookRotation(f, Vector3.up);
            // Past 40 m the grip and the bent arm are smaller than a pixel (B2043): just keep the thing at the hand.
            var eye = Application.isPlaying ? Camera.main : null;
            bool far = eye != null && (eye.transform.position - transform.position).sqrMagnitude > 1600f;
            if (far || middle == null || index == null || little == null)
            {
                item.SetPositionAndRotation(hand.position + Vector3.down * 0.08f, facing);
                return;
            }
            if (cup && upper != null && lower != null)
            {
                Vector3 side = facing * Vector3.right;
                // The upper arm keeps a quarter of its swing; the forearm points ahead, a little up and in.
                Aim(upper, lower.position, Vector3.down - f * 0.05f + side * 0.14f + (lower.position - upper.position).normalized * 0.35f);
                Vector3 ahead = (f + Vector3.up * 0.22f - side * 0.18f).normalized;
                Aim(lower, hand.position, ahead);
                // Thumb side up, palm in, the wrist bent in a little so the fingers come round the front of the cup (B2222).
                Vector3 reach = (f * 0.93f - side * 0.3f + Vector3.up * 0.1f).normalized;
                Vector3 along = middle.position - hand.position, across = little.position - index.position;
                hand.rotation = Quaternion.LookRotation(reach, Vector3.down) * Quaternion.Inverse(Quaternion.LookRotation(along, across)) * hand.rotation;
            }
            else if (upper != null && lower != null)
            {
                // The arm a little out from the side, so a bag or case swings past the leg and not through it.
                Vector3 side = facing * Vector3.right, arm = (lower.position - upper.position).normalized;
                float to = Vector3.Dot(arm, side);
                if (to < 0.2f) Aim(upper, lower.position, arm + side * (0.2f - to));
            }
            Vector3 d = (middle.position - hand.position).normalized;
            Vector3 axis = Vector3.ProjectOnPlane(little.position - index.position, d).normalized;
            Vector3 palm = Vector3.Cross(axis, d);   // out of the palm
            // Where the cup stands in the hand: its middle a little behind the knuckles, so the fingers reach round the front.
            Vector3 round = middle.position - d * 0.016f + palm * (CupRadius + PalmHalf);
            float a0 = cup ? 30f : 50f, a1 = cup ? 84f : 125f, a2 = cup ? 128f : 170f;
            foreach (var joint in fingers)
            {
                if (joint[0] == null || joint[1] == null || joint[2] == null) continue;
                Aim(joint[0], joint[1].position, cup ? Wrap(round, joint[0].position, joint[1].position, d, palm, a0, 0f) : Curl(d, palm, a0));
                Aim(joint[1], joint[2].position, cup ? Wrap(round, joint[1].position, joint[2].position, d, palm, a1, 0f) : Curl(d, palm, a1));
                Vector3 tip = Tip(joint[2]);
                Aim(joint[2], tip, cup ? Wrap(round, joint[2].position, tip, d, palm, a2, 14f) : Curl(d, palm, a2));
            }
            Vector3 at = cup ? round
                : (fingers[1][1] != null ? fingers[1][1].position : middle.position) - d * 0.012f + palm * 0.012f;
            item.SetPositionAndRotation(at, facing);
            if (!cup || thumb[0] == null || thumb[1] == null || thumb[2] == null) return;
            // The thumb goes round the near side of the cup, across from the fingers (B2222).
            Vector3 top = -axis, near = at - d * (CupRadius + 0.01f) - palm * 0.012f + top * 0.022f;
            Aim(thumb[0], thumb[1].position, near - thumb[0].position);
            Aim(thumb[1], thumb[2].position, palm * 0.9f + d * 0.3f + top * 0.12f);
            Aim(thumb[2], Tip(thumb[2]), palm * 0.55f + d * 0.83f);
        }

        /// <summary>A point past a finger's last joint, along the fingertip. These bodies have no bone at the fingertip, so a tip
        /// was never bent and stood out straight (B2315); each joint lies along the same axis of its own bone as the next one does.</summary>
        internal static Vector3 Tip(Transform last) =>
            last.childCount > 0 ? last.GetChild(0).position : last.TransformPoint(last.localPosition);

        /// <summary>The way from a joint so that the next one comes to rest on the cup, going round it, whatever the size of the
        /// hand; bent by more degrees further in. A joint too far from the cup for that takes the plain bend.</summary>
        static Vector3 Wrap(Vector3 round, Vector3 joint, Vector3 next, Vector3 d, Vector3 palm, float degrees, float more)
        {
            const float around = CupRadius + 0.0075f;   // the cup and half a finger
            float x = Vector3.Dot(joint - round, d), y = Vector3.Dot(joint - round, palm);
            float length = (next - joint).magnitude, from = Mathf.Sqrt(x * x + y * y);
            if (from < 1e-4f || from > around + length || from < Mathf.Abs(around - length)) return Curl(d, palm, degrees);
            float turn = Mathf.Atan2(y, x) + Mathf.Acos(Mathf.Clamp((from * from + around * around - length * length) / (2f * from * around), -1f, 1f));
            float way = Mathf.Atan2(around * Mathf.Sin(turn) - y, around * Mathf.Cos(turn) - x) * Mathf.Rad2Deg;
            return Curl(d, palm, way + more);
        }

        internal static Vector3 Curl(Vector3 d, Vector3 palm, float degrees) =>
            d * Mathf.Cos(degrees * Mathf.Deg2Rad) + palm * Mathf.Sin(degrees * Mathf.Deg2Rad);

        /// <summary>Turns a bone so that the point on it now at end lies along dir from it.</summary>
        internal static void Aim(Transform bone, Vector3 end, Vector3 dir)
        {
            Vector3 now = end - bone.position;
            if (now.sqrMagnitude > 1e-8f) bone.rotation = Quaternion.FromToRotation(now, dir) * bone.rotation;
        }
    }
}
