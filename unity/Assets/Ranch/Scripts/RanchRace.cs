using System;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Two timed shows at the world's venues (design points 10, 19): a lap of the racetrack and a cloverleaf
    /// round of the barrel pen. The world leaves markers in the scene: "RaceStart" (on the finish line, facing
    /// the way of travel), "RaceCenter", "BarrelStart" (the pen gate) and "Barrel 1" to "Barrel 3". Ride up to
    /// a start marker and a button starts the clock. Ribbons by time; the first run of a day pays in full,
    /// later runs that day 80%, 75%, then 70% of the coins; the best time is kept per profile.
    /// Every run starts with a countdown from 3 with the horse held at a halt; the clock starts on "Go!"
    /// (backlog B85). In the barrel pen a Tight turn button (held) swings the horse round the barrel faster
    /// than a normal turn, for the barrel round only.
    /// No two runs are alike (B1581): the barrels stand in a new cloverleaf of the same total length each round, and
    /// the lap goes either way round the track. A barrel knocked over costs 5 seconds (B1580), and the horse pulls up
    /// by itself at the finish (B1582). Up to three townsfolk race the lap with you (Travelers.RaceRivals, B1583), and
    /// the order over the line decides the ribbons.
    /// </summary>
    public class RanchRace : MonoBehaviour
    {
        enum Kind { None, Race, Barrels }

        const float RaceHalfX = 58f, RaceHalfZ = 34f;      // the oval's centerline (world thread's figures)

        RanchPlayer player;
        Transform raceStart, raceCenter, barrelStart;
        readonly Transform[] barrels = new Transform[3];
        float lookAt = 4f, startedAt, bannerUntil, turned, lastAngle, travel;
        readonly float[] around = new float[3], lastBarrelAngle = new float[3];
        readonly bool[] circled = new bool[3], inReach = new bool[3];
        Kind running = Kind.None, offer = Kind.None;
        bool away;
        float penalty, hitUntil;                  // seconds added for barrels knocked over, and when the notice goes
        const float BarrelPenalty = 5f;
        Vector3 raceWay;                          // the way of travel over the finish line
        float pastLine;
        readonly BarrelDrum[] drums = new BarrelDrum[3];
        // Countdown (B85): the run is set but the clock waits for "Go!".
        public const float CountdownSeconds = 3f;
        float countdownEnd = -1f, goUntil;
        bool Counting => countdownEnd > 0f;
        // Tight barrel turn (B85): extra degrees a second while the button is held.
        public const float TightTurnRate = 70f;
        bool tightHeld;
        float tightNow, tightDir;
        float lastYaw, yawRate;
        static System.Reflection.FieldInfo headingField;
        string banner = "";
        GUIStyle title, button;

        static int Day => DateTime.Now.Year * 400 + DateTime.Now.DayOfYear;
        static string Id(Kind k) => k == Kind.Race ? "race" : "barrel";
        /// <summary>True from the countdown to the finish (Rider.Wardrobe changes into the show outfit).</summary>
        public bool Running => running != Kind.None;
        public static float Best(string id) => RanchStore.GetFloat("ranch_show_" + id + "_best", 0f);

        void Start() { player = GetComponent<RanchPlayer>(); }

        static Transform Marker(string name)
        {
            var go = GameObject.Find(name);
            return go != null ? go.transform : null;
        }

        void FindMarkers()
        {
            raceStart = Marker("RaceStart");
            raceCenter = Marker("RaceCenter");
            barrelStart = Marker("BarrelStart");
            for (int i = 0; i < 3; i++) barrels[i] = Marker("Barrel " + (i + 1));
        }

        static float Flat(Vector3 a, Vector3 b) { a.y = 0f; b.y = 0f; return Vector3.Distance(a, b); }
        static float AngleAbout(Vector3 center, Vector3 p) => Mathf.Atan2(p.x - center.x, p.z - center.z) * Mathf.Rad2Deg;

        void Update()
        {
            if (raceStart == null && barrelStart == null && Time.time > lookAt) { lookAt = Time.time + 10f; FindMarkers(); }
            RanchHorse mount = player != null ? player.Mount : null;
            Vector3 at = transform.position;
            offer = Kind.None;
            RanchHorse.SprintLast = running != Kind.None ? 1.33f : 1f;
            RanchHorse.RaceSprint = running != Kind.None && mount != null;
            RanchHorse.BarrelTurns = running == Kind.Barrels && mount != null && !Counting;
            if (running == Kind.None)
            {
                if (mount == null) return;
                // Entered at the start itself or beside the person who runs it; Start then sets the horse on the
                // line ("can't enter racing show", user, Dec 22, 2026; B470).
                bool race = raceStart != null && raceCenter != null, pen = barrelStart != null && barrels[0] != null && barrels[1] != null && barrels[2] != null;
                if (race && Flat(at, raceStart.position) < 16f) offer = Kind.Race;
                else if (pen && Flat(at, barrelStart.position) < 9f) offer = Kind.Barrels;
                else if (race && RanchQuests.HostInReach("racetrack host", at)) offer = Kind.Race;
                else if (pen && RanchQuests.HostInReach("barrel racing host", at)) offer = Kind.Barrels;
                return;
            }
            if (mount == null) { countdownEnd = -1f; Stop("You got off: the run is over."); return; }
            if (Counting)
            {
                // Held at the line: no pace until the start.
                mount.Sprint(false);
                if (mount.Gait > 0) mount.StepGait(-mount.Gait);
                if (Time.time < countdownEnd) return;
                countdownEnd = -1f;
                startedAt = Time.time;
                goUntil = Time.time + 1.2f;
                if (running == Kind.Race) lastAngle = AngleAbout(raceCenter.position, transform.position);
                else for (int i = 0; i < 3; i++) lastBarrelAngle[i] = AngleAbout(barrels[i].position, transform.position);
            }
            float clock = Time.time - startedAt + penalty;
            if (running == Kind.Race)
            {
                if (clock > 150f || Flat(at, raceCenter.position) > 170f) { Stop("The lap was not finished."); return; }
                // Count the way round the oval, only while on the track (not across the infield).
                float angle = AngleAbout(raceCenter.position, at);
                float step = Mathf.DeltaAngle(lastAngle, angle) * travel;
                lastAngle = angle;
                Vector3 d = at - raceCenter.position;
                float oval = Mathf.Sqrt(d.x * d.x / (RaceHalfX * RaceHalfX) + d.z * d.z / (RaceHalfZ * RaceHalfZ));
                if (oval > 0.72f) turned = Mathf.Max(0f, turned + step);
                if (turned > 180f) away = true;
                // The lap is done as the horse crosses the line, not a little before it.
                float past = Vector3.Dot(at - raceStart.position, raceWay);
                if (away && turned >= 340f && pastLine < 0f && past >= 0f && Flat(at, raceStart.position) < 22f) Finish(clock);
                pastLine = past;
            }
            else
            {
                if (clock > 180f || Flat(at, barrelStart.position) > 120f) { Stop("The round was not finished."); return; }
                TightTurn(mount);
                foreach (var drum in drums)
                    if (drum != null && drum.Hit(mount))
                    {
                        penalty += BarrelPenalty;
                        hitUntil = Time.time + 2.5f;
                    }
                int done = 0;
                for (int i = 0; i < 3; i++)
                {
                    float angle = AngleAbout(barrels[i].position, at);
                    bool reach = Flat(at, barrels[i].position) < 10f;
                    if (reach && inReach[i] && !circled[i])
                    {
                        around[i] += Mathf.DeltaAngle(lastBarrelAngle[i], angle);
                        if (Mathf.Abs(around[i]) >= 270f) circled[i] = true;
                    }
                    else if (!reach && !circled[i]) around[i] = 0f;      // a turn has to be made in one go
                    inReach[i] = reach;
                    lastBarrelAngle[i] = angle;
                    if (circled[i]) done++;
                }
                if (Flat(at, barrelStart.position) > 14f) away = true;
                if (done == 3 && away && Flat(at, barrelStart.position) < 7f) Finish(clock);
            }
        }

        /// <summary>While Tight turn is held: turn the horse faster, the way it is already turning (or the
        /// way round the barrel it is circling). RanchHorse keeps its heading in a private field.</summary>
        void TightTurn(RanchHorse mount)
        {
            float yaw = mount.transform.eulerAngles.y;
            float dt = Time.deltaTime;
            if (dt > 0f) yawRate = Mathf.Lerp(yawRate, Mathf.DeltaAngle(lastYaw, yaw) / dt, 1f - Mathf.Exp(-8f * dt));
            lastYaw = yaw;
            // The extra turn eases in and out, so the horse swings round instead of snapping (B457).
            bool on = tightHeld && !mount.Swimming && !mount.Jumping && mount.Speed >= 0.5f;
            tightNow = Mathf.MoveTowards(tightNow, on ? TightTurnRate : 0f, (on ? 220f : 320f) * dt);
            if (tightNow < 1f) { tightDir = 0f; return; }
            float dir = 0f;
            for (int i = 0; i < 3; i++)
                if (inReach[i] && !circled[i] && Mathf.Abs(around[i]) > 15f) { dir = Mathf.Sign(around[i]); break; }
            if (dir == 0f && Mathf.Abs(yawRate) > 4f) dir = Mathf.Sign(yawRate);
            // Once a turn has begun it keeps its side until the button is let go.
            if (tightDir != 0f) dir = tightDir;
            if (dir == 0f) return;
            tightDir = dir;
            if (headingField == null)
                headingField = typeof(RanchHorse).GetField("heading", System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Instance);
            if (headingField == null) return;
            float heading = (float)headingField.GetValue(mount) + dir * tightNow * dt;
            headingField.SetValue(mount, heading);
            mount.transform.rotation = Quaternion.Euler(0f, heading, 0f);
        }

        /// <summary>Stands the three barrels in a new cloverleaf for this round (B1581). The two near barrels move in or
        /// out and nearer or farther, and the far one is set so the straight lines gate, 1, 2, 3, gate always add up to
        /// the same length: every pattern is as fast as the next, so times and ribbons stay fair.</summary>
        void SetBarrels()
        {
            Vector3 gate = barrelStart.position, into = barrelStart.forward, right = barrelStart.right;
            for (int i = 0; i < 3; i++) if (drums[i] == null) drums[i] = BarrelDrum.Near(barrels[i].position);
            const float Total = 105.3f;
            for (int tries = 0; tries < 60; tries++)
            {
                // Meters to the side of the gate's line, and in from the gate.
                float side = UnityEngine.Random.Range(6.5f, 10.5f), near = UnityEngine.Random.Range(26f, 32f);
                float fixedPart = Mathf.Sqrt(side * side + near * near) + 2f * side, far = -1f;
                for (float z = 38f; z <= 44.5f; z += 0.05f)
                    if (fixedPart + Mathf.Sqrt(side * side + (z - near) * (z - near)) + z >= Total) { far = z; break; }
                if (far < 38.1f || far - near < 9f) continue;
                Vector3[] at = { gate + right * side + into * near, gate - right * side + into * near, gate + into * far };
                for (int i = 0; i < 3; i++)
                {
                    at[i].y = barrels[i].position.y;
                    barrels[i].position = at[i];
                    if (drums[i] != null) drums[i].Stand(at[i]);
                }
                Physics.SyncTransforms();
                return;
            }
            foreach (var d in drums) if (d != null) d.Stand(d.transform.position);
        }

        void Begin(Kind kind)
        {
            running = kind;
            // The horse is set on the line, facing the way of travel (the first barrel, in the pen).
            RanchHorse onLine = player != null ? player.Mount : null;
            penalty = 0f;
            hitUntil = 0f;
            if (kind == Kind.Barrels) SetBarrels();
            else raceWay = raceStart.forward * (UnityEngine.Random.value < 0.5f ? -1f : 1f);   // either way round (B1581)
            PlaceOnLine(kind, onLine);
            ShowQuit.Reset();
            startedAt = Time.time;
            countdownEnd = Time.time + CountdownSeconds;
            if (onLine != null) onLine.holdUntil = countdownEnd;
            tightHeld = false;
            away = false;
            turned = 0f;
            for (int i = 0; i < 3; i++) { around[i] = 0f; circled[i] = false; inReach[i] = false; }
            if (kind == Kind.Race)
            {
                lastAngle = AngleAbout(raceCenter.position, transform.position);
                pastLine = 0f;
                Vector3 radial = raceStart.position - raceCenter.position;
                travel = Vector3.Cross(radial, raceWay).y >= 0f ? 1f : -1f;
                bool champs = RanchChampionship.RaceField(out string[] names, out float[] times);
                int rivals = Travelers.RaceRivals.LineUp(transform, raceCenter.position, RaceHalfX, RaceHalfZ, raceStart.position, raceWay,
                    countdownEnd, Best("race"), champs ? names : null, champs ? times : null);
                var riders = new System.Collections.Generic.List<string>();
                foreach (var f in Travelers.RaceRivals.Field) riders.Add(f.name);
                banner = (rivals > 0 ? "Racing against " + (rivals == 1 ? riders[0] : string.Join(", ", riders.GetRange(0, rivals - 1)) + " and " + riders[rivals - 1]) + ".\n" : "") + "One lap of the track, " + (travel > 0f ? "clockwise" : "counterclockwise") + ": the way you are facing.";
            }
            else banner = "Turn once around each of the three barrels, then back to the gate. A barrel knocked over adds 5 seconds.\nHold Tight turn to swing around a barrel.";
            bannerUntil = Time.time + CountdownSeconds + 2f;
        }

        void PlaceOnLine(Kind kind, RanchHorse horse)
        {
            Transform line = kind == Kind.Race ? raceStart : barrelStart;
            if (horse == null || line == null) return;
            Vector3 spot = line.position, face = kind == Kind.Race ? raceWay : line.forward;
            if (kind == Kind.Barrels) face = (barrels[0].position + barrels[1].position + barrels[2].position) / 3f - spot;
            face.y = 0f;
            if (Physics.Raycast(spot + Vector3.up * 30f, Vector3.down, out RaycastHit ground, 80f, ~0, QueryTriggerInteraction.Ignore)) spot.y = ground.point.y;
            float yaw = face.sqrMagnitude > 0.01f ? Mathf.Atan2(face.x, face.z) * Mathf.Rad2Deg : horse.transform.eulerAngles.y;
            horse.PlaceAt(spot + Vector3.up * 0.1f, yaw);
            player.FaceArrival(yaw);
        }

        /// <summary>Quit round (B1805): nothing is timed or counted, the other riders go home, and the horse is back on the line.</summary>
        void Quit()
        {
            Kind kind = running;
            countdownEnd = -1f;
            tightHeld = false;
            Stop(ShowQuit.Line);
            if (kind == Kind.Race) Travelers.RaceRivals.Clear();
            RanchHorse horse = player != null ? player.Mount : null;
            if (horse != null) { horse.holdUntil = 0f; horse.PullUp(); }
            PlaceOnLine(kind, horse);
            RanchQuests.HostAgain(kind == Kind.Race ? "racetrack host" : "barrel racing host");
        }

        void Stop(string why)
        {
            running = Kind.None;
            banner = why;
            bannerUntil = Time.time + 5f;
        }

        static readonly string[] Places = { "1st", "2nd", "3rd", "4th" };

        void Finish(float seconds)
        {
            Kind kind = running;
            running = Kind.None;
            if (player != null && player.Mount != null) player.Mount.PullUp();     // stops by itself (B1582)
            float blue = kind == Kind.Race ? 33f : 45f, red = kind == Kind.Race ? 39f : 56f, yellow = kind == Kind.Race ? 50f : 72f;
            int place = seconds <= blue ? 0 : seconds <= red ? 1 : seconds <= yellow ? 2 : 3;
            // Against townsfolk (B1583) the order over the line decides, not the clock.
            bool raced = kind == Kind.Race && Travelers.RaceRivals.Field.Count > 0;
            if (raced) place = Travelers.RaceRivals.Beaten();
            string ribbon = new[] { "Blue ribbon!", "Red ribbon.", "Yellow ribbon.", "No ribbon this time." }[place];
            // Prizes by place (user, Dec 22, 2026; B462): 30, 20, 10 coins, then nothing; a gem for a barrel win,
            // none for the race.
            int coins = new[] { 30, 20, 10, 0 }[place], xp = new[] { 40, 25, 15, 5 }[place];
            int gems = kind == Kind.Barrels && place == 0 ? 1 : 0;
            string id = Id(kind), key = "ranch_show_" + id + "_" + Day;
            int runs = RanchStore.GetInt(key, 0);
            RanchStore.SetInt(key, runs + 1);
            if (runs > 0) { coins = RanchChampionship.RepeatPay(coins, runs); gems = 0; }
            float best = Best(id);
            bool isBest = best <= 0f || seconds < best;
            if (isBest) RanchStore.SetFloat("ranch_show_" + id + "_best", seconds);
            string pay = RanchWallet.Earn(coins, xp);
            if (gems > 0) pay += "  " + RanchWallet.EarnGems(gems);
            if (place < 3) Economy.Ribbons.Record(kind == Kind.Race ? "Racing" : "Barrel racing", place, $"{seconds:0.0} seconds");   // B427
            string champ = RanchChampionship.Report(id, seconds);
            if (champ.Length > 0) pay += "\n" + champ;
            RanchStore.Flush();
            if (raced)
            {
                var order = new System.Collections.Generic.List<(float time, string who)> { (seconds, "you") };
                foreach (var f in Travelers.RaceRivals.Field) order.Add((f.finished >= 0f ? f.finished : Mathf.Max(f.target, seconds + 0.1f), f.name));
                order.Sort((a, b) => a.time.CompareTo(b.time));
                pay = string.Join(", ", order.ConvertAll(o => $"{Places[order.IndexOf(o)]} {o.who} {o.time:0.0} s")) + "\n" + pay;
            }
            banner = $"{(raced ? Places[Mathf.Min(place, 3)] + " place" : kind == Kind.Race ? "Lap" : "Barrel round")}: {seconds:0.0} seconds{(penalty > 0f ? $" (with {penalty:0} added for barrels)" : "")}.  {ribbon}" + (isBest ? "  A new best!" : "") + "\n" + pay;
            bannerUntil = Time.time + 11f;
        }

        static Rect StartRect()
        {
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            return Ranch.RanchHud.Side(new Rect(h * 0.5f, GameScreen.height * 0.42f, h * 3.4f, h));
        }

        static Rect TightRect()
        {
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            return Ranch.RanchHud.Side(new Rect(h * 0.5f, GameScreen.height * 0.42f, h * 2.6f, h));
        }

        /// <summary>True when a touch at this GUI point belongs to the start or tight turn button, so it does not steer the horse.</summary>
        public bool Over(Vector2 gui) => (running != Kind.None && ShowQuit.At().Contains(gui)) || (offer != Kind.None && running == Kind.None && StartRect().Contains(gui)) ||
                                         (running == Kind.Barrels && !Counting && TightRect().Contains(gui));

        void OnGUI()
        {
            if (RanchMap.IsOpen) return;
            if (running == Kind.None && offer == Kind.None && Time.time >= bannerUntil) return;
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
            title.fontSize = Mathf.RoundToInt(u * 1.25f); button.fontSize = Mathf.RoundToInt(u * 1.1f);

            if (Event.current.type == EventType.Repaint) tightHeld = false;
            if (running != Kind.None && ShowQuit.Pressed(button)) Quit();
            if (running != Kind.None && Counting)
            {
                int n = Mathf.Clamp(Mathf.CeilToInt(countdownEnd - Time.time), 1, 3);
                int keep = title.fontSize;
                title.fontSize = Mathf.RoundToInt(u * 4f);
                Shadowed(new Rect(GameScreen.width * 0.3f, GameScreen.height * 0.36f, GameScreen.width * 0.4f, u * 5f), n.ToString());
                title.fontSize = keep;
            }
            else if (running != Kind.None)
            {
                if (Time.time < goUntil)
                {
                    int keep = title.fontSize;
                    title.fontSize = Mathf.RoundToInt(u * 4f);
                    Shadowed(new Rect(GameScreen.width * 0.3f, GameScreen.height * 0.36f, GameScreen.width * 0.4f, u * 5f), "Go!");
                    title.fontSize = keep;
                }
                if (running == Kind.Barrels)
                {
                    GUI.color = new Color(1f, 1f, 1f, 0.9f);
                    if (Ranch.RanchHud.RepeatButton(TightRect(), "Tight turn", button)) tightHeld = true;
                    GUI.color = Color.white;
                }
                float clock = Time.time - startedAt + penalty;
                string what;
                if (running == Kind.Race) what = $"Race lap  {clock:0.0} s     {Mathf.Clamp(Mathf.RoundToInt(turned / 3.6f), 0, 100)}% around"
                    + (Travelers.RaceRivals.Field.Count > 0 ? $"     {Places[Mathf.Min(Travelers.RaceRivals.Ahead(), 3)]} of {Travelers.RaceRivals.Field.Count + 1}" : "");
                else
                {
                    int done = 0;
                    foreach (bool c in circled) if (c) done++;
                    what = $"Barrel round  {clock:0.0} s     Barrels {done}/3" + (done == 3 ? "     Back to the gate!" : "")
                        + (Time.time < hitUntil ? "\nBarrel down: +5 seconds" : penalty > 0f ? $"     (+{penalty:0} s)" : "");
                }
                Shadowed(new Rect(GameScreen.width * 0.2f, GameScreen.height * 0.2f, GameScreen.width * 0.6f, u * (what.IndexOf('\n') >= 0 ? 3.6f : 2f)), what);
            }
            else if (offer != Kind.None)
            {
                float best = Best(Id(offer));
                string text = (offer == Kind.Race ? "Start race lap" : "Start barrel round") + (best > 0f ? $" (best {best:0.0} s)" : "");
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                if (RanchQuests.HostButton(offer == Kind.Race ? "racetrack host" : "barrel racing host", StartRect(), text, button,
                        transform.position, out string hostSaid)) Begin(offer);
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
