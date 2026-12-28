using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;
using UnityEngine;

namespace Saves
{
    /// <summary>
    /// The cloud while the game runs (B1703): who is signed in, what the last look found, and when to look and send.
    /// Off until the player opens it from Profiles; from then on the device signs back in by itself. It looks when the
    /// game opens and when it comes back from the background, sends while playing every few minutes and when the app is
    /// put away, and never holds up the game: with no internet everything goes on from the saves on the device.
    /// One piece of work runs at a time.
    /// </summary>
    public class Cloud : MonoBehaviour
    {
        public static Cloud Instance { get; private set; }

        const string OnKey = "cloud_on", AccountKey = "cloud_account";

        /// <summary>The account this device is signed in to, also before it has reached the internet; "" when none.</summary>
        public static string Account => stillAccount != null ? stillAccount : PlayerPrefs.GetInt(OnKey, 0) == 1 ? PlayerPrefs.GetString(AccountKey, "") : "";
        public static bool On => Account.Length > 0;

        /// <summary>What is being done, for the cloud page; null when nothing is.</summary>
        public string Doing { get; private set; }
        public bool Busy => Doing != null;
        /// <summary>Why the last piece of work did not finish; "" when it did.</summary>
        public string Problem { get; private set; } = "";
        public List<CloudEntry> Entries { get; private set; } = new List<CloudEntry>();
        /// <summary>The first look since the game opened is over, whether or not it reached the cloud.</summary>
        public bool Looked { get; private set; }
        /// <summary>The code another device has to accept, while this one waits.</summary>
        public string Code { get; private set; }

        UnityCloudBox box;
        CloudSync sync;
        CancellationTokenSource waiting;
        float sendAt, awaySince = -1f;

        static string stillAccount;

        /// <summary>Editor HUD stills: stands in for a cloud with these profiles, signed in to this account ("" = signed
        /// out), or off again. Unity is not contacted.</summary>
        public void ForStill(bool on, string account, List<CloudEntry> entries, string code)
        {
            Instance = on ? this : null;
            stillAccount = on ? account : null;
            Entries = entries ?? new List<CloudEntry>();
            Code = code;
            Doing = code != null ? "Waiting for the other device" : null;
            Looked = true;
        }

        void Awake()
        {
            Instance = this;
            box = new UnityCloudBox();
            sync = new CloudSync(box, Device);
        }

        void Start()
        {
            if (On) Refresh();
            else Looked = true;
        }

        /// <summary>The kind of device, as another device's list shows it.</summary>
        public static string Device
        {
            get
            {
                if (PcPlay.PcInput.On) return "PC";
                if (Application.platform == RuntimePlatform.IPhonePlayer) return DeviceFit.ScreenBudget.IsTablet ? "iPad" : "iPhone";
                return DeviceFit.ScreenBudget.IsTablet ? "Android tablet" : "Android phone";
            }
        }

        // ------------------------------------------------------------------ one thing at a time

        async void Run(string doing, Func<Task> work, Action after = null)
        {
            if (Busy) return;
            Doing = doing;
            Problem = "";
            bool done = false;
            try { await work(); done = true; }
            catch (OperationCanceledException) { }
            catch (Exception e)
            {
                Problem = Words(e);
                Debug.LogWarning("Cloud: " + doing + " did not finish: " + e.GetType().Name + ": " + e.Message);
                if (UnityCloudBox.SessionLost(e)) Forget();
            }
            Doing = null;
            Code = null;
            Looked = true;
            sendAt = Time.unscaledTime + 60f;
            if (done && this != null) after?.Invoke();
        }

        static string Words(Exception e)
        {
            if (UnityCloudBox.SessionLost(e)) return "This device is signed out of the cloud. Sign in again to go on.";
            if (UnityCloudBox.Offline(e)) return "No internet right now. Your game is saved on this device.";
            if (e is CloudConflict) return "Another device saved this profile too. Choose which one to keep.";
            return "The cloud didn't answer as it should. Your game is saved on this device. Please try again later.";
        }

        async Task Reach()
        {
            if (!await box.Resume()) { Forget(); throw new OperationCanceledException(); }
            Remember();
        }

        void Remember()
        {
            PlayerPrefs.SetInt(OnKey, 1);
            PlayerPrefs.SetString(AccountKey, box.Account);
            PlayerPrefs.Save();
        }

        void Forget()
        {
            PlayerPrefs.DeleteKey(OnKey);
            PlayerPrefs.DeleteKey(AccountKey);
            PlayerPrefs.Save();
            AccountName = "";
            Entries.Clear();
        }

        /// <summary>Looks, then sends what is newer here and fetches what is newer there. A newer save of the profile
        /// being played is left for the menu to load, since that needs the ranch loaded again.</summary>
        async Task Match()
        {
            Entries = await sync.Look();
            bool moved = false;
            foreach (var e in Entries)
            {
                if (e.state == CloudState.DeviceNewer)
                {
                    try { await sync.Send(e.local); }
                    catch (CloudConflict) { }               // written between the look and now; the next look shows it
                    moved = true;
                }
                else if (e.state == CloudState.CloudNewer && e.local != Profiles.Active) { await sync.Get(e.id); moved = true; }
            }
            if (moved) Entries = await sync.Look();
        }

        /// <summary>A look after something was done; that thing stays done when the look fails.</summary>
        async Task LookAgain()
        {
            try { Entries = await sync.Look(); }
            catch (Exception e) { Debug.LogWarning("Cloud: could not look again: " + e.Message); }
        }

        // ------------------------------------------------------------------ when

        void Update()
        {
            if (!On || Busy || Time.unscaledTime < sendAt) return;
            sendAt = Time.unscaledTime + 10f;
            var p = Profiles.Active;
            if (p == null || Profiles.Frozen || !p.named || p.cloudOwner != Account) return;
            // Playing on goes up every three minutes; a new name or a new game soon after it happened.
            if (!p.cloudChanged && p.playSeconds - p.cloudPlay < 180f) return;
            if (StateOf(p) == CloudState.BothChanged || StateOf(p) == CloudState.CloudNewer) return;    // waiting for the player's choice
            SendActive();
        }

        void SendActive()
        {
            Run("Saving to the cloud", async () =>
            {
                await Reach();
                try { await sync.Send(Profiles.Active); }
                finally { await LookAgain(); }
            });
        }

        void OnApplicationPause(bool paused)
        {
            if (!On) return;
            if (paused)
            {
                awaySince = Time.realtimeSinceStartup;
                var p = Profiles.Active;
                // SaveDirector wrote to disk just before or writes right after; what is sent is read from memory.
                if (!Busy && p != null && p.named && !Profiles.Frozen && p.cloudOwner == Account && p.AheadOfCloud) SendActive();
            }
            else if (awaySince >= 0f && Time.realtimeSinceStartup - awaySince > 20f) Refresh();
        }

        public CloudState StateOf(ProfileInfo p)
        {
            var e = EntryOf(p);
            return e != null ? e.state : p.InCloud && p.cloudOwner == Account ? CloudState.Same : CloudState.DeviceOnly;
        }

        public CloudEntry EntryOf(ProfileInfo p) => p == null ? null : Entries.Find(e => e.id == p.id);

        // ------------------------------------------------------------------ what the pages ask for

        public void Refresh(Action after = null) => Run("Checking the cloud", async () => { await Reach(); await Match(); }, after);

        /// <summary>Signs in, then looks up the account's name; nameless says that it has none yet.</summary>
        public void SignIn(Action<bool> after)
        {
            bool nameless = false;
            waiting = new CancellationTokenSource();
            var stop = waiting.Token;
            Run("Waiting for you to sign in", async () =>
            {
                await box.SignIn(stop);
                Remember();
                await Match();
                AccountName = "";
                try { AccountName = await box.Name(); nameless = AccountName.Length == 0; }
                catch (Exception e) { Debug.LogWarning("Cloud: no account name: " + e.Message); }
            }, () => after?.Invoke(nameless));
        }

        /// <summary>Joins an account by a code that a signed-in device accepts.</summary>
        public void Join(Action after)
        {
            waiting = new CancellationTokenSource();
            var stop = waiting.Token;
            Run("Waiting for the other device", async () =>
            {
                // Unity's codes last two minutes, which is short for finding the page on the other device, so a new
                // one takes its place, up to ten minutes in all.
                for (int left = 4; ; left--)
                {
                    Code = await box.AskCode(Device);
                    try { await box.WaitForCode(stop); break; }
                    catch (Exception) when (stop.IsCancellationRequested) { throw new OperationCanceledException(); }
                    catch (Exception e) when (left > 0 && !UnityCloudBox.Offline(e)) { }
                }
                Remember();
                await Match();
            }, after);
        }

        public void StopWaiting() { waiting?.Cancel(); }

        public void AskWhoseCode(string code, Action<string> then)
        {
            string who = null;
            Run("Checking the code", async () => { await Reach(); who = await box.WhoseCode(code); }, () => then(string.IsNullOrEmpty(who) ? "another device" : who));
        }

        public void AcceptCode(string code, Action after) => Run("Letting the device in", async () => { await Reach(); await box.AcceptCode(code); }, after);

        /// <summary>Import (B1799): puts these profiles of this device in the cloud.</summary>
        public void Import(List<ProfileInfo> these, Action after) => Run("Importing to the cloud", async () =>
        {
            await Reach();
            try { foreach (var p in these) await sync.Send(p); }
            finally { await LookAgain(); }
        }, after);

        /// <summary>Puts a cloud profile, or its newer save, on this device (B1800).</summary>
        public void Get(string id, Action<ProfileInfo> then)
        {
            ProfileInfo p = null;
            Run("Getting your profile", async () =>
            {
                await Reach();
                p = await sync.Get(id);
                await LookAgain();
                if (p == null) throw new InvalidOperationException("the cloud save is gone or not readable");
            }, () => then(p));
        }

        /// <summary>This device's save replaces the cloud's.</summary>
        public void KeepDevice(CloudEntry e, Action after) => Run("Saving to the cloud", async () =>
        {
            await Reach();
            try { await sync.Send(e.local, e.mark); }
            finally { await LookAgain(); }
        }, after);

        /// <summary>Both stay: this device's save as a profile of its own, and the cloud's in its place.</summary>
        public void KeepBoth(CloudEntry e, Action<ProfileInfo> then)
        {
            ProfileInfo p = null;
            Run("Keeping both", async () =>
            {
                await Reach();
                var copy = Profiles.Copy(e.local);
                if (copy == null) throw new InvalidOperationException("no room for a second copy");
                p = await sync.Get(e.id);
                if (p == null)
                {
                    Profiles.Delete(copy);
                    throw new InvalidOperationException("the cloud save is gone or not readable");
                }
                try { await sync.Send(copy); }
                catch (Exception e2) { Debug.LogWarning("Cloud: the second copy goes up later: " + e2.Message); }
                await LookAgain();
            }, () => then(p));
        }

        /// <summary>Off this device, after making sure that the cloud has its latest save.</summary>
        public void MakeSureSaved(ProfileInfo p, Action after) => Run("Saving to the cloud", async () =>
        {
            await Reach();
            Entries = await sync.Look();
            var e = EntryOf(p);
            if (e == null || e.state == CloudState.DeviceOnly || e.state == CloudState.BothChanged) throw new CloudConflict(null);
            if (e.state == CloudState.DeviceNewer) await sync.Send(p);
        }, after);

        public void RemoveFromCloud(string id, Action after) => Run("Deleting from the cloud", async () =>
        {
            await Reach();
            await sync.Remove(id);
            await LookAgain();
        }, after);

        /// <summary>The account's own name ("MapleRider#12345"), once the account page looked it up; "" for none.</summary>
        public string AccountName { get; private set; } = "";

        /// <summary>For the account page. Without an answer the page still opens, just without the name.</summary>
        public void LookUpName() => Run("Opening your account", async () =>
        {
            AccountName = "";
            try { await Reach(); AccountName = await box.Name(); }
            catch (Exception e) when (!(e is OperationCanceledException) && !UnityCloudBox.SessionLost(e))
            { Debug.LogWarning("Cloud: no account name: " + e.Message); }
        });

        public void SetName(string name, Action after) => Run("Saving your name", async () =>
        {
            await Reach();
            AccountName = await box.Rename(name);
        }, after);

        /// <summary>Sends what is newer here first, when it can; the profiles stay on this device either way.</summary>
        public void SignOut(Action after) => Run("Signing out", async () =>
        {
            try { await Reach(); await Match(); }
            catch (Exception e) { Debug.LogWarning("Cloud: signed out without a last save: " + e.Message); }
            box.SignOut();
            Forget();
        }, after);

        public void DeleteAccount(Action after) => Run("Deleting your cloud account", async () =>
        {
            await Reach();
            string me = Account;
            await box.DeleteAccount();
            foreach (var p in Profiles.All) if (p.cloudOwner == me) p.cloudOwner = p.cloudLock = p.cloudPending = "";
            Profiles.KeepCards();
            Forget();
        }, after);
    }
}
