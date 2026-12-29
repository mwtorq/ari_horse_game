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
    /// never holds more than six. They are solid, and they are not for sale.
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

        class Resident { public string name, breed, about; public int coat; public float size = 1f; }

        class Barn
        {
            public Vector3 at;
            public readonly List<FarmStall> stalls = new List<FarmStall>();
            public readonly List<Resident> live = new List<Resident>();
        }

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
            if (p != null && p.GetComponent<FarmHorses>() == null) p.gameObject.AddComponent<FarmHorses>();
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
        static List<Barn> Settle(int seed)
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
                        name = names[n % names.Count], breed = breed.name, coat = coats > 0 ? rng.Next(coats) : 0,
                        about = $"{breed.name} {sex}, {years} {(years == 1 ? "year" : "years")}",
                        size = years == 1 ? 0.84f : years == 2 ? 0.91f : years == 3 ? 0.96f : 1f,
                    };
                    who.about = char.ToUpperInvariant(who.about[0]) + who.about.Substring(1);
                    b.live.Add(who);
                    if (st.plate != null) st.plate.Keep(who.name, who.about);
                    n++;
                }
            }
            return barns;
        }

        static void Shuffle<T>(List<T> list, System.Random rng)
        {
            for (int i = list.Count - 1; i > 0; i--) { int j = rng.Next(i + 1); (list[i], list[j]) = (list[j], list[i]); }
        }

        static GameObject Stand(Barn b, int i)
        {
            var st = b.stalls[i];
            var who = b.live[i];
            var src = HorseDealer.Template(who.breed);
            if (src == null || st == null) return null;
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
            foreach (var b in Settle(1)) if (best == null || (b.at - near).sqrMagnitude < (best.at - near).sqrMagnitude) best = b;
            for (int i = 0; best != null && i < best.stalls.Count; i++) { var go = Stand(best, i); if (go != null) made.Add(go); }
            Debug.Log("[Backlog] farm barn horses in the still: " + made.Count);
            return made;
        }
    }
}
