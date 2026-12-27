using System.Collections;
using System.Collections.Generic;
using UnityEngine;

namespace HorseChapter.UiLook
{
    /// <summary>
    /// Light or dark words for a notice, by how bright the picture behind it is (B1785; user, Dec 27, 2026: "Make them
    /// visible depending on what it is over", "Visible/legible"). While a notice shows, thin lines of the finished
    /// picture just above and below its words are read back, at once for a new notice and then every 0.7 seconds, so
    /// the words change with the sky, a wall or the snow behind them. Nothing is read while no notice shows.
    /// </summary>
    public sealed class NoticeInk : MonoBehaviour
    {
        const float Again = 0.7f;                         // seconds between looks at the same notice
        const float TurnDark = 0.55f, TurnLight = 0.45f;  // apart, so words over a middling picture do not flicker
        const int Lines = 4;

        class Look { public Rect at; public bool dark; public float next; public int drawn; }

        static readonly Dictionary<string, Look> looks = new Dictionary<string, Look>();
        static readonly List<string> gone = new List<string>();
        static NoticeInk me;
        static Texture2D strip;

        /// <summary>The words' own color.</summary>
        public static Color Words(bool dark) => dark ? new Color(0.13f, 0.08f, 0.04f) : new Color(1f, 0.98f, 0.93f);

        /// <summary>The edge around the words: the opposite.</summary>
        public static Color Edge(bool dark) => dark ? new Color(1f, 0.98f, 0.93f) : new Color(0.07f, 0.05f, 0.03f);

        /// <summary>True for dark words: the picture behind this notice is bright. Call when drawing it.</summary>
        public static bool Dark(Rect at, string text)
        {
            if (!looks.TryGetValue(text, out var look)) looks[text] = look = new Look();
            look.at = at;
            look.drawn = Time.frameCount;
            if (!Application.isPlaying)
            {
                // The editor's stills draw on a picture that is already finished behind the words.
                look.dark = Judge(Brightness(at), look.dark);
                return look.dark;
            }
            if (me == null)
            {
                var go = new GameObject("Notice ink") { hideFlags = HideFlags.HideInHierarchy };
                DontDestroyOnLoad(go);
                me = go.AddComponent<NoticeInk>();
            }
            return look.dark;
        }

        static bool Judge(float bright, bool dark) => bright < 0f ? dark : bright > (dark ? TurnLight : TurnDark);

        IEnumerator Start()
        {
            var end = new WaitForEndOfFrame();             // the screen can only be read once the frame is finished
            while (true)
            {
                yield return end;
                if (looks.Count == 0) continue;
                gone.Clear();
                foreach (var kv in looks)
                {
                    var look = kv.Value;
                    if (Time.frameCount - look.drawn > 1) { gone.Add(kv.Key); continue; }
                    if (Time.unscaledTime < look.next) continue;
                    look.next = Time.unscaledTime + Again;
                    look.dark = Judge(Brightness(look.at), look.dark);
                }
                foreach (var k in gone) looks.Remove(k);
            }
        }

        /// <summary>How bright the picture is along the top and bottom margins of a notice, where it has no words, from 0 to 1.
        /// Below 0 when none of it is on the screen.</summary>
        static float Brightness(Rect at)
        {
            int w = GameScreen.width, h = GameScreen.height;
            int x = Mathf.Clamp(Mathf.RoundToInt(at.x), 0, w - 1), wide = Mathf.Min(Mathf.RoundToInt(at.width), w - x);
            if (wide < 8) return -1f;
            if (strip == null || strip.width < wide)
            {
                if (strip != null) { if (Application.isPlaying) Destroy(strip); else DestroyImmediate(strip); }
                strip = new Texture2D(Mathf.Max(wide, w), Lines, TextureFormat.RGBA32, false) { hideFlags = HideFlags.HideAndDontSave };
            }
            var target = RenderTexture.active;
            if (Application.isPlaying) RenderTexture.active = null;    // the screen itself
            int read = 0;
            for (int i = 0; i < Lines; i++)
            {
                float down = i == 0 ? 1f : i == 1 ? 4f : i == 2 ? at.height - 5f : at.height - 2f;
                int y = h - 1 - Mathf.RoundToInt(at.y + down);         // ReadPixels counts from the bottom
                if (y < 0 || y >= h) continue;
                strip.ReadPixels(new Rect(x, y, wide, 1), 0, read++, false);
            }
            if (Application.isPlaying) RenderTexture.active = target;
            if (read == 0) return -1f;
            var px = strip.GetRawTextureData<Color32>();
            float sum = 0f;
            int n = 0;
            for (int row = 0; row < read; row++)
                for (int i = 0; i < wide; i += 4)
                {
                    var c = px[row * strip.width + i];
                    sum += (c.r * 0.2126f + c.g * 0.7152f + c.b * 0.0722f) / 255f;
                    n++;
                }
            return sum / n;
        }
    }
}
