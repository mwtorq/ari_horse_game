using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// A child riding a kick scooter beside a grown-up on the city's sidewalks (B2530, Tools/city/build_kick_scooter.py).
    /// <see cref="CityWalker"/> moves the child as it does every other; this stands them on the deck, left foot ahead, pushes off with
    /// the right foot as far as the ground goes by under it, and puts that foot down while they wait. The scooter follows the
    /// ground, over the curb ramps too. Every joint starts from its own rest each frame, so frames without animation don't add up.
    /// </summary>
    [DefaultExecutionOrder(52)]           // after RelaxedPose
    [RequireComponent(typeof(CityWalker))]
    public class CityScooter : MonoBehaviour
    {
        [Tooltip("The scooter, its middle on the ground at its origin, +z the way it rolls.")]
        public Transform board;

        /// <summary>As built: the deck's top, the axles along z, and the right hand's grip.</summary>
        public const float Deck = 0.095f, FrontAxle = 0.335f, RearAxle = -0.30f;
        static readonly Vector3 Grip = new Vector3(0.165f, 0.86f, 0.235f);
        /// <summary>One push and the glide after it.</summary>
        const float Cycle = 2f;
        // The right ankle through a cycle: when, where over the scooter's own ground, and how far its toes point down. On the ground from 0
        // to 0.22, back by just the 0.44 m the scooter rolls in that time.
        static readonly float[] When = { 0f, 0.22f, 0.34f, 0.52f, 0.82f, 0.93f, 1f }, Toe = { 0f, 30f, 42f, 12f, 8f, -8f, 0f };
        static readonly Vector3[] Ankle = { new Vector3(0.135f, 0.085f, 0.17f), new Vector3(0.135f, 0.115f, -0.27f), new Vector3(0.13f, 0.23f, -0.36f),
            new Vector3(0.095f, 0.19f, -0.17f), new Vector3(0.095f, 0.185f, -0.12f), new Vector3(0.13f, 0.15f, 0.10f), new Vector3(0.135f, 0.085f, 0.17f) };

        [SerializeField] Transform hips, neck, head;
        [SerializeField] Transform[] spine = new Transform[0], joints = new Transform[0];
        [SerializeField] CityCyclist.Limb[] legs = new CityCyclist.Limb[0], arms = new CityCyclist.Limb[0];
        [SerializeField] Transform[] index = new Transform[0], little = new Transform[0];
        [SerializeField] Quaternion[] rest = new Quaternion[0];
        [SerializeField] float stand;

        CityWalker walker;
        bool fresh = true;
        float phase, down = 1f, rearY, frontY, speed;
        Vector3 was;

        /// <summary>Everything the pose needs was found on the body.</summary>
        public bool Ready => board != null && hips != null && rest.Length > 0 && rest.Length == joints.Length;

        void OnEnable() { fresh = true; phase = Random.value; }

        /// <summary>Takes the joints from the child's skeleton as it stands in the model, and closes the fingers. Once, when the scene is built.</summary>
        public bool Fit()
        {
            var all = GetComponentsInChildren<Transform>(true);
            Transform Bone(string name) { foreach (var t in all) if (t.name.EndsWith(" " + name)) return t; return null; }
            hips = Bone("Pelvis"); neck = Bone("Neck"); head = Bone("Head");
            spine = new[] { Bone("Spine1"), Bone("Spine2") };
            legs = new CityCyclist.Limb[2]; arms = new CityCyclist.Limb[2]; index = new Transform[2]; little = new Transform[2];
            var list = new System.Collections.Generic.List<Transform> { hips, spine[0], spine[1], neck, head };
            for (int k = 0; k < 2; k++)
            {
                string q = k == 0 ? "L " : "R ";
                legs[k] = new CityCyclist.Limb { upper = Bone(q + "Thigh"), lower = Bone(q + "Calf"), end = Bone(q + "Foot"), tip = Bone(q + "Toe0") };
                arms[k] = new CityCyclist.Limb { upper = Bone(q + "UpperArm"), lower = Bone(q + "Forearm"), end = Bone(q + "Hand"), tip = Bone(q + "Finger2") };
                index[k] = Bone(q + "Finger1"); little[k] = Bone(q + "Finger4");
                foreach (var l in new[] { legs[k], arms[k] }) { list.Add(l.upper); list.Add(l.lower); list.Add(l.end); }
                if (legs[k].tip == null || arms[k].tip == null || index[k] == null || little[k] == null) return false;
            }
            foreach (var t in list) if (t == null) return false;
            stand = hips.position.y - transform.position.y;
            for (int k = 0; k < 2; k++)
            {
                string q = k == 0 ? "L " : "R "; float s = k == 0 ? -1f : 1f;
                Vector3 way = (arms[k].tip.position - arms[k].end.position).normalized;
                Vector3 axis = Vector3.ProjectOnPlane(little[k].position - index[k].position, way).normalized, palm = Vector3.Cross(axis, way) * s;      // out of the palm
                for (int f = 1; f <= 4; f++)
                {
                    Transform a = Bone(q + "Finger" + f), b = Bone(q + "Finger" + f + "1"), c = Bone(q + "Finger" + f + "2");
                    if (a == null || b == null || c == null) continue;
                    CityCarry.Aim(a, b.position, CityCarry.Curl(way, palm, 38f));
                    CityCarry.Aim(b, c.position, CityCarry.Curl(way, palm, 98f));
                    CityCarry.Aim(c, CityCarry.Tip(c), CityCarry.Curl(way, palm, 140f));
                    list.Add(a); list.Add(b); list.Add(c);
                }
            }
            joints = list.ToArray();
            rest = new Quaternion[joints.Length];
            for (int i = 0; i < joints.Length; i++) rest[i] = joints[i].localRotation;
            return true;
        }

        /// <summary>For the stills: gliding, or at some point of a push.</summary>
        public void Place(float at = 0.68f) { phase = at; down = 0f; Board(1f); Pose(at, 0f); }

        void LateUpdate()
        {
            if (!Ready) return;
            float dt = Time.deltaTime;
            Vector3 me = transform.position, f = CityLife.Flat(transform.forward);
            if (fresh) { was = me; speed = 0f; down = 1f; }
            if (dt <= 0f) return;
            // It jumps when the child is set down somewhere else: that is no push.
            float went = Mathf.Clamp(Vector3.Dot(CityLife.Flat(me - was), f.normalized), 0f, 0.3f);
            was = me;
            speed = Mathf.Lerp(speed, went / dt, 1f - Mathf.Exp(-8f * dt));
            bool stands = speed < 0.25f;
            down = Mathf.MoveTowards(down, stands ? 1f : 0f, dt * 3f);
            // Setting off, the foot that is down pushes first.
            if (down >= 1f) phase = 0.08f;
            else phase = Mathf.Repeat(phase + went / Cycle, 1f);
            var eye = Camera.main;
            bool far = eye != null && (eye.transform.position - me).sqrMagnitude > 2500f;
            Board(fresh ? 1f : 1f - Mathf.Exp(-14f * dt));
            fresh = false;
            // Past 50 m the legs are a few pixels: every third frame there.
            if (far && (Time.frameCount + GetInstanceID()) % 3 != 0) return;
            Pose(phase, Mathf.SmoothStep(0f, 1f, down));
        }

        /// <summary>Stands the scooter on the ground under its two wheels.</summary>
        void Board(float ease)
        {
            if (walker == null) walker = GetComponent<CityWalker>();
            Vector3 f = CityLife.Flat(transform.forward), me = transform.position;
            f = f.sqrMagnitude < 1e-4f ? Vector3.forward : f.normalized;
            Vector3 a = me + f * FrontAxle, b = me + f * RearAxle;
            bool known = walker != null && walker.life != null;
            a.y = frontY = Mathf.Lerp(frontY, known ? walker.GroundAt(a) : me.y, ease);
            b.y = rearY = Mathf.Lerp(rearY, known ? walker.GroundAt(b) : me.y, ease);
            board.SetPositionAndRotation(Vector3.Lerp(b, a, -RearAxle / (FrontAxle - RearAxle)), Quaternion.LookRotation(a - b, Vector3.up));
        }

        void Pose(float at, float foot)
        {
            if (!Ready) return;
            for (int i = 0; i < joints.Length; i++) joints[i].localRotation = rest[i];
            Vector3 f = board.forward, r = board.right, up = board.up;
            int n = 1;
            while (n < When.Length - 1 && at > When[n]) n++;
            float t = Mathf.Clamp01((at - When[n - 1]) / (When[n] - When[n - 1]));
            if (n > 1) t = Mathf.SmoothStep(0f, 1f, t);                                 // steady while it is on the ground
            Vector3 ankle = Vector3.Lerp(Vector3.Lerp(Ankle[n - 1], Ankle[n], t), new Vector3(0.16f, 0.08f, 0.02f), foot);
            float toe = Mathf.Lerp(Mathf.Lerp(Toe[n - 1], Toe[n], t), 0f, foot);
            float push = Mathf.Max(0f, 1f - Mathf.Min(Mathf.Abs(at - 0.14f), Mathf.Abs(at - 1.14f)) / 0.2f) * (1f - foot), lean = 10f + 12f * push;
            void Tip(Transform b, float degrees) => b.rotation = Quaternion.AngleAxis(degrees, r) * b.rotation;
            Tip(hips, lean * 0.5f); Tip(spine[0], lean * 0.3f); Tip(spine[1], lean * 0.25f); Tip(neck, -lean * 0.4f); Tip(head, -lean * 0.45f);
            hips.position = board.TransformPoint(new Vector3(-0.012f + 0.02f * foot, 0f, -0.05f + 0.03f * push)) + up * (stand + Deck - 0.055f - 0.045f * push - 0.03f * foot);
            Leg(legs[0], board.TransformPoint(new Vector3(-0.012f, Deck + 0.078f, 0.045f)), 0f, -1f);
            Leg(legs[1], board.TransformPoint(ankle), toe, 1f);
            for (int k = 0; k < 2; k++)
            {
                float s = k == 0 ? -1f : 1f;
                Vector3 hand = (f * 0.93f - r * (s * 0.17f) - up * 0.10f).normalized, grip = board.TransformPoint(new Vector3(s * Grip.x, Grip.y, Grip.z));
                CityCyclist.Reach(arms[k].upper, arms[k].lower, arms[k].end, grip - hand * 0.066f + up * 0.036f, r * (s * 0.6f) - up - f * 0.2f);
                Vector3 reach = arms[k].tip.position - arms[k].end.position, across = little[k].position - index[k].position;
                arms[k].end.rotation = Quaternion.LookRotation(hand * 0.95f - up * 0.25f, r * s) * Quaternion.Inverse(Quaternion.LookRotation(reach, across)) * arms[k].end.rotation;
            }

            void Leg(CityCyclist.Limb m, Vector3 to, float degrees, float s)
            {
                CityCyclist.Reach(m.upper, m.lower, m.end, to, f + r * (s * 0.08f) + up * 0.15f);
                float a = degrees * Mathf.Deg2Rad;
                Vector3 sole = f * Mathf.Cos(a) - up * Mathf.Sin(a), over = up * Mathf.Cos(a) + f * Mathf.Sin(a);
                CityCarry.Aim(m.end, m.tip.position, sole * 0.9f - over * 0.67f);
            }
        }
    }
}
