using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// A stroller that a city walker pushes (B2387, Tools/city/build_stroller.py): it rolls on the ground ahead of them, over the curb
    /// ramps too, with its wheels turning, and both hands hold its handle. Every bone is turned to a set direction, as in
    /// <see cref="CityCarry"/>, whose grip it shares, so frames without animation don't add up.
    /// </summary>
    [DefaultExecutionOrder(50)]           // after RelaxedPose, which loosens the fingers
    [RequireComponent(typeof(CityWalker))]
    public class CityStroller : MonoBehaviour
    {
        [Tooltip("The stroller: its origin is on the ground under the middle of the handle, +z the way it is pushed.")]
        public Transform cart;
        [Tooltip("The pairs of wheels, each turning about its own axle.")]
        public Transform rear, front;

        /// <summary>The handle stands this far ahead of the walker.</summary>
        const float Ahead = 0.33f;
        /// <summary>The axles as built: height (the wheel's radius too) and place along z.</summary>
        public static readonly Vector2 Rear = new Vector2(0.140f, 0.285f), Front = new Vector2(0.090f, 0.775f);
        const float Handle = 1.025f, Hands = 0.155f;

        class Arm { public Transform upper, lower, hand, index, middle, little; public Transform[][] fingers; }
        Arm[] arms;
        CityWalker walker;
        bool looked, fresh = true;
        float rearY, frontY, turned;
        Vector3 was;

        /// <summary>The middle of the stroller on the ground, for whoever must not walk into it.</summary>
        public Vector3 Middle => transform.position + CityLife.Flat(transform.forward).normalized * 0.86f;

        void OnEnable() => fresh = true;
        void LateUpdate() => Roll(Application.isPlaying && !fresh);

        /// <summary>For the stills: stands the stroller and the hands where they belong at once.</summary>
        public void Place() => Roll(false);

        void Find()
        {
            if (looked) return;
            looked = true;
            walker = GetComponent<CityWalker>();
            var a = GetComponent<Animator>();
            if (a == null || !a.isHuman) return;
            arms = new Arm[2];
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                var m = new Arm
                {
                    upper = a.GetBoneTransform(left ? HumanBodyBones.LeftUpperArm : HumanBodyBones.RightUpperArm),
                    lower = a.GetBoneTransform(left ? HumanBodyBones.LeftLowerArm : HumanBodyBones.RightLowerArm),
                    hand = a.GetBoneTransform(left ? HumanBodyBones.LeftHand : HumanBodyBones.RightHand),
                    fingers = new Transform[4][],
                };
                int first = (int)(left ? HumanBodyBones.LeftIndexProximal : HumanBodyBones.RightIndexProximal);   // index, middle, ring, little: three joints each, in a row
                for (int f = 0; f < 4; f++)
                {
                    m.fingers[f] = new Transform[3];
                    for (int j = 0; j < 3; j++) m.fingers[f][j] = a.GetBoneTransform((HumanBodyBones)(first + f * 3 + j));
                }
                m.index = m.fingers[0][0]; m.middle = m.fingers[1][0]; m.little = m.fingers[3][0];
                arms[k] = m;
            }
        }

        void Roll(bool smooth)
        {
            if (cart == null) return;
            Find();
            Vector3 f = CityLife.Flat(transform.forward);
            f = f.sqrMagnitude < 1e-4f ? Vector3.forward : f.normalized;
            Vector3 me = transform.position, r = me + f * (Ahead + Rear.y), t = me + f * (Ahead + Front.y);
            float ry = walker != null && walker.life != null ? walker.GroundAt(r) : me.y, ty = walker != null && walker.life != null ? walker.GroundAt(t) : me.y;
            float ease = smooth ? 1f - Mathf.Exp(-14f * Time.deltaTime) : 1f;
            r.y = rearY = Mathf.Lerp(rearY, ry, ease);
            t.y = frontY = Mathf.Lerp(frontY, ty, ease);
            var rot = Quaternion.LookRotation(t - r, Vector3.up);
            cart.SetPositionAndRotation(r - rot * new Vector3(0f, 0f, Rear.y), rot);
            if (smooth) turned = Mathf.Repeat(turned + Vector3.Dot(CityLife.Flat(r - was), f), Mathf.PI * 200f);
            was = r;
            fresh = false;
            // Past 40 m the grip and the turning of the wheels are smaller than a pixel (B2043).
            var eye = Application.isPlaying ? Camera.main : null;
            bool far = eye != null && (eye.transform.position - me).sqrMagnitude > 1600f;
            if (!far)
            {
                if (rear != null) rear.localRotation = Quaternion.Euler(turned / Rear.x * Mathf.Rad2Deg, 0f, 0f);
                if (front != null) front.localRotation = Quaternion.Euler(turned / Front.x * Mathf.Rad2Deg, 0f, 0f);
            }
            if (arms == null) return;
            Vector3 side = new Vector3(f.z, 0f, -f.x);
            for (int k = 0; k < 2; k++) Hold(arms[k], k == 0 ? -1f : 1f, f, side, far);
        }

        /// <summary>A hand on the handle: the elbow bent and hanging a little out, the palm on top of the foam and the fingers round it.</summary>
        void Hold(Arm m, float s, Vector3 f, Vector3 side, bool far)
        {
            if (m.upper == null || m.lower == null || m.hand == null) return;
            Vector3 wrist = cart.TransformPoint(new Vector3(s * Hands, Handle, 0f)) - f * 0.082f + Vector3.up * 0.040f;
            Vector3 from = m.upper.position, to = wrist - from;
            float l1 = (m.lower.position - from).magnitude, l2 = (m.hand.position - m.lower.position).magnitude, d = to.magnitude;
            if (d < 1e-3f) return;
            to /= d;
            d = Mathf.Min(d, (l1 + l2) * 0.999f);
            float along = (l1 * l1 - l2 * l2 + d * d) / (2f * d), out_ = Mathf.Sqrt(Mathf.Max(0f, l1 * l1 - along * along));
            Vector3 bend = Vector3.ProjectOnPlane(side * (s * 0.35f) - Vector3.up - f * 0.35f, to).normalized;
            CityCarry.Aim(m.upper, m.lower.position, to * along + bend * out_);
            CityCarry.Aim(m.lower, m.hand.position, wrist - m.lower.position);
            if (far || m.middle == null || m.index == null || m.little == null) return;
            Vector3 reach = m.middle.position - m.hand.position, across = m.little.position - m.index.position;
            m.hand.rotation = Quaternion.LookRotation(f * 0.97f - Vector3.up * 0.22f, side * s) * Quaternion.Inverse(Quaternion.LookRotation(reach, across)) * m.hand.rotation;
            Vector3 way = (m.middle.position - m.hand.position).normalized;
            Vector3 axis = Vector3.ProjectOnPlane(m.little.position - m.index.position, way).normalized, palm = Vector3.Cross(axis, way) * s;      // out of the palm
            foreach (var joint in m.fingers)
            {
                if (joint[0] == null || joint[1] == null || joint[2] == null) continue;
                CityCarry.Aim(joint[0], joint[1].position, CityCarry.Curl(way, palm, 38f));
                CityCarry.Aim(joint[1], joint[2].position, CityCarry.Curl(way, palm, 98f));
                CityCarry.Aim(joint[2], CityCarry.Tip(joint[2]), CityCarry.Curl(way, palm, 140f));
            }
        }
    }
}
