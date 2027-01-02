using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEngine;

namespace Jobs.EditorTools
{
    /// <summary>
    /// Builds the horse cart of the cart driver job (B1812) from Assets/Jobs/Data/horse_cart.json, which
    /// Tools/blender/build_cart.py writes: the body and one wheel, used on both sides. It stands hidden under the scene until
    /// a shift starts (Jobs.HorseCart). The horses' harness is built with their other tack (RanchSceneBuilder.Tack).
    /// Blender's axes (x to the side, y back, z up) become Unity's (-x, z, -y), which turns every triangle over.
    /// </summary>
    public static class CartBuild
    {
        const string Data = "Assets/Jobs/Data/horse_cart.json", Gen = "Assets/Jobs/Generated", Art = "Assets/Ranch/Art/Textures/";

#pragma warning disable 0649
        [Serializable] class Sub { public string mat; public int[] t; }
        [Serializable] class Part { public string name; public float[] v, n, uv; public Sub[] subs; }
        [Serializable] class Spot { public string name; public float x, y, z; }
        [Serializable] class CartFile { public Part[] meshes; public Spot[] spots; public float wheelRadius; }
#pragma warning restore 0649

        static readonly Dictionary<string, (Color color, float smooth, float metal, string tex, float tile)> Looks = new Dictionary<string, (Color, float, float, string, float)>
        {
            // The colors as mixed in Blender, linear; the wood's and leather's are over their textures.
            { "cart_wood", (new Color(0.72f, 0.408f, 0.204f).gamma, 0.30f, 0f, "planks_weathered_diff.jpg", 1.2f) },
            { "cart_paint", (new Color(0.045f, 0.115f, 0.075f).gamma, 0.50f, 0f, null, 1f) },
            { "cart_iron", (new Color(0.05f, 0.05f, 0.055f).gamma, 0.45f, 0.6f, null, 1f) },
            { "cart_tire", (new Color(0.16f, 0.155f, 0.15f).gamma, 0.30f, 0.3f, null, 1f) },
            { "cart_leather", (new Color(0.48f, 0.228f, 0.108f).gamma, 0.36f, 0f, "br_leather_diff.jpg", 2.5f) },
            { "cart_strap", (new Color(0.046f, 0.034f, 0.029f).gamma, 0.24f, 0f, "br_leather_diff.jpg", 4f) },        // as black as the harness
            { "cart_brass", (new Color(0.70f, 0.50f, 0.20f).gamma, 0.62f, 0.9f, null, 1f) },
            { "cart_glass", (new Color(0.85f, 0.80f, 0.62f).gamma, 0.78f, 0f, null, 1f) },
        };

        static Material Look(string name)
        {
            if (!Looks.TryGetValue(name, out var k)) { Debug.LogWarning("[Jobs] cart material unknown: " + name); k = (Color.gray, 0.2f, 0f, null, 1f); }
            string p = $"{Gen}/{name}.mat";
            var m = AssetDatabase.LoadAssetAtPath<Material>(p);
            if (m == null)
            {
                m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = name };
                AssetDatabase.CreateAsset(m, p);
            }
            m.SetColor("_BaseColor", k.color);
            m.SetFloat("_Smoothness", k.smooth);
            m.SetFloat("_Metallic", k.metal);
            if (k.tex != null)
            {
                var t = AssetDatabase.LoadAssetAtPath<Texture2D>(Art + k.tex);
                if (t == null) Debug.LogWarning("[Jobs] cart texture missing: " + k.tex);
                m.SetTexture("_BaseMap", t);
                m.SetTextureScale("_BaseMap", Vector2.one * k.tile);
            }
            EditorUtility.SetDirty(m);
            return m;
        }

        static int[] Turned(int[] t)
        {
            t = (int[])t.Clone();
            for (int i = 0; i < t.Length; i += 3) { int x = t[i + 1]; t[i + 1] = t[i + 2]; t[i + 2] = x; }
            return t;
        }

        static GameObject Build(Part p, Transform under)
        {
            int count = p.v.Length / 3;
            var v = new Vector3[count];
            var n = new Vector3[count];
            var uv = new Vector2[count];
            for (int i = 0; i < count; i++)
            {
                v[i] = new Vector3(-p.v[3 * i], p.v[3 * i + 2], -p.v[3 * i + 1]);
                n[i] = new Vector3(-p.n[3 * i], p.n[3 * i + 2], -p.n[3 * i + 1]);
                uv[i] = new Vector2(p.uv[2 * i], p.uv[2 * i + 1]);
            }
            var mesh = new Mesh { name = "Cart" + p.name, vertices = v, normals = n, uv = uv, subMeshCount = p.subs.Length };
            if (count > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
            var mats = new Material[p.subs.Length];
            for (int s = 0; s < p.subs.Length; s++)
            {
                mesh.SetTriangles(Turned(p.subs[s].t), s);
                mats[s] = Look(p.subs[s].mat);
            }
            mesh.RecalculateBounds();
            mesh.RecalculateTangents();
            string path = $"{Gen}/Cart{p.name}.asset";
            AssetDatabase.DeleteAsset(path);
            AssetDatabase.CreateAsset(mesh, path);
            var go = new GameObject(p.name);
            go.transform.SetParent(under, false);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            go.AddComponent<MeshRenderer>().sharedMaterials = mats;
            return go;
        }

        public static void AddToScene(Transform world)
        {
            foreach (var c in UnityEngine.Object.FindObjectsByType<HorseCart>(FindObjectsInactive.Include, FindObjectsSortMode.None)) UnityEngine.Object.DestroyImmediate(c.gameObject);
            var file = JsonUtility.FromJson<CartFile>(File.ReadAllText(Path.GetFullPath(Data)));
            if (!AssetDatabase.IsValidFolder(Gen)) AssetDatabase.CreateFolder("Assets/Jobs", "Generated");
            var spots = new Dictionary<string, Vector3>();
            foreach (var s in file.spots) spots[s.name] = new Vector3(-s.x, s.z, -s.y);
            var root = new GameObject("HorseCart");
            root.transform.SetParent(world, true);
            var cart = root.AddComponent<HorseCart>();
            foreach (var p in file.meshes)
            {
                if (p.name != "Wheel") { Build(p, root.transform); continue; }
                float out_ = Mathf.Abs(spots["wheel"].x);
                var r = Build(p, root.transform);
                r.name = "WheelR";
                r.transform.localPosition = new Vector3(out_, file.wheelRadius, 0f);
                var l = UnityEngine.Object.Instantiate(r, root.transform);
                l.name = "WheelL";
                l.transform.localPosition = new Vector3(-out_, file.wheelRadius, 0f);
                l.transform.localRotation = Quaternion.Euler(0f, 180f, 0f);
                cart.wheelR = r.transform;
                cart.wheelL = l.transform;
                cart.halfTrack = out_;
            }
            cart.wheelRadius = file.wheelRadius;
            cart.seat = spots["seat"];
            cart.foot = spots["foot"];
            cart.passenger = spots["passenger"];
            cart.rest = spots["rest"];
            root.SetActive(false);
            AssetDatabase.SaveAssets();
            Debug.Log($"[Jobs] horse cart built: {file.meshes.Length} parts, seat {cart.seat}, wheels {file.wheelRadius} m");
        }
    }
}
