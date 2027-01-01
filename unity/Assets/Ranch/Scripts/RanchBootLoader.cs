using System.Collections;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Ranch
{
    /// <summary>
    /// The first scene of the build: a plain loading screen that loads the ranch and world in the background (B1400).
    /// Before, the whole world was the first scene, so iOS loaded about 1 GB of game data on the main thread before the
    /// game drew anything. On the first launch after an install nothing is cached yet, and a 3 GB iPad closed the game
    /// before it started. iOS stops an app that takes about 20 seconds to come up. Here the world loads while this screen
    /// keeps drawing, the same way the game already loads it again when a profile is picked (SaveDirector.ReloadRanch).
    /// Same on iOS and Android.
    /// </summary>
    public class RanchBootLoader : MonoBehaviour
    {
        /// <summary>Build index of the world scene: the boot scene is 0, the world comes after it.</summary>
        public int worldIndex = 1;

        float progress;
        float since;

        IEnumerator Start()
        {
            since = Time.unscaledTime;
            // Draw the loading screen once before the load starts taking time.
            yield return null;
            yield return null;
            Mark("loading the world");
            var was = Application.backgroundLoadingPriority;
            Application.backgroundLoadingPriority = ThreadPriority.High;
            var op = SceneManager.LoadSceneAsync(worldIndex, LoadSceneMode.Single);
            if (op == null)
            {
                Debug.LogError("[Boot] world scene missing from the build");
                Application.backgroundLoadingPriority = was;
                yield break;
            }
            while (!op.isDone)
            {
                progress = op.progress;
                yield return null;
            }
            // This object is gone with the boot scene by now; the static setting stays.
            Application.backgroundLoadingPriority = was;
        }

        void OnDestroy()
        {
            Application.backgroundLoadingPriority = ThreadPriority.BelowNormal;
            LoadCard.Done(0.8f, 12f);
            Debug.Log($"[Boot] world loaded in {Time.unscaledTime - since:0.0} s");
        }

        static void Mark(string step)
        {
            // By reflection, as RanchHud and the opening do: the save code is another part of the game.
            try { System.Type.GetType("Saves.Breadcrumb, Assembly-CSharp")?.GetMethod("Mark", new[] { typeof(string) })?.Invoke(null, new object[] { step }); }
            catch (System.Exception) { }
        }

        // The loading card says what is going on (B1981); it lives on into the world scene and goes once the frames run.
        void Update()
        {
            float p = Mathf.Clamp01(progress / 0.9f);     // Unity reports loading as 0 to 0.9, then sets the scene up
            LoadCard.Say("Loading your ranch and the world...", p >= 0.99f ? "Setting up the ranch (a few seconds)" : "Reading the game's files", p, 8f);
        }
    }
}
