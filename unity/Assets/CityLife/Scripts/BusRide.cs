using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// Riding the city bus (B1547, user, Dec 25, 2026: "You should be able to get on the bus in the city to go from
    /// place to place"). On foot at any bus shelter, "Take the bus" lists the city's landmarks by the stop nearest each.
    /// Pick one and a city bus drives up, you get on, and it takes you there along the real streets, in the same traffic
    /// and at the same lights as every other car. Look round with a finger, from behind the bus or from a window seat.
    /// "Stop the bus" lets you off at the next stop on the way instead. You step off onto the sidewalk facing the
    /// landmark (B1477). The ride is free. A horse left at the curb stays where it is.
    ///
    /// The bus is one of the traffic pool's (CityCar.bus): this only tells it which way to turn and where to stop
    /// (CityCar.ride), so it brakes for people and waits at lights by itself. Added by CityLife, so it needs no setup in
    /// the scene and is the same on iOS and Android.
    /// </summary>
    public class BusRide : MonoBehaviour
    {
        enum State { None, Coming, Here, Riding }

        class Trip { public string name; public int stop; public World.WorldMap.Place place; public int minutes; }

        static BusRide instance;
        /// <summary>The player is on the bus.</summary>
        public static bool Riding => instance != null && instance.state == State.Riding;
        /// <summary>The list of stops is open.</summary>
        public static bool ListOpen => instance != null && instance.listOpen;

        /// <summary>Off the bus at once, wherever it is (bed at midnight).</summary>
        public static void LeaveNow() { if (Riding) { instance.GetOff(); instance.noteUntil = 0f; } }

        public CityLife life;

        const float StopReach = 7.5f, WalkedOff = 30f, WaitHere = 45f, WaitAtEnd = 12f, StopName = 150f;

        State state;
        CityCar bus;
        bool listOpen;
        int here = -1, wanted = -1, goal = -1;          // the stop you wait at, the stop the bus makes next, the stop you asked for
        World.WorldMap.Place goalPlace;
        string goalName = "";
        float since, nearAt, noteUntil;
        string note = "";
        RanchPlayer player;
        CharacterController body;
        Transform view, viewParent;
        Vector3 viewPos; Quaternion viewRot;
        bool window = true;                             // you get on and sit down; Outside view is a button away
        float lookYaw, lookPitch;
        readonly CameraView.ViewSolver solver = new CameraView.ViewSolver { shortest = 4f };
        readonly HashSet<int> buttonFingers = new HashSet<int>();
        readonly List<Trip> trips = new List<Trip>();
        World.WorldMap.Place[] places;
        int[] stopFrom, stopTo;
        string nextName = "";
        float nextNameAt;
        Vector2 scroll;
        GUIStyle button, row, title, words;

        void Awake()
        {
            instance = this;
            if (life == null) life = GetComponent<CityLife>();
            RanchPlayer.ExtraOver += Over;
        }

        void OnDestroy()
        {
            RanchPlayer.ExtraOver -= Over;
            if (state == State.Riding) GetOff();
            if (instance == this) instance = null;
        }

        // ------------------------------------------------------------------ stops and the way between them

        /// <summary>The street (from crossing, to crossing) each stop is on, in the direction its buses drive.</summary>
        void MapStops()
        {
            if (stopFrom != null) return;
            int n = life.busStops.Length;
            stopFrom = new int[n]; stopTo = new int[n];
            for (int i = 0; i < n; i++) stopFrom[i] = stopTo[i] = -1;
            for (int s = 0; s < life.segA.Length; s++)
                for (int k = 0; k < 2; k++)
                {
                    int a = k == 0 ? life.segA[s] : life.segB[s], b = k == 0 ? life.segB[s] : life.segA[s];
                    int i = life.StopOn(a, b, out _);
                    if (i >= 0) { stopFrom[i] = a; stopTo[i] = b; }
                }
        }

        /// <summary>The crossings a bus on the street from a to b goes through after b to reach a stop's street, or null
        /// when it can't. Never turns back on itself except at a dead end, as the traffic does.</summary>
        List<int> Way(int a, int b, int stop)
        {
            MapStops();
            if (stop < 0 || stop >= stopFrom.Length || stopFrom[stop] < 0) return null;
            int n = life.nodes.Length, goalA = stopFrom[stop], goalB = stopTo[stop];
            var cameBy = new Dictionary<int, int>();
            var queue = new Queue<int>();
            int first = a * n + b;
            cameBy[first] = -1;
            queue.Enqueue(first);
            while (queue.Count > 0)
            {
                int at = queue.Dequeue(), f = at / n, t = at % n;
                var streets = life.Streets(t);
                foreach (int s in streets)
                {
                    int o = life.Other(s, t);
                    if (o == f && streets.Count > 1) continue;
                    int to = t * n + o;
                    if (t == goalA && o == goalB)
                    {
                        // Back along the way it was found, from the goal to the first turn.
                        var way = new List<int> { o };
                        for (int k = at; k != first; k = cameBy[k]) way.Add(k % n);
                        way.Reverse();
                        return way;
                    }
                    if (cameBy.ContainsKey(to)) continue;
                    cameBy[to] = at;
                    queue.Enqueue(to);
                }
            }
            return null;
        }

        /// <summary>For the bus: the crossing to drive to after <paramref name="at"/>, or -1 to choose as traffic does.</summary>
        public int Next(int from, int at)
        {
            if (wanted < 0) return -1;
            MapStops();
            if (stopFrom[wanted] == from && stopTo[wanted] == at && bus != null && !bus.PastStop) return -1;   // on its street already
            var way = Way(from, at, wanted);
            return way != null && way.Count > 0 ? way[0] : -1;
        }

        /// <summary>For the bus: whether it stops on the street from a to b.</summary>
        public bool StopsOn(int a, int b)
        {
            MapStops();
            return wanted >= 0 && stopFrom[wanted] == a && stopTo[wanted] == b;
        }

        /// <summary>For the bus, standing at a stop: false while it waits for you to get on or off.</summary>
        public bool MayGo => state != State.Here && !(state == State.Riding && wanted >= 0 && bus != null && bus.StopsHere(wanted));

        World.WorldMap.Place[] Places()
        {
            if (places != null) return places;
            var map = FindFirstObjectByType<World.WorldMap>(FindObjectsInactive.Include);
            var list = new List<World.WorldMap.Place>();
            if (map != null)
                foreach (var p in map.places)
                    if (p != null && p.r <= 0f && life.InCity(new Vector3(p.x, 0f, p.z))) list.Add(p);
            return places = list.ToArray();
        }

        static Vector2 Door(World.WorldMap.Place p) => p.door ? new Vector2(p.doorX, p.doorZ) : new Vector2(p.x, p.z);

        World.WorldMap.Place PlaceAt(int stop, out float away)
        {
            World.WorldMap.Place best = null; away = float.MaxValue;
            if (stop < 0) return null;
            foreach (var p in Places())
            {
                float d = Vector2.Distance(Door(p), life.busStops[stop]);
                if (d < away) { away = d; best = p; }
            }
            return best;
        }

        string NameOf(int stop)
        {
            var p = PlaceAt(stop, out float away);
            return p == null ? "the next corner" : away <= StopName ? p.Shown : "near " + p.Shown;
        }

        /// <summary>Every landmark with a bus stop close by that isn't the one you stand at, by name.</summary>
        void ListTrips()
        {
            trips.Clear();
            MapStops();
            foreach (var p in Places())
            {
                int best = -1; float bestD = StopName;
                for (int i = 0; i < life.busStops.Length; i++)
                {
                    if (stopFrom[i] < 0) continue;
                    float d = Vector2.Distance(Door(p), life.busStops[i]);
                    if (d < bestD) { bestD = d; best = i; }
                }
                if (best < 0 || best == here) continue;
                var way = here >= 0 && stopFrom[here] >= 0 ? Way(stopFrom[here], stopTo[here], best) : null;
                if (way == null) continue;
                // About 14 s a block: the drive at the bus's speed, and a red light at some crossings.
                trips.Add(new Trip { name = p.Shown, stop = best, place = p, minutes = Mathf.Max(1, Mathf.RoundToInt(way.Count * 14f / 60f)) });
            }
            trips.Sort((x, y) => string.CompareOrdinal(x.name, y.name));
        }

        // ------------------------------------------------------------------ calling the bus

        bool CanTake()
        {
            return state == State.None && player != null && player.enabled && !player.Riding && !player.Swimming && here >= 0
                && Vehicles.VehicleDrive.Current == null && !World.WorldPanels.AnyOpen;
        }

        /// <summary>The bus button shows: at a shelter, or while your bus is on its way or waiting, on foot with no page open.</summary>
        bool Offered => stillButton || (state == State.None ? CanTake()
            : player != null && player.enabled && !player.Riding && !World.WorldPanels.AnyOpen);
        bool stillButton;

        void Order(Trip t)
        {
            listOpen = false;
            goal = t.stop; goalPlace = t.place; goalName = t.name;
            if (!Send()) { Say("No bus can get here just now. Try the next stop."); return; }
            state = State.Coming;
            since = Time.time;
            Say("The bus to " + goalName + " is on its way.");
        }

        /// <summary>Starts a bus a block or so up the street, out of sight if there is such a spot, headed for this stop.</summary>
        bool Send()
        {
            MapStops();
            if (here < 0 || stopFrom[here] < 0) return false;
            // A bus that is parked, or else the one farthest away.
            CityCar pick = null; float score = -1f;
            Vector3 me = life.PlayerPos;
            foreach (var c in life.cars)
            {
                if (c == null || !c.bus) continue;
                float s = c.gameObject.activeSelf ? CityLife.Flat(c.transform.position - me).magnitude : 100000f;
                if (s > score) { score = s; pick = c; }
            }
            if (pick == null) return false;
            // Streets that lead onto this one, one or two crossings back.
            var starts = new List<(int a, int b)>();
            int A = stopFrom[here], B = stopTo[here];
            foreach (int s in life.Streets(A))
            {
                int o = life.Other(s, A);
                if (o == B && life.Streets(A).Count > 1) continue;
                starts.Add((o, A));
                foreach (int s2 in life.Streets(o))
                {
                    int o2 = life.Other(s2, o);
                    if (o2 != A) starts.Add((o2, o));
                }
            }
            if (starts.Count == 0) return false;
            var cam = Camera.main;
            float best = float.MaxValue; int at = -1; float bestAlong = 0f;
            for (int i = 0; i < starts.Count; i++)
                foreach (float along in new[] { 34f, 14f })
                {
                    Vector3 pa = life.NodePos(starts[i].a), d = CityLife.Flat(life.NodePos(starts[i].b) - pa).normalized;
                    Vector3 p = pa + d * (CityLife.StopBack + along) + new Vector3(d.z, 0f, -d.x) * CityLife.LaneOff;
                    float cost = CityLife.Flat(p - me).magnitude;                   // the nearest wins, so you don't wait long
                    if (cost < 55f) continue;
                    if (CityLife.Seen(cam, p + Vector3.up * 1.5f, 220f)) cost += 400f;
                    if (life.CarWithin(p, 16f, pick)) cost += 1000f;
                    if (cost < best) { best = cost; at = i; bestAlong = along; }
                }
            if (at < 0) return false;
            bus = pick;
            wanted = here;
            bus.ride = this;
            bus.gameObject.SetActive(true);
            bus.Begin(starts[at].a, starts[at].b, bestAlong);
            return true;
        }

        void LetGo()
        {
            if (life != null && life.busInside != null) life.busInside.Hide();
            if (bus != null) { bus.ride = null; bus.Reroute(); }
            bus = null;
            wanted = goal = -1;
            state = State.None;
        }

        // ------------------------------------------------------------------ on and off

        void GetOn()
        {
            if (state != State.Here || player == null || bus == null) return;
            if (player.Sitting) player.StandForStill();
            body = player.GetComponent<CharacterController>();
            view = player.view != null ? player.view : (Camera.main != null ? Camera.main.transform : null);
            if (view != null)
            {
                viewParent = view.parent; viewPos = view.localPosition; viewRot = view.localRotation;
                view.SetParent(null, true);
            }
            player.enabled = false;                     // as in the truck (VehicleDrive.Enter): the bus carries you
            if (body != null) body.enabled = false;
            lookYaw = lookPitch = 0f;
            solver.Reset();
            buttonFingers.Clear();
            state = State.Riding;
            since = Time.time;
            wanted = goal;
            nextNameAt = 0f;
            bus.Reroute();
            noteUntil = 0f;
        }

        void GetOff()
        {
            int stop = wanted;
            var p = stop == goal ? goalPlace : PlaceAt(stop, out _);
            string where = stop == goal ? goalName : NameOf(stop);
            if (player != null && bus != null)
            {
                Vector3 spot = StepDown(bus.transform);
                float yaw = p != null ? World.WorldMap.FaceLandmark(p, spot, bus.transform.eulerAngles.y) : bus.transform.eulerAngles.y;
                player.transform.rotation = Quaternion.Euler(0f, yaw, 0f);
                if (view != null)
                {
                    view.SetParent(viewParent, false);
                    view.localPosition = viewPos;
                    view.localRotation = viewRot;
                }
                player.enabled = true;
                player.StandAt(spot);                   // turns the body back on
                player.FaceArrival(yaw);                // facing the landmark (B1477)
            }
            LetGo();
            here = -1;
            Say(string.IsNullOrEmpty(where) ? "You're off the bus." : where.StartsWith("near ") ? "You're off the bus, " + where + "." : "Here's your stop: " + where + ".");
        }

        /// <summary>Clear sidewalk beside the bus: across from its doors, or along from there when someone is in the way.</summary>
        Vector3 StepDown(Transform b)
        {
            Vector3 best = b.TransformPoint(new Vector3(5.6f, 0f, -0.8f));
            best.y = life.walkY + 0.05f;
            foreach (float z in new[] { -0.8f, -2.2f, -3.6f, -5f, 7.2f, 8.6f })
            {
                Vector3 p = b.TransformPoint(new Vector3(5.6f, 0f, z));
                p.y = life.walkY + 0.05f;
                if (Physics.CheckCapsule(p + Vector3.up * 0.45f, p + Vector3.up * 1.5f, 0.35f, ~0, QueryTriggerInteraction.Ignore)) continue;
                return p;
            }
            return best;
        }

        /// <summary>The next stop on the way: off there instead of at the place you asked for.</summary>
        void StopTheBus()
        {
            int s = NextStop();
            if (s < 0) return;
            wanted = s;
            bus.Reroute();
            nextNameAt = 0f;
            Say(s == goal ? "Your stop is next." : "Stopping next at " + NameOf(s) + ".");
        }

        /// <summary>The first stop ahead that the bus can still pull up at.</summary>
        int NextStop()
        {
            if (bus == null) return -1;
            int i = life.StopOn(bus.From, bus.To, out float at);
            if (!bus.Turning && i >= 0 && at > bus.Along + bus.StoppingRoom) return i;
            int a = bus.From, b = bus.To;
            if (bus.Turning) { a = b; b = bus.Following; i = life.StopOn(a, b, out _); if (i >= 0) return i; }
            var way = Way(a, b, goal);
            if (way == null) return goal;
            int from = b;
            foreach (int to in way)
            {
                i = life.StopOn(from, to, out _);
                if (i >= 0) return i;
                from = to;
            }
            return goal;
        }

        void Say(string s) { note = s; noteUntil = Time.time + 5f; }

        void Update()
        {
            if (life == null) return;
            if (Time.time >= nearAt)
            {
                nearAt = Time.time + 0.25f;
                if (player == null) player = FindFirstObjectByType<RanchPlayer>();
                if (state == State.None) here = player != null && player.enabled && !player.Riding ? life.StopNear(player.transform.position, StopReach) : -1;
            }
            if (listOpen && (here < 0 || state != State.None)) listOpen = false;
            if (state == State.None) return;
            if (bus == null || !bus.gameObject.activeSelf)
            {
                // Put away by something else (the city emptied): never leave you without a body.
                if (state == State.Riding && bus != null) GetOff(); else LetGo();
                return;
            }
            if (state == State.Riding)
            {
                if (player == null) { LetGo(); return; }
                // You ride along, so whatever looks for the player (the land and crowds nearby, the map) finds you here.
                player.transform.position = bus.transform.position + Vector3.up * 0.9f;
                if (bus.AtStop && bus.StopsHere(wanted)) { if (Time.time - since > WaitAtEnd) GetOff(); }
                else since = Time.time;
                return;
            }
            Vector2 stop = life.busStops[here];
            Vector3 me = life.PlayerPos;
            if (Vector2.Distance(new Vector2(me.x, me.z), stop) > WalkedOff)
            {
                LetGo();
                Say("You walked away, so the bus went on without you.");
                return;
            }
            if (state == State.Coming)
            {
                if (bus.AtStop && bus.StopsHere(here)) { state = State.Here; since = Time.time; Say("The bus to " + goalName + " is here."); }
                else if (Time.time - since > 150f) { LetGo(); Say("The bus is stuck in traffic. Try again."); }
            }
            else if (Time.time - since > WaitHere)
            {
                LetGo();
                Say("The bus left without you.");
            }
        }

        // ------------------------------------------------------------------ the view from the bus

        void LateUpdate()
        {
            if (state != State.Riding || bus == null || view == null) return;
            float dt = Mathf.Min(Time.deltaTime, 0.05f);
            Look();
            Transform b = bus.transform;
            if (window)
            {
                if (life.busInside != null) life.busInside.Show(bus);
                view.SetPositionAndRotation(WindowSeat(b), Quaternion.Euler(SeatPitch + lookPitch, b.eulerAngles.y + SeatYaw + lookYaw, 0f));
                return;
            }
            if (life.busInside != null) life.busInside.Hide();
            Vector3 roof = b.position + Vector3.up * 3f;
            Vector3 dir = Quaternion.Euler(16f + lookPitch, b.eulerAngles.y + lookYaw, 0f) * Vector3.back;
            float far = 14f;
            float offYaw = Mathf.Atan2(-dir.x, -dir.z) * Mathf.Rad2Deg, offPitch = Mathf.Asin(Mathf.Clamp(dir.y, -1f, 1f)) * Mathf.Rad2Deg;
            Vector3 solved = solver.Solve(roof, offYaw, offPitch, far, b, null, dt);
            view.position = Vector3.Lerp(view.position, solved, 1f - Mathf.Exp(-6f * dt));
            Vector3 eased = view.position - roof;
            if (solver.WallFree(roof, eased.normalized, eased.magnitude, b, null, out _) < eased.magnitude - 0.1f) view.position = solved;
            view.rotation = Quaternion.Slerp(view.rotation, Quaternion.LookRotation(b.position + Vector3.up * 1.6f - view.position), 1f - Mathf.Exp(-9f * dt));
        }

        /// <summary>Seated eyes at a window on the sidewalk side, near the back, so the whole bus is ahead of you (B1672).</summary>
        public static Vector3 WindowSeat(Transform bus) => bus.TransformPoint(new Vector3(0.9f, 2.08f, -3.42f));

        /// <summary>Where you look when you sit down: up the bus, with the window beside you.</summary>
        public const float SeatYaw = 12f, SeatPitch = 4f;

        void Look()
        {
            Vector2 d = Vector2.zero; int n = 0;
            for (int i = 0; i < Input.touchCount; i++)
            {
                var t = Input.GetTouch(i);
                bool ended = t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled;
                if (t.phase == TouchPhase.Began && Over(new Vector2(t.position.x, GameScreen.height - t.position.y))) buttonFingers.Add(t.fingerId);
                if (buttonFingers.Contains(t.fingerId)) { if (ended) buttonFingers.Remove(t.fingerId); continue; }
                if (ended) continue;
                d += t.deltaPosition; n++;
            }
            if (Input.touchCount == 0)
            {
                buttonFingers.Clear();
                if (PcPlay.PcInput.On) { d = PcPlay.PcInput.LookDegrees * ((GameScreen.dpi > 1f ? GameScreen.dpi : 326f) / 95f); n = d == Vector2.zero ? 0 : 1; }
                else if (Input.GetMouseButton(1)) { d = new Vector2(Input.GetAxisRaw("Mouse X"), Input.GetAxisRaw("Mouse Y")) * 12f; n = 1; }
            }
            if (n == 0) return;
            float perPixel = 95f / (GameScreen.dpi > 1f ? GameScreen.dpi : 326f);          // degrees; about 95 for an inch of drag
            lookYaw = Mathf.Repeat(lookYaw + d.x / n * perPixel + 180f, 360f) - 180f;
            lookPitch = Mathf.Clamp(lookPitch - d.y / n * perPixel, window ? -45f : -12f, window ? 55f : 45f);
        }

        // ------------------------------------------------------------------ on screen

        /// <summary>A button in the right-hand column, as wide as its words need.</summary>
        Rect Wide(int slot, string text)
        {
            var r = RanchHud.ActionSlot(slot);
            button.fontSize = RanchHud.ButtonFont;
            float w = Mathf.Clamp(button.CalcSize(new GUIContent(text)).x + r.height * 0.9f, r.width, GameScreen.safeArea.width * 0.6f);
            return new Rect(r.xMax - w, r.y, w, r.height);
        }

        Rect StopButton(string text) => World.WorldPanels.EveningButton(2, text, button);

        string MainText => state == State.None ? "Take the bus" : state == State.Here ? "Get on the bus" : state == State.Coming ? "Cancel the bus"
            : bus != null && bus.AtStop && bus.StopsHere(wanted) ? "Get off" : wanted == goal ? "Stop the bus" : "Stay on the bus";
        string ViewText => window ? "Outside view" : "Window seat";

        Rect ListRect()
        {
            float u = Mathf.Max(36f, RanchHud.ButtonBase * 0.075f);
            float w = Mathf.Min(RanchHud.PanelWidth(0.56f), GameScreen.safeArea.width * 0.94f), h = Mathf.Min(GameScreen.safeArea.height * 0.86f, u * 14f);
            Rect s = GameScreen.safeArea;
            return new Rect(s.x + (s.width - w) / 2f, GameScreen.height - s.yMax + (s.height - h) / 2f, w, h);
        }

        bool Over(Vector2 gui)
        {
            if (listOpen) return true;
            if (button == null) return false;
            if (state == State.Riding) return Wide(0, MainText).Contains(gui) || Wide(1, ViewText).Contains(gui);
            return Offered && StopButton(MainText).Contains(gui);
        }

        void OnGUI()
        {
            if (life == null || Opening.OpeningStory.Running) return;
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
                row = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                words = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            if (listOpen) { DrawList(); return; }
            GUI.depth = -5;
            if (state == State.Riding)
            {
                string main = MainText;
                button.fontSize = RanchHud.ButtonFont;
                if (RanchHud.Button(Wide(0, main), main, button))
                {
                    if (main == "Get off") { GetOff(); return; }
                    if (main == "Stop the bus") StopTheBus();
                    else if (main == "Stay on the bus") { wanted = goal; bus.Reroute(); nextNameAt = 0f; }
                }
                if (RanchHud.Button(Wide(1, ViewText), ViewText, button)) { window = !window; lookYaw = lookPitch = 0f; solver.Reset(); }
                if (Time.time >= nextNameAt) { nextNameAt = Time.time + 1f; int s = bus != null && wanted != goal ? wanted : NextStop(); nextName = s >= 0 ? NameOf(s) : ""; }
                string line = "Bus to " + goalName + (nextName.Length == 0 ? "" : "\n" + (bus != null && bus.AtStop && bus.StopsHere(wanted) ? "This stop: " : "Next stop: ") + nextName);
                Banner(line);
                return;
            }
            if (Offered)
            {
                string main = MainText;
                Rect at = StopButton(main);
                button.fontSize = RanchHud.ButtonFont;
                if (RanchHud.Button(at, main, button))
                {
                    if (state == State.None) { ListTrips(); listOpen = true; scroll = Vector2.zero; }
                    else if (state == State.Here) GetOn();
                    else { LetGo(); Say("You let the bus go by."); }
                }
            }
            if (Time.time < noteUntil && note.Length > 0) Banner(note);
        }

        /// <summary>Words under the clock at the top of the screen, on a dark strip.</summary>
        void Banner(string text)
        {
            words.fontSize = Mathf.Max(14, RanchHud.FontBase / 30);
            float most = GameScreen.safeArea.width * 0.7f;
            var c = new GUIContent(text);
            float w = Mathf.Min(most, words.CalcSize(c).x + words.fontSize * 1.6f), h = words.CalcHeight(c, w - words.fontSize) + words.fontSize * 0.5f;
            var r = new Rect(GameScreen.safeArea.x + (GameScreen.safeArea.width - w) / 2f, RanchHud.ClockRect.yMax + words.fontSize * 0.4f, w, h);
            GUI.color = new Color(0f, 0f, 0f, 0.55f);
            RanchHud.Shape(r, Texture2D.whiteTexture);
            GUI.color = Color.white;
            RanchHud.Label(r, text, words);
        }

        void DrawList()
        {
            GUI.depth = -15;
            Rect p = ListRect();
            float u = Mathf.Max(36f, RanchHud.ButtonBase * 0.075f);
            GUI.color = new Color(0.08f, 0.07f, 0.06f, 0.9f);
            RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            title.fontSize = Mathf.Max(14, RanchHud.FontBase / 30);
            RanchHud.Label(new Rect(p.x, p.y + u * 0.2f, p.width, u), "Where to?", title);
            row.fontSize = Mathf.Max(13, RanchHud.FontBase / 34);
            var list = new Rect(p.x + u * 0.3f, p.y + u * 1.4f, p.width - u * 0.6f, p.height - u * 2.8f);
            scroll = RanchHud.BeginScroll(list, scroll, new Rect(0f, 0f, list.width, trips.Count * u * 1.15f));
            Trip chosen = null;
            for (int i = 0; i < trips.Count; i++)
                if (RanchHud.Button(new Rect(0f, i * u * 1.15f, list.width, u), trips[i].name + "   (about " + trips[i].minutes + " min)", row)) chosen = trips[i];
            RanchHud.EndScroll();
            button.fontSize = Mathf.Max(13, RanchHud.FontBase / 34);
            if (RanchHud.Button(new Rect(p.x + p.width / 2f - u * 1.6f, p.yMax - u * 1.2f, u * 3.2f, u * 0.95f), "Cancel", button)) { listOpen = false; return; }
            if (chosen != null) Order(chosen);
        }

        // ------------------------------------------------------------------ editor stills and checks

        /// <summary>For the CI stills: 1 the Take the bus button at a shelter, 2 the list of stops, 3 riding along, 4 at your stop, 5 riding in the window seat; 0 clears.</summary>
        public void ForStill(CityLife l, int mode, int atStop, CityCar b)
        {
            life = l;
            instance = mode > 0 ? this : null;
            here = atStop;
            listOpen = mode == 2;
            state = mode >= 3 ? State.Riding : State.None;
            stillButton = mode == 1;
            window = mode == 5;
            bus = mode >= 3 ? b : null;
            ListTrips();
            var t = trips.Find(x => x.name == "Grand Theater") ?? (trips.Count > 0 ? trips[trips.Count / 2] : null);
            goalName = t != null ? t.name : ""; goal = t != null ? t.stop : atStop; goalPlace = t?.place;
            wanted = mode == 4 ? atStop : goal;
            nextNameAt = 0f; noteUntil = 0f;
        }

        /// <summary>For the build: every landmark a bus can take you to from a stop, and how many stops can't be reached.</summary>
        public string Check(CityLife l)
        {
            life = l;
            MapStops();
            int lost = 0, from = -1;
            for (int i = 0; i < stopFrom.Length; i++) { if (stopFrom[i] < 0) lost++; else if (from < 0) from = i; }
            if (from < 0) return "FAIL: no bus stop lies on a street";
            int cut = 0;
            for (int i = 0; i < stopFrom.Length; i++)
                if (stopFrom[i] >= 0 && (Way(stopFrom[from], stopTo[from], i) == null || Way(stopFrom[i], stopTo[i], from) == null)) cut++;
            here = from;
            ListTrips();
            var missing = new List<string>();
            foreach (var p in Places()) if (trips.Find(t => t.place == p) == null) missing.Add(p.Shown);
            string text = $"{stopFrom.Length} stops, {lost} on no street, {cut} with no way there and back; {trips.Count} of {Places().Length} city places in the list" +
                          (missing.Count > 0 ? " (not: " + string.Join(", ", missing) + ")" : "");
            here = -1;
            return (cut > 0 || trips.Count < 20 ? "FAIL: " : "") + text;
        }
    }
}
