using System.Collections;
using UnityEngine;

namespace World
{
    /// <summary>
    /// Camping out in the world (B514): far from the ranch you can pitch a tent where you are and sleep there for
    /// 100 coins, so a long ride doesn't end with a trip home. From 8 PM a "Camp here" button shows in the action column, above the riding buttons;
    /// just before midnight the clock holds and asks: camp here, or go home to bed for free (the rider's
    /// MidnightSleep then takes you home as before). The horse you have with you camps too, but it isn't fed:
    /// pack hay and water for it.
    /// There is no camping in the city (user, Dec 24: "cannot camp in the city - need to stay at hotels/horse
    /// markets/etc.", B1060): there the evening button's place shows where to stay instead, and the lodgings
    /// (the Grand Hotel, the Crown Hotel and the City Horse Market's bunk room) put you up through WorldInn.
    /// Nor inside any building (B1780; user, Dec 27, 2026: the button showed in the Ridge Vineyard farm shop).
    /// Nor in the streets of a town (B1771): the button came up on a shop's doorstep. Ride out a little way, past the houses.
    /// </summary>
    public class WorldCamp : MonoBehaviour
    {
        public int price = 100;
        public float awayFromRanch = 350f;           // closer than this, your own bed is right there
        public float innReach = 40f;                 // at a homestead you take its bed instead
        public GameObject tentPrefab;                // CampTent model, set by WorldTown at build time
        public GameObject firePrefab;                // Campfire model

        Ranch.RanchPlayer player;
        WorldInn innList;
        bool away, asking, sleeping, inCityHint, inTown;
        Vector3[] shops;
        int askedDay = -1;
        float nextScan, fade, noteUntil;
        string note = "";
        GUIStyle buttonStyle, textStyle, boxStyle;
        GameObject camp;
        Vector3 campAt;

        void Update()
        {
            var clock = Ranch.RanchClock.Instance;
            if (clock == null || sleeping) return;
            if (Time.unscaledTime >= nextScan)
            {
                nextScan = Time.unscaledTime + 0.5f;
                if (player == null) player = FindFirstObjectByType<Ranch.RanchPlayer>();
                if (innList == null) innList = GetComponent<WorldInn>();
                away = player != null && Away(Here());
                inTown = player != null && InTown(Here());
                inCityHint = player != null && (InCity(Here()) || inTown) && !NearInn(Here()) && !Indoors(Here());
                // the tent comes down once you ride on
                if (camp != null && player != null && (Here() - campAt).sqrMagnitude > 150f * 150f) { Destroy(camp); camp = null; }
            }
            // Just before midnight, hold the clock and ask (once a night).
            if (away && askedDay != clock.day && clock.hour >= 23.75f)
            {
                asking = true;
                askedDay = clock.day;
            }
            if (asking)
            {
                if (!away) asking = false;
                else if (clock.hour > 23.9f) clock.hour = 23.9f;
            }
        }

        Vector3 Here() => player.Mount != null ? player.Mount.transform.position : player.transform.position;

        bool Away(Vector3 p)
        {
            if (new Vector2(p.x, p.z).magnitude < awayFromRanch) return false;
            if (WorldSea.InMerCity(p) || WorldSea.DepthAt(p) > 0.5f) return false;
            if (InCity(p) || InTown(p) || NearInn(p) || Indoors(p) || WalledIn(p)) return false;
            return true;
        }

        /// <summary>In a town's streets: within 60 m of a shop's door.</summary>
        bool InTown(Vector3 p)
        {
            if (shops == null)
            {
                var rooms = FindObjectsByType<ShopRoom>(FindObjectsInactive.Include, FindObjectsSortMode.None);
                shops = new Vector3[rooms.Length];
                for (int i = 0; i < rooms.Length; i++) shops[i] = rooms[i].transform.position;
            }
            foreach (var s in shops)
            {
                float dx = s.x - p.x, dz = s.z - p.z;
                if (dx * dx + dz * dz < 60f * 60f) return true;
            }
            return false;
        }

        /// <summary>In a room: a roof overhead and something solid on at least three sides. The city's "find a hotel" line
        /// stays away in every building there (user, Dec 26, 2026, B1722: "All indoor locations in city").</summary>
        static bool Indoors(Vector3 feet)
        {
            Vector3 p = feet + Vector3.up * 1.9f;
            if (!Physics.Raycast(p, Vector3.up, 60f, ~0, QueryTriggerInteraction.Ignore)) return false;
            int sides = 0;
            for (int k = 0; k < 4; k++)
                if (Physics.Raycast(p, Quaternion.Euler(0f, k * 90f, 0f) * Vector3.forward, 60f, ~0, QueryTriggerInteraction.Ignore)
                    || Physics.Raycast(p, Quaternion.Euler(0f, k * 90f + 30f, 0f) * Vector3.forward, 60f, ~0, QueryTriggerInteraction.Ignore)) sides++;
            return sides >= 3;
        }

        static readonly Transform[] around = new Transform[8];

        /// <summary>Between the walls of one building: at chest height it stops at least six of eight lines out. Country buildings
        /// are solid by their walls and furniture only, so a look up for a roof misses them (B1780).</summary>
        public static bool WalledIn(Vector3 feet)
        {
            for (int k = 0; k < 8; k++)
            {
                around[k] = null;
                if (!Physics.Raycast(feet + Vector3.up, Quaternion.Euler(0f, k * 45f, 0f) * Vector3.forward, out var hit, 20f, ~0, QueryTriggerInteraction.Ignore)) continue;
                var t = hit.collider.transform;
                while (t.parent != null && t.parent.name != "Places") t = t.parent;
                if (t.parent != null) around[k] = t;           // not the ground, a person or an animal
            }
            for (int k = 0; k < 3; k++)                        // six of the eight include one of the first three
            {
                if (around[k] == null) continue;
                int same = 0;
                foreach (var t in around) if (t == around[k]) same++;
                if (same >= 6) return true;
            }
            return false;
        }

        bool NearInn(Vector3 p)
        {
            if (innList != null)
                foreach (var inn in innList.inns)
                {
                    float dx = inn.x - p.x, dz = inn.z - p.z;
                    if (dx * dx + dz * dz < innReach * innReach) return true;
                }
            return false;
        }

        /// <summary>Inside the city's streets (make_world.py's CITY_BOX and CITY_CUT, with a 50 m margin round its edge
        /// so a tent never goes up on the city's doorstep).</summary>
        public static bool InCity(Vector3 p) => p.x > 2450f && p.z > 2400f && p.x + p.z > 5850f;

        /// <summary>For the HUD stills: show the city's "find a hotel" line in place of the camp button.</summary>
        public static bool StillCityHint;

        bool Evening(Ranch.RanchClock c) => c.hour >= 20f || c.hour < 5f;

        void OnGUI()
        {
            var clock = Ranch.RanchClock.Instance;
            bool button = !StillCityHint && (WorldPanels.StillShow || (away && clock != null && Evening(clock) && !asking && !sleeping && !WorldPanels.AnyOpen));
            bool hint = StillCityHint || (!button && inCityHint && clock != null && Evening(clock) && !sleeping && !WorldPanels.AnyOpen);
            if (!button && !hint && !asking && fade <= 0.001f && Time.time >= noteUntil) return;
            if (buttonStyle == null)
            {
                buttonStyle = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = false };
                textStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                boxStyle = new GUIStyle(GUI.skin.box);
            }
            buttonStyle.fontSize = Mathf.Max(14, Ranch.RanchHud.FontBase / 28);
            textStyle.fontSize = Mathf.Max(15, Ranch.RanchHud.FontBase / 28);
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.1f);
            if (button)
            {
                // in the action column above the riding buttons, a row above "Stay the night" (B758)
                string label = "Camp here: " + price + " coins";
                var r = WorldPanels.EveningButton(1, label, buttonStyle);
                GUI.color = new Color(1f, 1f, 1f, 0.92f);
                if (Ranch.RanchHud.Button(r, label, buttonStyle)) TryCamp();
                GUI.color = Color.white;
            }
            if (hint)
            {
                // no tents in the city: the same place in the column says where a bed is instead (B1060); in a town, to ride on
                string where = inTown && !StillCityHint && !InCity(Here()) ? "No camping in town: ride out a way" : "No camping in the city: find a hotel";
                var r = WorldPanels.EveningButton(1, where, textStyle);
                GUI.color = new Color(0f, 0f, 0f, 0.6f);
                Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(r, where, textStyle);
            }
            if (asking && !sleeping && !WorldPanels.AnyOpen)
            {
                float w = Mathf.Min(GameScreen.width * 0.86f, h * 9.5f);
                var box = new Rect((GameScreen.width - w) / 2f, GameScreen.height * 0.3f, w, h * 3.6f);
                GUI.color = new Color(0f, 0f, 0f, 0.75f);
                Ranch.RanchHud.Shape(box, Texture2D.whiteTexture);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(new Rect(box.x + h * 0.3f, box.y + h * 0.15f, box.width - h * 0.6f, h * 1.4f),
                    "It's almost midnight and you're far from home.", textStyle);
                float bw = (box.width - h * 0.9f) / 2f;
                var campR = new Rect(box.x + h * 0.3f, box.yMax - h * 1.6f, bw, h * 1.2f);
                var homeR = new Rect(campR.xMax + h * 0.3f, campR.y, bw, h * 1.2f);
                if (Ranch.RanchHud.Button(campR, "Camp here: " + price + " coins", buttonStyle)) TryCamp();
                if (Ranch.RanchHud.Button(homeR, "Go home to bed (free)", buttonStyle))
                {
                    asking = false;
                    if (clock != null) clock.hour = 23.99f;      // MidnightSleep takes you home at 12
                }
            }
            GUI.depth = -40;
            if (fade > 0.001f)
            {
                GUI.color = new Color(0f, 0f, 0f, fade);
                GUI.DrawTexture(new Rect(0f, 0f, GameScreen.width, GameScreen.height), Texture2D.whiteTexture);
            }
            if (Time.time < noteUntil && note.Length > 0)
            {
                var r = new Rect(GameScreen.width * 0.15f, GameScreen.height * 0.18f, GameScreen.width * 0.7f, GameScreen.height * 0.12f);
                GUI.color = new Color(0f, 0f, 0f, 0.6f);
                Ranch.RanchHud.Label(new Rect(r.x + 2f, r.y + 2f, r.width, r.height), note, textStyle);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(r, note, textStyle);
            }
            GUI.color = Color.white;
        }

        void Say(string text, float seconds) { note = text; noteUntil = Time.time + seconds; }

        void TryCamp()
        {
            var clock = Ranch.RanchClock.Instance;
            if (clock == null || player == null) return;
            if (!Ranch.RanchWallet.Spend(price))
            {
                Say("Camping gear costs " + price + " coins. You have " + Ranch.RanchWallet.Coins + "." +
                    (asking ? " Head home to bed instead." : ""), 4f);
                return;
            }
            asking = false;
            StartCoroutine(Camp(clock));
        }

        IEnumerator Camp(Ranch.RanchClock clock)
        {
            sleeping = true;
            Say("You pitch a tent and light a small fire.", 2.5f);
            for (float t = 0f; t < 1f; t += Time.deltaTime / 1.4f) { fade = t; yield return null; }
            fade = 1f;
            PitchTent();
            float hours = clock.SleepUntilMorning();
            foreach (var needs in FindObjectsByType<Ranch.HorseNeeds>(FindObjectsSortMode.None))
                if (needs != null) needs.Tick(hours * Ranch.RanchClock.SecondsPerHour, 0f);
            Say("Good morning! " + clock.Label + ".\nYour horse will want food and water.", 5f);
            yield return new WaitForSeconds(1.2f);
            for (float t = 1f; t > 0f; t -= Time.deltaTime / 1.5f) { fade = t; yield return null; }
            fade = 0f;
            sleeping = false;
        }

        void PitchTent()
        {
            if (camp != null) Destroy(camp);
            Vector3 p = player.transform.position;
            Vector3 f = player.transform.forward;
            f.y = 0f;
            if (f.sqrMagnitude < 0.01f) f = Vector3.forward;
            f.Normalize();
            Vector3 right = Vector3.Cross(Vector3.up, f);
            camp = new GameObject("Camp");
            campAt = Here();
            Place(tentPrefab, p + f * 4.5f + right * 1.5f, Quaternion.LookRotation(-f));
            var fire = Place(firePrefab, p + f * 2.2f - right * 1.2f, Quaternion.identity);
            if (fire != null) fire.AddComponent<FireFlicker>();         // its warm, wavering light (B1101)
        }

        GameObject Place(GameObject prefab, Vector3 at, Quaternion rot)
        {
            if (prefab == null) return null;
            if (Physics.Raycast(at + Vector3.up * 30f, Vector3.down, out RaycastHit hit, 80f, ~0, QueryTriggerInteraction.Ignore)) at.y = hit.point.y;
            var go = Instantiate(prefab, at, rot, camp.transform);
            foreach (var c in go.GetComponentsInChildren<Collider>()) Destroy(c);
            return go;
        }
    }
}
