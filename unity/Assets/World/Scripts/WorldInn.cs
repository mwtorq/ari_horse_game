using System;
using System.Collections;
using UnityEngine;

namespace World
{
    /// <summary>
    /// Homesteads out in the world where the people who live there put you up for the night (B406): at the door,
    /// on foot or in the saddle, a button offers a bed for 5 to 15 coins. The night passes as in your own bed,
    /// but you wake where you are.
    /// Your horse spends the night where you can see it (user, Dec 25, 2026, B1412: "Free to tie out your horse. 10-20
    /// coins to stall your horse - and they get fed/watered/brushed"): beside every lodging stand a hitching rail and a
    /// box stall (placed by the editor's WorldTown.Lodging). With a horse along, the bed button asks which: tied out at
    /// the rail for nothing, or the stall for 10 to 20 coins more, where it is fed, watered and brushed overnight.
    /// In the morning it is still there; the stall's gate swings open when you lead it out, whistle for it or get on.
    /// </summary>
    public class WorldInn : MonoBehaviour
    {
        [Serializable] public class Inn
        {
            public string name; public float x, y, z, face; public int price;
            // set by the editor's WorldTown.Lodging (B1412): where a tied horse and a stalled horse stand, and the gate
            public bool lodging;
            public float tieX, tieY, tieZ, tieFace, stallX, stallY, stallZ, stallFace, railSide;
            public int stallPrice;
            public Transform gate;
        }

        public Inn[] inns = new Inn[0];
        public float reach = 13f;

        Ranch.RanchPlayer player;
        int near = -1;
        float nextScan, fade, noteUntil;
        bool sleeping;
        string note = "";
        GUIStyle buttonStyle, textStyle;

        // the choice of tie-out or stall, and the horses left at the lodgings
        Inn choosing;
        Ranch.RanchHorse choosingHorse;
        class Left { public Inn inn; public Ranch.RanchHorse horse; public bool stalled; public Transform anchor; public float openAt = -1f, outBy; }
        readonly System.Collections.Generic.List<Left> left = new System.Collections.Generic.List<Left>();
        Left byGate;                                     // a stalled horse whose gate you stand at
        const float GateOpen = -100f;                    // the leaf swings out, away from the opening

        /// <summary>How the night was spent, for tests and other features: "tie", "stall" or "".</summary>
        public static string LastNight { get; private set; } = "";

        /// <summary>The editor's HUD stills set this to draw the tie-out or stall choice without a running game (B1412).</summary>
        public static bool StillChoice;

        void Update()
        {
            if (sleeping || Time.unscaledTime < nextScan) return;
            nextScan = Time.unscaledTime + 0.4f;
            if (player == null) player = FindFirstObjectByType<Ranch.RanchPlayer>();
            near = -1;
            if (player == null) return;
            Vector3 p = player.Mount != null ? player.Mount.transform.position : player.transform.position;
            for (int i = 0; i < inns.Length; i++)
            {
                float dx = inns[i].x - p.x, dz = inns[i].z - p.z;
                if (dx * dx + dz * dz < reach * reach && Mathf.Abs(inns[i].y - p.y) < 6f) { near = i; break; }
            }
            if (choosing != null && (near < 0 || inns[near] != choosing)) choosing = null;
            KeepLeft(player.transform.position);
        }

        /// <summary>Horses left tied or stalled: a stalled one's gate opens once it is on its way out (led, whistled for or
        /// ridden), and shuts behind it; a horse that is out and away is no longer kept.</summary>
        void KeepLeft(Vector3 me)
        {
            byGate = null;
            for (int i = left.Count - 1; i >= 0; i--)
            {
                var l = left[i];
                if (l.horse == null) { Drop(i); continue; }
                bool held = l.horse.Staying && !l.horse.Ridden && l.horse.Leader == null && (l.horse.transform.position - l.anchor.position).sqrMagnitude < 4f;
                if (!l.stalled)
                {
                    if (!held) Drop(i);
                    continue;
                }
                if (held && l.openAt < 0f)
                {
                    Vector3 g = l.inn.gate != null ? l.inn.gate.position : l.anchor.position;
                    if ((me - g).sqrMagnitude < 4.5f * 4.5f && player.Mount == null) byGate = l;
                    continue;
                }
                if (l.openAt < 0f)
                {
                    l.openAt = Time.time;
                    l.outBy = Time.time + 7f;
                    if (l.inn.gate != null) StartCoroutine(SwingGate(l.inn.gate, GateOpen, 0f));
                }
                // out of the stall: it walks through the open gate; if it hangs on a post, it is set just outside
                Vector3 off = l.horse.transform.position - l.anchor.position;
                off.y = 0f;
                if (off.magnitude > 3.2f) { Drop(i); continue; }
                if (Time.time > l.outBy)
                {
                    Vector3 fwd = Quaternion.Euler(0f, l.inn.stallFace, 0f) * Vector3.forward;
                    if (!l.horse.Ridden) l.horse.PlaceAt(l.anchor.position + fwd * 3.6f + Vector3.up * 0.2f, l.inn.stallFace);
                    Drop(i);
                }
            }
        }

        void Drop(int i)
        {
            var l = left[i];
            left.RemoveAt(i);
            if (l.anchor != null) Destroy(l.anchor.gameObject);
            if (l.stalled && l.inn.gate != null) StartCoroutine(SwingGate(l.inn.gate, 0f, 1.6f));
        }

        IEnumerator SwingGate(Transform gate, float to, float delay)
        {
            if (delay > 0f) yield return new WaitForSeconds(delay);
            if (gate == null) yield break;
            float from = Mathf.DeltaAngle(0f, gate.localEulerAngles.y);
            for (float t = 0f; t < 1f; t += Time.deltaTime / 0.7f)
            {
                if (gate == null) yield break;
                gate.localRotation = Quaternion.Euler(0f, Mathf.Lerp(from, to, Mathf.SmoothStep(0f, 1f, t)), 0f);
                yield return null;
            }
            if (gate != null) gate.localRotation = Quaternion.Euler(0f, to, 0f);
        }

        /// <summary>The horse that would spend the night here with you: the one you ride, or the one with you nearby.</summary>
        Ranch.RanchHorse HorseHere()
        {
            Ranch.RanchHorse horse = player != null ? (player.Mount != null ? player.Mount : player.Companion) : null;
            if (horse != null && player != null && (horse.transform.position - player.transform.position).sqrMagnitude > 60f * 60f) horse = null;
            return horse;
        }


        void OnGUI()
        {
            bool still = WorldPanels.StillShow && inns != null && inns.Length > 0;
            if (near < 0 && byGate == null && !still && !StillChoice && fade <= 0.001f && Time.time >= noteUntil) return;
            if (buttonStyle == null)
            {
                buttonStyle = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = false };
                textStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            buttonStyle.fontSize = Mathf.Max(14, Ranch.RanchHud.FontBase / 28);
            textStyle.fontSize = Mathf.Max(15, Ranch.RanchHud.FontBase / 28);
            if (byGate != null && !sleeping && !WorldPanels.AnyOpen && choosing == null)
            {
                // at the stall's gate in the morning: lead your horse out (the same place in the column, B758)
                string label = "Lead " + Name(byGate.horse) + " out";
                GUI.color = new Color(1f, 1f, 1f, 0.92f);
                if (Ranch.RanchHud.Button(WorldPanels.EveningButton(0, label, buttonStyle), label, buttonStyle) && player != null)
                    byGate.horse.Call(player.transform);         // the gate opens as it comes (KeepLeft)
            }
            else if (still || (near >= 0 && !sleeping && !WorldPanels.AnyOpen && choosing == null))
            {
                var inn = inns[still && near < 0 ? 0 : near];
                // in the action column above the riding buttons (B758)
                string label = "Stay the night: " + inn.price + " coins";
                GUI.color = new Color(1f, 1f, 1f, 0.92f);
                if (Ranch.RanchHud.Button(WorldPanels.EveningButton(0, label, buttonStyle), label, buttonStyle) && !still) TryStay(inn);
            }
            if (StillChoice && inns != null && inns.Length > 0) ChoiceGUI(inns[0], "Bramble", true);
            else if (choosing != null && !sleeping && !WorldPanels.AnyOpen) ChoiceGUI(choosing, choosingHorse != null ? Name(choosingHorse) : null, false);
            GUI.depth = -40;
            if (fade > 0.001f)
            {
                GUI.color = new Color(0f, 0f, 0f, fade);
                GUI.DrawTexture(new Rect(0f, 0f, GameScreen.width, GameScreen.height), Texture2D.whiteTexture);
            }
            if (Time.time < noteUntil && note.Length > 0)
            {
                var r = new Rect(GameScreen.width * 0.15f, GameScreen.height * 0.3f, GameScreen.width * 0.7f, GameScreen.height * 0.16f);
                GUI.color = new Color(0f, 0f, 0f, 0.6f);
                Ranch.RanchHud.Label(new Rect(r.x + 2f, r.y + 2f, r.width, r.height), note, textStyle);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(r, note, textStyle);
            }
            GUI.color = Color.white;
        }

        void Say(string text, float seconds) { note = text; noteUntil = Time.time + seconds; }

        static string Name(Ranch.RanchHorse h)
        {
            var n = h != null ? h.GetComponent<Ranch.HorseNeeds>() : null;
            return n != null && !string.IsNullOrEmpty(n.displayName) ? n.displayName : "your horse";
        }

        void TryStay(Inn inn)
        {
            var clock = Ranch.RanchClock.Instance;
            if (clock == null) return;
            if (clock.hour >= 6.5f && clock.hour < 17f) { Say("Come back in the evening. Beds are for the night.", 3.5f); return; }
            var horse = HorseHere();
            if (horse != null && inn.lodging)
            {
                // your horse comes too: tie it out or stall it (B1412)
                choosing = inn;
                choosingHorse = horse;
                return;
            }
            Book(inn, null, false);
        }

        void Book(Inn inn, Ranch.RanchHorse horse, bool stall)
        {
            var clock = Ranch.RanchClock.Instance;
            if (clock == null) return;
            int cost = inn.price + (stall ? inn.stallPrice : 0);
            if (Ranch.RanchWallet.Coins < cost || !Ranch.RanchWallet.Spend(cost))
            {
                Say((stall ? "A bed and a stall at the " : "A bed at the ") + inn.name + " cost " + cost + " coins. You have " + Ranch.RanchWallet.Coins + ".", 4f);
                return;
            }
            StartCoroutine(Stay(inn, clock, horse, stall));
        }

        /// <summary>The choice under the button: two buttons and the price of each, laid out from the screen and its
        /// safe area, so it fits any phone or tablet either way up (same on iOS and Android).</summary>
        void ChoiceGUI(Inn inn, string horseName, bool still)
        {
            if (horseName == null) { choosing = null; return; }
            var safe = GameScreen.safeArea;
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.1f);
            float w = Mathf.Min(safe.width * 0.86f, h * 9.5f);
            var box = new Rect(safe.x + (safe.width - w) / 2f, safe.y + safe.height * 0.5f - h * 2.45f, w, h * 4.9f);
            GUI.color = new Color(0f, 0f, 0f, 0.62f);
            Ranch.RanchHud.Shape(box, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = h * 0.25f;
            Ranch.RanchHud.Label(new Rect(box.x + pad, box.y + pad * 0.6f, box.width - 2f * pad, h * 0.9f), "Where does " + horseName + " spend the night?", textStyle);
            var r1 = new Rect(box.x + pad, box.y + h * 1.15f, box.width - 2f * pad, h);
            var r2 = new Rect(r1.x, r1.yMax + pad, r1.width, h);
            var r3 = new Rect(r1.x + r1.width * 0.25f, r2.yMax + pad, r1.width * 0.5f, h * 0.9f);
            bool tie = Ranch.RanchHud.Button(r1, "Tie out at the rail: free", buttonStyle);
            bool stall = Ranch.RanchHud.Button(r2, "Stall: " + Mathf.Max(10, inn.stallPrice) + " coins more (fed, watered, brushed)", buttonStyle);
            bool no = Ranch.RanchHud.Button(r3, "Not tonight", buttonStyle);
            if (still) return;
            if (tie) { choosing = null; Book(inn, choosingHorse, false); }
            else if (stall) { choosing = null; Book(inn, choosingHorse, true); }
            else if (no) choosing = null;
        }

        IEnumerator Stay(Inn inn, Ranch.RanchClock clock, Ranch.RanchHorse horse, bool stall)
        {
            sleeping = true;
            Say("The " + inn.name + " takes you in for the night.", 2.5f);
            for (float t = 0f; t < 1f; t += Time.deltaTime / 1.4f) { fade = t; yield return null; }
            fade = 1f;

            // the horse you came with is tied at the rail or stands in the stall, where you'll find it in the morning
            if (horse == null) horse = HorseHere();
            bool place = horse != null && inn.lodging;
            if (place)
            {
                if (player != null && player.Mount == horse) player.GetOff();      // you get off at the door
                Vector3 at = stall ? new Vector3(inn.stallX, inn.stallY, inn.stallZ) : new Vector3(inn.tieX, inn.tieY, inn.tieZ);
                float yaw = stall ? inn.stallFace : inn.tieFace;
                if (stall && inn.gate != null) inn.gate.localRotation = Quaternion.identity;
                horse.PlaceAt(at + Vector3.up * 0.15f, yaw);
                var anchor = new GameObject(stall ? "StalledHorse" : "TiedHorse").transform;
                anchor.position = at;
                horse.StayWith(anchor);
                for (int i = left.Count - 1; i >= 0; i--)
                    if (left[i].horse == horse)
                    {
                        if (left[i].anchor != null) Destroy(left[i].anchor.gameObject);
                        if (left[i].stalled && left[i].inn != inn && left[i].inn.gate != null) left[i].inn.gate.localRotation = Quaternion.identity;
                        left.RemoveAt(i);
                    }
                left.Add(new Left { inn = inn, horse = horse, stalled = stall, anchor = anchor });
            }
            LastNight = place ? (stall ? "stall" : "tie") : "";
            float hours = clock.SleepUntilMorning();
            foreach (var needs in FindObjectsByType<Ranch.HorseNeeds>(FindObjectsSortMode.None))
                if (needs != null) needs.Tick(hours * Ranch.RanchClock.SecondsPerHour, 0f);
            var own = horse != null ? horse.GetComponent<Ranch.HorseNeeds>() : null;
            if (own != null && (stall || !inn.lodging)) { own.Feed(1f); own.Drink(1f); }
            if (own != null && stall) own.Brush(1f);

            string how = own == null ? "" : !inn.lodging ? "\n" + Name(horse) + " was fed and watered."
                : stall ? "\n" + Name(horse) + " was fed, watered and brushed in the stall."
                : "\n" + Name(horse) + " is tied at the rail, waiting for breakfast.";
            Say("Good morning! " + clock.Label + "." + how, 5f);
            yield return new WaitForSeconds(1.2f);
            for (float t = 1f; t > 0f; t -= Time.deltaTime / 1.5f) { fade = t; yield return null; }
            fade = 0f;
            sleeping = false;
        }
    }
}
