using System;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Where ranch state is remembered between sessions. On its own it uses PlayerPrefs; the save system
    /// (Assets/Save) points these at the active profile before the scene loads, so each profile keeps its own
    /// horses, troughs and tamed herd horses.
    /// </summary>
    public static class RanchStore
    {
        public static Func<string, float, float> GetFloat = (k, d) => PlayerPrefs.GetFloat(k, d);
        public static Action<string, float> SetFloat = (k, v) => PlayerPrefs.SetFloat(k, v);
        public static Func<string, int, int> GetInt = (k, d) => PlayerPrefs.GetInt(k, d);
        public static Action<string, int> SetInt = (k, v) => PlayerPrefs.SetInt(k, v);
        // Lambdas rather than method groups: the PlayerPrefs calls are engine (extern) methods, and a delegate
        // made straight from one is not safe under IL2CPP on iOS.
        /// <summary>Write what is pending to disk now (on pause, after a milestone).</summary>
        public static Action Flush = () => PlayerPrefs.Save();

        /// <summary>Text of any length, kept whole under its own key (Profiles, or PlayerPrefs without it).</summary>
        public static Func<string, string, string> GetString = (k, d) => PlayerPrefs.HasKey(k) ? PlayerPrefs.GetString(k, "") : d;
        public static Action<string, string> SetString = (k, v) => PlayerPrefs.SetString(k, v);

        /// <summary>Saved text, or fallback when there is none. Saves from before Dec 27, 2026 kept it as numbers, the length and
        /// then one for each letter, and never more than 32 letters: whatever was longer came back cut off, so ribbons,
        /// bought clothes and family records were lost (B1765, B1766). Those are still read until the text is written again.</summary>
        public static string GetText(string key, string fallback)
        {
            string whole = GetString(key + "_text", null);
            if (whole != null) return whole;
            int n = GetInt(key + "_len", -1);
            if (n < 0) return fallback;
            var chars = new char[Mathf.Min(n, 32)];
            for (int i = 0; i < chars.Length; i++) chars[i] = (char)GetInt(key + "_c" + i, ' ');
            return new string(chars);
        }

        /// <summary>Keeps text of any length with the save.</summary>
        public static void SetText(string key, string value) => SetString(key + "_text", value ?? "");
    }
}
