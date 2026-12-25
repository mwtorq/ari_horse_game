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
        Texture2D dot;
        GUIStyle title, line;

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
            Debug.Log($"[Boot] world loaded in {Time.unscaledTime - since:0.0} s");
        }

        static void Mark(string step)
        {
            // By reflection, as RanchHud and the opening do: the save code is another part of the game.
            try { System.Type.GetType("Saves.Breadcrumb, Assembly-CSharp")?.GetMethod("Mark", new[] { typeof(string) })?.Invoke(null, new object[] { step }); }
            catch (System.Exception) { }
        }

        // A covering screen, so it draws directly (the HUD rule, B1170, is for the game screens under it).
        void OnGUI()
        {
            if (dot == null) { dot = new Texture2D(1, 1); dot.SetPixel(0, 0, Color.white); dot.Apply(); }
            float w = GameScreen.width, h = GameScreen.height;
            var safe = GameScreen.safeArea;
            float u = Mathf.Min(w, h);
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                line = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter };
            }
            title.fontSize = Mathf.RoundToInt(u * 0.075f);
            line.fontSize = Mathf.RoundToInt(u * 0.032f);
            title.normal.textColor = new Color(0.95f, 0.9f, 0.8f);
            line.normal.textColor = new Color(0.85f, 0.8f, 0.7f, 0.9f);

            GUI.color = new Color(0.11f, 0.09f, 0.07f);
            GUI.DrawTexture(new Rect(0, 0, w, h), dot);
            float cy = safe.y + safe.height * 0.5f;
            GUI.color = Color.white;
            GUI.Label(new Rect(safe.x, cy - u * 0.16f, safe.width, u * 0.11f), "A Horse Chapter", title);
            GUI.Label(new Rect(safe.x, cy + u * 0.02f, safe.width, u * 0.06f), "Saddling up...", line);

            float bw = Mathf.Min(safe.width * 0.5f, u * 0.6f), bh = Mathf.Max(4f, u * 0.008f);
            var bar = new Rect(safe.x + (safe.width - bw) * 0.5f, cy + u * 0.11f, bw, bh);
            GUI.color = new Color(1f, 1f, 1f, 0.18f);
            GUI.DrawTexture(bar, dot);
            // Unity reports loading as 0 to 0.9, then sets the scene up.
            float p = Mathf.Clamp01(progress / 0.9f);
            GUI.color = new Color(0.78f, 0.58f, 0.36f);
            GUI.DrawTexture(new Rect(bar.x, bar.y, bar.width * p, bar.height), dot);
            GUI.color = Color.white;
        }
    }
}
