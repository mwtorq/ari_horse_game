using System;
using System.Collections.Generic;
using People;
using Ranch;
using UnityEngine;

namespace Creator
{
    /// <summary>
    /// The character creator (B225): "You" (girl or boy, skin, hair, hair color, shirt, pants, boots), "Horse"
    /// (the starter's breed, color, sex and tack) and, for a new game, "Names" (you, Nana's horse, the farm).
    /// The game camera shows the real rider and horse on the ranch while you pick; a finger drag on the
    /// picture turns the view. The save menu holds the game still while this is open.
    /// </summary>
    public class CharacterCreator : MonoBehaviour
    {
        enum Step { You, Horse, Names }

        static CharacterCreator open;
        public static bool IsOpen => open != null;

        bool withNames;
        Action<string, string> onDone;
        Step step = Step.You;
        string playerName = "", horseName = "", farmName = "";

        PlayerLook look;
        Camera ownCam;               // the creator's own camera; the game camera is off while it shows
        Camera mainCam;
        bool mainWas;
        CreatorStage stageSet;
        float orbitYaw, orbitPitch = 8f;
        bool staged;
        Animator figureAnim;
        AnimatorUpdateMode figureMode;

        GUIStyle title, label, value, button, tab, tabOn, field, note;
        Texture2D panelTex;

        /// <summary>Opens the creator. done(playerName, farmName) runs once it closes; with names off those are null.</summary>
        public static void Open(bool withNames, string playerName, string farmName, Action<string, string> done)
        {
            if (open != null) Destroy(open.gameObject);
            var go = new GameObject("CharacterCreator");
            var c = go.AddComponent<CharacterCreator>();
            c.withNames = withNames;
            c.playerName = playerName ?? "";
            c.farmName = farmName ?? "";
            c.onDone = done;
            open = c;
        }

        void Start()
        {
            look = PlayerLook.Instance;
            if (look == null || look.Player == null) { Finish(); return; }
            // A new profile picks the starter's breed (B1313); a game already started keeps its Morgan.
            if (withNames && CreatorLook.Get("breed", "") == "") { CreatorLook.Set("breed", CreatorLook.Breeds[0]); look.ApplyHorse(); }
            var h = look.Starter;
            if (h != null && h.Needs != null && h.Needs.Named) horseName = h.Needs.displayName;
            var p = look.Player;
            var viewT = p.view != null ? p.view : (Camera.main != null ? Camera.main.transform : null);
            mainCam = viewT != null ? viewT.GetComponent<Camera>() : null;
            var go = new GameObject("CreatorCamera");
            go.transform.SetParent(transform, false);
            ownCam = go.AddComponent<Camera>();
            if (mainCam != null)
            {
                ownCam.CopyFrom(mainCam);
                ownCam.depth = mainCam.depth + 5f;
                mainWas = mainCam.enabled;
                mainCam.enabled = false;
            }
            ownCam.nearClipPlane = 0.05f;
            ownCam.rect = new Rect(0f, 0f, 1f, 1f);
            ownCam.targetTexture = null;
            stageSet = new CreatorStage(look);
            Saves.Breadcrumb.Mark("creator: page You");
            StageFigure();
        }

        void OnDestroy()
        {
            if (open == this) open = null;
        }

        // ------------------------------------------------------------------ the rider on show

        /// <summary>Shows the current figure: on the horse when riding, otherwise standing on the stage.</summary>
        void StageFigure()
        {
            UnstageFigure();
            var fig = look.Figure;
            if (fig == null) return;
            if (!stageSet.Riding)
            {
                stageSet.PlaceFigure(fig);
                staged = true;
            }
            figureAnim = fig.GetComponent<Animator>();
            if (figureAnim != null)
            {
                figureMode = figureAnim.updateMode;
                figureAnim.updateMode = AnimatorUpdateMode.UnscaledTime;   // the idle breathes while time is stopped
            }
        }

        void UnstageFigure()
        {
            if (figureAnim != null) figureAnim.updateMode = figureMode;
            figureAnim = null;
            if (staged)
            {
                foreach (var f in new[] { look.riderF, look.riderM })
                    if (f != null && f.transform.parent == null) f.SetActive(false);
                staged = false;
            }
        }

        // ------------------------------------------------------------------ camera

        void LateUpdate()
        {
            if (ownCam == null || stageSet == null) return;
            stageSet.Aim(ownCam, step == Step.Horse, orbitYaw, orbitPitch, FreeView());
        }

        /// <summary>The safe area, from the top left.</summary>
        static Rect Safe()
        {
            Rect s = GameScreen.safeArea;
            return new Rect(s.x, GameScreen.height - s.yMax, s.width, s.height);
        }

        /// <summary>The option panel: along the bottom on an upright screen, else down the right side.</summary>
        static Rect Panel(Rect safe) => safe.width < safe.height
            ? new Rect(safe.x, safe.y + safe.height * 0.46f, safe.width, safe.height * 0.54f)
            : new Rect(safe.x + safe.width * 0.54f, safe.y, safe.width * 0.46f, safe.height);

        /// <summary>The part of the screen the panel leaves for the rider and horse, 0 to 1 from the bottom left.</summary>
        public static Rect FreeView()
        {
            Rect safe = Safe(), panel = Panel(safe);
            float w = Mathf.Max(1f, GameScreen.width), h = Mathf.Max(1f, GameScreen.height);
            return safe.width < safe.height
                ? Rect.MinMaxRect(safe.xMin / w, 1f - panel.yMin / h, safe.xMax / w, 1f - safe.yMin / h)
                : Rect.MinMaxRect(safe.xMin / w, 1f - safe.yMax / h, panel.xMin / w, 1f - safe.yMin / h);
        }

#if UNITY_EDITOR
        /// <summary>Editor stills: the screen on one page (0 You, 1 Horse, 2 Names), as a new game shows it.</summary>
        public static CharacterCreator Preview(PlayerLook look, int page)
        {
            var c = new GameObject("CharacterCreator").AddComponent<CharacterCreator>();
            c.look = look;
            c.withNames = true;
            c.step = (Step)page;
            c.playerName = "Casey";
            c.horseName = "Juniper";
            c.farmName = "Emerald Pasture";
            return c;
        }
#endif

        // ------------------------------------------------------------------ closing

        void Finish()
        {
            // Breadcrumbs (B233): the last one shows on the next launch if the app is closed here.
            if (look != null)
            {
                Saves.Breadcrumb.Mark("creator: put figure away");
                UnstageFigure();
                if (withNames)
                {
                    Saves.Breadcrumb.Mark("creator: name horse");
                    var h = look.Starter;
                    if (h != null && h.Needs != null && horseName.Trim().Length > 0) h.Needs.Rename(horseName);
                }
                Saves.Breadcrumb.Mark("creator: apply rider");
                look.ApplyRider();
                Saves.Breadcrumb.Mark("creator: apply horse");
                look.ApplyHorse();
            }
            // A profile from before the creator that only changes its look keeps both of its horses.
            if (!withNames && !CreatorLook.Done) RanchStore.SetInt(PlayerLook.OwnedKey, 1);
            CreatorLook.Done = true;
            Saves.Breadcrumb.Mark("creator: ownership");
            if (look != null) { look.ApplyOwnership(); look.DropUnused(); }
            Saves.Breadcrumb.Mark("creator: close keyboard and camera");
            CloseKeyboard();
            if (stageSet != null) stageSet.RestoreHorse();
            if (mainCam != null) mainCam.enabled = mainWas;
            Saves.Breadcrumb.Mark("creator: done");
            var done = onDone;
            onDone = null;
            Destroy(gameObject);
            done?.Invoke(withNames ? Clean(playerName, "Rider") : null, withNames ? Clean(farmName, "Emerald Pasture") : null);
        }

        static string Clean(string s, string fallback)
        {
            s = (s ?? "").Trim();
            if (s.Length > 24) s = s.Substring(0, 24);
            return s.Length > 0 ? s : fallback;
        }

        // ------------------------------------------------------------------ drawing

        void Styles()
        {
            float h = GameScreen.height;
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = false };
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft };
                value = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = false };
                note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, wordWrap = true, fontStyle = FontStyle.Italic };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
                tab = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
                tabOn = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                tabOn.normal = tabOn.active;
                field = new GUIStyle(GUI.skin.textField) { alignment = TextAnchor.MiddleLeft };
                panelTex = new Texture2D(1, 1);
                panelTex.SetPixel(0, 0, new Color(0.07f, 0.06f, 0.045f, 0.96f));
                panelTex.Apply();
            }
            title.fontSize = Mathf.Max(20, (int)(h / 17f));
            label.fontSize = Mathf.Max(13, (int)(h / 34f));
            value.fontSize = Mathf.Max(14, (int)(h / 30f));
            note.fontSize = Mathf.Max(12, (int)(h / 40f));
            button.fontSize = tab.fontSize = tabOn.fontSize = Mathf.Max(14, (int)(h / 30f));
            field.fontSize = Mathf.Max(14, (int)(h / 28f));
            field.padding = new RectOffset(12, 12, 6, 6);
        }

        void OnGUI()
        {
            if (look == null) return;
            if (Event.current.type == EventType.Layout) PollKeyboard();
            Styles();
            GUI.depth = -20;
            Rect safe = Safe(), panel = Panel(safe);
            DragView(panel);
            // The backdrop runs on to the edges of the glass; the words and buttons stay in the safe area.
            Ranch.RanchHud.Shape(safe.width < safe.height
                ? Rect.MinMaxRect(0f, panel.yMin, GameScreen.width, GameScreen.height)
                : Rect.MinMaxRect(panel.xMin, 0f, GameScreen.width, GameScreen.height), panelTex);
            Rect r = new Rect(panel.x + panel.width * 0.05f, panel.y + panel.height * 0.03f, panel.width * 0.9f, panel.height * 0.94f);

            float row = Mathf.Clamp(r.height / 10.2f, 30f, GameScreen.height * 0.09f);
            float y = r.y;
            string head = step == Step.You ? "Design your rider" : step == Step.Horse ? "Nana's horse" : "Names";
            Rect headAt = new Rect(r.x, y, r.width, row * 1.1f);
            Ranch.RanchHud.Label(headAt, head, Fit(title, head, headAt));
            y += row * 1.2f;

            // step tabs
            var steps = withNames ? new[] { Step.You, Step.Horse, Step.Names } : new[] { Step.You, Step.Horse };
            float tw = r.width / steps.Length;
            for (int i = 0; i < steps.Length; i++)
            {
                string t = steps[i] == Step.You ? "You" : steps[i] == Step.Horse ? "Horse" : "Names";
                if (Ranch.RanchHud.Button(new Rect(r.x + i * tw + 2f, y, tw - 4f, row * 0.85f), t, steps[i] == step ? tabOn : tab)) Go(steps[i]);
            }
            y += row * 1.1f;

            if (step == Step.You) y = DrawYou(r, y, row);
            else if (step == Step.Horse) y = DrawHorse(r, y, row);
            else y = DrawNames(r, y, row);

            // footer
            Rect b = new Rect(r.x, r.yMax - row, r.width * 0.48f, row);
            int at = Array.IndexOf(steps, step);
            if (at > 0 && Ranch.RanchHud.Button(b, "Back", button)) Go(steps[at - 1]);
            b.x = r.x + r.width * 0.52f;
            bool last = at == steps.Length - 1;
            if (Ranch.RanchHud.Button(b, last ? (withNames ? "Start" : "Done") : "Next", button))
            {
                if (last) { Saves.Breadcrumb.Mark("creator: Start pressed"); Finish(); } else Go(steps[at + 1]);
            }
        }

        /// <summary>The style, its letters made smaller where these words would not fit the box.</summary>
        static GUIStyle Fit(GUIStyle style, string text, Rect box)
        {
            var words = new GUIContent(text);
            var fit = new GUIStyle(style);
            while (fit.fontSize > 11 && (fit.wordWrap ? fit.CalcHeight(words, box.width) > box.height : fit.CalcSize(words).x > box.width || fit.CalcSize(words).y > box.height)) fit.fontSize--;
            return fit;
        }

        void Go(Step s)
        {
            if (s == step) return;
            CloseKeyboard();
            step = s;
            Saves.Breadcrumb.Mark("creator: page " + s);
            if (stageSet != null) { if (s == Step.Horse) stageSet.PlaceHorse(); else stageSet.RestoreHorse(); }
            orbitYaw = 0f;
            orbitPitch = 8f;
        }

        Vector2 lastDrag;
        bool dragging;

        /// <summary>A drag on the picture (not on the panel) turns the camera around the rider or horse.</summary>
        void DragView(Rect panel)
        {
            var e = Event.current;
            if (e.type == EventType.MouseDown && !panel.Contains(e.mousePosition)) { dragging = true; lastDrag = e.mousePosition; }
            else if (e.type == EventType.MouseUp) dragging = false;
            else if (e.type == EventType.MouseDrag && dragging)
            {
                Vector2 d = e.mousePosition - lastDrag;
                lastDrag = e.mousePosition;
                orbitYaw += d.x * 180f / Mathf.Max(1f, GameScreen.width * 0.5f);
                orbitPitch = Mathf.Clamp(orbitPitch + d.y * 60f / Mathf.Max(1f, GameScreen.height), -5f, 35f);
                e.Use();
            }
        }

        /// <summary>One option row: name on the left, the pick between two arrows. Returns the new pick.</summary>
        string Row(Rect r, ref float y, float row, string name, IList<string> ids, string pick)
        {
            Rect nameAt = new Rect(r.x, y, r.width * 0.29f, row * 0.8f);
            Ranch.RanchHud.Label(nameAt, name, Fit(label, name, nameAt));
            int i = Mathf.Max(0, ids.IndexOf(pick));
            float bw = row * 0.95f;
            Rect left = new Rect(r.x + r.width * 0.3f, y, bw, row * 0.8f);
            Rect right = new Rect(r.xMax - bw, y, bw, row * 0.8f);
            if (Ranch.RanchHud.Button(left, "‹", button)) i = (i + ids.Count - 1) % ids.Count;
            if (Ranch.RanchHud.Button(right, "›", button)) i = (i + 1) % ids.Count;
            Rect pickAt = new Rect(left.xMax + 4f, y, right.x - left.xMax - 8f, row * 0.8f);
            Ranch.RanchHud.Label(pickAt, CreatorLook.Label(ids[i]), Fit(value, CreatorLook.Label(ids[i]), pickAt));
            y += row * 0.9f;
            return ids[i];
        }

        void Pick(string key, string id, bool rider)
        {
            if (CreatorLook.Get(key, "") == id) return;
            CreatorLook.Set(key, id);
            if (key == "tackStyle") Backlog.BarnChores.ForgetTack(look.Starter);
            if (rider) look.ApplyRider(); else look.ApplyHorse();
        }

        float DrawYou(Rect r, float y, float row)
        {
            var app = look.Appearance;
            if (app == null) return y;
            string sex = Row(r, ref y, row, "Rider", CreatorLook.Sexes, look.IsBoy ? "boy" : "girl");
            if (sex != (look.IsBoy ? "boy" : "girl"))
            {
                Saves.Breadcrumb.Mark("creator: rider " + sex);
                CreatorLook.Set("sex", sex);
                look.ApplyRider();
                StageFigure();
                app = look.Appearance;
                if (app == null) return y;
            }
            Pick("skin", Row(r, ref y, row, "Skin", CreatorLook.Skins, app.skin), true);
            Pick("hair", Row(r, ref y, row, "Hair", app.Choices("hair"), app.hair), true);
            Pick("hairColor", Row(r, ref y, row, "Hair color", CreatorLook.HairColors, app.hairColor), true);
            Pick("shirt", Row(r, ref y, row, "Shirt", Rider.Wardrobe.Choices(app, "shirt"), app.shirt), true);
            Pick("pants", Row(r, ref y, row, "Pants", Rider.Wardrobe.Choices(app, "pants"), app.pants), true);
            Pick("shoes", Row(r, ref y, row, "Boots", Rider.Wardrobe.Choices(app, "shoes"), app.shoes), true);
            return y;
        }

        float DrawHorse(Rect r, float y, float row)
        {
            if (withNames && look.Build != null) Pick("breed", Row(r, ref y, row, "Breed", CreatorLook.Breeds, look.Build.breed), false);
            Pick("coat", Row(r, ref y, row, "Color", look.Coats, look.Coat), false);
            Pick("horseSex", Row(r, ref y, row, "Horse", CreatorLook.HorseSexes, CreatorLook.Get("horseSex", "mare")), false);
            Pick("tackStyle", Row(r, ref y, row, "Tack", CreatorLook.TackStyles, CreatorLook.Get("tackStyle", "western")), false);
            Pick("tackColor", Row(r, ref y, row, "Leather", CreatorLook.TackColors, CreatorLook.Get("tackColor", "brown")), false);
            const string more = "Everything is unlocked. More tack and horses come later at the ranch.";
            Rect moreAt = new Rect(r.x, y, r.width, row * 1.2f);
            Ranch.RanchHud.Label(moreAt, more, Fit(note, more, moreAt));
            return y + row * 1.2f;
        }

        float DrawNames(Rect r, float y, float row)
        {
            Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row * 0.7f), "Your name", label);
            y += row * 0.72f;
            playerName = Field(new Rect(r.x, y, r.width, row * 0.9f), playerName, 1, "Your name");
            y += row * 1.05f;
            Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row * 0.7f), "Nana's horse", label);
            y += row * 0.72f;
            horseName = Field(new Rect(r.x, y, r.width, row * 0.9f), horseName, 2, "Horse's name");
            y += row * 1.05f;
            Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row * 0.7f), "Ranch name", label);
            y += row * 0.72f;
            farmName = Field(new Rect(r.x, y, r.width, row * 0.9f), farmName, 3, "Emerald Pasture");
            return y + row;
        }

        // ------------------------------------------------------------------ typing
        // On a phone or tablet a tap opens the system keyboard directly. One keyboard at a time: a tap on
        // another box while it is up only moves it to that box (closing and opening in one frame is what
        // the iPad crash points at, B233). Once the keyboard leaves Visible it is read once and dropped.

        TouchScreenKeyboard keyboard;
        int typing;
        TouchScreenKeyboard.Status lastStatus = TouchScreenKeyboard.Status.Done;

        /// <summary>Copies the keyboard's text into the box it is filling, once per frame.</summary>
        void PollKeyboard()
        {
            if (keyboard == null) return;
            var st = keyboard.status;
            if (st != lastStatus) { lastStatus = st; Saves.Breadcrumb.Mark("creator: keyboard " + st); }
            if (st == TouchScreenKeyboard.Status.Visible || st == TouchScreenKeyboard.Status.Done) SetField(typing, Trim(keyboard.text));
            if (st != TouchScreenKeyboard.Status.Visible) { keyboard = null; typing = 0; }
        }

        void SetField(int id, string text)
        {
            if (id == 1) playerName = text;
            else if (id == 2) horseName = text;
            else if (id == 3) farmName = text;
        }

        string Field(Rect r, string text, int id, string hint)
        {
            if (!TouchScreenKeyboard.isSupported && !GameScreen.Simulated) return Trim(GUI.TextField(r, text, 24, field));
            string shown = text.Length > 0 ? text : hint;
            if (Ranch.RanchHud.Button(r, shown + (typing == id ? "|" : ""), field))
            {
                if (keyboard != null && keyboard.status == TouchScreenKeyboard.Status.Visible)
                {
                    if (typing != id) { Saves.Breadcrumb.Mark("creator: keyboard moves to box " + id); keyboard.text = text; typing = id; }
                }
                else
                {
                    Saves.Breadcrumb.Mark("creator: keyboard open box " + id);
                    lastStatus = TouchScreenKeyboard.Status.Visible;
                    keyboard = TouchScreenKeyboard.Open(text, TouchScreenKeyboardType.Default, false, false, false, false, hint, 24);
                    typing = keyboard != null ? id : 0;
                }
            }
            return text;
        }

        static string Trim(string s)
        {
            s = s ?? "";
            return s.Length > 24 ? s.Substring(0, 24) : s;
        }

        void CloseKeyboard()
        {
            if (keyboard != null && keyboard.active) keyboard.active = false;
            keyboard = null;
            typing = 0;
        }
    }
}
