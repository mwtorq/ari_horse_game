using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// Something a city walker carries in their right hand (B1168): a shopping bag, a briefcase or a coffee cup. A bag
    /// or case hangs from the hooked fingers and swings with the arm; a cup is held in front of the hip with the elbow
    /// bent and the fingers round it (B1653), and now and then brought to the lips (B2472). Else it stays upright and turned the way the walker faces.
    /// Every bone is turned to a set direction, never by an amount, so frames without animation don't add up.
    /// </summary>
    [DefaultExecutionOrder(50)]           // after RelaxedPose, which loosens the fingers
    public class CityCarry : MonoBehaviour
    {
        public Transform hand;
        public Transform item;
        [Tooltip("Held in front with a bent elbow (a cup), not hanging from the fingers (a bag or case).")]
        public bool cup;

        [Tooltip("How thick it is where the fingers go round it, and how far its top edge lies above that and out toward the lips (m).")]
        public float girth = 0.0365f, lipUp = 0.0725f, lipOut = 0.038f;
        [Tooltip("Seconds between two sips, at the least and at the most.")]
        public Vector2 sips = new Vector2(17f, 29f);

        const float PalmHalf = 0.0155f;
        // A sip (B2472): how far the cup tips toward the face, and how long it goes up, stays and comes down again, in seconds.
        const float SipTilt = 42f, SipUp = 0.95f, SipStay = 1.3f;

        Transform upper, lower, middle, index, little;
        Transform[][] fingers;   // four fingers, three joints each
        Transform[] thumb;
        Transform head, lipOver, lipUnder;
        float sipAt, sipEvery;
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
            head = a.GetBoneTransform(HumanBodyBones.Head);
            if (cup && head != null)
                foreach (var t in head.GetComponentsInChildren<Transform>(true))
                    if (t.name.EndsWith("MUpperLip")) lipOver = t;
                    else if (t.name.EndsWith("MBottomLip")) lipUnder = t;
            // Everyone drinks at their own pace, the first time some seconds after they come into view.
            sipEvery = Random.Range(sips.x, sips.y);
            sipAt = Time.time + Random.Range(3f, sipEvery);
            index = fingers[0][0]; middle = fingers[1][0]; little = fingers[3][0];
        }

        /// <summary>0 with the cup held in front, 1 with it at the lips.</summary>
        float Sip()
        {
            if (!cup || !Application.isPlaying || head == null) return 0f;
            float t = Time.time - sipAt;
            if (t < 0f) return 0f;
            if (t > SipUp * 2f + SipStay) { sipAt = Time.time + sipEvery; return 0f; }
            return Mathf.SmoothStep(0f, 1f, Mathf.Min(t, SipUp * 2f + SipStay - t) / SipUp);
        }

        /// <summary>Brings the hand with the cup from where it is held toward the mouth, the cup tipping as it comes (B2472). The
        /// head stays as it is: its bone isn't set by every frame's animation, so a turn would add up.</summary>
        Quaternion Raise(float k, Vector3 f, Vector3 side, Vector3 reach)
        {
            var tilt = Quaternion.AngleAxis(-SipTilt, side);
            Vector3 mouth = lipOver != null && lipUnder != null ? (lipOver.position + lipUnder.position) * 0.5f : head.position + f * 0.118f + Vector3.up * 0.023f;
            // The cup's middle, so that the near edge of its lid rests at the lips.
            Vector3 up = tilt * Vector3.up, at = mouth - up * lipUp + tilt * f * lipOut + f * 0.004f;
            Vector3 d = tilt * (f * 0.5f - side * 0.86f).normalized;
            Vector3 down = Vector3.ProjectOnPlane(-up, d).normalized, palm = Vector3.Cross(down, d);
            Vector3 wrist = at - palm * (girth + PalmHalf) + d * (0.016f - (middle.position - hand.position).magnitude);
            Vector3 elbow = (lower.position - (upper.position + hand.position) * 0.5f).normalized;
            CityPlay.IK(upper, lower, hand, Vector3.Lerp(hand.position, wrist, k) + f * (0.07f * Mathf.Sin(Mathf.PI * k)),
                        Vector3.Lerp(elbow, (Vector3.down + side * 0.45f + f * 0.1f).normalized, k));
            hand.rotation = Quaternion.LookRotation(Vector3.Lerp(reach, d, k), Vector3.Lerp(Vector3.down, down, k))
                * Quaternion.Inverse(Quaternion.LookRotation(middle.position - hand.position, little.position - index.position)) * hand.rotation;
            return Quaternion.AngleAxis(-SipTilt * k, side);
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
            var tipped = Quaternion.identity;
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
                float sip = Sip();
                if (sip > 0f) tipped = Raise(sip, f, side, reach);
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
            Vector3 round = middle.position - d * 0.016f + palm * (girth + PalmHalf);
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
            item.SetPositionAndRotation(at, tipped * facing);
            if (!cup || thumb[0] == null || thumb[1] == null || thumb[2] == null) return;
            // The thumb goes round the near side of the cup, across from the fingers (B2222).
            Vector3 top = -axis, near = at - d * (girth + 0.01f) - palm * 0.012f + top * 0.022f;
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
        Vector3 Wrap(Vector3 round, Vector3 joint, Vector3 next, Vector3 d, Vector3 palm, float degrees, float more)
        {
            float around = girth + 0.0075f;   // the cup and half a finger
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
