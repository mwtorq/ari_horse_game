using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// Every horse is a mare, a gelding or a stallion (backlog B260, older ask B79); young herd horses are fillies
    /// and colts. It comes from the horse's kind where that is set (the creator's pick for the starter horse, the
    /// herd and Rosa's horses), else it is fixed from the horse's name so it never changes between games.
    /// Shown after the horse's name in the care panel.
    /// </summary>
    public static class HorseSex
    {
        static readonly string[] Known = { "mare", "gelding", "stallion", "filly", "colt" };

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            RanchPlayer.NameNote -= Note;
            RanchPlayer.NameNote += Note;
        }

        /// <summary>"mare", "gelding", "stallion", "filly" or "colt".</summary>
        public static string Of(RanchHorse h)
        {
            if (h == null) return "mare";
            string k = (h.kind ?? "").Trim().ToLowerInvariant();
            foreach (var s in Known) if (k == s || k.EndsWith(" " + s)) return s;
            int n = 17;
            foreach (char c in h.gameObject.name) n = n * 31 + c;
            uint u = (uint)n % 10u;
            return u < 5 ? "mare" : u < 8 ? "gelding" : "stallion";
        }

        public static bool Female(RanchHorse h) { string s = Of(h); return s == "mare" || s == "filly"; }

        static string Note(RanchHorse h)
        {
            if (h == null || h.Needs == null) return null;
            string s = Of(h);
            string sex = h.Needs.displayName.ToLowerInvariant().Contains(s) ? null : char.ToUpperInvariant(s[0]) + s.Substring(1);
            string foal = Breeding.Note(h);                    // "in foal, 2 days to go", "3 days old" (B310)
            return foal == null ? sex : sex == null ? char.ToUpperInvariant(foal[0]) + foal.Substring(1) : sex + ", " + foal;
        }
    }
}
