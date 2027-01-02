using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// The umbrella a city walker puts up when it rains (B2503): held in the left hand in front of the shoulder, its shaft leaning
    /// back so that the cloth is over the head, while the right hand keeps its bag or cup. It goes up when a shower starts, comes
    /// down when it ends, and someone who comes out in the rain has it up already. Nobody has one in snow.
    /// Every bone is turned to a set direction, never by an amount, so frames without animation don't add up.
    /// </summary>
    [DefaultExecutionOrder(55)]           // after RelaxedPose and CityCarry
    public class CityUmbrella : MonoBehaviour
    {
        /// <summary>The model, its origin where the hand holds the handle and +y up the shaft.</summary>
        public Transform item;

        const float Handle = 0.0105f, PalmHalf = 0.0155f, GoUp = 1.5f;

        Transform upper, lower, hand, index, middle, little, head;
        Transform[][] fingers;
        Transform[] thumb;
        bool looked;
        float up, size = 1f, lean;

        void OnEnable() => up = CityLife.Raining ? 1f : 0f;

        void LateUpdate()
        {
            up = Mathf.MoveTowards(up, CityLife.Raining ? 1f : 0f, Time.deltaTime / GoUp);
            Hold(up);
        }

        /// <summary>For the stills: up, or put away.</summary>
        public void Place(bool rain) => Hold(up = rain ? 1f : 0f);

        void Find()
        {
            if (looked) return;
            looked = true;
            size = 1f / Mathf.Max(0.01f, transform.lossyScale.y);                 // people differ in height, umbrellas don't
            lean = ((GetInstanceID() & 0xff) / 255f - 0.5f) * 0.07f;              // each holds it a little differently
            var a = GetComponent<Animator>();
            if (a == null || !a.isHuman) return;
            upper = a.GetBoneTransform(HumanBodyBones.LeftUpperArm);
            lower = a.GetBoneTransform(HumanBodyBones.LeftLowerArm);
            hand = a.GetBoneTransform(HumanBodyBones.LeftHand);
            head = a.GetBoneTransform(HumanBodyBones.Head);
            int first = (int)HumanBodyBones.LeftIndexProximal;                    // index, middle, ring, little: three joints each, in a row
            fingers = new Transform[4][];
            for (int f = 0; f < 4; f++)
            {
                fingers[f] = new Transform[3];
                for (int j = 0; j < 3; j++) fingers[f][j] = a.GetBoneTransform((HumanBodyBones)(first + f * 3 + j));
            }
            thumb = new Transform[3];
            for (int j = 0; j < 3; j++) thumb[j] = a.GetBoneTransform((HumanBodyBones)((int)HumanBodyBones.LeftThumbProximal + j));
            index = fingers[0][0]; middle = fingers[1][0]; little = fingers[3][0];
        }

        void Hold(float k)
        {
            if (item == null) return;
            bool shown = k > 0.001f;
            if (item.gameObject.activeSelf != shown) item.gameObject.SetActive(shown);
            if (!shown) return;
            Find();
            if (upper == null || lower == null || hand == null || head == null || middle == null || index == null || little == null) { item.gameObject.SetActive(false); return; }
            // First the arm comes up with the umbrella closed, then the cloth opens.
            float raise = Mathf.SmoothStep(0f, 1f, k / 0.55f), open = Mathf.SmoothStep(0f, 1f, (k - 0.5f) / 0.5f);
            Vector3 f = CityLife.Flat(transform.forward);
            f = f.sqrMagnitude < 1e-4f ? Vector3.forward : f.normalized;
            Vector3 side = new Vector3(f.z, 0f, -f.x);
            float tall = 1f / size;
            Quaternion u0 = upper.rotation, l0 = lower.rotation, h0 = hand.rotation;
            Vector3 grip = upper.position + (Vector3.down * 0.16f + f * 0.23f + side * 0.06f) * tall;
            Vector3 top = head.position + (Vector3.up * (0.46f + lean) + f * (0.09f + lean) - side * 0.03f) * tall;
            Vector3 shaft = (top - grip).normalized;
            Vector3 d = Vector3.ProjectOnPlane(f * 0.9f + side * 0.4f, shaft).normalized, palm = Vector3.Cross(shaft, d);      // to the knuckles, and out of the palm
            Vector3 wrist = grip - palm * (Handle + PalmHalf) + d * (0.010f - (middle.position - hand.position).magnitude);
            CityPlay.IK(upper, lower, hand, wrist, Vector3.down - side * 0.35f - f * 0.15f);
            hand.rotation = Quaternion.LookRotation(d, -shaft) * Quaternion.Inverse(Quaternion.LookRotation(middle.position - hand.position, little.position - index.position)) * hand.rotation;
            if (raise < 1f)
            {
                Quaternion u1 = upper.rotation, l1 = lower.rotation, h1 = hand.rotation;
                upper.rotation = Quaternion.Slerp(u0, u1, raise); lower.rotation = Quaternion.Slerp(l0, l1, raise); hand.rotation = Quaternion.Slerp(h0, h1, raise);
            }
            // Where the hand came to, whatever the arm could reach.
            d = (middle.position - hand.position).normalized;
            shaft = -Vector3.ProjectOnPlane(little.position - index.position, d).normalized;
            palm = Vector3.Cross(shaft, d);
            grip = middle.position - d * 0.010f + palm * (Handle + PalmHalf);
            item.SetPositionAndRotation(grip, Quaternion.LookRotation(Vector3.ProjectOnPlane(f, shaft), shaft));
            float wide = Mathf.Lerp(0.10f, 1f, open) * size;
            item.localScale = new Vector3(wide, size, wide);
            // Past 40 m the fingers are smaller than a pixel (B2043).
            var eye = Application.isPlaying ? Camera.main : null;
            if (eye != null && (eye.transform.position - transform.position).sqrMagnitude > 1600f) return;
            foreach (var joint in fingers)
            {
                if (joint[0] == null || joint[1] == null || joint[2] == null) continue;
                CityCarry.Aim(joint[0], joint[1].position, CityCarry.Curl(d, palm, 50f));
                CityCarry.Aim(joint[1], joint[2].position, CityCarry.Curl(d, palm, 125f));
                CityCarry.Aim(joint[2], CityCarry.Tip(joint[2]), CityCarry.Curl(d, palm, 180f));
            }
            if (thumb[0] == null || thumb[1] == null || thumb[2] == null) return;
            CityCarry.Aim(thumb[0], thumb[1].position, palm * 0.8f + d * 0.35f + shaft * 0.35f);
            CityCarry.Aim(thumb[1], thumb[2].position, palm * 0.55f + d * 0.8f + shaft * 0.1f);
            CityCarry.Aim(thumb[2], CityCarry.Tip(thumb[2]), d * 0.95f - palm * 0.2f);
        }
    }
}
