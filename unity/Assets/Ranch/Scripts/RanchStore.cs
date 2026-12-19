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
        public static Func<string, float, float> GetFloat = PlayerPrefs.GetFloat;
        public static Action<string, float> SetFloat = PlayerPrefs.SetFloat;
        public static Func<string, int, int> GetInt = PlayerPrefs.GetInt;
        public static Action<string, int> SetInt = PlayerPrefs.SetInt;
        /// <summary>Write what is pending to disk now (on pause, after a milestone).</summary>
        public static Action Flush = PlayerPrefs.Save;
    }
}
