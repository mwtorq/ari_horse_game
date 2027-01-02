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
    /// </summary>
    [DefaultExecutionOrder(50)]           // after RelaxedPose, which loosens the fingers
    public class CityCafe : MonoBehaviour
    {
        public CityLife life;
        [Tooltip("The chairs that may have a guest: the middle of the seat's top, facing the table.")]
        public global::World.SeatSpot[] chairs = new global::World.SeatSpot[0];
        [Tooltip("The pool, switched off until a chair near you takes one.")]
        public Animator[] guests = new Animator[0];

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
            bool open = hour >= Open && hour < Close;
            int cap = lowMemory || DeviceFit.HeatGuard.Lighter ? (guests.Length + 1) / 2 : guests.Length;
            int free = 0;
            for (int k = 0; k < guests.Length; k++)
            {
                if (chairOf[k] >= 0)
                {
                    Vector3 at = chairs[chairOf[k]] != null ? chairs[chairOf[k]].transform.position : me + Vector3.one * 999f;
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
                int c = Nearest(me, cam, fresh);
                if (c < 0) break;
                Seat(k, c);
            }
        }

        /// <summary>The free chair nearest you where nobody would see a guest appear.</summary>
        int Nearest(Vector3 me, Camera cam, bool fresh)
        {
            int best = -1; float bestD = (Shown + 10f) * (Shown + 10f);
            for (int i = 0; i < chairs.Length; i++)
            {
                var c = chairs[i];
                if (c == null || c.takenBy != null) continue;
                Vector3 p = c.transform.position;
                float d2 = CityLife.Flat(p - me).sqrMagnitude;
                if (d2 >= bestD || d2 < 9f) continue;                                          // never beside you, or onto the chair you sit on
                if (!fresh && d2 < Shown * Shown && CityLife.Seen(cam, p, Shown + 10f)) continue;
                best = i; bestD = d2;
            }
            return best;
        }

        void Seat(int k, int c)
        {
            chairOf[k] = c;
            chairs[c].takenBy = guests[k].gameObject;
            guests[k].transform.SetPositionAndRotation(chairs[c].transform.position - Vector3.up * 0.46f, chairs[c].transform.rotation);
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
                    if (chairs[i] == null || chairs[i].takenBy != null) continue;
                    float q = (chairs[i].transform.position - at).sqrMagnitude;
                    if (q < d) { d = q; best = i; }
                }
                if (best < 0 || guests[k] == null) return;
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
