using System;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A round of the Cross Country Course (user, Dec 26, 2026, B1690: "Ccc should have same rules as other events",
    /// "And start/time rules", "Person running it has to be there, enough time to run it, etc"). Run as the jumping show
    /// is (RanchShow): the host must be there and talked to, there must be time to finish before the grounds close, Start
    /// puts you in the start box, the horse stands through a three-second count, the course is a new one each round, and
    /// the horse pulls up by itself past the finish. The same ribbons and prizes by score, the same smaller pay for later
    /// rounds of a day, and its own championships and Grand Finals (RanchChampionship).
    /// </summary>
    public class CrossCountry : MonoBehaviour
    {
        public const string Role = "cross-country host";
        public const float RoundSeconds = 240f;
        /// <summary>Game hours a whole round can take, for the before-midnight and closing-time rules.</summary>
        public const float RideHours = (RoundSeconds + 6f) / RanchClock.SecondsPerHour;
        const float StartReach = 45f, LeaveReach = 330f;
        // 12 fences with a timed takeoff are 84 points and a quick round 16 more, so the ribbons fall at the jumping
        // show's own scores.
        const int Timed = 7, Clean = 4, Hit = 1, Missed = 5;
        const float QuickSeconds = 190f, QuickMost = 16f;
        const string BestKey = "ranch_show_cross_best";

        RanchPlayer player;
        CrossCountryCourse course;
        float lookAt = 3f, goAt, endAt, bannerUntil, pastFinish, pastFence;
        bool running, near;
        int score, clean, hit, missed, jumpsSeen, next;
        string banner = "";
        GUIStyle title, button;

        static int Day => DateTime.Now.Year * 400 + DateTime.Now.DayOfYear;
        public static int Best => RanchStore.GetInt(BestKey, 0);
        /// <summary>True while a round is on, from the count in the start box.</summary>
        public static bool Running { get; private set; }

        void Awake() { Running = false; RanchPlayer.ExtraOver += Over; }
        void OnDestroy() { Running = false; RanchPlayer.ExtraOver -= Over; }
        void Start() { player = GetComponent<RanchPlayer>(); }

        static Vector2 Flat(Vector3 v) => new Vector2(v.x, v.z);

        void Update()
        {
            if (course == null)
            {
                if (Time.time < lookAt) return;
                lookAt = Time.time + 10f;
                course = CrossCountryCourse.Find();
                if (course == null) return;
            }
            RanchHorse mount = player != null ? player.Mount : null;
            Vector2 at = Flat(transform.position);
            near = mount != null && (at - CrossCountryLayout.Host).magnitude < StartReach;
            if (!running) return;
            if (mount == null) { Finish("You got off: the round is over."); return; }
            if ((at - CrossCountryLayout.Pond).magnitude > LeaveReach) { Finish("You left the course: the round is over."); return; }
            if (Time.time < goAt) { jumpsSeen = mount.JumpsTaken; return; }
            int all = CrossCountryLayout.PerRound;
            if (mount.JumpsTaken != jumpsSeen)
            {
                jumpsSeen = mount.JumpsTaken;
                int fence = course.NumberOf(mount.LastJump);
                if (fence == next)
                {
                    next++;
                    pastFence = 0f;
                    if (mount.LastJumpClean) { clean++; score += mount.LastJumpTimed ? Timed : Clean; }
                    else { hit++; score += Hit; }
                    if (next == all) Tell("Now gallop for the finish!");
                    else if (course.Nth(next - 1) == CrossCountryLayout.Water) Tell("Through the water!");
                }
                else if (fence > next) Tell($"That was fence {fence + 1}. Fence {next + 1} is next.");
            }
            if (next < all)
            {
                // Ridden past the next fence instead of over it: a run-out, and it still has to be jumped.
                var f = CrossCountryLayout.Fences[course.Nth(next)];
                Vector2 d = at - f.at;
                float along = Vector2.Dot(d, f.Way), side = (d - f.Way * along).magnitude;
                if (!mount.Jumping && pastFence < 0f && along >= 1.5f && side < 16f)
                {
                    missed++;
                    score = Mathf.Max(0, score - Missed);
                    Tell($"You ran past fence {next + 1}. Turn around and jump it.");
                }
                if (side >= 16f) pastFence = 0f;
                else if (along < -1f) pastFence = along;
                else if (along >= 1.5f) pastFence = 0f;
            }
            Vector2 way = new Vector2(Mathf.Sin(CrossCountryLayout.FinishHeading * Mathf.Deg2Rad), Mathf.Cos(CrossCountryLayout.FinishHeading * Mathf.Deg2Rad));
            Vector2 toLine = at - CrossCountryLayout.Finish;
            float past = Vector2.Dot(toLine, way);
            if ((toLine - way * past).magnitude > 5f) past = -100f;
            if (next >= all && pastFinish > -50f && pastFinish < 0f && past >= 0f)
            {
                float took = Time.time - goAt;
                score += Mathf.RoundToInt(Mathf.Clamp((QuickSeconds - took) * 0.25f, 0f, QuickMost));
                Finish($"Finished in {Clock(took)}.");
                return;
            }
            pastFinish = past;
            if (Time.time >= endAt) Finish("Time is up.");
        }

        static string Clock(float seconds) { int s = Mathf.Max(0, Mathf.CeilToInt(seconds)); return $"{s / 60}:{s % 60:00}"; }

        void Tell(string what) { banner = what; bannerUntil = Time.time + 3.5f; }

        void Begin()
        {
            course.LayNew();
            running = Running = true;
            next = score = clean = hit = missed = 0;
            pastFinish = -100f;
            pastFence = 0f;
            var horse = player.Mount;
            jumpsSeen = horse.JumpsTaken;
            PlaceOnStart(horse);
            ShowQuit.Reset();
            goAt = Time.time + 3f;
            horse.holdUntil = goAt;
            endAt = goAt + RoundSeconds;
            banner = $"Jump fences 1 to {CrossCountryLayout.PerRound} in order, red flag on your right, then gallop through the finish. Clean jumps score most.";
            bannerUntil = Time.time + 6f;
        }

        void PlaceOnStart(RanchHorse horse)
        {
            Vector3 spot = new Vector3(CrossCountryLayout.StartBox.x, horse.transform.position.y, CrossCountryLayout.StartBox.y);
            if (World.WorldSea.LandHeight(spot.x, spot.z, out float ground)) spot.y = ground;
            horse.PlaceAt(spot + Vector3.up * 0.1f, CrossCountryLayout.StartHeading);
            player.FaceArrival(CrossCountryLayout.StartHeading);
        }

        /// <summary>Quit round (B1805): nothing is scored or counted, and the horse is back in the start box.</summary>
        void Quit()
        {
            running = Running = false;
            RanchHorse horse = player != null ? player.Mount : null;
            if (horse != null) { horse.holdUntil = 0f; horse.PullUp(); PlaceOnStart(horse); }
            RanchQuests.HostAgain(Role);
            banner = ShowQuit.Line;
            bannerUntil = Time.time + 5f;
        }

        void Finish(string why)
        {
            running = Running = false;
            if (player != null && player.Mount != null) { player.Mount.holdUntil = 0f; if (!why.StartsWith("You ")) player.Mount.PullUp(); }
            int place = score >= 90 ? 0 : score >= 60 ? 1 : score >= 30 ? 2 : 3;
            string ribbon = new[] { "Blue ribbon!", "Red ribbon.", "Yellow ribbon.", "No ribbon this time." }[place];
            string key = "ranch_show_cross_" + Day;
            int rounds = RanchStore.GetInt(key, 0);
            RanchStore.SetInt(key, rounds + 1);
            bool best = score > Best;
            if (best) RanchStore.SetInt(BestKey, score);
            // The jumping show's prizes, and its pay for later rounds of the day (B462, B475).
            int coins = new[] { 50, 30, 10, 0 }[place], gems = new[] { 5, 1, 0, 0 }[place];
            if (rounds > 0) { coins = RanchChampionship.RepeatPay(coins, rounds); gems = 0; }
            string pay = score > 0 ? RanchWallet.Earn(coins, score / 2) : "";
            if (gems > 0) pay += (pay.Length > 0 ? "  " : "") + RanchWallet.EarnGems(gems);
            string how = $"{clean} clean, {hit} hit" + (missed > 0 ? $", {missed} run past" : "");
            if (place < 3) Economy.Ribbons.Record("Cross-country", place, $"{score} points, {how}");
            string champ = RanchChampionship.Report("cross", score);
            if (champ.Length > 0) pay += (pay.Length > 0 ? "\n" : "") + champ;
            RanchStore.Flush();
            banner = $"{why}  Score {score}: {how}.  {ribbon}" + (best && score > 0 ? "  A new best!" : "") + (pay.Length > 0 ? "\n" + pay : "");
            bannerUntil = Time.time + 11f;
        }

        /// <summary>The middle of a round on screen, for the HUD stills (CrossCountryShots).</summary>
        public void ForStill()
        {
            running = still = true;
            next = 6; score = 41;
            goAt = Time.time - 60f; endAt = Time.time + 172f;
            banner = "Through the water!"; bannerUntil = Time.time + 1000f;
        }
        bool still;

        static Rect StartRect()
        {
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.12f);
            return Ranch.RanchHud.Side(new Rect(h * 0.5f, GameScreen.height * 0.42f, h * 3.8f, h));
        }

        bool Offering => near && !running && course != null;

        /// <summary>True when a touch at this GUI point belongs to the start button, so it does not steer the horse.</summary>
        bool Over(Vector2 gui) => running ? ShowQuit.At().Contains(gui) : Offering && StartRect().Contains(gui);

        /// <summary>"fence 5, 60 yd ahead", so the next fence is found on a course this wide.</summary>
        string NextText()
        {
            if (still) return $"Fence {next + 1}, 60 yd to the left";
            bool home = next >= CrossCountryLayout.PerRound;
            Vector2 to = (home ? CrossCountryLayout.Finish : CrossCountryLayout.Fences[course.Nth(next)].at) - Flat(transform.position);
            float turn = Mathf.DeltaAngle(player.Mount != null ? player.Mount.transform.eulerAngles.y : transform.eulerAngles.y, Mathf.Atan2(to.x, to.y) * Mathf.Rad2Deg);
            string side = Mathf.Abs(turn) < 25f ? "ahead" : Mathf.Abs(turn) > 140f ? "behind you" : turn > 0f ? "to the right" : "to the left";
            int yards = Mathf.RoundToInt(to.magnitude * 1.0936f / 10f) * 10;
            return (home ? "Finish" : $"Fence {next + 1}") + (yards > 0 ? $", {yards} yd {side}" : "");
        }

        void OnGUI()
        {
            if (RanchMap.IsOpen) return;
            if (!running && !Offering && Time.time >= bannerUntil) return;
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            int u = Mathf.Max(13, RanchHud.FontBase / 30);
            title.fontSize = Mathf.RoundToInt(u * 1.25f); button.fontSize = Mathf.RoundToInt(u * 1.1f);

            if (running && ShowQuit.Pressed(button)) Quit();
            if (running && Time.time < goAt)
            {
                title.fontSize = Mathf.RoundToInt(u * 4f);
                Shadowed(new Rect(GameScreen.width * 0.3f, GameScreen.height * 0.36f, GameScreen.width * 0.4f, u * 5f), Mathf.Clamp(Mathf.CeilToInt(goAt - Time.time), 1, 3).ToString());
                title.fontSize = Mathf.RoundToInt(u * 1.25f);
            }
            else if (running)
                Shadowed(new Rect(GameScreen.width * 0.15f, GameScreen.height * 0.2f, GameScreen.width * 0.7f, u * 3.2f),
                    $"Cross-country  {Clock(endAt - Time.time)}     Score {score}\n{NextText()}");
            else if (Offering)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                if (RanchQuests.HostButton(Role, StartRect(), Best > 0 ? $"Start cross-country (best {Best})" : "Start cross-country", button,
                        transform.position, out string hostSaid, RideHours)) Begin();
                if (hostSaid != null) { banner = hostSaid; bannerUntil = Time.time + 6f; }
                GUI.color = Color.white;
            }
            if (Time.time < bannerUntil)
                Shadowed(new Rect(GameScreen.width * 0.15f, GameScreen.height * 0.29f, GameScreen.width * 0.7f, u * 7f), banner);
        }

        void Shadowed(Rect r, string text)
        {
            GUI.color = new Color(0f, 0f, 0f, 0.6f);
            RanchHud.Label(new Rect(r.x + 2f, r.y + 2f, r.width, r.height), text, title);
            GUI.color = Color.white;
            RanchHud.Label(r, text, title);
        }
    }
}
