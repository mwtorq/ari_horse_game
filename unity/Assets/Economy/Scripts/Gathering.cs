using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>One thing to gather in the world, placed by Economy/Editor/EconomyBuild when the scene is built.</summary>
    public class GatherSpot : MonoBehaviour
    {
        [Tooltip("Goods id it gives: wood, herb, mushroom, shell or crystal.")]
        public string item = "wood";
        [Tooltip("Unique number; keys the saved day it was picked.")]
        public int id;
        public int amount = 1;

        public string Key => "gather_" + id;
    }

    /// <summary>
    /// Gathering (backlog B80, web version's resource nodes): firewood, wild herbs and mushrooms in the forests,
    /// seashells on the beach, crystals in the cave and the gem mine. On foot beside one, a button picks it up into
    /// the backpack (+1 XP). A picked spot grows back two game days later; the day is saved per profile.
    /// </summary>
    public class Gathering : MonoBehaviour
    {
        public const int RegrowDays = 2;
        const float Reach = 2.4f;

        RanchPlayer player;
        readonly List<GatherSpot> spots = new List<GatherSpot>();
        GatherSpot near;
        float nearAt, findAt;
        int seenDay = -1;
        string said = "";
        float saidUntil;
        GUIStyle button, note;

        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));

        void Awake()
        {
            player = GetComponent<RanchPlayer>();
            RanchPlayer.ExtraOver += Over;
        }

        void OnDestroy() { RanchPlayer.ExtraOver -= Over; }

        void Start() { Find(); }

        void Find()
        {
            spots.Clear();
            spots.AddRange(FindObjectsByType<GatherSpot>(FindObjectsInactive.Include, FindObjectsSortMode.None));
            Refresh();
            Debug.Log("[Economy] gather spots: " + spots.Count);
        }

        /// <summary>Shows every spot that has grown back, hides the ones picked less than two days ago.</summary>
        void Refresh()
        {
            seenDay = Day;
            foreach (var s in spots)
            {
                if (s == null) continue;
                int picked = RanchStore.GetInt(s.Key, 0);
                s.gameObject.SetActive(picked == 0 || Day >= picked + RegrowDays);
            }
        }

        static string Label(GatherSpot s) =>
            s.item == "wood" ? "Gather firewood" : s.item == "herb" ? "Pick wild herbs" : s.item == "mushroom" ? "Pick mushrooms"
            : s.item == "shell" ? "Pick up seashell" : s.item == "crystal" ? "Chip a crystal" : "Pick up";

        void Update()
        {
            if (Day != seenDay) Refresh();
            if (spots.Count == 0 && Time.time > findAt) { findAt = Time.time + 15f; Find(); }
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.25f;
            near = null;
            if (player == null || player.Riding || Backpack.IsOpen) return;
            float best = Reach * Reach;
            Vector3 me = transform.position;
            foreach (var s in spots)
            {
                if (s == null || !s.gameObject.activeInHierarchy) continue;
                Vector3 d = s.transform.position - me;
                if (Mathf.Abs(d.y) > 2.5f) continue;
                d.y = 0f;
                float dd = d.sqrMagnitude;
                if (dd < best) { best = dd; near = s; }
            }
        }

        static float H => Mathf.Max(44f, Screen.height * 0.12f);

        // Left column, top slot (the town Shop button's place; there are no shops out where things grow).
        static Rect ButtonRect() => new Rect(H * 0.5f, Screen.height * 0.42f, H * 3.0f, H);

        bool Over(Vector2 gui) => near != null && ButtonRect().Contains(gui);

        void Pick(GatherSpot s)
        {
            var it = Goods.Get(s.item);
            int n = Mathf.Max(1, s.amount);
            RanchWallet.Add(s.item, n);
            string xp = RanchWallet.Earn(0, 1);
            RanchStore.SetInt(s.Key, Day);
            RanchStore.Flush();
            s.gameObject.SetActive(false);
            near = null;
            said = it != null ? $"+{n} {Goods.Name(it, n)}  {xp}" : xp;
            saidUntil = Time.time + 3f;
            if (player != null) player.Did("gather");
        }

        void OnGUI()
        {
            if (RanchMap.IsOpen || Backpack.IsOpen) return;
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
            }
            int u = Mathf.Max(13, Screen.height / 30);
            button.fontSize = Mathf.RoundToInt(u * 1.05f);
            note.fontSize = Mathf.RoundToInt(u * 1.1f);
            if (near != null)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                if (GUI.Button(ButtonRect(), Label(near), button)) Pick(near);
                GUI.color = Color.white;
            }
            if (Time.time < saidUntil)
            {
                var r = new Rect(0, Screen.height * 0.3f, Screen.width, u * 2f);
                GUI.color = new Color(0f, 0f, 0f, 0.6f);
                GUI.Label(new Rect(r.x + 2, r.y + 2, r.width, r.height), said, note);
                GUI.color = Color.white;
                GUI.Label(r, said, note);
            }
        }
    }
}
