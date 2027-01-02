using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// Guests at the sidewalk cafes (B2130; the cafe stills showed bare tables with nobody at them). The scene build
    /// (CityLifeBuild.CafeGuests) lists the chairs that may have someone in them, about half of all, and builds a small
    /// pool of guests. This one script moves the pool to the chairs nearest you, twice a second and only where you
    /// cannot see it happen (past the distance they are drawn to, or outside the camera's view), and seats each one:
    /// hips on the chair, feet on the paving under the table, one hand by the cup.
    /// A chair with a guest is taken (World.SeatSpot.takenBy), so the Sit button skips it; every other chair is free.
    /// Cafes are open from 7:30 AM to 9:30 PM. Devices with 3 GB or less, and any device while the heat guard runs the
    /// lighter setting, have half the guests. Someone out of view costs nothing: no animation and no posing.
    /// The same pool rests on the city's benches (B2351; every one stood empty): along the sidewalks, in the parks, around
    /// the Central Park fountain and beside the playground, where they watch the children. One sits at an end of a bench,
    /// so the other end is free for you.
    /// </summary>
    [DefaultExecutionOrder(50)]           // after RelaxedPose, which loosens the fingers
    public class CityCafe : MonoBehaviour
    {
        public CityLife life;
        [Tooltip("The chairs that may have a guest: the middle of the seat's top, facing the table.")]
        public global::World.SeatSpot[] chairs = new global::World.SeatSpot[0];
        [Tooltip("The pool, switched off until a chair near you takes one.")]
        public Animator[] guests = new Animator[0];
        [Tooltip("For a place on a bench: how far behind it, and over it, a hand lies on the top of the bench's back. Zero for a cafe chair.")]
        public Vector2[] benchBack = new Vector2[0];
        [Tooltip("The guests in skirts, who take the cafe chairs only: a stiff skirt hangs through a bench's slats.")]
        public bool[] skirts = new bool[0];

        public const float Shown = 46f, Open = 7.5f, Close = 21.5f;
        const float Tick = 0.5f;
        /// <summary>The table's top over the sidewalk, and its middle ahead of the chair's.</summary>
        const float TableTop = 0.76f, ToTable = 0.62f;

        int[] chairOf;          // for each guest: the chair they sit on, or -1
        Transform[] head;
        float tickAt;
        Vector3 lastMe;
        bool lowMemory, first = true;

        void Awake()
        {
            Ready();
            lowMemory = SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200;
            foreach (var g in guests) if (g != null) g.gameObject.SetActive(false);
        }

        void Ready()
        {
            if (chairOf != null && chairOf.Length == guests.Length) return;
            chairOf = new int[guests.Length];
            for (int i = 0; i < chairOf.Length; i++) chairOf[i] = -1;
        }

        void Update()
        {
            if (Time.time < tickAt) return;
            tickAt = Time.time + Tick;
            long t0 = DeviceFit.ScriptClock.Start();
            try { Tend(); } finally { DeviceFit.ScriptClock.Stop(DeviceFit.ScriptClock.Walkers, t0); }
        }

        void Tend()
        {
            var cam = Camera.main;
            if (cam == null || chairs.Length == 0) return;
            Vector3 me = cam.transform.position;
            bool fresh = first || CityLife.Flat(me - lastMe).sqrMagnitude > 30f * 30f;          // you arrived: fill the tables while the screen is dark
            first = false;
            lastMe = me;
            float hour = Ranch.RanchClock.Instance != null ? Ranch.RanchClock.Instance.hour : 12f;
            bool open = hour >= Open && hour < Close && Ranch.RanchClock.Overcast < 0.4f;          // nobody sits out in the rain or snow (B2356)
            int cap = lowMemory || DeviceFit.HeatGuard.Lighter ? (guests.Length + 1) / 2 : guests.Length;
            int free = 0;
            for (int k = 0; k < guests.Length; k++)
            {
                if (chairOf[k] >= 0)
                {
                    Vector3 at = chairs[chairOf[k]] != null && chairs[chairOf[k]].isActiveAndEnabled ? chairs[chairOf[k]].transform.position : me + Vector3.one * 999f;
                    float d2 = (at - me).sqrMagnitude;
                    bool unseen = d2 > Shown * Shown || !CityLife.Seen(cam, at, Shown + 10f);
                    if (d2 > (Shown + 14f) * (Shown + 14f) || ((!open || k >= cap) && unseen)) Leave(k);
                }
                if (chairOf[k] < 0 && k < cap) free++;
            }
            if (!open || free == 0 || life == null || !life.InCity(me)) return;
            for (int k = 0; k < cap; k++)
            {
                if (chairOf[k] >= 0 || guests[k] == null) continue;
                bool skirt = k < skirts.Length && skirts[k];
                int c = Nearest(me, cam, fresh, skirt);
                if (c < 0 && skirt) continue;                                                  // a bench may still have room for the next one
                if (c < 0) break;
                Seat(k, c);
            }
        }

        /// <summary>The free chair nearest you where nobody would see a guest appear.</summary>
        int Nearest(Vector3 me, Camera cam, bool fresh, bool skirt)
        {
            int best = -1; float bestD = (Shown + 10f) * (Shown + 10f);
            for (int i = 0; i < chairs.Length; i++)
            {
                var c = chairs[i];
                if (c == null || c.takenBy != null || (skirt && OnBench(i)) || !c.isActiveAndEnabled) continue;
                Vector3 p = c.transform.position;
                float d2 = CityLife.Flat(p - me).sqrMagnitude;
                if (d2 >= bestD || d2 < 9f) continue;                                          // never beside you, or onto the chair you sit on
                if (!fresh && d2 < Shown * Shown && CityLife.Seen(cam, p, Shown + 10f)) continue;
                best = i; bestD = d2;
            }
            return best;
        }

        bool OnBench(int c) => c < benchBack.Length && benchBack[c] != Vector2.zero;

        void Seat(int k, int c)
        {
            chairOf[k] = c;
            chairs[c].takenBy = guests[k].gameObject;
            guests[k].transform.SetPositionAndRotation(chairs[c].transform.position - Vector3.up * chairs[c].height, chairs[c].transform.rotation);
            guests[k].enabled = true;
            guests[k].gameObject.SetActive(true);
            guests[k].Update(0f);
            if (guests[k].TryGetComponent(out People.RelaxedPose loose)) loose.ApplyNow();   // stills have no player loop to do it (B2315)
            Pose(k, Time.time);
        }

        void Leave(int k)
        {
            if (chairOf[k] >= 0 && chairs[chairOf[k]] != null && chairs[chairOf[k]].takenBy == guests[k].gameObject) chairs[chairOf[k]].takenBy = null;
            chairOf[k] = -1;
            if (guests[k] != null) guests[k].gameObject.SetActive(false);
        }

        void LateUpdate()
        {
            var cam = Camera.main;
            for (int k = 0; k < guests.Length; k++)
            {
                if (chairOf[k] < 0 || guests[k] == null) continue;
                bool seen = CityLife.Seen(cam, guests[k].transform.position + Vector3.up * 0.8f, Shown + 4f);
                // The pose is worked out afresh over the idle each frame, so never pose a body the animator did not just move.
                if (seen && guests[k].enabled) Pose(k, Time.time);
                else if (seen != guests[k].enabled) guests[k].enabled = seen;
            }
        }

        /// <summary>Seated at the table: hips on the chair, feet back under it, the right hand round the cup and the left
        /// forearm on the table's edge, or both hands in the lap; now and then a look along the street.</summary>
        void Pose(int k, float t)
        {
            if (OnBench(chairOf[k])) { Rest(k, chairOf[k], t); return; }
            var a = guests[k]; var chair = chairs[chairOf[k]].transform;
            Transform tr = a.transform;
            Vector3 f = chair.forward, r = chair.right, up = Vector3.up, seat = chair.position;
            float walk = seat.y - 0.46f, s = tr.lossyScale.y;
            tr.rotation = chair.rotation;
            Transform thigh = a.GetBoneTransform(HumanBodyBones.LeftUpperLeg), other = a.GetBoneTransform(HumanBodyBones.RightUpperLeg);
            Transform shin = a.GetBoneTransform(HumanBodyBones.LeftLowerLeg), foot = a.GetBoneTransform(HumanBodyBones.LeftFoot), spine = a.GetBoneTransform(HumanBodyBones.Spine);
            if (thigh == null || other == null || shin == null || foot == null) return;
            Vector3 hip = seat + up * (0.095f * s) - f * 0.05f;
            tr.position += hip - (thigh.position + other.position) * 0.5f;
            bool cup = k % 3 != 2;
            if (spine != null) spine.rotation = Quaternion.AngleAxis(cup ? 7f : -4f, r) * spine.rotation;          // leaning in over the cup, or back in the chair
            float thighLong = Vector3.Distance(thigh.position, shin.position);
            for (int i = 0; i < 2; i++)
            {
                bool left = i == 0;
                float sd = left ? -1f : 1f;
                // Feet flat on the paving a little behind the knees, one a bit farther forward, clear of the table's foot.
                Vector3 to = hip + f * (thighLong * 0.99f - 0.10f + (left == (k % 2 == 0) ? 0.05f : 0f)) + r * (sd * 0.115f * s);
                to.y = walk + 0.095f * s;
                CityPlay.IK(a.GetBoneTransform(left ? HumanBodyBones.LeftUpperLeg : HumanBodyBones.RightUpperLeg),
                            a.GetBoneTransform(left ? HumanBodyBones.LeftLowerLeg : HumanBodyBones.RightLowerLeg),
                            a.GetBoneTransform(left ? HumanBodyBones.LeftFoot : HumanBodyBones.RightFoot), to, f + up * 0.9f + r * (sd * 0.05f));
                var sole = a.GetBoneTransform(left ? HumanBodyBones.LeftFoot : HumanBodyBones.RightFoot);
                var toe = a.GetBoneTransform(left ? HumanBodyBones.LeftToes : HumanBodyBones.RightToes);
                if (toe != null) sole.rotation = Quaternion.FromToRotation(toe.position - sole.position, f * 0.13f + r * (sd * 0.03f) - up * (0.098f * s)) * sole.rotation;
                Vector3 top = seat + f * ToTable; top.y = walk + TableTop;
                if (cup && !left)                                                                                 // round the cup, 20 cm this side of the middle
                {
                    BusInside.Arm(a, false, top - f * 0.315f + r * 0.085f + up * 0.045f, -up * 0.5f - f * 0.5f + r, f * 1f - r * 0.35f + up * 0.05f, -up + r * 0.25f);
                    BusInside.Grip(a, false, 22f, 60f, 85f);
                }
                else if (cup) BusInside.Arm(a, true, top - f * 0.26f - r * 0.13f + up * 0.035f, -up * 0.5f - f * 0.5f - r, f * 0.35f + r - up * 0.04f, f - r * 0.35f);
                else BusInside.Arm(a, left, hip + f * (thighLong * 0.5f) + r * (sd * 0.05f * s) + up * (0.105f * s), -up * 0.4f - f + r * (sd * 0.5f), f + up * 0.05f - r * (sd * 0.5f), r * sd);
            }
            if (head == null || head.Length != guests.Length) head = new Transform[guests.Length];
            if (head[k] == null) head[k] = a.GetBoneTransform(HumanBodyBones.Head);
            if (head[k] == null) return;
            // Looks across the table most of the time, and along the street for some seconds now and then.
            float w = t * 0.21f + k * 1.7f, turn = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.45f, 0.8f, Mathf.Sin(w)));
            head[k].rotation = Quaternion.AngleAxis(turn * (k % 2 == 0 ? 38f : -34f) + 5f * Mathf.Sin(t * 0.47f + k), up) * Quaternion.AngleAxis(cup ? 4f : 0f, r) * head[k].rotation;
        }

        /// <summary>Resting on a bench (B2351), in one of three ways that go with the place: leaning back with the hands on the
        /// legs, leaning forward with the forearms on the legs and the hands together, or an arm along the top of the bench's
        /// back and a foot stretched out. Worked out in Blender on these bodies and both kinds of bench.</summary>
        void Rest(int k, int c, float t)
        {
            var a = guests[k]; var place = chairs[c].transform;
            Transform tr = a.transform;
            tr.rotation = place.rotation;
            Vector3 f = place.forward, r = place.right, up = Vector3.up, seat = place.position;
            float s = tr.lossyScale.y, walk = seat.y - chairs[c].height;
            Transform thigh = a.GetBoneTransform(HumanBodyBones.LeftUpperLeg), other = a.GetBoneTransform(HumanBodyBones.RightUpperLeg);
            Transform shin = a.GetBoneTransform(HumanBodyBones.LeftLowerLeg), spine = a.GetBoneTransform(HumanBodyBones.Spine), chest = a.GetBoneTransform(HumanBodyBones.Chest);
            if (thigh == null || other == null || shin == null) return;
            int way = c % 3;
            // The free end of the bench, where the arm lies along the back: +1 on the sitter's right.
            var bench = chairs[c].model;
            float free = bench != null && Vector3.Dot(bench.position - seat, r) < 0f ? -1f : 1f;
            Vector3 hip = seat + up * (0.095f * s) - f * 0.05f;
            tr.position += hip - (thigh.position + other.position) * 0.5f;
            float lean = way == 1 ? 24f : way == 0 ? -8f : -9f;                                     // + is forward
            if (spine != null) spine.rotation = Quaternion.AngleAxis(chest != null ? lean * 0.6f : lean, r) * spine.rotation;
            if (chest != null) chest.rotation = Quaternion.AngleAxis(lean * 0.4f, r) * chest.rotation;
            float thighLong = Vector3.Distance(thigh.position, shin.position);
            for (int i = 0; i < 2; i++)
            {
                bool left = i == 0;
                float sd = left ? -1f : 1f;
                bool inner = sd == free;                                                            // the side toward the free end
                float ahead = way == 0 ? (inner ? 0.10f : 0.03f) : way == 1 ? (inner ? -0.08f : -0.03f) : (inner ? 0.20f : 0f);
                float wide = way == 0 ? 0.115f : way == 1 ? 0.17f : 0.13f;
                Vector3 to = hip + f * (thighLong * 0.99f + ahead) + r * (sd * wide * s);
                to.y = walk + 0.095f * s;
                var foot = a.GetBoneTransform(left ? HumanBodyBones.LeftFoot : HumanBodyBones.RightFoot);
                CityPlay.IK(a.GetBoneTransform(left ? HumanBodyBones.LeftUpperLeg : HumanBodyBones.RightUpperLeg),
                            a.GetBoneTransform(left ? HumanBodyBones.LeftLowerLeg : HumanBodyBones.RightLowerLeg), foot, to, f + up * 0.9f + r * (sd * (way == 1 ? 0.25f : 0.05f)));
                var toe = a.GetBoneTransform(left ? HumanBodyBones.LeftToes : HumanBodyBones.RightToes);
                if (toe != null && foot != null) foot.rotation = Quaternion.FromToRotation(toe.position - foot.position, f * 0.13f + r * (sd * 0.03f) - up * (0.098f * s)) * foot.rotation;
                if (way == 1)
                {
                    BusInside.Arm(a, left, hip + f * (thighLong * 0.84f) + r * (sd * 0.075f * s) + up * (0.125f * s), -up * 0.6f - f * 0.3f + r * (sd * 0.8f),
                                  f * 0.75f - up * 0.45f - r * (sd * 0.55f), r * (sd * 0.3f) - up);
                    BusInside.Grip(a, left, 25f, 45f, 40f);
                }
                else if (way == 2 && inner)
                {
                    BusInside.Arm(a, left, seat - f * benchBack[c].x + up * benchBack[c].y + r * (sd * 0.63f * s), -up * 0.5f - f, r * sd - up * 0.25f + f * 0.12f, -f - up * 0.3f);
                    BusInside.Grip(a, left, 20f, 30f, 25f);
                }
                else BusInside.Arm(a, left, hip + f * (thighLong * (way == 2 ? 0.55f : 0.5f)) + r * (sd * 0.085f * s) + up * (0.105f * s), -up * 0.4f - f + r * (sd * 0.7f),
                                   f + up * 0.05f - r * (sd * (way == 2 ? 0.25f : 0.4f)), r * sd);
            }
            if (head == null || head.Length != guests.Length) head = new Transform[guests.Length];
            if (head[k] == null) head[k] = a.GetBoneTransform(HumanBodyBones.Head);
            if (head[k] == null) return;
            // Looks straight ahead most of the time, level whichever way they lean, and to one side for some seconds now and then.
            float turn = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.4f, 0.8f, Mathf.Sin(t * 0.17f + c * 1.3f)));
            head[k].rotation = Quaternion.AngleAxis(turn * (c % 2 == 0 ? 36f : -36f) + 6f * Mathf.Sin(t * 0.39f + k), up) * Quaternion.AngleAxis(-lean * 0.75f, r) * head[k].rotation;
        }

        /// <summary>For the build's stills (nothing runs in the editor): the chairs nearest a point take the pool.</summary>
        public void FillAround(Vector3 at)
        {
            Ready();
            ClearAll();
            for (int k = 0; k < guests.Length; k++)
            {
                int best = -1; float d = 30f * 30f;
                for (int i = 0; i < chairs.Length; i++)
                {
                    if (chairs[i] == null || chairs[i].takenBy != null || (OnBench(i) && k < skirts.Length && skirts[k])) continue;
                    float q = (chairs[i].transform.position - at).sqrMagnitude;
                    if (q < d) { d = q; best = i; }
                }
                if (best < 0 || guests[k] == null) continue;
                guests[k].gameObject.SetActive(true);
                guests[k].Rebind();
                guests[k].Update(0f);
                Seat(k, best);
            }
        }

        public void ClearAll()
        {
            Ready();
            for (int k = 0; k < guests.Length; k++) Leave(k);
        }

        void OnDisable() { if (chairOf != null) ClearAll(); }
    }
}
