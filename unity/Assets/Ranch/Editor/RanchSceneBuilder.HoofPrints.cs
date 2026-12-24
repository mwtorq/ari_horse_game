using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace Ranch.EditorTools
{
    public static partial class RanchSceneBuilder
    {
        /// <summary>The shared hoof prints (B1001): a pressed hoof-shaped mark, a multiply material that only darkens
        /// the ground under it (URP Unlit in its Multiply blend mode, so a print fades out to the plain ground as its
        /// alpha drops), and the scene object that holds the pool (Ranch.RanchHoofPrints).</summary>
        static void BuildHoofPrints(Transform world)
        {
            const int N = 64;
            var tex = new Texture2D(N, N, TextureFormat.RGBA32, true) { name = "Hoof_Print", wrapMode = TextureWrapMode.Clamp };
            var px = new Color32[N * N];
            // Darker damp-earth tone of a pressed print, multiplied into the ground.
            var dark = new Color(0.5f, 0.44f, 0.38f, 1f);
            float S(float a, float b, float v) { float k = Mathf.Clamp01((v - a) / (b - a)); return k * k * (3f - 2f * k); }
            for (int j = 0; j < N; j++)
                for (int i = 0; i < N; i++)
                {
                    // x across the hoof, y from heel (-1) to toe (+1); the toe end is rounder and a little wider.
                    float x = i / (N - 1f) * 2f - 1f, y = j / (N - 1f) * 2f - 1f;
                    float wide = Mathf.Lerp(0.86f, 1f, (y + 1f) * 0.5f);
                    float r = Mathf.Sqrt((x / wide) * (x / wide) + y * y);
                    float inside = 1f - S(0.84f, 1f, r);
                    if (inside <= 0f) { px[j * N + i] = new Color32(255, 255, 255, 0); continue; }
                    // The hoof wall presses deepest: a darker rim, open between the heel bulbs.
                    float rim = Mathf.Exp(-Mathf.Pow((r - 0.82f) / 0.09f, 2f));
                    if (y < -0.45f) rim *= S(0.12f, 0.38f, Mathf.Abs(x));
                    // The sole is pressed less, and the frog leaves a lighter V from the heels toward the middle.
                    float d = 0.66f + 0.26f * rim;
                    float frogHalf = Mathf.Lerp(0.34f, 0.02f, Mathf.InverseLerp(-0.95f, 0.15f, y));
                    if (y > -0.95f && y < 0.15f && Mathf.Abs(x) < frogHalf) d *= 0.7f;
                    d *= 0.82f + 0.3f * Mathf.PerlinNoise(i * 0.31f + 11f, j * 0.31f + 5f);
                    d = Mathf.Clamp01(d * inside);
                    Color c = Color.Lerp(Color.white, dark, d);
                    px[j * N + i] = new Color32((byte)(c.r * 255f), (byte)(c.g * 255f), (byte)(c.b * 255f), (byte)(d * 255f));
                }
            tex.SetPixels32(px);
            tex.Apply();
            System.IO.Directory.CreateDirectory(Gen + "/Materials");
            AssetDatabase.CreateAsset(tex, Gen + "/Materials/Hoof_Print.asset");
            var m = new Material(Shader.Find("Universal Render Pipeline/Unlit")) { name = "Hoof_Print" };
            m.SetTexture("_BaseMap", tex);
            m.SetColor("_BaseColor", Color.white);
            m.SetFloat("_Surface", 1f);
            m.SetFloat("_Blend", 3f);                                  // URP's Multiply blend mode
            m.SetFloat("_SrcBlend", (float)BlendMode.DstColor);
            m.SetFloat("_DstBlend", (float)BlendMode.Zero);
            m.SetFloat("_SrcBlendAlpha", (float)BlendMode.Zero);
            m.SetFloat("_DstBlendAlpha", (float)BlendMode.One);
            m.SetFloat("_ZWrite", 0f);
            m.SetFloat("_Cull", 0f);
            m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
            m.EnableKeyword("_ALPHAMODULATE_ON");                     // rgb = lerp(white, color, alpha): fades to no change
            m.SetOverrideTag("RenderType", "Transparent");
            m.renderQueue = (int)RenderQueue.Transparent - 50;          // on the ground, before dust and other see-through things
            AssetDatabase.CreateAsset(m, Gen + "/Materials/Hoof_Print.mat");
            var go = new GameObject("HoofPrints");
            go.transform.SetParent(world, false);
            go.AddComponent<Ranch.RanchHoofPrints>().printMat = m;
            Debug.Log("[Ranch] hoof prints ready");
        }
    }
}
