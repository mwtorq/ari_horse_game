using Ranch;
using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// The Central Park playground in motion (B1416): the two swings go back and forth on their chains, the seesaw tips
    /// up and down, and the children on them sit on the seats with their hands on the chains or handles and their legs
    /// hanging, kicking out on the forward swing. One child climbs the slide ladder, sits at the top, slides down the
    /// chute and walks round to the ladder again. Children are there only by day (8:30 AM to 5:30 PM). Nothing moves
    /// beyond <see cref="activeDistance"/> from the camera.
    ///
    /// The bodies are the Rocketbox background children (Humanoid rigs). Each frame, after their idle clip, the hips are
    /// set on the seat and the arms and legs are bent onto their targets by two-bone IK, so no sitting clip is needed.
    /// </summary>
    public class CityPlay : MonoBehaviour
    {
        public Transform[] swings = new Transform[0];      // pivots on the top bar; the seat point is child 0
        public Transform[] swingSeats = new Transform[0];
        public Transform seesaw;                           // the plank's pivot
        public Transform[] seesawSeats = new Transform[0]; // seat points on the plank, facing the middle
        public Transform[] seesawHandles = new Transform[0];
        public Vector3[] chute = new Vector3[0];           // local path of the slide surface, top to bottom
        public Vector3 ladderFoot, ladderTop;              // local
        public Animator[] swingKids = new Animator[0];
        public Animator[] seesawKids = new Animator[0];
        public Animator slideKid;
        public float activeDistance = 90f;
        public float swingAmp = 30f, seesawAmp = 11f;

        static readonly int SpeedId = Animator.StringToHash("Speed");
        const float SwingRate = 2.2f;          // rad/s: a 1.9 m swing
        const float SeesawPeriod = 3.2f;
        const float LadderStand = 0.10f;       // how far behind the rungs a climber's body is
        float clock;

        void Update()
        {
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude > activeDistance * activeDistance) return;
            float h = RanchClock.Instance != null ? RanchClock.Instance.hour : 12f;
            bool day = h >= 8.5f && h < 17.5f;
            SetKids(day);
            if (!day) { Step(clock, false); return; }
            clock += Time.deltaTime;
            Step(clock, false);
        }

        void LateUpdate()
        {
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude > activeDistance * activeDistance) return;
            Pose(clock);
        }

        void SetKids(bool on)
        {
            foreach (var a in swingKids) if (a != null && a.gameObject.activeSelf != on) a.gameObject.SetActive(on);
            foreach (var a in seesawKids) if (a != null && a.gameObject.activeSelf != on) a.gameObject.SetActive(on);
            if (slideKid != null && slideKid.gameObject.activeSelf != on) slideKid.gameObject.SetActive(on);
        }

        float SwingAngle(int i, float t) => swingAmp * (i == 0 ? 1f : 0.8f) * Mathf.Sin(t * SwingRate + i * 1.9f);

        /// <summary>Moves the swings and the seesaw to time t (also used by the editor stills).</summary>
        public void Step(float t, bool still)
        {
            for (int i = 0; i < swings.Length; i++)
                if (swings[i] != null) swings[i].localRotation = Quaternion.Euler(SwingAngle(i, t), 0f, 0f);
            if (seesaw != null) seesaw.localRotation = Quaternion.Euler(0f, 0f, seesawAmp * Mathf.Sin(t * Mathf.PI * 2f / SeesawPeriod));
        }

        /// <summary>Sits each child on their seat and moves the slide child along their round, at time t.</summary>
        public void Pose(float t)
        {
            for (int i = 0; i < swingKids.Length && i < swingSeats.Length; i++)
            {
                var k = swingKids[i]; var seat = swingSeats[i];
                if (k == null || seat == null || !k.gameObject.activeInHierarchy) continue;
                // Legs out on the way forward, tucked under on the way back.
                float v = Mathf.Cos(t * SwingRate + i * 1.9f);
                Vector3 f = seat.forward, u = seat.up, r = seat.right;
                Vector3 foot = seat.position + f * Mathf.Lerp(0.27f, 0.6f, (v + 1f) * 0.5f) - u * Mathf.Lerp(0.40f, 0.18f, (v + 1f) * 0.5f);
                // Lean back with the legs out going forward, sit up and tuck in coming back (how a child pumps a swing).
                float lean = Mathf.Lerp(-3f, -20f, (v + 1f) * 0.5f);
                const float grasp = 0.70f;                             // at the ears, elbows bent down in front: held at shoulder height they stuck out behind (B2434)
                Sit(k, seat.position, seat.rotation,
                    foot - r * 0.09f, foot + r * 0.09f, f,
                    seat.position + u * grasp - r * 0.22f, seat.position + u * grasp + r * 0.22f, f * 0.9f - u, lean, r);
                // A fist round each chain, thumb up and knuckles forward.
                for (int s = 0; s < 2; s++)
                    Hold(k, s == 0, seat.position + u * grasp + r * (s == 0 ? -0.22f : 0.22f), f, -u, f * 0.9f - u + r * (s == 0 ? 0.12f : -0.12f), 0.022f, 50f, 120f, 175f);
            }
            for (int i = 0; i < seesawKids.Length && i < seesawSeats.Length; i++)
            {
                var k = seesawKids[i]; var seat = seesawSeats[i];
                if (k == null || seat == null || !k.gameObject.activeInHierarchy) continue;
                Vector3 f = seat.forward, r = seat.right;
                // This end rises when its side of the plank turns up; lean back going up, forward coming down.
                float side = seesaw != null ? Mathf.Sign(seesaw.InverseTransformPoint(seat.position).x) : 1f;
                float rise = side * Mathf.Cos(t * Mathf.PI * 2f / SeesawPeriod);
                float lean = -10f * rise;
                // Feet reach down toward the ground on either side of the plank, never below it.
                float groundY = transform.position.y + 0.11f;     // the ankle's height over the chips
                Vector3 fl = seat.position + f * 0.3f - r * 0.2f + Vector3.down * 0.38f, fr = fl + r * 0.4f;
                fl.y = Mathf.Max(fl.y, groundY); fr.y = Mathf.Max(fr.y, groundY);
                Vector3 hand = i < seesawHandles.Length && seesawHandles[i] != null ? seesawHandles[i].position : seat.position + f * 0.3f + Vector3.up * 0.3f;
                Sit(k, seat.position, Quaternion.LookRotation(Flat(f), Vector3.up), fl, fr, f, hand - r * 0.1f, hand + r * 0.1f, -f - Vector3.up, lean, r);
                Vector3 flat = Flat(f).normalized;
                for (int s = 0; s < 2; s++)
                {
                    float sd = s == 0 ? -1f : 1f;
                    Hold(k, s == 0, hand + r * (sd * 0.075f), flat * 0.9f - Vector3.up * 0.25f, r * sd, -flat - Vector3.up + r * (sd * 0.5f), 0.03f, 45f, 115f, 165f);
                }
            }
            if (slideKid != null && slideKid.gameObject.activeInHierarchy && chute.Length > 1) Slide(t);
        }

        // The slide child's round, 14 s: walk round to the ladder (5 s), climb (2.6 s), sit at the top (1.2 s), slide
        // down (1.8 s), stand up at the bottom (1 s), and start again.
        void Slide(float t)
        {
            var k = slideKid; var tr = k.transform;
            float c = Mathf.Repeat(t, 14f);
            Vector3 bottom = transform.TransformPoint(chute[chute.Length - 1]);
            Vector3 foot = transform.TransformPoint(ladderFoot), top = transform.TransformPoint(ladderTop);
            Vector3 side = transform.right * 1.3f;
            Vector3 slideDir = Flat(transform.TransformPoint(chute[chute.Length - 1]) - transform.TransformPoint(chute[0])).normalized;
            float groundY = transform.position.y + 0.03f;
            if (c < 6f)
            {
                // Off the end of the chute, round the side and back to the ladder.
                float s = c / 6f;
                Vector3 p0 = bottom + slideDir * 0.6f, p1 = p0 + side, p3 = foot - slideDir * LadderStand, p2 = p3 + side;
                Vector3 a = s < 0.2f ? Vector3.Lerp(bottom, p0, s / 0.2f) : s < 0.3f ? Vector3.Lerp(p0, p1, (s - 0.2f) / 0.1f)
                          : s < 0.85f ? Vector3.Lerp(p1, p2, (s - 0.3f) / 0.55f) : Vector3.Lerp(p2, p3, (s - 0.85f) / 0.15f);
                Vector3 next = s < 0.2f ? p0 - bottom : s < 0.3f ? p1 - p0 : s < 0.85f ? p2 - p1 : p3 - p2;
                a.y = groundY;
                k.applyRootMotion = false;
                k.SetFloat(SpeedId, 1.1f);
                var want = Quaternion.LookRotation(Flat(next).sqrMagnitude > 1e-4f ? Flat(next) : slideDir, Vector3.up);
                // Turn round the corners over a few steps rather than all at once.
                tr.SetPositionAndRotation(a, Application.isPlaying ? Quaternion.Slerp(tr.rotation, want, Mathf.Clamp01(Time.deltaTime * 5f)) : want);
                return;
            }
            if (c < 8.6f)
            {
                // Up the ladder a rung at a time (B2140): each foot goes up two rungs, the other hand with it, a fist on each rail.
                float s = (c - 6f) / 2.6f;
                const float ClimbShare = 0.85f;                        // then a step over the deck's edge
                Vector3 railTop = top - slideDir * 0.25f + Vector3.up * 0.03f, rail = railTop - foot;
                float rungs = Mathf.Min(s / ClimbShare, 1f) * 6f;      // 0 on the ground, 6 at the deck
                Vector3 p = foot + rail * (rungs / 6f) - slideDir * LadderStand;
                p.y = Mathf.Max(p.y, groundY);
                var facing = Quaternion.LookRotation(slideDir, Vector3.up);
                k.applyRootMotion = false;
                k.SetFloat(SpeedId, 0f);
                if (s > ClimbShare)
                {
                    tr.SetPositionAndRotation(Vector3.Lerp(p, top, Mathf.SmoothStep(0f, 1f, (s - ClimbShare) / (1f - ClimbShare))), facing);
                    return;
                }
                tr.SetPositionAndRotation(p - Vector3.up * (0.1f * Mathf.Clamp01(rungs)), facing);                   // knees a little bent
                float half = rungs * 0.5f, half2 = (rungs + 1f) * 0.5f;
                float stepL = 2f * Mathf.Floor(half) + 2f * Mathf.SmoothStep(0f, 1f, (half - Mathf.Floor(half)) * 2f);
                float stepR = Mathf.Max(0f, 2f * Mathf.Floor(half2) - 1f + 2f * Mathf.SmoothStep(0f, 1f, (half2 - Mathf.Floor(half2)) * 2f));
                Vector3 across = facing * Vector3.right;
                var spine = k.GetBoneTransform(HumanBodyBones.Spine);
                if (spine != null) spine.rotation = Quaternion.AngleAxis(24f, across) * spine.rotation;
                for (int i = 0; i < 2; i++)
                {
                    bool left = i == 0;
                    float sd = left ? -1f : 1f;
                    Vector3 rung = foot + rail * (Mathf.Min(left ? stepL : stepR, 6f) / 6f);
                    Transform ankle = k.GetBoneTransform(left ? HumanBodyBones.LeftFoot : HumanBodyBones.RightFoot), toes = k.GetBoneTransform(left ? HumanBodyBones.LeftToes : HumanBodyBones.RightToes);
                    IK(k.GetBoneTransform(left ? HumanBodyBones.LeftUpperLeg : HumanBodyBones.RightUpperLeg), k.GetBoneTransform(left ? HumanBodyBones.LeftLowerLeg : HumanBodyBones.RightLowerLeg),
                       ankle, rung + Vector3.up * 0.085f - slideDir * 0.06f + across * (sd * 0.1f), slideDir + Vector3.up * 0.3f);
                    if (ankle != null && toes != null) ankle.rotation = Quaternion.FromToRotation(toes.position - ankle.position, slideDir * 0.13f - Vector3.up * 0.07f) * ankle.rotation;   // the sole flat on the rung
                    // The rails lean with the ladder and stand straight above the deck.
                    float high = Mathf.Min(rail.y * (Mathf.Min(left ? stepR : stepL, 6f) / 6f) + 0.64f, rail.y + 0.65f);
                    bool leaning = high < rail.y;
                    Vector3 along = leaning ? rail.normalized : Vector3.up;
                    Vector3 grip = leaning ? foot + rail * (high / rail.y) : railTop + Vector3.up * (high - rail.y);
                    Hold(k, left, grip + across * (sd * 0.26f), Vector3.Cross(across, along), -along, -slideDir - Vector3.up, 0.035f, 45f, 115f, 165f);
                }
                return;
            }
            k.SetFloat(SpeedId, 0f);
            // Seated on the chute: at the top, then down it with a little speed building up, then standing at the end.
            float d = c < 9.8f ? 0f : c < 11.6f ? Mathf.SmoothStep(0f, 1f, (c - 9.8f) / 1.8f) : 1f;
            if (c >= 12.6f)
            {
                Vector3 p = bottom + slideDir * 0.35f; p.y = groundY;
                tr.SetPositionAndRotation(p, Quaternion.LookRotation(slideDir, Vector3.up));
                return;
            }
            Vector3 at = Along(d, out Vector3 dir);
            Vector3 up = Vector3.Cross(dir, Vector3.Cross(Vector3.up, dir)).normalized;
            if (Vector3.Dot(up, Vector3.up) < 0f) up = -up;
            var rot = Quaternion.LookRotation(Flat(dir), Vector3.up);
            Vector3 fwd = dir, right = rot * Vector3.right;
            Vector3 hip = at + up * 0.08f;
            float legs = 0.62f;
            float raise = c < 9.8f ? 0f : Mathf.Clamp01((c - 10f) / 0.5f) * Mathf.Clamp01((11.9f - c) / 0.4f);
            Sit(k, at + up * 0.02f, rot, hip + fwd * legs - right * 0.09f + up * 0.06f, hip + fwd * legs + right * 0.09f + up * 0.06f, up,
                // Hands on the chute's lips at the top, thrown up on the way down.
                hip - right * Mathf.Lerp(0.27f, 0.24f, raise) + fwd * Mathf.Lerp(0.08f, 0.12f, raise) + up * Mathf.Lerp(0.12f, 0.78f, raise),
                hip + right * Mathf.Lerp(0.27f, 0.24f, raise) + fwd * Mathf.Lerp(0.08f, 0.12f, raise) + up * Mathf.Lerp(0.12f, 0.78f, raise),
                Vector3.Lerp(-fwd - up, -fwd + right * 0f, raise), Mathf.Lerp(0f, -14f, raise), right);
        }

        Vector3 Along(float s, out Vector3 dir)
        {
            float len = 0f;
            for (int i = 1; i < chute.Length; i++) len += Vector3.Distance(chute[i - 1], chute[i]);
            float want = s * len;
            for (int i = 1; i < chute.Length; i++)
            {
                float l = Vector3.Distance(chute[i - 1], chute[i]);
                if (want <= l || i == chute.Length - 1)
                {
                    dir = transform.TransformDirection((chute[i] - chute[i - 1]).normalized);
                    return transform.TransformPoint(Vector3.Lerp(chute[i - 1], chute[i], l > 0f ? Mathf.Clamp01(want / l) : 0f));
                }
                want -= l;
            }
            dir = transform.forward;
            return transform.TransformPoint(chute[chute.Length - 1]);
        }

        /// <summary>Hips onto the seat and the limbs onto their targets. knee and elbow are the directions the knees and
        /// elbows bend toward.</summary>
        static void Sit(Animator k, Vector3 seat, Quaternion facing, Vector3 footL, Vector3 footR, Vector3 knee,
                        Vector3 handL, Vector3 handR, Vector3 elbow, float lean = 0f, Vector3 leanAxis = default)
        {
            k.applyRootMotion = false;
            k.SetFloat(SpeedId, 0f);
            var tr = k.transform;
            tr.rotation = facing;
            var hips = k.GetBoneTransform(HumanBodyBones.Hips);
            if (hips == null) return;
            // The hip joints sit about 8 cm above the seat (child scale).
            Transform tl = k.GetBoneTransform(HumanBodyBones.LeftUpperLeg), tright = k.GetBoneTransform(HumanBodyBones.RightUpperLeg);
            Vector3 joint = tl != null && tright != null ? (tl.position + tright.position) * 0.5f : hips.position;
            tr.position += seat + (facing * Vector3.up) * 0.085f * tr.lossyScale.y - joint;
            IK(k.GetBoneTransform(HumanBodyBones.LeftUpperLeg), k.GetBoneTransform(HumanBodyBones.LeftLowerLeg), k.GetBoneTransform(HumanBodyBones.LeftFoot), footL, knee);
            IK(k.GetBoneTransform(HumanBodyBones.RightUpperLeg), k.GetBoneTransform(HumanBodyBones.RightLowerLeg), k.GetBoneTransform(HumanBodyBones.RightFoot), footR, knee);
            // Lean the body from the waist (half in the spine, half in the chest), then reach with the arms.
            if (lean != 0f && leanAxis != Vector3.zero)
            {
                var sp = k.GetBoneTransform(HumanBodyBones.Spine); var ch = k.GetBoneTransform(HumanBodyBones.Chest);
                if (sp != null) sp.rotation = Quaternion.AngleAxis(lean * (ch != null ? 0.5f : 1f), leanAxis) * sp.rotation;
                if (ch != null) ch.rotation = Quaternion.AngleAxis(lean * 0.5f, leanAxis) * ch.rotation;
            }
            IK(k.GetBoneTransform(HumanBodyBones.LeftUpperArm), k.GetBoneTransform(HumanBodyBones.LeftLowerArm), k.GetBoneTransform(HumanBodyBones.LeftHand), handL, elbow);
            IK(k.GetBoneTransform(HumanBodyBones.RightUpperArm), k.GetBoneTransform(HumanBodyBones.RightLowerArm), k.GetBoneTransform(HumanBodyBones.RightHand), handR, elbow);
        }

        /// <summary>A hand closed round a chain, bar or rail at point: fingers is the way the knuckles face, little the side
        /// of the little finger, palm how far the thing lies out from the palm, and a0 to a2 the bend of each finger joint.</summary>
        static void Hold(Animator k, bool left, Vector3 point, Vector3 fingers, Vector3 little, Vector3 elbow, float palm, float a0, float a1, float a2)
        {
            Transform hand = k.GetBoneTransform(left ? HumanBodyBones.LeftHand : HumanBodyBones.RightHand), mid = k.GetBoneTransform(left ? HumanBodyBones.LeftMiddleProximal : HumanBodyBones.RightMiddleProximal);
            if (hand == null || mid == null) return;
            fingers.Normalize();
            little = Vector3.ProjectOnPlane(little, fingers).normalized;
            Vector3 inward = Vector3.Cross(little, fingers) * (left ? -1f : 1f);          // out of the palm, as BusInside.Grip has it
            BusInside.Arm(k, left, point - fingers * (Vector3.Distance(mid.position, hand.position) * 0.95f) - inward * palm, elbow, fingers, little);
            BusInside.Grip(k, left, a0, a1, a2);
        }

        /// <summary>Two-bone IK: bends upper and lower so end reaches target (or as near as the limb allows), the
        /// middle joint toward pole.</summary>
        public static void IK(Transform upper, Transform lower, Transform end, Vector3 target, Vector3 pole)
        {
            if (upper == null || lower == null || end == null) return;
            Vector3 s = upper.position;
            float a = Vector3.Distance(s, lower.position), b = Vector3.Distance(lower.position, end.position);
            if (a < 1e-4f || b < 1e-4f) return;
            Vector3 to = target - s;
            float d = Mathf.Clamp(to.magnitude, Mathf.Abs(a - b) + 1e-3f, a + b - 1e-3f);
            Vector3 dir = to.sqrMagnitude > 1e-8f ? to.normalized : upper.forward;
            float cosA = Mathf.Clamp((a * a + d * d - b * b) / (2f * a * d), -1f, 1f);
            Vector3 p = pole - dir * Vector3.Dot(pole, dir);
            if (p.sqrMagnitude < 1e-6f) p = Vector3.Cross(dir, Vector3.right);
            p.Normalize();
            Vector3 mid = s + dir * (cosA * a) + p * (Mathf.Sqrt(1f - cosA * cosA) * a);
            upper.rotation = Quaternion.FromToRotation(lower.position - s, mid - s) * upper.rotation;
            Vector3 tip = s + dir * d;
            lower.rotation = Quaternion.FromToRotation(end.position - lower.position, tip - lower.position) * lower.rotation;
        }

        static Vector3 Flat(Vector3 v) { v.y = 0f; return v; }
    }
}
