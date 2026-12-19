using System;
using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The run-down ranch (backlog B190): great-grandma Nina's farm starts worn and broken, and the player fixes it up
    /// spot by spot with coins and supplies (boards, nails, paint from Mark's Equipment in town, plus boards salvaged
    /// from junk). When every spot is fixed the ranch looks like the "fifteen years ago" photo.
    /// </summary>
    public static class RanchRepairs
    {
        const string StartKey = "ranch_repairs_started", DoneKey = "ranch_repairs_all_done";
        static readonly List<RanchRepairSpot> spots = new List<RanchRepairSpot>();

        public static IReadOnlyList<RanchRepairSpot> Spots => spots;
        public static int Boards => RanchWallet.Count("boards");
        public static int Nails => RanchWallet.Count("nails");
        public static int Paint => RanchWallet.Count("paint");

        /// <summary>Set while ForceLook is in effect; spots that start up meanwhile show this look.</summary>
        public static bool? Forced { get; private set; }

        internal static void Register(RanchRepairSpot s) { if (!spots.Contains(s)) spots.Add(s); }
        internal static void Unregister(RanchRepairSpot s) { spots.Remove(s); }

        public static int FixedCount()
        {
            int n = 0;
            foreach (var s in spots) if (s != null && s.Fixed) n++;
            return n;
        }

        /// <summary>A few supplies left in Nina's tool shed, once per profile.</summary>
        public static void Begin()
        {
            if (RanchStore.GetInt(StartKey, 0) != 0) return;
            RanchStore.SetInt(StartKey, 1);
            RanchWallet.Add("boards", 6);
            RanchWallet.Add("nails", 2);
            RanchWallet.Add("paint", 1);
        }

        /// <summary>Pays for and fixes a spot. Returns the note to show the player.</summary>
        public static string Fix(RanchRepairSpot s)
        {
            if (s == null || s.Fixed) return "";
            string missing = s.Missing();
            if (missing != "") return "You still need " + missing + ".";
            if (s.coins > 0 && !RanchWallet.Spend(s.coins)) return "Not enough coins.";
            if (s.boards > 0) RanchWallet.Add("boards", -s.boards);
            if (s.nails > 0) RanchWallet.Add("nails", -s.nails);
            if (s.paint > 0) RanchWallet.Add("paint", -s.paint);
            if (s.salvageBoards > 0) RanchWallet.Add("boards", s.salvageBoards);
            s.MarkFixed();
            string note = (s.verb == "Clear" ? "Cleared. " : s.verb == "Paint" ? "Painted. " : "Fixed. ") + RanchWallet.Earn(0, s.xp);
            if (s.salvageBoards > 0) note += $"  You saved {s.salvageBoards} good boards.";
            if (FixedCount() >= spots.Count && RanchStore.GetInt(DoneKey, 0) == 0)
            {
                RanchStore.SetInt(DoneKey, 1);
                note = "The ranch looks like it did fifteen years ago!  " + RanchWallet.Earn(100, 100);
            }
            return note;
        }

        /// <summary>
        /// For the opening's farm photos: shows every spot in the loaded scene fully broken (repaired = false) or
        /// fully fixed (repaired = true). Dispose puts each spot back to its saved state. Does nothing when no spots
        /// exist. Saved state is never changed.
        /// </summary>
        public static IDisposable ForceLook(bool repaired)
        {
            Forced = repaired;
            foreach (var s in spots) if (s != null) s.Show(repaired);
            return new Restore();
        }

        sealed class Restore : IDisposable
        {
            bool done;
            public void Dispose()
            {
                if (done) return;
                done = true;
                Forced = null;
                foreach (var s in spots) if (s != null) s.Show(s.Fixed);
            }
        }
    }
}
