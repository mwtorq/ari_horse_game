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

        /// <summary>Short text (a horse's name), kept as whole numbers so it follows the active profile like
        /// everything else here: the length, then one number per character.</summary>
        public static string GetText(string key, string fallback)
        {
            int n = GetInt(key + "_len", -1);
            if (n < 0) return fallback;
            var chars = new char[Mathf.Min(n, 32)];
            for (int i = 0; i < chars.Length; i++) chars[i] = (char)GetInt(key + "_c" + i, ' ');
            return new string(chars);
        }

        public static void SetText(string key, string value)
        {
            value = value ?? "";
            if (value.Length > 32) value = value.Substring(0, 32);
            SetInt(key + "_len", value.Length);
            for (int i = 0; i < value.Length; i++) SetInt(key + "_c" + i, value[i]);
        }
    }
}
