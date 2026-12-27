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
    /// It also draws the Sleep button that shows anywhere on your ranch from 9 PM on (B1661), because it is on the
    /// player and so always there; the bed itself is put away with the house when you are far from it.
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

        /// <summary>The ranch is this far round the farmhouse yard, meters: as far as WorldCamp counts as home, so
        /// "Sleep" ends where "Camp here" begins.</summary>
        const float RanchReach = 350f;
        /// <summary>User, Dec 26, 2026: "sleep from 9pm on ranch". The bed itself still lets you sleep from 6 PM.</summary>
        const float FromHour = 21f;
        const float ScanEvery = 0.4f;

        /// <summary>For the HUD stills: draws the Sleep button without a running game.</summary>
        public static bool StillShow;

        RanchShow show;
        RanchRace race;
        GUIStyle buttonStyle;
        bool offer;
        Rect drawnAt;          // where OnGUI last drew the button
        float nextScan;

        void Awake() { RanchPlayer.ExtraOver += Over; }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; }
        void Start() { player = GetComponent<RanchPlayer>(); }

        /// <summary>True over the Sleep button, so a tap there does not also turn the view.</summary>
        bool Over(Vector2 gui) => Offering && drawnAt.Contains(gui);

        bool Offering => StillShow || (offer && !sleeping && !World.WorldPanels.AnyOpen && !RanchHud.StoryRunning);

        /// <summary>Whether to offer sleep here and now (user, Dec 26, 2026, B1661: "should be a "sleep" button anywhere
        /// on your ranch when it's time"): from 9 PM, anywhere on the ranch, on foot, riding or
        /// driving, but not in the middle of a show or race, and not beside the bed, which has its own button.</summary>
        bool CanSleepHere(RanchClock clock)
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            if (player == null || (clock.hour < FromHour && clock.hour >= 5f)) return false;
            Vector3 at = player.Mount != null ? player.Mount.transform.position : player.transform.position;
            if (new Vector2(at.x, at.z).magnitude >= RanchReach) return false;
            if (show == null) show = FindFirstObjectByType<RanchShow>();
            if (race == null) race = FindFirstObjectByType<RanchRace>();
            if ((show != null && show.Running) || (race != null && race.Running) || Backlog.DressageShow.Running || CrossCountry.Running) return false;
            if (bed == null) bed = FindFirstObjectByType<RanchBed>(FindObjectsInactive.Include);
            if (bed == null) return false;
            return player.Riding || (at - bed.transform.position).sqrMagnitude >= bed.reach * bed.reach;
        }

        void Update()
        {
            var clock = RanchClock.Instance;
            if (clock == null || sleeping) return;
            // The day number only goes up past midnight on its own (the bed also moves it, but wakes you at
            // 6:30, so the hour tells the two apart).
            if (lastDay >= 0 && clock.day > lastDay && clock.hour < 1f) StartCoroutine(Sleep(clock, true));
            lastDay = clock.day;
            if (Time.unscaledTime >= nextScan)
            {
                nextScan = Time.unscaledTime + ScanEvery;
                offer = CanSleepHere(clock);
            }
        }

        IEnumerator Sleep(RanchClock clock, bool midnight)
        {
            sleeping = true;
            offer = false;
            if (midnight)
            {
                Say("It's midnight. Time to head home to bed.", 2.5f);
                yield return new WaitForSeconds(1.2f);
            }
            for (float t = 0f; t < 1f; t += Time.deltaTime / 1.4f) { fade = t; yield return null; }
            fade = 1f;

            if (player == null) player = GetComponent<RanchPlayer>();
            var horse = player != null ? player.Mount : null;
            if (player != null && player.Riding) player.GetOff();
            if (player != null && player.Sitting) player.StandUp();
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
                if (needs != null) needs.Tick(hours * RanchClock.SecondsPerHour, 0f);
            ToBed();
            if (bed != null) bed.OfferPorchNear(bed.wakeSpot);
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
            if (Offering)
            {
                if (buttonStyle == null) buttonStyle = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = false };
                drawnAt = World.WorldPanels.EveningButton(1, "Sleep", buttonStyle);
                buttonStyle.fontSize = RanchHud.ButtonFont;
                GUI.color = new Color(1f, 1f, 1f, 0.92f);
                if (RanchHud.Button(drawnAt, "Sleep", buttonStyle) && !StillShow && RanchClock.Instance != null)
                    StartCoroutine(Sleep(RanchClock.Instance, false));
                GUI.color = Color.white;
            }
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
