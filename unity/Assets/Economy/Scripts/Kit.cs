using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// What the new shop items do (backlog B420, B422). Used from the bag (Economy.Backpack) beside a horse or while
    /// riding, or worn (tack sets), or set up at the ranch once bought (upgrades). Kept apart from the shop screen so
    /// every item has its effect in one place:
    ///   Horse food: carrots and sugar (food, and trust from a wild horse), power grain, energy mash, spring water,
    ///               golden oats (gems). Boosts: calm tea, gallop and spring-step elixirs, champion's tonic (gems).
    ///   For you:    apple and pink lemonade (breath back, through Rider.RiderStamina).
    ///   Tack sets:  one worn at a time ("econ_set"): jumping (wider clean-jump window), barrel (quicker turns),
    ///               dressage (+3 test points), racing (5% faster gallop), champion (all four; gems). From the Westgate
    ///               Saddlery (B1568): all-round (half of each lift) and endurance (hungry and thirsty half as fast).
    ///   Gear:       trail hoof boots (3% faster gallop), fly bonnet (calmer as you ride), fleece stable rug (stalled
    ///               horses get hungry a third slower); each is on every horse of yours once bought.
    ///   Upgrades:   automatic waterers (stalled horses get thirsty a third as fast), comfort stall mats (stalled
    ///               horses wake each day with full energy and a little calmer), barn yard lights (on at night) and
    ///               practice jumps (three more fences in the home paddock, built hidden by EconomyBuild).
    ///   Gems:       finishing every daily task pays one gem a day.
    /// Elixir timers are not saved (like the trail snack); everything else lives in RanchStore with the profile.
    /// </summary>
    public class Kit : MonoBehaviour
    {
        public const string SetKey = "econ_set", TaskGemKey = "econ_taskgem_day";
        const float ElixirSeconds = 600f, TonicSeconds = 900f;

        public static Kit Instance { get; private set; }
        static float gallopUntil, jumpUntil;

        RanchPlayer player;
        RanchHorse lastMount;
        float tickAt, waterAt, rideAt;
        int seenDay = -1;
        readonly List<Light> lights = new List<Light>();
        Transform practice;
        bool practiceShown;

        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));

        void Awake() { Instance = this; player = GetComponent<RanchPlayer>(); }
        void OnDestroy() { if (Instance == this) Instance = null; }

        void Start()
        {
            seenDay = Day;
            var go = GameObject.Find("PracticeJumps");
            practice = go != null ? go.transform : null;
            ShowPractice(Owns("practicejumps"));
        }

        public static bool Owns(string id) => RanchWallet.Count(id) > 0;

        // ------------------------------------------------------------------ the bag's Use buttons

        static readonly HashSet<string> HorseFood = new HashSet<string>
            { "carrot", "sugar", "powergrain", "mash", "springwater", "goldenoats", "calmtea", "gallop", "springstep", "tonic" };
        static readonly HashSet<string> ForYou = new HashSet<string> { "apple", "lemonade" };
        static readonly HashSet<string> Sets = new HashSet<string> { "set_jump", "set_barrel", "set_dressage", "set_race", "set_champion", "set_trail", "set_allround" };

        public static bool IsSet(string id) => Sets.Contains(id);
        public static string Worn => RanchStore.GetText(SetKey, "");

        /// <summary>The Use button's words for an item in the bag, or null when it has none here.</summary>
        public static string UseLabel(string id, RanchHorse horse)
        {
            if (ForYou.Contains(id)) return id == "apple" ? "Eat" : "Drink";
            if (Sets.Contains(id)) return Worn == id ? "Take off" : "Ride in it";
            var grown = Plants.Grown(id);                  // garden crops (B1508): to a horse beside you, else to you
            if (grown != null)
            {
                if (horse != null && grown.eat.Contains("h") && (!horse.wild || horse.Tamed)) return "Give to " + Name(horse);
                return grown.eat.Contains("y") ? "Eat" : null;
            }
            if (!HorseFood.Contains(id)) return null;
            if (horse == null) return null;
            return "Give to " + Name(horse);
        }

        static string Name(RanchHorse h) => h != null && h.Needs != null ? h.Needs.displayName : "the horse";

        /// <summary>Your mount, or the nearest horse within 3.5 m of you on foot.</summary>
        public static RanchHorse HorseBy(RanchPlayer p)
        {
            if (p == null) return null;
            if (p.Mount != null) return p.Mount;
            RanchHorse best = null;
            float bd = 3.5f * 3.5f;
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                float d = (h.transform.position - p.transform.position).sqrMagnitude;
                if (d < bd) { bd = d; best = h; }
            }
            return best;
        }

        /// <summary>Uses one of an item. Returns the line to show.</summary>
        public static string Use(string id, RanchPlayer p)
        {
            if (RanchWallet.Count(id) < 1) return "";
            if (Sets.Contains(id))
            {
                bool off = Worn == id;
                RanchStore.SetText(SetKey, off ? "" : id);
                RanchStore.Flush();
                var it = Goods.Get(id);
                return off ? "Back to your everyday tack." : $"Your horses now go in the {(it != null ? it.name : "set")} when you ride.";
            }
            if (ForYou.Contains(id))
            {
                var rs = Rider.RiderStamina.Instance;
                RanchWallet.Add(id, -1);
                if (id == "apple")
                {
                    if (rs != null) rs.Restore(0.5f);
                    RanchWallet.BoostUntil = Mathf.Max(RanchWallet.BoostUntil, Time.time + 60f);
                    return "A crisp apple: breath back, and a quick step for a minute.";
                }
                if (rs != null) rs.Restore(1f);
                return "Pink lemonade: you have all your breath back.";
            }
            var h = HorseBy(p);
            var grown = Plants.Grown(id);
            if (grown != null)
            {
                bool toHorse = h != null && grown.eat.Contains("h") && (!h.wild || h.Tamed);
                if (!toHorse && !grown.eat.Contains("y")) return "Stand beside your horse to give it this.";
                RanchWallet.Add(id, -1);
                if (toHorse)
                {
                    if (p != null) p.Did("treat");
                    h.Eat(2.5f);
                    if (h.Needs != null) h.Needs.Feed(Mathf.Clamp(grown.sell * 0.018f, 0.08f, 0.4f));
                    return Name(h) + " munches the " + grown.one + ".";
                }
                if (Rider.RiderStamina.Instance != null) Rider.RiderStamina.Instance.Restore(Mathf.Clamp(grown.sell * 0.03f, 0.15f, 0.6f));
                return "Fresh from the garden: you have some breath back.";
            }
            if (h == null) return "Stand beside a horse, or ride one, to give it this.";
            string who = Name(h);
            bool wildOne = h.wild && !h.Tamed;
            if (wildOne && id != "carrot" && id != "sugar") return "A wild horse only takes carrots, sugar or treats from your hand.";
            var n = h.Needs;
            RanchWallet.Add(id, -1);
            if (p != null) p.Did("treat");
            switch (id)
            {
                case "carrot":
                case "sugar":
                    h.Eat(id == "carrot" ? 2.5f : 1.2f);
                    if (wildOne)
                    {
                        bool was = h.Trust >= 0.999f;
                        h.Befriend(id == "carrot" ? 0.2f : 0.12f, 1f);
                        return h.Trust >= 0.999f ? who + " trusts you now." + (was ? "" : "  " + RanchWallet.Earn(40, 25)) : who + " takes it from your hand.";
                    }
                    if (n != null) n.Feed(id == "carrot" ? 0.15f : 0.05f);
                    return id == "carrot" ? who + " crunches the carrot." : who + " licks the sugar from your hand.";
                case "powergrain":
                    if (n != null) n.Feed(0.45f);
                    h.Eat(4f);
                    h.Refill();
                    return who + " eats the power grain: well fed and full of energy.";
                case "mash":
                    if (n != null) n.Feed(0.2f);
                    h.Eat(3f);
                    h.Refill();
                    return who + " eats the warm mash: full of energy.";
                case "springwater":
                    if (n != null) n.Drink(0.6f);
                    Backlog.HorseStats.TrainCalm(h, 0.02f);
                    return who + " drinks the spring water and settles.";
                case "goldenoats":
                    if (n != null) { n.TrainSpeed(0.05f); n.Feed(1f); n.Drink(1f); }     // Feed saves the speed too
                    h.Eat(4f);
                    h.Refill();
                    return who + " eats the golden oats: full, and a little faster for good.";
                case "calmtea":
                    Backlog.HorseStats.TrainCalm(h, 0.08f);
                    return who + " sips the tea and is calmer for good.";
                case "gallop":
                    gallopUntil = Time.time + ElixirSeconds;
                    return "Gallop elixir: your horse gallops 15% faster for 10 minutes.";
                case "springstep":
                    jumpUntil = Time.time + ElixirSeconds;
                    return "Spring-step elixir: cleaner jumps for 10 minutes.";
                case "tonic":
                    gallopUntil = Mathf.Max(gallopUntil, Time.time + TonicSeconds);
                    jumpUntil = Mathf.Max(jumpUntil, Time.time + TonicSeconds);
                    return "Champion's tonic: faster gallop and cleaner jumps for 15 minutes.";
            }
            return "";
        }

        // ------------------------------------------------------------------ boosts on the ridden horse

        static bool Wearing(string set) => Worn == set && Owns(set) || Worn == "set_champion" && Owns("set_champion");

        void ApplyBoosts(RanchHorse h)
        {
            bool gallop = Time.time < gallopUntil, jump = Time.time < jumpUntil;
            bool all = Worn == "set_allround" && Owns("set_allround");          // half of each show set's lift (B1568)
            h.speedBoost = (gallop ? 1.15f : 1f) * (Wearing("set_race") ? 1.05f : all ? 1.025f : 1f) * (Owns("trailboots") ? 1.03f : 1f);
            h.jumpBoost = (jump ? 1.3f : 1f) * (Wearing("set_jump") ? 1.2f : all ? 1.1f : 1f);
            h.turnBoost = Wearing("set_barrel") ? 1.12f : all ? 1.06f : 1f;
            h.showPoints = Wearing("set_dressage") ? 3f : all ? 1.5f : 0f;
        }

        /// <summary>The Westgate Saddlery's gear at work on the horse you ride (B1568), every 5 seconds: the endurance set gives
        /// back half of what the ride uses up, and under a fly bonnet the horse grows calmer as it goes.</summary>
        void RideGear(RanchHorse h)
        {
            if (Time.time < rideAt) return;
            float dt = Mathf.Min(Time.time - rideAt + 5f, 10f);
            rideAt = Time.time + 5f;
            if (h.Needs == null || h.Gait <= 0) return;
            if (Worn == "set_trail" && Owns("set_trail"))
            {
                h.Needs.Feed(dt / (h.Needs.hungerMinutes * 60f) * 0.5f);
                h.Needs.Drink(dt / (h.Needs.thirstMinutes * 60f) * 0.5f);
            }
            if (Owns("flybonnet")) Backlog.HorseStats.TrainCalm(h, 0.0004f);
        }

        static void ClearBoosts(RanchHorse h)
        {
            if (h == null) return;
            h.speedBoost = h.jumpBoost = h.turnBoost = 1f;
            h.showPoints = 0f;
        }

        /// <summary>Minutes left on the elixirs, for the bag ("" when none is working).</summary>
        public static string Working()
        {
            var parts = new List<string>();
            if (Time.time < gallopUntil) parts.Add($"faster gallop {Mathf.CeilToInt((gallopUntil - Time.time) / 60f)} min");
            if (Time.time < jumpUntil) parts.Add($"cleaner jumps {Mathf.CeilToInt((jumpUntil - Time.time) / 60f)} min");
            var w = Goods.Get(Worn);
            if (w != null && Owns(w.id)) parts.Add("riding in the " + w.name);
            return string.Join(", ", parts);
        }

        // ------------------------------------------------------------------ upgrades at the ranch

        void ShowPractice(bool on)
        {
            practiceShown = on;
            if (practice == null) return;
            foreach (var r in practice.GetComponentsInChildren<Renderer>(true)) r.enabled = on;
            foreach (var c in practice.GetComponentsInChildren<Collider>(true)) c.enabled = on;
        }

        void MakeLights()
        {
            foreach (var st in FindObjectsByType<RanchStation>(FindObjectsSortMode.None))
            {
                if (lights.Count >= 4) break;
                if (st.kind == RanchStation.Kind.Pump) continue;
                var go = new GameObject("Econ yard light");
                go.transform.position = st.transform.position + Vector3.up * 2.8f;
                var l = go.AddComponent<Light>();
                l.type = LightType.Point;
                l.range = 10f;
                l.intensity = 2.2f;
                l.color = new Color(1f, 0.82f, 0.58f);
                l.shadows = LightShadows.None;
                l.renderMode = LightRenderMode.ForceVertex;     // cheap: no per-pixel cost on the 3 GB iPad
                go.SetActive(false);
                lights.Add(l);
            }
        }

        void Update()
        {
            if (Time.time < tickAt) return;
            tickAt = Time.time + 0.5f;

            // The ridden horse gets the elixir and tack-set lifts; the last one is cleared when you get off.
            var m = player != null ? player.Mount : null;
            if (m != lastMount) { ClearBoosts(lastMount); lastMount = m; }
            if (m != null) { ApplyBoosts(m); RideGear(m); }

            if (Owns("practicejumps") != practiceShown) ShowPractice(!practiceShown);

            if (Owns("lights"))
            {
                if (lights.Count == 0) MakeLights();
                bool night = RanchClock.Instance != null && RanchClock.Instance.Night;
                foreach (var l in lights) if (l != null && l.gameObject.activeSelf != night) l.gameObject.SetActive(night);
            }

            bool waterers = Owns("waterers"), mats = Owns("mats"), rug = Owns("rug_stable");
            if (((waterers || rug) && Time.time > waterAt) || (mats && Day != seenDay))
            {
                bool morning = Day != seenDay;
                float dt = Time.time - waterAt + 5f;
                waterAt = Time.time + 5f;
                foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                {
                    if (!h.Tamed || h.StallNumber <= 0 || h.Needs == null || h.Ridden) continue;
                    var stall = RanchStall.Numbered(h.StallNumber);
                    if (stall == null || (stall.transform.position - h.transform.position).sqrMagnitude > 25f) continue;
                    // Automatic waterer: tops up two thirds of what the horse drinks, so it gets thirsty a third as fast.
                    if (waterers) h.Needs.Drink(Mathf.Min(dt, 10f) / (h.Needs.thirstMinutes * 60f) * 0.67f);
                    // Fleece stable rug (B1568): a warm horse burns less feed, so it gets hungry about a third slower.
                    if (rug) h.Needs.Feed(Mathf.Min(dt, 10f) / (h.Needs.hungerMinutes * 60f) * 0.35f);
                    if (mats && morning) { h.Refill(); Backlog.HorseStats.TrainCalm(h, 0.01f); }
                }
            }
            if (Day != seenDay) seenDay = Day;

            // A gem a day for finishing all of the day's tasks (B422).
            if (RanchStore.GetInt(TaskGemKey, 0) != Day)
            {
                var today = RanchTasks.Today();
                bool all = today.Length > 0;
                foreach (var t in today) if (!RanchTasks.Done(t)) { all = false; break; }
                if (all)
                {
                    RanchStore.SetInt(TaskGemKey, Day);
                    string g = RanchWallet.EarnGems(1);
                    Gathering.Note("Every task done today: " + g + ".");
                }
            }
        }
    }
}
