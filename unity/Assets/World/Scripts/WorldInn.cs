using System;
using System.Collections;
using UnityEngine;

namespace World
{
    /// <summary>
    /// Homesteads out in the world where the people who live there put you up for the night (B406): at the door,
    /// on foot or in the saddle, a button offers a bed for 5 to 15 coins. The night passes as in your own bed,
    /// but you wake where you are, and the horse you came with is fed and watered by your hosts.
    /// </summary>
    public class WorldInn : MonoBehaviour
    {
        [Serializable] public class Inn { public string name; public float x, y, z, face; public int price; }

        public Inn[] inns = new Inn[0];
        public float reach = 13f;

        Ranch.RanchPlayer player;
        int near = -1;
        float nextScan, fade, noteUntil;
        bool sleeping;
        string note = "";
        GUIStyle buttonStyle, textStyle;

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
        }

        static Rect ButtonRect()
        {
            // left edge, mid height: clear of the action buttons (bottom right) and the top rows
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.1f);
            float w = Mathf.Min(h * 5.2f, GameScreen.width * 0.6f);
            return new Rect(GameScreen.safeArea.x + h * 0.4f, GameScreen.height * 0.44f, w, h);
        }

        void OnGUI()
        {
            if (near < 0 && fade <= 0.001f && Time.time >= noteUntil) return;
            if (buttonStyle == null)
            {
                buttonStyle = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = false };
                textStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            buttonStyle.fontSize = Mathf.Max(14, Ranch.RanchHud.FontBase / 28);
            textStyle.fontSize = Mathf.Max(15, Ranch.RanchHud.FontBase / 28);
            if (near >= 0 && !sleeping && !WorldPanels.AnyOpen)
            {
                var inn = inns[near];
                GUI.color = new Color(1f, 1f, 1f, 0.92f);
                if (Ranch.RanchHud.Button(ButtonRect(), "Stay the night: " + inn.price + " coins", buttonStyle)) TryStay(inn);
            }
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

        void TryStay(Inn inn)
        {
            var clock = Ranch.RanchClock.Instance;
            if (clock == null) return;
            if (clock.hour >= 6.5f && clock.hour < 17f) { Say("Come back in the evening. Beds are for the night.", 3.5f); return; }
            if (!Ranch.RanchWallet.Spend(inn.price))
            {
                Say("A bed at the " + inn.name + " costs " + inn.price + " coins. You have " + Ranch.RanchWallet.Coins + ".", 4f);
                return;
            }
            StartCoroutine(Stay(inn, clock));
        }

        IEnumerator Stay(Inn inn, Ranch.RanchClock clock)
        {
            sleeping = true;
            Say("The " + inn.name + " takes you in for the night.", 2.5f);
            for (float t = 0f; t < 1f; t += Time.deltaTime / 1.4f) { fade = t; yield return null; }
            fade = 1f;

            // the horse you came with stays here too, and is looked after
            Ranch.RanchHorse horse = player != null ? (player.Mount != null ? player.Mount : player.Companion) : null;
            if (horse != null && player != null && (horse.transform.position - player.transform.position).sqrMagnitude > 60f * 60f) horse = null;
            float hours = clock.SleepUntilMorning();
            foreach (var needs in FindObjectsByType<Ranch.HorseNeeds>(FindObjectsSortMode.None))
                if (needs != null) needs.Tick(hours * 60f, 0f);
            var own = horse != null ? horse.GetComponent<Ranch.HorseNeeds>() : null;
            if (own != null) { own.Feed(1f); own.Drink(1f); }

            Say("Good morning! " + clock.Label + "." + (own != null ? "\nYour horse was fed and watered." : ""), 5f);
            yield return new WaitForSeconds(1.2f);
            for (float t = 1f; t > 0f; t -= Time.deltaTime / 1.5f) { fade = t; yield return null; }
            fade = 0f;
            sleeping = false;
        }
    }
}
