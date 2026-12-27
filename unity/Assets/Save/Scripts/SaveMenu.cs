using System;
using System.Collections;
using Opening;
using UnityEngine;

namespace Saves
{
    /// <summary>
    /// The title and profile screens: Continue, New game and Profiles at launch; name your rider and farm on
    /// the first run; pick, add or delete profiles; and a small Menu button while playing. The game holds
    /// still (time stopped, controls off) while any of these screens is up.
    /// </summary>
    public class SaveMenu : MonoBehaviour
    {
        enum Screen { Hidden, Title, Profiles, Name, ConfirmNew, ConfirmDelete, Story, Creator }

        Screen screen = Screen.Hidden;
        bool naming;                // Name screen: true = first run (rename the active profile), false = new profile
        string nameField = "", farmField = "";
        ProfileInfo renaming;       // Name screen: the profile whose names are being changed, or null
        Screen renameFrom;
        ProfileInfo toDelete;
        Vector2 listScroll;
        string notice = "";
        float noticeUntil;
        float savedScale = 1f;
        bool paused;

        GUIStyle title, body, button, small, field;
        Texture2D shade;

        public bool Open => screen != Screen.Hidden;

        /// <summary>Editor HUD stills (B1170): the menu's title page, or hidden again. Time is not stopped.</summary>
        public void ForStill(bool on) { screen = on ? Screen.Title : Screen.Hidden; }

        /// <summary>Called by the save director once the ranch has loaded.</summary>
        public void SceneReady(bool showTitle, string greeting, bool opening)
        {
            paused = false;
            screen = Screen.Hidden;
            StopAllCoroutines();
            StartCoroutine(ReadySoon(showTitle, greeting, opening));
        }

        // Wait until every object in the scene has started (and drawn a frame) before stopping time and
        // taking the controls away.
        IEnumerator ReadySoon(bool showTitle, string greeting, bool opening)
        {
            yield return null;
            yield return new WaitForEndOfFrame();
            var d = SaveDirector.Instance;
            if (d == null || d.Player == null) yield break;
            Ready(showTitle, greeting, opening);
        }

        void Ready(bool showTitle, string greeting, bool opening)
        {
            var p = Profiles.Active;
            // The character creator (B225) runs on the first run and at the start of every new game or profile.
            if (p != null && (!p.named || (opening && !Creator.CreatorLook.Done))) { OpenCreator(true); return; }
            if (opening) { StartStory(greeting); return; }
            else if (showTitle) { Breadcrumb.Mark("title screen"); Show(Screen.Title); }
            else Hide();
            if (!string.IsNullOrEmpty(greeting)) Say(greeting);
        }

        void Say(string text)
        {
            notice = text;
            noticeUntil = Time.unscaledTime + 4f;
        }

        void Show(Screen s)
        {
            if (s != Screen.Name) CloseKeyboard();
            screen = s;
            if (!paused)
            {
                paused = true;
                savedScale = Time.timeScale > 0f ? Time.timeScale : 1f;
                Time.timeScale = 0f;
                var d = SaveDirector.Instance;
                if (d != null)
                {
                    if (d.Player != null) d.Player.enabled = false;
                    d.SaveNow();
                }
            }
        }

        void Hide()
        {
            Breadcrumb.Mark("playing");
            CloseKeyboard();
            screen = Screen.Hidden;
            GUIUtility.keyboardControl = 0;
            if (!paused) return;
            paused = false;
            Time.timeScale = savedScale;
            var d = SaveDirector.Instance;
            if (d != null && d.Player != null) d.Player.enabled = true;
        }

        /// <summary>The opening story: controls stay off, but the world runs for the flight in.</summary>
        void StartStory(string greeting)
        {
            Breadcrumb.Mark("opening story");
            Show(Screen.Story);
            Time.timeScale = 1f;
            OpeningStory.Play(() =>
            {
                Hide();
                if (!string.IsNullOrEmpty(greeting)) Say(greeting);
            });
        }

        /// <summary>The character creator. With names it ends in the opening story; without, back to the menu.</summary>
        void OpenCreator(bool withNames)
        {
            Breadcrumb.Mark("character creator");
            Show(Screen.Creator);
            var p = Profiles.Active;
            Creator.CharacterCreator.Open(withNames, p != null && p.named && p.playerName != "Rider" ? p.playerName : "",
                p != null ? p.farmName : Profiles.DefaultFarm, (who, farm) =>
                {
                    if (withNames)
                    {
                        Breadcrumb.Mark("saving names after the creator");
                        Profiles.Rename(Profiles.Active, who, farm);
                        StartStory("Welcome to " + farm + ".");
                    }
                    else Show(Screen.Title);
                });
        }

        void BeginName(bool firstRun)
        {
            naming = firstRun;
            renaming = null;
            var p = Profiles.Active;
            nameField = firstRun && p != null && p.named ? p.playerName : "";
            farmField = Profiles.DefaultFarm;
            Show(Screen.Name);
        }

        /// <summary>Change names (user, Dec 27, 2026: "Can't change profile name", "Also to rename your ranch"): the
        /// player's name and the ranch's name of any profile, from the menu or from Profiles.</summary>
        void BeginRename(ProfileInfo p)
        {
            if (p == null) return;
            naming = false;
            renaming = p;
            renameFrom = screen;
            nameField = p.playerName;
            farmField = p.farmName;
            Show(Screen.Name);
        }

        // ------------------------------------------------------------------ drawing

        void Styles()
        {
            float h = Ranch.RanchHud.FontBase;          // follows the screen's shape, so the words fit a phone held upright
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                body = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
                field = new GUIStyle(GUI.skin.textField) { alignment = TextAnchor.MiddleLeft };
                shade = new Texture2D(1, 1);
                shade.SetPixel(0, 0, new Color(0.05f, 0.07f, 0.05f, 0.72f));
                shade.Apply();
            }
            title.fontSize = Mathf.Max(22, (int)(h / 13f));
            body.fontSize = Mathf.Max(14, (int)(h / 30f));
            small.fontSize = Mathf.Max(13, (int)(h / 34f));
            button.fontSize = Mathf.Max(14, (int)(h / 26f));
            field.fontSize = Mathf.Max(14, (int)(h / 26f));
            field.padding = new RectOffset(12, 12, 6, 6);
        }

        void OnGUI()
        {
            // This menu's own words always show, also while it covers the game's (B452).
            Ranch.RanchHud.MenuDraws(true);
            try { DrawAll(); }
            finally { Ranch.RanchHud.MenuDraws(false); }
        }

        void DrawAll()
        {
            var d = SaveDirector.Instance;
            if (d == null) return;
            Styles();
            GUI.depth = -10;
            Rect safe = SafeRect();

            if (d.Loading)
            {
                var was = GUI.color;
                Ranch.RanchHud.Cover();
                GUI.color = Color.black;
                GUI.DrawTexture(new Rect(0, 0, GameScreen.width, GameScreen.height), Texture2D.whiteTexture);
                GUI.color = was;
                var p = Profiles.Active;
                Ranch.RanchHud.Label(Center(safe, 0.8f, 0.2f), "Riding out to " + (p != null ? p.farmName : "the ranch") + "…", body);
                return;
            }
            DrawCrashLine(safe);
            if (d.Player == null || screen == Screen.Story || screen == Screen.Creator) return;

            if (screen == Screen.Hidden)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.8f);
                // Hidden under the world map and under any open panel (B1441).
                var menuR = MenuButtonRect(safe);
                if (!Ranch.RanchHud.PageCovers && !HorseChapter.UiLook.HudSpace.UnderPanel(menuR)
                    && Ranch.RanchHud.Button(menuR, "Menu", button)) Show(Screen.Title);
                GUI.color = Color.white;
                DrawNotice(safe);
                return;
            }

            GUI.DrawTexture(new Rect(0, 0, GameScreen.width, GameScreen.height), shade);
            Rect panel = Center(safe, Mathf.Min(0.9f, 1.25f * safe.height / Mathf.Max(1f, safe.width)), 0.9f);
            Ranch.RanchHud.Cover();          // the game's own words and buttons stay hidden under this menu
            switch (screen)
            {
                case Screen.Title: DrawTitle(panel, d); break;
                case Screen.Profiles: DrawProfiles(panel, d); break;
                case Screen.Name: DrawName(panel, d); break;
                case Screen.ConfirmNew: DrawConfirmNew(panel, d); break;
                case Screen.ConfirmDelete: DrawConfirmDelete(panel, d); break;
            }
            DrawNotice(safe);
        }

        void DrawTitle(Rect r, SaveDirector d)
        {
            var p = Profiles.Active;
            float row = RowHeight();
            float y = r.y + r.height * 0.06f;
            Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row * 1.6f), "A Horse Chapter", title);
            y += row * 1.7f;
            if (p != null)              // none only in the editor's stills
            {
                Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row), p.playerName + "  ·  " + p.farmName, body);
                y += row * 0.9f;
                Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row * 0.8f), "Played " + PlayTime(p.playSeconds) + Wallet(p), body);
            }
            else y += row * 0.9f;
            y += row * (PcPlay.PcInput.On ? 0.3f : 1.3f);      // a PC has one more row of buttons
            Rect b = new Rect(r.x + r.width * 0.2f, y, r.width * 0.6f, row);
            if (Ranch.RanchHud.Button(b, "Continue", button)) Hide();
            b.y += row * 1.25f;
            if (Ranch.RanchHud.Button(b, "New game", button)) Show(Screen.ConfirmNew);
            b.y += row * 1.25f;
            if (Ranch.RanchHud.Button(b, "Profiles", button)) Show(Screen.Profiles);
            b.y += row * 1.25f;
            Rect third = new Rect(r.x + r.width * 0.08f, b.y, r.width * 0.27f, b.height);
            if (Ranch.RanchHud.Button(third, "Change look", button)) OpenCreator(false);
            third.x += r.width * 0.285f;
            if (Ranch.RanchHud.Button(third, "Change names", button)) BeginRename(p);
            third.x += r.width * 0.285f;
            if (Ranch.RanchHud.Button(third, "Watch story", button)) StartStory(null);
            Rect half = new Rect(b.x, b.y, b.width * 0.48f, b.height);
            if (PcPlay.PcInput.On)
            {
                b.y += row * 1.25f;
                half.y = b.y;
                half.x = b.x;
                if (Ranch.RanchHud.Button(half, "Settings", button)) PcPlay.PcSettings.Open();
                half.x = b.x + b.width * 0.52f;
                if (Ranch.RanchHud.Button(half, "Quit game", button)) PcPlay.PcSettings.Quit();
            }
            // Which download this is, small under the buttons (B1494).
            var was = GUI.color;
            GUI.color = new Color(1f, 1f, 1f, 0.7f);
            Ranch.RanchHud.Label(new Rect(r.x, b.y + row * 1.3f, r.width, row * 0.7f), Ranch.BuildInfo.Label, body);
            GUI.color = was;
        }

        void DrawProfiles(Rect r, SaveDirector d)
        {
            float row = RowHeight();
            float y = r.y + r.height * 0.03f;
            Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row * 1.2f), "Profiles", title);
            y += row * 1.4f;

            var all = Profiles.All;
            float listH = r.yMax - y - row * 1.6f;
            Rect view = new Rect(r.x, y, r.width, listH);
            Rect content = new Rect(0, 0, r.width, Mathf.Max(listH, all.Count * row * 1.2f));
            listScroll = Ranch.RanchHud.BeginScroll(view, listScroll, content);
            for (int i = 0; i < all.Count; i++)
            {
                var p = all[i];
                float ry = i * row * 1.2f;
                bool active = p == Profiles.Active;
                string label = p.playerName + "  ·  " + p.farmName + "\n" + (active ? "Playing now  ·  " : "") + PlayTime(p.playSeconds) + Wallet(p);
                Ranch.RanchHud.Label(new Rect(8f, ry, content.width * 0.42f, row * 1.1f), label, small);
                Rect pb = new Rect(content.width * 0.44f, ry + row * 0.05f, content.width * 0.18f, row);
                if (Ranch.RanchHud.Button(pb, active ? "Resume" : "Play", button))
                {
                    if (active) Hide();
                    else d.Play(p, "Welcome back to " + p.farmName + ".");
                }
                pb.x += content.width * 0.19f;
                if (Ranch.RanchHud.Button(pb, "Rename", button)) BeginRename(p);
                pb.x += content.width * 0.19f;
                pb.width = content.width * 0.17f;
                if (Ranch.RanchHud.Button(pb, "Delete", button)) { toDelete = p; Show(Screen.ConfirmDelete); }
            }
            Ranch.RanchHud.EndScroll();

            Rect b = new Rect(r.x + r.width * 0.05f, r.yMax - row * 1.2f, r.width * 0.43f, row);
            if (Ranch.RanchHud.Button(b, "New profile", button)) d.Play(Profiles.Create("Rider", Profiles.DefaultFarm), null, true);   // the creator asks the names
            b.x = r.x + r.width * 0.52f;
            if (Ranch.RanchHud.Button(b, "Back", button)) Show(Screen.Title);
        }

        void DrawName(Rect r, SaveDirector d)
        {
            float row = RowHeight();
            float y = r.y + r.height * 0.04f;
            Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row * 1.3f), naming ? "Welcome to the ranch" : renaming != null ? "Change names" : "New profile", title);
            y += row * 1.5f;
            Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row * 0.8f), "Your name", body);
            y += row * 0.85f;
            Rect f = new Rect(r.x + r.width * 0.15f, y, r.width * 0.7f, row);
            nameField = Field(f, nameField, 1, "Your name");
            y += row * 1.3f;
            Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row * 0.8f), "Ranch name", body);
            y += row * 0.85f;
            f.y = y;
            farmField = Field(f, farmField, 2, "Ranch name");
            y += row * 1.5f;

            Rect b = new Rect(r.x + r.width * 0.2f, y, r.width * 0.6f, row);
            if (!naming) b = new Rect(r.x + r.width * 0.05f, y, r.width * 0.43f, row);
            if (Ranch.RanchHud.Button(b, naming ? "Start playing" : renaming != null ? "Save names" : "Create and play", button))
            {
                string who = Profiles.Clean(nameField, renaming != null ? renaming.playerName : "Rider");
                string farm = Profiles.Clean(farmField, renaming != null ? renaming.farmName : Profiles.DefaultFarm);
                if (renaming != null)
                {
                    Profiles.Rename(renaming, who, farm);
                    renaming = null;
                    Say("Saved: " + who + " of " + farm + ".");
                    Show(renameFrom);
                }
                else if (naming)
                {
                    Profiles.Rename(Profiles.Active, who, farm);
                    StartStory("Welcome to " + farm + ".");
                }
                else
                {
                    var p = Profiles.Create(who, farm);
                    d.Play(p, "Welcome to " + farm + ".", true);
                }
            }
            if (!naming)
            {
                b.x = r.x + r.width * 0.52f;
                if (Ranch.RanchHud.Button(b, "Back", button)) { Show(renaming != null ? renameFrom : Screen.Profiles); renaming = null; }
            }
        }

        void DrawConfirmNew(Rect r, SaveDirector d)
        {
            var p = Profiles.Active;
            float row = RowHeight();
            float y = r.y + r.height * 0.1f;
            Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row * 1.3f), "Start over?", title);
            y += row * 1.5f;
            Ranch.RanchHud.Label(new Rect(r.x + r.width * 0.05f, y, r.width * 0.9f, row * 2.6f),
                "A new game on " + p.farmName + " starts from the beginning. Your horses' care, the troughs, the wild horses you brought home and where you are will all go back to the start. Your name and farm stay.", body);
            y += row * 3f;
            Rect b = new Rect(r.x + r.width * 0.05f, y, r.width * 0.43f, row);
            if (Ranch.RanchHud.Button(b, "Start over", button)) d.StartOver();
            b.x = r.x + r.width * 0.52f;
            if (Ranch.RanchHud.Button(b, "Keep playing", button)) Show(Screen.Title);
        }

        void DrawConfirmDelete(Rect r, SaveDirector d)
        {
            float row = RowHeight();
            float y = r.y + r.height * 0.1f;
            if (toDelete == null) { Show(Screen.Profiles); return; }
            Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row * 1.3f), "Delete profile?", title);
            y += row * 1.5f;
            Ranch.RanchHud.Label(new Rect(r.x + r.width * 0.05f, y, r.width * 0.9f, row * 2f),
                toDelete.playerName + " and " + toDelete.farmName + " will be removed from this device. This can't be undone.", body);
            y += row * 2.4f;
            Rect b = new Rect(r.x + r.width * 0.05f, y, r.width * 0.43f, row);
            if (Ranch.RanchHud.Button(b, "Delete", button))
            {
                bool wasActive = toDelete == Profiles.Active;
                Profiles.Delete(toDelete);
                toDelete = null;
                if (wasActive) d.Play(Profiles.Active, null);   // the ranch reloads with another profile
                else Show(Screen.Profiles);
            }
            b.x = r.x + r.width * 0.52f;
            if (Ranch.RanchHud.Button(b, "Cancel", button)) { toDelete = null; Show(Screen.Profiles); }
        }

        bool crashSeen;

        /// <summary>B233: after a session that ended without a pause or quit, the step it was in, shown at the
        /// bottom of every screen (the creator too, since a crash before the names were saved reopens it,
        /// not the title) until tapped.</summary>
        void DrawCrashLine(Rect safe)
        {
            if (crashSeen || Breadcrumb.LastCrash == null) return;
            string text = "Last time the game closed during: " + Breadcrumb.LastCrash + "   (tap to hide)";
            float w = safe.width * 0.92f, pad = 10f;
            float h = Mathf.Min(safe.height * 0.16f, small.CalcHeight(new GUIContent(text), w - pad * 2f) + pad);
            var r = new Rect(safe.x + safe.width * 0.04f, safe.yMax - safe.height * 0.02f - h, w, h);
            // The box and its words move together off the game's buttons (HudSpace), and the tap is read where they
            // ended up. A see-through button here counted as something the words must keep off, so they moved up and
            // left an empty dark box behind (B1750).
            var was = GUI.color;
            GUI.color = new Color(0f, 0f, 0f, 0.75f);
            Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
            GUI.color = new Color(1f, 0.85f, 0.4f);
            Ranch.RanchHud.Label(new Rect(r.x + pad, r.y, r.width - pad * 2f, r.height), text, small);
            GUI.color = was;
            var e = Event.current;
            if (e.type != EventType.MouseDown || Ranch.RanchHud.Covered) return;
            var at = HorseChapter.UiLook.HudSpace.Box(r);
            if (!at.Contains(e.mousePosition) || HorseChapter.UiLook.HudSpace.Hidden(at)) return;
            crashSeen = true;
            e.Use();
        }

        void DrawNotice(Rect safe)
        {
            if (Time.unscaledTime >= noticeUntil || notice.Length == 0) return;
            var nr = new Rect(safe.x, safe.y + safe.height * 0.16f, safe.width, safe.height * 0.1f);
            GUI.color = new Color(0f, 0f, 0f, 0.6f);
            Ranch.RanchHud.Label(new Rect(nr.x + 2f, nr.y + 2f, nr.width, nr.height), notice, body);
            GUI.color = Color.white;
            Ranch.RanchHud.Label(nr, notice, body);
        }

        // ------------------------------------------------------------------ typing

        TouchScreenKeyboard keyboard;
        int typing;                 // which field the on-screen keyboard is filling: 1 name, 2 farm

        /// <summary>A name box. On a phone or tablet a tap opens the system keyboard directly (IMGUI's own text
        /// editing is not used there); elsewhere it is an ordinary text field.</summary>
        TouchScreenKeyboard.Status keyStatus;

        // B233: on iPad the game closed while names were typed. The keyboard is never closed and reopened in
        // the same frame: tapping another box while it is up retargets the open keyboard instead, and a new
        // one opens only once the old one is gone. Each step leaves a crash marker.
        string Field(Rect r, string value, int id, string hint)
        {
            if (!TouchScreenKeyboard.isSupported) return GUI.TextField(r, value, 24, field);
            if (keyboard != null && typing == id)
            {
                var st = keyboard.status;
                if (st != keyStatus) { keyStatus = st; Breadcrumb.Mark("name keyboard " + st); }
                if (st == TouchScreenKeyboard.Status.Visible || st == TouchScreenKeyboard.Status.Done)
                    value = Trim24(keyboard.text);
                if (st != TouchScreenKeyboard.Status.Visible) { keyboard = null; typing = 0; }
            }
            string shown = value.Length > 0 ? value : hint;
            if (Ranch.RanchHud.Button(r, shown + (typing == id ? "|" : ""), field))
            {
                if (keyboard != null && keyboard.status == TouchScreenKeyboard.Status.Visible)
                {
                    if (typing != id)
                    {
                        Breadcrumb.Mark("name keyboard switch to box " + id);
                        keyboard.text = value;
                        typing = id;
                        keyStatus = TouchScreenKeyboard.Status.Visible;
                    }
                }
                else
                {
                    Breadcrumb.Mark("name keyboard open box " + id);
                    keyboard = TouchScreenKeyboard.Open(value, TouchScreenKeyboardType.Default, false, false, false, false, hint, 24);
                    typing = keyboard != null ? id : 0;
                    keyStatus = TouchScreenKeyboard.Status.Visible;
                }
            }
            return value;
        }

        static string Trim24(string s)
        {
            s = s ?? "";
            return s.Length > 24 ? s.Substring(0, 24) : s;
        }

        void CloseKeyboard()
        {
            if (keyboard != null && keyboard.status == TouchScreenKeyboard.Status.Visible) keyboard.active = false;
            keyboard = null;
            typing = 0;
        }

        // ------------------------------------------------------------------ layout

        static float RowHeight() => Mathf.Max(36f, Ranch.RanchHud.ButtonBase * 0.085f);

        /// <summary>The part of the screen clear of the notch and home bar, in GUI coordinates.</summary>
        static Rect SafeRect()
        {
            Rect s = GameScreen.safeArea;
            return new Rect(s.x, GameScreen.height - s.yMax, s.width, s.height);
        }

        static Rect Center(Rect area, float wFrac, float hFrac)
        {
            float w = area.width * Mathf.Clamp01(wFrac), h = area.height * Mathf.Clamp01(hFrac);
            return new Rect(area.x + (area.width - w) * 0.5f, area.y + (area.height - h) * 0.5f, w, h);
        }

        /// <summary>Top left, the same height as the look button on the right.</summary>
        static Rect MenuButtonRect(Rect safe)
        {
            float h = Mathf.Max(30f, Ranch.RanchHud.ButtonBase * 0.075f);
            return new Rect(safe.x + h * 0.5f, Mathf.Max(safe.y, h * 0.5f), h * 2.4f, h);
        }

        static string Wallet(ProfileInfo p) => p.coins > 0 || p.xp > 0 ? "  ·  " + p.coins + " coins  ·  " + p.xp + " XP" : "";

        static string PlayTime(float seconds)
        {
            int min = Mathf.FloorToInt(seconds / 60f);
            if (min < 1) return "just started";
            if (min < 60) return min + " min";
            return (min / 60) + " h " + (min % 60) + " min";
        }
    }
}
