using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A horse at rest cocks a hind leg (B1002). Standing loose and still for a while, it tips one hind hoof onto its
    /// toe a little forward under the body, the hip on that side drops a few centimeters, and the weight goes onto the
    /// other three legs. Every 20 to 60 s it shifts its weight and rests the other leg. It eases in and out over
    /// about 0.6 s, and lets go at once when the horse moves off, grazes, looks up, is ridden or backs.
    /// The model has no clip for this, so the hind leg bones of the Paint body (BN_L_Thing, BN_L_Calf,
    /// BN_L_HorseLink, BN_L_Foot, BN_L_Toe_2 and the R ones) are bent a little after the animation each frame: the
    /// hock, fetlock and hoof flex by set amounts (measured on the model in Blender), then the thigh and gaskin turn
    /// so the toe lands where it should, on the ground. A rig without those bones is left alone. Added by RanchHorse.
    /// Runs after RanchHorseFace and before RanchHoofIK, which then fits the hooves to a slope as usual.
    /// </summary>
    [DefaultExecutionOrder(95)]
    public class RanchHorseRest : MonoBehaviour
    {
        class Part
        {
            public Transform t;
            public Quaternion wrote, start;
            public Vector3 wrotePos, startPos;
            public bool has;
            /// <summary>The bone as the animation left it this frame. A bone the Animator did not write this frame
            /// still holds last frame's edit, so that is taken off first (edits must never stack).</summary>
            public void Begin()
            {
                if (has && t.localRotation == wrote && t.localPosition == wrotePos) { t.localRotation = start; t.localPosition = startPos; }
                start = t.localRotation;
                startPos = t.localPosition;
            }
            public void End() { wrote = t.localRotation; wrotePos = t.localPosition; has = true; }
        }

        class Leg
        {
            public Part thigh, gaskin, cannon, pastern, hoof;
            public Transform toe;   // the tip of the hoof (the end bone under it)
            public Part[] All;
        }

        // The pose at full rest, tried on the Paint model's idle in Blender: hock, fetlock and hoof
        // flexion in degrees, and, for a leg 1.36 m from hip to toe, the hip drop, the toe's place ahead of where the
        // clip had it, and its lift (the hoof's tipped front edge then just meets the ground).
        const float Hock = 10f, Fetlock = 28f, Tip = 12f;
        const float Drop = 0.035f, Ahead = 0.07f, Lift = 0.023f, LegRef = 1.36f;
        const float Ease = 0.6f, LetGo = 0.2f;

        RanchHorse horse;
        Animator anim;
        Leg[] legs;   // left, right
        bool found, hasGraze;
        int side;
        float weight, want, stillFor, restAfter, swapAt;
        bool swapping;

        /// <summary>0 square on all four legs, 1 with a hind leg cocked.</summary>
        public float Weight => weight;

        void Start()
        {
            horse = GetComponent<RanchHorse>();
            anim = horse != null && horse.model != null ? horse.model.GetComponent<Animator>() : GetComponentInChildren<Animator>();
            if (anim != null && anim.runtimeAnimatorController != null)
                foreach (var p in anim.parameters) if (p.name == "Graze" && p.type == AnimatorControllerParameterType.Bool) hasGraze = true;
            if (!found) Find();
            side = Random.value < 0.5f ? 0 : 1;
            restAfter = Random.Range(6f, 15f);
        }

        static Transform Bone(Transform root, string starts)
        {
            foreach (var t in root.GetComponentsInChildren<Transform>(true))
                if (t.name.StartsWith(starts, System.StringComparison.Ordinal) && t.name.IndexOf("end", System.StringComparison.OrdinalIgnoreCase) < 0)
                    return t;
            return null;
        }

        Leg FindLeg(Transform root, string s)
        {
            var thigh = Bone(root, $"BN_{s}_Thing");
            var gaskin = Bone(root, $"BN_{s}_Calf");
            var cannon = Bone(root, $"BN_{s}_HorseLink");
            var pastern = Bone(root, $"BN_{s}_Foot");
            if (thigh == null || gaskin == null || cannon == null || pastern == null) return null;
            if (gaskin.parent != thigh || cannon.parent != gaskin || pastern.parent != cannon) return null;
            // Below the pastern: the hoof (BN_L_Toe_2_055, which carries the shoe, with BN_L_Toe_2_055_0 in the same place
            // under it, which carries the hoof) and the end bone, whose place is the toe. The outer one is turned, so the
            // shoe goes with the hoof (B1862).
            Transform hoof = null, toe = null, at = pastern;
            while (at.childCount > 0)
            {
                var c = at.GetChild(0);
                if (c.name.IndexOf("end", System.StringComparison.OrdinalIgnoreCase) >= 0) { toe = c; break; }
                if (hoof == null) hoof = c;
                at = c;
            }
            if (hoof == null || toe == null || hoof.name.IndexOf("Toe", System.StringComparison.Ordinal) < 0) return null;
            var leg = new Leg { thigh = new Part { t = thigh }, gaskin = new Part { t = gaskin }, cannon = new Part { t = cannon },
                                pastern = new Part { t = pastern }, hoof = new Part { t = hoof }, toe = toe };
            leg.All = new[] { leg.thigh, leg.gaskin, leg.cannon, leg.pastern, leg.hoof };
            return leg;
        }

        void Find()
        {
            found = true;
            if (horse == null) horse = GetComponent<RanchHorse>();
            var root = horse != null && horse.model != null ? horse.model : transform;
            var l = FindLeg(root, "L");
            var r = FindLeg(root, "R");
            legs = l != null && r != null ? new[] { l, r } : null;
        }

        /// <summary>Whatever stops a rest: moving, grazing, looking up, a rider, backing, a jump, the water, the walk to the stall.</summary>
        bool Busy()
        {
            if (horse.lying > 0f || horse.Ridden || horse.Speed > 0.2f || horse.Backing || horse.Jumping || horse.Swimming || horse.Pivoting ||
                horse.Stabling || horse.UnderSea) return true;
            if (anim == null || anim.runtimeAnimatorController == null || !anim.isActiveAndEnabled) return false;
            if (hasGraze && anim.GetBool("Graze")) return true;
            var now = anim.GetCurrentAnimatorStateInfo(0);
            if (now.IsName("Look") || now.IsName("Graze")) return true;
            if (anim.IsInTransition(0))
            {
                var next = anim.GetNextAnimatorStateInfo(0);
                if (next.IsName("Look") || next.IsName("Graze")) return true;
            }
            return false;
        }

        void LateUpdate()
        {
            if (legs == null || horse == null) return;
            float dt = Time.deltaTime;
            if (dt <= 0f) return;            // paused: the animation is not re-posing the bones, so nothing may be added
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude > 45f * 45f) return;
            Think(dt);
            Pose(Mathf.SmoothStep(0f, 1f, weight));
        }

        void Think(float dt)
        {
            if (Busy())
            {
                if (stillFor > 0f) restAfter = Random.Range(6f, 15f);   // the next rest comes after a new wait
                stillFor = 0f;
                want = 0f;
                swapping = false;
                weight = Mathf.MoveTowards(weight, 0f, dt / LetGo);
                return;
            }
            stillFor += dt;
            if (swapping)
            {
                // Shifting the weight: the resting leg comes down, then the other one is cocked.
                want = 0f;
                if (weight <= 0f)
                {
                    side = 1 - side;
                    swapping = false;
                    swapAt = Time.time + Random.Range(20f, 60f);
                }
            }
            else if (stillFor > restAfter)
            {
                if (want < 1f) swapAt = Time.time + Random.Range(20f, 60f);
                want = 1f;
                if (weight >= 1f && Time.time > swapAt) swapping = true;
            }
            weight = Mathf.MoveTowards(weight, swapping ? 0f : want, dt / Ease);
        }

        void Pose(float w)
        {
            for (int k = 0; k < 2; k++)
            {
                var leg = legs[k];
                foreach (var p in leg.All) p.Begin();
                if (k == side && w > 0.001f) Rest(leg, w);
                foreach (var p in leg.All) p.End();
            }
        }

        /// <summary>Cocks one hind leg by w (0 standing square, 1 fully at rest).</summary>
        void Rest(Leg leg, float w)
        {
            var model = horse != null && horse.model != null ? horse.model : transform;
            Vector3 up = model.up, ahead = Vector3.ProjectOnPlane(transform.forward, up).normalized;
            Vector3 swing = Vector3.Cross(-up, ahead).normalized;   // a positive turn about this swings a bone's lower end forward
            Vector3 toe0 = leg.toe.position;
            float size = Mathf.Max(0.2f, (leg.thigh.t.position - toe0).magnitude) / LegRef;
            // The hip on the resting side drops.
            leg.thigh.t.position -= up * (Drop * size * w);
            // Hock and fetlock flex and the hoof tips onto its toe.
            leg.cannon.t.Rotate(swing, Hock * w, Space.World);
            leg.pastern.t.Rotate(swing, -Fetlock * w, Space.World);
            leg.hoof.t.Rotate(swing, -Tip * w, Space.World);
            // The thigh and gaskin carry the toe to the ground, a little forward of where it stood.
            Vector3 target = toe0 + ahead * (Ahead * size * w) + up * (Lift * size * w);
            for (int i = 0; i < 2; i++) Reach(leg, target);
        }

        /// <summary>Two-joint IK (as RanchHoofIK's): turns the thigh and gaskin so the toe reaches t, keeping the
        /// stifle's bend in the leg's own plane. The hock and everything below it move with the gaskin.</summary>
        static void Reach(Leg leg, Vector3 t)
        {
            Transform upper = leg.thigh.t, mid = leg.gaskin.t;
            Vector3 a = upper.position, b = mid.position, c = leg.toe.position;
            float lab = (b - a).magnitude, lcb = (c - b).magnitude;
            if (lab < 1e-4f || lcb < 1e-4f) return;
            float lat = Mathf.Clamp((t - a).magnitude, 0.05f, lab + lcb - 0.002f);
            Vector3 ca = (c - a).normalized, ba = (b - a).normalized, ab = (a - b).normalized, cb = (c - b).normalized, ta = (t - a).normalized;
            float ac_ab_0 = Mathf.Acos(Mathf.Clamp(Vector3.Dot(ca, ba), -1f, 1f));
            float ba_bc_0 = Mathf.Acos(Mathf.Clamp(Vector3.Dot(ab, cb), -1f, 1f));
            float ac_at_0 = Mathf.Acos(Mathf.Clamp(Vector3.Dot(ca, ta), -1f, 1f));
            float ac_ab_1 = Mathf.Acos(Mathf.Clamp((lcb * lcb - lab * lab - lat * lat) / (-2f * lab * lat), -1f, 1f));
            float ba_bc_1 = Mathf.Acos(Mathf.Clamp((lat * lat - lab * lab - lcb * lcb) / (-2f * lab * lcb), -1f, 1f));
            Vector3 axis0 = Vector3.Cross(c - a, b - a);
            if (axis0.sqrMagnitude < 1e-8f) return;
            axis0.Normalize();
            Vector3 axis1 = Vector3.Cross(c - a, t - a);
            Quaternion r0 = Quaternion.AngleAxis((ac_ab_1 - ac_ab_0) * Mathf.Rad2Deg, axis0);
            Quaternion r1 = Quaternion.AngleAxis((ba_bc_1 - ba_bc_0) * Mathf.Rad2Deg, axis0);
            Quaternion r2 = axis1.sqrMagnitude < 1e-10f ? Quaternion.identity : Quaternion.AngleAxis(ac_at_0 * Mathf.Rad2Deg, axis1.normalized);
            mid.rotation = r1 * mid.rotation;
            upper.rotation = r2 * r0 * upper.rotation;
        }

        /// <summary>For the build's stills, which do not run the game loop: rests the left (0) or right (1) hind leg
        /// fully, on the pose the clip has just been sampled to. Gives the resting toe's place for the camera.</summary>
        public bool PoseForStill(int leg, out Vector3 toe)
        {
            toe = transform.position;
            if (!found) Find();
            if (legs == null || horse == null) return false;
            side = Mathf.Clamp(leg, 0, 1);
            foreach (var l in legs) foreach (var p in l.All) p.has = false;
            Pose(1f);
            toe = legs[side].toe.position;
            return true;
        }
    }
}
