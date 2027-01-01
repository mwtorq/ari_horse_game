using System;
using System.Collections.Generic;
using UnityEngine;

namespace Saves
{
    /// <summary>
    /// The menu's cloud pages (B1703): sign in or join by a code, import the profiles of this device (B1799), put cloud
    /// profiles on this device (B1800), and choose when two devices both played on.
    /// </summary>
    public partial class SaveMenu
    {
        bool welcomed;                      // the first launch's question has been answered
        Screen cloudFrom = Screen.Profiles;
        Vector2 cloudScroll;
        string code = "", codeFrom;         // letting a device in: the code typed, and which device it is from
        string laterMark;                   // the cloud save the player said "Not now" to
        float waitUntil;
        bool fetching;                      // the active profile's newer save is on its way

        static Cloud Net => Saves.Cloud.Instance;
        static bool InMyCloud(ProfileInfo p) => p != null && Saves.Cloud.On && p.cloudOwner == Saves.Cloud.Account;
        static string CloudNote(ProfileInfo p) => InMyCloud(p) ? "  ·  in the cloud" : "";

        /// <summary>Editor HUD stills: one of the cloud pages, by name.</summary>
        public void ForCloudStill(string page, CloudEntry choice)
        {
            screen = (Screen)Enum.Parse(typeof(Screen), page);
            choosing = choice;
            if (screen == Screen.CloudNotice) { afterNotice = () => { }; askA = 7; askB = 8; askTurn = 1; }
        }

        void OpenCloud(Screen from)
        {
            cloudFrom = from;
            cloudScroll = Vector2.zero;
            Show(Screen.Cloud);
            if (Saves.Cloud.On && Net != null) Net.Refresh();
        }

        // ------------------------------------------------------------------ the newest save first

        /// <summary>Continue waits a moment for the first look at the cloud, so nobody plays on from an old save
        /// when a newer one is a second away. Without internet it goes on.</summary>
        void Continue()
        {
            if (Net == null || !Saves.Cloud.On || (Net.Looked && !Net.Busy && !Waits(Profiles.Active))) { Hide(); return; }
            waitUntil = Time.unscaledTime + 8f;
            Show(Screen.CloudWait);
        }

        static bool Waits(ProfileInfo p)
        {
            var s = Net.StateOf(p);
            return InMyCloud(p) && (s == CloudState.CloudNewer || s == CloudState.BothChanged);
        }

        void Update()
        {
            var d = SaveDirector.Instance;
            if (Net == null || d == null || d.Loading || d.Player == null || Profiles.Frozen) return;
            if (screen == Screen.CloudWait && !fetching && Time.unscaledTime > waitUntil) { Hide(); return; }
            if (screen != Screen.CloudWait && screen != Screen.Title && screen != Screen.Hidden) return;
            if (!Saves.Cloud.On || !Net.Looked || Net.Busy)
            {
                if (screen == Screen.CloudWait && !Saves.Cloud.On) Hide();
                return;
            }
            var p = Profiles.Active;
            var e = Net.EntryOf(p);
            if (e == null || !Waits(p) || e.mark == laterMark) { if (screen == Screen.CloudWait) Hide(); return; }
            if (e.state == CloudState.CloudNewer && screen != Screen.Hidden && Net.Problem.Length == 0)
            {
                bool title = screen == Screen.Title;
                fetching = true;
                Net.Get(p.id, got => { fetching = false; d.Reopen("Your newer save from " + From(e.card) + " is here.", title); });
                return;
            }
            fetching = false;
            if (screen == Screen.CloudWait && e.state == CloudState.CloudNewer) { Hide(); return; }      // it could not be fetched
            // Nothing to interrupt a ride for while the player is on the way somewhere: only when time runs as usual.
            if (screen == Screen.Hidden && (Time.timeScale <= 0f || Ranch.RanchHud.PageCovers || Ranch.RanchHud.StoryRunning)) return;
            Show(Screen.CloudChoice);
        }

        static string From(CloudCard c) => c == null || string.IsNullOrEmpty(c.device) ? "another device" : "your " + c.device;

        static string When(long utc) => DateTimeOffset.FromUnixTimeSeconds(utc).LocalDateTime.ToString("MMM d, h:mm tt", System.Globalization.CultureInfo.InvariantCulture);

        // ------------------------------------------------------------------ drawing

        void DrawCloudPages(Rect r, SaveDirector d)
        {
            if (Net == null) { Show(Screen.Title); return; }
            switch (screen)
            {
                case Screen.Welcome: DrawWelcome(r); break;
                case Screen.Cloud: DrawCloud(r, d); break;
                case Screen.CloudNotice: DrawNoticeFirst(r); break;
                case Screen.CloudCode: DrawCode(r); break;
                case Screen.CloudLetIn: DrawLetIn(r); break;
                case Screen.CloudAccount: DrawAccount(r); break;
                case Screen.CloudName: DrawAccountName(r); break;
                case Screen.CloudErase: DrawErase(r); break;
                case Screen.CloudChoice: DrawChoice(r, d); break;
                case Screen.CloudWait: Say(r, "One moment", (Net.Doing ?? "Checking the cloud") + "…"); break;
            }
        }

        /// <summary>A page's title and text; returns where its buttons can start.</summary>
        float Say(Rect r, string head, string text)
        {
            float row = RowHeight();
            float y = r.y + r.height * 0.05f;
            Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row * 1.3f), head, title);
            y += row * 1.5f;
            if (string.IsNullOrEmpty(text)) return y;
            float w = r.width * 0.9f, h = body.CalcHeight(new GUIContent(text), w);
            Ranch.RanchHud.Label(new Rect(r.x + r.width * 0.05f, y, w, h), text, body);
            return y + h + row * 0.5f;
        }

        /// <summary>One wide button; moves y down past it.</summary>
        bool Wide(Rect r, ref float y, string words)
        {
            float row = RowHeight();
            var b = new Rect(r.x + r.width * 0.15f, y, r.width * 0.7f, row);
            y += row * 1.25f;
            return Ranch.RanchHud.Button(b, words, button);
        }

        /// <summary>The n-th of a page's many buttons: two to a row on a screen held sideways, where one below the
        /// other would run off it, and wide ones upright.</summary>
        bool Paired(Rect r, ref float y, ref int n, string words)
        {
            if (r.width < r.height) return Wide(r, ref y, words);
            float row = RowHeight();
            var b = new Rect(r.x + r.width * (n % 2 == 0 ? 0.05f : 0.52f), y, r.width * 0.43f, row);
            if (n++ % 2 == 1) y += row * 1.25f;
            return Ranch.RanchHud.Button(b, words, button);
        }

        void DrawWelcome(Rect r)
        {
            float y = Say(r, "A Horse Chapter", "Start a new story, or bring a profile you already have on another device.");
            if (Wide(r, ref y, "Start a new story")) { welcomed = true; OpenCreator(true); }
            if (Wide(r, ref y, "Get my profile from the cloud")) OpenCloud(Screen.Welcome);
        }

        void DrawCloud(Rect r, SaveDirector d)
        {
            float row = RowHeight();
            if (Net.Busy)
            {
                float by = Say(r, "Cloud", Net.Doing + "…" + (Saves.Cloud.On ? "" : "\nYour web browser shows Unity's sign-in page. Pick Google there, then come back to the game."));
                if (!Saves.Cloud.On && Wide(r, ref by, "Cancel")) Net.StopWaiting();
                return;
            }
            if (!Saves.Cloud.On)
            {
                float sy = Say(r, "Cloud", "Keep your profiles in the cloud and play them on your other devices. This is up to you: the game plays the same without it. Ask a grown-up to sign in."
                    + (Net.Problem.Length > 0 ? "\n\n" + Net.Problem : ""));
                if (Wide(r, ref sy, "Sign in with Google")) NoticeFirst(() => Net.SignIn(nameless => { if (nameless && screen == Screen.Cloud) { accountName = ""; nameThen = Screen.Cloud; Show(Screen.CloudName); } }));
                if (Wide(r, ref sy, "Use a code from my other device")) NoticeFirst(() => { Net.Join(() => Show(Screen.Cloud)); Show(Screen.CloudCode); });
                if (Wide(r, ref sy, "Privacy policy")) Application.OpenURL(UnityCloudBox.PolicyPage);
                if (Wide(r, ref sy, "Back")) Show(cloudFrom);
                return;
            }

            float y = Say(r, "Cloud", Net.Problem);
            var list = Net.Entries;
            var here = new List<ProfileInfo>();
            foreach (var e in list) if (e.state == CloudState.DeviceOnly) here.Add(e.local);
            float bottom = r.yMax - row * 2.45f;
            var view = new Rect(r.x, y, r.width, bottom - y - row * 0.2f);
            var content = new Rect(0f, 0f, r.width, Mathf.Max(view.height, list.Count * row * 1.2f));
            cloudScroll = Ranch.RanchHud.BeginScroll(view, cloudScroll, content);
            for (int i = 0; i < list.Count; i++)
            {
                var e = list[i];
                float ry = i * row * 1.2f;
                string who = e.local != null ? e.local.playerName + "  ·  " + e.local.farmName : e.card.playerName + "  ·  " + e.card.farmName;
                Ranch.RanchHud.Label(new Rect(8f, ry, content.width * 0.64f, row * 1.1f), who + "\n" + Where(e), small);
                var b = new Rect(content.width * 0.68f, ry + row * 0.05f, content.width * 0.3f, row);
                if (e.state == CloudState.DeviceOnly && Ranch.RanchHud.Button(b, "Import", button)) Net.Import(new List<ProfileInfo> { e.local }, null);
                if (e.state == CloudState.CloudOnly && Ranch.RanchHud.Button(b, "Play here", button)) PlayHere(e, d);
                if ((e.state == CloudState.BothChanged || e.state == CloudState.CloudNewer) && Ranch.RanchHud.Button(b, "Choose", button)) { choosing = e; Show(Screen.CloudChoice); }
            }
            Ranch.RanchHud.EndScroll();

            var left = new Rect(r.x + r.width * 0.05f, bottom, r.width * 0.43f, row);
            var right = new Rect(r.x + r.width * 0.52f, bottom, r.width * 0.43f, row);
            if (here.Count > 1 && Ranch.RanchHud.Button(left, "Import all " + here.Count, button)) Net.Import(here, () => Say("All your profiles are in the cloud."));
            if (Ranch.RanchHud.Button(right, "Add a device", button)) { code = ""; codeFrom = null; Show(Screen.CloudLetIn); }
            left.y = right.y = r.yMax - row * 1.2f;
            if (Ranch.RanchHud.Button(left, "Account", button)) { Show(Screen.CloudAccount); Net.LookUpName(); }
            if (Ranch.RanchHud.Button(right, "Back", button)) { choosing = null; Show(cloudFrom); }
        }

        static string Where(CloudEntry e)
        {
            switch (e.state)
            {
                case CloudState.DeviceOnly: return "On this device only";
                case CloudState.CloudOnly: return "In the cloud, saved on " + From(e.card) + ", " + When(e.card.lastPlayedUtc);
                case CloudState.Same: return "In the cloud and on this device";
                case CloudState.DeviceNewer: return "In the cloud, newest part not sent yet";
                case CloudState.CloudNewer: return "Newer in the cloud, from " + From(e.card);
                default: return "Played here and on " + From(e.card);
            }
        }

        void PlayHere(CloudEntry e, SaveDirector d)
        {
            Net.Get(e.id, p =>
            {
                // The empty place that a first launch made is not a profile anyone named.
                var blank = Profiles.Active != null && !Profiles.Active.named ? Profiles.Active : null;
                d.Play(p, "Welcome back to " + p.farmName + ".");
                if (blank != null) Profiles.Delete(blank);
            });
        }

        Action afterNotice;                 // what a grown-up agreed to go on with
        int askA, askB, askTurn;

        /// <summary>Before this device's first cloud step: what is kept, the privacy policies, and a question for a
        /// grown-up. It keeps small children from signing in by accident; it does not prove anyone's age.</summary>
        void NoticeFirst(Action go)
        {
            afterNotice = go;
            askA = UnityEngine.Random.Range(6, 10);
            askB = UnityEngine.Random.Range(6, 10);
            askTurn = UnityEngine.Random.Range(0, 3);
            Show(Screen.CloudNotice);
        }

        void DrawNoticeFirst(Rect r)
        {
            if (afterNotice == null) { Show(Screen.Cloud); return; }
            float row = RowHeight();
            float y = Say(r, "For a grown-up", "Cloud saving is for players 13 and older, or for a parent or guardian who signs in with their own account. A child must not make the sign-in. "
                + "Unity keeps the account, the names typed in the game, the saved games and the kind of device.");
            var half = new Rect(r.x + r.width * 0.05f, y, r.width * 0.43f, row);
            if (Ranch.RanchHud.Button(half, "Privacy policy", button)) Application.OpenURL(UnityCloudBox.PolicyPage);
            half.x = r.x + r.width * 0.52f;
            if (Ranch.RanchHud.Button(half, "Unity's policy", button)) Application.OpenURL(UnityCloudBox.UnityPolicyPage);
            y += row * 1.4f;
            Ranch.RanchHud.Label(new Rect(r.x, y, r.width, row), "To agree and go on: what is " + askA + " times " + askB + "?", body);
            y += row * 1.1f;
            for (int i = 0; i < 3; i++)
            {
                int answer = askA * askB + (i == askTurn ? 0 : (i - askTurn) * askA);
                var b = new Rect(r.x + r.width * (0.05f + i * 0.31f), y, r.width * 0.28f, row);
                if (!Ranch.RanchHud.Button(b, answer.ToString(), button)) continue;
                var go = afterNotice;
                afterNotice = null;
                Show(Screen.Cloud);
                if (i == askTurn) go(); else Say("Please ask a grown-up.");
                return;
            }
            y += row * 1.4f;
            if (Wide(r, ref y, "Back")) Show(Screen.Cloud);
        }

        void DrawCode(Rect r)
        {
            if (!Net.Busy) { Show(Screen.Cloud); return; }          // it ran out, or was accepted
            float y = Say(r, "Use a code", Net.Code == null ? "Asking for a code…"
                : "On a device that is already signed in, open Menu, Profiles, Cloud, Add a device, and type this code. Capital letters count. A new code comes every two minutes.");
            if (Net.Code != null)
            {
                Ranch.RanchHud.Label(new Rect(r.x, y, r.width, RowHeight() * 1.6f), Net.Code, title);
                y += RowHeight() * 1.9f;
            }
            if (Wide(r, ref y, "Cancel")) { Net.StopWaiting(); Show(Screen.Cloud); }
        }

        void DrawLetIn(Rect r)
        {
            float row = RowHeight();
            if (Net.Busy) { Say(r, "Add a device", Net.Doing + "…"); return; }
            if (codeFrom != null)
            {
                float cy = Say(r, "Add a device", "This code is from: " + codeFrom + ". It will be able to play, change and delete every profile in your cloud. Only say yes if it is yours."
                    + (Net.Problem.Length > 0 ? "\n\n" + Net.Problem : ""));
                if (Wide(r, ref cy, "Yes, let it in")) Net.AcceptCode(code.Trim(), () => { Say("The " + codeFrom + " is signed in."); Show(Screen.Cloud); });
                if (Wide(r, ref cy, "No")) Show(Screen.Cloud);
                return;
            }
            float y = Say(r, "Add a device", "On the other device, open Cloud and choose \"Use a code from my other device\". Then type the code it shows here. Capital letters count."
                + (Net.Problem.Length > 0 ? "\n\n" + Net.Problem : ""));
            code = Field(new Rect(r.x + r.width * 0.15f, y, r.width * 0.7f, row), code, 3, "Code", TouchScreenKeyboardType.EmailAddress);    // this keyboard does not start with a capital
            y += row * 1.4f;
            if (Wide(r, ref y, "Next") && code.Trim().Length > 0) { CloseKeyboard(); Net.AskWhoseCode(code.Trim(), who => codeFrom = who); }
            if (Wide(r, ref y, "Back")) Show(Screen.Cloud);
        }

        void DrawAccount(Rect r)
        {
            if (Net.Busy) { Say(r, "Cloud account", Net.Doing + "…"); return; }
            if (!Saves.Cloud.On) { Show(Screen.Cloud); return; }
            float y = Say(r, "Cloud account", (Net.AccountName.Length > 0 ? "Your name: " + Net.AccountName + "\n\n" : "") + "Signing out leaves your profiles both on this device and in the cloud." + (Net.Problem.Length > 0 ? "\n\n" + Net.Problem : ""));
            int n = 0;
            if (Paired(r, ref y, ref n, Net.AccountName.Length > 0 ? "Change my name" : "Set my name")) { accountName = Net.AccountName.Split('#')[0]; nameThen = Screen.CloudAccount; Show(Screen.CloudName); }
            if (Paired(r, ref y, ref n, "Sign out")) Net.SignOut(() => { Say("Signed out. Your profiles are still on this device."); Show(Screen.Cloud); });
            if (Paired(r, ref y, ref n, "Delete my cloud account")) Show(Screen.CloudErase);
            if (Paired(r, ref y, ref n, "Delete my Unity sign-in")) Application.OpenURL(UnityCloudBox.DeleteSignInPage);
            if (Paired(r, ref y, ref n, "Privacy policy")) Application.OpenURL(UnityCloudBox.PolicyPage);
            if (Paired(r, ref y, ref n, "Back")) Show(Screen.Cloud);
        }

        string accountName = "";            // what is being typed on the name page
        Screen nameThen = Screen.CloudAccount;  // where the name page goes on to: the Cloud page after a first sign-in

        /// <summary>An optional name for the whole account (B1839), asked once after signing in and changed on the
        /// account page. Unity shows it to the game's makers in its player list, so the page asks for a made-up one.</summary>
        void DrawAccountName(Rect r)
        {
            float row = RowHeight();
            if (Net.Busy) { Say(r, "Set my name", Net.Doing + "…"); return; }
            float y = Say(r, "Set my name", "This is up to you. Make up a name without spaces, and do not use your real name. Unity keeps it with your cloud account, where the makers of the game can see it, and puts a number after it."
                + (Net.Problem.Length > 0 ? "\n\n" + Net.Problem : ""));
            accountName = Field(new Rect(r.x + r.width * 0.15f, y, r.width * 0.7f, row), accountName, 4, "MapleRider").Replace(" ", "").Replace("#", "");
            y += row * 1.4f;
            if (Wide(r, ref y, "Save name") && accountName.Trim().Length > 0)
            {
                CloseKeyboard();
                Net.SetName(accountName.Trim(), () => { Say("Your name is " + Net.AccountName + "."); Show(nameThen); });
            }
            if (Wide(r, ref y, nameThen == Screen.Cloud ? "Not now" : "Back")) { CloseKeyboard(); Show(nameThen); }
        }

        void DrawErase(Rect r)
        {
            if (Net.Busy) { Say(r, "Delete cloud account?", Net.Doing + "…"); return; }
            if (!Saves.Cloud.On) { Show(Screen.Cloud); return; }
            float y = Say(r, "Delete cloud account?", "Every profile in the cloud will be deleted, and all your devices will be signed out. Profiles already on a device stay there. This can't be undone."
                + (Net.Problem.Length > 0 ? "\n\n" + Net.Problem : ""));
            if (Wide(r, ref y, "Delete it")) Net.DeleteAccount(() => { Say("Your cloud account is deleted."); Show(Screen.Cloud); });
            if (Wide(r, ref y, "Keep it")) Show(Screen.CloudAccount);
        }

        CloudEntry choosing;                // chosen from the cloud page's list; null means the active profile's

        void DrawChoice(Rect r, SaveDirector d)
        {
            if (Net.Busy) { Say(r, "Which save?", Net.Doing + "…"); return; }
            var e = Net.EntryOf(choosing != null ? choosing.local : Profiles.Active);
            var back = choosing != null ? Screen.Cloud : Screen.Hidden;
            if (e == null || e.local == null || e.card == null || (e.state != CloudState.BothChanged && e.state != CloudState.CloudNewer)) { Leave(back); return; }
            var p = e.local;
            bool newer = e.state == CloudState.CloudNewer;
            float y = Say(r, newer ? "A newer save" : "Which save?",
                p.playerName + "  ·  " + p.farmName + (newer ? " was played on another device." : " was played on two devices. Which one do you want to go on with?")
                + "\n\nThis device: played " + PlayTime(p.playSeconds) + Wallet(p) + ", " + When(p.lastPlayedUtc)
                + "\nThe cloud, from " + From(e.card) + ": played " + PlayTime(e.card.playSeconds) + "  ·  " + e.card.coins + " coins  ·  " + e.card.xp + " XP, " + When(e.card.lastPlayedUtc)
                + "\nThe latest is the one played the longest."
                + (Net.Problem.Length > 0 ? "\n\n" + Net.Problem : ""));
            // Use latest (B2095): the copy with more play time, by the user's rule, since the date moves whenever a
            // device opens the game. Even play time goes to the later date.
            bool cloudLatest = e.card.playSeconds > p.playSeconds + 1f
                || (Mathf.Abs(e.card.playSeconds - p.playSeconds) <= 1f && e.card.lastPlayedUtc > p.lastPlayedUtc);
            Action<ProfileInfo> load = got =>
            {
                choosing = null;
                if (got == Profiles.Active) d.Reopen("Your save from " + From(e.card) + " is here.", false);
                else Show(back);
            };
            Action useCloud = () => Net.Get(e.id, load);
            Action useDevice = () => Net.KeepDevice(e, () => { Say("Saved to the cloud."); Leave(back); });
            if (Wide(r, ref y, cloudLatest ? "Use latest: the cloud" : "Use latest: this device")) (cloudLatest ? useCloud : useDevice)();
            if (Wide(r, ref y, "Use the one in the cloud")) useCloud();
            if (Wide(r, ref y, "Use the one on this device")) useDevice();
            if (!newer && Wide(r, ref y, "Keep both")) Net.KeepBoth(e, load);
            if (Wide(r, ref y, "Not now")) { laterMark = e.mark; Leave(back); }
        }

        void Leave(Screen to)
        {
            choosing = null;
            if (to == Screen.Hidden) Hide(); else Show(to);
        }

        void DrawDeleteFromCloud(Rect r, SaveDirector d)
        {
            if (Net.Busy) { Say(r, "Delete profile?", Net.Doing + "…"); return; }
            var p = toDelete;
            float y = Say(r, "Delete profile?", p.playerName + " and " + p.farmName + " are in the cloud too. You can take them off this device only and get them back from the cloud, or delete them everywhere, which can't be undone."
                + (Net.Problem.Length > 0 ? "\n\n" + Net.Problem : ""));
            Action gone = () =>
            {
                bool wasActive = p == Profiles.Active;
                Profiles.Delete(p);
                toDelete = null;
                Net.Refresh();
                if (wasActive) d.Play(Profiles.Active, null);
                else Show(Screen.Profiles);
            };
            if (Wide(r, ref y, "Take off this device")) Net.MakeSureSaved(p, gone);
            if (Wide(r, ref y, "Delete everywhere")) Net.RemoveFromCloud(p.id, gone);
            if (Wide(r, ref y, "Cancel")) { toDelete = null; Show(Screen.Profiles); }
        }
    }
}
