using System;
using System.Collections.Generic;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Long text comes back whole from the save, and a ribbon won shows in the bag (B1765, B1766): the save used to keep
    /// 32 letters, so every ribbon, most bought clothes and the horses' family pages were lost without a word. Runs in
    /// every build on a made-up save and fails the build.
    /// </summary>
    static class SavedTextCheck
    {
        /// <summary>What is wrong, or null.</summary>
        public static string Run()
        {
            var (gi, si, gf, sf, gs, ss, fl) = (RanchStore.GetInt, RanchStore.SetInt, RanchStore.GetFloat, RanchStore.SetFloat, RanchStore.GetString, RanchStore.SetString, RanchStore.Flush);
            var ints = new Dictionary<string, int>();
            var floats = new Dictionary<string, float>();
            var texts = new Dictionary<string, string>();
            try
            {
                RanchStore.GetInt = (k, d) => ints.TryGetValue(k, out int v) ? v : d;
                RanchStore.SetInt = (k, v) => ints[k] = v;
                RanchStore.GetFloat = (k, d) => floats.TryGetValue(k, out float v) ? v : d;
                RanchStore.SetFloat = (k, v) => floats[k] = v;
                RanchStore.GetString = (k, d) => texts.TryGetValue(k, out string v) ? v : d;
                RanchStore.SetString = (k, v) => texts[k] = v;
                RanchStore.Flush = () => { };

                string longText = new string('a', 500) + "|end";
                RanchStore.SetText("check", longText);
                if (RanchStore.GetText("check", "") != longText) return "a long text came back cut off";
                // through the profile's file and back
                var data = new Saves.ProfileData();
                data.texts.Add(new Saves.TextEntry { k = "check", v = longText + "\n\"x\"" });
                var back = JsonUtility.FromJson<Saves.ProfileData>(JsonUtility.ToJson(data));
                if (back.texts == null || back.texts.Count != 1 || back.texts[0].v != longText + "\n\"x\"") return "a long text is lost in the save file";

                int before = Economy.Ribbons.All().Count;
                Economy.Ribbons.Record("Show jumping", 0, "95 points, 6 clean, 0 rails down");
                Economy.Ribbons.Record("Championship, barrel racing", 1, "44.1 s", 1);
                var all = Economy.Ribbons.All();
                if (all.Count != before + 2) return $"two ribbons were won and the bag shows {all.Count - before}";
                if (all[0].what != "Championship, barrel racing" || all[0].cup != 1 || all[1].result != "95 points, 6 clean, 0 rails down") return "a ribbon came back wrong";
                return null;
            }
            catch (Exception e) { return e.ToString(); }
            finally
            {
                (RanchStore.GetInt, RanchStore.SetInt, RanchStore.GetFloat, RanchStore.SetFloat, RanchStore.GetString, RanchStore.SetString, RanchStore.Flush) = (gi, si, gf, sf, gs, ss, fl);
            }
        }
    }
}
