using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// Mucking out (backlog B261; older ask B53 "wheelbarrow less glitchy"). Every stall a horse of yours lives in
    /// gets dirtier each game day; muck shows on the bedding from half a day's worth, and a horse that sleeps a
    /// second day in a filthy stall loses some of its coat's shine. Take the wheelbarrow from beside the manure heap
    /// behind the barn, push it into a dirty stall and muck out (3 XP); it holds three stalls. Empty it on the heap.
    /// The barrow stays where you park it, also in later games.
    /// </summary>
    public partial class BarnChores
    {
        const string DirtKey = "muck_stall_", DirtDayKey = "muck_day", LoadKey = "barrow_load", ParkKey = "barrow_park_";
        const int BarrowHolds = 3;
        const float DirtPerDay = 0.5f, ShowFrom = 0.25f;

        bool pushing;
        int load;
        float tilt, barrowCheckAt;
        RanchStall dirtyNear;

        void StartBarrow()
        {
            if (gear.barrow == null) return;
            load = Mathf.Clamp(RanchStore.GetInt(LoadKey, 0), 0, BarrowHolds);
            if (RanchStore.GetInt(ParkKey + "saved", 0) == 1)
            {
                var p = new Vector3(RanchStore.GetFloat(ParkKey + "x", 0f), 0f, RanchStore.GetFloat(ParkKey + "z", 0f));
                p.y = Ground(p, gear.barrow.position.y);
                gear.barrow.SetPositionAndRotation(p, Quaternion.Euler(0f, RanchStore.GetFloat(ParkKey + "yaw", 0f), 0f));
            }
            var horses = FindObjectsByType<RanchHorse>(FindObjectsSortMode.None);
            // A new game: stalls with a horse in them start with a day's muck to clear.
            if (RanchStore.GetInt(DirtDayKey, 0) == 0)
            {
                foreach (var st in gear.stalls)
                    if (st != null && OwnerOf(st, horses) != null) RanchStore.SetFloat(DirtKey + st.number, DirtPerDay);
                RanchStore.SetInt(DirtDayKey, Day);
            }
            ShowLoad();
            ShowMuck();
        }

        float Dirt(RanchStall st) => RanchStore.GetFloat(DirtKey + st.number, 0f);

        void ShowMuck()
        {
            if (gear.stallMuck == null) return;
            for (int i = 0; i < gear.stallMuck.Length && i < gear.stalls.Length; i++)
                if (gear.stallMuck[i] != null && gear.stalls[i] != null)
                    gear.stallMuck[i].SetActive(Dirt(gear.stalls[i]) >= ShowFrom);
        }

        void ShowLoad()
        {
            if (gear.barrowLoad == null) return;
            gear.barrowLoad.gameObject.SetActive(load > 0);
            gear.barrowLoad.localScale = new Vector3(1f, 0.55f + 0.225f * load, 1f);
        }

        /// <summary>A new morning: each lived-in stall gets dirtier; a horse in a stall left filthy loses shine.</summary>
        void NewDay(int day)
        {
            int last = RanchStore.GetInt(DirtDayKey, day);
            int days = Mathf.Clamp(day - last, 0, 3);
            RanchStore.SetInt(DirtDayKey, day);
            if (days == 0) return;
            var horses = FindObjectsByType<RanchHorse>(FindObjectsSortMode.None);
            string dull = null;
            foreach (var st in gear.stalls)
            {
                if (st == null) continue;
                var owner = OwnerOf(st, horses);
                if (owner == null) continue;
                float d = Dirt(st);
                if (d >= 1f && owner.Needs != null) { owner.Needs.Brush(-0.2f * days); dull = NameOf(owner); }
                RanchStore.SetFloat(DirtKey + st.number, Mathf.Min(1f, d + DirtPerDay * days));
            }
            RanchStore.Flush();
            ShowMuck();
            if (dull != null) Say(dull + "'s stall is filthy and so is " + dull + "'s coat. Muck it out with the wheelbarrow.");
        }

        void UpdateBarrow()
        {
            if (gear.barrow == null) return;
            if (Time.time > barrowCheckAt)
            {
                barrowCheckAt = Time.time + 1f;
                int day = Day;
                if (day != RanchStore.GetInt(DirtDayKey, day)) NewDay(day);
                dirtyNear = null;
                var st = RanchStall.Near(Feet, 2.4f);
                if (st != null && Dirt(st) >= ShowFrom && InReach(st, Feet)) dirtyNear = st;
            }
            if (pushing && (player.Riding || RanchMap.IsOpen)) Park();
            if (!pushing) return;
            Vector3 fwd = player.transform.forward;      // the way you face, not the camera (B1526)
            fwd.y = 0f;
            if (fwd.sqrMagnitude < 0.01f) fwd = transform.forward;
            fwd.Normalize();
            Vector3 at = Feet + fwd * 1.05f;           // the handles beside the hips, where straight arms reach them
            at.y = Ground(at, Feet.y);
            // Handles lifted: the tray tips forward on the wheel, which stays on the ground.
            tilt = Mathf.MoveTowards(tilt, 11f, Time.deltaTime * 40f);
            var rot = Quaternion.LookRotation(fwd, Vector3.up);
            Vector3 wheel = new Vector3(0f, 0f, 0.72f);
            Vector3 lifted = Quaternion.Euler(tilt, 0f, 0f) * wheel;
            gear.barrow.SetPositionAndRotation(at + rot * (wheel - lifted), rot * Quaternion.Euler(tilt, 0f, 0f));
            player.HoldAt(gear.barrow.TransformPoint(new Vector3(-0.29f, 0.48f, -0.97f)), gear.barrow.TransformPoint(new Vector3(0.29f, 0.48f, -0.97f)));
        }

        float Ground(Vector3 at, float fallback)
        {
            float best = float.NegativeInfinity;
            foreach (var hit in Physics.RaycastAll(at + Vector3.up * 1.6f, Vector3.down, 4f, ~0, QueryTriggerInteraction.Ignore))
            {
                if (hit.collider.GetComponentInParent<RanchPlayer>() != null || hit.collider.GetComponentInParent<RanchHorse>() != null) continue;
                if (hit.point.y > best) best = hit.point.y;
            }
            return float.IsNegativeInfinity(best) ? fallback : best;
        }

        void Park()
        {
            pushing = false;
            tilt = 0f;
            var e = gear.barrow.eulerAngles;
            Vector3 p = gear.barrow.position;
            p.y = Ground(p, p.y);
            gear.barrow.SetPositionAndRotation(p, Quaternion.Euler(0f, e.y, 0f));
            RanchStore.SetInt(ParkKey + "saved", 1);
            RanchStore.SetFloat(ParkKey + "x", p.x);
            RanchStore.SetFloat(ParkKey + "z", p.z);
            RanchStore.SetFloat(ParkKey + "yaw", e.y);
            RanchStore.Flush();
        }

        void BarrowButtons()
        {
            if (gear.barrow == null) return;
            if (!pushing)
            {
                Vector3 d = gear.barrow.position - Feet;
                d.y = 0f;
                if (d.magnitude < 2.3f && !HoseHeld)
                    Add("Take the wheelbarrow", () =>
                    {
                        pushing = true;
                        Say(load >= BarrowHolds ? "The wheelbarrow is full. Empty it on the manure heap behind the barn."
                            : "Push it into a dirty stall to muck out. It holds three stalls.");
                    });
                return;
            }
            if (dirtyNear != null)
            {
                var st = dirtyNear;
                Add(load >= BarrowHolds ? "Wheelbarrow full" : "Muck out", () =>
                {
                    if (load >= BarrowHolds) { Say("The wheelbarrow is full. Empty it on the manure heap behind the barn."); return; }
                    RanchStore.SetFloat(DirtKey + st.number, 0f);
                    load++;
                    RanchStore.SetInt(LoadKey, load);
                    RanchStore.Flush();
                    busyUntil = Time.time + 2.2f;
                    dirtyNear = null;
                    ShowMuck();
                    ShowLoad();
                    player.Did("muck");
                    Say("Stall " + st.number + " is clean, with fresh bedding.  " + RanchWallet.Earn(0, 3));
                });
            }
            if (load > 0 && gear.heap != null && (gear.heap.position - gear.barrow.position).magnitude < 3.6f)
                Add("Empty the wheelbarrow", () =>
                {
                    string xp = RanchWallet.Earn(0, load);
                    load = 0;
                    RanchStore.SetInt(LoadKey, 0);
                    RanchStore.Flush();
                    busyUntil = Time.time + 1.5f;
                    ShowLoad();
                    Say("Tipped onto the manure heap.  " + xp);
                });
            Add("Park the wheelbarrow", Park);
        }
    }
}
