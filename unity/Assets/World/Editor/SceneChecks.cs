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
    /// </summary>
    [InitializeOnLoad]
    public static class SceneChecks
    {
        const int Checks = 5;
        static int reported, failed;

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
            if (failed == 0 || !Application.isBatchMode) return;
            Debug.LogError($"[Checks] {failed} of {reported} scene checks failed ({when}): their FAIL lines are above");
            EditorApplication.Exit(1);
        }
    }
}
