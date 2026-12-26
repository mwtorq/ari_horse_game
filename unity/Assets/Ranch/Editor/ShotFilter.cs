using System;
using System.IO;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Which CI stills a build renders (faster builds, B610). The workflow passes <c>-ranchShots</c>:
    /// <c>all</c> (the default when the argument is missing), <c>none</c>, or a comma list of file-name
    /// prefixes such as <c>breed,people,world-farm</c>. A still is kept when its file name starts with one
    /// of the entries. Every still writer calls <see cref="Want"/> before it renders, so a skipped still
    /// costs no render time.
    /// </summary>
    public static class ShotFilter
    {
        static string[] wanted;     // null = all
        static bool parsed;

        public static bool Want(string outPath)
        {
            Parse();
            if (wanted == null) return true;
            string name = Path.GetFileName(outPath ?? "").ToLowerInvariant();
            foreach (var w in wanted)
                if (name.StartsWith(w, StringComparison.Ordinal)) return true;
            return false;
        }

        /// <summary>True when any still whose name starts with <paramref name="prefix"/> may be wanted: "view-foot-" for
        /// a build that asks only for "view-foot-stairs".</summary>
        public static bool Any(string prefix)
        {
            if (Want(prefix)) return true;
            foreach (var w in wanted)
                if (w.StartsWith(prefix, StringComparison.OrdinalIgnoreCase)) return true;
            return false;
        }

        /// <summary>True when the build renders no stills at all.</summary>
        public static bool None
        {
            get { Parse(); return wanted != null && wanted.Length == 0; }
        }

        static void Parse()
        {
            if (parsed) return;
            parsed = true;
            string value = null;
            var args = Environment.GetCommandLineArgs();
            for (int i = 0; i < args.Length - 1; i++)
                if (args[i] == "-ranchShots") { value = args[i + 1]; break; }
            value = (value ?? "all").Trim().ToLowerInvariant();
            if (value == "" || value == "all") { wanted = null; }
            else if (value == "none") { wanted = new string[0]; }
            else
            {
                var parts = value.Split(new[] { ',', ' ' }, StringSplitOptions.RemoveEmptyEntries);
                wanted = parts;
            }
            Debug.Log("[Shots] stills: " + (wanted == null ? "all" : wanted.Length == 0 ? "none" : string.Join(",", wanted)));
        }
    }
}
