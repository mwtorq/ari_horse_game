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
    }
}
