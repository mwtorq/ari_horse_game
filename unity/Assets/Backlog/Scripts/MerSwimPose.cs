using System.Collections.Generic;
using UnityEngine;

namespace Backlog
{
    /// <summary>The mer-horse's swim pose (Dec 23, 2026): at a fast pace, or when the horse is above the sea floor,
    /// the forelegs fold back under the chest and the hind legs stretch back toward the fluke, like a seahorse
    /// gliding. Eased in and out; turned on by hand for the CI still (<see cref="force"/>).</summary>
    public class MerSwimPose : MonoBehaviour
    {
        public float force = -1f;          // 0-1 to hold the pose (editor stills); below 0 the pace decides
        readonly List<Transform> bones = new List<Transform>();
        readonly List<float> angle = new List<float>();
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
                    if (t.name.Contains(part)) { bones.Add(t); angle.Add(deg); break; }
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
                bool afloat = p.y - World.WorldSea.GroundAt(p) > 0.6f;
                want = afloat ? 1f : Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(3f, 6f, speed));
                tuck = Mathf.MoveTowards(tuck, want, dt * 1.5f);
            }
            Vector3 side = transform.right;
            for (int i = 0; i < bones.Count; i++)
            {
                var b = bones[i];
                if (b == null) continue;
                Quaternion q = b.localRotation, w = written[i];
                if (q.x != w.x || q.y != w.y || q.z != w.z || q.w != w.w) baseRot[i] = q;   // the animation set it this frame
                b.localRotation = baseRot[i];
                if (tuck > 0.001f) b.rotation = Quaternion.AngleAxis(angle[i] * tuck, side) * b.rotation;
                written[i] = b.localRotation;
            }
        }
    }
}
