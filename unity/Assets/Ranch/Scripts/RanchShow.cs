using System;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The jumping show at the jump ring (design points 10, 11, 19). Ride up to the ring's host and a button
    /// starts a 90 second round: every jump in the ring counts, clean ones for most, and a rail down for
    /// little. The round pays coins and XP by score and remembers your best. The first round of a day pays in
    /// full; later rounds that day pay a quarter of the coins, so the ring is a show and not a coin machine.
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
        int score, clean, rails, jumpsSeen;
        string banner = "";
        GUIStyle title, button;

        static int Day => DateTime.Now.Year * 400 + DateTime.Now.DayOfYear;
        public static int Best => RanchStore.GetInt("ranch_show_jump_best", 0);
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
                if (mount.LastJumpClean) { clean++; score += mount.LastJumpTimed ? 10 : 6; }      // a timed takeoff scores most
                else { rails++; score += 2; }
            }
            if (Time.time >= endAt) Finish("");
        }

        void Begin()
        {
            running = true;
            score = clean = rails = 0;
            jumpsSeen = player.Mount.JumpsTaken;
            PlaceOnStart(player.Mount);
            goAt = Time.time + 3f;          // the round begins three seconds after Start
            player.Mount.holdUntil = goAt;  // and the horse stands on the start spot until then (B1213)
            endAt = goAt + RoundSeconds;
            banner = "Jump as many fences as you can. Clean jumps score most.";
            bannerUntil = Time.time + 5f;
        }

        /// <summary>Start takes you to the start spot (user, Dec 23: "when starting a show (any show), it should
        /// automatically take you to the starting spot"): inside the ring, between the host and the middle, facing
        /// the nearest fence with room to pick up the canter.</summary>
        void PlaceOnStart(RanchHorse h)
        {
            if (h == null) return;
            Vector3 mid = transform.position;
            Vector3 from = host != null ? host.position : mid - transform.forward * 12f;
            Vector3 spot = Vector3.Lerp(from, mid, 0.6f);
            RanchJump first = null;
            float best = float.MaxValue;
            foreach (var j in FindObjectsByType<RanchJump>(FindObjectsSortMode.None))
            {
                float d = (j.transform.position - spot).sqrMagnitude;
                if ((j.transform.position - mid).sqrMagnitude > LeaveReach * LeaveReach) continue;
                if (d < best) { best = d; first = j; }
            }
            Vector3 face = (first != null ? first.transform.position : mid) - spot;
            face.y = 0f;
            if (first != null && face.magnitude < 9f) { spot -= face.normalized * (9f - face.magnitude); face = first.transform.position - spot; face.y = 0f; }
            if (Physics.Raycast(spot + Vector3.up * 30f, Vector3.down, out RaycastHit ground, 80f, ~0, QueryTriggerInteraction.Ignore)) spot.y = ground.point.y;
            h.PlaceAt(spot + Vector3.up * 0.1f, face.sqrMagnitude > 0.01f ? Mathf.Atan2(face.x, face.z) * Mathf.Rad2Deg : h.transform.eulerAngles.y);
        }

        void Finish(string why)
        {
            running = false;
            if (player != null && player.Mount != null) player.Mount.holdUntil = 0f;
            string ribbon = score >= 90 ? "Blue ribbon!" : score >= 60 ? "Red ribbon." : score >= 30 ? "Yellow ribbon." : "No ribbon this time.";
            string key = "ranch_show_jump_" + Day;
            int rounds = RanchStore.GetInt(key, 0);
            RanchStore.SetInt(key, rounds + 1);
            bool best = score > Best;
            if (best) RanchStore.SetInt("ranch_show_jump_best", score);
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

        static Rect StartRect()
        {
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            return new Rect(h * 0.5f, GameScreen.height * 0.42f, h * 3.4f, h);
        }

        /// <summary>True when a touch at this GUI point belongs to the show button, so it does not steer the horse.</summary>
        public bool Over(Vector2 gui) => nearHost && !running && StartRect().Contains(gui);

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
                    $"Jumping round  {left / 60}:{left % 60:00}     Score {score}     Rails down {rails}");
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
