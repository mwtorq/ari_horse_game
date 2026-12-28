using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;
using Unity.Services.Authentication;
using Unity.Services.Authentication.PlayerAccounts;
using Unity.Services.CloudSave;
using Unity.Services.CloudSave.Models;
using Unity.Services.Core;
using UnityEngine;

namespace Saves
{
    /// <summary>One value kept in the cloud, with the lock that changes each time it is written.</summary>
    public struct CloudValue { public string text, mark; }

    /// <summary>Someone else wrote the value since this device last read it.</summary>
    public class CloudConflict : Exception { public CloudConflict(Exception inner) : base("another device saved first", inner) { } }

    /// <summary>The account's storage, as CloudSync needs it: named texts, each with a lock.</summary>
    public interface ICloudBox
    {
        string Account { get; }
        /// <summary>Every key with its lock.</summary>
        Task<Dictionary<string, string>> Keys();
        Task<Dictionary<string, CloudValue>> Load(ICollection<string> keys);
        /// <summary>Writes all of them or none. A lock that no longer matches throws CloudConflict; a null lock
        /// always writes. Returns the new locks.</summary>
        Task<Dictionary<string, string>> Save(Dictionary<string, CloudValue> values);
        Task Delete(string key);
    }

    /// <summary>
    /// Unity Gaming Services behind the cloud profiles (B1703): Unity Player Accounts for the sign-in page (Google is a
    /// choice on it), Code-Link to join a device by a short code, and Cloud Save for the saves. The same code runs on
    /// iPhone, iPad, Android and Windows. Nothing here runs, and Unity is not contacted, until a player asks for
    /// the cloud.
    /// </summary>
    public class UnityCloudBox : ICloudBox
    {
        /// <summary>The Unity Cloud project and its Unity Player Accounts provider. Both are public names that every
        /// copy of the game carries, not secrets. CloudBuild puts them into the player at build time.</summary>
        public const string ProjectId = "1d239354-3c63-4e44-92e6-dd73e2befbf9";
        public const string ClientId = "f5157102-197d-4620-8f77-e3c4352ecd3a";
        /// <summary>The game's privacy policy. It says what the cloud keeps, so change it when that changes.</summary>
        public const string PolicyPage = "https://sites.google.com/view/a-horse-chapter-privacy-policy";
        public const string UnityPolicyPage = "https://unity.com/legal/privacy-policy";
        /// <summary>Unity's own page for deleting the sign-in account, which games that use it must offer.</summary>
        public const string DeleteSignInPage = "https://player-account.unity.com/delete-account";

        public string Account => Ready && AuthenticationService.Instance.IsSignedIn ? AuthenticationService.Instance.PlayerId ?? "" : "";
        public bool SignedIn => Ready && AuthenticationService.Instance.IsSignedIn;
        static bool Ready => UnityServices.State == ServicesInitializationState.Initialized;

        async Task Begin()
        {
            if (!Ready) await UnityServices.InitializeAsync();
        }

        /// <summary>Signs back in with what the device remembers. False when it remembers nothing.</summary>
        public async Task<bool> Resume()
        {
            await Begin();
            var auth = AuthenticationService.Instance;
            if (auth.IsSignedIn && !auth.IsExpired) return true;
            if (!auth.SessionTokenExists) return false;
            await auth.SignInAnonymouslyAsync(new SignInOptions { CreateAccount = false });     // the remembered player, never a new one
            return auth.IsSignedIn;
        }

        /// <summary>Opens the sign-in page and waits for the player to come back from it, or for stop.</summary>
        public async Task SignIn(CancellationToken stop)
        {
            await Begin();
            var page = PlayerAccountService.Instance;
            if (page == null) throw new InvalidOperationException("the sign-in settings are not in this build");
            if (page.IsSignedIn) page.SignOut();
            var back = new TaskCompletionSource<bool>();
            Action yes = () => back.TrySetResult(true);
            Action<RequestFailedException> no = e => back.TrySetException(e);
            page.SignedIn += yes;
            page.SignInFailed += no;
            // A PC game holds still behind another window; while its player is in the browser it has to listen.
            bool ran = Application.runInBackground;
            Application.runInBackground = true;
            try
            {
                using (stop.Register(() => back.TrySetCanceled()))
                {
                    var open = page.StartSignInAsync();
                    // On a PC this ends only when the browser has answered; on a phone, once the page is open.
                    if (await Task.WhenAny(open, back.Task) == open) await open;
                    await back.Task;
                }
                await AuthenticationService.Instance.SignInWithUnityAsync(page.AccessToken);
            }
            finally
            {
                Application.runInBackground = ran;
                page.SignedIn -= yes;
                page.SignInFailed -= no;
                page.SignOut();             // the game needs only its own session from here on
            }
        }

        /// <summary>A code for this device, to be typed on one that is signed in.</summary>
        public async Task<string> AskCode(string device)
        {
            await Begin();
            return (await AuthenticationService.Instance.GenerateSignInCodeAsync(device)).SignInCode;
        }

        /// <summary>Waits until the code was accepted on the other device. Throws when it runs out or stop is set.</summary>
        public Task WaitForCode(CancellationToken stop) => AuthenticationService.Instance.SignInWithCodeAsync(true, stop);

        /// <summary>Which kind of device a code came from.</summary>
        public async Task<string> WhoseCode(string code) => (await AuthenticationService.Instance.GetSignInCodeInfoAsync(code)).Identifier;

        public Task AcceptCode(string code) => AuthenticationService.Instance.ConfirmCodeAsync(code);

        /// <summary>The name the player chose for the account, with Unity's number after it; "" when none was chosen.
        /// It shows in the Unity dashboard's Player Management and nowhere in the game but the account page.</summary>
        public async Task<string> Name() => await AuthenticationService.Instance.GetPlayerNameAsync(false) ?? "";

        /// <summary>Sets that name and returns it with the number that Unity adds. No spaces, 50 characters at most.</summary>
        public Task<string> Rename(string name) => AuthenticationService.Instance.UpdatePlayerNameAsync(name);

        public void SignOut() { if (Ready) AuthenticationService.Instance.SignOut(true); }

        /// <summary>Deletes everything the account keeps in the cloud, then the account. The chosen name goes with the
        /// account; Unity doesn't say how soon in its player list, so it is written over first.</summary>
        public async Task DeleteAccount()
        {
            if ((await Name()).Length > 0) await Rename("deleted");
            await CloudSaveService.Instance.Data.Player.DeleteAllAsync();
            await AuthenticationService.Instance.DeleteAccountAsync();
        }

        // ------------------------------------------------------------------ storage

        public async Task<Dictionary<string, string>> Keys()
        {
            var all = new Dictionary<string, string>();
            foreach (var k in await CloudSaveService.Instance.Data.Player.ListAllKeysAsync()) all[k.Key] = k.WriteLock;
            return all;
        }

        public async Task<Dictionary<string, CloudValue>> Load(ICollection<string> keys)
        {
            var got = new Dictionary<string, CloudValue>();
            if (keys.Count == 0) return got;            // no keys would mean all of them
            foreach (var kv in await CloudSaveService.Instance.Data.Player.LoadAsync(new HashSet<string>(keys)))
                got[kv.Key] = new CloudValue { text = kv.Value.Value.GetAs<string>(), mark = kv.Value.WriteLock };
            return got;
        }

        public async Task<Dictionary<string, string>> Save(Dictionary<string, CloudValue> values)
        {
            var items = new Dictionary<string, SaveItem>();
            foreach (var kv in values) items[kv.Key] = new SaveItem(kv.Value.text, kv.Value.mark);
            try { return await CloudSaveService.Instance.Data.Player.SaveAsync(items); }
            catch (CloudSaveException e) when (e.Reason == CloudSaveExceptionReason.Conflict) { throw new CloudConflict(e); }
        }

        public async Task Delete(string key)
        {
            try { await CloudSaveService.Instance.Data.Player.DeleteAsync(key, new Unity.Services.CloudSave.Models.Data.Player.DeleteOptions()); }
            catch (CloudSaveException e) when (e.Reason == CloudSaveExceptionReason.NotFound) { }
        }

        // ------------------------------------------------------------------ words for what went wrong

        public static bool Offline(Exception e) =>
            Application.internetReachability == NetworkReachability.NotReachable
            || (e is CloudSaveException c && c.Reason == CloudSaveExceptionReason.NoInternetConnection)
            || (e is RequestFailedException r && (r.ErrorCode == CommonErrorCodes.TransportError || r.ErrorCode == CommonErrorCodes.Timeout));

        /// <summary>The device's session is over (the account was deleted or signed out elsewhere).</summary>
        public static bool SessionLost(Exception e) =>
            e is AuthenticationException a && (a.ErrorCode == AuthenticationErrorCodes.InvalidSessionToken
                || a.ErrorCode == AuthenticationErrorCodes.ClientNoActiveSession);
    }
}
