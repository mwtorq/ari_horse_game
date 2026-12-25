using UnityEngine;
using UnityEngine.SceneManagement;

namespace Ranch
{
    /// <summary>
    /// The barn's hay ("When picking hay from barn, diminish the quantity visible", user, Dec 23, 2026; B571).
    /// Counted in flakes (an armful at the hay station or a flake packed for the trail is one); four flakes to a
    /// bale, 32 bales in the food room, full on a new game. The stacked bales (HayBale_0 .. HayBale_31 in the
    /// barn model) show as many bales as are left, top ones going first. Town hay deliveries call Add.
    /// Saved as RanchStore int "ranch_barn_hay".
    /// </summary>
    public static class RanchHay
    {
        public const string Key = "ranch_barn_hay";
        public const int PerBale = 4, Bales = 32, Cap = PerBale * Bales;      // "Barn needs to hold 32 bales"
        public const string EmptyLine = "The barn is out of hay. Buy a hay delivery in Wild Oaks.";

        /// <summary>Flakes left in the barn.</summary>
        public static int Stock => Mathf.Clamp(RanchStore.GetInt(Key, Cap), 0, Cap);

        /// <summary>Takes up to n flakes; returns how many there were.</summary>
        public static int Take(int n)
        {
            int got = Mathf.Min(Mathf.Max(0, n), Stock);
            if (got > 0) Set(Stock - got);
            return got;
        }

        /// <summary>Adds flakes (a delivery: PerBale per bale), up to the barn's room; returns how many fit.</summary>
        public static int Add(int n)
        {
            int put = Mathf.Min(Mathf.Max(0, n), Cap - Stock);
            if (put > 0) Set(Stock + put);
            return put;
        }

        static void Set(int v)
        {
            RanchStore.SetInt(Key, Mathf.Clamp(v, 0, Cap));
            RanchStore.Flush();
            RanchHayStack.Refresh();
        }
    }

    /// <summary>Shows as many of the barn's stacked bales as there is hay for.</summary>
    public class RanchHayStack : MonoBehaviour
    {
        GameObject[] bales;
        static RanchHayStack home;
        int shown = -1;
        float checkAt;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= Loaded;
            SceneManager.sceneLoaded += Loaded;
        }

        static void Loaded(Scene s, LoadSceneMode m)
        {
            if (home != null || RanchBarn.Home == null) return;
            home = RanchBarn.Home.gameObject.AddComponent<RanchHayStack>();
        }

        void Start()
        {
            bales = new GameObject[RanchHay.Bales];
            foreach (var t in GetComponentsInChildren<Transform>(true))
            {
                if (!t.name.StartsWith("HayBale_")) continue;
                if (int.TryParse(t.name.Substring(8), out int i) && i >= 0 && i < bales.Length) bales[i] = t.gameObject;
            }
            Show();
        }

        public static void Refresh() { if (home != null) home.Show(); }

        // A load of the game can change the count without Set (another profile): look again now and then.
        void Update()
        {
            if (Time.unscaledTime < checkAt) return;
            checkAt = Time.unscaledTime + 2f;
            Show();
        }

        void Show()
        {
            if (bales == null) return;
            int left = Mathf.CeilToInt(RanchHay.Stock / (float)RanchHay.PerBale);
            if (left == shown) return;
            shown = left;
            for (int i = 0; i < bales.Length; i++) if (bales[i] != null) bales[i].SetActive(i < left);
        }
    }
}
