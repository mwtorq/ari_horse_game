using UnityEditor;
using UnityEngine;

namespace Jobs.EditorTools
{
    /// <summary>Team banners for the stadium's fan shop (B748): a steel pole by the stadium wall with a cloth banner in
    /// the home team's colors hung from a short arm above the tent roofs, so the stall no longer stands against a bare wall.</summary>
    public static class JobsBanners
    {
        const string Gen = "Assets/Jobs/Generated";
        static Material steel, navy, red, gold, white;

        static Material Mat(string name, Color c, float smooth, float metal = 0f)
        {
            string p = $"{Gen}/{name}.mat";
            var m = AssetDatabase.LoadAssetAtPath<Material>(p);
            if (m == null)
            {
                if (!AssetDatabase.IsValidFolder(Gen)) AssetDatabase.CreateFolder("Assets/Jobs", "Generated");
                m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = name };
                AssetDatabase.CreateAsset(m, p);
            }
            m.SetColor("_BaseColor", c);
            m.SetFloat("_Smoothness", smooth);
            m.SetFloat("_Metallic", metal);
            EditorUtility.SetDirty(m);
            return m;
        }

        static void Ensure()
        {
            if (steel != null && navy != null) return;
            steel = Mat("JobsBannerSteel", new Color(0.32f, 0.33f, 0.35f), 0.45f, 0.6f);
            navy = Mat("JobsBannerNavy", new Color(0.09f, 0.14f, 0.32f), 0.18f);
            red = Mat("JobsBannerRed", new Color(0.55f, 0.09f, 0.08f), 0.18f);
            gold = Mat("JobsBannerGold", new Color(0.86f, 0.66f, 0.22f), 0.22f);
            white = Mat("JobsBannerWhite", new Color(0.86f, 0.85f, 0.8f), 0.18f);
        }

        static GameObject Part(PrimitiveType type, Transform parent, Vector3 pos, Vector3 scale, Material m, bool keepCollider = false)
        {
            var g = GameObject.CreatePrimitive(type);
            g.transform.SetParent(parent, false);
            g.transform.localPosition = pos;
            g.transform.localScale = scale;
            if (!keepCollider) Object.DestroyImmediate(g.GetComponent<Collider>());
            var r = g.GetComponent<MeshRenderer>();
            r.sharedMaterial = m;
            if (type != PrimitiveType.Cylinder) r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.On;
            return g;
        }

        /// <summary>One banner pole at <paramref name="at"/>; the cloth faces local +z (out to the street).
        /// Style 0: navy with a gold band; style 1: red with a white band.</summary>
        public static GameObject Make(Transform parent, Vector3 at, float yaw, int style)
        {
            Ensure();
            var root = new GameObject("TeamBanner").transform;
            root.SetParent(parent, false);
            root.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            Material cloth = style == 0 ? navy : red, band = style == 0 ? gold : white;
            Part(PrimitiveType.Cylinder, root, new Vector3(0f, 3.7f, 0f), new Vector3(0.1f, 3.7f, 0.1f), steel, true);      // 7.4 m pole
            Part(PrimitiveType.Cube, root, new Vector3(0f, 0.04f, 0f), new Vector3(0.36f, 0.08f, 0.36f), steel);              // base plate
            Part(PrimitiveType.Cylinder, root, new Vector3(0.62f, 7.1f, 0.06f), new Vector3(0.05f, 0.62f, 0.05f), steel)
                .transform.localRotation = Quaternion.Euler(0f, 0f, 90f);                                                       // arm
            Part(PrimitiveType.Cube, root, new Vector3(0.66f, 5.7f, 0.06f), new Vector3(1.1f, 2.8f, 0.03f), cloth);          // cloth
            Part(PrimitiveType.Cube, root, new Vector3(0.66f, 6.15f, 0.085f), new Vector3(1.1f, 0.34f, 0.01f), band);        // band
            Part(PrimitiveType.Cube, root, new Vector3(0.66f, 4.7f, 0.085f), new Vector3(1.1f, 0.12f, 0.01f), band);         // hem stripe
            Part(PrimitiveType.Cube, root, new Vector3(0.66f, 4.29f, 0.06f), new Vector3(1.14f, 0.05f, 0.05f), steel);       // bottom rod
            return root.gameObject;
        }
    }
}
