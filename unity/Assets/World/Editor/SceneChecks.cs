using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// One stop for the five checks that look at the game scene when the build saves it: sink (B1758), float (B1551), seat
    /// (B1444), grounds (B1586) and placement (B1434). Each used to stop the build at its own first failure, which hid what
    /// the checks after it would have said: stills build 3747 stopped on the canyon walls' sink failures before the other
    /// four had run. Now a failing check logs its lines and reports here, and the build stops once every check has reported,
    /// or when the scene has been saved, whichever comes first. One build log lists every failure.
    /// A run made only for its stills draws them first and fails at its end (B2288: build 3767 stopped here after 51 minutes, over
    /// the bedrolls of one camp, with 9 of its 108 pictures drawn).
    /// </summary>
    [InitializeOnLoad]
    public static class SceneChecks
    {
        const int Checks = 5;
        static int reported, failed;
        static bool stopped;

        static SceneChecks()
        {
            EditorSceneManager.sceneSaved += scene =>
            {
                if (scene.path.EndsWith("/Ranch.unity")) Stop("the scene was saved");
            };
        }

        /// <summary>A check calls this once, when it has looked at the scene. bad: it must fail the build.</summary>
        public static void Report(bool bad)
        {
            reported++;
            if (bad) failed++;
            if (reported >= Checks) Stop("every check has reported");
        }

        static void Stop(string when)
        {
            if (failed == 0 || stopped || !Application.isBatchMode) return;
            stopped = true;
            Debug.LogError($"[Checks] {failed} of {reported} scene checks failed ({when}): their FAIL lines are above");
            Fail();
        }

        /// <summary>A check has failed and logged why: stops the build, or in a run for its stills marks it to fail at its end.</summary>
        public static void Fail()
        {
            if (StillsOnly) SessionState.SetInt(Kept, SessionState.GetInt(Kept, 0) + 1);              // outlives a reload of the scripts
            else EditorApplication.Exit(1);
        }

        const string Kept = "World.SceneChecks.failed";

        static bool StillsOnly
        {
            get
            {
                var args = System.Environment.GetCommandLineArgs();
                int i = System.Array.IndexOf(args, "-ranchStillsOnly");
                return i >= 0 && i + 1 < args.Length && args[i + 1] == "yes";
            }
        }

        /// <summary>The end of a stills run, its pictures saved: fails it if a scene check failed earlier.</summary>
        public static void EndStillsRun()
        {
            int bad = SessionState.GetInt(Kept, 0);
            if (bad == 0 || !Application.isBatchMode) return;
            Debug.LogError($"[Checks] {bad} failed checks earlier in this run: the stills are saved, and the run fails for it");
            EditorApplication.Exit(1);
        }
    }
}
