using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace Ranch.EditorTools
{
    public static partial class RanchSceneBuilder
    {
        /// <summary>The shared hoof dust (B785): a soft round puff texture, an unlit see-through material and the
        /// scene object that holds the pool (Ranch.RanchHoofDust).</summary>
        static void BuildHoofDust(Transform world)
        {
            const int N = 64;
            var tex = new Texture2D(N, N, TextureFormat.RGBA32, false) { name = "Hoof_Dust", wrapMode = TextureWrapMode.Clamp };
            var px = new Color32[N * N];
            for (int j = 0; j < N; j++)
                for (int i = 0; i < N; i++)
                {
                    float dx = i / (N - 1f) * 2f - 1f, dy = j / (N - 1f) * 2f - 1f;
                    float a = Mathf.Clamp01(1f - Mathf.Sqrt(dx * dx + dy * dy));
                    a = a * a * (0.7f + 0.3f * Mathf.PerlinNoise(i * 0.18f + 3f, j * 0.18f + 7f));
                    px[j * N + i] = new Color32(255, 255, 255, (byte)(a * 255f));
                }
            tex.SetPixels32(px);
            tex.Apply();
            System.IO.Directory.CreateDirectory(Gen + "/Materials");
            AssetDatabase.CreateAsset(tex, Gen + "/Materials/Hoof_Dust.asset");
            var m = new Material(Shader.Find("Universal Render Pipeline/Unlit")) { name = "Hoof_Dust" };
            m.SetTexture("_BaseMap", tex);
            m.SetColor("_BaseColor", new Color(0.82f, 0.75f, 0.64f, 0.5f));
            m.SetFloat("_Surface", 1f);
            m.SetFloat("_Blend", 0f);
            m.SetFloat("_SrcBlend", (float)BlendMode.SrcAlpha);
            m.SetFloat("_DstBlend", (float)BlendMode.OneMinusSrcAlpha);
            m.SetFloat("_ZWrite", 0f);
            m.SetFloat("_Cull", 0f);
            m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
            m.SetOverrideTag("RenderType", "Transparent");
            m.renderQueue = (int)RenderQueue.Transparent;
            AssetDatabase.CreateAsset(m, Gen + "/Materials/Hoof_Dust.mat");
            var go = new GameObject("HoofDust");
            go.transform.SetParent(world, false);
            go.AddComponent<Ranch.RanchHoofDust>().dustMat = m;
            Debug.Log("[Ranch] hoof dust ready");
        }
    }
}
