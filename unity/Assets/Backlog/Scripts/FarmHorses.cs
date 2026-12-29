using System.Collections.Generic;
using Breeds;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Backlog
{
    /// <summary>
    /// The horses that live in the farm barns around the world (B1917; user, Dec 29, 2026: "Farms around the game world should have
    /// named horses in their barn stalls", "Random breeds, etc"). Every stall has one, with its name, breed, sex and age on the brass
    /// plate. No two horses share a name, and no breed comes twice before all have come once. Who lives where is drawn from the saved
    /// game's own number, so your neighbors' horses stay the same from day to day and are others in a new game. They are still copies
    /// of herd horses, as in Rosa's pen, made one at a time for the one barn you are near and let go when you leave, so the 3 GB iPad
    /// never holds more than six. They are solid. Their owners will bargain over them (FarmDeal, B1918): one you buy leaves its stall
    /// empty for good, and a horse you sell to a farm moves into an empty stall there under its own name.
    /// </summary>
    public class FarmHorses : MonoBehaviour
    {
        const float ShowFrom = 75f, HideFrom = 110f;

        static readonly string[] Names =
        {
            "Clementine", "Bandit", "Willow", "Copper", "Magnolia", "Ranger", "Hazel", "Buckshot", "Sundance", "Olive", "Jasper", "Winnie",
            "Thunder", "Peaches", "Huckleberry", "Nutmeg", "Gypsy", "Cactus", "Starlight", "Rebel", "Bonnie", "Chief", "Marigold", "Diesel",
            "Cricket", "Sage", "Boone", "Dolly", "Tango", "Pearl", "Waylon", "Buttercup", "Ghost", "Penny", "Cinnamon", "Duke", "Luna",
            "Smoky", "Fern", "Maverick", "Honey", "Domino", "Sparrow", "Whiskers", "Misty", "Gus", "Stormy", "Licorice", "Sunny", "Tulip",
        };

        public class Resident
        {
            public string name, breed, kind, about; public int coat, years; public float size = 1f;
            public string key; public float[] stats; public bool yours;      // yours: a horse you sold to this farm
        }

        public class Barn
        {
            public Vector3 at;
            public string title = "the farm", who = "The farmer", id;
            public readonly List<FarmStall> stalls = new List<FarmStall>();
            public readonly List<Resident> live = new List<Resident>();
        }

        public static FarmHorses Instance { get; private set; }
        /// <summary>The barn whose horses stand here now, or null.</summary>
        public Barn Here => here;

        readonly List<Barn> barns = new List<Barn>();
        readonly List<GameObject> shown = new List<GameObject>();
        Barn here;
        bool looked;
        float nextAt;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<FarmHorses>() != null) return;
            Instance = p.gameObject.AddComponent<FarmHorses>();
            p.gameObject.AddComponent<FarmDeal>();
        }

        void Update()
        {
            if (Time.time < nextAt) return;
            nextAt = Time.time + 1f;
            if (!looked) { looked = true; barns.AddRange(Settle(HorseDealer.StockSeed)); }
            Vector3 you = transform.position;
            if (here != null && (here.at - you).sqrMagnitude > HideFrom * HideFrom) Clear();
            if (here == null)
                foreach (var b in barns)
                    if ((b.at - you).sqrMagnitude < ShowFrom * ShowFrom) { here = b; break; }
            if (here == null || shown.Count >= here.stalls.Count) return;
            shown.Add(Stand(here, shown.Count));                    // one at a time, so riding up to a barn never stutters
            nextAt = Time.time + 0.15f;
        }

        void Clear()
        {
            foreach (var go in shown) if (go != null) Destroy(go);
            shown.Clear();
            here = null;
        }

        void OnDestroy() => Clear();

        /// <summary>Who lives in which barn, from this number, with every plate written.</summary>
        static List<Barn> Settle(int seed, bool saved = true)
        {
            var barns = new List<Barn>();
            foreach (var st in FindObjectsByType<FarmStall>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                Barn b = barns.Find(q => q.stalls[0].transform.parent == st.transform.parent);
                if (b == null) barns.Add(b = new Barn { at = st.transform.parent.position });
                b.stalls.Add(st);
            }
            barns.Sort((a, b) => a.at.x != b.at.x ? a.at.x.CompareTo(b.at.x) : a.at.z.CompareTo(b.at.z));       // the same order every time
            var rng = new System.Random(seed * 31 + 1917);
            var breeds = new List<BreedCatalog.Breed>();
            foreach (var b in BreedCatalog.All) if (HorseDealer.Template(b.name) != null) breeds.Add(b);
            if (breeds.Count == 0) return new List<Barn>();
            var names = new List<string>(Names);
            Shuffle(breeds, rng);
            Shuffle(names, rng);
            int n = 0;
            foreach (var b in barns)
            {
                b.id = Mathf.RoundToInt(b.at.x) + "_" + Mathf.RoundToInt(b.at.z);
                NameOf(b);
                b.stalls.Sort((p, q) => string.CompareOrdinal(p.name, q.name));
                foreach (var st in b.stalls)
                {
                    var breed = breeds[n % breeds.Count];
                    // Ages 1 to 22, most of them grown.
                    int years = rng.Next(5) == 0 ? 1 + rng.Next(3) : 4 + rng.Next(10) + rng.Next(10);
                    bool female = rng.Next(2) == 0;
                    string sex = years < 4 ? (female ? "filly" : "colt") : female ? "mare" : rng.Next(3) == 0 ? "stallion" : "gelding";
                    int coats = breed.coats != null ? breed.coats.Length : 0;
                    var who = new Resident
                    {
                        name = names[n % names.Count], breed = breed.name, kind = sex, years = years, coat = coats > 0 ? rng.Next(coats) : 0,
                        about = $"{breed.name} {sex}, {years} {(years == 1 ? "year" : "years")}",
                        size = years == 1 ? 0.84f : years == 2 ? 0.91f : years == 3 ? 0.96f : 1f,
                    };
                    who.about = char.ToUpperInvariant(who.about[0]) + who.about.Substring(1);
                    who.key = "farmstall_" + b.id + "_" + b.live.Count + "_";
                    who.stats = HorseDealer.OfferStats(new HorseDealer.Offer { key = who.key + who.name, breed = who.breed, coat = who.coat, kind = who.kind, beginner = years > 15 });
                    b.live.Add(saved ? Kept(who) : who);
                    Plate(b, b.live.Count - 1);
                    n++;
                }
            }
            return barns;
        }

        static void Plate(Barn b, int i)
        {
            var plate = b.stalls[i].plate;
            var who = b.live[i];
            if (plate != null) plate.Keep(who != null ? who.name : "Empty stall", who != null ? who.about : "");
        }

        /// <summary>The farm this barn belongs to: the nearest farm or ranch on the map.</summary>
        static void NameOf(Barn b)
        {
            var map = FindFirstObjectByType<World.WorldMap>();
            if (map == null || map.places == null) return;
            float best = 160f * 160f;
            foreach (var p in map.places)
            {
                if (p == null || p.name == null || p.name == "Your Ranch" || !p.name.Contains("Farm") && !p.name.Contains("Ranch")) continue;
                float dx = p.x - b.at.x, dz = p.z - b.at.z, d = dx * dx + dz * dz;
                if (d >= best) continue;
                best = d;
                b.title = p.Shown;
                int own = b.title.IndexOf("'s ", System.StringComparison.Ordinal);
                b.who = own > 0 ? b.title.Substring(0, own) : "The rancher";
            }
        }

        // ------------------------------------------------------------------ bought and sold (B1918)

        /// <summary>Who stands in a stall now: the horse that always did, nobody once you bought it, or one you sold to the farm.</summary>
        static Resident Kept(Resident first)
        {
            int state = RanchStore.GetInt(first.key + "state", 0);
            if (state == 0) return first;
            if (state == 1) return null;
            var r = new Resident
            {
                key = first.key, yours = true, years = 8, name = RanchStore.GetText(first.key + "name", "Horse"), breed = RanchStore.GetText(first.key + "breed", ""),
                kind = RanchStore.GetText(first.key + "kind", "mare"), coat = RanchStore.GetInt(first.key + "coat", 0), stats = new float[6],
            };
            for (int i = 0; i < 6; i++) r.stats[i] = RanchStore.GetFloat(first.key + "s" + i, 0.4f);
            r.about = $"{r.breed} {r.kind}, was yours";
            return r;
        }

        /// <summary>The horse has gone to its new owner: its stall is empty.</summary>
        public void Leave(Barn b, Resident who)
        {
            int i = b.live.IndexOf(who);
            if (i < 0) return;
            RanchStore.SetInt(who.key + "state", 1);
            b.live[i] = null;
            Again(b, i);
        }

        /// <summary>The number of an empty stall at this barn that a horse of this breed can move into, or -1.</summary>
        public static int Room(Barn b, string breed) => HorseDealer.Template(breed) != null ? b.live.IndexOf(null) : -1;

        /// <summary>A horse you sold moves into stall i, with its name on the plate. Call it before the horse leaves your ranch.</summary>
        public void MoveIn(Barn b, int i, RanchHorse h)
        {
            string key = "farmstall_" + b.id + "_" + i + "_", breed = Market.HorseMarket.BreedName(h);
            var src = HorseDealer.Template(breed);
            int coat = Mathf.Max(0, h.coatIndex);
            string named = h.coatNames != null && coat < h.coatNames.Length ? h.coatNames[coat] : "";
            if (src != null && src.coatNames != null && src.coatNames.Length > 0)
            {
                coat = Mathf.Min(coat, src.coatNames.Length - 1);
                for (int k = 0; k < src.coatNames.Length; k++)
                    if (string.Equals(src.coatNames[k], named, System.StringComparison.OrdinalIgnoreCase)) { coat = k; break; }
            }
            RanchStore.SetInt(key + "state", 2);
            RanchStore.SetText(key + "name", h.Needs != null ? h.Needs.displayName : "Horse");
            RanchStore.SetText(key + "breed", breed);
            RanchStore.SetText(key + "kind", string.IsNullOrEmpty(h.kind) || h.kind == "horse" ? "mare" : h.kind);
            RanchStore.SetInt(key + "coat", coat);
            var st = Market.HorseMarket.Stats(h);
            for (int k = 0; k < 6 && k < st.Length; k++) RanchStore.SetFloat(key + "s" + k, st[k]);
            b.live[i] = Kept(new Resident { key = key });
            Again(b, i);
        }

        void Again(Barn b, int i)
        {
            Plate(b, i);
            if (b != here || i >= shown.Count) return;               // not made yet: it comes in its turn
            if (shown[i] != null) Destroy(shown[i]);
            shown[i] = Stand(b, i);
        }

        /// <summary>What a horse at a farm is worth: its breed's price, by its talents and its age.</summary>
        public static int Value(Resident r)
        {
            var cat = BreedCatalog.Find(r.breed);
            float list = cat != null ? cat.price : 300f, avg = 0f;
            foreach (float v in r.stats) avg += v / r.stats.Length;
            float age = r.years < 4 ? 0.85f : r.years > 17 ? 0.7f : r.years > 13 ? 0.85f : 1f;
            return Mathf.Max(40, Mathf.RoundToInt(list * (0.5f + 1.1f * avg) * age / 5f) * 5);
        }

        static void Shuffle<T>(List<T> list, System.Random rng)
        {
            for (int i = list.Count - 1; i > 0; i--) { int j = rng.Next(i + 1); (list[i], list[j]) = (list[j], list[i]); }
        }

        static GameObject Stand(Barn b, int i)
        {
            var st = b.stalls[i];
            var who = b.live[i];
            if (who == null || st == null) return null;                      // an empty stall
            var src = HorseDealer.Template(who.breed);
            if (src == null) return null;
            var slot = new GameObject("Farm Horse Slot").transform;
            slot.SetPositionAndRotation(st.Stand, st.transform.rotation);
            var go = Economy.RosaPen.MakeDisplay(src, who.coat, slot, "Farm Horse " + who.name);
            if (go == null) { DestroyImmediate(slot.gameObject); return null; }
            go.transform.localScale *= who.size;
            DestroyImmediate(slot.gameObject);
            // Solid, body and neck, for you and your pets.
            float s = Mathf.Max(0.01f, go.transform.lossyScale.y);
            void Box(Vector3 c, Vector3 size) { var box = go.AddComponent<BoxCollider>(); box.center = c / s * who.size; box.size = size / s * who.size; }
            Box(new Vector3(0f, 1.0f, -0.05f), new Vector3(0.56f, 1.1f, 1.8f));
            Box(new Vector3(0f, 1.6f, 1.0f), new Vector3(0.26f, 0.8f, 0.6f));
            var anim = go.GetComponentInChildren<Animator>();
            if (anim != null) anim.speed = Random.Range(0.85f, 1.1f);
            return go;
        }

        /// <summary>For the build's stills: the horses of the barn nearest this spot, with the plates written. The caller destroys what it returns.</summary>
        public static List<GameObject> StillShow(Vector3 near)
        {
            var made = new List<GameObject>();
            Barn best = null;
            foreach (var b in Settle(1, false)) if (best == null || (b.at - near).sqrMagnitude < (best.at - near).sqrMagnitude) best = b;
            for (int i = 0; best != null && i < best.stalls.Count; i++) { var go = Stand(best, i); if (go != null) made.Add(go); }
            Debug.Log("[Backlog] farm barn horses in the still: " + made.Count);
            return made;
        }
    }
}
