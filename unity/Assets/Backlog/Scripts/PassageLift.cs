using System.Collections.Generic;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The raised, springy leg action of passage and piaffe (backlog B315; user, Dec 20: "dressage button SHOULD look
    /// like a horse passage"). The horse still plays its trot clip (slowed by Dressage), and after the Animator has
    /// posed it this pushes each leg joint further from its average pose over the stride, but only while that leg
    /// is in the air: the knee and forearm come up close to level in front, the hocks bend high behind, and the
    /// planted legs are left alone so the hooves do not slide or sink. Works on both horse rigs (paint and Akhal-Teke
    /// bone names). Dressage sets <see cref="target"/>; the lift fades in and out.
    /// </summary>
    [DefaultExecutionOrder(-80)]        // after HorseBreed (-100) and FoalBuild (-90), before the rider reads the bones
    public class PassageLift : MonoBehaviour
    {
        /// <summary>0 = normal gaits, 1 = full passage lift.</summary>
        [System.NonSerialized] public float target;
        float w;

        class Leg
        {
            public bool fore;
            public Transform hoof;
            public Transform[] bones;
            public float[] gain;
            public Quaternion[] mean, written, source;
            public float low = float.MaxValue, swing;
        }
        Leg[] legs;
        bool seeded;

        // Joint gains at full lift (1 = unchanged). Name fragments of the paint horse and the Akhal-Teke rigs.
        static readonly (string key, float gain, bool fore)[] Joints =
        {
            ("UpperArm", 1.55f, true), ("humerus", 1.55f, true),
            ("orearm", 1.9f, true), ("radius", 1.9f, true),
            ("_Hand", 2.1f, true), ("metacarpus", 2.1f, true),
            ("fore_pastern", 1.3f, true), ("Toe_042", 1.3f, true), ("Toe_047", 1.3f, true),
            ("Thing", 1.25f, false), ("femur", 1.25f, false),
            ("Calf", 1.6f, false), ("tibia", 1.6f, false),
            ("HorseLink", 1.6f, false), ("metatarsus", 1.6f, false),
            ("Foot", 1.25f, false), ("hind_pastern", 1.25f, false),
        };
        static readonly string[] ForeTop = { "UpperArm", "humerus" }, HindTop = { "Thing", "femur" };

        void Awake() { Build(); }

        void Build()
        {
            var list = new List<Leg>();
            foreach (var t in GetComponentsInChildren<Transform>(true))
            {
                bool fore = Has(t.name, ForeTop), hind = Has(t.name, HindTop);
                if (!fore && !hind) continue;
                if (t.parent != null && (Has(t.parent.name, ForeTop) || Has(t.parent.name, HindTop))) continue;
                var leg = new Leg { fore = fore };
                var bones = new List<Transform>(); var gains = new List<float>();
                Transform hoof = t; int depth = 0;
                foreach (var b in t.GetComponentsInChildren<Transform>(true))
                {
                    int d = Depth(b, t);
                    if (d > depth) { depth = d; hoof = b; }
                    foreach (var j in Joints)
                        if (j.fore == fore && b.name.IndexOf(j.key, System.StringComparison.OrdinalIgnoreCase) >= 0 && b.name.IndexOf("helper", System.StringComparison.OrdinalIgnoreCase) < 0)
                        { bones.Add(b); gains.Add(j.gain); break; }
                }
                if (bones.Count == 0) continue;
                leg.hoof = hoof;
                leg.bones = bones.ToArray();
                leg.gain = gains.ToArray();
                leg.mean = new Quaternion[bones.Count];
                leg.written = new Quaternion[bones.Count];
                leg.source = new Quaternion[bones.Count];
                list.Add(leg);
            }
            legs = list.ToArray();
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

        void LateUpdate()
        {
            float dt = Time.deltaTime;
            w = Mathf.MoveTowards(w, Mathf.Clamp01(target), dt * 1.6f);
            if (legs == null || legs.Length == 0) return;
            if (w <= 0f && target <= 0f) { seeded = false; return; }
            Step(dt, w);
        }

        /// <summary>Reads the pose the Animator just set, keeps the stride's average, and lifts the legs in the air.</summary>
        void Step(float dt, float weight)
        {
            float k = seeded ? 1f - Mathf.Exp(-dt / 0.7f) : 1f;
            foreach (var leg in legs)
            {
                for (int i = 0; i < leg.bones.Length; i++)
                {
                    var b = leg.bones[i];
                    if (b == null) continue;
                    var cur = b.localRotation;
                    // Not rewritten this frame (culled, or no curve): what is there is our own lift from last frame.
                    if (seeded && cur == leg.written[i]) cur = leg.source[i];
                    leg.source[i] = cur;
                    leg.mean[i] = seeded ? Quaternion.Slerp(leg.mean[i], cur, k) : cur;
                }
                if (leg.hoof != null)
                {
                    float y = transform.InverseTransformPoint(leg.hoof.position).y;
                    leg.low = !seeded || y < leg.low ? y : leg.low + dt * 0.04f;
                    float want = Mathf.Clamp01((y - leg.low - 0.02f) / 0.07f);
                    leg.swing = Mathf.Lerp(leg.swing, want, seeded ? 1f - Mathf.Exp(-dt * 18f) : 1f);
                }
            }
            seeded = true;
            Apply(weight);
        }

        void Apply(float weight)
        {
            foreach (var leg in legs)
            {
                float s = weight * leg.swing;
                for (int i = 0; i < leg.bones.Length; i++)
                {
                    var b = leg.bones[i];
                    if (b == null) continue;
                    float g = 1f + (leg.gain[i] - 1f) * s;
                    var dev = Quaternion.Inverse(leg.mean[i]) * leg.source[i];
                    var q = leg.mean[i] * Quaternion.SlerpUnclamped(Quaternion.identity, dev, g);
                    b.localRotation = q;
                    leg.written[i] = q;
                }
            }
        }

        // ------------------------------------------------------------------ for the editor stills

        /// <summary>Editor stills: takes the stride's average and each hoof's lowest point from a clip sampled on
        /// <paramref name="model"/> (the GameObject with the Animator), as the running values would settle to.</summary>
        public void Prime(AnimationClip clip, GameObject model, int samples = 24)
        {
            if (legs == null) Build();
            var sums = new List<Vector4[]>();
            foreach (var leg in legs) { sums.Add(new Vector4[leg.bones.Length]); leg.low = float.MaxValue; }
            for (int s = 0; s < samples; s++)
            {
                clip.SampleAnimation(model, clip.length * s / samples);
                for (int l = 0; l < legs.Length; l++)
                {
                    var leg = legs[l];
                    for (int i = 0; i < leg.bones.Length; i++)
                    {
                        var q = leg.bones[i].localRotation;
                        var acc = sums[l][i];
                        if (s > 0 && Vector4.Dot(acc, new Vector4(q.x, q.y, q.z, q.w)) < 0f) q = new Quaternion(-q.x, -q.y, -q.z, -q.w);
                        sums[l][i] = acc + new Vector4(q.x, q.y, q.z, q.w);
                    }
                    float y = transform.InverseTransformPoint(leg.hoof.position).y;
                    leg.low = Mathf.Min(leg.low, y);
                }
            }
            for (int l = 0; l < legs.Length; l++)
                for (int i = 0; i < legs[l].bones.Length; i++)
                {
                    var v = sums[l][i].normalized;
                    legs[l].mean[i] = new Quaternion(v.x, v.y, v.z, v.w);
                }
            seeded = true;
        }

        /// <summary>Editor stills: lifts the pose currently on the bones at full weight, as one game frame would.</summary>
        public void LiftNow(float weight = 1f)
        {
            foreach (var leg in legs)
            {
                for (int i = 0; i < leg.bones.Length; i++) leg.source[i] = leg.bones[i].localRotation;
                float y = transform.InverseTransformPoint(leg.hoof.position).y;
                leg.swing = Mathf.Clamp01((y - leg.low - 0.02f) / 0.07f);
            }
            Apply(weight);
        }

        /// <summary>Editor stills log: the legs found, their joints and how far each is in the air.</summary>
        public string Describe()
        {
            var sb = new System.Text.StringBuilder();
            sb.Append(legs.Length).Append(" legs");
            foreach (var leg in legs) sb.Append(" | ").Append(leg.fore ? "fore " : "hind ").Append(leg.bones.Length).Append(" joints, swing ").Append(leg.swing.ToString("0.00"));
            return sb.ToString();
        }

        /// <summary>Height of the left fore hoof above its lowest point (for picking a stride phase in the stills).</summary>
        public float ForeLift()
        {
            foreach (var leg in legs)
                if (leg.fore && leg.hoof != null && (leg.hoof.name.Contains(".L") || leg.hoof.name.Contains("_L_") || leg.hoof.name.Contains("_l_")))
                    return transform.InverseTransformPoint(leg.hoof.position).y - leg.low;
            return 0f;
        }
    }
}
