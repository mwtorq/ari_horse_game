using System;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The jumping show at the jump ring (design points 10, 11, 19). Ride up to the ring's host and a button
    /// starts a round over a fresh course (JumpCourse): the six fences in the order of their numbers, then through the
    /// finish flags, within 90 seconds. Clean jumps score most, a rail down little, and every two
    /// seconds left on the clock at the finish add a point. The round pays coins and XP by score and remembers your best. Later rounds of a day pay fewer coins,
    /// so the ring is a show and not a coin machine.
    /// </summary>
    public class RanchShow : MonoBehaviour
    {
        public const float RoundSeconds = 90f;
        const float StartReach = 45f, LeaveReach = 110f;

        RanchPlayer player;
        Transform host;
        float lookAt = 3f, endAt, bannerUntil;
        bool running, nearHost;
        float goAt;
        int score, clean, rails, jumpsSeen, next;
        bool course;
        float pastFinish;
        // Points: six fences ridden with a timed takeoff make a blue ribbon; the time bonus helps a round without them.
        const int Timed = 15, Clean = 9, Rail = 3;
        // Every second left on the clock counts, with no cap (user, Dec 27, 2026: "the more time left at the end, the more
        // points you should be awarded").
        const float PointsPerSecondLeft = 0.5f;
        const string BestKey = "ranch_show_jump_course_best";     // rounds were scored another way before B1581
        string banner = "";
        GUIStyle title, button;

        static int Day => DateTime.Now.Year * 400 + DateTime.Now.DayOfYear;
        public static int Best => RanchStore.GetInt(BestKey, 0);
        /// <summary>True while a round is on (Rider.Wardrobe changes into the show outfit).</summary>
        public bool Running => running;

        void Start() { player = GetComponent<RanchPlayer>(); }

        void Update()
        {
            if (host == null && Time.time > lookAt)
            {
                lookAt = Time.time + 8f;
                host = RanchQuests.PersonWithRole("jumping host");
            }
            RanchHorse mount = player != null ? player.Mount : null;
            float gap = host != null ? Vector3.Distance(host.position, transform.position) : float.MaxValue;
            nearHost = mount != null && gap < StartReach;
            if (!running) return;
            if (mount == null) { Finish("You got off: the round is over."); return; }
            if (gap > LeaveReach) { Finish("You left the ring: the round is over."); return; }
            if (Time.time < goAt) { jumpsSeen = mount.JumpsTaken; return; }
            if (mount.JumpsTaken != jumpsSeen)
            {
                jumpsSeen = mount.JumpsTaken;
                int fence = course ? JumpCourse.IndexOf(mount.LastJump) : next;
                if (course && fence != next)
                {
                    if (fence >= 0 && next < JumpCourse.Fences) Tell($"That was fence {fence + 1}. Fence {next + 1} is next.");
                }
                else
                {
                    next++;
                    if (mount.LastJumpClean) { clean++; score += mount.LastJumpTimed ? Timed : Clean; }      // a timed takeoff scores most
                    else { rails++; score += Rail; }
                    if (course && next == JumpCourse.Fences) Tell("Now through the finish flags!");
                }
            }
            if (course)
            {
                float past = JumpCourse.PastFinish(mount.transform.position);
                if (next >= JumpCourse.Fences && pastFinish > -50f && pastFinish < 0f && past >= 0f)
                {
                    float took = Time.time - goAt;
                    float left = Mathf.Max(0f, endAt - Time.time);
                    int forTime = Mathf.RoundToInt(left * PointsPerSecondLeft);
                    score += forTime;
                    Finish($"Finished in {took:0.0} seconds: +{forTime} points for {left:0} seconds left.");
                    return;
                }
                pastFinish = past;
            }
            if (Time.time >= endAt) Finish("Time is up.");
        }

        void Tell(string what) { banner = what; bannerUntil = Time.time + 3f; }

        void Begin()
        {
            running = true;
            ShowQuit.Reset();
            next = 0;
            pastFinish = -100f;
            course = JumpCourse.Lay();      // a new course each round (B1581)
            score = clean = rails = 0;
            jumpsSeen = player.Mount.JumpsTaken;
            PlaceOnStart(player.Mount);
            goAt = Time.time + 3f;          // the round begins three seconds after Start
            player.Mount.holdUntil = goAt;  // and the horse stands on the line until then (B1213)
            endAt = goAt + RoundSeconds;
            banner = course ? "A new course: jump fences 1 to 6 in order, then ride through the finish flags. Clean jumps score most."
                : "Jump as many fences as you can. Clean jumps score most.";
            bannerUntil = Time.time + 5f;
        }

        // The jump ring's gate (Tools/world/make_world.py, P["jump"]) and the middle of the ring: only for a ring with no
        // starting line.
        static readonly Vector2 Gate = new Vector2(611f, -45.5f), Middle = new Vector2(630f, -47f);

        /// <summary>Start puts you on the course's starting line, horse and view facing fence 1 (user, Dec 27, 2026:
        /// "jumping: needs to start at starting line, not fence"; B1576). It used to be the gate, which could face any fence.</summary>
        void PlaceOnStart(RanchHorse h)
        {
            if (h == null) return;
            if (!course || !JumpCourse.StartSpot(out Vector2 at, out float yaw))
            {
                at = Gate;
                yaw = Mathf.Atan2(Middle.x - Gate.x, Middle.y - Gate.y) * Mathf.Rad2Deg;
            }
            Vector3 spot = new Vector3(at.x, h.transform.position.y, at.y);
            if (Physics.Raycast(spot + Vector3.up * 30f, Vector3.down, out RaycastHit ground, 80f, ~0, QueryTriggerInteraction.Ignore)) spot.y = ground.point.y;
            h.PlaceAt(spot + Vector3.up * 0.1f, yaw);
            player.FaceArrival(yaw);
        }

        void Finish(string why)
        {
            running = false;
            if (player != null && player.Mount != null) { player.Mount.holdUntil = 0f; if (!why.StartsWith("You ")) player.Mount.PullUp(); }   // stops by itself (B1582)
            string ribbon = score >= 90 ? "Blue ribbon!" : score >= 60 ? "Red ribbon." : score >= 30 ? "Yellow ribbon." : "No ribbon this time.";
            string key = "ranch_show_jump_" + Day;
            int rounds = RanchStore.GetInt(key, 0);
            RanchStore.SetInt(key, rounds + 1);
            bool best = score > Best;
            if (best) RanchStore.SetInt(BestKey, score);
            // Prizes by place (user, Dec 22, 2026; B462): 50 coins and 5 gems, 30 coins and 1 gem, 10 coins, then
            // nothing. In full for the first round of a day; later rounds pay 80%, 75%, then 70% of the coins (B475) and no gems.
            int place = score >= 90 ? 0 : score >= 60 ? 1 : score >= 30 ? 2 : 3;
            int coins = new[] { 50, 30, 10, 0 }[place], gems = new[] { 5, 1, 0, 0 }[place];
            if (rounds > 0) { coins = RanchChampionship.RepeatPay(coins, rounds); gems = 0; }
            string pay = score > 0 ? RanchWallet.Earn(coins, score / 2) : "";
            if (gems > 0) pay += (pay.Length > 0 ? "  " : "") + RanchWallet.EarnGems(gems);
            if (place < 3) Economy.Ribbons.Record("Show jumping", place, $"{score} points, {clean} clean, {rails} rails down");   // B427
            string champ = RanchChampionship.Report("jump", score);
            if (champ.Length > 0) pay += (pay.Length > 0 ? "\n" : "") + champ;
            RanchStore.Flush();
            banner = (why.Length > 0 ? why + "  " : "") + $"Score {score}: {clean} clean, {rails} rails down.  {ribbon}" + (best && score > 0 ? "  A new best!" : "") + (pay.Length > 0 ? "\n" + pay : "");
            bannerUntil = Time.time + 11f;
        }

        /// <summary>Quit round (B1805): nothing is scored or counted, and the horse is back on the starting line.</summary>
        void Quit()
        {
            running = false;
            RanchHorse h = player != null ? player.Mount : null;
            if (h != null) { h.holdUntil = 0f; h.PullUp(); }
            PlaceOnStart(h);
            RanchQuests.HostAgain("jumping host");
            banner = ShowQuit.Line;
            bannerUntil = Time.time + 5f;
        }

        static Rect StartRect()
        {
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            return Ranch.RanchHud.Side(new Rect(h * 0.5f, GameScreen.height * 0.42f, h * 3.4f, h));
        }

        /// <summary>True when a touch at this GUI point belongs to the show button, so it does not steer the horse.</summary>
        public bool Over(Vector2 gui) => running ? ShowQuit.At().Contains(gui) : nearHost && StartRect().Contains(gui);

        void OnGUI()
        {
            if (RanchMap.IsOpen) return;
            if (!running && !nearHost && Time.time >= bannerUntil) return;
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
            title.fontSize = Mathf.RoundToInt(u * 1.25f); button.fontSize = Mathf.RoundToInt(u * 1.1f);

            if (running && ShowQuit.Pressed(button)) Quit();
            if (running && Time.time < goAt)
            {
                // Three, two, one.
                int keep = title.fontSize;
                title.fontSize = Mathf.RoundToInt(u * 4f);
                Shadowed(new Rect(GameScreen.width * 0.3f, GameScreen.height * 0.36f, GameScreen.width * 0.4f, u * 5f), Mathf.Clamp(Mathf.CeilToInt(goAt - Time.time), 1, 3).ToString());
                title.fontSize = keep;
            }
            else if (running)
            {
                int left = Mathf.Max(0, Mathf.CeilToInt(endAt - Time.time));
                Shadowed(new Rect(GameScreen.width * 0.2f, GameScreen.height * 0.2f, GameScreen.width * 0.6f, u * 2f),
                    $"Jumping round  {left / 60}:{left % 60:00}     " +
                    (!course ? "" : next < JumpCourse.Fences ? $"Next: fence {next + 1}     " : "To the finish!     ") + $"Score {score}     Rails down {rails}");
            }
            else if (nearHost)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                if (RanchQuests.HostButton("jumping host", StartRect(), Best > 0 ? $"Start jumping round (best {Best})" : "Start jumping round", button,
                        transform.position, out string hostSaid)) Begin();
                if (hostSaid != null) { banner = hostSaid; bannerUntil = Time.time + 6f; }
                GUI.color = Color.white;
            }
            if (Time.time < bannerUntil)
                Shadowed(new Rect(GameScreen.width * 0.15f, GameScreen.height * 0.27f, GameScreen.width * 0.7f, u * 7f), banner);
        }

        void Shadowed(Rect r, string text)
        {
            GUI.color = new Color(0f, 0f, 0f, 0.6f);
            Ranch.RanchHud.Label(new Rect(r.x + 2f, r.y + 2f, r.width, r.height), text, title);
            GUI.color = Color.white;
            Ranch.RanchHud.Label(r, text, title);
        }
    }
}
