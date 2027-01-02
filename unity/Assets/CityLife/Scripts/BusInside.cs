using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// The inside of the city bus while you ride in it (B1672, user, Dec 26, 2026: "when riding city bus, if you look
    /// around in the bus, it looks flat - no seats, no people, not like a bus"): rows of seats, poles, straps, lights,
    /// cards over the windows, a driver at the wheel and other riders. There is one, moved into whichever bus you are on;
    /// the bus's own shell, which has painted-on windows, is then only drawn as a shadow on the street.
    /// The room is a model with its light baked in (unity/Tools/city/build_bus_inside.py); people are posed on their
    /// seats here, over a calm standing idle, so they breathe and look about.
    /// </summary>
    [DefaultExecutionOrder(50)]           // after RelaxedPose, which loosens the fingers
    public class BusInside : MonoBehaviour
    {
        public enum Pose { Sit, Drive, Stand }

        [System.Serializable]
        public class Person
        {
            public Animator body;
            public Pose pose;
            [Tooltip("Sit and Drive: the middle of the seat's top. Stand: the floor underfoot.")]
            public Vector3 at;
            [Tooltip("Stand: the strap in the right hand.")]
            public Vector3 hold;
            [Tooltip("Which way they face and look, in degrees from the nose of the bus.")]
            public float yaw, look;
        }

        public const float Floor = 0.88f;

        public Person[] people = new Person[0];
        public MeshRenderer room, cards;
        public Light[] lamps = new Light[0];

        CityCar bus;
        Transform home;
        float litAt;
        MaterialPropertyBlock block;
        static readonly int BaseColor = Shader.PropertyToID("_BaseColor");

        /// <summary>Puts the inside into this bus.</summary>
        public void Show(CityCar b)
        {
            if (bus == b && gameObject.activeSelf) return;
            Hide();
            if (b == null) return;
            bus = b;
            if (home == null) home = transform.parent;
            transform.SetParent(b.transform, false);
            transform.localPosition = Vector3.zero;
            transform.localRotation = Quaternion.identity;
            if (b.body != null) b.body.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.ShadowsOnly;
            // The oldest iPads carry fewer riders, as the streets do.
            bool low = SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200;
            for (int i = 0; i < people.Length; i++)
                if (people[i].body != null) people[i].body.gameObject.SetActive(!low || i < 7);
            // B804: the room and its riders hold no meshes until the bus is boarded (Ranch.RanchMemoryBuild.StreamShown).
            var held = GetComponent<Ranch.RanchPlaceStream>();
            if (held != null) held.LoadNow();
            gameObject.SetActive(true);
            litAt = 0f;
        }

        public void Hide()
        {
            if (bus != null && bus.body != null) bus.body.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.On;
            bus = null;
            if (home != null && transform.parent != home) transform.SetParent(home, false);
            gameObject.SetActive(false);
            var held = GetComponent<Ranch.RanchPlaceStream>();
            if (held != null && held.Loaded) { held.Release(); Ranch.RanchMemory.LetGo(); }
        }

        void LateUpdate()
        {
            if (bus == null) return;
            if (Time.time >= litAt)
            {
                litAt = Time.time + 1f;
                Light(Ranch.RanchClock.Instance != null ? Ranch.RanchClock.Instance.hour : 12f);
            }
            PosePeople(Time.time);
        }

        /// <summary>Daylight and the ceiling lights by day, the ceiling lights alone by night.</summary>
        public void Light(float hour)
        {
            float day = Mathf.Min(Mathf.InverseLerp(5.5f, 7.5f, hour), 1f - Mathf.InverseLerp(17.5f, 19.5f, hour));
            if (block == null) block = new MaterialPropertyBlock();
            block.SetColor(BaseColor, Color.Lerp(new Color(0.74f, 0.68f, 0.58f), Color.white, day));
            if (room != null) room.SetPropertyBlock(block);
            block.SetColor(BaseColor, Color.Lerp(new Color(0.72f, 0.67f, 0.58f), new Color(0.86f, 0.86f, 0.86f), day));
            if (cards != null) cards.SetPropertyBlock(block);
            foreach (var l in lamps) if (l != null) l.intensity = Mathf.Lerp(1.5f, 1.9f, day);
        }

        public void PosePeople(float t)
        {
            for (int i = 0; i < people.Length; i++)
                if (people[i].body != null && people[i].body.gameObject.activeInHierarchy) PosePerson(people[i], t + i * 7.3f);
        }

        void PosePerson(Person p, float t)
        {
            var a = p.body;
            Transform tr = a.transform, me = transform;
            Quaternion facing = me.rotation * Quaternion.Euler(0f, p.yaw, 0f);
            Vector3 f = facing * Vector3.forward, r = facing * Vector3.right, up = me.up;
            tr.rotation = facing;
            Vector3 at = me.TransformPoint(p.at);
            if (p.pose == Pose.Stand)
            {
                tr.position = at;
                Arm(a, false, me.TransformPoint(p.hold) - up * 0.082f + r * 0.02f, r * 0.7f - up, up, f);
                Grip(a, false, 45f, 125f, 185f);
            }
            else
            {
                float s = tr.lossyScale.y;
                var hips = a.GetBoneTransform(HumanBodyBones.Hips);
                Transform thigh = a.GetBoneTransform(HumanBodyBones.LeftUpperLeg), shin = a.GetBoneTransform(HumanBodyBones.LeftLowerLeg), foot = a.GetBoneTransform(HumanBodyBones.LeftFoot);
                if (hips == null || thigh == null || shin == null || foot == null) return;
                // The hip joints a hand's width over the seat and in front of its back.
                Vector3 joint = (thigh.position + a.GetBoneTransform(HumanBodyBones.RightUpperLeg).position) * 0.5f;
                Vector3 hip = at + up * (0.095f * s) - f * 0.055f;
                tr.position += hip - joint;
                Bend(a, HumanBodyBones.Spine, r, p.pose == Pose.Drive ? 2f : -5f);
                float thighLong = Vector3.Distance(thigh.position, shin.position), shinLong = Vector3.Distance(shin.position, foot.position);
                float floor = Floor + (p.pose == Pose.Drive ? 0.02f : 0f), ankle = 0.095f * s;
                for (int k = 0; k < 2; k++)
                {
                    bool left = k == 0;
                    float sd = left ? -1f : 1f, ahead = thighLong * 0.99f + (p.pose == Pose.Drive ? 0.14f : 0.02f + (left ? 0.05f : 0f));
                    Vector3 to = hip + f * ahead + r * (sd * 0.115f * s);
                    float drop = Mathf.Min(Vector3.Dot(to - me.position, up) - floor - ankle, shinLong * 0.995f);      // a child's feet hang
                    CityPlay.IK(a.GetBoneTransform(left ? HumanBodyBones.LeftUpperLeg : HumanBodyBones.RightUpperLeg),
                                a.GetBoneTransform(left ? HumanBodyBones.LeftLowerLeg : HumanBodyBones.RightLowerLeg),
                                a.GetBoneTransform(left ? HumanBodyBones.LeftFoot : HumanBodyBones.RightFoot), to - up * drop, f + up * 0.6f + r * (sd * 0.05f));
                    if (p.pose == Pose.Drive)
                        Arm(a, left, me.TransformPoint(new Vector3(-0.66f + sd * 0.2f, 1.70f, 5.12f)), -up + r * (sd * 0.55f), f * 0.8f + up * 0.5f, r * sd);
                    if (p.pose == Pose.Drive) Grip(a, left, 40f, 105f, 150f);
                    else
                    {
                        // Hands in the lap for some, on the thighs for the others.
                        float lap = p.look > 0f ? 0.045f : 0.12f;
                        Arm(a, left, hip + f * (thighLong * (p.look > 0f ? 0.48f : 0.62f)) + r * (sd * lap * s) + up * (0.105f * s), -up * 0.4f - f + r * (sd * 0.5f), f + up * 0.05f - r * (sd * (p.look > 0f ? 0.5f : 0.1f)), r * sd);
                    }
                }
            }
            var head = a.GetBoneTransform(HumanBodyBones.Head);
            if (head != null) head.rotation = Quaternion.AngleAxis(p.look + 9f * Mathf.Sin(t * 0.31f) * Mathf.Sin(t * 0.13f + 1f), up) * head.rotation;
        }

        static void Bend(Animator a, HumanBodyBones bone, Vector3 axis, float degrees)
        {
            var b = a.GetBoneTransform(bone);
            if (b != null) b.rotation = Quaternion.AngleAxis(degrees, axis) * b.rotation;
        }

        /// <summary>The wrist to a spot, the hand along fingers with its little finger's side toward little.</summary>
        internal static void Arm(Animator a, bool left, Vector3 wrist, Vector3 elbow, Vector3 fingers, Vector3 little)
        {
            var hand = a.GetBoneTransform(left ? HumanBodyBones.LeftHand : HumanBodyBones.RightHand);
            CityPlay.IK(a.GetBoneTransform(left ? HumanBodyBones.LeftUpperArm : HumanBodyBones.RightUpperArm),
                        a.GetBoneTransform(left ? HumanBodyBones.LeftLowerArm : HumanBodyBones.RightLowerArm), hand, wrist, elbow);
            var mid = a.GetBoneTransform(left ? HumanBodyBones.LeftMiddleProximal : HumanBodyBones.RightMiddleProximal);
            var first = a.GetBoneTransform(left ? HumanBodyBones.LeftIndexProximal : HumanBodyBones.RightIndexProximal);
            var last = a.GetBoneTransform(left ? HumanBodyBones.LeftLittleProximal : HumanBodyBones.RightLittleProximal);
            if (hand == null || mid == null || first == null || last == null) return;
            hand.rotation = Quaternion.LookRotation(fingers, little) * Quaternion.Inverse(Quaternion.LookRotation(mid.position - hand.position, last.position - first.position)) * hand.rotation;
        }

        /// <summary>Closes the fingers toward the palm: the bend of each joint from the line of the hand, in degrees.</summary>
        internal static void Grip(Animator a, bool left, float a0, float a1, float a2)
        {
            int first = (int)(left ? HumanBodyBones.LeftIndexProximal : HumanBodyBones.RightIndexProximal);
            Transform Bone(int finger, int joint) => a.GetBoneTransform((HumanBodyBones)(first + finger * 3 + joint));
            Transform hand = a.GetBoneTransform(left ? HumanBodyBones.LeftHand : HumanBodyBones.RightHand), index = Bone(0, 0), middle = Bone(1, 0), little = Bone(3, 0);
            if (hand == null || index == null || middle == null || little == null) return;
            Vector3 d = (middle.position - hand.position).normalized;
            Vector3 palm = Vector3.Cross(Vector3.ProjectOnPlane(little.position - index.position, d).normalized, d) * (left ? -1f : 1f);
            for (int finger = 0; finger < 4; finger++)
                for (int j = 0; j < 3; j++)
                {
                    var b = Bone(finger, j);
                    var next = j < 2 ? Bone(finger, j + 1) : null;
                    if (b == null || (j < 2 && next == null)) continue;
                    Vector3 end = j < 2 ? next.position : CityCarry.Tip(b);   // the fingertips close too (B2315)
                    float bend = (j == 0 ? a0 : j == 1 ? a1 : a2) * Mathf.Deg2Rad;
                    b.rotation = Quaternion.FromToRotation(end - b.position, d * Mathf.Cos(bend) + palm * Mathf.Sin(bend)) * b.rotation;
                }
        }
    }
}
