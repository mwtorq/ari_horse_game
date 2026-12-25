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
                Vector3 foot = seat.position + f * Mathf.Lerp(0.18f, 0.5f, (v + 1f) * 0.5f) - u * Mathf.Lerp(0.42f, 0.2f, (v + 1f) * 0.5f);
                // Lean back with the legs out going forward, sit up and tuck in coming back (how a child pumps a swing).
                float lean = Mathf.Lerp(6f, -20f, (v + 1f) * 0.5f);
                Sit(k, seat.position, seat.rotation,
                    foot - r * 0.09f, foot + r * 0.09f, f,
                    seat.position + u * 0.46f - r * 0.21f + f * 0.02f, seat.position + u * 0.46f + r * 0.21f + f * 0.02f, -f - u, lean, r);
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
                float groundY = transform.position.y + 0.06f;
                Vector3 fl = seat.position + f * 0.22f - r * 0.2f + Vector3.down * 0.42f, fr = fl + r * 0.4f;
                fl.y = Mathf.Max(fl.y, groundY); fr.y = Mathf.Max(fr.y, groundY);
                Vector3 hand = i < seesawHandles.Length && seesawHandles[i] != null ? seesawHandles[i].position : seat.position + f * 0.3f + Vector3.up * 0.3f;
                Sit(k, seat.position, Quaternion.LookRotation(Flat(f), Vector3.up), fl, fr, f, hand - r * 0.1f, hand + r * 0.1f, -f - Vector3.up, lean, r);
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
                Vector3 p0 = bottom + slideDir * 0.6f, p1 = p0 + side, p3 = foot - slideDir * 0.55f, p2 = p3 + side;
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
                // Up the ladder, facing it, hands on the rails.
                float s = (c - 6f) / 2.6f;
                Vector3 start = foot - slideDir * 0.55f; start.y = groundY;
                Vector3 p = Vector3.Lerp(start, top, s);
                k.SetFloat(SpeedId, 0.6f);
                tr.SetPositionAndRotation(p, Application.isPlaying ? Quaternion.Slerp(tr.rotation, Quaternion.LookRotation(slideDir, Vector3.up), Mathf.Clamp01(Time.deltaTime * 5f)) : Quaternion.LookRotation(slideDir, Vector3.up));
                var an = k;
                Transform ua = an.GetBoneTransform(HumanBodyBones.LeftUpperArm), la = an.GetBoneTransform(HumanBodyBones.LeftLowerArm), ha = an.GetBoneTransform(HumanBodyBones.LeftHand);
                Transform ub = an.GetBoneTransform(HumanBodyBones.RightUpperArm), lb = an.GetBoneTransform(HumanBodyBones.RightLowerArm), hb = an.GetBoneTransform(HumanBodyBones.RightHand);
                Vector3 grip = p + Vector3.up * 1.05f + slideDir * 0.3f;
                IK(ua, la, ha, grip - transform.right * 0.24f, -slideDir - Vector3.up);
                IK(ub, lb, hb, grip + transform.right * 0.24f, -slideDir - Vector3.up);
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
            // The hip joint sits about 8 cm above the seat (child scale).
            tr.position += seat + (facing * Vector3.up) * 0.08f * tr.lossyScale.y - hips.position;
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
