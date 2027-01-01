using System;
using System.Collections.Generic;
using System.IO;
using UnityEngine;

namespace Saves
{
    [Serializable]
    public class ProfileInfo
    {
        public string id;
        public string playerName = "Rider";
        public string farmName = Profiles.DefaultFarm;
        public long createdUtc, lastPlayedUtc;
        public float playSeconds;
        /// <summary>The first profile on a device that played before profiles existed: it picks up that
        /// older progress (kept in PlayerPrefs) the first time each value is read.</summary>
        public bool legacy;
        /// <summary>False until the player has named the rider and farm on the first screen.</summary>
        public bool named;
        /// <summary>Shown on the profile card: coins and experience as of the last save.</summary>
        public int coins, xp;

        // The cloud copy (B1703). cloudOwner is the cloud account this profile belongs to ("" = on this device only);
        // cloudLock is the write lock of the cloud save this device last had, so another device's save is noticed.
        public string cloudOwner = "", cloudLock = "";
        /// <summary>The mark of the upload under way: a cloud save with it is this device's own, even when the answer got lost.</summary>
        public string cloudPending = "";
        /// <summary>Play time in the save the cloud and this device last had in common.</summary>
        public float cloudPlay;
        /// <summary>Changed by something other than playing on: new names, a new game.</summary>
        public bool cloudChanged;
        /// <summary>Counts those changes, so one made while an upload is on its way is not taken as sent.</summary>
        [NonSerialized] public int changes;
        public void Changed() { cloudChanged = true; changes++; }

        public bool InCloud => !string.IsNullOrEmpty(cloudOwner);
        /// <summary>This device has progress that the cloud does not. It goes by play time, since loading the ranch
        /// alone already rewrites a few values.</summary>
        public bool AheadOfCloud => cloudChanged || playSeconds - cloudPlay > 5f;
    }

    [Serializable]
    public class ProfileIndex
    {
        public int version = 1;
        public string lastId = "";
        public List<ProfileInfo> profiles = new List<ProfileInfo>();
    }

    [Serializable] public class FloatEntry { public string k; public float v; }
    [Serializable] public class IntEntry { public string k; public int v; }

    [Serializable] public class TextEntry { public string k; public string v; }

    [Serializable]
    public class ProfileData
    {
        public int version = 1;
        /// <summary>A copy of the profile's card, so the profile can be rebuilt if the list is ever lost.</summary>
        public string playerName = "", farmName = "";
        public float playSeconds;
        public List<FloatEntry> floats = new List<FloatEntry>();
        public List<IntEntry> ints = new List<IntEntry>();
        public List<TextEntry> texts = new List<TextEntry>();
    }

    /// <summary>
    /// Player profiles and their saved games, kept on the device as small JSON files under
    /// persistentDataPath/profiles: index.json lists the profiles, and each profile's progress is in
    /// &lt;id&gt;.json. Values are written to memory at once and to disk by Flush, which the save director calls
    /// every few seconds when something changed, on pause and on quit.
    /// </summary>
    public static class Profiles
    {
        public const string DefaultFarm = "Emerald Pasture";

        static ProfileIndex index;
        static readonly Dictionary<string, float> floats = new Dictionary<string, float>();
        static readonly Dictionary<string, int> ints = new Dictionary<string, int>();
        static readonly Dictionary<string, string> texts = new Dictionary<string, string>();
        static bool dataDirty, indexDirty;

        public static ProfileInfo Active { get; private set; }
        public static IReadOnlyList<ProfileInfo> All => index.profiles;
        public static bool Dirty => dataDirty || indexDirty;
        /// <summary>True while the scene reloads: the old scene's objects must not write their stale values
        /// into the profile that is being opened or started over.</summary>
        public static bool Frozen { get; set; }

        static string Folder => Path.Combine(Application.persistentDataPath, "profiles");
        static string IndexPath => Path.Combine(Folder, "index.json");
        static string DataPath(string id) => Path.Combine(Folder, id + ".json");

        /// <summary>Reads the profile list and opens the last profile played. A first launch gets one unnamed
        /// profile so the game has somewhere to keep things while the player names it.</summary>
        public static void Load()
        {
            index = ReadJson<ProfileIndex>(IndexPath) ?? new ProfileIndex();
            if (index.profiles == null) index.profiles = new List<ProfileInfo>();
            index.profiles.RemoveAll(p => p == null || string.IsNullOrEmpty(p.id));
            Recover();
            if (index.profiles.Count == 0)
            {
                var first = NewInfo("Rider", DefaultFarm);
                first.legacy = true;
                index.profiles.Add(first);
                index.lastId = first.id;
                indexDirty = true;
            }
            var last = Find(index.lastId) ?? index.profiles[0];
            Open(last);
        }

        /// <summary>Profile files that the list does not name (the list was lost or damaged) come back as profiles.</summary>
        static void Recover()
        {
            try
            {
                if (!Directory.Exists(Folder)) return;
                foreach (var file in Directory.GetFiles(Folder, "*.json"))
                {
                    string id = Path.GetFileNameWithoutExtension(file);
                    if (id == "index" || Find(id) != null) continue;
                    var data = ReadJson<ProfileData>(file);
                    if (data == null) continue;
                    index.profiles.Add(new ProfileInfo
                    {
                        id = id,
                        playerName = Clean(data.playerName, "Rider"),
                        farmName = Clean(data.farmName, DefaultFarm),
                        playSeconds = data.playSeconds,
                        createdUtc = Now(),
                        lastPlayedUtc = Now(),
                        named = true,
                    });
                    indexDirty = true;
                    Debug.Log("Save: recovered profile " + id);
                }
            }
            catch (Exception e) { Debug.LogWarning("Save: profile recovery skipped: " + e.Message); }
        }

        public static ProfileInfo Find(string id) => index.profiles.Find(p => p.id == id);

        public static ProfileInfo Create(string playerName, string farmName)
        {
            var p = NewInfo(playerName, farmName);
            p.named = true;
            p.cloudOwner = Cloud.Account;           // signed in: a new profile starts in the cloud (B1801)
            if (p.InCloud) p.Changed();
            index.profiles.Add(p);
            indexDirty = true;
            WriteJson(DataPath(p.id), new ProfileData { playerName = p.playerName, farmName = p.farmName });
            Flush();
            return p;
        }

        public static void Rename(ProfileInfo p, string playerName, string farmName)
        {
            p.playerName = Clean(playerName, "Rider");
            p.farmName = Clean(farmName, DefaultFarm);
            p.named = true;
            p.Changed();
            indexDirty = true;
            if (p == Active) dataDirty = true;      // the data file keeps a copy of the names
            Flush();
        }

        /// <summary>Makes p the profile the game reads and writes. The scene must be reloaded afterwards so
        /// everything picks up the new values.</summary>
        public static void Open(ProfileInfo p)
        {
            if (Active != null && Active != p) Flush();
            Active = p;
            floats.Clear();
            ints.Clear();
            texts.Clear();
            var data = ReadJson<ProfileData>(DataPath(p.id));
            if (data != null)
            {
                if (data.floats != null) foreach (var e in data.floats) if (e != null && e.k != null) floats[e.k] = e.v;
                if (data.ints != null) foreach (var e in data.ints) if (e != null && e.k != null) ints[e.k] = e.v;
                if (data.texts != null) foreach (var e in data.texts) if (e != null && e.k != null) texts[e.k] = e.v ?? "";
            }
            // Only playing moves the date (AddPlayTime): opening a profile on a second device left it newer than the
            // save that was really played last (B2095).
            if (index.lastId != p.id) index.lastId = p.id;
            indexDirty = true;
            dataDirty = false;
        }

        /// <summary>New game: wipes the active profile's progress (its name and farm stay).</summary>
        public static void ResetActive()
        {
            floats.Clear();
            ints.Clear();
            texts.Clear();
            Active.legacy = false;
            Active.playSeconds = 0f;
            Active.coins = Active.xp = 0;
            Active.Changed();
            indexDirty = true;
            dataDirty = true;
            Flush();
        }

        public static void Delete(ProfileInfo p)
        {
            index.profiles.Remove(p);
            TryDelete(DataPath(p.id));
            TryDelete(DataPath(p.id) + ".tmp");
            TryDelete(DataPath(p.id) + ".bak");
            indexDirty = true;
            if (index.profiles.Count == 0)
            {
                var fresh = NewInfo("Rider", DefaultFarm);
                index.profiles.Add(fresh);
            }
            if (Active == p)
            {
                Active = null;
                Open(index.profiles[0]);
            }
            Flush();
        }

        /// <summary>Copies the wallet (kept by the ranch under ranch_coins and ranch_xp) onto the active card.</summary>
        public static void RefreshCard()
        {
            if (Active == null) return;
            int c = GetInt("ranch_coins", Active.coins), x = GetInt("ranch_xp", Active.xp);
            if (c == Active.coins && x == Active.xp) return;
            Active.coins = c;
            Active.xp = x;
            indexDirty = true;
        }

        public static void AddPlayTime(float seconds)
        {
            if (Active == null || Frozen || seconds <= 0f) return;
            Active.playSeconds += seconds;
            Active.lastPlayedUtc = Now();
            indexDirty = true;
        }

        // ------------------------------------------------------------------ the cloud copy (B1703)

        /// <summary>The whole saved game as text, as it goes to the cloud.</summary>
        public static string ReadText(ProfileInfo p)
        {
            if (p == Active) { dataDirty = true; Flush(); }
            var data = ReadJson<ProfileData>(DataPath(p.id)) ?? new ProfileData { playerName = p.playerName, farmName = p.farmName };
            return JsonUtility.ToJson(data);
        }

        /// <summary>Puts a saved game from the cloud on this device, as a new profile or over the one with that id. The
        /// save it replaces stays beside it as the .bak copy. False when the text is not a saved game or the disk
        /// refuses it; then nothing changed. For the active profile the old scene can write nothing more, and it must be
        /// loaded again (SaveDirector.Reopen).</summary>
        public static bool Adopt(CloudCard card, string text, out ProfileInfo p)
        {
            p = Find(card.id);
            ProfileData data = null;
            try { data = JsonUtility.FromJson<ProfileData>(text); }
            catch (Exception e) { Debug.LogWarning("Save: the cloud save is not readable: " + e.Message); }
            if (data == null || data.floats == null || data.ints == null || !SafeId(card.id)) return false;
            if (!WriteJson(DataPath(card.id), data)) return false;
            if (p == null)
            {
                p = new ProfileInfo { id = card.id, createdUtc = card.createdUtc };
                index.profiles.Add(p);
            }
            p.playerName = Clean(card.playerName, "Rider");
            p.farmName = Clean(card.farmName, DefaultFarm);
            p.lastPlayedUtc = card.lastPlayedUtc;
            p.playSeconds = card.playSeconds;
            p.coins = card.coins;
            p.xp = card.xp;
            p.named = true;
            p.legacy = false;
            if (p == Active)
            {
                dataDirty = false;
                Open(p);
                Frozen = true;
            }
            indexDirty = true;
            Flush();
            return true;
        }

        /// <summary>A second copy of a profile, on this device only, for a player who keeps both of two saves.</summary>
        public static ProfileInfo Copy(ProfileInfo p)
        {
            var data = JsonUtility.FromJson<ProfileData>(ReadText(p));
            var c = NewInfo(p.playerName, Clean(p.farmName.Length > 22 ? p.farmName.Substring(0, 22) : p.farmName, DefaultFarm) + " 2");
            data.farmName = c.farmName;
            if (!WriteJson(DataPath(c.id), data)) return null;
            c.named = true;
            c.playSeconds = p.playSeconds;
            c.lastPlayedUtc = p.lastPlayedUtc;
            c.coins = p.coins;
            c.xp = p.xp;
            index.profiles.Add(c);
            indexDirty = true;
            Flush();
            return c;
        }

        /// <summary>Writes the profile list after its cloud fields changed.</summary>
        public static void KeepCards() { indexDirty = true; Flush(); }

        /// <summary>An id names a file, so one from the cloud is used only when it looks like one of ours.</summary>
        public static bool SafeId(string id)
        {
            if (string.IsNullOrEmpty(id) || id.Length > 32 || id == "index") return false;
            foreach (char c in id) if (!((c >= 'a' && c <= 'z') || (c >= '0' && c <= '9'))) return false;
            return true;
        }

        // ------------------------------------------------------------------ values

        public static bool Has(string key) => floats.ContainsKey(key) || ints.ContainsKey(key) || texts.ContainsKey(key);

        public static float GetFloat(string key, float fallback)
        {
            if (floats.TryGetValue(key, out float v)) return v;
            if (Active != null && Active.legacy && PlayerPrefs.HasKey(key))
            {
                v = PlayerPrefs.GetFloat(key, fallback);
                floats[key] = v;
                dataDirty = true;
                return v;
            }
            return fallback;
        }

        public static int GetInt(string key, int fallback)
        {
            if (ints.TryGetValue(key, out int v)) return v;
            if (Active != null && Active.legacy && PlayerPrefs.HasKey(key))
            {
                v = PlayerPrefs.GetInt(key, fallback);
                ints[key] = v;
                dataDirty = true;
                return v;
            }
            return fallback;
        }

        public static void SetFloat(string key, float value)
        {
            if (Frozen || float.IsNaN(value) || float.IsInfinity(value)) return;
            if (floats.TryGetValue(key, out float old) && old == value) return;
            floats[key] = value;
            dataDirty = true;
        }

        public static void SetInt(string key, int value)
        {
            if (Frozen) return;
            if (ints.TryGetValue(key, out int old) && old == value) return;
            ints[key] = value;
            dataDirty = true;
        }

        /// <summary>Text of any length (RanchStore.GetText).</summary>
        public static string GetText(string key, string fallback) => texts.TryGetValue(key, out string v) ? v : fallback;

        public static void SetText(string key, string value)
        {
            if (Frozen) return;
            value = value ?? "";
            if (texts.TryGetValue(key, out string old) && old == value) return;
            texts[key] = value;
            dataDirty = true;
        }

        /// <summary>Writes whatever changed to disk, and returns when it is there.</summary>
        public static void Flush()
        {
            if (index == null) return;
            Settle();
            if (dataDirty && Active != null)
            {
                if (WriteJson(DataPath(Active.id), Snapshot())) dataDirty = false;
            }
            if (indexDirty && WriteJson(IndexPath, index)) indexDirty = false;
        }

        static ProfileData Snapshot()
        {
            var data = new ProfileData { playerName = Active.playerName, farmName = Active.farmName, playSeconds = Active.playSeconds };
            foreach (var kv in floats) data.floats.Add(new FloatEntry { k = kv.Key, v = kv.Value });
            foreach (var kv in ints) data.ints.Add(new IntEntry { k = kv.Key, v = kv.Value });
            foreach (var kv in texts) data.texts.Add(new TextEntry { k = kv.Key, v = kv.Value });
            return data;
        }

        // ------------------------------------------------------------------ the regular save, written aside (B2042)

        // The save made every ten seconds of play turned the whole game into text and wrote the file while the picture
        // waited: a short stall every ten seconds, longer the more there is to save. That save now copies what changed and
        // leaves the text and the file to another thread. Every other save (a purchase, closing the game, changing the
        // profile) still returns only when the file is written, and waits for a save under way first, so files are
        // always written in order and never two at a time.
        static System.Threading.Tasks.Task aside;
        static volatile bool asideFailed;

        /// <summary>The regular save while you play: returns at once, and the file is written on another thread.</summary>
        public static void FlushAside()
        {
            if (index == null) return;
            if (aside != null)
            {
                if (!aside.IsCompleted) return;       // the last one is still being written: what changed since goes with the next
                Settle();
            }
            ProfileData data = null;
            string dataPath = null, indexText = null, indexPath = null;
            if (dataDirty && Active != null) { data = Snapshot(); dataPath = DataPath(Active.id); dataDirty = false; }
            if (indexDirty) { indexText = JsonUtility.ToJson(index); indexPath = IndexPath; indexDirty = false; }
            if (data == null && indexText == null) return;
            try
            {
                aside = System.Threading.Tasks.Task.Run(() =>
                {
                    try
                    {
                        if (data != null && !WriteText(dataPath, JsonUtility.ToJson(data))) asideFailed = true;
                        if (indexText != null && !WriteText(indexPath, indexText)) asideFailed = true;
                    }
                    catch (Exception) { asideFailed = true; }
                });
            }
            catch (Exception)
            {
                // no spare thread to be had: written here, as before
                aside = null;
                dataDirty |= data != null;
                indexDirty |= indexText != null;
                Flush();
            }
        }

        /// <summary>Waits for a save that is being written on the other thread. What it could not write is written again
        /// with the next save.</summary>
        static void Settle()
        {
            if (aside == null) return;
            try { aside.Wait(); } catch (Exception) { asideFailed = true; }
            aside = null;
            if (asideFailed)
            {
                asideFailed = false;
                if (!Frozen) dataDirty |= Active != null;
                indexDirty = true;
            }
        }

        // ------------------------------------------------------------------ helpers

        static ProfileInfo NewInfo(string playerName, string farmName)
        {
            return new ProfileInfo
            {
                id = Guid.NewGuid().ToString("N").Substring(0, 12),
                playerName = Clean(playerName, "Rider"),
                farmName = Clean(farmName, DefaultFarm),
                createdUtc = Now(),
                lastPlayedUtc = Now(),
            };
        }

        public static string Clean(string s, string fallback)
        {
            s = (s ?? "").Replace("\n", " ").Replace("\r", " ").Trim();
            if (s.Length > 24) s = s.Substring(0, 24).Trim();
            return s.Length == 0 ? fallback : s;
        }

        static long Now() => DateTimeOffset.UtcNow.ToUnixTimeSeconds();

        static T ReadJson<T>(string path) where T : class
        {
            Settle();
            // A save interrupted between writing the new file and swapping it in leaves only the .tmp copy.
            // A damaged file falls back to the copy kept from the save before.
            foreach (var p in new[] { path, path + ".tmp", path + ".bak" })
            {
                try
                {
                    if (!File.Exists(p)) continue;
                    var obj = JsonUtility.FromJson<T>(File.ReadAllText(p));
                    if (obj != null) return obj;
                }
                catch (Exception e) { Debug.LogWarning("Save: could not read " + p + ": " + e.Message); }
            }
            return null;
        }

        static bool WriteJson(string path, object obj)
        {
            Settle();
            return WriteText(path, JsonUtility.ToJson(obj));
        }

        /// <summary>Writes a file beside the old one and swaps it in. Safe on any thread: it asks Unity for nothing.</summary>
        static bool WriteText(string path, string text)
        {
            try
            {
                Directory.CreateDirectory(Path.GetDirectoryName(path));
                string tmp = path + ".tmp";
                File.WriteAllText(tmp, text);
                if (File.Exists(path))
                {
                    string bak = path + ".bak";
                    if (File.Exists(bak)) File.Delete(bak);
                    File.Move(path, bak);
                }
                File.Move(tmp, path);
                return true;
            }
            catch (Exception e)
            {
                Debug.LogWarning("Save: could not write " + path + ": " + e.Message);
                return false;
            }
        }

        static void TryDelete(string path)
        {
            Settle();
            try { if (File.Exists(path)) File.Delete(path); } catch (Exception) { }
        }
    }
}
