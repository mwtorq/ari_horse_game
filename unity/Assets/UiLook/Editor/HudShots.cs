using System;
using System.Collections.Generic;
using System.IO;
using System.Reflection;
using UnityEngine;
using UnityEngine.Rendering;

namespace HorseChapter.UiLook.EditorTools
{
    /// <summary>
    /// CI stills of the on-screen HUD (B703): the camera view with the game's IMGUI drawn over it, at iPhone, iPad and
    /// Android screen sizes, so the font (B700), speech bubbles (B701) and leather buttons (B702) can be checked in
    /// Unity, not only in mocks. IMGUI normally draws only inside a running game's OnGUI; here the editor opens a GUI
    /// frame by hand the way Unity's IMGUIContainer does (internal GUIUtility.BeginContainerFromOwner, BeginGUI, GUIClip parent clip, EndContainer, found by reflection) over a RenderTexture, then
    /// calls the OnGUI of every scene component, then a speech bubble and a row of buttons.
    /// Files: hud-DEVICE.png and hud-DEVICE-talk.png, and hud-PANEL-DEVICE.png for the screens in Panels. [shots: hud] asks for them.
    /// </summary>
    public static class HudShots
    {
        // Pixel size, dots per inch and the safe area (Unity's bottom-left origin) of each screen.
        static readonly (string name, int w, int h, float dpi, Rect safe)[] Devices =
        {
            ("iphone", 2532, 1170, 460f, new Rect(141, 63, 2250, 1107)),          // iPhone 13/14, landscape: notch side and home bar
            ("iphone-portrait", 1170, 2532, 460f, new Rect(0, 102, 1170, 2289)),  // notch at the top, home bar at the bottom
            ("android-portrait", 1080, 2400, 400f, new Rect(0, 80, 1080, 2256)),  // a common Android phone held upright
            ("ipad", 2160, 1620, 264f, new Rect(0, 0, 2160, 1620)),              // iPad 9th gen, landscape
            ("android", 2400, 1080, 400f, new Rect(0, 0, 2400, 1080)),           // a common 20:9 Android phone
            ("ipad-portrait", 1620, 2160, 264f, new Rect(0, 0, 1620, 2160)),     // iPad held upright
            ("android-small", 720, 1600, 270f, new Rect(0, 48, 720, 1552)),      // a small, low-cost Android phone held upright
            ("android-tablet", 2000, 1200, 224f, new Rect(0, 0, 2000, 1200)),    // a 10-inch Android tablet
            ("pc", 1920, 1080, 96f, new Rect(0, 0, 1920, 1080)),                 // a full HD computer screen, with the key caps (B1701)
        };

        /// <summary>One stand-in screen by name: its size and safe area.</summary>
        public static (int w, int h, float dpi, Rect safe) Device(string name)
        {
            foreach (var d in Devices) if (d.name == name) return (d.w, d.h, d.dpi, d.safe);
            throw new ArgumentException("no device " + name);
        }

        public static void Shots(string dir)
        {
            var cam = Camera.main;
            if (cam == null) { Debug.Log("[HUD] stills skipped: no camera"); return; }
            var begin = Find(typeof(GUIUtility), "BeginContainerFromOwner", 1);
            var gui = Find(typeof(GUIUtility), "BeginGUI", 3);
            var end = Find(typeof(GUIUtility), "EndContainer", 0);
            var clipType = typeof(GUIUtility).Assembly.GetType("UnityEngine.GUIClip");
            var push = clipType != null ? Find(clipType, "Internal_PushParentClip", 3) : null;
            var pop = clipType != null ? Find(clipType, "Internal_PopParentClip", 0) : null;
            Debug.Log($"[HUD] container {begin != null}, BeginGUI {gui != null}, EndContainer {end != null}, clip {push != null}/{pop != null}");
            if (begin == null || gui == null || end == null || push == null || pop == null) return;
            frame = (begin, gui, end, push, pop);
            foreach (var d in Devices)
            {
                foreach (bool talk in new[] { false, true })
                {
                    string path = Path.Combine(dir, $"hud-{d.name}{(talk ? "-talk" : "")}.png");
                    if (!global::Ranch.EditorTools.ShotFilter.Want(path)) continue;
                    GameScreen.Simulate(d.w, d.h, d.dpi, d.safe);      // the layout code reads GameScreen (B706)
                    // the coins, gems and level at the top, as in the game, so they are checked against the riding HUD (B1554)
                    Ranch.RanchShop stats = !talk && UnityEngine.Object.FindFirstObjectByType<Ranch.RanchShop>() == null
                        ? new GameObject("StatsStill").AddComponent<Ranch.RanchShop>() : null;
                    PcPlay.PcInput.ForStill(d.name == "pc");
                    try { One(cam, d.w, d.h, talk, path); }
                    catch (Exception e) { Debug.LogWarning($"[HUD] {path} failed: {e}"); }
                    finally { if (stats != null) UnityEngine.Object.DestroyImmediate(stats.gameObject); PcPlay.PcInput.ForStill(false); GameScreen.StopSimulating(); }
                }
            }
            // Panels other screens ask for (Panels.Add), one still per device: hud-NAME-DEVICE.png.
            foreach (var panel in Panels)
                foreach (var d in Devices)
                {
                    string path = Path.Combine(dir, $"hud-{panel.name}-{d.name}.png");
                    if (panel.name.StartsWith("pc-") && d.name != "pc") continue;       // a page only a PC has
                    if (!global::Ranch.EditorTools.ShotFilter.Want(path))
                    {
                        // A panel with a tap test is tested in every build, on one phone each way up, also when nobody asked
                        // for its stills: the exhibit's page went out with no way to close it (B1752).
                        if (!(d.name == "iphone" || d.name == "android-portrait") || (!Taps.Exists(t => t.panel == panel.name) && !Checks.Exists(c => c.panel == panel.name))) continue;
                        path = Path.Combine(Path.GetTempPath(), Path.GetFileName(path));
                    }
                    GameScreen.Simulate(d.w, d.h, d.dpi, d.safe);
                    PcPlay.PcInput.ForStill(d.name == "pc");
                    tapWhere = $"{panel.name} on {d.name}";
                    // the tap is looked up once the screen is open: a list's row may only get its words then
                    try
                    {
                        panel.show(true); tapNow = Taps.Find(t => t.panel == panel.name); HudSpace.Labeled.Clear(); One(cam, d.w, d.h, false, path, false);
                        foreach (var check in Checks)
                            if (check.panel == panel.name && check.bad() is string bad) CheckFails.Add(tapWhere + ": " + bad);
                    }
                    catch (Exception e) { Debug.LogWarning($"[HUD] {path} failed: {e}"); }
                    finally { tapNow = default; try { panel.show(false); } catch { } PcPlay.PcInput.ForStill(false); GameScreen.StopSimulating(); }
                }
            Debug.Log($"[HUD] words moved off buttons or other words: {HudSpace.Moves}; words still covering: {HudSpace.Overlaps.Count}");
            // An open panel hides everything else (B1424): tested at the last screen size.
            string insideBad = HudSpace.InsideTest();
            Debug.Log($"[HUD] words-inside-a-button rule: {insideBad ?? "other words move off, the button's own stay"}");
            if (insideBad != null) throw new HudOverflowException("words-inside-a-button rule: " + insideBad);
            string stackBad = HudSpace.StackTest();
            Debug.Log($"[HUD] notices rule: {stackBad ?? "two notices for one spot stack"}");
            if (stackBad != null) throw new HudOverflowException("notices rule: " + stackBad);
            string listBad = HudSpace.ListTest();
            Debug.Log($"[HUD] notices and lists rule: {listBad ?? "a notice keeps off a list's rows"}");
            if (listBad != null) throw new HudOverflowException("notices and lists rule: " + listBad);
            string panelBad = HudSpace.PanelTest();
            Debug.Log($"[HUD] open-panel rule: {(panelBad ?? "a panel hides the other buttons and boxes, and keeps its own")}; hidden in the stills: {HudSpace.HiddenCount}");
            if (panelBad != null) throw new HudOverflowException("open-panel rule: " + panelBad);
            Debug.Log($"[HUD] tap test: {TapsPassed} tap(s) closed their panel, {TapFails.Count} did not");
            Debug.Log($"[HUD] screen checks: {CheckFails.Count} failed");
            if (CheckFails.Count > 0)
            {
                foreach (var o in CheckFails) Debug.LogError("[HUD] screen FAIL: " + o);
                throw new HudOverflowException(CheckFails.Count + " screen check(s) failed, first: " + CheckFails[0]);
            }
            if (TapFails.Count > 0)
            {
                foreach (var o in TapFails) Debug.LogError("[HUD] tap FAIL: " + o);
                throw new HudOverflowException(TapFails.Count + " panel button(s) did not answer a tap, first: " + TapFails[0]);
            }
            if (HudSpace.Overlaps.Count > 0)
            {
                foreach (var o in HudSpace.Overlaps) Debug.LogError("[HUD] words sit on a button or on other words: " + o);
                throw new HudOverflowException(HudSpace.Overlaps.Count + " text(s) sit on a button or on other words, first: " + HudSpace.Overlaps[0]);
            }
            if (TooMuch.Count > 0)
            {
                foreach (var o in TooMuch) Debug.LogError("[HUD] buttons take up too much of the screen: " + o);
                throw new HudOverflowException(TooMuch.Count + " HUD layout(s) cover too much of the screen, first: " + TooMuch[0]);
            }
            if (Splits.Count > 0)
            {
                foreach (var o in Splits) Debug.LogError("[HUD] split word or ragged list: " + o);
                throw new HudOverflowException(Splits.Count + " button(s) split a word or leave a hole in the three-dot list, first: " + Splits[0]);
            }
            if (Overflows.Count > 0)
            {
                foreach (var o in Overflows) Debug.LogError("[HUD] button text does not fit: " + o);
                throw new HudOverflowException(Overflows.Count + " button label(s) wider than their button, first: " + Overflows[0]);
            }
        }

        /// <summary>Open screens to take stills of (another feature's editor code adds itself from an
        /// [InitializeOnLoadMethod]): show(true) opens the screen, show(false) closes it; the scene's OnGUI draws it.</summary>
        public static readonly List<(string name, Action<bool> show)> Panels = new List<(string name, Action<bool> show)>();

        /// <summary>Taps the CI makes on a panel still (B1473: Memory's Close did nothing on iPhone and Android): after
        /// the still is drawn, a finger press, a small wobble and a release on the named button, through every
        /// screen's OnGUI as the game runs them; stillOpen() true afterwards fails the build.</summary>
        public static readonly List<(string panel, string button, Func<bool> stillOpen)> Taps = new List<(string panel, string button, Func<bool> stillOpen)>();
        /// <summary>Checks the CI makes on a panel still once it is drawn, in every build (B1760): what is wrong with it, or
        /// null. HudSpace.Labeled holds the buttons that were drawn.</summary>
        public static readonly List<(string panel, Func<string> bad)> Checks = new List<(string panel, Func<string> bad)>();
        public static readonly List<string> CheckFails = new List<string>();
        static (string panel, string button, Func<bool> stillOpen) tapNow;
        static string tapWhere = "";
        static int TapsPassed;
        public static readonly List<string> TapFails = new List<string>();

        static void TapTest(Action<EventType, Vector2, Vector2> run)
        {
            if (tapNow.panel == null) return;
            if (!HudSpace.Labeled.TryGetValue(tapNow.button, out Rect r)) { TapFails.Add($"{tapWhere}: no \"{tapNow.button}\" button drawn"); return; }
            Vector2 at = r.center;
            Ranch.RanchHud.ForgetPress();
            Ranch.RanchHud.WatchLabel = tapNow.button; Ranch.RanchHud.WatchLog.Clear();
            // as a phone sends a tap: layout before each event, a press, a finger wobble of a pixel or two, a release
            run(EventType.Layout, at, Vector2.zero); run(EventType.MouseDown, at, Vector2.zero);
            run(EventType.Layout, at, Vector2.zero); run(EventType.MouseDrag, at + new Vector2(1f, 2f), new Vector2(1f, 2f));
            run(EventType.Layout, at, Vector2.zero); run(EventType.Repaint, at, Vector2.zero);
            run(EventType.Layout, at, Vector2.zero); run(EventType.MouseUp, at + new Vector2(1f, 2f), Vector2.zero);
            run(EventType.Layout, at, Vector2.zero); run(EventType.Repaint, at, Vector2.zero);
            bool open = false;
            try { open = tapNow.stillOpen(); } catch (Exception e) { TapFails.Add($"{tapWhere}: {e.Message}"); return; }
            Ranch.RanchHud.WatchLabel = null;
            Ranch.RanchHud.TestPointer = null;
            if (open) { TapFails.Add($"{tapWhere}: a tap on \"{tapNow.button}\" at {at} left it open"); foreach (var l in Ranch.RanchHud.WatchLog) Debug.Log($"[HUD] tap trace {tapWhere}: {l}"); }
            else { TapsPassed++; Debug.Log($"[HUD] tap test: {tapWhere}: \"{tapNow.button}\" closed it"); }
        }

        /// <summary>Thrown after the stills when a button label does not fit its button; fails the build (B705).</summary>
        public class HudOverflowException : Exception { public HudOverflowException(string m) : base(m) { } }

        static (MethodInfo begin, MethodInfo gui, MethodInfo end, MethodInfo push, MethodInfo pop) frame;
        static bool noDemo;

        /// <summary>One still of the scene's own on-screen drawing as it stands, at one device's size, without the
        /// sample bubble and buttons. For other features' stills (the opening story's screen, B691).</summary>
        public static bool Still(Camera cam, string path, string device = "iphone")
        {
            if (cam == null || !global::Ranch.EditorTools.ShotFilter.Want(path)) return false;
            if (frame.begin == null)
            {
                var clipType = typeof(GUIUtility).Assembly.GetType("UnityEngine.GUIClip");
                frame = (Find(typeof(GUIUtility), "BeginContainerFromOwner", 1), Find(typeof(GUIUtility), "BeginGUI", 3), Find(typeof(GUIUtility), "EndContainer", 0),
                         clipType != null ? Find(clipType, "Internal_PushParentClip", 3) : null, clipType != null ? Find(clipType, "Internal_PopParentClip", 0) : null);
            }
            if (frame.begin == null || frame.gui == null || frame.end == null || frame.push == null || frame.pop == null) { Debug.Log("[HUD] still skipped: no GUI frame"); return false; }
            foreach (var d in Devices)
            {
                if (d.name != device) continue;
                GameScreen.Simulate(d.w, d.h, d.dpi, d.safe);
                noDemo = true;
                try { One(cam, d.w, d.h, false, path); }
                finally { noDemo = false; GameScreen.StopSimulating(); }
                return true;
            }
            return false;
        }

        static MethodInfo Find(Type t, string name, int args)
        {
            foreach (var m in t.GetMethods(BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic))
                if (m.Name == name && m.GetParameters().Length == args) return m;
            return null;
        }

        static string Sig(MethodInfo m)
        {
            var names = new List<string>();
            foreach (var p in m.GetParameters()) names.Add(p.ParameterType.Name + " " + p.Name);
            return "(" + string.Join(", ", names) + ")";
        }

        static object[] Args(MethodInfo m, int instanceId)
        {
            var ps = m.GetParameters();
            var a = new object[ps.Length];
            for (int i = 0; i < ps.Length; i++)
            {
                string n = ps[i].Name.ToLowerInvariant();
                if (n.Contains("instance")) a[i] = instanceId;
                else if (ps[i].ParameterType == typeof(int)) a[i] = 0;     // skin mode 0 = game skin, no layout
                else if (ps[i].ParameterType == typeof(bool)) a[i] = false;
                else a[i] = null;
            }
            return a;
        }

        // Each screen's GUI.depth as it last set it.
        static readonly Dictionary<int, int> depthOf = new Dictionary<int, int>();

        // The scene's screens in the order the game runs them: drawing goes back to front, layout and taps front to
        // back. Screens at the same depth come in no set order in the game, so the one with the open panel is drawn
        // first here, the worst case: anything at its depth then lands on top of it, as the coins, gems and level
        // did on the Memory page (user, Dec 25 2026: "Memory page still has circle and diamond from stats").
        static List<(MonoBehaviour mb, MethodInfo m)> Screens(bool drawing)
        {
            var list = new List<(MonoBehaviour mb, MethodInfo m)>();
            foreach (var mb in UnityEngine.Object.FindObjectsByType<MonoBehaviour>(FindObjectsSortMode.None))
            {
                if (mb == null || !mb.isActiveAndEnabled) continue;
                var m = mb.GetType().GetMethod("OnGUI", BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
                if (m != null && m.GetParameters().Length == 0) list.Add((mb, m));
            }
            int At(MonoBehaviour mb) => depthOf.TryGetValue(mb.GetInstanceID(), out int d) ? d : 0;
            int Order(MonoBehaviour mb) => (drawing ? -At(mb) : At(mb)) * 2 + (HudSpace.PanelDrawers.Contains(mb.GetInstanceID()) ? 0 : 1);
            list.Sort((a, b) => Order(a.mb).CompareTo(Order(b.mb)));
            return list;
        }

        static void Draw(MonoBehaviour mb, MethodInfo m, bool panelStill)
        {
            GUI.depth = 0;
            HudSpace.Drawer = panelStill ? mb.GetInstanceID() : 0;
            HudSpace.DrawerName = mb.GetType().Name;
            try { m.Invoke(mb, null); }
            finally
            {
                if (mb != null) depthOf[mb.GetInstanceID()] = GUI.depth;
                HudSpace.Drawer = 0;
                GUI.matrix = Matrix4x4.identity;
                GUI.color = Color.white;
            }
        }

        static void One(Camera cam, int w, int h, bool talk, string path, bool demo = true)
        {
            // One render target and one readback texture per size, kept for the whole run (ShotMemory, B809):
            // a new pair for each of the 560 HUD stills was never handed back on the build machine, and
            // check build 3697 was killed for memory at still 547.
            global::Ranch.EditorTools.ShotDepth.Steady(cam);                       // B2261
            var rt = global::Ranch.EditorTools.ShotMemory.Target(w, h);
            for (int pass = 0; pass < 2; pass++)
            {
                var request = new RenderPipeline.StandardRequest { destination = rt };
                if (RenderPipeline.SupportsRenderRequest(cam, request)) RenderPipeline.SubmitRenderRequest(cam, request);
                else { cam.targetTexture = rt; cam.Render(); cam.targetTexture = null; }
            }
            global::Ranch.EditorTools.ShotDepth.Release();
            var prev = RenderTexture.active;
            RenderTexture.active = rt;
            int calls = 0, fails = 0;
            string firstFail = "";
            GL.PushMatrix();
            GL.LoadPixelMatrix(0, w, h, 0);
            var keepEvent = Event.current;
            var owner = ScriptableObject.CreateInstance<HudOwner>();
            bool begun = false, clipped = false;
            try
            {
                // The way Unity's own IMGUIContainer opens a GUI frame: container, GUI state, then a parent clip.
                var evt = new Event { type = EventType.Repaint, mousePosition = new Vector2(-100, -100) };
                frame.begin.Invoke(null, new object[] { owner });
                begun = true;
                Event.current = evt;
                frame.gui.Invoke(null, new object[] { 0, owner.GetInstanceID(), 0 });
                frame.push.Invoke(null, new object[] { Matrix4x4.identity, Matrix4x4.identity, new Rect(0, 0, w, h) });
                clipped = true;
                GUI.matrix = Matrix4x4.identity;       // the HUD lays itself out at the stand-in screen's own size
                GUI.color = Color.white;
                GUI.skin.font = HorseChapter.Fonts.GameFont.Regular;
                GameSkin.Apply();
                // Two passes, as the game's own frames run (B1232): a layout pass where every button says where it
                // is, then the drawn pass, where words keep off those buttons (HudSpace). The layout pass runs twice:
                // a panel is only known after the first, so the main screen's buttons it hides were still counted and
                // its own words looked covered ("Western bridle" on the hidden Jump, build 3055; B1602).
                HudSpace.BeginStill();
                HudSpace.Where = Path.GetFileNameWithoutExtension(path);
                Ranch.RanchHud.Uncover();
                Ranch.RanchHud.NextMenuRows(); Ranch.RanchHud.NextMenuRows();      // twice: nothing is left of the last still
                int known = HudSpace.Overlaps.Count;
                for (int p = 0; p < 3; p++)
                {
                    layoutPass = p < 2;
                    Event.current = new Event { type = layoutPass ? EventType.Layout : EventType.Repaint, mousePosition = new Vector2(-100, -100) };
                    if (p > 0) { HudSpace.NextPass(); Ranch.RanchHud.NextMenuRows(); if (!layoutPass) Ranch.RanchHud.SplitWords.Clear(); calls = 0; fails = 0; firstFail = ""; }
                    // Only buttons of the drawn pass count as drawn: the first layout pass does not know an open page yet, so it
                    // still lists the buttons that page hides (build 3565: the horse stats' Name and Hide, B1760).
                    if (!layoutPass) HudSpace.Labeled.Clear();
                    if (!layoutPass) HudSpace.Overlaps.RemoveRange(known, HudSpace.Overlaps.Count - known);     // only the drawn pass is judged
                    foreach (var (mb, m) in Screens(!layoutPass))
                    {
                        calls++;
                        try { Draw(mb, m, !demo); }
                        catch (Exception e)
                        {
                            fails++;
                            if (firstFail.Length == 0) firstFail = mb.GetType().Name + ": " + (e.InnerException ?? e).Message;
                        }
                    }
                    capDevice = Path.GetFileNameWithoutExtension(path);
                    if (demo && !noDemo) Demo(talk, cam);
                }
                layoutPass = false;
                string at = Path.GetFileNameWithoutExtension(path);
                foreach (var split in Ranch.RanchHud.SplitWords) Splits.Add(at + ": " + split);
                // The three-dot list closes up with no holes (B1818): any number of buttons, and the ones just drawn.
                bool placed = Ranch.RanchHud.MenuRowsPlaced(out int listed);
                string grid = Ranch.RanchHud.MenuGridTest() ?? (placed ? null : "a button of the open list has no place");
                if (grid != null) Splits.Add(at + ": three-dot list: " + grid);
                // A name label hides behind a wall and shows in the open (B1945).
                string seen = Ranch.RanchSight.SeenTest();
                if (seen != null) Splits.Add(at + ": " + seen);
                // No other button shows on top of the open list (B1940).
                string under = Ranch.RanchHud.UnderMenuTest();
                if (under != null) Splits.Add(at + ": three-dot list: " + under);
                else if (listed > 0) Debug.Log($"[HUD] {at}: three-dot list of {listed} buttons, no gaps");
                if (demo && !noDemo && !talk) Sweep(Path.GetFileNameWithoutExtension(path));
                TapTest((type, at, delta) =>
                {
                    Event.current = new Event { type = type, mousePosition = at, delta = delta, button = 0, clickCount = 1 };
                    Ranch.RanchHud.TestPointer = at;
                    Ranch.RanchHud.NextMenuRows();
                    if (type != EventType.Repaint && type != EventType.Layout) HudSpace.ForgetDrawn();      // the harder case: the page changed since it was drawn
                    var sent = Event.current;
                    foreach (var (mb, m) in Screens(type == EventType.Repaint))
                    {
                        var before = sent.type;
                        try { Draw(mb, m, false); } catch (Exception e) { Debug.Log($"[HUD] tap trace: {mb.GetType().Name} threw {(e.InnerException ?? e).Message}"); }
                        if (before != EventType.Used && sent.type == EventType.Used && type != EventType.Layout) Debug.Log($"[HUD] tap trace {tapWhere}: {type} used by {mb.GetType().Name}");
                    }
                });
            }
            finally
            {
                try { if (clipped) frame.pop.Invoke(null, null); } catch (Exception e) { Debug.LogWarning("[HUD] pop clip: " + e.Message); }
                try { if (begun) frame.end.Invoke(null, null); } catch (Exception e) { Debug.LogWarning("[HUD] end: " + e.Message); }
                Event.current = keepEvent;
                GL.PopMatrix();
                UnityEngine.Object.DestroyImmediate(owner);
            }
            Debug.Log($"[HUD] {Path.GetFileName(path)}: OnGUI of {calls} components, {fails} failed{(fails > 0 ? " (first: " + firstFail + ")" : "")}");
            var tex = global::Ranch.EditorTools.ShotMemory.Readback(w, h);
            tex.ReadPixels(new Rect(0, 0, w, h), 0, 0);
            tex.Apply();
            RenderTexture.active = prev;
            File.WriteAllBytes(path, tex.EncodeToPNG());
            global::Ranch.EditorTools.ShotMemory.After(rt, path);
        }

        /// <summary>Button labels that did not fit their button at some device size, "device: label".</summary>
        public static readonly List<string> Overflows = new List<string>();
        /// <summary>Buttons drawn with a word broken over two lines (B705), and holes in the three-dot list (B1818).</summary>
        public static readonly List<string> Splits = new List<string>();
        static List<string> menuLabels, actionLabels, otherLabels;

        // Button labels written in the game's code, drawn at this screen size on the button they belong to (B705:
        // "make sure text on all buttons fits on those buttons"): labels of three-dot-menu buttons on a menu slot,
        // labels of riding buttons on an action slot. One that does not fit even at the smallest text size fails the
        // build. All other labels are tried on a menu slot too, as a note in the log only, since their own buttons
        // are usually bigger. Labels built at run time (names, prices) are not in the lists. Drawn off-screen.
        static void Sweep(string device)
        {
            if (menuLabels == null)
            {
                menuLabels = new List<string>(); actionLabels = new List<string>(); otherLabels = new List<string>();
                // Each RanchHud.Button(...) call up to its first quoted text.
                var rx = new System.Text.RegularExpressions.Regex(@"RanchHud\.(?:Repeat)?Button\(([^;""]*)""((?:[^""\\]|\\.)+)""");
                foreach (var file in Directory.GetFiles(Application.dataPath, "*.cs", SearchOption.AllDirectories))
                {
                    if (file.Replace('\\', '/').Contains("/Editor/")) continue;
                    foreach (System.Text.RegularExpressions.Match m in rx.Matches(File.ReadAllText(file)))
                    {
                        string where = m.Groups[1].Value, t = m.Groups[2].Value;
                        if (t.Contains("{") || t.Contains("\\")) continue;
                        var list = where.Contains("MenuSlot(") ? menuLabels : where.Contains("ActionSlot(") ? actionLabels : otherLabels;
                        if (!list.Contains(t)) list.Add(t);
                    }
                }
                Debug.Log($"[HUD] label sweep: {menuLabels.Count} menu, {actionLabels.Count} riding and {otherLabels.Count} other button labels found in the code");
            }
            var style = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            Rect menu = new Rect(Vector2.zero, Ranch.RanchHud.MenuRowSize), action = Ranch.RanchHud.ActionSlot(0);
            int before = Ranch.RanchHud.Overflowed.Count;
            foreach (var t in menuLabels) Ranch.RanchHud.Button(new Rect(-9000f, -9000f, menu.width, menu.height), t, style);
            foreach (var t in actionLabels) Ranch.RanchHud.Button(new Rect(-9000f, -9000f, action.width, action.height), t, style);
            int failing = Ranch.RanchHud.Overflowed.Count;
            for (int i = before; i < failing; i++)
            {
                string line = device + ": " + Ranch.RanchHud.Overflowed[i];
                if (!Overflows.Contains(line)) Overflows.Add(line);
            }
            foreach (var t in otherLabels) Ranch.RanchHud.Button(new Rect(-9000f, -9000f, menu.width, menu.height), t, style);
            var notes = new List<string>();
            for (int i = failing; i < Ranch.RanchHud.Overflowed.Count; i++) notes.Add(Ranch.RanchHud.Overflowed[i]);
            Debug.Log($"[HUD] {device}: menu button {menu.width:F0}x{menu.height:F0}, riding button {action.width:F0}x{action.height:F0}, button text size {Ranch.RanchHud.ButtonFont}: {failing - before} menu or riding label(s) do not fit" +
                      (notes.Count > 0 ? $"; other labels that would not fit a menu button (note only): {string.Join(", ", notes)}" : ""));
        }

        // A sample conversation and a row of buttons with the real drawers, so both show even where the scene's own
        // HUD needs a running game.
        static void Demo(bool talk, Camera cam)
        {
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
            float bh = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            var style = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            if (talk)
            {
                var b = new SpeechBubble();
                b.Say("Every horse deserves a little something. Give two treats to a horse for me, and come and tell me when you have.", "Reward: 30 coins, 18 XP");
                Vector3 head = cam.transform.position + cam.transform.forward * 6f + cam.transform.up * 0.4f;
                b.Draw("Mary, treat shop owner", head, u);
                Ranch.RanchHud.Button(Ranch.RanchHud.Side(new Rect(bh * 0.5f, GameScreen.height * 0.42f + bh * 1.25f, bh * 2.6f, bh)), "Close", style);   // where RanchQuests puts it (B1967)
            }
            else
            {
                // The riding HUD as the game lays it out (the check scene has no horse under the rider, so the
                // still draws these buttons itself, at the game's own places from RanchHud): the riding column
                // bottom right, the open three-dot list top right, and Menu and Bag top left. Nothing here is a
                // made-up place, so a still never shows a button where the game has none.
                var drawn = new List<Rect>();
                Rect Put(Rect r) { drawn.Add(r); return r; }
                Ranch.RanchHud.Button(Put(Ranch.RanchHud.ActionSlot(0)), "Get off", style);
                Ranch.RanchHud.Button(Put(Ranch.RanchHud.GaitArrow(false)), Ranch.RanchHud.ArrowDown, style);
                Ranch.RanchHud.Button(Put(Ranch.RanchHud.GaitArrow(true)), Ranch.RanchHud.ArrowUp, style);
                Ranch.RanchHud.Button(Put(Ranch.RanchHud.JumpSlot), "Jump", style);
                Ranch.RanchHud.Button(Put(TopLeft(0)), "Menu", style);
                Ranch.RanchHud.Button(Put(TopLeft(1)), "Bag", style);
                Put(Ranch.RanchHud.MenuRect());
                Ranch.RanchHud.Button(Put(Ranch.RanchHud.ActionSlot(4)), "Dressage", style);
                Ranch.RanchHud.DrawGait("Collected canter");      // the longest gait name (B1554)
                Cap(drawn, "riding HUD", 0.08f);
                // A notice in the same place as a button (B1402: the city's "No camping" note sat on Dressage):
                // drawn as WorldCamp draws it, so the still shows it moved off the button.
                var textStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                textStyle.fontSize = Ranch.RanchHud.ButtonFont;
                const string where = "No camping in the city: find a hotel";
                var nr = World.WorldPanels.EveningButton(1, where, textStyle);
                GUI.color = new Color(0f, 0f, 0f, 0.6f);
                Ranch.RanchHud.Shape(nr, Texture2D.whiteTexture);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(nr, where, textStyle);
                // The whole list as it is at the ranch, in its groups (B1838).
                var list = new[] { (0, "Map"), (1, "Tasks 3/6"), (2, "Horses"), (3, "Look: turn"), (4, "Style: new"), (5, "Horse"), (6, "Stable all"), (7, "Training"),
                    (8, "Pets"), (9, "Feed and water"), (10, "Theater"), (11, "Jobs"), (12, "Memory"), (13, "Turn out all") };
                Ranch.RanchHud.MenuHeadings();
                foreach (var (slot, name) in list) Ranch.RanchHud.Button(Put(Ranch.RanchHud.MenuSlot(slot)), name, style);
                // The player opened the list, so it may reach the middle; only its share is held.
                Cap(drawn, "riding HUD with the three-dot list open", 0.22f, false);
            }
        }

        /// <summary>HUD layouts that cover too much of the screen, "device: what (share)". Fails the build (B709).</summary>
        public static readonly List<string> TooMuch = new List<string>();
        static string capDevice = "";

        // Buttons must not take up the screen (user, Dec 24: "Buttons should NOT take up the whole screen", B709):
        // the HUD's buttons together cover at most a small share of the screen, and the middle of the screen
        // (the center 30% each way, where the horse and the way ahead are) is always clear of them.
        static bool layoutPass;

        static void Cap(List<Rect> rects, string what, float most, bool middleClear = true)
        {
            if (layoutPass) return;
            float w = GameScreen.width, h = GameScreen.height, area = 0f;
            var middle = new Rect(w * 0.35f, h * 0.35f, w * 0.3f, h * 0.3f);
            bool inMiddle = false;
            foreach (var r in rects) { area += r.width * r.height; if (r.Overlaps(middle)) inMiddle = true; }
            float share = area / Mathf.Max(1f, w * h);
            Debug.Log($"[HUD] {capDevice}: {what}: buttons cover {share:P0} of the screen (most {most:P0}), middle {(inMiddle ? "COVERED" : "clear")}");
            if (share > most) TooMuch.Add($"{capDevice}: {what} covers {share:P0} of the screen (most {most:P0})");
            if (inMiddle && middleClear) TooMuch.Add($"{capDevice}: {what} has a button in the middle of the screen");
        }

        // Menu (SaveMenu.MenuButtonRect) and Bag (Backpack.ButtonRect) at their own places, top left.
        static Rect TopLeft(int which)
        {
            Rect s = GameScreen.safeArea;
            float h = Mathf.Max(30f, Ranch.RanchHud.ButtonBase * 0.075f);
            float y = Mathf.Max(GameScreen.height - s.yMax, h * 0.5f);
            return which == 0 ? new Rect(s.x + h * 0.5f, y, h * 2.4f, h)
                              : new Rect(s.x + h * 0.5f + h * 2.4f + h * 0.35f, y, h * 2.6f, h);
        }
    }
}
