using System;
using System.IO;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Which CI stills a build renders (faster builds, B610). The workflow passes <c>-ranchShots</c>:
    /// <c>all</c> (the default when the argument is missing), <c>none</c>, or a comma list of file-name
    /// prefixes such as <c>breed,people,world-farm</c>. A still is kept when its file name starts with one
    /// of the entries. Every still writer calls <see cref="Draw"/> before it renders, so a skipped still
    /// costs no render time.
    /// A long list is shared by several machines of one run: <c>-ranchShotsPart 2/3</c> is the second of three. Each
    /// builds the whole scene and runs every check, and draws only the pictures whose name falls to it, so each picture is
    /// drawn by exactly one of them. Code that only asks whether a group of stills is worth setting up keeps asking
    /// <see cref="Want"/>: its answer is the same on every machine, so no picture is lost to a neighbor's share.
    /// </summary>
    public static class ShotFilter
    {
        static string[] wanted;     // null = all
        static bool parsed;
        static int part = 1, parts = 1;     // this machine's share of the stills, such as 2 of 3

        public static bool Want(string outPath)
        {
            Parse();
            if (wanted == null) return true;
            string name = Path.GetFileName(outPath ?? "").ToLowerInvariant();
            foreach (var w in wanted)
                if (name.StartsWith(w, StringComparison.Ordinal)) return true;
            return false;
        }

        /// <summary>True when this build asks for any still whose name starts so: for the setup of a family of stills, of which
        /// a build may ask for one alone ("lineup-fjord").</summary>
        public static bool WantSome(string start)
        {
            if (Want(start)) return true;
            foreach (var w in wanted)
                if (w.StartsWith(start, StringComparison.Ordinal)) return true;
            return false;
        }

        /// <summary>True when this build asks for the still and this machine is the one that draws it. For the one place
        /// that draws the picture; <see cref="Want"/> is for everything before it.</summary>
        public static bool Draw(string outPath) => Want(outPath) && (parts <= 1 || Share(outPath, parts) == part);

        /// <summary>Which of n machines draws a picture, 1 to n, from its file name alone: the same answer on every
        /// machine and in every build, whatever else is drawn.</summary>
        public static int Share(string outPath, int n)
        {
            uint h = 2166136261;
            unchecked
            {
                foreach (char c in Path.GetFileName(outPath ?? "").ToLowerInvariant()) h = (h ^ c) * 16777619u;
                h ^= h >> 15;
            }
            return (int)(h % (uint)n) + 1;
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
            {
                if (args[i] == "-ranchShots" && value == null) value = args[i + 1];
                if (args[i] == "-ranchShotsPart")
                {
                    var of = args[i + 1].Split('/');
                    // A share that can't be read stops the build: drawing everything twice, or nothing, would go unseen.
                    if (of.Length != 2 || !int.TryParse(of[0], out part) || !int.TryParse(of[1], out parts) || part < 1 || part > parts)
                    {
                        Debug.LogError("[Shots] -ranchShotsPart " + args[i + 1] + ": wanted something like 2/3");
                        UnityEditor.EditorApplication.Exit(1);
                    }
                }
            }
            value = (value ?? "all").Trim().ToLowerInvariant();
            if (value == "" || value == "all") { wanted = null; }
            else if (value == "none") { wanted = new string[0]; }
            else
            {
                wanted = value.Split(new[] { ',', ' ' }, StringSplitOptions.RemoveEmptyEntries);
            }
            Debug.Log("[Shots] stills: " + (wanted == null ? "all" : wanted.Length == 0 ? "none" : string.Join(",", wanted)) + (parts > 1 ? $", share {part} of {parts}" : ""));
        }
    }
}
