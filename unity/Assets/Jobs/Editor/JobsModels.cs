using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace Jobs.EditorTools
{
    /// <summary>
    /// Places the Blender-built models of Assets/Jobs/Resources/JobTools (Tools/world/build_job_tools.py) in the scene at
    /// build time, with materials saved under Assets/Jobs/Generated (B1984: the hay bales and the fan stall's goods were
    /// plain shapes). A material is picked by the name the model gives it ("jt_hay", "jt_jersey_navy" ...): the tools'
    /// textures (Resources/JobTools/Tex) under a color, all matte. JobTask.Stuff does the same at run time for tools in the hand.
    /// </summary>
    static class JobsModels
    {
        const string Dir = "Assets/Jobs/Resources/JobTools/", Gen = "Assets/Jobs/Generated";
        static readonly Dictionary<string, Material> made = new Dictionary<string, Material>();

        // kind (in the order they are tried), picture, color over it, smoothness, metal
        static readonly (string kind, string picture, Color tint, float smooth, float metal)[] Kinds =
        {
            ("hay_dark", "hay", new Color(0.93f, 0.83f, 0.6f), 0.03f, 0f),       // build 3710 read olive green: warmed toward dry straw; build 3757: the darker flakes read as wide brown bands, now only a shade apart
            ("hay", "hay", new Color(1f, 0.91f, 0.70f), 0.03f, 0f),
            ("twine", "twine", Color.white, 0.05f, 0f),
            ("jersey_in", "cloth", new Color(0.5f, 0.5f, 0.52f), 0.06f, 0f),
            ("jersey_navy", "cloth", new Color(0.1f, 0.14f, 0.34f), 0.08f, 0f),
            ("jersey_red", "cloth", new Color(0.66f, 0.1f, 0.1f), 0.08f, 0f),
            ("trim_gold", "cloth", new Color(0.95f, 0.72f, 0.16f), 0.08f, 0f),
            ("trim_white", "cloth", new Color(0.95f, 0.94f, 0.9f), 0.08f, 0f),
            ("ball_white", null, new Color(0.86f, 0.86f, 0.84f), 0.35f, 0f),
            ("ball_black", null, new Color(0.06f, 0.06f, 0.07f), 0.35f, 0f),
            ("ball_gold", null, new Color(0.86f, 0.66f, 0.16f), 0.35f, 0f),
            ("steel", "steel", Color.white, 0.45f, 0.8f),
            ("iron", "steel", new Color(0.3f, 0.3f, 0.32f), 0.35f, 0.7f),          // the anvil's dark body (its face is steel)
            ("stump", "wood_dark", Color.white, 0.1f, 0f),
            ("crate", "wood_crate", Color.white, 0.12f, 0f),
            ("endgrain", "wood_handle", new Color(0.8f, 0.72f, 0.6f), 0.1f, 0f),
            ("bark", "bark", new Color(0.5f, 0.38f, 0.27f), 0.04f, 0f),          // the fallen branch (Poly Haven bark_brown_02, as on the generated trees)
            ("leaf_dry", null, new Color(0.3f, 0.19f, 0.08f), 0.06f, 0f),
            ("sack_print", "cloth", new Color(0.18f, 0.34f, 0.18f), 0.12f, 0f),   // the feed sacks' printed band (before "sack", which it contains)
            ("sack", "cloth", new Color(0.78f, 0.75f, 0.66f), 0.14f, 0f),        // woven plastic feed sacks
            ("pallet", "wood_crate", new Color(0.85f, 0.78f, 0.66f), 0.08f, 0f),
            ("saddle", "leather", new Color(0.32f, 0.3f, 0.28f), 0.3f, 0f),        // the police saddle's black leather, oiled
            ("pad", "cloth", new Color(0.12f, 0.15f, 0.34f), 0.05f, 0f),           // its navy saddle pad
            ("chalkboard", null, new Color(0.07f, 0.09f, 0.08f), 0.08f, 0f),        // the pony rides' sandwich board (before "chalk")
            ("chalk", null, new Color(0.82f, 0.82f, 0.78f), 0.02f, 0f),
            ("rubber", null, new Color(0.05f, 0.05f, 0.05f), 0.15f, 0f),            // the mounting block's tread mats
            ("galv", "galv", Color.white, 0.4f, 0.75f),                             // the galvanized pail
            ("water", null, new Color(0.16f, 0.25f, 0.3f), 0.92f, 0f),
            ("wood", "wood_handle", Color.white, 0.1f, 0f),                        // plain wood (the saddle stand); last, as other kinds' names hold it
        };

        static Material Stuff(string name)
        {
            name = (name ?? "").ToLowerInvariant();
            foreach (var k in Kinds)
            {
                if (!name.Contains(k.kind)) continue;
                if (made.TryGetValue(k.kind, out var have) && have != null) return have;
                string p = $"{Gen}/JobsModel_{k.kind}.mat";
                var m = AssetDatabase.LoadAssetAtPath<Material>(p);
                if (m == null)
                {
                    if (!AssetDatabase.IsValidFolder(Gen)) AssetDatabase.CreateFolder("Assets/Jobs", "Generated");
                    m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "JobsModel_" + k.kind };
                    AssetDatabase.CreateAsset(m, p);
                }
                var tex = k.picture != null ? AssetDatabase.LoadAssetAtPath<Texture2D>($"{Dir}Tex/{k.picture}.jpg") : null;
                if (tex != null) m.SetTexture("_BaseMap", tex);
                m.SetColor("_BaseColor", k.tint);
                m.SetFloat("_Smoothness", k.smooth);
                m.SetFloat("_Metallic", k.metal);
                EditorUtility.SetDirty(m);
                made[k.kind] = m;
                return m;
            }
            return null;
        }

        /// <summary>Is the model there (so a caller can keep its plain stand-in when it is not)?</summary>
        public static bool Has(string model) => AssetDatabase.LoadAssetAtPath<GameObject>(Dir + model + ".fbx") != null;

        /// <summary>A copy of the model under <paramref name="parent"/> at a local place, wearing saved materials. No colliders.</summary>
        public static GameObject Place(string model, Transform parent, Vector3 localPos, Quaternion localRot, bool shadows = true)
        {
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>(Dir + model + ".fbx");
            if (prefab == null) { Debug.LogWarning("[Jobs] model missing: " + model); return null; }
            var holder = new GameObject(model);
            holder.transform.SetParent(parent, false);
            holder.transform.localPosition = localPos;
            holder.transform.localRotation = localRot;
            var go = Object.Instantiate(prefab, holder.transform);
            go.name = model + "Mesh";
            go.transform.localPosition = Vector3.zero;
            foreach (var c in go.GetComponentsInChildren<Collider>(true)) Object.DestroyImmediate(c);
            foreach (var r in go.GetComponentsInChildren<Renderer>(true))
            {
                var ms = r.sharedMaterials;
                for (int i = 0; i < ms.Length; i++) { var m = Stuff(ms[i] != null ? ms[i].name : ""); if (m != null) ms[i] = m; }
                r.sharedMaterials = ms;
                if (!shadows) r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                GameObjectUtility.SetStaticEditorFlags(r.gameObject, StaticEditorFlags.BatchingStatic);
            }
            return holder;
        }
    }
}
