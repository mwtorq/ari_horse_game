using UnityEngine;

namespace Opening
{
    /// <summary>Lifts the black left at the end of the opening once play has started, then removes itself.</summary>
    public class OpeningFade : MonoBehaviour
    {
        float secs = 1f, t0;

        public static void FromBlack(float secs)
        {
            var f = new GameObject("Opening fade").AddComponent<OpeningFade>();
            f.secs = Mathf.Max(0.1f, secs);
            f.t0 = Time.unscaledTime;
        }

        void OnGUI()
        {
            GUI.depth = -20;
            float a = 1f - Mathf.Clamp01((Time.unscaledTime - t0) / secs);
            if (a <= 0f) { Destroy(gameObject); return; }
            GUI.color = new Color(0f, 0f, 0f, a);
            GUI.DrawTexture(new Rect(0, 0, GameScreen.width, GameScreen.height), Texture2D.whiteTexture);
            GUI.color = Color.white;
        }
    }
}
