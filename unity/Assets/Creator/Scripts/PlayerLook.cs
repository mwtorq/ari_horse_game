using People;
using Ranch;
using UnityEngine;

namespace Creator
{
    /// <summary>
    /// Puts the creator's picks on the game: the girl or boy rider figure with its outfit, hair and skin, and
    /// the starter horse's breed, coat, sex, tack and name. Lives on the player; CreatorSetup (editor) adds it.
    /// </summary>
    public class PlayerLook : MonoBehaviour
    {
        public GameObject riderF, riderM;
        [Tooltip("The boy figure is loaded from Resources only when picked, so the girl-only game never keeps both in memory (B233).")]
        public string riderMResource = "CreatorRider_M";
        bool riderMLoaded;
        [Tooltip("The starter horse. Found by name at run time when empty.")]
        public RanchHorse starter;
        public string starterObjectName = "AkhalTekeHorse";
        [Tooltip("One per CreatorLook.Coats entry, in the same order.")]
        public Texture2D[] coatTextures;
        public Color[] coatTints, hairTints;
        [Tooltip("The breeds the starter can be, one per CreatorLook.Breeds entry (B1313).")]
        public Breeds.StarterBuild[] builds;

        public static PlayerLook Instance { get; private set; }
        RanchPlayer player;

        /// <summary>The starter horse's name, for the opening story ("Nana's horse ...").</summary>
        public static string StarterName =>
            Instance != null && Instance.Starter != null && Instance.Starter.Needs != null ? Instance.Starter.Needs.displayName : null;

        public RanchPlayer Player => player != null ? player : (player = GetComponent<RanchPlayer>());

        public RanchHorse Starter
        {
            get
            {
                if (starter != null) return starter;
                foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                    if (h != null && !h.wild && h.gameObject.name == starterObjectName) { starter = h; break; }
                return starter;
            }
        }

        void Awake() { Instance = this; }
        void OnDestroy() { if (Instance == this) Instance = null; }

        void Start()
        {
            ApplyRider();
            ApplyHorse();
            ApplyOwnership();
        }

        public const string SecondHorse = "PaintHorse";
        public static string OwnedKey => "ranch_owned_Paint";

        /// <summary>One starter horse (user, Dec 19): a profile made with the creator starts without the
        /// Paint until it is earned or bought (the ranch sets ranch_owned_Paint). Profiles from before the
        /// creator keep both.</summary>
        public void ApplyOwnership()
        {
            if (!CreatorLook.Done) return;                 // not through the creator yet: nothing changes
            bool owned = RanchStore.GetInt(OwnedKey, 0) == 1;
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                if (h != null && !h.wild && h.gameObject.name == SecondHorse && h.gameObject.activeSelf != owned)
                    h.gameObject.SetActive(owned);
        }

        public bool IsBoy => CreatorLook.Get("sex", "girl") == "boy";

        /// <summary>The figure for the current pick (falls back to the other if one is missing).</summary>
        public GameObject Figure
        {
            get
            {
                if (IsBoy) LoadBoy();
                var f = IsBoy ? riderM : riderF;
                return f != null ? f : (riderF != null ? riderF : riderM);
            }
        }

        void LoadBoy()
        {
            if (riderM != null || riderMLoaded) return;
            riderMLoaded = true;                                    // try once
            var prefab = Resources.Load<GameObject>(riderMResource);
            if (prefab == null) { Debug.LogWarning("[Creator] boy rider missing from Resources: " + riderMResource); return; }
            riderM = Instantiate(prefab);
            riderM.name = "RiderM";
            riderM.SetActive(false);
        }

        /// <summary>Lets go of the boy figure when the girl is picked (after the creator closes), and frees its
        /// meshes and textures.</summary>
        public void DropUnused()
        {
            if (IsBoy || riderM == null) return;
            if (Player != null && Player.riderFigure == riderM.transform) return;
            Destroy(riderM);
            riderM = null;
            riderMLoaded = false;
            Resources.UnloadUnusedAssets();
        }

        public RiderAppearance Appearance => Figure != null ? Figure.GetComponent<RiderAppearance>() : null;

        /// <summary>Swaps in the right figure (reseating it if the player is riding) and dresses it.</summary>
        public void ApplyRider()
        {
            var want = Figure;
            if (want == null || Player == null) return;
            if (Player.riderFigure != want.transform)
            {
                var old = Player.riderFigure != null ? Player.riderFigure.gameObject : null;
                if (old != null)
                {
                    var rr = old.GetComponent<RanchRider>();
                    if (rr != null && old.activeSelf) rr.Stand();
                    old.SetActive(false);
                }
                Player.riderFigure = want.transform;
                Player.riderAnchor = want.transform.Find("SeatAnchor");
                if (Player.Riding) Player.SeatRider(Player.Mount);      // on foot, RanchPlayer stands the new figure up itself
            }
            var app = want.GetComponent<RiderAppearance>();
            if (app == null) return;
            foreach (var cat in new[] { "shirt", "pants", "shoes", "hair" })
            {
                var ids = app.Choices(cat);
                string pick = CreatorLook.Get(cat, "");
                if (ids.Contains(pick)) app.Set(cat, pick);
            }
            string hc = CreatorLook.Get("hairColor", "");
            if (System.Array.IndexOf(CreatorLook.HairColors, hc) >= 0) app.Set("hairColor", hc);
            string sk = CreatorLook.Get("skin", "");
            if (System.Array.IndexOf(CreatorLook.Skins, sk) >= 0) app.Set("skin", sk);
        }

        /// <summary>The build of the picked breed, or null for a game from before the breeds could be picked.</summary>
        public Breeds.StarterBuild Build => BuildOf(CreatorLook.Get("breed", ""));

        Breeds.StarterBuild BuildOf(string breed) => builds == null ? null : System.Array.Find(builds, b => b != null && b.breed == breed);

        /// <summary>The colors to pick from: the picked breed's own coats.</summary>
        public string[] Coats => Build != null ? Build.coats : CreatorLook.Coats;

        /// <summary>The picked color, or the breed's first when it doesn't come in that color.</summary>
        public string Coat
        {
            get
            {
                string c = CreatorLook.Coat();
                var all = Coats;
                string same = System.Array.Find(all, x => string.Equals(x, c, System.StringComparison.OrdinalIgnoreCase));
                return same ?? all[0];
            }
        }

        /// <summary>The starter's body, when it isn't the picked breed already. The scene's own is the Morgan.</summary>
        void ApplyBreed(RanchHorse h)
        {
            var hb = h.GetComponent<Breeds.HorseBreed>();
            var want = Build ?? BuildOf("Morgan");
            if (hb == null || want == null || hb.breed == want.breed) return;
            want.Shape(h);
            Backlog.BarnChores.NewSeat(h);
        }

        static bool Leather(string material) =>
            material.StartsWith("horse_tack") || material.StartsWith("tack_english_leather") || material.StartsWith("tack_english_seam") || (material.StartsWith("martingale_tack") && !material.Contains("ring"));

        /// <summary>Coat, sex, tack set and tack color on the starter horse.</summary>
        public void ApplyHorse()
        {
            var h = Starter;
            if (h == null) return;
            ApplyBreed(h);
            int n = CreatorLook.Coats.Length;
            var build = Build;
            if (build != null)
            {
                h.coatTextures = build.coatTextures;
                h.coatTints = build.coatTints;
                h.hairTints = build.hairTints;
                var names = new string[build.coats.Length];
                for (int i = 0; i < names.Length; i++) names[i] = build.breed + " " + build.coats[i].ToLowerInvariant();
                h.coatNames = names;
                h.coatIndex = Mathf.Max(0, System.Array.IndexOf(build.coats, Coat));
                h.ApplyCoat();
            }
            else if (coatTextures != null && coatTextures.Length == n && coatTints != null && coatTints.Length == n && hairTints != null && hairTints.Length == n)
            {
                h.coatTextures = coatTextures;
                h.coatTints = coatTints;
                h.hairTints = hairTints;
                var names = new string[n];
                for (int i = 0; i < n; i++) names[i] = CreatorLook.Label(CreatorLook.Coats[i]);
                h.coatNames = names;
                h.coatIndex = Mathf.Max(0, System.Array.IndexOf(CreatorLook.Coats, CreatorLook.Coat()));
                h.ApplyCoat();
            }
            h.kind = CreatorLook.Get("horseSex", "mare");
            if (build != null && h.Needs != null && !h.Needs.Named) h.Needs.displayName = h.coatNames[h.coatIndex] + " " + h.kind;
            // Tack: the picked set goes on (B1596), then its color. The leather is brown; black darkens it, and leaves the
            // cloth, the metal and what is black already.
            Backlog.BarnChores.Dress(h, CreatorLook.Get("tackStyle", "western"));
            foreach (var r in h.GetComponentsInChildren<Renderer>(true))
            {
                var mats = r.sharedMaterials;
                for (int i = 0; i < mats.Length; i++)
                {
                    if (mats[i] != null && Leather(mats[i].name.ToLowerInvariant())) TintLeather(h, r, i);
                }
            }
        }

        /// <summary>Gives one leather part of a horse's tack its color: the picked one on the starter, its own on the rest.</summary>
        public static void TintLeather(RanchHorse h, Renderer r, int i)
        {
            bool black = Instance != null && Instance.Starter == h && CreatorLook.Get("tackColor", "brown") == "black";
            var block = new MaterialPropertyBlock();
            r.GetPropertyBlock(block, i);
            var m = r.sharedMaterials[i];
            Color c = m.HasProperty("_BaseColor") ? m.GetColor("_BaseColor") : Color.white;
            block.SetColor("_BaseColor", black ? c * new Color(0.24f, 0.22f, 0.21f, 1f) : c);
            r.SetPropertyBlock(block, i);
        }
    }
}
