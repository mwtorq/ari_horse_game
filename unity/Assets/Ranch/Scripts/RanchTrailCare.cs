using System.Collections.Generic;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Ranch
{
    /// <summary>
    /// Looking after the horse on a long ride (user, Dec 22, 2026):
    /// - "Horse can eat wildflowers as you pass them while riding - button to prompt eating them" (B537): riding
    ///   past a patch of wildflowers (the sparkling gather spots, item "flower") shows "Let horse graze"; the
    ///   horse eats a little and the patch is gone until it grows back, as when you pick it.
    /// - "Need to be able to carry hay or other food items in your bag ... Also need to be able to carry water"
    ///   (B538): at home by the barn, "Pack feed and water" on the three-dot list puts hay flakes and water jugs in
    ///   the bag (free, up to 8 flakes and 6 jugs, B570; the flakes come out of the barn's hay, B571).
    /// - "Button on ellipses to be able to feed/water your horse while riding" (B539): "Feed and water" on the
    ///   three-dot list, while riding, gives the horse water and food from the bag: water jugs or spring water,
    ///   then hay, sweet feed, carrots or treats.
    /// </summary>
    public class RanchTrailCare : MonoBehaviour
    {
        public const string Hay = "hayflake", Water = "waterjug", Grain = "grainscoop";
        // Twice what takes a horse from empty to full ("Can carry 2x reqd hay and water in bag", user, Dec 23, 2026;
        // B570): a flake fills 30% (4 to fill), a jug 40% (3 to fill).
        // Grain too ("Need to be able to carry 2x grain needed to max feed horse while riding", Dec 23; B622): a scoop
        // fills 60% (2 to fill), so the bag packs up to 4.
        const int HayMax = 8, WaterMax = 6, GrainMax = 4;
        const float GrazeReach = 3.5f, PackReach = 14f;
        const int MenuRow = 9;

        RanchPlayer player;
        readonly List<Component> flowers = new List<Component>();
        Component nearFlower;
        float scanAt, findAt;
        string said;
        float saidUntil;
        GUIStyle button, text;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<RanchTrailCare>() != null) return;
            p.gameObject.AddComponent<RanchTrailCare>().player = p;
        }

        void Start()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            RanchPlayer.ExtraOver += Over;
        }

        void OnDestroy() { RanchPlayer.ExtraOver -= Over; }

        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));

        // The gather spots belong to Economy.Gathering; they are read by name so this works whether or not it is there.
        void FindFlowers()
        {
            flowers.Clear();
            var type = System.Type.GetType("Economy.GatherSpot");
            if (type == null) return;
            foreach (var o in FindObjectsByType(type, FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                var c = o as Component;
                var f = type.GetField("item");
                if (c != null && f != null && (f.GetValue(c) as string) == "flower") flowers.Add(c);
            }
        }

        static string KeyOf(Component c)
        {
            var p = c.GetType().GetProperty("Key");
            return p != null ? p.GetValue(c) as string : null;
        }

        bool AtHome => RanchBarn.Home != null && (transform.position - RanchBarn.Home.transform.position).sqrMagnitude < PackReach * PackReach * 4f;

        void Update()
        {
            if (player == null) return;
            if (Time.time >= findAt) { findAt = Time.time + 20f; FindFlowers(); }
            if (Time.time < scanAt) return;
            scanAt = Time.time + 0.25f;
            nearFlower = null;
            if (!player.Riding || player.Mount == null || player.Mount.Swimming) return;
            float best = GrazeReach * GrazeReach;
            Vector3 me = player.Mount.transform.position;
            foreach (var c in flowers)
            {
                if (c == null || !c.gameObject.activeInHierarchy) continue;
                Vector3 d = c.transform.position - me;
                d.y = 0f;
                if (d.sqrMagnitude < best) { best = d.sqrMagnitude; nearFlower = c; }
            }
        }

        static Rect GrazeRect()
        {
            // Left of the riding buttons, level with Jump.
            return RanchHud.ActionSlot(3, 1);
        }

        bool Over(Vector2 gui)
        {
            if (nearFlower != null && GrazeRect().Contains(gui)) return true;
            return RanchHud.MenuOpen && RanchHud.MenuSlot(MenuRow).Contains(gui);
        }

        void Say(string line) { said = line; saidUntil = Time.time + 3.5f; }

        void OnGUI()
        {
            if (player == null) return;
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                text = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            text.fontSize = Mathf.Max(14, RanchHud.FontBase / 28);
            GUI.color = new Color(1f, 1f, 1f, 0.9f);

            if (nearFlower != null && player.Riding && RanchHud.Button(GrazeRect(), "Let horse graze", button)) Graze();

            if (RanchHud.MenuOpen)
            {
                if (player.Riding)
                {
                    if (RanchHud.Button(RanchHud.MenuSlot(MenuRow), "Feed and water", button)) { RanchHud.MenuOpen = false; FeedFromBag(); }
                }
                else if (AtHome && RanchHud.Button(RanchHud.MenuSlot(MenuRow), "Pack feed and water", button)) { RanchHud.MenuOpen = false; Pack(); }
            }

            if (Time.time < saidUntil && !string.IsNullOrEmpty(said))
            {
                var r = new Rect(Screen.width * 0.15f, Screen.height * 0.62f, Screen.width * 0.7f, Screen.height * 0.1f);
                GUI.color = new Color(0f, 0f, 0f, 0.6f);
                RanchHud.Label(new Rect(r.x + 2f, r.y + 2f, r.width, r.height), said, text);
                GUI.color = Color.white;
                RanchHud.Label(r, said, text);
            }
            GUI.color = Color.white;
        }

        string HorseName(RanchHorse h) => h != null && h.Needs != null ? h.Needs.displayName : "Your horse";

        void Graze()
        {
            var h = player.Mount;
            if (h == null || h.Needs == null || nearFlower == null) return;
            if (h.Needs.hunger > 0.97f) { Say(HorseName(h) + " is full and only sniffs the flowers."); return; }
            h.Needs.Feed(0.12f);
            string key = KeyOf(nearFlower);
            if (!string.IsNullOrEmpty(key)) RanchStore.SetInt(key, Day);       // grows back like a picked patch
            nearFlower.gameObject.SetActive(false);
            nearFlower = null;
            Say(HorseName(h) + " munches the wildflowers.");
        }

        void Pack()
        {
            int hay = Mathf.Max(0, HayMax - RanchWallet.Count(Hay)), water = Mathf.Max(0, WaterMax - RanchWallet.Count(Water)),
                grain = Mathf.Max(0, GrainMax - RanchWallet.Count(Grain));
            if (hay == 0 && water == 0 && grain == 0)
            { Say("Your bag already holds " + GrainMax + " scoops of grain, " + HayMax + " hay flakes and " + WaterMax + " water jugs."); return; }
            int wantedHay = hay;
            if (hay > 0) hay = RanchHay.Take(hay);                              // from the barn's stock (B571)
            if (wantedHay > 0 && hay == 0 && water == 0 && grain == 0) { Say(RanchHay.EmptyLine); return; }
            if (hay > 0) RanchWallet.Add(Hay, hay);
            if (water > 0) RanchWallet.Add(Water, water);
            if (grain > 0) RanchWallet.Add(Grain, grain);
            Say($"Packed for the trail: {RanchWallet.Count(Grain)} scoops of grain, {RanchWallet.Count(Hay)} hay flakes and {RanchWallet.Count(Water)} water jugs in your bag.");
        }

        static readonly (string id, float food, string name)[] Foods =
        {
            (Grain, 0.6f, "a scoop of grain"), (Hay, 0.3f, "a flake of hay"), ("sweetfeed", 0.35f, "a scoop of sweet feed"), ("carrot", 0.12f, "a carrot"), ("treat", 0.1f, "a treat"),
        };

        void FeedFromBag()
        {
            var h = player.Mount;
            if (h == null || h.Needs == null) return;
            var parts = new List<string>();
            if (h.Needs.thirst < 0.95f)
            {
                string w = RanchWallet.Count(Water) > 0 ? Water : RanchWallet.Count("springwater") > 0 ? "springwater" : null;
                if (w != null) { RanchWallet.Add(w, -1); h.Needs.Drink(w == Water ? 0.4f : 0.5f); parts.Add(w == Water ? "a jug of water" : "spring water"); }
            }
            if (h.Needs.hunger < 0.95f)
                foreach (var f in Foods)
                    if (RanchWallet.Count(f.id) > 0) { RanchWallet.Add(f.id, -1); h.Needs.Feed(f.food); parts.Add(f.name); break; }
            if (parts.Count == 0)
            {
                bool needs = h.Needs.thirst < 0.95f || h.Needs.hunger < 0.95f;
                Say(needs ? "Nothing in your bag for " + HorseName(h) + ". Pack feed and water at the barn (three-dot list)."
                          : HorseName(h) + " is not hungry or thirsty.");
                return;
            }
            Say(HorseName(h) + " has " + string.Join(" and ", parts) + ".");
        }
    }
}
