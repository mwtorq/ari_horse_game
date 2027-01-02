using UnityEngine;

namespace CityLife
{
    /// <summary>Someone who leans on a shovel (B2395): both hands on its grip, one over the other, and the head bent to the hole in the
    /// road. Every joint is turned from what the animator gave it this frame; while that stands still, so does this.</summary>
    [DefaultExecutionOrder(50)]           // after RelaxedPose, which loosens the fingers
    [RequireComponent(typeof(Animator))]
    public class CityShovel : MonoBehaviour
    {
        /// <summary>The shovel's tip and its grip, from between the feet: right, up, ahead. As worked out in Blender on this body.</summary>
        public static readonly Vector3 Tip = new Vector3(0.10f, 0f, 0.34f), Top = new Vector3(0.03f, 1.09f, 0.27f);

        Animator body;
        void LateUpdate() { if (body == null) body = GetComponent<Animator>(); if (body.enabled) Place(); }

        public void Place()
        {
            if (body == null) body = GetComponent<Animator>();
            if (!body.isHuman) return;
            Transform me = transform;
            Vector3 f = me.forward, r = me.right, up = Vector3.up;
            void Bend(HumanBodyBones b, float degrees) { var t = body.GetBoneTransform(b); if (t != null) t.rotation = Quaternion.AngleAxis(degrees, r) * t.rotation; }
            Bend(HumanBodyBones.Spine, 6f); Bend(HumanBodyBones.Chest, 5f); Bend(HumanBodyBones.Neck, 6f); Bend(HumanBodyBones.Head, 10f);
            Vector3 top = me.position + r * Top.x + up * Top.y + f * Top.z;
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                float s = left ? -1f : 1f;
                Transform upper = body.GetBoneTransform(left ? HumanBodyBones.LeftUpperArm : HumanBodyBones.RightUpperArm);
                Transform lower = body.GetBoneTransform(left ? HumanBodyBones.LeftLowerArm : HumanBodyBones.RightLowerArm);
                Transform hand = body.GetBoneTransform(left ? HumanBodyBones.LeftHand : HumanBodyBones.RightHand);
                int first = (int)(left ? HumanBodyBones.LeftIndexProximal : HumanBodyBones.RightIndexProximal);      // three joints for each finger, in a row
                Transform index = body.GetBoneTransform((HumanBodyBones)first), middle = body.GetBoneTransform((HumanBodyBones)(first + 3)), little = body.GetBoneTransform((HumanBodyBones)(first + 9));
                if (upper == null || lower == null || hand == null || index == null || middle == null || little == null) continue;
                Vector3 wrist = top + up * (left ? 0.058f : 0.028f) - f * 0.075f + r * (s * 0.035f);
                CityCyclist.Reach(upper, lower, hand, wrist, r * (s * 0.8f) - up - f * 0.1f);
                Vector3 reach = middle.position - hand.position, across = little.position - index.position;
                hand.rotation = Quaternion.LookRotation(f * 0.9f - r * (s * 0.45f) - up * 0.25f, r * s) * Quaternion.Inverse(Quaternion.LookRotation(reach, across)) * hand.rotation;
                Vector3 way = (middle.position - hand.position).normalized, axis = Vector3.ProjectOnPlane(little.position - index.position, way).normalized, palm = Vector3.Cross(axis, way) * s;
                for (int j = 0; j < 4; j++)
                {
                    Transform a = body.GetBoneTransform((HumanBodyBones)(first + j * 3)), b = body.GetBoneTransform((HumanBodyBones)(first + j * 3 + 1)), c = body.GetBoneTransform((HumanBodyBones)(first + j * 3 + 2));
                    if (a == null || b == null || c == null) continue;
                    // the lower hand closes on the grip, the upper one lies over it
                    CityCarry.Aim(a, b.position, CityCarry.Curl(way, palm, left ? 18f : 30f));
                    CityCarry.Aim(b, c.position, CityCarry.Curl(way, palm, left ? 36f : 62f));
                    CityCarry.Aim(c, CityCarry.Tip(c), CityCarry.Curl(way, palm, left ? 46f : 80f));
                }
            }
        }
    }
}
