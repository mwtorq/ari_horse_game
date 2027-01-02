using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// Someone riding a bicycle along the city's streets (B2392, Tools/city/build_ride_bike.py). <see cref="CityCar"/> drives it as it
    /// drives the cars, nearer the curb; this leans it into turns, turns the crank, and keeps the feet on the pedals and the hands on
    /// the grips. At a red light the rider stands over the frame with the left foot on the ground. The animator is off: every joint
    /// starts from its own rest each frame, so nothing adds up.
    /// </summary>
    [DefaultExecutionOrder(40)]
    [RequireComponent(typeof(CityCar))]
    public class CityCyclist : MonoBehaviour
    {
        [Tooltip("The bicycle and its rider: leans about the line its tires stand on.")]
        public Transform lean;
        [Tooltip("The crank with its two pedals, turning about the bottom bracket.")]
        public Transform crank;
        [Tooltip("The rider's own object, under the lean.")]
        public Transform body;

        /// <summary>As built: the axles (z), the wheels' radius, the crank's middle (y, z) and its arm.</summary>
        public const float RearAxle = -0.50f, FrontAxle = 0.56f, Radius = 0.34f, CrankY = 0.275f, CrankZ = -0.07f, CrankArm = 0.168f;
        const float PedalX = 0.118f, Forward = 27f, Gear = 2.4f;
        static readonly Vector3 Saddle = new Vector3(0f, 1.05f, -0.205f), Stand = new Vector3(0f, 0.94f, -0.035f), Grip = new Vector3(0.268f, 1.036f, 0.245f);

        [System.Serializable] public class Limb { public Transform upper, lower, end, tip; }
        [SerializeField] Transform hips, spine1, spine2, neck, head;
        [SerializeField] Limb[] legs = new Limb[0], arms = new Limb[0];
        [SerializeField] Transform[] index = new Transform[0], little = new Transform[0];
        [SerializeField] Quaternion[] rest = new Quaternion[0];

        CityCar car;
        float turn, standing, tilt, was;
        Vector3 wasAt, wasWay;
        bool fresh = true;

        /// <summary>Everything a rider needs was found on the body.</summary>
        public bool Ready => hips != null && legs.Length == 2 && arms.Length == 2 && rest.Length > 0;

        void Awake() => car = GetComponent<CityCar>();
        void OnEnable() { fresh = true; turn = Random.value * 360f; }

        Transform[] Joints() => new[] { hips, spine1, spine2, neck, head, legs[0].upper, legs[0].lower, legs[0].end, legs[1].upper, legs[1].lower, legs[1].end,
            arms[0].upper, arms[0].lower, arms[0].end, arms[1].upper, arms[1].lower, arms[1].end };

        /// <summary>Takes the joints from the rider's skeleton as it stands in the model. Once, when the scene is built.</summary>
        public bool Fit()
        {
            var all = body.GetComponentsInChildren<Transform>(true);
            Transform Bone(string name) { foreach (var t in all) if (t.name.EndsWith(" " + name)) return t; return null; }
            hips = Bone("Pelvis"); spine1 = Bone("Spine1"); spine2 = Bone("Spine2"); neck = Bone("Neck"); head = Bone("Head");
            legs = new Limb[2]; arms = new Limb[2]; index = new Transform[2]; little = new Transform[2];
            bool found = hips != null && spine1 != null && spine2 != null && neck != null && head != null;
            for (int k = 0; k < 2; k++)
            {
                string q = k == 0 ? "L " : "R ";
                legs[k] = new Limb { upper = Bone(q + "Thigh"), lower = Bone(q + "Calf"), end = Bone(q + "Foot"), tip = Bone(q + "Toe0") };
                arms[k] = new Limb { upper = Bone(q + "UpperArm"), lower = Bone(q + "Forearm"), end = Bone(q + "Hand"), tip = Bone(q + "Finger2") };
                index[k] = Bone(q + "Finger1"); little[k] = Bone(q + "Finger4");
                foreach (var l in new[] { legs[k], arms[k] }) found &= l.upper != null && l.lower != null && l.end != null && l.tip != null;
                found &= index[k] != null && little[k] != null;
            }
            if (!found) { rest = new Quaternion[0]; return false; }
            var joints = Joints();
            rest = new Quaternion[joints.Length];
            for (int i = 0; i < joints.Length; i++) rest[i] = joints[i].localRotation;
            Pose(0f, 0f, 0f);
            // The fingers close round the grips once: they turn with the hands from here on.
            for (int k = 0; k < 2; k++)
            {
                string q = k == 0 ? "L " : "R "; float s = k == 0 ? -1f : 1f;
                Vector3 way = (arms[k].tip.position - arms[k].end.position).normalized;
                Vector3 axis = Vector3.ProjectOnPlane(little[k].position - index[k].position, way).normalized, palm = Vector3.Cross(axis, way) * s;
                for (int f = 1; f <= 4; f++)
                {
                    Transform a = Bone(q + "Finger" + f), b = Bone(q + "Finger" + f + "1"), c = Bone(q + "Finger" + f + "2");
                    if (a == null || b == null || c == null) continue;
                    CityCarry.Aim(a, b.position, CityCarry.Curl(way, palm, 38f));
                    CityCarry.Aim(b, c.position, CityCarry.Curl(way, palm, 98f));
                    CityCarry.Aim(c, CityCarry.Tip(c), CityCarry.Curl(way, palm, 140f));
                }
            }
            return true;
        }

        /// <summary>For the stills: how the crank stands (degrees), and 1 for a foot on the ground.</summary>
        public void Still(float angle, float foot) => Pose(angle, foot, 0f);

        void LateUpdate()
        {
            if (!Ready) return;
            float dt = Time.deltaTime;
            Vector3 at = transform.position, way = CityLife.Flat(transform.forward).normalized;
            float speed = car != null ? car.Speed : 0f;
            if (fresh) { fresh = false; wasAt = at; wasWay = way; was = speed; standing = 0f; tilt = 0f; }
            if (dt <= 0f) return;
            // Into a turn as far as its speed asks for; a right turn leans right.
            float rate = Vector3.SignedAngle(wasWay, way, Vector3.up) * Mathf.Deg2Rad / dt;
            tilt = Mathf.Lerp(tilt, Mathf.Clamp(-Mathf.Atan(speed * rate / 9.81f) * Mathf.Rad2Deg, -16f, 16f), 1f - Mathf.Exp(-5f * dt));
            standing = Mathf.MoveTowards(standing, speed < 0.35f ? 1f : 0f, dt * 2.5f);
            // Slowing down, the feet rest.
            if (speed > was - 0.4f * dt) turn = Mathf.Repeat(turn + CityLife.Flat(at - wasAt).magnitude / (Radius * Gear) * Mathf.Rad2Deg, 360f);
            wasAt = at; wasWay = way; was = speed;
            // Past 70 m the legs are a few pixels: every third frame there.
            var eye = Camera.main;
            if (eye != null && (eye.transform.position - at).sqrMagnitude > 4900f && (Time.frameCount + GetInstanceID()) % 3 != 0) return;
            Pose(turn, Mathf.SmoothStep(0f, 1f, standing), tilt);
        }

        void Pose(float angle, float foot, float roll)
        {
            if (!Ready) return;
            lean.localRotation = Quaternion.Euler(0f, 0f, roll + 5f * foot);          // the bicycle tips to the side of the foot that is down
            if (crank != null) crank.localRotation = Quaternion.Euler(angle, 0f, 0f);
            var joints = Joints();
            for (int i = 0; i < joints.Length; i++) joints[i].localRotation = rest[i];
            Vector3 f = lean.forward, r = lean.right, up = lean.up;
            void Tip(Transform t, float degrees) => t.rotation = Quaternion.AngleAxis(degrees, r) * t.rotation;
            body.localRotation = Quaternion.identity;
            Tip(hips, Forward * 0.5f); Tip(spine1, Forward * 0.3f); Tip(spine2, Forward * 0.2f); Tip(neck, -Forward * 0.45f); Tip(head, -Forward * 0.4f);
            body.position += lean.TransformPoint(Vector3.Lerp(Saddle, Stand, foot)) - hips.position;
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                float s = left ? -1f : 1f, a = angle * Mathf.Deg2Rad + (left ? Mathf.PI : 0f);
                // The sole lies on the pedal, heel a little up, more so as the pedal goes down.
                float toe = (12f + 10f * Mathf.Sin(a)) * Mathf.Deg2Rad;
                Vector3 pedal = lean.TransformPoint(new Vector3(s * PedalX, CrankY - CrankArm * Mathf.Sin(a), CrankZ + CrankArm * Mathf.Cos(a)));
                Vector3 sole = f * Mathf.Cos(toe) - up * Mathf.Sin(toe), over = up * Mathf.Cos(toe) + f * Mathf.Sin(toe);
                Vector3 ankle = pedal - sole * 0.095f + over * 0.105f;
                if (left && foot > 0f)
                {
                    const float Down = 28f * Mathf.Deg2Rad;
                    Vector3 f0 = transform.forward, u0 = Vector3.up, r0 = transform.right;
                    ankle = Vector3.Lerp(ankle, transform.position - r0 * 0.30f + u0 * 0.155f - f0 * 0.06f, foot);
                    sole = Vector3.Slerp(sole, f0 * Mathf.Cos(Down) - u0 * Mathf.Sin(Down), foot);
                    over = Vector3.Slerp(over, u0 * Mathf.Cos(Down) + f0 * Mathf.Sin(Down), foot);
                }
                Reach(legs[k], ankle, f + r * (s * 0.10f) + up * 0.2f);
                CityCarry.Aim(legs[k].end, legs[k].tip.position, sole * 0.9f - over * 0.42f);
                Vector3 hand = (f * 0.93f - r * (s * 0.17f) - up * 0.10f).normalized;
                Vector3 grip = lean.TransformPoint(new Vector3(s * Grip.x, Grip.y, Grip.z));
                Reach(arms[k], grip - hand * 0.078f + up * 0.045f, r * (s * 0.55f) - up - f * 0.2f);
                Vector3 reach = arms[k].tip.position - arms[k].end.position, across = little[k].position - index[k].position;
                arms[k].end.rotation = Quaternion.LookRotation(hand * 0.95f - up * 0.25f, r * s) * Quaternion.Inverse(Quaternion.LookRotation(reach, across)) * arms[k].end.rotation;
            }
        }

        /// <summary>Bends a limb so that its end comes to <paramref name="to"/>, the middle joint toward <paramref name="pole"/>.</summary>
        static void Reach(Limb m, Vector3 to, Vector3 pole) => Reach(m.upper, m.lower, m.end, to, pole);

        internal static void Reach(Transform upper, Transform lower, Transform end, Vector3 to, Vector3 pole)
        {
            Vector3 from = upper.position, way = to - from;
            float l1 = (lower.position - from).magnitude, l2 = (end.position - lower.position).magnitude, d = way.magnitude;
            if (d < 1e-3f) return;
            way /= d;
            d = Mathf.Clamp(d, Mathf.Abs(l1 - l2) + 1e-3f, (l1 + l2) * 0.999f);
            float along = (l1 * l1 - l2 * l2 + d * d) / (2f * d), off = Mathf.Sqrt(Mathf.Max(0f, l1 * l1 - along * along));
            Vector3 bend = Vector3.ProjectOnPlane(pole, way).normalized;
            CityCarry.Aim(upper, lower.position, way * along + bend * off);
            CityCarry.Aim(lower, end.position, from + way * d - lower.position);
        }
    }
}
