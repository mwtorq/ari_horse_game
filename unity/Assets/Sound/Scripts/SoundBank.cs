using System;
using System.Collections.Generic;
using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// Finds clips by name under Assets/Sound/Resources/Sound. A key is "Folder/Sub/prefix": every clip in
    /// Resources/Sound/Folder/Sub whose file name starts with "prefix" is a variation (walk_01, walk_02...).
    /// A missing set is not an error; it is silent, so code can ship before the sounds do.
    /// </summary>
    public static class SoundBank
    {
        public const string Root = "Sound/";
        static readonly Dictionary<string, AudioClip[]> folders = new Dictionary<string, AudioClip[]>();
        static readonly Dictionary<string, AudioClip[]> sets = new Dictionary<string, AudioClip[]>();
        static readonly Dictionary<string, int> lastPick = new Dictionary<string, int>();
        static readonly HashSet<string> reportedMissing = new HashSet<string>();
        static readonly AudioClip[] None = new AudioClip[0];

        /// <summary>Log each missing sound set once (Development builds and the editor only).</summary>
        public static bool LogMissing = Debug.isDebugBuild;

        public static AudioClip[] Clips(string key)
        {
            if (sets.TryGetValue(key, out var found)) return found;
            int slash = key.LastIndexOf('/');
            string folder = slash < 0 ? "" : key.Substring(0, slash);
            string prefix = (slash < 0 ? key : key.Substring(slash + 1)).ToLowerInvariant();
            if (!folders.TryGetValue(folder, out var all))
            {
                all = Resources.LoadAll<AudioClip>(Root + folder);
                folders[folder] = all;
            }
            var list = new List<AudioClip>();
            foreach (var c in all)
                if (c != null && c.name.ToLowerInvariant().StartsWith(prefix, StringComparison.Ordinal)) list.Add(c);
            found = list.Count == 0 ? None : list.ToArray();
            sets[key] = found;
            return found;
        }

        public static bool Has(string key) => Clips(key).Length > 0;

        /// <summary>A random variation that is never the same one twice in a row.</summary>
        public static AudioClip Pick(string key)
        {
            var c = Clips(key);
            if (c.Length == 0) return null;
            if (c.Length == 1) return c[0];
            int prev = lastPick.TryGetValue(key, out var p) ? p : -1;
            int i = UnityEngine.Random.Range(0, prev < 0 ? c.Length : c.Length - 1);
            if (prev >= 0 && i >= prev) i++;
            lastPick[key] = i;
            return c[i];
        }

        /// <summary>The first key in the list that has any sounds, picked as above.</summary>
        public static AudioClip PickFirst(IEnumerable<string> keys)
        {
            string first = null;
            foreach (var k in keys)
            {
                if (first == null) first = k;
                var clip = Pick(k);
                if (clip != null) return clip;
            }
            if (LogMissing && first != null && reportedMissing.Add(first))
                Debug.Log("[Sound] no clips yet for " + first + " (or its fallbacks)");
            return null;
        }

        public static AudioClip PickFirst(params string[] keys) => PickFirst((IEnumerable<string>)keys);

        /// <summary>Keys for a surface-dependent sound, trying the surface's fallbacks: "Hoof/{surface}/{name}".</summary>
        public static IEnumerable<string> SurfaceKeys(string group, Surface s, params string[] names)
        {
            foreach (var f in SurfaceRules.Fallbacks(s))
                foreach (var n in names)
                    yield return group + "/" + f + "/" + n;
        }
    }
}
