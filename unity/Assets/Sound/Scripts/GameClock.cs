using System;
using System.Reflection;
using UnityEngine;

namespace GameSound
{
    /// <summary>Part of the day, for the background sounds.</summary>
    public enum DayPhase { Dawn, Day, Dusk, Night }

    /// <summary>
    /// Reads the game clock (Ranch.RanchClock: hour 0-24 and day number) by reflection, so the sound code needs
    /// no edits to the ranch scripts, and works out dawn, day, dusk and night with the same sunrise and sunset
    /// times as the sky (they move with the season: summer sun 5:30 AM to 9 PM, winter 7 AM to 7 PM).
    /// Songbirds belong to the day only: they stop an hour and a half before sunset, so there are no daytime
    /// birds at dusk or at 9 PM (user, Dec 23, 2026).
    /// </summary>
    public static class GameClock
    {
        static Type clockType;
        static bool searched;
        static PropertyInfo instanceProp;
        static UnityEngine.Object clock;
        static Member hourM, dayM;
        static float lookAt;

        /// <summary>Set to a value to force the hour (tests, demos); negative follows the game clock.</summary>
        public static float OverrideHour = -1f;

        /// <summary>Hour of day 0 to 24; mid-morning when there is no game clock.</summary>
        public static float Hour
        {
            get
            {
                if (OverrideHour >= 0f) return OverrideHour;
                Link();
                return clock != null ? Mathf.Repeat(hourM.Float(10f), 24f) : AmbientDirector.Hour;
            }
        }

        public static int Day
        {
            get { Link(); return clock != null ? Mathf.Max(1, dayM.Int(1)) : 1; }
        }

        /// <summary>Sunrise and sunset hours for a game day, matching RanchClock.Apply (7-day seasons).</summary>
        public static void SunTimes(int day, out float rise, out float set)
        {
            int season = ((Mathf.Max(1, day) - 1) / 7) % 4;   // spring, summer, fall, winter
            rise = season == 1 ? 5.5f : season == 3 ? 7f : 6.25f;
            set = season == 1 ? 21f : season == 3 ? 19f : 20f;
        }

        public static DayPhase PhaseAt(float hour, int day)
        {
            SunTimes(day, out float rise, out float set);
            if (hour >= rise - 0.75f && hour < rise + 1.25f) return DayPhase.Dawn;
            if (hour >= rise + 1.25f && hour < set - 1.5f) return DayPhase.Day;
            if (hour >= set - 1.5f && hour < set + 1f) return DayPhase.Dusk;
            return DayPhase.Night;
        }

        public static DayPhase Phase => PhaseAt(Hour, Day);

        static void Link()
        {
            if (clock != null) return;
            if (Time.unscaledTime < lookAt) return;
            lookAt = Time.unscaledTime + 1f;
            if (!searched)
            {
                searched = true;
                foreach (var asm in AppDomain.CurrentDomain.GetAssemblies())
                {
                    clockType = asm.GetType("Ranch.RanchClock", false);
                    if (clockType != null) break;
                }
                if (clockType != null)
                    instanceProp = clockType.GetProperty("Instance", BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
            }
            if (instanceProp == null) return;
            clock = instanceProp.GetValue(null) as UnityEngine.Object;
            if (clock == null) return;
            hourM = new Member(clock, "hour");
            dayM = new Member(clock, "day");
        }
    }
}
