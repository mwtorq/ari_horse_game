using System.Collections;
using Ranch;
using UnityEngine;

namespace Rider
{
    /// <summary>
    /// Midnight bedtime (backlog B78): when the clock reaches 12 AM and you are still up, the screen fades,
    /// you head home to bed and wake beside it at 6:30 the next morning, like sleeping in the bed yourself.
    /// A horse you were riding goes back to the ranch with you. The horses' night passes the same way as
    /// with RanchBed: they wake hungry and thirsty. Seasons adds this to the player.
    /// </summary>
    public class MidnightSleep : MonoBehaviour
    {
        RanchPlayer player;
        RanchBed bed;
        int lastDay = -1;
        float fade;
        bool sleeping;
        string note = "";
        float noteUntil;
        GUIStyle textStyle;

        void Start() { player = GetComponent<RanchPlayer>(); }

        void Update()
        {
            var clock = RanchClock.Instance;
            if (clock == null || sleeping) return;
            // The day number only goes up past midnight on its own (the bed also moves it, but wakes you at
            // 6:30, so the hour tells the two apart).
            if (lastDay >= 0 && clock.day > lastDay && clock.hour < 1f) StartCoroutine(Sleep(clock));
            lastDay = clock.day;
        }

        IEnumerator Sleep(RanchClock clock)
        {
            sleeping = true;
            Say("It's midnight. Time to head home to bed.", 2.5f);
            yield return new WaitForSeconds(1.2f);
            for (float t = 0f; t < 1f; t += Time.deltaTime / 1.4f) { fade = t; yield return null; }
            fade = 1f;

            if (player == null) player = GetComponent<RanchPlayer>();
            var horse = player != null ? player.Mount : null;
            if (player != null && player.Riding) player.GetOff();
            // Driving at midnight: out of the car or truck first, and it goes home with you (user, Dec 25: "is car set
            // to go back to ranch at midnight?"; B1224). Parked ones are sent home by VehicleDrive itself, but not while
            // being driven, and the driver was taken to bed still sitting in the seat.
            CityLife.BusRide.LeaveNow();                // off the city bus too (B1547)
            var car = Vehicles.VehicleDrive.Current;
            if (car != null)
            {
                car.Exit();
                if (car.GoHome != null)
                {
                    try { car.GoHome(); car.SaveParked(); }
                    catch (System.Exception e) { Debug.LogWarning("[Rider] vehicle home at midnight failed: " + e.Message); }
                }
            }
            if (horse != null)
            {
                // Home to its own paddock: a ranch horse to its home spot, a tamed one to the ranch.
                if (!horse.wild) horse.PlaceAt(horse.home);
                else if (horse.Tamed && horse.ranchHome != Vector3.zero) horse.PlaceAt(horse.ranchHome);
            }

            float hours = clock.SleepUntilMorning();
            foreach (var needs in FindObjectsByType<HorseNeeds>(FindObjectsSortMode.None))
                if (needs != null) needs.Tick(hours * 60f, 0f);
            ToBed();
            lastDay = clock.day;
            Say("Good morning! " + clock.Label + ".\nThe horses will be hungry and thirsty.", 5f);
            yield return new WaitForSeconds(1.2f);
            for (float t = 1f; t > 0f; t -= Time.deltaTime / 1.5f) { fade = t; yield return null; }
            fade = 0f;
            sleeping = false;
        }

        void ToBed()
        {
            if (player == null) return;
            if (bed == null) bed = FindFirstObjectByType<RanchBed>(FindObjectsInactive.Include);
            if (bed == null) return;
            var body = player.GetComponent<CharacterController>();
            if (body != null) body.enabled = false;
            player.transform.position = bed.wakeSpot;
            if (body != null) body.enabled = true;
            // The view direction is a private field of RanchPlayer (RanchBed turns it the same way).
            try
            {
                var f = typeof(RanchPlayer).GetField("yaw", System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Instance);
                if (f != null) f.SetValue(player, bed.wakeYaw);
            }
            catch (System.Exception) { }
        }

        void Say(string text, float seconds)
        {
            note = text;
            noteUntil = Time.time + seconds;
        }

        void OnGUI()
        {
            if (fade <= 0.001f && Time.time >= noteUntil) return;
            if (textStyle == null) textStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            textStyle.fontSize = Mathf.Max(15, Ranch.RanchHud.FontBase / 28);
            GUI.depth = -50;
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
    }
}
