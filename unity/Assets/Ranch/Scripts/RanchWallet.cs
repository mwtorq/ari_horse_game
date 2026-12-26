using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Coins (common) and XP (harder to get), levels without end (B1617), and the few things bought so far. Everything is
    /// kept through RanchStore, so it is saved with the player's profile.
    /// </summary>
    public static class RanchWallet
    {
        const string CoinsKey = "ranch_coins", XpKey = "ranch_xp", StartKey = "ranch_wallet_started";

        public static int Coins => RanchStore.GetInt(CoinsKey, 0);
        public static int Xp => RanchStore.GetInt(XpKey, 0);

        /// <summary>XP needed in all to reach a level: 0, 50, 150, 300, 500, ... (each level costs 50 more).</summary>
        public static int XpFor(int level) { long l = Mathf.Max(1, level); return (int)System.Math.Min(int.MaxValue, 25L * l * (l - 1)); }

        public static int Level
        {
            get
            {
                // The highest level whose XpFor is reached. There is no top level (it was 50 until Dec 25, 2026).
                return Mathf.Max(1, (int)((1.0 + System.Math.Sqrt(1.0 + 4.0 * (Xp / 25))) / 2.0));
            }
        }

        /// <summary>Starting economy for a new profile or new game (backlog B73): 350 coins and 5 XP.</summary>
        public const int StartCoins = 350, StartXp = 5;

        public static void Begin()
        {
            if (RanchStore.GetInt(StartKey, 0) != 0) return;
            RanchStore.SetInt(StartKey, 1);
            RanchStore.SetInt(CoinsKey, Coins + StartCoins);
            RanchStore.SetInt(XpKey, Xp + StartXp);
            RanchStore.Flush();
        }

        /// <summary>Adds coins and XP. Returns a short "+10 coins, +5 XP" note (and the level reached, if any).</summary>
        public static string Earn(int coins, int xp)
        {
            int before = Level;
            if (coins != 0) RanchStore.SetInt(CoinsKey, Mathf.Max(0, Coins + coins));
            if (xp != 0) RanchStore.SetInt(XpKey, (int)System.Math.Max(0L, System.Math.Min(int.MaxValue, (long)Xp + xp)));
            RanchStore.Flush();
            string note = coins > 0 && xp > 0 ? $"+{coins} coins, +{xp} XP" : coins > 0 ? $"+{coins} coins" : xp > 0 ? $"+{xp} XP" : "";
            int after = Level;
            if (after > before) note += $"  Level {after}!";
            return note;
        }

        public static bool Spend(int coins)
        {
            if (coins > Coins) return false;
            RanchStore.SetInt(CoinsKey, Coins - coins);
            RanchStore.Flush();
            return true;
        }

        /// <summary>Gems: the rare currency, won at the town championships (B235).</summary>
        public static int Gems => RanchStore.GetInt(GemsKey, 0);
        const string GemsKey = "ranch_gems";

        /// <summary>Adds gems and returns a short "+5 gems" note.</summary>
        public static string EarnGems(int gems)
        {
            if (gems == 0) return "";
            RanchStore.SetInt(GemsKey, Mathf.Max(0, Gems + gems));
            RanchStore.Flush();
            return gems > 0 ? $"+{gems} gem{(gems > 1 ? "s" : "")}" : "";
        }

        /// <summary>Pays gems for a better shop item (Economy.Store, B422). False when there are not enough.</summary>
        public static bool SpendGems(int gems)
        {
            if (gems > Gems) return false;
            RanchStore.SetInt(GemsKey, Gems - gems);
            RanchStore.Flush();
            return true;
        }

        public static int Count(string item) => RanchStore.GetInt("ranch_inv_" + item, 0);

        public static void Add(string item, int n)
        {
            RanchStore.SetInt("ranch_inv_" + item, Mathf.Max(0, Count(item) + n));
            RanchStore.Flush();
        }

        /// <summary>Time.time until which the walker's snack boost lasts (not saved; it is a few minutes).</summary>
        public static float BoostUntil;
    }
}
