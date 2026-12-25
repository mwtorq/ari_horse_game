using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The build number of this copy of the game (B1494), shown small on the title screen and the Memory page so a
    /// play test can say which download it is. RanchBuild stamps the CI build number into the app version as
    /// "0.1.N" for both the iPhone/iPad and the Android build, so Application.version carries it on every device.
    /// </summary>
    public static class BuildInfo
    {
        /// <summary>The build number, or "dev" in the editor or a hand build without one.</summary>
        public static string Number
        {
            get
            {
                string v = Application.version ?? "";
                int dot = v.LastIndexOf('.');
                string n = dot >= 0 ? v.Substring(dot + 1) : "";
                return n.Length > 0 && n != "0" && int.TryParse(n, out _) ? n : "dev";
            }
        }

        /// <summary>"Build N", the words the game shows.</summary>
        public static string Label => "Build " + Number;
    }
}
