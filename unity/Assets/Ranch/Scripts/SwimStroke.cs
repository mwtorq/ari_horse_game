using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Swimming as you see it yourself (B1531, user, Dec 25: "On foot, you can go out into the sea without
    /// 'swimming'"). On foot the game shows no body, so floating at the surface looked the same as walking on it.
    /// While you swim, your own rider figure (the arms, sleeves and skin you picked) lies in the water under the view,
    /// its head left out: moving, the arms reach over the water one after the other in a crawl, with a splash as each
    /// hand goes in; holding still, both hands scull just under the surface. RanchPlayer turns it on and off.
    /// </summary>
    public class SwimStroke : MonoBehaviour
    {
        const float StrokeTime = 1.7f;               // seconds for one full stroke of each arm
        const float Over = 0.42f;                    // share of the stroke the arm spends over the water

        Transform figure, armL, foreL, handL, armR, foreR, handR, head;
        Vector3 headScale = Vector3.one;
        Transform view;
        float yaw, crawl, phase, water;
        int heardAt = -10;
        bool shown;

        /// <summary>Where the stroke is, 0 to 1: the left arm goes over first, the right half a stroke later.</summary>
        public float Phase => phase;
        /// <summary>0 holding still, 1 swimming along.</summary>
        public float Crawl => crawl;

        /// <summary>Called every frame spent swimming on foot.</summary>
        public void Swim(Transform rider, Transform eye, float heading, float surface, float pace, float dt)
        {
            heardAt = Time.frameCount;
            if (rider == null || eye == null) return;
            if (rider != figure || !shown) { Release(); Take(rider); }
            view = eye;
            yaw = heading;
            water = surface;
            crawl = Mathf.MoveTowards(crawl, Mathf.Clamp01(pace), dt * 1.8f);
            float was = phase;
            phase = Mathf.Repeat(phase + dt / StrokeTime * Mathf.Lerp(0.5f, 1f, crawl), 1f);
            if (crawl > 0.4f)
            {
                if (Passed(was, phase, Over)) Splash(handL);
                if (Passed(was, phase, Mathf.Repeat(Over + 0.5f, 1f))) Splash(handR);
            }
        }

        static bool Passed(float a, float b, float mark) => a <= b ? a < mark && b >= mark : a < mark || b >= mark;

        void Splash(Transform hand)
        {
            Vector3 at = hand != null ? hand.position : transform.position;
            if (at.y < water - 0.6f) return;               // under the sea: no splash
            GameSound.SoundOut.Play(GameSound.SoundBank.PickFirst("Foot/Water/walk"), at, GameSound.Bus.Footsteps, 0.55f, 0.1f, 0.2f, 1f, 20f);
        }

        void Take(Transform rider)
        {
            figure = rider;
            if (!figure.gameObject.activeSelf) figure.gameObject.SetActive(true);
            FindBones();
            if (head != null) { headScale = head.localScale; }
            shown = true;
            crawl = 0f;
        }

        void FindBones()
        {
            var anim = figure.GetComponentInChildren<Animator>();
            armL = Bone(anim, HumanBodyBones.LeftUpperArm, "upperarm_l");
            foreL = Bone(anim, HumanBodyBones.LeftLowerArm, "lowerarm_l");
            handL = Bone(anim, HumanBodyBones.LeftHand, "hand_l");
            armR = Bone(anim, HumanBodyBones.RightUpperArm, "upperarm_r");
            foreR = Bone(anim, HumanBodyBones.RightLowerArm, "lowerarm_r");
            handR = Bone(anim, HumanBodyBones.RightHand, "hand_r");
            head = Bone(anim, HumanBodyBones.Head, "head");
        }

        Transform Bone(Animator anim, HumanBodyBones id, string name)
        {
            if (anim != null && anim.isHuman)
            {
                var t = anim.GetBoneTransform(id);
                if (t != null) return t;
            }
            foreach (var t in figure.GetComponentsInChildren<Transform>(true))
                if (t.name == name) return t;
            return null;
        }

        /// <summary>Puts the figure away again; also called before the rider is seated on a horse.</summary>
        public void Release()
        {
            if (!shown) return;
            shown = false;
            if (head != null) head.localScale = headScale;
            if (figure != null) figure.gameObject.SetActive(false);
            figure = null;
        }

        void OnDisable() { Release(); }

        void LateUpdate()
        {
            if (!shown) return;
            // Out of the water, on a horse, in a story scene: whoever stopped calling Swim, the figure goes.
            if (figure == null || view == null || Time.frameCount - heardAt > 2) { Release(); return; }
            Pose(view.position, Quaternion.Euler(0f, yaw, 0f) * Vector3.forward);
        }

        /// <summary>For editor stills (RiderShots): this figure posed under an eye at that point of the stroke.</summary>
        public void PoseForStill(Transform rider, Vector3 eye, Vector3 fwd, float at, float moving)
        {
            figure = rider;
            FindBones();
            phase = at;
            crawl = moving;
            Pose(eye, fwd);
        }

        void Pose(Vector3 eye, Vector3 fwd)
        {
            if (armL == null || armR == null || foreL == null || foreR == null || handL == null || handR == null) return;
            if (head != null) head.localScale = Vector3.one * 0.001f;       // the view is where the head is
            Vector3 up = Vector3.up, right = Vector3.Cross(up, fwd);
            // Face down in the water, the shoulders just behind and under the eye.
            figure.rotation = Quaternion.LookRotation(fwd, up) * Quaternion.Euler(78f, 0f, 0f);
            figure.position += eye - up * 0.24f - fwd * 0.06f - (armL.position + armR.position) * 0.5f;
            Arm(armL, foreL, handL, phase, -1f, fwd, right, up);
            Arm(armR, foreR, handR, Mathf.Repeat(phase + 0.5f, 1f), 1f, fwd, right, up);
        }

        void Arm(Transform upper, Transform lower, Transform end, float t, float side, Vector3 fwd, Vector3 right, Vector3 up)
        {
            float reach = Vector3.Distance(upper.position, lower.position) + Vector3.Distance(lower.position, end.position);
            Vector3 outward = right * side;
            // The crawl: the hand goes round the shoulder, from the hip over the water to the front (185 to 0 degrees),
            // then down and back under it (0 to -175).
            bool over = t < Over;
            float k = over ? t / Over : (t - Over) / (1f - Over);
            float s = Mathf.SmoothStep(0f, 1f, k);
            float angle = (over ? Mathf.Lerp(185f, 0f, s) : Mathf.Lerp(0f, -175f, s)) * Mathf.Deg2Rad;
            float bend = Mathf.Sin(Mathf.PI * k);
            float r = reach * (0.97f - (over ? 0.28f : 0.2f) * bend);
            Vector3 stroke = (fwd * Mathf.Cos(angle) + up * Mathf.Sin(angle)) * r + outward * (0.14f * Mathf.Abs(Mathf.Sin(angle)) - 0.05f);
            Vector3 strokePole = over ? up + outward * 0.7f : outward + up * 0.4f;
            // Holding still: both hands sweep out and in, level, just at the surface in front.
            float w = t * Mathf.PI * 2f + (side > 0f ? Mathf.PI : 0f);
            Vector3 scull = fwd * (reach * 0.82f) + outward * (0.04f + 0.10f * Mathf.Sin(w)) + up * (0.02f + 0.03f * Mathf.Cos(w));
            Vector3 scullPole = outward - up * 0.5f;
            Reach(upper, lower, end, upper.position + Vector3.Lerp(scull, stroke, crawl), Vector3.Lerp(scullPole, strokePole, crawl));
        }

        /// <summary>Two-bone reach: bends upper and lower so end reaches target, the elbow toward pole.</summary>
        static void Reach(Transform upper, Transform lower, Transform end, Vector3 target, Vector3 pole)
        {
            for (int pass = 0; pass < 2; pass++)               // a second pass settles rigs with twist bones
            {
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
                lower.rotation = Quaternion.FromToRotation(end.position - lower.position, s + dir * d - lower.position) * lower.rotation;
            }
        }
    }
}
