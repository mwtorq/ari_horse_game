using System.Collections;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Your bed in the ranch house. On foot beside it a Sleep button shows; from 6 PM on (or before 5 AM) it
    /// fades to black, sleeps through to 6:00 the next morning, and you wake standing beside the bed. The
    /// horses get hungrier and thirstier overnight, so morning starts with feeding.
    /// </summary>
    public class RanchBed : MonoBehaviour
    {
        /// <summary>Where you wake (world space) and which way you face (Unity yaw, degrees).</summary>
        public Vector3 wakeSpot;
        public float wakeYaw;
        public float reach = 2.2f;
        /// <summary>The front porch (world space) and the way out from it, for "Step out to the porch" (B536).</summary>
        public Vector3 porchSpot;
        public float porchYaw;
        float porchUntil;

        RanchPlayer player;
        GUIStyle buttonStyle, textStyle;
        string note = "";
        float noteUntil, fade;
        bool sleeping;

        void Update()
        {
            if (player == null) player = FindFirstObjectByType<RanchPlayer>();
            if (!hooked) { hooked = true; RanchPlayer.ExtraOver += Over; }
        }

        bool hooked;
        void OnDestroy() { if (hooked) RanchPlayer.ExtraOver -= Over; }

        bool Near => player != null && !player.Riding && !sleeping &&
                     (player.transform.position - transform.position).sqrMagnitude < reach * reach &&
                     RanchSight.Clear(player.transform.position, new Vector3(transform.position.x, player.transform.position.y, transform.position.z), 0.6f);

        static Rect ButtonRect()
        {
            // The lowest action place, under Jump (two up) and Sit (one up, in the next column): "Out to porch" was a big
            // button of its own size there, and Jump lay on top of it (user, Dec 28, 2026: "Button overlay", B1876).
            Rect r = RanchHud.ActionSlot(0);
            float more = r.width * 0.5f;
            return new Rect(r.x - more, r.y, r.width + more, r.height);
        }

        void OnGUI()
        {
            if (buttonStyle == null)
            {
                buttonStyle = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
                textStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            buttonStyle.fontSize = Mathf.Max(14, Ranch.RanchHud.FontBase / 26);
            textStyle.fontSize = Mathf.Max(15, Ranch.RanchHud.FontBase / 28);
            // After waking, one button takes you straight out to the front porch ("When waking up, button to just
            // exit house to front porch", user, Dec 22, 2026; B536). It shows for a minute, or until you leave.
            if (!sleeping && porchSpot != Vector3.zero && Time.time < porchUntil && player != null && !player.Riding
                && RanchClock.Indoor > 0.5f)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                if (Ranch.RanchHud.Button(PorchRect(), "Out to porch", buttonStyle)) { porchUntil = 0f; Place(porchSpot, porchYaw, true); }
            }
            else if (Near)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                if (Ranch.RanchHud.Button(ButtonRect(), "Sleep", buttonStyle)) TrySleep();
            }
            if (fade > 0.001f)
            {
                GUI.color = new Color(0f, 0f, 0f, fade);
                GUI.DrawTexture(new Rect(0f, 0f, GameScreen.width, GameScreen.height), Texture2D.whiteTexture);
                // The dark of the night says what it is (B1981: never a plain black screen).
                if (fade > 0.6f && !(Time.time < noteUntil && note.Length > 0))
                {
                    GUI.color = Color.white;
                    Ranch.RanchHud.Notice(new Rect(GameScreen.width * 0.15f, GameScreen.height * 0.3f, GameScreen.width * 0.7f, GameScreen.height * 0.16f), "Sleeping until morning...", textStyle);
                }
            }
            if (Time.time < noteUntil && note.Length > 0)
            {
                var r = new Rect(GameScreen.width * 0.15f, GameScreen.height * 0.3f, GameScreen.width * 0.7f, GameScreen.height * 0.16f);
                GUI.color = Color.white;
                Ranch.RanchHud.Notice(r, note, textStyle);
            }
            GUI.color = Color.white;
        }

        static Rect PorchRect() => ButtonRect();                    // it shows in place of Sleep, never beside it

        /// <summary>True over the porch button, so a tap there does not also turn the view.</summary>
        public bool Over(Vector2 gui) => !sleeping && Time.time < porchUntil && PorchRect().Contains(gui);

        /// <summary>Shows "Out to porch" for a minute if the spot is in or by the house (used when a saved game
        /// is continued indoors).</summary>
        public void OfferPorchNear(Vector3 at)
        {
            if (porchSpot == Vector3.zero) return;
            Vector3 d = at - porchSpot; d.y = 0f;
            if (d.magnitude < 14f) porchUntil = Time.time + 60f;
        }

        void Say(string text, float seconds = 3.5f)
        {
            note = text;
            noteUntil = Time.time + seconds;
        }

        void TrySleep()
        {
            var clock = RanchClock.Instance;
            if (clock == null) { Say("You rest for a moment."); return; }
            if (!clock.Night) { Say("It's still daytime. You can go to bed after 6 PM."); return; }
            StartCoroutine(Sleep(clock));
        }

        IEnumerator Sleep(RanchClock clock)
        {
            sleeping = true;
            for (float t = 0f; t < 1f; t += Time.deltaTime / 1.2f) { fade = t; yield return null; }
            fade = 1f;
            float hours = clock.SleepUntilMorning();
            // The night passes for the horses too: each game hour costs them what it does awake.
            foreach (var needs in FindObjectsByType<HorseNeeds>(FindObjectsSortMode.None))
                if (needs != null) needs.Tick(hours * RanchClock.SecondsPerHour, 0f);
            WakeUp();
            porchUntil = Time.time + 60f;
            Say("Good morning! " + clock.Label + ".\nThe horses will be hungry and thirsty.", 5f);
            yield return new WaitForSeconds(1.2f);
            for (float t = 1f; t > 0f; t -= Time.deltaTime / 1.5f) { fade = t; yield return null; }
            fade = 0f;
            sleeping = false;
        }

        void WakeUp()
        {
            Place(wakeSpot, wakeYaw, false);
        }

        void Place(Vector3 spot, float yaw, bool toGround)
        {
            if (player == null) return;
            if (toGround && Physics.Raycast(spot + Vector3.up * 2.5f, Vector3.down, out var hit, 6f, ~0, QueryTriggerInteraction.Ignore))
                spot = hit.point + Vector3.up * 0.05f;
            var body = player.GetComponent<CharacterController>();
            if (body != null) body.enabled = false;
            player.transform.position = spot;
            if (body != null) body.enabled = true;
            // RanchPlayer keeps its view direction in a private field; turn it if it's there.
            try
            {
                var f = typeof(RanchPlayer).GetField("yaw", System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Instance);
                if (f != null) f.SetValue(player, yaw);
            }
            catch (System.Exception) { }
        }
    }
}
