using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// Colts and fillies of yours grow up (B1894; user, Dec 28, 2026: "When do colts you own become stallions? 4 days should
    /// be the duration after acquired", the same for fillies and mares, "retroactively apply to any colts/fillies in player
    /// barns based on acquisition date"). Until then only a foal born at the ranch ever grew up; a colt you bought or
    /// caught stayed a colt for good.
    /// The day a horse became yours is in the horse list's record (Market.HorseLedger; a foal's is the day it was born), so
    /// nothing else is kept, and every colt and filly that has been yours long enough is grown the first time this looks.
    /// </summary>
    public class GrowUp : MonoBehaviour
    {
        public const int Days = 4;
        const string ToldKey = "grown_";
        const float HerdYoung = 0.9f;          // the herds' colts and fillies are made this much smaller (RanchSceneBuilder)

        float lookAt, saidUntil;
        string said;
        GUIStyle style;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            UnityEngine.SceneManagement.SceneManager.sceneLoaded -= OnScene;
            UnityEngine.SceneManagement.SceneManager.sceneLoaded += OnScene;
        }

        static void OnScene(UnityEngine.SceneManagement.Scene scene, UnityEngine.SceneManagement.LoadSceneMode mode)
        {
            var player = FindFirstObjectByType<RanchPlayer>();
            if (player != null && player.GetComponent<GrowUp>() == null) player.gameObject.AddComponent<GrowUp>();
        }

        public static bool Young(RanchHorse h) => h != null && (h.kind == "colt" || h.kind == "filly");

        /// <summary>How many game days until this colt or filly is grown; 0 for a grown horse or one that is not yours.</summary>
        public static int DaysLeft(RanchHorse h)
        {
            if (!Young(h) || !h.Yours) return 0;
            int since = Breeding.IsFoal(h) ? Breeding.AgeDays(h) : Market.HorseLedger.Today - Market.HorseLedger.Day(h);
            return Mathf.Max(0, Days - since);
        }

        /// <summary>"Grows into a stallion in 3 days", or null.</summary>
        public static string Words(RanchHorse h)
        {
            int left = DaysLeft(h);
            return left == 0 ? null : $"Grows into a {Grown(h.kind)} in {left} day{(left == 1 ? "" : "s")}";
        }

        public static string Grown(string kind) => kind == "filly" ? "mare" : kind == "colt" ? "stallion" : kind;

        void Start() { lookAt = Time.time + 3f; }          // the horses you bought are back in the barn by then

        void Update()
        {
            if (Time.time < lookAt) return;
            lookAt = Time.time + 5f;
            List<string> news = null;
            foreach (var h in Market.HorseList.Owned())
            {
                if (!Young(h) || DaysLeft(h) > 0) continue;
                string was = h.kind, now = Grown(was), key = h.gameObject.name;
                h.kind = now;
                // A horse without a name of its own is called by its coat and kind.
                if (!h.Needs.Named) h.Needs.displayName = h.Needs.displayName.Replace(was, now);
                // One caught from a herd is still as small as a young one; a bought or home-bred one is not.
                if (h.wild && !key.StartsWith("MerHorse")) h.transform.localScale *= 1f / HerdYoung;
                RanchHorse.Roster++;
                if (RanchStore.GetInt(ToldKey + key, 0) == 1) continue;
                RanchStore.SetInt(ToldKey + key, 1);
                if (news == null) news = new List<string>();
                string who = h.Needs.displayName;
                news.Add((who.Length > 0 ? char.ToUpperInvariant(who[0]) + who.Substring(1) : "Your horse") + (h.Needs.Named ? " is a " + now + " now" : " is grown now"));
            }
            if (news == null) return;
            RanchStore.Flush();
            said = string.Join(". ", news) + ".";
            saidUntil = Time.time + 6f + news.Count;
        }

        void OnGUI()
        {
            if (Time.time >= saidUntil || string.IsNullOrEmpty(said)) return;
            if (style == null) style = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            style.fontSize = Mathf.Max(14, RanchHud.FontBase / 30);
            float w = Mathf.Min(GameScreen.width * 0.8f, RanchHud.ButtonBase * 1.1f);
            RanchHud.Notice(NoticeZone(w), said, style);
        }

        static Rect NoticeZone(float w)
        {
            float h = RanchHud.ButtonBase * 0.12f;
            return new Rect((GameScreen.width - w) / 2f, GameScreen.height * 0.12f, w, h);
        }
    }
}
