using System.Collections.Generic;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The raised, springy leg action of passage and piaffe (backlog B315; user, Dec 20: "dressage button SHOULD look
    /// like a horse passage"). The horse still plays its trot clip (slowed by Dressage). After the Animator has posed
    /// it, each leg that is in the air is shaped like a passage step: in front the forearm swings forward and up
    /// toward level and the cannon below it hangs straight down; behind, the thigh swings forward (the hock comes up
    /// under the horse) and the hind cannon hangs down. Planted legs are left alone, so the hooves do not slide or
    /// sink. Both horse rigs: on the paint rig the forearm bone is "UpperArm" and the fore cannon "Forearm"; on the
    /// Akhal-Teke rig they are "radius" and "metacarpus" (checked by bone positions in Blender, Dec 20).
    /// Dressage sets <see cref="target"/>; the lift fades in and out.
    /// </summary>
    [DefaultExecutionOrder(-80)]        // after HorseBreed (-100) and FoalBuild (-90), before the rider reads the bones
    public class PassageLift : MonoBehaviour
    {
        /// <summary>0 = normal gaits, 1 = full passage lift.</summary>
        [System.NonSerialized] public float target;
        float w;

        // Degrees the upper segment swings forward at full lift, and how far the lower one turns toward hanging down.
        const float ForeSwing = 46f, ForeHang = 0.92f, HindSwing = 27f, HindHang = 0.85f, HangForward = 0.1f;
        // Collection (the 85% realism pass, Dec 30, 2026): in passage the horse carries itself, the neck raised and
        // arched from the withers and the face close to the vertical, not stretched out as in a working trot.
        const float NeckRaise = 18f, HeadTuck = 26f;
        readonly List<Transform> neck = new List<Transform>();
        Transform head;
        // A hoof counts as in the air from this far above its lowest point, fully at Lift0 + Lift1 (horse units).
        const float Lift0 = 0.04f, Lift1 = 0.10f;

        class Leg
        {
            public bool fore;
            public Transform hoof, upper, lower, lowerEnd;
            public float low = float.MaxValue, swing;
        }
        Leg[] legs;
        bool seeded;

        static readonly string[] ForeTop = { "UpperArm", "humerus" }, HindTop = { "Thing", "femur" };
        static readonly string[] ForeUpper = { "UpperArm", "radius" }, ForeLower = { "orearm", "metacarpus" };
        static readonly string[] HindUpper = { "Thing", "femur" }, HindLower = { "HorseLink", "metatarsus" };

        void Awake() { Build(); }

        void Build()
        {
            var list = new List<Leg>();
            foreach (var t in GetComponentsInChildren<Transform>(true))
            {
                bool fore = Has(t.name, ForeTop), hind = Has(t.name, HindTop);
                if (!fore && !hind) continue;
                if (t.parent != null && (Has(t.parent.name, ForeTop) || Has(t.parent.name, HindTop))) continue;
                Transform hoof = t; int depth = 0;
                Transform upper = null, lower = null;
                foreach (var b in t.GetComponentsInChildren<Transform>(true))
                {
                    int d = Depth(b, t);
                    if (d > depth) { depth = d; hoof = b; }
                    if (b.name.IndexOf("helper", System.StringComparison.OrdinalIgnoreCase) >= 0) continue;
                    if (upper == null && Has(b.name, fore ? ForeUpper : HindUpper)) upper = b;
                    if (lower == null && Has(b.name, fore ? ForeLower : HindLower)) lower = b;
                }
                if (upper == null || lower == null || lower.childCount == 0) continue;
                list.Add(new Leg { fore = fore, hoof = hoof, upper = upper, lower = lower, lowerEnd = lower.GetChild(0) });
            }
            legs = list.ToArray();
            // The head and the neck bones above the withers, withers first.
            neck.Clear(); head = null;
            foreach (var t in GetComponentsInChildren<Transform>(true))
            {
                if (t.parent == null || t.name.IndexOf("head", System.StringComparison.OrdinalIgnoreCase) < 0 ||
                    t.parent.name.IndexOf("neck", System.StringComparison.OrdinalIgnoreCase) < 0) continue;
                head = t;
                for (var n = t.parent; n != null && n.name.IndexOf("neck", System.StringComparison.OrdinalIgnoreCase) >= 0; n = n.parent) neck.Insert(0, n);
                break;
            }
        }

        static bool Has(string n, string[] keys)
        {
            foreach (var k in keys) if (n.IndexOf(k, System.StringComparison.OrdinalIgnoreCase) >= 0) return true;
            return false;
        }

        static int Depth(Transform b, Transform top)
        {
            int d = 0;
            for (var p = b; p != null && p != top; p = p.parent) d++;
            return d;
        }

        float HoofY(Leg leg) => transform.InverseTransformPoint(leg.hoof.position).y;

        void LateUpdate()
        {
            float dt = Time.deltaTime;
            w = Mathf.MoveTowards(w, Mathf.Clamp01(target), dt * 1.6f);
            if (legs == null || legs.Length == 0) return;
            if (w <= 0f && target <= 0f) { seeded = false; return; }
            foreach (var leg in legs)
            {
                if (leg.hoof == null) continue;
                float y = HoofY(leg);
                leg.low = !seeded || y < leg.low ? y : leg.low + dt * 0.04f;
                float want = Mathf.Clamp01((y - leg.low - Lift0) / Lift1);
                leg.swing = Mathf.Lerp(leg.swing, want, seeded ? 1f - Mathf.Exp(-dt * 18f) : want);
            }
            seeded = true;
            Apply(w);
        }

        /// <summary>Shapes every leg in the air like a passage step, by <paramref name="weight"/> (0 to 1).</summary>
        void Apply(float weight)
        {
            Vector3 up = Vector3.up, fwd = transform.forward;
            fwd = (fwd - up * Vector3.Dot(fwd, up)).normalized;
            Vector3 axis = Vector3.Cross(up, fwd);
            // The sign that swings a hanging bone's lower end forward.
            float sign = Vector3.Dot(Quaternion.AngleAxis(30f, axis) * Vector3.down, fwd) > 0f ? 1f : -1f;
            Vector3 hang = (Vector3.down + fwd * HangForward).normalized;
            Collect(weight, axis, sign);
            foreach (var leg in legs)
            {
                float s = weight * leg.swing;
                if (s <= 0.001f || leg.upper == null || leg.lower == null) continue;
                float swingDeg = leg.fore ? ForeSwing : HindSwing, hangK = leg.fore ? ForeHang : HindHang;
                leg.upper.rotation = Quaternion.AngleAxis(sign * swingDeg * s, axis) * leg.upper.rotation;
                Vector3 v = leg.lowerEnd.position - leg.lower.position;
                if (v.sqrMagnitude < 1e-8f) continue;
                var turn = Quaternion.FromToRotation(v.normalized, hang);
                leg.lower.rotation = Quaternion.Slerp(Quaternion.identity, turn, s * hangK) * leg.lower.rotation;
            }
        }

        /// <summary>Raises and arches the neck and brings the nose in, by <paramref name="weight"/>. The same sign
        /// that swings a hanging leg forward lifts a bone that points forward, so the neck comes up and back; the head
        /// then turns the other way, toward the vertical.</summary>
        void Collect(float weight, Vector3 axis, float sign)
        {
            if (weight <= 0.001f || head == null || neck.Count == 0) return;
            float each = NeckRaise * weight / neck.Count;
            // More of the lift low on the neck (from the withers), so the poll ends up the highest point.
            for (int i = 0; i < neck.Count; i++)
            {
                float k = neck.Count > 1 ? Mathf.Lerp(1.5f, 0.5f, i / (float)(neck.Count - 1)) : 1f;
                neck[i].rotation = Quaternion.AngleAxis(sign * each * k, axis) * neck[i].rotation;
            }
            head.rotation = Quaternion.AngleAxis(-sign * (HeadTuck + NeckRaise) * weight, axis) * head.rotation;
        }

        // ------------------------------------------------------------------ for the editor stills

        /// <summary>Editor stills: each hoof's lowest point over a clip sampled on <paramref name="model"/> (the
        /// GameObject with the Animator), as the running value would settle to.</summary>
        public void Prime(AnimationClip clip, GameObject model, int samples = 24)
        {
            if (legs == null) Build();
            foreach (var leg in legs) leg.low = float.MaxValue;
            for (int s = 0; s < samples; s++)
            {
                clip.SampleAnimation(model, clip.length * s / samples);
                foreach (var leg in legs) leg.low = Mathf.Min(leg.low, HoofY(leg));
            }
            seeded = true;
        }

        /// <summary>Editor stills: lifts the pose currently on the bones, as one game frame would.</summary>
        public void LiftNow(float weight = 1f)
        {
            foreach (var leg in legs) leg.swing = Mathf.Clamp01((HoofY(leg) - leg.low - Lift0) / Lift1);
            Apply(weight);
        }

        /// <summary>Editor stills log: the legs found, their bones and how far each is in the air.</summary>
        public string Describe()
        {
            var sb = new System.Text.StringBuilder();
            sb.Append(legs.Length).Append(" legs");
            foreach (var leg in legs) sb.Append(" | ").Append(leg.upper.name).Append('/').Append(leg.lower.name).Append(" swing ").Append(leg.swing.ToString("0.00"));
            return sb.ToString();
        }

        /// <summary>Height of the left fore hoof above its lowest point (for picking a stride phase in the stills).</summary>
        public float ForeLift()
        {
            foreach (var leg in legs)
                if (leg.fore && (leg.upper.name.Contains(".L") || leg.upper.name.Contains("_L_") || leg.upper.name.Contains("_l_")))
                    return HoofY(leg) - leg.low;
            return 0f;
        }
    }
}
