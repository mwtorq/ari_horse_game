using UnityEngine;
using UnityEngine.Rendering.Universal;

namespace World
{
    /// <summary>
    /// Sunlight through waves (B1984): while the camera is under the sea in the realistic look, the sun wears a small moving
    /// picture of light as its cookie, so a soft net of bright lines drifts over the sand, the rocks, the houses and everyone
    /// swimming there. Shade cuts it like any sunlight, so it stays out of the houses. The bright look draws its own
    /// (StyleUnder.hlsl). <see cref="WorldSea"/> switches it on and off; out of the water the sun is as it was.
    /// One 256 x 256 picture is drawn a frame. Same on iOS, Android and PC.
    /// </summary>
    public static class SeaLight
    {
        const float Across = 9f;              // meters the picture covers before it repeats
        const float NetMean = 0.30f;          // how bright the net is on average

        static RenderTexture rt;
        static Material mat;
        static Texture2D net;
        static bool tried;
        static Light worn;
        static Texture hadCookie;
        static Vector2 hadSize, hadOffset;

        static bool Ready()
        {
            if (!tried)
            {
                tried = true;
                var shader = Resources.Load<Shader>("Sea/SeaNet");
                net = Resources.Load<Texture2D>("Sea/sea_net");
                if (shader != null && shader.isSupported && net != null)
                {
                    net.wrapMode = TextureWrapMode.Repeat;
                    mat = new Material(shader) { name = "Sea net", hideFlags = HideFlags.HideAndDontSave };
                }
            }
            return mat != null;
        }

        /// <summary>Draws the net for this moment and hangs it on the sun. Returns how much stronger the sun has to shine so the
        /// sea floor is as bright as before on average (1 when there is no net).</summary>
        public static float Wear(Light sun, float depth, float time)
        {
            if (sun == null || Style.StyleLook.On || !Ready()) { Off(); return 1f; }
            if (rt == null)
                rt = new RenderTexture(256, 256, 0, RenderTextureFormat.ARGB32, RenderTextureReadWrite.Linear)
                {
                    name = "Sea net", wrapMode = TextureWrapMode.Repeat, filterMode = FilterMode.Trilinear,
                    useMipMap = true, autoGenerateMips = true, hideFlags = HideFlags.HideAndDontSave
                };
            float dim = Mathf.Lerp(0.24f, 0.30f, Mathf.Clamp01(depth / 35f));       // softer the deeper the light has come
            mat.SetFloat("_Dim", dim);
            mat.SetFloat("_T", time);
            var was = RenderTexture.active;
            Graphics.Blit(net, rt, mat);
            RenderTexture.active = was;
            if (worn != sun)
            {
                TakeOff();                       // not Off: that would throw away the picture just drawn
                worn = sun;
                hadCookie = sun.cookie;
                var data = sun.GetUniversalAdditionalLightData();
                hadSize = data.lightCookieSize;
                hadOffset = data.lightCookieOffset;
                data.lightCookieSize = new Vector2(Across, Across);
                data.lightCookieOffset = Vector2.zero;
                sun.cookie = rt;
            }
            return 1f / Mathf.Lerp(dim, 1f, NetMean);
        }

        /// <summary>Gives the sun back as it was and lets the picture go.</summary>
        public static void Off()
        {
            TakeOff();
            if (rt != null) { rt.Release(); if (Application.isPlaying) Object.Destroy(rt); else Object.DestroyImmediate(rt); rt = null; }
        }

        static void TakeOff()
        {
            if (worn != null)
            {
                worn.cookie = hadCookie;
                var data = worn.GetUniversalAdditionalLightData();
                data.lightCookieSize = hadSize;
                data.lightCookieOffset = hadOffset;
            }
            worn = null;
            hadCookie = null;
        }
    }
}
