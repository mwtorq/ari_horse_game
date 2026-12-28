using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Text;
using System.Threading.Tasks;
using UnityEngine;

namespace Saves
{
    /// <summary>A profile's card in the cloud: what the lists show without fetching the whole save.</summary>
    [Serializable]
    public class CloudCard
    {
        public int version = 1;
        public string id = "", playerName = "", farmName = "";
        public long createdUtc, lastPlayedUtc;
        public float playSeconds;
        public int coins, xp;
        /// <summary>The kind of device that saved it ("iPad"), never the device's own name.</summary>
        public string device = "";
        /// <summary>A new mark for every upload; see ProfileInfo.cloudPending.</summary>
        public string saveId = "";
    }

    public enum CloudState
    {
        /// <summary>On this device only; it can be imported.</summary>
        DeviceOnly,
        /// <summary>In the cloud only; it can be put on this device.</summary>
        CloudOnly,
        Same,
        DeviceNewer,
        CloudNewer,
        /// <summary>Played on here and on another device since the two last matched; the player chooses.</summary>
        BothChanged,
    }

    /// <summary>One profile as the cloud pages list it.</summary>
    public class CloudEntry
    {
        public string id, mark;
        public ProfileInfo local;
        public CloudCard card;
        public CloudState state;
    }

    /// <summary>
    /// The rules that keep the profiles on a device and in the cloud the same (B1799 to B1801). Each profile is two
    /// values: its card (c_ID) and its save (p_ID, squeezed), always written together. The save's lock tells whether
    /// another device wrote since; nothing is ever written over a save this device has not seen unless the player
    /// says so.
    /// </summary>
    public class CloudSync
    {
        const string CardKey = "c_", SaveKey = "p_";
        readonly ICloudBox box;
        readonly string device;

        public CloudSync(ICloudBox box, string device) { this.box = box; this.device = device; }

        /// <summary>Compares every profile here with the cloud. It changes no saves.</summary>
        public async Task<List<CloudEntry>> Look()
        {
            string me = box.Account;
            var keys = await box.Keys();
            var want = new List<string>();
            foreach (var k in keys.Keys)
                if (k.StartsWith(CardKey, StringComparison.Ordinal) && keys.ContainsKey(SaveKey + k.Substring(2))) want.Add(k);
            var cards = await box.Load(want);

            var list = new List<CloudEntry>();
            bool told = false;
            foreach (var p in Profiles.All)
            {
                if (!p.named) continue;                     // the empty place of a first launch
                var e = new CloudEntry { id = p.id, local = p, state = CloudState.DeviceOnly };
                list.Add(e);
                CloudCard card = null;
                if (cards.TryGetValue(CardKey + p.id, out var v)) card = ReadCard(v.text, p.id);
                bool mine = p.cloudOwner == me;
                if (card == null)
                {
                    if (!mine) continue;
                    if (p.cloudLock.Length == 0) { e.state = CloudState.DeviceNewer; continue; }        // new here, not sent yet
                    // It was in the cloud and is gone: deleted there from another device. The copy here stays, on its own.
                    p.cloudOwner = p.cloudLock = p.cloudPending = "";
                    told = true;
                    continue;
                }
                e.card = card;
                e.mark = keys[SaveKey + p.id];
                if (mine && p.cloudLock != e.mark && p.cloudPending.Length > 0 && p.cloudPending == card.saveId)
                {
                    // This device's own upload, whose answer never arrived.
                    p.cloudLock = e.mark;
                    p.cloudPlay = card.playSeconds;
                    told = true;
                }
                if (mine && p.cloudLock == e.mark) e.state = p.AheadOfCloud ? CloudState.DeviceNewer : CloudState.Same;
                else e.state = mine && p.cloudLock.Length > 0 && !p.AheadOfCloud ? CloudState.CloudNewer : CloudState.BothChanged;
            }
            foreach (var kv in cards)
            {
                string id = kv.Key.Substring(CardKey.Length);
                if (!Profiles.SafeId(id) || (Profiles.Find(id) != null && Profiles.Find(id).named)) continue;
                var card = ReadCard(kv.Value.text, id);
                if (card != null) list.Add(new CloudEntry { id = id, card = card, mark = keys[SaveKey + id], state = CloudState.CloudOnly });
            }
            if (told) Profiles.KeepCards();
            return list;
        }

        /// <summary>Sends a profile to the cloud: its first time there (import), or the newer save. over is the lock of
        /// the cloud save it may replace; null uses the one this device last saw. Throws CloudConflict when the
        /// cloud has a save this device has not seen.</summary>
        public async Task Send(ProfileInfo p, string over = null)
        {
            if (Profiles.Find(p.id) != p) return;            // deleted here in the meantime
            string me = box.Account;
            bool first = p.cloudOwner != me || p.cloudLock.Length == 0;
            string mark = over ?? (first ? null : p.cloudLock);
            if (mark == null && (await box.Keys()).ContainsKey(SaveKey + p.id)) throw new CloudConflict(null);

            string text = Profiles.ReadText(p);
            var card = new CloudCard
            {
                id = p.id, playerName = p.playerName, farmName = p.farmName, createdUtc = p.createdUtc,
                lastPlayedUtc = p.lastPlayedUtc, playSeconds = p.playSeconds, coins = p.coins, xp = p.xp,
                device = device, saveId = Guid.NewGuid().ToString("N"),
            };
            if (p.cloudOwner != me) { p.cloudOwner = me; p.cloudLock = ""; }
            p.cloudPending = card.saveId;
            int changes = p.changes;
            Profiles.KeepCards();
            var marks = await box.Save(new Dictionary<string, CloudValue>
            {
                [CardKey + p.id] = new CloudValue { text = JsonUtility.ToJson(card) },
                [SaveKey + p.id] = new CloudValue { text = Squeeze(text), mark = mark },
            });
            p.cloudLock = marks[SaveKey + p.id];
            p.cloudPlay = card.playSeconds;
            if (p.changes == changes) p.cloudChanged = false;
            Profiles.KeepCards();
        }

        /// <summary>Puts the cloud's save of a profile on this device. Null when it is gone or not readable. When it was
        /// the active profile, the ranch must be loaded again.</summary>
        public async Task<ProfileInfo> Get(string id)
        {
            var got = await box.Load(new[] { CardKey + id, SaveKey + id });
            if (!got.TryGetValue(CardKey + id, out var c) || !got.TryGetValue(SaveKey + id, out var s)) return null;
            var card = ReadCard(c.text, id);
            string text = Unsqueeze(s.text);
            if (card == null || text == null || !Profiles.Adopt(card, text, out var p)) return null;
            p.cloudOwner = box.Account;
            p.cloudLock = s.mark;
            p.cloudPending = "";
            p.cloudPlay = p.playSeconds;
            p.cloudChanged = false;
            Profiles.KeepCards();
            return p;
        }

        /// <summary>Takes a profile out of the cloud. Copies on devices stay.</summary>
        public async Task Remove(string id)
        {
            await box.Delete(CardKey + id);
            await box.Delete(SaveKey + id);
            var p = Profiles.Find(id);
            if (p == null) return;
            p.cloudOwner = p.cloudLock = p.cloudPending = "";
            Profiles.KeepCards();
        }

        static CloudCard ReadCard(string text, string id)
        {
            try
            {
                var card = JsonUtility.FromJson<CloudCard>(text);
                return card != null && card.id == id ? card : null;
            }
            catch (Exception e) { Debug.LogWarning("Cloud: a card is not readable: " + e.Message); return null; }
        }

        /// <summary>Saves repeat the same key names over and over, so they shrink to a fraction.</summary>
        public static string Squeeze(string text)
        {
            using (var to = new MemoryStream())
            {
                using (var zip = new GZipStream(to, System.IO.Compression.CompressionLevel.Optimal, true))
                {
                    var bytes = Encoding.UTF8.GetBytes(text);
                    zip.Write(bytes, 0, bytes.Length);
                }
                return Convert.ToBase64String(to.ToArray());
            }
        }

        public static string Unsqueeze(string text)
        {
            try
            {
                using (var zip = new GZipStream(new MemoryStream(Convert.FromBase64String(text)), CompressionMode.Decompress))
                using (var read = new StreamReader(zip, Encoding.UTF8)) return read.ReadToEnd();
            }
            catch (Exception e) { Debug.LogWarning("Cloud: a save is not readable: " + e.Message); return null; }
        }
    }
}
