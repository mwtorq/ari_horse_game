using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// Hay bought in town goes straight to the hay stack in your ranch barn's food room (backlog B551; user, Dec 23,
    /// 2026: "Can buy hay in town and it automatically is delivered to ranch"). The barn's stock is the ranch
    /// thread's Ranch.RanchHay (flakes, 4 to a bale, 32 bales at most); it is reached by reflection, so this compiles
    /// whether or not that class is in the build yet, and falls back to its saved key "ranch_barn_hay".
    /// </summary>
    public static class HayDelivery
    {
        const string Key = "ranch_barn_hay";
        const int PerBale = 4, Cap = 128;   // 32 bales (user, Dec 23, 2026); RanchHay.Cap wins when present
        static System.Type hay;
        static bool looked;

        static System.Type Hay()
        {
            if (!looked) { looked = true; hay = System.Type.GetType("Ranch.RanchHay") ?? System.Type.GetType("Ranch.RanchHay, Assembly-CSharp"); }
            return hay;
        }

        static int Get(string name, int fallback)
        {
            var t = Hay();
            if (t == null) return fallback;
            var p = t.GetProperty(name, System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static);
            if (p != null) return System.Convert.ToInt32(p.GetValue(null));
            var f = t.GetField(name, System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static);
            return f != null ? System.Convert.ToInt32(f.GetValue(null)) : fallback;
        }

        public static int FlakesPerBale => Get("PerBale", PerBale);
        static int Stock => Get("Stock", RanchStore.GetInt(Key, Cap));
        static int Max => Get("Cap", Cap);

        /// <summary>How many whole bales still fit in the barn.</summary>
        public static int Room => Mathf.Max(0, (Max - Stock) / FlakesPerBale);

        /// <summary>Puts this many bales in the barn's stack; returns the bales that fit.</summary>
        public static int Deliver(int bales)
        {
            bales = Mathf.Min(bales, Room);
            if (bales <= 0) return 0;
            int flakes = bales * FlakesPerBale;
            var t = Hay();
            var add = t != null ? t.GetMethod("Add", new[] { typeof(int) }) : null;
            if (add != null) add.Invoke(null, new object[] { flakes });
            else RanchStore.SetInt(Key, Mathf.Min(Cap, RanchStore.GetInt(Key, Cap) + flakes));
            RanchStore.Flush();
            return bales;
        }
    }
}
