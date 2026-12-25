using System.Collections.Generic;
using Breeds;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Backlog
{
    /// <summary>
    /// Juan's Breeding Barn (design points 8, 22 and 32; backlog B310): breed one of your mares to one of your
    /// stallions or to one of Juan's two stud stallions. The foal is born in a free stall of your barn
    /// FoalDays game days later. It takes its breed (and, for a matching breed, its coat) from one parent, and
    /// its speed and jumping from both parents with a little luck either way. Better parents cost more, and
    /// Juan's best studs need a higher level.
    ///
    /// A foal is small at birth and grows to full size over GrowDays game days; it can't be ridden until it is
    /// RideDays old. Like Rosa's horses, a foal is a copy of a herd horse of its breed, so it costs the 3 GB iPad
    /// almost no memory. Foals are kept per profile and put back in their stalls at every start.
    /// Needs no scene-build step: it adds itself to the player when the ranch scene loads.
    /// </summary>
    public class Breeding : MonoBehaviour
    {
        public const string ShopName = "Breeding Barn";
        public const int FoalDays = 4, GrowDays = 6, RideDays = 4, StudsPerPeriod = 2, DaysPerStud = 3, MinLevel = 2;
        public const float BornSize = 0.6f;
        const string CountKey = "foal_count", DueKey = "breed_due_", SireKey = "breed_sire_";

        public static Breeding Instance { get; private set; }
        public static bool IsOpen => Instance != null && Instance.open;
        /// <summary>Juan's studs of this period, for the horses standing in his barn (Economy.StudBarn, B425).</summary>
        public List<Sire> JuanStuds() => Studs();

        /// <summary>A sire: one of your stallions (horse set) or one of Juan's studs (horse null).</summary>
        public class Sire { public RanchHorse horse; public string breed, name; public float speed, jumping, turn = 0.5f, obedience = 0.5f, calm = 0.5f, dressage = 0.5f; public int coat = -1, fee, level = 1; }

        RanchPlayer player;
        bool open;
        Vector3 openedAt;
        string said = "";
        float saidUntil, checkAt;
        RanchHorse mare;
        List<RanchHorse> ownedCache;
        float ownedAt;
        GUIStyle label, button, title;
        static Transform foalRoot;
        readonly List<Sire> studs = new List<Sire>();
        int studPeriod = -1, waitDay;
        int marePage, sirePage;
        bool ownSires;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<Breeding>() != null) return;
            var b = p.gameObject.AddComponent<Breeding>();
            b.player = p;
            foalRoot = null;
            try { b.SpawnFoals(); }
            catch (System.Exception e) { Debug.LogError("[Breeding] could not bring back foals: " + e); }
        }

        void Awake()
        {
            Instance = this;
            RanchShop.OpenSpecial += OpenFor;
            RanchPlayer.ExtraOver += Over;
            RanchPlayer.RefuseRide += TooYoung;
        }

        void OnDestroy()
        {
            if (Instance == this) Instance = null;
            RanchShop.OpenSpecial -= OpenFor;
            RanchPlayer.ExtraOver -= Over;
            RanchPlayer.RefuseRide -= TooYoung;
        }

        bool OpenFor(string shop)
        {
            if (shop == null || !shop.Contains(ShopName)) return false;
            if (Economy.ShopHours.Shut(shop)) return true;          // B550: Juan keeps shop hours
            open = true;
            mare = null;
            openedAt = transform.position;
            said = "";
            if (player != null) player.Did("town");
            return true;
        }

        bool Over(Vector2 gui) => open;

        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));

        void Update()
        {
            if (open)
            {
                if (player != null && player.Riding) open = false;
                Vector3 d = transform.position - openedAt;
                d.y = 0f;
                if (d.magnitude > 9f) open = false;
            }
            if (Time.unscaledTime < checkAt) return;
            checkAt = Time.unscaledTime + 2f;
            Deliver();
            Grow();
        }

        // ------------------------------------------------------------------ horses

        /// <summary>Owned grown horses at the ranch (mer-horses stay in the sea and are left out).</summary>
        static List<RanchHorse> Owned()
        {
            var list = new List<RanchHorse>();
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.InstanceID))
            {
                if (h == null || !h.isActiveAndEnabled || h.Needs == null) continue;
                if (h.wild && !(h.Tamed && h.AtRanch)) continue;
                if (h.gameObject.name.StartsWith("MerHorse")) continue;
                if (IsFoal(h) && AgeDays(h) < RideDays) continue;
                list.Add(h);
            }
            return list;
        }

        /// <summary>The catalog breed of a horse, or null for the farm's Paint and the Akhal-Teke body.</summary>
        public static string BreedOf(RanchHorse h)
        {
            if (h == null) return null;
            var hb = h.GetComponent<HorseBreed>();
            if (hb != null && !string.IsNullOrEmpty(hb.breed)) return hb.breed;
            if (h.gameObject.name == "AkhalTekeHorse" && Creator.CreatorLook.Done) return "Morgan";   // the creator's starter Morgan
            return null;
        }

        static string BreedLabel(RanchHorse h)
        {
            string b = BreedOf(h);
            if (b != null) return b;
            return h.gameObject.name == "PaintHorse" ? "Paint" : h.gameObject.name.Contains("Akhal") ? "Akhal-Teke" : "horse";
        }

        static string Name(RanchHorse h) => h.Needs != null ? h.Needs.displayName : h.gameObject.name;

        public static bool InFoal(RanchHorse h) => h != null && RanchStore.GetInt(DueKey + h.gameObject.name, 0) > 0;
        public static bool IsFoal(RanchHorse h) => h != null && h.gameObject.name.StartsWith("Foal");
        public static int AgeDays(RanchHorse h) => IsFoal(h) ? Day - RanchStore.GetInt(h.gameObject.name.ToLowerInvariant() + "_born", Day) : 99;

        string TooYoung(RanchHorse h)
        {
            if (!IsFoal(h) || AgeDays(h) >= RideDays) return null;
            int left = RideDays - AgeDays(h);
            return $"{Name(h)} is too young to carry a rider. Wait {left} more day{(left == 1 ? "" : "s")}.";
        }

        /// <summary>"in foal, 2 days to go" or "3 days old" for the care panel (shown by HorseSex).</summary>
        public static string Note(RanchHorse h)
        {
            if (h == null) return null;
            int due = RanchStore.GetInt(DueKey + h.gameObject.name, 0);
            if (due > 0) { int left = Mathf.Max(0, due - Day); return left == 0 ? "foal due today" : $"in foal, {left} day{(left == 1 ? "" : "s")} to go"; }
            if (IsFoal(h) && AgeDays(h) < GrowDays) { int a = AgeDays(h); return a == 0 ? "born today" : $"{a} day{(a == 1 ? "" : "s")} old"; }
            return null;
        }

        // ------------------------------------------------------------------ sires

        static int Seed
        {
            get
            {
                int s = RanchStore.GetInt("breed_seed", 0);
                if (s == 0) { s = Random.Range(1, 1 << 30); RanchStore.SetInt("breed_seed", s); }
                return s;
            }
        }

        /// <summary>Juan's two stud stallions, changing every three game days.</summary>
        List<Sire> Studs()
        {
            int period = (Day - 1) / DaysPerStud;
            if (period == studPeriod && studs.Count > 0) return studs;
            studPeriod = period;
            studs.Clear();
            var rng = new System.Random(Seed * 17 + period * 104729);
            var breeds = new List<BreedCatalog.Breed>();
            foreach (var b in BreedCatalog.All) if (b != null && HorseDealer.Template(b.name) != null) breeds.Add(b);
            string[] names = { "Midnight Star", "Copper Creek", "Silver Ridge", "Big Sky", "Prairie King", "Lucky Bandit", "Northwind", "Sundance" };
            for (int i = 0; i < StudsPerPeriod && breeds.Count > 0; i++)
            {
                var b = breeds[rng.Next(breeds.Count)];
                breeds.Remove(b);
                float sp = 0.5f + 0.35f * (float)rng.NextDouble(), jp = 0.5f + 0.35f * (float)rng.NextDouble();
                int coats = b.coats != null ? b.coats.Length : 0;
                var s = new Sire { breed = b.name, name = names[rng.Next(names.Length)], speed = sp, jumping = jp, coat = coats > 0 ? rng.Next(coats) : 0,
                    turn = 0.45f + 0.35f * (float)rng.NextDouble(), obedience = 0.45f + 0.35f * (float)rng.NextDouble(), calm = 0.45f + 0.35f * (float)rng.NextDouble() };
                // Dressage (B1311) from the stud's obedience, with the breed's head start; no extra draw, so the
                // rest of the stud list stays as it was.
                s.dressage = Mathf.Clamp01(0.2f + 0.6f * s.obedience + HorseStats.DressageLean(b.name));
                float best = Mathf.Max(sp, jp);
                // Breed prices were cut on Dec 24 (B1131: new = 100 + old / 5); 110 + 0.4 x the new price keeps the stud fees as they were.
                s.fee = Mathf.RoundToInt((110f + b.price * 0.4f + 500f * (best - 0.5f)) / 25f) * 25;
                s.level = best >= 0.78f ? 8 : best >= 0.68f ? 5 : 2;
                studs.Add(s);
            }
            return studs;
        }

        List<Sire> Sires()
        {
            var list = new List<Sire>();
            foreach (var h in ownedCache ?? Owned())
                if (HorseSex.Of(h) == "stallion")
                    list.Add(new Sire { horse = h, breed = BreedOf(h), name = Name(h), speed = h.Needs.speed, jumping = h.Needs.jumping, coat = h.coatIndex, fee = 0,
                        turn = HorseStats.Turn(h), obedience = HorseStats.Obedience(h), calm = HorseStats.Calm(h), dressage = HorseStats.DressageSkill(h) });
            list.AddRange(Studs());
            return list;
        }

        /// <summary>Juan's fee: better parents cost more (design point 22).</summary>
        public static int Fee(RanchHorse dam, Sire sire)
        {
            float avg = (dam.Needs.speed + dam.Needs.jumping + sire.speed + sire.jumping) / 4f * 0.7f
                      + (HorseStats.Turn(dam) + HorseStats.Obedience(dam) + HorseStats.Calm(dam) + sire.turn + sire.obedience + sire.calm) / 6f * 0.3f;
            return Mathf.RoundToInt((100f + 400f * avg) / 5f) * 5 + sire.fee;
        }

        // ------------------------------------------------------------------ breeding

        string Breed(RanchHorse dam, Sire sire)
        {
            if (RanchWallet.Level < MinLevel) return $"Juan: come back at level {MinLevel}; a foal is a lot of work.";
            if (RanchWallet.Level < sire.level) return $"Juan: {sire.name} is for breeders of level {sire.level} and up.";
            if (InFoal(dam)) return $"Juan: {Name(dam)} is already in foal.";
            string foalBreed = PickBreed(dam, sire, new System.Random());
            if (foalBreed == null) return "Juan: I can't match that pair. Try one of my studs.";
            int fee = Fee(dam, sire);
            if (!RanchWallet.Spend(fee)) return "Not enough coins.";
            string k = dam.gameObject.name;
            RanchStore.SetInt(DueKey + k, Day + FoalDays);
            // The sire is written down when bred, so the foal is the same even if the stallion is sold or moved.
            RanchStore.SetText(SireKey + k, string.Format(System.Globalization.CultureInfo.InvariantCulture, "{0}|{1:0.000}|{2:0.000}|{3}|{4}|{5:0.000}|{6:0.000}|{7:0.000}",
                sire.breed ?? "", sire.speed, sire.jumping, sire.coat, sire.name.Replace("|", " "), sire.turn, sire.obedience, sire.calm));
            RanchStore.Flush();
            if (player != null) player.Did("breed");
            return $"{Name(dam)} is in foal to {sire.name}. The foal is due in {FoalDays} days, in a free stall of your barn.  " + RanchWallet.Earn(0, 10);
        }

        /// <summary>The foal's breed: one parent's, at even odds; a parent with no herd copy (the Paint) gives way.</summary>
        static string PickBreed(RanchHorse dam, Sire sire, System.Random rng)
        {
            string a = BreedOf(dam), b = sire.breed;
            if (a != null && HorseDealer.Template(a) == null) a = null;
            if (b != null && HorseDealer.Template(b) == null) b = null;
            if (a == null) return b;
            if (b == null) return a;
            return rng.Next(2) == 0 ? a : b;
        }

        /// <summary>Foals that are due are born into free stalls.</summary>
        void Deliver()
        {
            foreach (var dam in Owned())
            {
                string k = dam.gameObject.name;
                int due = RanchStore.GetInt(DueKey + k, 0);
                if (due <= 0 || Day < due) continue;
                var stall = HorseDealer.FreeStall();
                if (stall == null)
                {
                    if (waitDay != Day) { waitDay = Day; Say($"Juan is keeping {Name(dam)}'s foal until a stall in your barn is free."); }
                    continue;
                }
                string[] s = RanchStore.GetText(SireKey + k, "").Split('|');
                var sire = new Sire { breed = s.Length > 0 && s[0].Length > 0 ? s[0] : null, name = s.Length > 4 ? s[4] : "the stallion" };
                if (s.Length > 2) { float.TryParse(s[1], System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out sire.speed); float.TryParse(s[2], System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out sire.jumping); }
                if (s.Length > 3) int.TryParse(s[3], out sire.coat);
                if (s.Length > 7)
                {
                    var inv = System.Globalization.CultureInfo.InvariantCulture;
                    float.TryParse(s[5], System.Globalization.NumberStyles.Float, inv, out sire.turn);
                    float.TryParse(s[6], System.Globalization.NumberStyles.Float, inv, out sire.obedience);
                    float.TryParse(s[7], System.Globalization.NumberStyles.Float, inv, out sire.calm);
                }
                var rng = new System.Random(k.GetHashCode() ^ due * 7919);
                string breed = PickBreed(dam, sire, rng);
                RanchStore.SetInt(DueKey + k, 0);
                if (breed == null) { RanchStore.Flush(); continue; }
                var src = HorseDealer.Template(breed);
                var cat = BreedCatalog.Find(breed);
                int coats = cat != null && cat.coats != null ? cat.coats.Length : (src.coatNames != null ? src.coatNames.Length : 1);
                // Coat: from the parent of the foal's breed when known, else drawn from the breed's coats.
                int coat = breed == BreedOf(dam) ? dam.coatIndex : breed == sire.breed ? sire.coat : -1;
                if (coat < 0 || coat >= coats || rng.Next(4) == 0) coat = rng.Next(Mathf.Max(1, coats));
                bool filly = rng.Next(2) == 0;
                // Talents: the parents' average, a small lift for good care and a little luck either way.
                float sp = Mathf.Clamp(0.5f * (dam.Needs.speed + sire.speed) + 0.03f + (float)(rng.NextDouble() - 0.5) * 0.14f, 0.1f, 0.92f);
                float jp = Mathf.Clamp(0.5f * (dam.Needs.jumping + sire.jumping) + 0.03f + (float)(rng.NextDouble() - 0.5) * 0.14f, 0.1f, 0.92f);

                int n = RanchStore.GetInt(CountKey, 0) + 1;
                string f = "foal_" + n + "_";
                RanchStore.SetText(f + "breed", breed);
                RanchStore.SetInt(f + "coat", coat);
                RanchStore.SetText(f + "sex", filly ? "filly" : "colt");
                RanchStore.SetText(f + "dam", Name(dam));
                RanchStore.SetText(f + "sire", sire.name);
                RanchStore.SetInt("foal" + n + "_born", Day);
                RanchStore.SetFloat("ranch_need_Foal" + n + "_speed", sp);      // read by HorseNeeds.Awake
                RanchStore.SetFloat("ranch_need_Foal" + n + "_jumping", jp);
                float Mix(float a, float b) => Mathf.Clamp(0.5f * (a + b) + 0.02f + (float)(rng.NextDouble() - 0.5) * 0.14f, 0.1f, 0.92f);
                HorseStats.SetFor("Foal" + n, Mix(HorseStats.Turn(dam), sire.turn), Mix(HorseStats.Obedience(dam), sire.obedience), Mix(HorseStats.Calm(dam), sire.calm),
                    Mix(HorseStats.DressageSkill(dam), sire.dressage));
                RanchStore.SetInt(CountKey, n);
                var h = Spawn(n, src, coat, filly ? "filly" : "colt", 0, stall);
                if (h == null) { RanchStore.SetInt(CountKey, n - 1); RanchStore.Flush(); continue; }
                h.TakeStall(stall);
                RanchStore.Flush();
                RanchHorse.Roster++;
                if (player != null) player.Did("foal");
                Say($"{Name(dam)} has a {(filly ? "filly" : "colt")}! A {breed} foal by {sire.name}, in stall {stall.number}.  " + RanchWallet.Earn(0, 20));
                return;                                         // one birth at a time, so each gets its own line
            }
        }

        void Say(string s) { said = s; saidUntil = Time.time + 6f; }

        /// <summary>Foals grow from BornSize to full size over GrowDays; at RideDays a filly is a mare, a colt a stallion.</summary>
        void Grow()
        {
            if (foalRoot == null) return;
            foreach (Transform t in foalRoot)
            {
                var h = t.GetComponent<RanchHorse>();
                if (h == null) continue;
                ApplySize(h);
                int age = AgeDays(h);
                if (age >= RideDays && (h.kind == "filly" || h.kind == "colt"))
                {
                    string grown = h.kind == "filly" ? "mare" : "stallion";
                    if (h.Needs != null && !h.Needs.Named) h.Needs.displayName = h.Needs.displayName.Replace(h.kind, grown);
                    h.kind = grown;
                    h.SetTack(true);
                    Say($"{Name(h)} is grown and ready to ride.");
                }
            }
        }

        static void ApplySize(RanchHorse h)
        {
            float full = RanchStore.GetFloat(h.gameObject.name.ToLowerInvariant() + "_full", 1f);
            float k = Mathf.Clamp01(AgeDays(h) / (float)GrowDays);
            float size = Mathf.Lerp(BornSize, 1f, k) * full;
            if (Mathf.Abs(h.transform.localScale.x - size) > 0.002f) h.transform.localScale = Vector3.one * size;
            var fb = h.GetComponent<FoalBuild>();
            if (fb != null) fb.SetAge(1f - k);
        }

        void SpawnFoals()
        {
            int n = RanchStore.GetInt(CountKey, 0), made = 0;
            for (int i = 1; i <= n; i++)
            {
                string f = "foal_" + i + "_";
                if (Market.HorseLedger.Sold("Foal" + i)) continue;      // sold from the horse list (B492)
                string breed = RanchStore.GetText(f + "breed", "");
                var src = HorseDealer.Template(breed);
                if (src == null) { Debug.LogWarning("[Breeding] no herd horse to copy for " + breed); continue; }
                int stallNo = RanchStore.GetInt("ranch_stall_Foal" + i, 0);
                var stall = stallNo > 0 ? RanchStall.Numbered(stallNo) : null;
                string sex = RanchStore.GetText(f + "sex", "filly");
                int age = Day - RanchStore.GetInt("foal" + i + "_born", Day);
                string kind = age >= RideDays ? (sex == "filly" ? "mare" : "stallion") : sex;
                if (Spawn(i, src, RanchStore.GetInt(f + "coat", 0), kind, age, stall) != null) made++;
            }
            if (made > 0) { RanchHorse.Roster++; Debug.Log("[Breeding] foals back in the barn: " + made); }
        }

        /// <summary>Copies a herd horse into an owned horse named Foal&lt;n&gt;, sized for its age.</summary>
        static RanchHorse Spawn(int n, RanchHorse src, int coat, string kind, int age, RanchStall stall)
        {
            if (foalRoot == null) foalRoot = new GameObject("Foals").transform;
            var hold = new GameObject("FoalHold");
            hold.SetActive(false);
            Vector3 at = stall != null ? stall.transform.position + Vector3.up * 0.1f : src.ranchHome + new Vector3(-2f * n, 0.5f, 2f);
            Quaternion rot = stall != null ? stall.transform.rotation : Quaternion.identity;
            var go = Instantiate(src.gameObject, at, rot, hold.transform);
            go.name = "Foal" + n;
            go.SetActive(true);
            var h = go.GetComponent<RanchHorse>();
            h.wild = false;
            h.herd = null;
            h.kind = kind;
            h.home = at;
            h.enabled = true;
            if (h.coatNames != null && h.coatNames.Length > 0) h.coatIndex = Mathf.Clamp(coat, 0, h.coatNames.Length - 1);
            float full = src.transform.localScale.x * ((src.kind == "colt" || src.kind == "filly") ? 1f / 0.9f : 1f);
            RanchStore.SetFloat("foal" + n + "_full", full);
            go.transform.localScale = Vector3.one * Mathf.Lerp(BornSize, 1f, Mathf.Clamp01(age / (float)GrowDays)) * full;
            foreach (var an in go.GetComponentsInChildren<Animator>(true)) an.enabled = true;
            foreach (var r in go.GetComponentsInChildren<Renderer>(true)) r.enabled = true;
            var needs = go.GetComponent<HorseNeeds>();
            if (needs != null)
            {
                string coatName = h.coatNames != null && h.coatIndex >= 0 && h.coatIndex < h.coatNames.Length ? h.coatNames[h.coatIndex] : "";
                needs.displayName = (coatName + " " + kind).Trim();
                needs.hunger = 0.9f;
                needs.thirst = 0.9f;
                needs.coat = 0.9f;
            }
            if (age < GrowDays) go.AddComponent<FoalBuild>().SetAge(1f - age / (float)GrowDays);   // long legs, big head (runs Awake on activation)
            go.transform.SetParent(foalRoot, true);       // active now: Awake runs with the right name
            Destroy(hold);
            h.SetTack(age >= RideDays);
            return h;
        }

        // ------------------------------------------------------------------ screen

        static Rect PanelRect()
        {
            float w = Mathf.Min(Ranch.RanchHud.PanelWidth(0.8f), GameScreen.height * 1.45f), h = GameScreen.height * 0.84f;
            return new Rect((GameScreen.width - w) / 2f, (GameScreen.height - h) / 2f, w, h);
        }

        static int P(float v) => Mathf.RoundToInt(Mathf.Clamp01(v) * 100f);
        public static string Bars(float sp, float jp, float tu, float ob, float ca, float dr = -1f) =>
            $"speed {P(sp)}, jump {P(jp)}, turn {P(tu)}, obey {P(ob)}, calm {P(ca)}" + (dr >= 0f ? $", dressage {P(dr)}" : "");
        static string Bars(RanchHorse h) => Bars(h.Needs.speed, h.Needs.jumping, HorseStats.Turn(h), HorseStats.Obedience(h), HorseStats.Calm(h), HorseStats.DressageSkill(h));

        void OnGUI()
        {
            if (RanchMap.IsOpen) return;
            if (label == null)
            {
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            }
            int u = Mathf.Max(12, Ranch.RanchHud.FontBase / 34);
            label.fontSize = u; title.fontSize = Mathf.RoundToInt(u * 1.2f); button.fontSize = Mathf.RoundToInt(u * 1.0f);

            if (!open)
            {
                // A birth or a grown foal is news even when the screen is shut.
                if (Time.time < saidUntil && said.Length > 0)
                {
                    var r = new Rect(GameScreen.width * 0.2f, GameScreen.height * 0.16f, GameScreen.width * 0.6f, u * 2.6f);
                    GUI.color = new Color(0f, 0f, 0f, 0.55f);
                    Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
                    GUI.color = Color.white;
                    Ranch.RanchHud.Label(r, said, title);
                }
                return;
            }
            GUI.depth = -10;
            Rect p = PanelRect();
            GUI.color = new Color(0f, 0f, 0f, 0.8f);
            Ranch.RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f, y = p.y + pad;
            Ranch.RanchHud.Label(new Rect(p.x, y, p.width, u * 1.8f), "Juan's Breeding Barn", title);
            y += u * 2f;

            if (ownedCache == null || Time.unscaledTime > ownedAt) { ownedCache = Owned(); ownedAt = Time.unscaledTime + 0.5f; }
            var mares = ownedCache.FindAll(h => h != null && HorseSex.Female(h));
            // Picture cards instead of rows of words (B425, B426): first your mares, then the sires, in two
            // groups: Juan's studs and your own stallions.
            Economy.Cards.Layout(true, out int cols, out int rows);
            int per = cols * rows;
            label.alignment = TextAnchor.MiddleCenter;
            if (mare == null)
            {
                Ranch.RanchHud.Label(new Rect(p.x + pad, y, p.width - pad * 2f, u * 2.4f),
                    RanchWallet.Level < MinLevel ? $"Juan breeds for riders of level {MinLevel} and up." :
                    mares.Count == 0 ? "You need a grown mare at your ranch to breed. Rosa sells them." :
                    $"Pick one of your mares. Her foal is born in your barn {FoalDays} days later.", label);
                y += u * 2.6f;
                var area = new Rect(p.x + pad, y, p.width - pad * 2f, p.yMax - y - u * 8.6f);
                Economy.Cards.Pager(new Rect(area.x, area.yMax + u * 0.3f, area.width, u * 2f), ref marePage, mares.Count, per, u);
                for (int i = marePage * per; i < mares.Count && i < (marePage + 1) * per; i++)
                {
                    var m = mares[i];
                    string note = Note(m);
                    bool can = !InFoal(m) && RanchWallet.Level >= MinLevel;
                    if (Economy.Cards.Draw(Economy.Cards.Cell(area, i - marePage * per, cols, rows), Economy.Portraits.For(m), Name(m),
                        $"{BreedLabel(m)} mare\n{Bars(m)}" + (note != null ? $"\n({note})" : ""), InFoal(m) ? "In foal" : "Choose", can, u)) { mare = m; said = ""; sirePage = 0; }
                }
            }
            else
            {
                Ranch.RanchHud.Label(new Rect(p.x + pad, y, p.width - pad * 2f, u * 1.6f), $"Mare: {Name(mare)} ({BreedLabel(mare)}). Pick the sire:", label);
                y += u * 1.8f;
                var all = Sires();
                // Only the studs your level allows are shown (user, Dec 23: "Juan's, too").
                var his = all.FindAll(s => s.horse == null && s.level <= RanchWallet.Level);
                var yours = all.FindAll(s => s.horse != null);
                // The two ways to breed, side by side.
                float tw = (p.width - pad * 2f) * 0.38f, tx = p.x + (p.width - tw * 2f - pad) / 2f;
                var wasColor = GUI.backgroundColor;
                GUI.backgroundColor = ownSires ? wasColor : new Color(0.55f, 0.9f, 0.55f);
                if (Ranch.RanchHud.Button(new Rect(tx, y, tw, u * 2.1f), $"Juan's studs ({his.Count})", button)) { ownSires = false; sirePage = 0; }
                GUI.backgroundColor = ownSires ? new Color(0.55f, 0.9f, 0.55f) : wasColor;
                if (Ranch.RanchHud.Button(new Rect(tx + tw + pad, y, tw, u * 2.1f), $"Your stallions ({yours.Count})", button)) { ownSires = true; sirePage = 0; }
                GUI.backgroundColor = wasColor;
                y += u * 2.5f;
                var sires = ownSires ? yours : his;
                var area = new Rect(p.x + pad, y, p.width - pad * 2f, p.yMax - y - u * 8.6f);
                if (sires.Count == 0)
                    Ranch.RanchHud.Label(new Rect(area.x, area.y, area.width, u * 3f),
                        ownSires ? "You have no grown stallion at your ranch yet. Rosa sells them, or breed to one of Juan's studs." : "Juan has no studs to offer today.", label);
                Economy.Cards.Pager(new Rect(area.x, area.yMax + u * 0.3f, area.width, u * 2f), ref sirePage, sires.Count, per, u);
                for (int i = sirePage * per; i < sires.Count && i < (sirePage + 1) * per; i++)
                {
                    var s = sires[i];
                    bool can = RanchWallet.Level >= s.level;
                    int fee = Fee(mare, s);
                    var pic = s.horse != null ? Economy.Portraits.For(s.horse) : Economy.Portraits.For(s.breed, s.coat);
                    string who = s.horse != null ? $"{s.breed ?? BreedLabel(s.horse)} stallion, yours" : $"Juan's {s.breed} stud";
                    if (Economy.Cards.Draw(Economy.Cards.Cell(area, i - sirePage * per, cols, rows), pic, s.name,
                        $"{who}\n{Bars(s.speed, s.jumping, s.turn, s.obedience, s.calm, s.dressage)}", can ? $"Breed  {fee} coins" : $"Level {s.level}", can && RanchWallet.Coins >= fee, u))
                    {
                        Say(Breed(mare, s));
                        mare = null;
                    }
                }
            }
            label.alignment = TextAnchor.MiddleLeft;
            if (Time.time < saidUntil) Ranch.RanchHud.Label(new Rect(p.x + pad, p.yMax - u * 5.8f, p.width - pad * 2f, u * 2.6f), said, title);
            if (mare != null && Ranch.RanchHud.Button(new Rect(p.x + p.width * 0.18f, p.yMax - u * 3f, p.width * 0.28f, u * 2.4f), "Back", button)) mare = null;
            if (Ranch.RanchHud.Button(new Rect(p.x + p.width * (mare != null ? 0.54f : 0.35f), p.yMax - u * 3f, p.width * 0.28f, u * 2.4f), "Close", button)) open = false;
        }
    }
}
