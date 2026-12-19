using System;
using System.Net.Http;
using System.Text;
using System.Threading.Tasks;

namespace Saves
{
    /// <summary>
    /// Groundwork for cloud saves through accounts-api (B7). Off until a server address and a signed-in
    /// session exist: nothing here runs in the game yet, and the game never waits on the network.
    /// Each local profile gets a cloud profile (POST /v1/profiles); its values go up as the save payload with
    /// the last agreed revision (PUT /v1/profiles/{id}). When another device saved first (409), the copy with
    /// more play time wins: ours is sent again on top of theirs, or theirs replaces ours on this device.
    /// </summary>
    public class CloudSaves
    {
        public enum Outcome { Off, Uploaded, Downloaded, Failed }

        public string BaseUrl { get; }
        string token;
        readonly HttpClient http;

        public CloudSaves(string baseUrl, HttpClient client = null)
        {
            BaseUrl = (baseUrl ?? "").TrimEnd('/');
            http = client ?? new HttpClient { Timeout = TimeSpan.FromSeconds(15) };
        }

        public bool SignedIn => !string.IsNullOrEmpty(token);
        public void UseSession(string sessionToken) { token = sessionToken; }

        // ------------------------------------------------------------------ sign in

        /// <summary>Email and password. Returns the MFA token when the account needs a code next, else null.</summary>
        public async Task<string> SignIn(string email, string password)
        {
            var r = await Send(HttpMethod.Post, "/v1/auth/login", "{\"email\":" + Q(email) + ",\"password\":" + Q(password) + "}", false);
            var login = CloudJson.Read<LoginReply>(r.body);
            if (login == null || r.status != 200) throw new CloudError(r.status, r.body);
            if (login.mfa_required) return login.mfa_token;
            token = login.token;
            return null;
        }

        public async Task SignInCode(string mfaToken, string code)
        {
            var r = await Send(HttpMethod.Post, "/v1/auth/mfa/verify", "{\"mfa_token\":" + Q(mfaToken) + ",\"code\":" + Q(code) + "}", false);
            var login = CloudJson.Read<LoginReply>(r.body);
            if (login == null || r.status != 200 || string.IsNullOrEmpty(login.token)) throw new CloudError(r.status, r.body);
            token = login.token;
        }

        /// <summary>Development servers only (ALLOW_DEV_AUTH=1).</summary>
        public async Task SignInDev(string label)
        {
            var r = await Send(HttpMethod.Post, "/v1/auth/dev", "{\"device_label\":" + Q(label) + "}", false);
            var login = CloudJson.Read<LoginReply>(r.body);
            if (login == null || r.status != 200 || string.IsNullOrEmpty(login.token)) throw new CloudError(r.status, r.body);
            token = login.token;
        }

        // ------------------------------------------------------------------ sync

        /// <summary>Brings one profile and its values in line with the cloud.</summary>
        /// <param name="info">The local profile; its cloudId and cloudRevision are updated.</param>
        /// <param name="data">Its current values.</param>
        /// <param name="replaceLocal">Called with the cloud's values and play time when the cloud copy wins.</param>
        public async Task<Outcome> Sync(ProfileInfo info, ProfileData data, Action<ProfileData, float> replaceLocal)
        {
            if (!SignedIn || string.IsNullOrEmpty(BaseUrl)) return Outcome.Off;
            if (string.IsNullOrEmpty(info.cloudId))
            {
                var c = await Send(HttpMethod.Post, "/v1/profiles",
                    "{\"name\":" + Q(info.playerName) + ",\"farm_name\":" + Q(info.farmName) + "}", true);
                var made = CloudJson.Read<Bundle>(c.body);
                if (c.status != 201 || made == null || string.IsNullOrEmpty(made.id)) throw new CloudError(c.status, c.body);
                info.cloudId = made.id;
                info.cloudRevision = made.revision;
            }

            for (int attempt = 0; attempt < 2; attempt++)
            {
                string body = "{\"base_revision\":" + info.cloudRevision +
                              ",\"name\":" + Q(info.playerName) + ",\"farm_name\":" + Q(info.farmName) +
                              ",\"play_seconds\":" + (long)info.playSeconds +
                              ",\"payload\":" + CloudJson.Write(data) + "}";
                var r = await Send(HttpMethod.Put, "/v1/profiles/" + Uri.EscapeDataString(info.cloudId), body, true);
                if (r.status == 200)
                {
                    var saved = CloudJson.Read<Bundle>(r.body);
                    if (saved != null) info.cloudRevision = saved.revision;
                    return Outcome.Uploaded;
                }
                if (r.status != 409) throw new CloudError(r.status, r.body);

                var conflict = CloudJson.Read<Conflict>(r.body);
                var theirs = conflict != null ? conflict.current : null;
                if (theirs == null) throw new CloudError(r.status, r.body);
                if (theirs.play_seconds > info.playSeconds + 1f)
                {
                    info.cloudRevision = theirs.revision;
                    replaceLocal?.Invoke(theirs.payload ?? new ProfileData(), theirs.play_seconds);
                    return Outcome.Downloaded;
                }
                info.cloudRevision = theirs.revision;       // ours has more play: send it again on top
            }
            return Outcome.Failed;
        }

        // ------------------------------------------------------------------ plumbing

        async Task<(int status, string body)> Send(HttpMethod method, string path, string json, bool auth)
        {
            using (var req = new HttpRequestMessage(method, BaseUrl + path))
            {
                if (json != null) req.Content = new StringContent(json, Encoding.UTF8, "application/json");
                if (auth) req.Headers.TryAddWithoutValidation("Authorization", "Bearer " + token);
                using (var res = await http.SendAsync(req).ConfigureAwait(false))
                {
                    string text = res.Content != null ? await res.Content.ReadAsStringAsync().ConfigureAwait(false) : "";
                    return ((int)res.StatusCode, text);
                }
            }
        }

        static string Q(string s)
        {
            var b = new StringBuilder("\"");
            foreach (char ch in s ?? "")
            {
                switch (ch)
                {
                    case '"': b.Append("\\\""); break;
                    case '\\': b.Append("\\\\"); break;
                    case '\n': b.Append("\\n"); break;
                    case '\r': b.Append("\\r"); break;
                    case '\t': b.Append("\\t"); break;
                    default:
                        if (ch < 0x20) b.Append("\\u").Append(((int)ch).ToString("x4"));
                        else b.Append(ch);
                        break;
                }
            }
            return b.Append('"').ToString();
        }

        [Serializable] public class LoginReply { public string token; public bool mfa_required; public string mfa_token; public string account_id; }
        [Serializable] public class Bundle { public string id; public long revision; public float play_seconds; public ProfileData payload; }
        [Serializable] public class Conflict { public string error; public Bundle current; }
    }

    public class CloudError : Exception
    {
        public int Status { get; }
        public CloudError(int status, string body) : base("accounts-api " + status + ": " + (body ?? "")) { Status = status; }
    }

    /// <summary>JSON for the cloud messages: Unity's JsonUtility in the game, System.Text.Json in the test harness.</summary>
    static class CloudJson
    {
#if CLOUD_HARNESS
        static readonly System.Text.Json.JsonSerializerOptions Opt = new System.Text.Json.JsonSerializerOptions { IncludeFields = true };
        public static T Read<T>(string s) where T : class { try { return System.Text.Json.JsonSerializer.Deserialize<T>(s, Opt); } catch { return null; } }
        public static string Write(object o) => System.Text.Json.JsonSerializer.Serialize(o, o.GetType(), Opt);
#else
        public static T Read<T>(string s) where T : class { try { return UnityEngine.JsonUtility.FromJson<T>(s); } catch { return null; } }
        public static string Write(object o) => UnityEngine.JsonUtility.ToJson(o);
#endif
    }
}
