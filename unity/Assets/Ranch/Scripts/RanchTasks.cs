using System;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Daily tasks: three a day, picked by the calendar date, each paying coins and XP once. Progress is kept
    /// through RanchStore under the day's number, so it is per profile and starts fresh each day.
    /// </summary>
    public static class RanchTasks
    {
        public class Task { public string id, text; public int need, coins, xp; }

        static readonly Task[] All =
        {
            new Task { id = "brush", text = "Brush a horse until its coat shines", need = 1, coins = 15, xp = 10 },
            new Task { id = "feed", text = "Feed hay to two horses", need = 2, coins = 15, xp = 10 },
            new Task { id = "jump", text = "Take three clean jumps", need = 3, coins = 30, xp = 20 },
            new Task { id = "water", text = "Pump water into the trough", need = 1, coins = 10, xp = 8 },
            new Task { id = "treat", text = "Give a horse a treat", need = 1, coins = 12, xp = 8 },
            new Task { id = "pet", text = "Stroke a wild horse", need = 1, coins = 20, xp = 15 },
            new Task { id = "town", text = "Visit a shop in Wild Oaks", need = 1, coins = 20, xp = 15 },
            new Task { id = "swim", text = "Swim with a horse", need = 1, coins = 20, xp = 15 },
            new Task { id = "dressage", text = "Ride a dressage move (piaffe, passage or pirouette)", need = 1, coins = 20, xp = 15 },
        };

        static int Day => DateTime.Now.Year * 400 + DateTime.Now.DayOfYear;

        /// <summary>Today's three tasks (the same three all day, different tomorrow).</summary>
        public static Task[] Today()
        {
            int day = Day, n = All.Length;
            int a = day % n, step = 1 + (day / n) % (n - 1);
            return new[] { All[a], All[(a + step) % n], All[(a + 2 * step) % n == a ? (a + 1) % n : (a + 2 * step) % n] };
        }

        static string Key(Task t) => "ranch_task_" + Day + "_" + t.id;

        public static int Progress(Task t) => Mathf.Min(t.need, RanchStore.GetInt(Key(t), 0));
        public static bool Done(Task t) => Progress(t) >= t.need;

        /// <summary>Something happened ("brush", "jump", ...). Returns a note to show when a task is finished by it, else "".</summary>
        public static string Report(string id)
        {
            foreach (var t in Today())
            {
                if (t.id != id || Done(t)) continue;
                RanchStore.SetInt(Key(t), Progress(t) + 1);
                if (!Done(t)) { RanchStore.Flush(); return ""; }
                return "Task done: " + t.text + ".  " + RanchWallet.Earn(t.coins, t.xp);
            }
            return "";
        }
    }
}
