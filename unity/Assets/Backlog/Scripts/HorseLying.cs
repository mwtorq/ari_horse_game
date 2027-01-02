using System.Collections.Generic;
using Breeds;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// A horse lies down on its chest and one hip with its legs folded beside it, and gets up again (B1514: the mare at the birth,
    /// and the newborn before it finds its feet). The model has no clip for this, so the leg bones of the Paint body
    /// are turned toward a folded pose after the animation each frame, and the body is let down as the legs give way:
    /// it never sinks past its lowest leg bone, so the hooves stay on the straw the whole way down and up. The tail
    /// is laid out along the ground. Tried out on the model in Blender first. Also lowers the head a little for
    /// nursing (Head). A rig without these bones is left alone.
    /// </summary>
    [DefaultExecutionOrder(98)]     // after RanchHorseRest (95), before RanchHoofIK (100), which notes the final pose
    public class HorseLying : MonoBehaviour
    {
        class Part
        {
            public Transform t;
            Quaternion wrote, start;
            Vector3 wrotePos, startPos;
            bool has;
            /// <summary>Takes last frame's edit off a bone the Animator did not write this frame (edits must never stack).</summary>
            public void Begin()
            {
                if (has && t.localRotation.Equals(wrote) && t.localPosition == wrotePos) { t.localRotation = start; t.localPosition = startPos; }
                start = t.localRotation;
                startPos = t.localPosition;
            }
            public void End() { wrote = t.localRotation; wrotePos = t.localPosition; has = true; }
        }

        /// <summary>Where a leg bone points when the horse lies: on the side it leans its weight on, and on the side its
        /// legs come out. rest: how high over the straw its far end comes to lie (m, on a horse 1.04 m to the elbow).</summary>
        class Fold { public Part bone; public Transform next; public Vector3 under, over; public float rest, side; public Vector3 front, face; }

        /// <summary>A horse lies on one hip, leaned over this many degrees, with its legs out to the other side.</summary>
        const float Lean = 10f;

        /// <summary>The side its legs come out on: toward open floor, in the world (zero: to its left).</summary>
        public Vector3 open;

        /// <summary>0 on its feet, 1 lying down. Moves there over the seconds given.</summary>
        public float Want { get; private set; }
        public float Now { get; private set; }
        /// <summary>Degrees the neck reaches down (nursing).</summary>
        public float head;
        float rate = 1f, headNow;

        readonly List<Part> parts = new List<Part>();
        readonly List<Fold> folds = new List<Fold>();
        readonly List<Transform> low = new List<Transform>();
        readonly List<(Part bone, Transform next)> tail = new List<(Part, Transform)>();
        Part root, neck;
        Transform elbowL, elbowR;
        RanchHorse horse;
        bool found, clean = true;
        readonly Transform[][] legs = new Transform[4][];
        StrawNest nest;             // the straw pushed up around it in a bedded stall (B1984)
        Vector3 nestAt;
        bool nestTried;
        float nestUp, build = 1f;

        public void Set(float want, float seconds)
        {
            Want = Mathf.Clamp01(want);
            rate = seconds <= 0f ? 1000f : 1f / seconds;
            if (seconds <= 0f) Now = Want;
        }

        public static HorseLying On(RanchHorse h)
        {
            var l = h.GetComponent<HorseLying>();
            return l != null ? l : h.gameObject.AddComponent<HorseLying>();
        }

        void Find()
        {
            found = true;
            horse = GetComponent<RanchHorse>();
            var animator = GetComponentInChildren<Animator>(true);
            if (animator == null) return;
            var all = animator.GetComponentsInChildren<Transform>(true);
            Transform Bone(string starts)
            {
                foreach (var t in all)
                    if (t.name.StartsWith(starts, System.StringComparison.OrdinalIgnoreCase) && t.name.IndexOf("end", System.StringComparison.OrdinalIgnoreCase) < 0) return t;
                return null;
            }
            Part Add(Transform t) { var p = new Part { t = t }; parts.Add(p); return p; }
            var r = Bone("BN_Root");
            elbowL = Bone("BN_L_UpperArm");
            elbowR = Bone("BN_R_UpperArm");
            if (r == null || elbowL == null || elbowR == null) return;
            var chain = new List<Fold>();
            foreach (string s in new[] { "L", "R" })
            {
                // Each bone, the next one down, and where it points when the horse lies: outward, up, ahead, with the lower
                // front leg folded back beside the forearm and the hoof at the elbow. Then how high its far end lies: every joint
                // rests in the straw on any breed (B1984, build 3765: the legs on the open side hung 8 cm over it).
                // The open knee and hock keep some 45 degrees: shut tighter, the skin inside them folded into loose flaps.
                var legs = new (string bone, string next, Vector3 under, Vector3 over, float rest)[]
                {
                    ("UpperArm", "Forearm", new Vector3(0.12f, 0.03f, 1f), new Vector3(0.28f, 0.12f, 1f), 0.05f),
                    ("Forearm", "Hand", new Vector3(0.18f, -0.12f, -1f), new Vector3(0.72f, -0.07f, -1f), 0.045f),
                    ("Hand", "Toe", new Vector3(0.10f, -0.15f, -1f), new Vector3(0.10f, -0.08f, -1f), 0.035f),
                    ("Thing", "Calf", new Vector3(0.10f, -0.55f, 0.8f), new Vector3(0.50f, -0.55f, 0.8f), -1f),
                    ("Calf", "HorseLink", new Vector3(0f, -0.10f, -1f), new Vector3(0.70f, -0.22f, -1f), 0.07f),
                    ("HorseLink", "Foot", new Vector3(0.05f, -0.05f, 1f), new Vector3(0.24f, -0.05f, 1f), 0.04f),
                    ("Foot", "Toe_2", new Vector3(0f, -0.1f, 1f), new Vector3(0f, -0.1f, 1f), 0.02f),
                };
                foreach (var l in legs)
                {
                    Transform b = Bone("BN_" + s + "_" + l.bone), n = l.next == "Toe" ? null : Bone("BN_" + s + "_" + l.next);
                    if (l.next == "Toe" && b != null) foreach (Transform c in b) if (c.name.Contains("Toe")) n = c;
                    if (b == null || n == null) return;
                    chain.Add(new Fold { bone = Add(b), next = n, under = l.under, over = l.over, rest = l.rest, front = Front(l.bone) });
                }
            }
            foreach (var t in all)
                foreach (string k in new[] { "Hand", "Toe", "Foot", "HorseLink", "Forearm", "Calf" })
                    if (t.name.Contains(k)) { low.Add(t); break; }
            for (int i = 0; i < 5; i++)
            {
                var t = Bone("BN_Tail_0" + i);
                if (t == null || t.childCount == 0) continue;
                tail.Add((Add(t), t.GetChild(0)));
            }
            var nk = Bone("BN_Neck_00");
            if (nk != null) neck = Add(nk);
            root = Add(r);
            folds.AddRange(chain);
            for (int side = 0; side < 2; side++)
            {
                legs[side] = new Transform[3];
                legs[2 + side] = new Transform[4];
                for (int i = 0; i < 7; i++) legs[i < 3 ? side : 2 + side][i < 3 ? i : i - 3] = chain[side * 7 + i].bone.t;
            }
        }

        /// <summary>Which way the front of a leg bone faces as the horse lies: outward, up, ahead; zero leaves it alone. The shortest
        /// turn to where a bone points can also swing it round sideways, and that left the front legs belly-up, with the
        /// pasterns and hooves curling off the straw (B1984, build 3769).</summary>
        static Vector3 Front(string bone) =>
            bone == "Forearm" || bone == "Hand" ? Vector3.down : bone == "Foot" ? new Vector3(-1f, -0.1f, 0f) : Vector3.zero;

        void LateUpdate()
        {
            if (!found) Find();
            if (root == null || horse == null) { Now = Want; return; }
            float dt = Time.deltaTime;
            if (dt <= 0f) return;            // paused: the animation is not re-posing the bones
            Now = Mathf.MoveTowards(Now, Want, rate * dt);
            headNow = Mathf.MoveTowards(headNow, head, 40f * dt);
            horse.lying = Now;
            bool atOnce = rate > 100f;
            if (Now <= 0f && headNow == 0f && clean) return;
            Pose();
            Settle(atOnce ? 1f : dt / 1.5f);
            clean = Now <= 0f && headNow == 0f;
        }

        /// <summary>The straw rises around it once it is down, and sinks back as it gets up.</summary>
        void Settle(float step)
        {
            if (nest != null && (Now <= 0f || (transform.position - nestAt).sqrMagnitude > 0.04f)) NoNest();
            if (Now <= 0f) nestTried = false;
            if (Now >= 1f && nest == null && !nestTried)
            {
                nestTried = true;
                nestAt = transform.position;
                nest = StrawNest.Make(legs, build);
                nest?.Raise(0f);
            }
            if (nest == null) return;
            nestUp = Mathf.MoveTowards(nestUp, Now * Now, step);
            nest.Raise(nestUp);
        }

        void NoNest()
        {
            nest?.Clear();
            nest = null;
            nestTried = false;
            nestUp = 0f;
        }

        void OnDisable() => NoNest();

        void Pose()
        {
            foreach (var p in parts) p.Begin();
            if (Now > 0f) Lie(Mathf.SmoothStep(0f, 1f, Now));
            if (neck != null && headNow != 0f) neck.t.rotation = Quaternion.AngleAxis(headNow, transform.right) * neck.t.rotation;
            foreach (var p in parts) p.End();
        }

        float Lowest()
        {
            float y = float.MaxValue;
            foreach (var t in low) y = Mathf.Min(y, t.position.y);
            return y;
        }

        void Lie(float w)
        {
            Vector3 ahead = transform.forward, right = transform.right;
            float ground = Lowest();                                    // the hooves as the horse stands
            float elbow = (elbowL.position.y + elbowR.position.y) * 0.5f - ground;
            float outSide = open.sqrMagnitude > 1e-4f && Vector3.Dot(open, right) > 0f ? 1f : -1f;
            // How high the elbow stays over the floor, as a share of its height: 0.065 on the plain body, more on a deep
            // barrel, less on long legs. Chosen so the belly lies in the straw on every breed (B1984: at 0.13 and 0.3 the
            // breastbone alone carried the horse and the belly stayed clear of the straw).
            float gap = 0.065f;
            var hb = GetComponent<HorseBreed>();
            var cat = hb != null ? BreedCatalog.Find(hb.breed) : null;
            if (cat != null) gap = (0.065f + 0.22f * (cat.deep - 1f)) / Mathf.Max(0.5f, cat.legLength);
            var young = GetComponent<FoalBuild>();
            build = elbow / 1.04f / (young != null ? young.Legs : 1f);
            if (young != null) gap = (gap + young.LegRoom) / young.Legs;
            float straw = transform.position.y + elbow * (1f - gap);        // where the floor is for the body before it comes down
            foreach (var f in folds)
            {
                f.side = Vector3.Dot(f.bone.t.position - transform.position, right) < 0f ? -1f : 1f;
                f.face = Quaternion.Inverse(f.bone.t.rotation) * ahead;
            }
            root.t.rotation = Quaternion.AngleAxis(-outSide * Lean * w, ahead) * root.t.rotation;
            foreach (var f in folds)
            {
                Vector3 at = f.next.position - f.bone.t.position;
                if (at.sqrMagnitude < 1e-8f) continue;
                float side = f.side;        // as it stood: the lean has moved the whole horse over by now
                Vector3 way = side == outSide ? f.over : f.under;
                Vector3 to = (right * (side * way.x) + Vector3.up * way.y + ahead * way.z).normalized;
                if (f.rest >= 0f)
                {
                    float dy = Mathf.Clamp((straw + f.rest * build - f.bone.t.position.y) / at.magnitude, -0.95f, 0.95f);
                    to = new Vector3(to.x, 0f, to.z).normalized * Mathf.Sqrt(1f - dy * dy) + Vector3.up * dy;
                }
                Quaternion turn = Quaternion.FromToRotation(at.normalized, to);
                if (f.front != Vector3.zero)
                {
                    // The leg it lies on turns the same way round as the open one, so "outward" is toward the open side for both.
                    Vector3 want = right * (outSide * f.front.x) + Vector3.up * f.front.y + ahead * f.front.z;
                    Vector3 now = Vector3.ProjectOnPlane(turn * (f.bone.t.rotation * f.face), to);
                    turn = Quaternion.AngleAxis(Vector3.SignedAngle(now, Vector3.ProjectOnPlane(want, to), to), to) * turn;
                }
                f.bone.t.rotation = Quaternion.Slerp(Quaternion.identity, turn, w) * f.bone.t.rotation;
            }
            float down = -elbow * (1f - gap) * w * w * (3f - 2f * w);
            root.t.position += Vector3.up * Mathf.Max(down, ground - Lowest());
            // The tail, laid along the ground where it would hang into it.
            float size = elbow / 1.04f, floor = transform.position.y + 0.03f * size;
            foreach (var (bone, next) in tail)
            {
                Vector3 p = bone.t.position, v = next.position - p;
                float len = v.magnitude;
                if (len < 1e-4f || next.position.y >= floor) continue;
                Vector3 flat = new Vector3(v.x, 0f, v.z) - ahead * (0.3f * len);
                if (flat.sqrMagnitude < 1e-8f) flat = -ahead;
                float dy = Mathf.Clamp((floor - p.y) / len, -1f, 1f);
                Vector3 to = flat.normalized * Mathf.Sqrt(1f - dy * dy) + Vector3.up * dy;
                bone.t.rotation = Quaternion.FromToRotation(v / len, to) * bone.t.rotation;
            }
        }

        /// <summary>For the build's stills, which run no frames: poses the horse lying by this much, with its head
        /// lowered by so many degrees, on the pose its clip has just been sampled to.</summary>
        public void PoseForStill(float lying, float headDown)
        {
            if (!found) Find();
            if (root == null) { Debug.LogWarning("[Backlog] lying pose: bones not found on " + name); return; }
            Now = Want = lying;
            if (horse != null) horse.lying = lying;
            headNow = head = headDown;
            Pose();
            if (lying >= 1f) StrawNest.Make(legs, build)?.KeepWith(transform);
        }
    }
}
