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
    /// It waits for the bus on the shelters' benches too (B2383), and sells and buys at the pretzel carts (B2384).
    /// And it picnics on the parks' lawns (B2377), two to a blanket: the blanket is there while somebody is on it. A place on a
    /// blanket is no seat, so its SeatSpot stays switched off and the Sit button never offers it.
    /// </summary>
    [DefaultExecutionOrder(50)]           // after RelaxedPose, which loosens the fingers
    public class CityCafe : MonoBehaviour
    {
        public CityLife life;
        [Tooltip("The chairs that may have a guest: the middle of the seat's top, facing the table.")]
        public global::World.SeatSpot[] chairs = new global::World.SeatSpot[0];
        [Tooltip("The pool, switched off until a chair near you takes one.")]
        public Animator[] guests = new Animator[0];
        [Tooltip("For a place on a bench: how far behind it, and over it, a hand lies on the top of the bench's back; below zero for a bus shelter's bench, with the glass right behind. Zero for a cafe chair.")]
        public Vector2[] benchBack = new Vector2[0];
        [Tooltip("For a place on a picnic blanket: 1 sits with the knees drawn up, 2 leans back on the hands; minus when the blanket's middle is on the sitter's left. 3 sells at a pretzel cart and 4 buys there, both on their feet. Zero for a seat.")]
        public int[] picnic = new int[0];
        [Tooltip("The guests in skirts, who take the cafe chairs only: a stiff skirt hangs through a bench's slats.")]
        public bool[] skirts = new bool[0];
        [Tooltip("The guests in business clothes, who do not sell pretzels.")]
        public bool[] suits = new bool[0];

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
                    Vector3 at = There(chairOf[k]) ? chairs[chairOf[k]].transform.position : me + Vector3.one * 999f;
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
                int c = Nearest(me, cam, fresh, k);
                if (c < 0) continue;                                                           // there may still be a place that suits the next one
                Seat(k, c);
            }
        }

        /// <summary>The free chair nearest you where nobody would see a guest appear.</summary>
        int Nearest(Vector3 me, Camera cam, bool fresh, int k)
        {
            int best = -1; float most = (Shown + 10f) * (Shown + 10f), bestD = most;
            for (int i = 0; i < chairs.Length; i++)
            {
                var c = chairs[i];
                if (!There(i) || c.takenBy != null || !Suits(k, i)) continue;
                Vector3 p = c.transform.position;
                float d2 = CityLife.Flat(p - me).sqrMagnitude;
                if (d2 >= most || d2 * First(i) >= bestD || d2 < 9f) continue;                                          // never beside you, or onto the chair you sit on
                if (!fresh && d2 < Shown * Shown && CityLife.Seen(cam, p, Shown + 10f)) continue;
                best = i; bestD = d2 * First(i);
            }
            return best;
        }

        bool OnBench(int c) => c < benchBack.Length && benchBack[c] != Vector2.zero;
        bool OnLawn(int c) => c < picnic.Length && picnic[c] != 0 && picnic[c] < 3;
        bool AtCart(int c) => c < picnic.Length && picnic[c] >= 3;
        /// <summary>Whether this guest may take this place. A customer comes only to a cart with its seller, whose place is the one before.</summary>
        bool Suits(int k, int c) => !(k < skirts.Length && skirts[k] && (OnBench(c) || OnLawn(c))) && !(k < suits.Length && suits[k] && AtCart(c) && picnic[c] == 3) && !(c > 0 && AtCart(c) && picnic[c] == 4 && (chairs[c - 1] == null || chairs[c - 1].takenBy == null));
        /// <summary>A pretzel cart's seller comes before guests who only sit about, so that few carts stand alone.</summary>
        float First(int c) => AtCart(c) && picnic[c] == 3 ? 0.2f : 1f;
        /// <summary>The place is loaded and showing (the SeatSpot of a picnic or a pretzel cart is always switched off).</summary>
        bool There(int c) => chairs[c] != null && (OnLawn(c) || AtCart(c) ? chairs[c].gameObject.activeInHierarchy : chairs[c].isActiveAndEnabled);

        /// <summary>A blanket lies on the lawn while somebody sits on it, and whoever sits there can't be walked through.</summary>
        void Spread(int c, bool taken)
        {
            if (!OnLawn(c) && !AtCart(c) || chairs[c] == null) return;
            if (chairs[c].TryGetComponent(out Collider solid)) solid.enabled = taken;
            if (AtCart(c)) return;
            var cloth = chairs[c].model;
            if (cloth == null || !cloth.TryGetComponent(out Renderer shown)) return;
            bool any = taken;
            for (int i = 0; i < chairs.Length && !any; i++) any = i != c && chairs[i] != null && chairs[i].model == cloth && chairs[i].takenBy != null;
            shown.enabled = any;
        }

        void Seat(int k, int c)
        {
            chairOf[k] = c;
            chairs[c].takenBy = guests[k].gameObject;
            Spread(c, true);
            guests[k].transform.SetPositionAndRotation(chairs[c].transform.position - Vector3.up * chairs[c].height, chairs[c].transform.rotation);
            guests[k].enabled = true;
            guests[k].gameObject.SetActive(true);
            guests[k].Update(0f);
            if (guests[k].TryGetComponent(out People.RelaxedPose loose)) loose.ApplyNow();   // stills have no player loop to do it (B2315)
            Pose(k, Time.time);
        }

        void Leave(int k)
        {
            if (chairOf[k] >= 0 && chairs[chairOf[k]] != null && guests[k] != null && chairs[chairOf[k]].takenBy == guests[k].gameObject)
            {
                chairs[chairOf[k]].takenBy = null;
                Spread(chairOf[k], false);
            }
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
            if (OnLawn(chairOf[k])) { Picnic(k, chairOf[k], t); return; }
            if (AtCart(chairOf[k])) { Stand(k, chairOf[k], t); return; }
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
            bool glass = benchBack[c].x < 0f;                                                       // a bus shelter: no back to lay an arm along, and less room to lean
            int way = glass ? c % 2 : c % 3;
            // The free end of the bench, where the arm lies along the back: +1 on the sitter's right.
            var bench = chairs[c].model;
            float free = bench != null && Vector3.Dot(bench.position - seat, r) < 0f ? -1f : 1f;
            Vector3 hip = seat + up * (0.095f * s) - f * (glass ? -0.02f : 0.05f);
            tr.position += hip - (thigh.position + other.position) * 0.5f;
            float lean = way == 1 ? 24f : way == 0 ? (glass ? -3f : -8f) : -9f;                                     // + is forward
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

        /// <summary>At a pretzel cart (B2384), selling or buying: on their feet in the usual idle, looking at each other, and the seller now
        /// and then along the street.</summary>
        void Stand(int k, int c, float t)
        {
            guests[k].transform.SetPositionAndRotation(chairs[c].transform.position, chairs[c].transform.rotation);
            if (head == null || head.Length != guests.Length) head = new Transform[guests.Length];
            if (head[k] == null) head[k] = guests[k].GetBoneTransform(HumanBodyBones.Head);
            if (head[k] == null) return;
            float away = picnic[c] == 3 ? Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.35f, 0.8f, Mathf.Sin(t * 0.23f + c * 1.7f))) : 0f;
            head[k].rotation = Quaternion.AngleAxis(away * (c % 2 == 0 ? 42f : -42f) + 4f * Mathf.Sin(t * 0.41f + k), Vector3.up) * head[k].rotation;
        }

        /// <summary>On a blanket (B2377): the knees drawn up and the arms around them, or leaning back on both hands with one leg
        /// stretched out. They look at each other, and away now and then. Worked out in Blender on these bodies.</summary>
        void Picnic(int k, int c, float t)
        {
            var a = guests[k]; var place = chairs[c].transform;
            Transform tr = a.transform;
            tr.rotation = place.rotation;
            Vector3 f = place.forward, r = place.right, up = Vector3.up, lawn = place.position;
            float s = tr.lossyScale.y, side = picnic[c] < 0 ? -1f : 1f;                              // +1: the other one is on the right
            bool back = Mathf.Abs(picnic[c]) == 2;
            Transform thigh = a.GetBoneTransform(HumanBodyBones.LeftUpperLeg), other = a.GetBoneTransform(HumanBodyBones.RightUpperLeg);
            Transform shin = a.GetBoneTransform(HumanBodyBones.LeftLowerLeg), shin2 = a.GetBoneTransform(HumanBodyBones.RightLowerLeg), ankle = a.GetBoneTransform(HumanBodyBones.LeftFoot);
            Transform spine = a.GetBoneTransform(HumanBodyBones.Spine), chest = a.GetBoneTransform(HumanBodyBones.Chest);
            if (thigh == null || other == null || shin == null || shin2 == null || ankle == null) return;
            Vector3 hip = lawn + up * (0.105f * s);
            tr.position += hip - (thigh.position + other.position) * 0.5f;
            float lean = back ? -20f : 14f;                                                         // + is forward
            if (spine != null) spine.rotation = Quaternion.AngleAxis(chest != null ? lean * 0.6f : lean, r) * spine.rotation;
            if (chest != null) chest.rotation = Quaternion.AngleAxis(lean * 0.4f, r) * chest.rotation;
            float leg = Vector3.Distance(thigh.position, shin.position) + Vector3.Distance(shin.position, ankle.position);
            for (int i = 0; i < 2; i++)
            {
                bool left = i == 0;
                float sd = left ? -1f : 1f;
                bool inner = sd == side, flat = !back || inner;                                     // the leg away from the other one is stretched out
                Vector3 to = flat ? hip + f * (leg * (back ? 0.58f : 0.60f) + (inner ? 0.03f : 0f)) + r * (sd * (back ? 0.11f : 0.10f) * s)
                                  : hip + f * (leg * 0.975f) + r * (sd * 0.13f * s);
                to.y = lawn.y + (flat ? 0.095f : 0.062f) * s;
                var foot = a.GetBoneTransform(left ? HumanBodyBones.LeftFoot : HumanBodyBones.RightFoot);
                CityPlay.IK(a.GetBoneTransform(left ? HumanBodyBones.LeftUpperLeg : HumanBodyBones.RightUpperLeg),
                            a.GetBoneTransform(left ? HumanBodyBones.LeftLowerLeg : HumanBodyBones.RightLowerLeg), foot, to, up + f * 0.3f + r * (sd * (flat ? 0.06f : 0.2f)));
                var toe = a.GetBoneTransform(left ? HumanBodyBones.LeftToes : HumanBodyBones.RightToes);
                if (toe != null && foot != null)
                    foot.rotation = Quaternion.FromToRotation(toe.position - foot.position, flat ? f * 0.13f + r * (sd * 0.03f) - up * (0.085f * s) : f * 0.07f + up * 0.14f + r * (sd * 0.05f)) * foot.rotation;
            }
            Vector3 knees = (shin.position + shin2.position) * 0.5f;
            for (int i = 0; i < 2; i++)
            {
                bool left = i == 0;
                float sd = left ? -1f : 1f;
                if (back)
                {
                    Vector3 hand = hip - f * (0.40f * s) + r * (sd * 0.30f * s);
                    hand.y = lawn.y + 0.055f * s;
                    BusInside.Arm(a, left, hand, -f * 0.6f + r * (sd * 0.5f), -f * 0.5f + r * (sd * 0.75f) - up * 0.12f, -f * 0.75f - r * (sd * 0.5f));
                    BusInside.Grip(a, left, 6f, 8f, 6f);
                }
                else
                {
                    BusInside.Arm(a, left, knees + f * (0.055f * s) - up * (0.075f * s + (left ? 0f : 0.03f)) + r * (sd * 0.075f * s), r * (sd * 0.9f) - up * 0.45f - f * 0.2f,
                                  f * 0.25f - r * sd - up * 0.12f, -up * 0.9f - f * 0.3f);
                    BusInside.Grip(a, left, 20f, 30f, 25f);
                }
            }
            if (head == null || head.Length != guests.Length) head = new Transform[guests.Length];
            if (head[k] == null) head[k] = a.GetBoneTransform(HumanBodyBones.Head);
            if (head[k] == null) return;
            float away = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.3f, 0.75f, Mathf.Sin(t * 0.19f + c * 1.9f)));
            head[k].rotation = Quaternion.AngleAxis(side * Mathf.Lerp(30f, -14f, away) + 5f * Mathf.Sin(t * 0.43f + k), up) * Quaternion.AngleAxis(-lean * 0.7f + (back ? 4f : 0f), r) * head[k].rotation;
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
                    if (chairs[i] == null || chairs[i].takenBy != null || !Suits(k, i)) continue;
                    float q = (chairs[i].transform.position - at).sqrMagnitude;
                    if (q < 30f * 30f && q * First(i) < d) { d = q * First(i); best = i; }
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
