using System.Collections.Generic;
using UnityEngine;

namespace Backlog
{
    /// <summary>The mer-horse's swim pose (Dec 23, 2026): the forelegs fold back under the chest and the hind legs
    /// stretch back toward the fluke, like a seahorse gliding: half folded and paddling at rest, all the way at a
    /// fast pace (B1819; RanchHorse.seaLift holds it off the floor). Eased in and out; turned on by hand for the CI still (<see cref="force"/>).</summary>
    public class MerSwimPose : MonoBehaviour
    {
        public float force = -1f;          // 0-1 to hold the pose (editor stills); below 0 the pace decides
        /// <summary>How far the legs stay folded while it hangs in the water at rest (B1819): it never stands.</summary>
        public const float RestTuck = 0.5f;
        readonly List<Transform> bones = new List<Transform>();
        readonly List<float> angle = new List<float>();
        readonly List<float> stroke = new List<float>(), strokeAt = new List<float>();   // paddle swing (degrees) and where in the stroke
        float clock, paddle = 1f;
        Quaternion[] baseRot, written;
        Vector3 last;
        float speed, tuck;
        bool ready;

        // Degrees about the horse's right axis: + swings a hanging limb back. Forearms fold hard back, the upper
        // arms reach forward a little; the hind legs trail only a little and fold at the hock, clear of the fluke (Dec 23).
        static readonly (string part, float deg)[] Bends =
        {
            ("UpperArm", -28f), ("orearm", 82f), ("Hand", 30f), ("Thing", 16f), ("Calf", 10f), ("HorseLink", -28f),
        };

        void Setup()
        {
            ready = true;
            foreach (var t in GetComponentsInChildren<Transform>(true))
                foreach (var (part, deg) in Bends)
                    if (t.name.Contains(part))
                    {
                        bones.Add(t); angle.Add(deg);
                        // The paddle (B1821): each leg swings a little from the shoulder or hip and gives at the knee
                        // or hock, the diagonal pairs together, as a swimming horse's do.
                        bool fore = part == "UpperArm" || part == "orearm" || part == "Hand";
                        bool left = t.name.Contains("_L_") || t.name.EndsWith(".L");
                        stroke.Add(part == "UpperArm" || part == "Thing" ? 7f : part == "orearm" || part == "Calf" ? 9f : 0f);
                        strokeAt.Add((fore == left ? 0f : Mathf.PI) + (part == "orearm" || part == "Calf" ? -1.1f : 0f));
                        break;
                    }
            baseRot = new Quaternion[bones.Count];
            written = new Quaternion[bones.Count];
            for (int i = 0; i < bones.Count; i++) { baseRot[i] = bones[i].localRotation; written[i] = baseRot[i]; }
            last = transform.position;
        }

        void LateUpdate() { Pose(Time.deltaTime); }

        /// <summary>Applies the pose now (also called by the editor still, where no frame runs).</summary>
        public void Pose(float dt)
        {
            if (!ready) Setup();
            float want;
            if (force >= 0f) { want = Mathf.Clamp01(force); tuck = want; }
            else
            {
                if (dt <= 0f) return;
                Vector3 p = transform.position, d = p - last;
                last = p;
                d.y = 0f;
                speed = Mathf.Lerp(speed, Mathf.Min(d.magnitude / dt, 14f), 1f - Mathf.Exp(-3f * dt));
                // Never standing (user, Dec 27, 2026: "merhorses need to swim - not very high, but off the sea floor"):
                // at rest the legs hang half folded and paddle slowly; at speed they fold away.
                float fast = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(1.5f, 6f, speed));
                want = Mathf.Lerp(RestTuck, 1f, fast);
                tuck = Mathf.MoveTowards(tuck, want, dt * 1.2f);
                // Slow strokes at rest, a little quicker under way, and nearly still when it glides at speed on its fluke.
                clock += dt * Mathf.Lerp(1.6f, 3.4f, Mathf.Clamp01(speed / 3f));
                paddle = Mathf.MoveTowards(paddle, Mathf.Lerp(1f, 0.25f, fast), dt);
            }
            Vector3 side = transform.right;
            for (int i = 0; i < bones.Count; i++)
            {
                var b = bones[i];
                if (b == null) continue;
                Quaternion q = b.localRotation, w = written[i];
                if (q.x != w.x || q.y != w.y || q.z != w.z || q.w != w.w) baseRot[i] = q;   // the animation set it this frame
                b.localRotation = baseRot[i];
                float deg = angle[i] * tuck + (force >= 0f ? 0f : stroke[i] * paddle * Mathf.Sin(clock + strokeAt[i]));
                if (Mathf.Abs(deg) > 0.001f) b.rotation = Quaternion.AngleAxis(deg, side) * b.rotation;
                written[i] = b.localRotation;
            }
        }
    }
}
