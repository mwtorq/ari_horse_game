using System.Collections;
using System.Collections.Generic;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// Shop pictures in their true colors (B1727). On an iPhone everything the screens draw comes out one gamma step too
    /// light: a brown saddle showed cream and a black bridle gray, while a PC shows them right. So the first time a picture
    /// is asked for, a small gray patch is drawn in the corner of the screen for one frame and read back. If it came out too
    /// light, each picture is drawn from a copy that is darker by the same step.
    /// </summary>
    public class TruePicture : MonoBehaviour
    {
        enum Screens { Unknown, True, Light }
        static Screens found;
        static TruePicture probe;
        static readonly Dictionary<Texture2D, Texture2D> copies = new Dictionary<Texture2D, Texture2D>();
        static readonly Queue<Texture2D> order = new Queue<Texture2D>();
        const int Keep = 60, Patch = 12;       // more than any page of cards shows
        Texture2D gray;

        /// <summary>The picture to draw in place of t.</summary>
        public static Texture2D Of(Texture2D t)
        {
            if (t == null || !Application.isPlaying) return t;
            if (found == Screens.Unknown)
            {
                if (probe == null)
                {
                    probe = new GameObject("TruePicture").AddComponent<TruePicture>();
                    DontDestroyOnLoad(probe.gameObject);
                }
                return t;
            }
            if (found == Screens.True) return t;
            if (!copies.TryGetValue(t, out var c) || c == null)
            {
                c = Darker(t);
                copies[t] = c;
                order.Enqueue(t);
                if (order.Count > Keep)
                {
                    var old = order.Dequeue();
                    if (copies.TryGetValue(old, out var gone) && gone != null && gone != old) Destroy(gone);
                    copies.Remove(old);
                }
            }
            return c;
        }

        /// <summary>A copy whose numbers are t's colors before the gamma step (a mid gray of 188 becomes 128).</summary>
        static Texture2D Darker(Texture2D t)
        {
            var was = RenderTexture.active;
            var rt = RenderTexture.GetTemporary(t.width, t.height, 0, RenderTextureFormat.ARGB32, RenderTextureReadWrite.Linear);
            try
            {
                Graphics.Blit(t, rt);
                RenderTexture.active = rt;
                var c = new Texture2D(t.width, t.height, TextureFormat.RGBA32, true) { name = t.name, wrapMode = TextureWrapMode.Clamp, filterMode = FilterMode.Trilinear };
                c.ReadPixels(new Rect(0, 0, t.width, t.height), 0, 0, false);
                c.Apply(true, true);
                return c;
            }
            catch (System.Exception e) { Debug.LogWarning("[Economy] picture kept as it was: " + e.Message); return t; }
            finally { RenderTexture.active = was; RenderTexture.ReleaseTemporary(rt); }
        }

        IEnumerator Start()
        {
            gray = new Texture2D(4, 4, TextureFormat.RGBA32, false);
            var px = new Color32[16];
            for (int i = 0; i < px.Length; i++) px[i] = new Color32(128, 128, 128, 255);
            gray.SetPixels32(px);
            gray.Apply();
            yield return null;                                       // OnGUI draws it from the next frame on
            yield return new WaitForEndOfFrame();
            int v = 128;
            try
            {
                var got = new Texture2D(4, 4, TextureFormat.RGBA32, false);
                got.ReadPixels(new Rect(Patch / 2 - 2, Patch / 2 - 2, 4, 4), 0, 0, false);
                Color32 c = got.GetPixels32()[5];
                Destroy(got);
                // The patch is plain gray; anything else is not the patch, and then the pictures stay as they are.
                if (Mathf.Abs(c.r - c.g) < 4 && Mathf.Abs(c.g - c.b) < 4) v = c.g;
            }
            catch (System.Exception e) { Debug.LogWarning("[Economy] screen color not read: " + e.Message); }
            found = v >= 178 && v <= 198 ? Screens.Light : Screens.True;
            Debug.Log($"[Economy] screen color: a gray of 128 shows as {v}, so pictures are drawn " + (found == Screens.Light ? "one step darker" : "as they are"));
            Destroy(gray);
            Destroy(gameObject);
        }

        void OnGUI()
        {
            if (gray == null || Event.current.type != EventType.Repaint) return;
            GUI.depth = -32000;                                      // over everything, for this one frame
            var keep = GUI.color;
            GUI.color = Color.white;
            GUI.DrawTexture(new Rect(0, GameScreen.height - Patch, Patch, Patch), gray);
            GUI.color = keep;
        }
    }
}
