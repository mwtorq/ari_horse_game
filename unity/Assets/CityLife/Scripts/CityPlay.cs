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
        public Animator[] catchKids = new Animator[0];     // two children on the lawn who throw a ball to each other (B2446)
        public Transform ball;
        public Animator digKid;                            // kneels in the sandbox and fills the pail (B2511)
        public Transform digShovel;
        public Vector3 digAt, digWay = Vector3.forward;    // local: the sand between the knees, and the way the child faces
        public Animator pusher;                           // a parent behind the first swing who pushes the child (B2518)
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
            if (digKid != null && digKid.gameObject.activeSelf != on) digKid.gameObject.SetActive(on);
            if (pusher != null && pusher.gameObject.activeSelf != on) pusher.gameObject.SetActive(on);
            foreach (var a in catchKids) if (a != null && a.gameObject.activeSelf != on) a.gameObject.SetActive(on);
            if (ball != null && ball.gameObject.activeSelf != on) ball.gameObject.SetActive(on);
        }

        float SwingAngle(int i, float t) => swingAmp * (i == 0 ? 1f : 0.8f) * Mathf.Sin(t * SwingRate + i * 1.9f);

        /// <summary>Moves the swings and the seesaw to time t (also used by the editor stills).</summary>
        public void Step(float t, bool still)
        {
            for (int i = 0; i < swings.Length; i++)
                if (swings[i] != null) swings[i].localRotation = Quaternion.Euler(SwingAngle(i, t), 0f, 0f);
            if (seesaw != null) seesaw.localRotation = Quaternion.Euler(0f, 0f, seesawAmp * Mathf.Sin(t * Mathf.PI * 2f / SeesawPeriod));
        }

        People.LivelyFace[] faces;

        /// <summary>Children at play look it (B2509): a smile all the time, a laugh at the best moment.</summary>
        void Mood(int i, Animator kid, float smile, float laugh)
        {
            if (faces == null) faces = new People.LivelyFace[9];
            if (faces[i] == null && !kid.TryGetComponent(out faces[i])) return;
            faces[i].smile = smile; faces[i].laugh = laugh;
        }

        /// <summary>1 now and then, 0 most of the time: no child laughs without a break.</summary>
        static float Merry(float t, int who) => Mathf.Clamp01((Mathf.PerlinNoise(t * 0.19f, 11.3f * who + 0.5f) - 0.42f) * 6f);

        /// <summary>Sits each child on their seat and moves the slide child along their round, at time t.</summary>
        public void Pose(float t)
        {
            for (int i = 0; i < swingKids.Length && i < swingSeats.Length; i++)
            {
                var k = swingKids[i]; var seat = swingSeats[i];
                if (k == null || seat == null || !k.gameObject.activeInHierarchy) continue;
                // Legs out on the way forward, tucked under on the way back.
                // (A turn about x over 0 takes the seat back, so the swing comes forward while the angle falls: the legs went out on
                // the way back until B2518.)
                float v = -Mathf.Cos(t * SwingRate + i * 1.9f);
                Vector3 f = seat.forward, u = seat.up, r = seat.right;
                Vector3 foot = seat.position + f * Mathf.Lerp(0.27f, 0.6f, (v + 1f) * 0.5f) - u * Mathf.Lerp(0.40f, 0.18f, (v + 1f) * 0.5f);
                // Lean back with the legs out going forward, sit up and tuck in coming back (how a child pumps a swing).
                float lean = Mathf.Lerp(-3f, -20f, (v + 1f) * 0.5f);
                Mood(i, k, 0.7f + 0.25f * v, Mathf.Clamp01(v * 1.6f) * Merry(t, i));
                const float grasp = 0.70f;                             // at the ears, elbows bent down in front: held at shoulder height they stuck out behind (B2434)
                Sit(k, seat.position, seat.rotation,
                    foot - r * 0.09f, foot + r * 0.09f, f,
                    seat.position + u * grasp - r * 0.22f, seat.position + u * grasp + r * 0.22f, f * 0.9f - u, lean, r);
                // A fist round each chain, thumb up and knuckles forward.
                for (int s = 0; s < 2; s++)
                    Hold(k, s == 0, seat.position + u * grasp + r * (s == 0 ? -0.22f : 0.22f), f, -u, f * 0.9f - u + r * (s == 0 ? 0.12f : -0.12f), 0.022f, 50f, 120f, 175f);
            }
            if (pusher != null && pusher.gameObject.activeInHierarchy && swings.Length > 0 && swingSeats.Length > 0 && swingSeats[0] != null) Push(t);
            for (int i = 0; i < seesawKids.Length && i < seesawSeats.Length; i++)
            {
                var k = seesawKids[i]; var seat = seesawSeats[i];
                if (k == null || seat == null || !k.gameObject.activeInHierarchy) continue;
                Vector3 f = seat.forward, r = seat.right;
                // This end rises when its side of the plank turns up; lean back going up, forward coming down.
                float side = seesaw != null ? Mathf.Sign(seesaw.InverseTransformPoint(seat.position).x) : 1f;
                float rise = side * Mathf.Cos(t * Mathf.PI * 2f / SeesawPeriod);
                float lean = -10f * rise;
                Mood(2 + i, k, 0.65f + 0.3f * rise, Mathf.Clamp01(rise * 1.6f) * Merry(t, 2 + i));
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
            if (digKid != null && digKid.gameObject.activeInHierarchy) Dig(t);
            if (ball != null && catchKids.Length == 2 && catchKids[0] != null && catchKids[1] != null && catchKids[0].gameObject.activeInHierarchy && catchKids[1].gameObject.activeInHierarchy) Catch(t);
        }

        /// <summary>Where the parent who pushes stands (B2518): this far behind the seat when it hangs still.</summary>
        public const float PushStand = 1.19f;
        readonly Vector3[] pushFeet = new Vector3[2]; readonly Quaternion[] pushTurn = new Quaternion[2];

        /// <summary>Pushes the child on the first swing (B2518): both palms meet the child's back as the swing comes up to them, go
        /// along with it to the turn and a hand's length forward again, and then wait in front of the chest. One foot stands ahead.</summary>
        void Push(float t)
        {
            var k = pusher; var tr = k.transform; var seat = swingSeats[0];
            Vector3 f = Flat(transform.forward).normalized, r = new Vector3(f.z, 0f, -f.x), up = Vector3.up, rest = swings[0].position;
            float ground = tr.position.y;
            // The child's back between the shoulder blades, with the lean that Pose gives it.
            float lean = Mathf.Lerp(3f, 20f, (1f - Mathf.Cos(t * SwingRate)) * 0.5f);
            Vector3 back = seat.position + seat.up * 0.37f - seat.forward * (0.125f + 0.37f * Mathf.Sin(lean * Mathf.Deg2Rad));
            const float Release = -0.72f, Turn = -0.91f;                          // where the palms let go, and where the back is at the turn
            float at = Vector3.Dot(back - rest, f), w = Mathf.SmoothStep(0f, 1f, (at - Release) / 0.5f), touch = Mathf.Min(at, Release);
            float push = Mathf.Clamp01((touch - Turn) / (Release - Turn)) * (1f - w);

            k.applyRootMotion = false;
            k.SetFloat(SpeedId, 0f);
            tr.rotation = Quaternion.LookRotation(f, up);
            Transform[] thigh = { k.GetBoneTransform(HumanBodyBones.LeftUpperLeg), k.GetBoneTransform(HumanBodyBones.RightUpperLeg) }, shin = { k.GetBoneTransform(HumanBodyBones.LeftLowerLeg), k.GetBoneTransform(HumanBodyBones.RightLowerLeg) },
                foot = { k.GetBoneTransform(HumanBodyBones.LeftFoot), k.GetBoneTransform(HumanBodyBones.RightFoot) };
            if (thigh[0] == null || thigh[1] == null || foot[0] == null || foot[1] == null) return;
            Vector3 stand = rest - f * PushStand; stand.y = ground;
            for (int i = 0; i < 2; i++)
            {
                pushFeet[i] = stand + r * (i == 0 ? -0.10f : 0.10f) + f * (i == 0 ? 0.17f : -0.15f) + up * (foot[i].position.y - ground);
                pushTurn[i] = foot[i].rotation;
            }
            // The weight goes forward with the push. The body moves by its hips, and the object itself stays where it is.
            var hips = k.GetBoneTransform(HumanBodyBones.Hips);
            Vector3 mid = (thigh[0].position + thigh[1].position) * 0.5f, go = stand + f * (0.12f * push - 0.03f) - mid;
            go.y = -0.03f;
            if (hips != null) hips.position += go;
            for (int i = 0; i < 2; i++) { IK(thigh[i], shin[i], foot[i], pushFeet[i], f); foot[i].rotation = pushTurn[i]; }
            float bend = 4f + 12f * push;
            var sp = k.GetBoneTransform(HumanBodyBones.Spine); var ch = k.GetBoneTransform(HumanBodyBones.Chest);
            if (sp != null) sp.rotation = Quaternion.AngleAxis(bend * (ch != null ? 0.5f : 1f), r) * sp.rotation;
            if (ch != null) ch.rotation = Quaternion.AngleAxis(bend * 0.5f, r) * ch.rotation;

            float high = Mathf.Lerp(back.y, ground + 1.10f, w), ahead = Mathf.Lerp(touch - 0.045f, 0.33f - PushStand, w);
            Vector3 palm = rest + f * ahead; palm.y = high - 0.06f;
            Vector3 fingers = (up * Mathf.Lerp(0.95f, 0.55f, w) + f * Mathf.Lerp(0.15f, 0.8f, w)).normalized;
            for (int i = 0; i < 2; i++)
            {
                float sd = i == 0 ? -1f : 1f;
                BusInside.Arm(k, i == 0, palm + r * (sd * Mathf.Lerp(0.085f, 0.13f, w)), r * (sd * 0.6f) - up, fingers, r * sd);
                BusInside.Grip(k, i == 0, 8f, 14f, 10f);
            }
            var head = k.GetBoneTransform(HumanBodyBones.Head);
            if (head != null) head.rotation = Quaternion.AngleAxis(8f, r) * head.rotation;
            Mood(8, k, 0.7f, 0.6f * Merry(t, 0));
        }

        // Digging (B2511): the blade goes into the sand, comes up level with a heap on it, swings over the pail, tips and goes back.
        // When (of DigTime), where the blade's tip is (right, up and ahead of the knees), the way it points (up per meter ahead) and its roll.
        public const float DigTime = 3.2f, ShovelLong = 0.27f;
        static readonly (float when, Vector3 tip, float slope, float roll)[] Scoop =
        {
            (0f, new Vector3(0.04f, 0.09f, 0.42f), -1.14f, 0f), (0.22f, new Vector3(0.03f, -0.035f, 0.37f), -1.72f, 0f), (0.42f, new Vector3(0.05f, 0.11f, 0.44f), -0.26f, 0f),
            (0.62f, new Vector3(0.27f, 0.27f, 0.34f), -0.10f, 0f), (0.74f, new Vector3(0.27f, 0.25f, 0.34f), -0.39f, 115f), (0.84f, new Vector3(0.25f, 0.27f, 0.35f), -0.22f, 17f), (1f, new Vector3(0.04f, 0.09f, 0.42f), -1.14f, 0f),
        };

        void Dig(float t)
        {
            var k = digKid; var tr = k.transform;
            // Every fourth scoop the child stops a moment and looks at the work.
            float c = Mathf.Repeat(t, DigTime * 4.5f) / DigTime, s = c < 4f ? Mathf.Repeat(c, 1f) : 0f, pause = Mathf.Clamp01((c - 4f) * 6f) * Mathf.Clamp01((4.5f - c) * 6f);
            Vector3 f = Flat(transform.TransformDirection(digWay)).normalized, r = new Vector3(f.z, 0f, -f.x), up = Vector3.up, o = transform.TransformPoint(digAt);
            k.applyRootMotion = false;
            k.SetFloat(SpeedId, 0f);
            tr.rotation = Quaternion.LookRotation(f, up);
            Transform hips = k.GetBoneTransform(HumanBodyBones.Hips);
            Transform[] thigh = { k.GetBoneTransform(HumanBodyBones.LeftUpperLeg), k.GetBoneTransform(HumanBodyBones.RightUpperLeg) }, shin = { k.GetBoneTransform(HumanBodyBones.LeftLowerLeg), k.GetBoneTransform(HumanBodyBones.RightLowerLeg) },
                foot = { k.GetBoneTransform(HumanBodyBones.LeftFoot), k.GetBoneTransform(HumanBodyBones.RightFoot) }, toes = { k.GetBoneTransform(HumanBodyBones.LeftToes), k.GetBoneTransform(HumanBodyBones.RightToes) };
            if (hips == null || thigh[0] == null || thigh[1] == null || shin[0] == null || foot[0] == null) return;
            // Knees and shins on the sand, the seat a hand over the heels.
            const float Knee = 0.065f, Ankle = 0.075f, Back = 0.07f;           // joint heights over the sand; how far the ankles lie behind the hips
            float a = Vector3.Distance(thigh[0].position, shin[0].position), b = Vector3.Distance(shin[0].position, foot[0].position), ahead = b - Back;
            Vector3 hip = o - f * ahead + up * (Knee + Mathf.Sqrt(Mathf.Max(0.01f, a * a - ahead * ahead)));
            tr.position += hip - (thigh[0].position + thigh[1].position) * 0.5f;
            for (int i = 0; i < 2; i++)
            {
                float sd = i == 0 ? -1f : 1f;
                IK(thigh[i], shin[i], foot[i], new Vector3(hip.x, o.y + Ankle, hip.z) - f * Back + r * (sd * 0.075f), f - up * 0.3f + r * (sd * 0.15f));
                if (foot[i] != null && toes[i] != null) foot[i].rotation = Quaternion.FromToRotation(toes[i].position - foot[i].position, -f - up * 0.12f - r * (sd * 0.2f)) * foot[i].rotation;
            }

            int n = 0;
            while (n < Scoop.Length - 2 && s > Scoop[n + 1].when) n++;
            float u = Mathf.SmoothStep(0f, 1f, (s - Scoop[n].when) / (Scoop[n + 1].when - Scoop[n].when));
            Vector3 tip = Vector3.Lerp(Scoop[n].tip, Scoop[n + 1].tip, u);
            tip = o + r * tip.x + up * tip.y + f * tip.z;
            Vector3 way = (f + up * Mathf.Lerp(Scoop[n].slope, Scoop[n + 1].slope, u)).normalized;

            float lean = Mathf.Lerp(40f + 6f * Mathf.Clamp01(1f - Mathf.Abs(s - 0.2f) * 5f), 30f, pause);
            float turn = 10f * Mathf.SmoothStep(0f, 1f, (s - 0.4f) / 0.2f) * (1f - Mathf.SmoothStep(0f, 1f, (s - 0.84f) / 0.16f));
            var sp = k.GetBoneTransform(HumanBodyBones.Spine); var ch = k.GetBoneTransform(HumanBodyBones.Chest);
            if (sp != null) sp.rotation = Quaternion.AngleAxis(lean * (ch != null ? 0.5f : 1f), r) * sp.rotation;
            if (ch != null) ch.rotation = Quaternion.AngleAxis(turn, up) * Quaternion.AngleAxis(lean * 0.5f, r) * ch.rotation;

            // The right fist round the handle, the other hand resting on the thigh.
            Vector3 grip = tip - way * (ShovelLong - 0.035f), fingers = (way * 0.35f - up * 0.9f - r * 0.25f).normalized;
            BusInside.Arm(k, false, grip - fingers * 0.07f + r * 0.02f, r * 0.7f - f * 0.5f - up * 0.1f, fingers, -way);
            BusInside.Grip(k, false, 50f, 80f, 60f);
            BusInside.Arm(k, true, o - r * 0.10f + up * 0.165f - f * 0.12f, -r * 0.8f - f * 0.3f, (f * 0.9f - up * 0.35f).normalized, -r * 0.9f - up * 0.2f);
            BusInside.Grip(k, true, 10f, 18f, 16f);
            if (digShovel != null) digShovel.SetPositionAndRotation(tip - way * ShovelLong, Quaternion.LookRotation(way, up) * Quaternion.Euler(0f, 0f, Mathf.Lerp(Scoop[n].roll, Scoop[n + 1].roll, u)));

            var head = k.GetBoneTransform(HumanBodyBones.Head);
            if (head != null)
            {
                Vector3 to = tip - head.position;
                float down = Mathf.Atan2(-to.y, Mathf.Max(0.05f, Vector3.Dot(to, f))) * Mathf.Rad2Deg;
                head.rotation = Quaternion.AngleAxis(turn * 1.3f, up) * Quaternion.AngleAxis(Mathf.Lerp(Mathf.Clamp(down - 52f, 0f, 30f), -18f, pause), r) * head.rotation;
            }
            Mood(7, k, Mathf.Lerp(0.3f, 0.9f, pause), 0f);
        }

        // Catch (B2446): one child takes the ball to the chest, swings it down between the knees and tosses it up with both hands;
        // it flies to the other, who reaches for it and does the same. Turn about, Held + Flight seconds each.
        public const float Held = 1.35f, Flight = 0.86f, BallRadius = 0.11f;
        // Where the ball is while a child has it: seconds since the catch, how far out from the chest line and how far under the shoulders.
        static readonly Vector3[] Toss = { new Vector3(0f, 0.37f, 0.10f), new Vector3(0.28f, 0.25f, 0.24f), new Vector3(0.62f, 0.25f, 0.27f), new Vector3(1.02f, 0.27f, 0.56f), new Vector3(1.35f, 0.42f, 0.06f) };

        /// <summary>The held ball's place at s seconds after the catch: x out from the body, y under the shoulders.</summary>
        static Vector2 HeldAt(float s)
        {
            int i = 0;
            while (i < Toss.Length - 2 && s > Toss[i + 1].x) i++;
            float u = Mathf.Clamp01((s - Toss[i].x) / (Toss[i + 1].x - Toss[i].x));
            // Slow at each turning point; the last swing up is at its fastest when the ball leaves the hands.
            u = i == Toss.Length - 2 ? u * u : Mathf.SmoothStep(0f, 1f, u);
            return Vector2.Lerp(new Vector2(Toss[i].y, Toss[i].z), new Vector2(Toss[i + 1].y, Toss[i + 1].z), u);
        }

        void Catch(float t)
        {
            float turn = Held + Flight, c = Mathf.Repeat(t, 2f * turn);
            int has = c < turn ? 0 : 1;
            float s = c - has * turn;                                                              // since this child caught it
            float high = 0f;
            var shoulder = new float[2];
            for (int i = 0; i < 2; i++)
            {
                var a = catchKids[i].GetBoneTransform(HumanBodyBones.LeftUpperArm);
                shoulder[i] = a != null ? a.position.y - catchKids[i].transform.position.y : 1f;
            }
            Vector3 Place(int i, float at)
            {
                Vector2 q = HeldAt(at);
                return catchKids[i].transform.position + catchKids[i].transform.forward * q.x + Vector3.up * (shoulder[i] - q.y);
            }
            Vector3 where;
            if (s <= Held) where = Place(has, s);
            else
            {
                float u = (s - Held) / Flight;
                high = 0.5f * 9.81f * Flight * Flight * u * (1f - u);                              // thrown: falls as things do
                where = Vector3.Lerp(Place(has, Held), Place(1 - has, 0f), u) + Vector3.up * high;
            }
            ball.position = where;
            ball.rotation = catchKids[0].transform.rotation * Quaternion.Euler(t * 140f * (has == 0 ? 1f : -1f), 20f, 0f);
            for (int i = 0; i < 2; i++)
            {
                var k = catchKids[i]; var tr = k.transform;
                k.applyRootMotion = false;
                k.SetFloat(SpeedId, 0f);
                Vector3 f = tr.forward, r = tr.right;
                // Seconds since this child's own catch; the next one comes at 2 turns.
                float mine = i == has ? s : s + turn;
                Mood(5 + i, k, 0.7f, Mathf.Clamp01(2f - Mathf.Abs(mine - 0.5f) * 2.5f) * Merry(t, 5 + i));      // pleased with the catch
                bool holds = mine <= Held;
                float low = holds ? Mathf.Clamp01((HeldAt(mine).y - 0.24f) / 0.32f) : 0f;             // 1 with the ball down between the knees
                float waiting = Mathf.Clamp01((mine - Held) / 0.45f), reach = Mathf.Clamp01((mine - (2f * turn - 0.42f)) / 0.42f);
                float crouch = Mathf.Lerp(0.03f, 0.10f, low), lean = Mathf.Lerp(5f, 21f, low);

                // Hips down, feet where they stand.
                Transform hips = k.GetBoneTransform(HumanBodyBones.Hips), fl = k.GetBoneTransform(HumanBodyBones.LeftFoot), fr = k.GetBoneTransform(HumanBodyBones.RightFoot);
                if (hips == null || fl == null || fr == null) continue;
                Vector3 atL = fl.position, atR = fr.position; Quaternion wayL = fl.rotation, wayR = fr.rotation;
                hips.position -= Vector3.up * crouch * tr.lossyScale.y + f * (crouch * 0.6f);
                IK(k.GetBoneTransform(HumanBodyBones.LeftUpperLeg), k.GetBoneTransform(HumanBodyBones.LeftLowerLeg), fl, atL, f - r * 0.25f);
                IK(k.GetBoneTransform(HumanBodyBones.RightUpperLeg), k.GetBoneTransform(HumanBodyBones.RightLowerLeg), fr, atR, f + r * 0.25f);
                fl.rotation = wayL; fr.rotation = wayR;
                var sp = k.GetBoneTransform(HumanBodyBones.Spine); var ch = k.GetBoneTransform(HumanBodyBones.Chest);
                if (sp != null) sp.rotation = Quaternion.AngleAxis(lean * (ch != null ? 0.5f : 1f), r) * sp.rotation;
                if (ch != null) ch.rotation = Quaternion.AngleAxis(lean * 0.5f, r) * ch.rotation;

                // Both hands on the ball, or held ready for it, closing on it as it arrives.
                Vector2 rest = new Vector2(0.27f, 0.34f);
                Vector3 ready = tr.position + f * rest.x + Vector3.up * (shoulder[i] - rest.y), last = Place(i, Held), first = Place(i, 0f);
                Vector3 mid = holds ? where : reach > 0f ? Vector3.Lerp(ready, first, Mathf.SmoothStep(0f, 1f, reach)) : Vector3.Lerp(last + f * 0.03f, ready, Mathf.SmoothStep(0f, 1f, waiting));
                float open = holds ? 0f : reach > 0f ? 0.05f * (1f - reach * reach) : 0.05f * waiting;
                for (int h = 0; h < 2; h++)
                {
                    bool left = h == 0;
                    float sd = left ? -1f : 1f;
                    // Palms in on the ball's sides, fingers forward and up; down by the knees they point at the ground.
                    Vector3 fingers = (f * 0.8f + Vector3.up * Mathf.Lerp(0.55f, -0.8f, low) - r * (sd * 0.22f)).normalized;
                    Vector3 side = mid + r * (sd * (BallRadius + 0.016f + open));
                    BusInside.Arm(k, left, side - fingers * 0.075f, -Vector3.up - f * 0.35f + r * (sd * 0.55f), fingers, Vector3.Cross(r, fingers));
                    BusInside.Grip(k, left, 14f, 30f, 44f);
                }
                // Eyes on the ball.
                var head = k.GetBoneTransform(HumanBodyBones.Head);
                if (head != null)
                {
                    Vector3 to = where - head.position;
                    float up = Mathf.Atan2(to.y, Mathf.Max(0.15f, Vector3.Dot(to, f))) * Mathf.Rad2Deg;
                    head.rotation = Quaternion.AngleAxis(-Mathf.Clamp(up * 0.7f + lean * 0.7f, -32f, 26f), r) * head.rotation;
                }
            }
        }

        // The slide child's round, 14 s: walk round to the ladder (5 s), climb (2.6 s), sit at the top (1.2 s), slide
        // down (1.8 s), stand up at the bottom (1 s), and start again.
        void Slide(float t)
        {
            var k = slideKid; var tr = k.transform;
            float c = Mathf.Repeat(t, 14f);
            Mood(4, k, c > 6f && c < 8.6f ? 0.3f : 0.75f, c > 9.9f && c < 12.2f ? 1f : 0f);          // busy on the ladder, laughing down the chute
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
