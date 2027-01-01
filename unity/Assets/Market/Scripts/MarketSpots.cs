using Backlog;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Market
{
    /// <summary>
    /// The horse sellers out in the world (user, Dec 22, 2026; backlog B488, B489):
    ///   Homesteads (World.WorldInn, the farms that put you up for the night): now and then one has one or two
    ///     horses to sell. At its door, on foot or in the saddle, a "Horses for sale" button opens the list (Backlog.HorseDealer).
    ///   The City Horse Market: the world map's store of that name opens through its Shop button
    ///     (HorseDealer.OpenFor). Until that store is in the scene, a button near the city's market square stands in.
    /// Adds itself to the player when the ranch scene loads; needs no scene-build step.
    /// </summary>
    public class MarketSpots : MonoBehaviour
    {
        /// <summary>Where the city's market square is (world thread), for the stand-in button.</summary>
        static readonly Vector3 CityMarket = new Vector3(2468f, 0f, 2357.5f);   // the store's door at the city's southwest edge (world PR 410, Dec 23); used only until the store itself loads
        const float CityReach = 60f;

        RanchPlayer player;
        World.WorldInn inns;
        Seller near;
        float scanAt, lookAt;
        bool cityStore, looked;
        Transform cityDoor;
        int doorsOf = -1;
        GUIStyle button;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<MarketSpots>() != null) return;
            p.gameObject.AddComponent<MarketSpots>().player = p;
        }

        void Awake() { RanchPlayer.ExtraOver += Over; }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; }

        bool Over(Vector2 gui) => near != null && Shown && ButtonRect().Contains(gui);

        bool Shown => !HorseDealer.IsOpen && !RanchMap.IsOpen && !HorseList.IsOpen && player != null;

        void Update()
        {
            if (Time.unscaledTime < scanAt) return;
            scanAt = Time.unscaledTime + 0.5f;
            near = null;
            if (player == null) player = GetComponent<RanchPlayer>();
            var dealer = HorseDealer.Instance;
            if (player == null || dealer == null) return;
            // The world arrives in pieces on small devices: look again for the inns and the city store now and then.
            if (!looked || (Time.unscaledTime > lookAt && (inns == null || !cityStore)))
            {
                looked = true;
                lookAt = Time.unscaledTime + 15f;
                if (inns == null) inns = FindFirstObjectByType<World.WorldInn>();
            }
            // The city store's door, from the world's one shared list (Ranch.ShopDoors, B2042), not from a walk over every
            // object every 15 seconds while the city was far away. It counts once it is switched on, as before.
            if (!cityStore)
            {
                var doors = Ranch.ShopDoors.Doors;
                if (doorsOf != Ranch.ShopDoors.Version)
                {
                    doorsOf = Ranch.ShopDoors.Version;
                    cityDoor = null;
                    foreach (var t in doors) if (t != null && t.name.Contains(HorseMarket.CityShop)) { cityDoor = t; break; }
                }
                if (cityDoor != null && cityDoor.gameObject.activeInHierarchy) cityStore = true;
            }
            Vector3 p = transform.position;
            if (!cityStore)
            {
                float dx = CityMarket.x - p.x, dz = CityMarket.z - p.z;
                if (dx * dx + dz * dz < CityReach * CityReach) { near = HorseMarket.City; return; }
            }
            if (inns == null || inns.inns == null) return;
            foreach (var inn in inns.inns)
            {
                if (inn == null) continue;
                // the city's beds (hotels, the horse market's bunkhouse, B1060/B1080) are not farms with a horse or two to sell
                if (inn.name == HorseMarket.City.title || (inn.name != null && inn.name.Contains("Hotel"))) continue;
                float dx = inn.x - p.x, dz = inn.z - p.z;
                if (dx * dx + dz * dz > inns.reach * inns.reach || Mathf.Abs(inn.y - p.y) > 6f) continue;
                var s = HorseMarket.Homestead(inn.name, new Vector3(inn.x, inn.y, inn.z), HorseDealer.StockSeed, HorseDealer.Period);
                if (s == null) return;
                // Nothing to offer once its horses are sold.
                foreach (var o in dealer.StockOf(s)) if (!dealer.IsSold(o)) { near = s; break; }
                return;
            }
        }

        static Rect ButtonRect()
        {
            // Left edge, under the homestead's "Stay the night" button (World.WorldInn).
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.1f);
            float w = Mathf.Min(h * 5.2f, GameScreen.width * 0.6f);
            return Ranch.RanchHud.Side(new Rect(GameScreen.safeArea.x + h * 0.4f, GameScreen.height * 0.44f + h * 1.2f, w, h));
        }

        void OnGUI()
        {
            if (near == null || !Shown) return;
            if (button == null) button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = false };
            button.fontSize = Mathf.Max(14, RanchHud.FontBase / 28);
            GUI.color = new Color(1f, 1f, 1f, 0.92f);
            if (RanchHud.Button(ButtonRect(), near == HorseMarket.City ? "City Horse Market" : "Horses for sale", button))
                HorseDealer.Instance?.OpenSeller(near);
            GUI.color = Color.white;
        }
    }
}
