using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace Opening.EditorTools
{
    /// <summary>
    /// Builds the opening's apartment prefab (Resources/OpeningGen/ApartmentSet.prefab) from the Blender output
    /// in Assets/Opening/Art (Tools/opening/build_apartment.py): URP materials from apartment.json, the room,
    /// the pink phone and the marker points. Called by the ranch scene build (by name, so neither needs the
    /// other), which also renders CI screenshots of the set with the player's rider on the couch.
    /// </summary>
    public static class OpeningSetBuilder
    {
        const string Art = "Assets/Opening/Art";
        const string Gen = "Assets/Opening/Resources/OpeningGen";
        const string MatDir = "Assets/Opening/Resources/OpeningGen/Materials";

        [Serializable] class MatSpec
        {
            public string name, baseMap, normalMap, msMap, aoMap;
            public float[] color, emission;
            public float smoothness, metallic, alphaClip;
            public bool transparent, doubleSided, unlit;
        }
        [Serializable] class Markers
        {
            public float[] seat, facing, lamp, window, windowLightDir, camOts, camOtsLook, camWide, camWideLook,
                camWindow, camWindowLook, roomMin, roomMax;
        }
        [Serializable] class PhoneSpec { public float width, height, thickness; }
        [Serializable] class SetFile { public MatSpec[] materials; public Markers markers; public PhoneSpec phone; }
        [Serializable] class CarFile { public MatSpec[] materials; public float wheelRadius; }

        /// <summary>Ranch scene build hook: the prefab, then screenshots next to the ranch's (-ranchScreenshot).</summary>
        public static void BuildAndShoot()
        {
            Build();
            string shot = null;
            var args = Environment.GetCommandLineArgs();
            for (int i = 0; i < args.Length - 1; i++) if (args[i] == "-ranchScreenshot") shot = args[i + 1];
            string dir = shot != null ? Path.GetDirectoryName(Path.GetFullPath(shot)) : Path.GetFullPath("../build/screenshots");
            try { Shots(dir); }
            catch (Exception e) { Debug.LogWarning("[Opening] shots skipped: " + e); }
        }

        [MenuItem("Ranch/Build Opening Set")]
        public static void BuildMenu() => Build();

        public static void Build()
        {
            string json = Path.GetFullPath(Art + "/apartment.json");
            if (!File.Exists(json)) { Debug.LogWarning("[Opening] no apartment.json; the opening keeps its painted panels"); return; }
            var file = JsonUtility.FromJson<SetFile>(File.ReadAllText(json));
            if (AssetDatabase.IsValidFolder(Gen)) AssetDatabase.DeleteAsset(Gen);
            AssetDatabase.CreateFolder("Assets/Opening/Resources", "OpeningGen");
            AssetDatabase.CreateFolder(Gen, "Materials");

            var mats = new Dictionary<string, Material>();
            foreach (var s in file.materials) mats[s.name] = CreateMaterial(s);
            // The hanging frame came with the store's sample card ("Ray Homes", grey) as its picture: hang a print
            // of the city view instead, cropped to its square.
            if (mats.TryGetValue("PH_hanging_picture_frame_01_artwork", out var art))
            {
                var city = Tex("Apt_CityView_col.jpg");
                if (city != null)
                {
                    float sq = city.height / (float)city.width;
                    art.SetTexture("_BaseMap", city);
                    art.SetTextureScale("_BaseMap", new Vector2(sq * 0.8f, 0.8f));
                    art.SetTextureOffset("_BaseMap", new Vector2(0.5f - sq * 0.4f, 0.12f));
                    art.SetTexture("_MetallicGlossMap", null);
                    art.DisableKeyword("_METALLICSPECGLOSSMAP");
                    EditorUtility.SetDirty(art);
                }
            }

            var rootGo = new GameObject("ApartmentSet");
            var set = rootGo.AddComponent<ApartmentSet>();
            var room = Instance("Apartment", mats, rootGo.transform);
            var phone = Instance("PinkPhone", mats, rootGo.transform);
            if (room == null || phone == null) { UnityEngine.Object.DestroyImmediate(rootGo); return; }
            foreach (var r in room.GetComponentsInChildren<Renderer>(true))
            {
                if (r.gameObject.name.StartsWith("CityView") || r.gameObject.name.StartsWith("Glass"))
                {
                    r.shadowCastingMode = ShadowCastingMode.Off;
                    r.receiveShadows = false;
                }
                // The window glass keeps its sky reflection but not hard glints of the room's lamps, which read as
                // bright dots floating over the city (B1150).
                if (r.gameObject.name.StartsWith("Glass"))
                    foreach (var gm in r.sharedMaterials)
                        if (gm != null && gm.HasProperty("_SpecularHighlights")) { gm.SetFloat("_SpecularHighlights", 0f); gm.EnableKeyword("_SPECULARHIGHLIGHTS_OFF"); }
                if (r.gameObject.name.StartsWith("Lamp")) r.shadowCastingMode = ShadowCastingMode.Off;
            }
            // The phone's parts move as one: put the case, screen and lens under one pivot at the case centre.
            var pivot = new GameObject("PinkPhone").transform;
            pivot.SetParent(rootGo.transform, false);
            foreach (Transform ch in new List<Transform>(Children(phone.transform))) ch.SetParent(pivot, true);
            UnityEngine.Object.DestroyImmediate(phone);
            set.phone = pivot;
            var screen = pivot.Find("PhoneScreen");
            set.phoneScreen = screen != null ? screen.GetComponent<Renderer>() : null;
            if (set.phoneScreen != null)
            {
                set.phoneScreen.shadowCastingMode = ShadowCastingMode.Off;
                // Stand the screen a little prouder of the case (0.6 mm in the model) so the two never z-fight.
                var st = set.phoneScreen.transform;
                st.position += pivot.forward * 0.0008f;
                // The model's screen quad faces into the case (its normals were flipped once too often), so it was
                // culled and only the pink case showed. Draw it from both sides; its UVs read right from the front.
                var sm = set.phoneScreen.sharedMaterial;
                if (sm != null && sm.HasProperty("_Cull")) { sm.SetFloat("_Cull", (float)CullMode.Off); EditorUtility.SetDirty(sm); }
            }
            foreach (var r in pivot.GetComponentsInChildren<Renderer>(true)) r.shadowCastingMode = ShadowCastingMode.Off;

            WallPhotos(rootGo.transform, file.markers);
            ContactShades(rootGo.transform, room);

            var m = file.markers;
            set.seat = V(m.seat); set.facing = V(m.facing); set.lamp = V(m.lamp); set.window = V(m.window);
            set.windowLightDir = V(m.windowLightDir); set.camOts = V(m.camOts); set.camOtsLook = V(m.camOtsLook);
            set.camWide = V(m.camWide); set.camWideLook = V(m.camWideLook); set.camWindow = V(m.camWindow);
            set.camWindowLook = V(m.camWindowLook);
            if (file.phone != null) { set.phoneWidth = file.phone.width; set.phoneHeight = file.phone.height; set.phoneThickness = file.phone.thickness; }

            PrefabUtility.SaveAsPrefabAsset(rootGo, Gen + "/ApartmentSet.prefab");
            UnityEngine.Object.DestroyImmediate(rootGo);
            AssetDatabase.SaveAssets();
            Debug.Log($"[Opening] apartment set built: {file.materials.Length} materials");
            try { BuildCar(); }
            catch (Exception e) { Debug.LogWarning("[Opening] car not built: " + e); }
            try { OpeningTearBaker.Bake(); }
            catch (Exception e) { Debug.LogWarning("[Opening] tears not baked: " + e); }
        }

        /// <summary>The family car for the drive to the farm (Tools/opening/build_car.py): Resources/OpeningGen/Car.</summary>
        static void BuildCar()
        {
            string json = Path.GetFullPath(Art + "/car.json");
            if (!File.Exists(json)) { Debug.LogWarning("[Opening] no car.json; the opening ends with the flight only"); return; }
            var file = JsonUtility.FromJson<CarFile>(File.ReadAllText(json));
            var mats = new Dictionary<string, Material>();
            foreach (var s in file.materials) mats[s.name] = CreateMaterial(s);
            var rootGo = new GameObject("Car");
            var model = Instance("Car", mats, rootGo.transform);
            if (model == null) { UnityEngine.Object.DestroyImmediate(rootGo); return; }
            foreach (Transform ch in new List<Transform>(Children(model.transform))) ch.SetParent(rootGo.transform, true);
            UnityEngine.Object.DestroyImmediate(model);
            var car = rootGo.AddComponent<OpeningCar>();
            var wheels = new List<Transform>();
            foreach (Transform ch in rootGo.transform) if (ch.name.StartsWith("Wheel_")) wheels.Add(ch);
            wheels.Sort((a, b) => string.CompareOrdinal(a.name, b.name));          // FL, FR, RL, RR
            car.wheels = wheels.ToArray();
            car.front = wheels.ConvertAll(w => w.name.StartsWith("Wheel_F")).ToArray();
            if (file.wheelRadius > 0.05f) car.wheelRadius = file.wheelRadius;
            float zf = 0f, zr = 0f, xl = 0f, xr = 0f; int nf = 0, nr = 0, nl = 0, nrt = 0;
            foreach (var w in wheels)
            {
                var p = w.localPosition;
                if (w.name.StartsWith("Wheel_F")) { zf += p.z; nf++; } else { zr += p.z; nr++; }
                if (w.name.EndsWith("L")) { xl += p.x; nl++; } else { xr += p.x; nrt++; }
            }
            if (nf > 0 && nr > 0) car.wheelbase = Mathf.Abs(zf / nf - zr / nr);
            if (nl > 0 && nrt > 0) car.track = Mathf.Abs(xl / nl - xr / nrt);
            foreach (var r in rootGo.GetComponentsInChildren<Renderer>(true))
                if (r.gameObject.name.StartsWith("CarGlass")) { r.shadowCastingMode = ShadowCastingMode.Off; r.receiveShadows = false; }
            GroundShadow(rootGo.transform, wheels, car.wheelRadius, car.track, car.wheelbase);
            Dust(rootGo.transform, wheels, car.wheelRadius, car.track);
            PrefabUtility.SaveAsPrefabAsset(rootGo, Gen + "/Car.prefab");
            UnityEngine.Object.DestroyImmediate(rootGo);
            AssetDatabase.SaveAssets();
            Debug.Log($"[Opening] car built: {wheels.Count} wheels, wheelbase {car.wheelbase:0.00} m, track {car.track:0.00} m, front wheel z {(nf > 0 ? zf / nf : 0f):0.00}");
        }

        /// <summary>Soft dark patches on the floor under the furniture (the lamp and the window light throw no
        /// shadow under the couch, tables, chair or shelves, so they looked set on the floor, not standing on
        /// it). One patch per piece, sized from its footprint, 1.5 cm above its lowest point.</summary>
        static void ContactShades(Transform root, GameObject room)
        {
            const int N = 96;
            var tex = new Texture2D(N, N, TextureFormat.RGBA32, false) { name = "Apt_ContactShade", wrapMode = TextureWrapMode.Clamp };
            var px = new Color32[N * N];
            for (int j = 0; j < N; j++)
                for (int i = 0; i < N; i++)
                {
                    float u = Mathf.Abs(i / (N - 1f) * 2f - 1f), v = Mathf.Abs(j / (N - 1f) * 2f - 1f);
                    float a = Mathf.SmoothStep(1f, 0f, Mathf.InverseLerp(0.5f, 1f, u)) * Mathf.SmoothStep(1f, 0f, Mathf.InverseLerp(0.5f, 1f, v));
                    px[j * N + i] = new Color32(0, 0, 0, (byte)(a * 150f));
                }
            tex.SetPixels32(px); tex.Apply();
            AssetDatabase.CreateAsset(tex, Gen + "/Materials/Apt_ContactShade.asset");
            var m = new Material(Shader.Find("Universal Render Pipeline/Unlit")) { name = "Apt_ContactShade" };
            m.SetTexture("_BaseMap", tex);
            m.SetColor("_BaseColor", Color.white);
            m.SetFloat("_Surface", 1f); m.SetFloat("_Blend", 0f);
            m.SetFloat("_SrcBlend", (float)BlendMode.SrcAlpha); m.SetFloat("_DstBlend", (float)BlendMode.OneMinusSrcAlpha);
            m.SetFloat("_ZWrite", 0f);
            m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
            m.SetOverrideTag("RenderType", "Transparent");
            m.renderQueue = (int)RenderQueue.Transparent - 10;
            AssetDatabase.CreateAsset(m, Gen + "/Materials/Apt_ContactShade.mat");

            // Pieces by their materials: the couch (fabric, cushions, legs) is one piece, each asset another;
            // every moving box is its own.
            var groups = new Dictionary<string, Bounds>();
            float floor = float.MaxValue;
            foreach (var r in room.GetComponentsInChildren<Renderer>(true))
            {
                var mat = r.sharedMaterial;
                string n = mat != null ? mat.name : "";
                if (n == "Apt_Floor") floor = Mathf.Min(floor, r.bounds.max.y);
                string key = n == "Apt_SofaFabric" || n == "Apt_LegWood" || n.StartsWith("Apt_PillowFabric") ? "couch"
                           : n.StartsWith("PH_modern_arm_chair_01") ? "chair"
                           : n == "PH_side_table_01" || n == "PH_modern_coffee_table_01" || n == "PH_wooden_display_shelves_01" ? n
                           : n == "PH_potted_plant_02_pot" ? "plant"
                           : n == "PH_cardboard_box_01" ? "box " + r.GetInstanceID() : null;
                if (key == null) continue;
                if (groups.TryGetValue(key, out var b)) { b.Encapsulate(r.bounds); groups[key] = b; }
                else groups[key] = r.bounds;
            }
            int made = 0;
            foreach (var kv in groups)
            {
                var b = kv.Value;
                // Only what stands on the floor or the rug (not the box on the shelf).
                if (floor < float.MaxValue && b.min.y > floor + 0.12f) continue;
                var q = GameObject.CreatePrimitive(PrimitiveType.Quad);
                UnityEngine.Object.DestroyImmediate(q.GetComponent<Collider>());
                q.name = "ContactShade_" + kv.Key.Split(' ')[0];
                q.transform.SetParent(root, true);
                q.transform.position = new Vector3(b.center.x, b.min.y + 0.015f, b.center.z);
                q.transform.rotation = Quaternion.Euler(90f, 0f, 0f);
                q.transform.localScale = new Vector3(b.size.x * 1.22f + 0.1f, b.size.z * 1.22f + 0.1f, 1f);
                var mr = q.GetComponent<MeshRenderer>();
                mr.sharedMaterial = m;
                mr.shadowCastingMode = ShadowCastingMode.Off; mr.receiveShadows = false;
                made++;
            }
            Debug.Log($"[Opening] contact shades under {made} pieces, floor at {floor:0.000}");
        }

        /// <summary>Framed prints of Nina's farm on the wall behind the couch (it was a bare dark wall in the face
        /// shots): the farm as it was, and her first lesson at five. Dark wood frames with a cream mat.</summary>
        static void WallPhotos(Transform root, Markers m)
        {
            float wallZ = m.roomMax != null && m.roomMax.Length >= 3 ? m.roomMax[2] - 0.012f : 3.39f;
            var wood = SavedMat("Frame_Wood", new Color(0.16f, 0.1f, 0.06f), 0.35f, null);
            var mat = SavedMat("Frame_Mat", new Color(0.86f, 0.83f, 0.76f), 0.1f, null);
            Print(root, "then", new Vector3(-0.55f, 1.6f, wallZ), 0.78f, 0.52f, wood, mat);
            Print(root, "lesson", new Vector3(0.38f, 1.5f, wallZ), 0.46f, 0.32f, wood, mat);
            // A black-and-white print of the skyline on the long wall by the lamp, which was bare in the wide shot
            // (B1151). Made from the game's own rendered city view (Tools/opening/build_nyc_view.py).
            float sideX = m.roomMax != null && m.roomMax.Length >= 3 ? m.roomMax[0] - 0.012f : 2.69f;
            var black = SavedMat("Frame_Black", new Color(0.035f, 0.033f, 0.03f), 0.3f, null);
            var g = Print(root, "skyline", new Vector3(sideX, 1.6f, 1.55f), 0.95f, 0.56f, black, mat);
            if (g != null) g.localRotation = Quaternion.Euler(0f, 90f, 0f);    // its face (-z) toward the room (-x)
        }

        static Transform Print(Transform root, string photo, Vector3 at, float w, float h, Material wood, Material mat)
        {
            var tex = Resources.Load<Texture2D>("Opening/" + photo);
            if (tex == null) { Debug.LogWarning("[Opening] no photo " + photo + " for the wall"); return null; }
            var pic = SavedMat("Print_" + photo, Color.white, 0.25f, tex);
            // Crop the wide painting to the frame's shape, centred.
            float want = (w - 0.12f) / (h - 0.12f), have = tex.width / (float)tex.height;
            if (have > want) { pic.SetTextureScale("_BaseMap", new Vector2(want / have, 1f)); pic.SetTextureOffset("_BaseMap", new Vector2((1f - want / have) * 0.5f, 0f)); }
            EditorUtility.SetDirty(pic);
            var g = new GameObject("WallPrint_" + photo).transform;
            g.SetParent(root, false);
            g.localPosition = at;
            var frame = GameObject.CreatePrimitive(PrimitiveType.Cube);
            UnityEngine.Object.DestroyImmediate(frame.GetComponent<Collider>());
            frame.name = "Frame"; frame.transform.SetParent(g, false);
            frame.transform.localScale = new Vector3(w, h, 0.025f);
            frame.transform.localPosition = new Vector3(0f, 0f, -0.0125f);
            frame.GetComponent<Renderer>().sharedMaterial = wood;
            Quad(g, "Mat", w - 0.05f, h - 0.05f, -0.029f, mat);      // 4 mm steps: 0.5 mm z-fought at a slant
            Quad(g, "Photo", w - 0.12f, h - 0.12f, -0.033f, pic);
            return g;
        }

        static void Quad(Transform parent, string name, float w, float h, float z, Material m)
        {
            var q = GameObject.CreatePrimitive(PrimitiveType.Quad);       // faces -z: into the room
            UnityEngine.Object.DestroyImmediate(q.GetComponent<Collider>());
            q.name = name; q.transform.SetParent(parent, false);
            q.transform.localPosition = new Vector3(0f, 0f, z);
            q.transform.localScale = new Vector3(w, h, 1f);
            var r = q.GetComponent<Renderer>();
            r.sharedMaterial = m;
            r.shadowCastingMode = ShadowCastingMode.Off;
        }

        /// <summary>A soft dark patch on the ground under the car, the shade a real car throws on the gravel
        /// under itself even where the sun's shadow misses (without it the car looked set on the drive, not
        /// standing on it). A flat quad 2 cm above the tyres' contact line, with a blurred-rectangle alpha.</summary>
        static void GroundShadow(Transform root, List<Transform> wheels, float radius, float track, float wheelbase)
        {
            if (wheels.Count == 0) return;
            Vector3 mid = Vector3.zero; float y = 0f;
            foreach (var w in wheels) { mid += w.localPosition; y += w.localPosition.y; }
            mid /= wheels.Count; y = y / wheels.Count - radius + 0.02f;
            const int N = 128;
            var tex = new Texture2D(N, N, TextureFormat.RGBA32, false) { name = "Car_GroundShadow", wrapMode = TextureWrapMode.Clamp };
            var px = new Color32[N * N];
            for (int j = 0; j < N; j++)
                for (int i = 0; i < N; i++)
                {
                    float u = Mathf.Abs(i / (N - 1f) * 2f - 1f), v = Mathf.Abs(j / (N - 1f) * 2f - 1f);
                    float a = Mathf.SmoothStep(1f, 0f, Mathf.InverseLerp(0.55f, 1f, u)) * Mathf.SmoothStep(1f, 0f, Mathf.InverseLerp(0.7f, 1f, v));
                    px[j * N + i] = new Color32(0, 0, 0, (byte)(a * 170f));
                }
            tex.SetPixels32(px); tex.Apply();
            AssetDatabase.CreateAsset(tex, Gen + "/Materials/Car_GroundShadow.asset");
            var m = new Material(Shader.Find("Universal Render Pipeline/Unlit")) { name = "Car_GroundShadow" };
            m.SetTexture("_BaseMap", tex);
            m.SetColor("_BaseColor", Color.white);
            m.SetFloat("_Surface", 1f); m.SetFloat("_Blend", 0f);
            m.SetFloat("_SrcBlend", (float)BlendMode.SrcAlpha); m.SetFloat("_DstBlend", (float)BlendMode.OneMinusSrcAlpha);
            m.SetFloat("_ZWrite", 0f);
            m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
            m.SetOverrideTag("RenderType", "Transparent");
            m.renderQueue = (int)RenderQueue.Transparent - 10;
            AssetDatabase.CreateAsset(m, Gen + "/Materials/Car_GroundShadow.mat");
            var q = GameObject.CreatePrimitive(PrimitiveType.Quad);
            UnityEngine.Object.DestroyImmediate(q.GetComponent<Collider>());
            q.name = "GroundShadow";
            q.transform.SetParent(root, false);
            q.transform.localPosition = new Vector3(mid.x, y, mid.z);
            q.transform.localRotation = Quaternion.Euler(90f, 0f, 0f);       // faces up
            q.transform.localScale = new Vector3(Mathf.Max(track, 1.2f) + 0.55f, Mathf.Max(wheelbase, 2f) + 1.5f, 1f);
            var r = q.GetComponent<MeshRenderer>();
            r.sharedMaterial = m;
            r.shadowCastingMode = ShadowCastingMode.Off; r.receiveShadows = false;
        }

        /// <summary>The dust puff material and where the dust starts (behind the rear tyres) for OpeningCar's
        /// own puffs: a soft round texture on URP/Unlit, transparent.</summary>
        static void Dust(Transform root, List<Transform> wheels, float radius, float track)
        {
            Vector3 rear = Vector3.zero; int n = 0; float y = 0f;
            foreach (var w in wheels) { y += w.localPosition.y; if (w.name.StartsWith("Wheel_R")) { rear += w.localPosition; n++; } }
            if (n == 0 || wheels.Count == 0) return;
            rear /= n; y = y / wheels.Count - radius;
            const int N = 64;
            var tex = new Texture2D(N, N, TextureFormat.RGBA32, false) { name = "Car_Dust", wrapMode = TextureWrapMode.Clamp };
            var px = new Color32[N * N];
            for (int j = 0; j < N; j++)
                for (int i = 0; i < N; i++)
                {
                    float dx = i / (N - 1f) * 2f - 1f, dy = j / (N - 1f) * 2f - 1f;
                    float a = Mathf.Clamp01(1f - Mathf.Sqrt(dx * dx + dy * dy));
                    a = a * a * (0.75f + 0.25f * Mathf.PerlinNoise(i * 0.15f, j * 0.15f));
                    px[j * N + i] = new Color32(255, 255, 255, (byte)(a * 255f));
                }
            tex.SetPixels32(px); tex.Apply();
            AssetDatabase.CreateAsset(tex, Gen + "/Materials/Car_Dust.asset");
            var m = new Material(Shader.Find("Universal Render Pipeline/Unlit")) { name = "Car_Dust" };
            m.SetTexture("_BaseMap", tex);
            m.SetColor("_BaseColor", new Color(0.64f, 0.56f, 0.46f, 0.2f));
            m.SetFloat("_Surface", 1f); m.SetFloat("_Blend", 0f);
            m.SetFloat("_SrcBlend", (float)BlendMode.SrcAlpha); m.SetFloat("_DstBlend", (float)BlendMode.OneMinusSrcAlpha);
            m.SetFloat("_ZWrite", 0f);
            m.SetFloat("_Cull", 0f);
            m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
            m.SetOverrideTag("RenderType", "Transparent");
            m.renderQueue = (int)RenderQueue.Transparent;
            AssetDatabase.CreateAsset(m, Gen + "/Materials/Car_Dust.mat");
            var car = root.GetComponent<OpeningCar>();
            car.dustMat = m;
            car.dustLocal = new Vector3(rear.x, y + 0.2f, rear.z - radius * 0.9f);
            car.dustWidth = Mathf.Max(track, 1.2f);
        }

        static Material SavedMat(string name, Color c, float smooth, Texture2D tex)
        {
            var m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = name };
            m.SetColor("_BaseColor", c);
            m.SetFloat("_Smoothness", smooth);
            if (tex != null) m.SetTexture("_BaseMap", tex);
            AssetDatabase.CreateAsset(m, Gen + "/Materials/" + name + ".mat");
            return m;
        }

        static IEnumerable<Transform> Children(Transform t) { foreach (Transform c in t) yield return c; }

        static Vector3 V(float[] a) => a != null && a.Length >= 3 ? new Vector3(a[0], a[1], a[2]) : Vector3.zero;

        static GameObject Instance(string model, Dictionary<string, Material> mats, Transform parent)
        {
            var src = AssetDatabase.LoadAssetAtPath<GameObject>($"{Art}/Models/{model}.fbx");
            if (src == null) { Debug.LogWarning("[Opening] missing model " + model); return null; }
            var go = (GameObject)PrefabUtility.InstantiatePrefab(src);
            PrefabUtility.UnpackPrefabInstance(go, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
            go.transform.SetParent(parent, false);
            foreach (var r in go.GetComponentsInChildren<Renderer>(true))
            {
                var shared = r.sharedMaterials;
                for (int i = 0; i < shared.Length; i++)
                {
                    string key = shared[i] ? shared[i].name : "";
                    if (mats.TryGetValue(key, out var mat)) shared[i] = mat;
                    else Debug.LogWarning($"[Opening] no material spec for '{key}' on {r.name}");
                }
                r.sharedMaterials = shared;
                r.shadowCastingMode = ShadowCastingMode.On;
                r.receiveShadows = true;
            }
            return go;
        }

        static Texture2D Tex(string f) => string.IsNullOrEmpty(f) ? null : AssetDatabase.LoadAssetAtPath<Texture2D>($"{Art}/Textures/{f}");

        static Material CreateMaterial(MatSpec s)
        {
            var c = s.color != null && s.color.Length >= 3 ? new Color(s.color[0], s.color[1], s.color[2], s.color.Length > 3 ? s.color[3] : 1f) : Color.white;
            Material m;
            if (s.unlit)
            {
                m = new Material(Shader.Find("Universal Render Pipeline/Unlit")) { name = s.name };
                m.SetColor("_BaseColor", c);
                var t0 = Tex(s.baseMap);
                if (t0) m.SetTexture("_BaseMap", t0);
                // Seen from either side (the FBX axis change mirrors flat plates).
                m.SetFloat("_Cull", (float)CullMode.Off);
                AssetDatabase.CreateAsset(m, $"{MatDir}/{s.name}.mat");
                return m;
            }
            m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = s.name };
            m.SetColor("_BaseColor", c);
            var t = Tex(s.baseMap);
            if (t) m.SetTexture("_BaseMap", t);
            var n = Tex(s.normalMap);
            if (n) { m.SetTexture("_BumpMap", n); m.SetFloat("_BumpScale", 1f); m.EnableKeyword("_NORMALMAP"); }
            var ms = Tex(s.msMap);
            if (ms) { m.SetTexture("_MetallicGlossMap", ms); m.EnableKeyword("_METALLICSPECGLOSSMAP"); m.SetFloat("_Smoothness", Mathf.Clamp01(s.smoothness)); }
            else m.SetFloat("_Smoothness", s.smoothness);
            m.SetFloat("_Metallic", s.metallic);
            var ao = Tex(s.aoMap);
            if (ao) { m.SetTexture("_OcclusionMap", ao); m.SetFloat("_OcclusionStrength", 1f); m.EnableKeyword("_OCCLUSIONMAP"); }
            if (s.emission != null && s.emission.Length >= 3 && (s.emission[0] + s.emission[1] + s.emission[2]) > 0f)
            {
                m.SetColor("_EmissionColor", new Color(s.emission[0], s.emission[1], s.emission[2]));
                m.EnableKeyword("_EMISSION");
                m.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
            }
            else if (s.name == "Phone_Screen")
            {
                // The screen's glow is set while the story plays; the keyword has to be in the build.
                m.SetColor("_EmissionColor", Color.black);
                m.EnableKeyword("_EMISSION");
                m.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
            }
            if (s.doubleSided) { m.SetFloat("_Cull", (float)CullMode.Off); m.doubleSidedGI = true; }
            if (s.alphaClip > 0f)
            {
                m.SetFloat("_AlphaClip", 1f); m.SetFloat("_Cutoff", s.alphaClip); m.EnableKeyword("_ALPHATEST_ON");
                m.SetOverrideTag("RenderType", "TransparentCutout"); m.renderQueue = (int)RenderQueue.AlphaTest;
            }
            if (s.transparent)
            {
                m.SetFloat("_Surface", 1f); m.SetFloat("_Blend", 0f);
                m.SetFloat("_SrcBlend", (float)BlendMode.SrcAlpha); m.SetFloat("_DstBlend", (float)BlendMode.OneMinusSrcAlpha);
                m.SetFloat("_ZWrite", 0f); m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
                m.SetOverrideTag("RenderType", "Transparent"); m.renderQueue = (int)RenderQueue.Transparent;
            }
            AssetDatabase.CreateAsset(m, $"{MatDir}/{s.name}.mat");
            return m;
        }

        // ------------------------------------------------------------------ CI screenshots

        /// <summary>Renders the set from each shot, with the scene's rider on the couch, into dir as
        /// opening-*.png. Leaves the open scene as it was.</summary>
        public static void Shots(string dir)
        {
            var player = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchPlayer>();
            var cam = Camera.main;
            if (cam == null) { Debug.LogWarning("[Opening] no camera for shots"); return; }
            Transform riderSrc = player != null ? player.riderFigure : null;
            Vector3 keepPos = cam.transform.position; Quaternion keepRot = cam.transform.rotation; float keepFov = cam.fieldOfView;
            Transform keepParent = cam.transform.parent;
            cam.transform.SetParent(null, true);
            try { FarmPhotoShots(cam, dir); }
            catch (Exception e) { Debug.LogWarning("[Opening] farm photo shots failed: " + e); }
            try { DriveShots(cam, dir); }
            catch (Exception e) { Debug.LogWarning("[Opening] drive shots failed: " + e); }
            var stage = OpeningStage.Create(cam, riderSrc);
            if (stage == null) { cam.transform.SetParent(keepParent, true); return; }
            var fillProbe = RenderSettings.ambientProbe;
            try
            {
                MatchFill();
                stage.handheld = 0f;
                var shots = new[] { OpeningStage.Shot.Wide, OpeningStage.Shot.OverShoulder, OpeningStage.Shot.PhoneClose,
                                    OpeningStage.Shot.Face, OpeningStage.Shot.Window };
                foreach (var s in shots)
                {
                    stage.screenColor = s == OpeningStage.Shot.PhoneClose ? new Color(0.55f, 0.65f, 0.45f) : new Color(0.35f, 0.42f, 0.5f);
                    if (stage.ui != null)
                    {
                        stage.ui.page = s == OpeningStage.Shot.PhoneClose ? OpeningPhoneUI.Page.Messages
                                      : s == OpeningStage.Shot.OverShoulder ? OpeningPhoneUI.Page.Call : OpeningPhoneUI.Page.Video;
                        stage.ui.since = 14f; stage.ui.replyShown = true; stage.ui.alpha = 1f;
                    }
                    stage.Go(s, 0f);
                    stage.Update(0f);
                    if (stage.rider != null) stage.rider.Pose(0f);
                    stage.Update(0f);
                    Canvas.ForceUpdateCanvases();
                    Render(cam, Path.Combine(dir, "opening-" + s.ToString().ToLowerInvariant() + ".png"), 1600, 900);
                }
                // Her face through the call: crying at the news, smiling at the end (needs the rider's face shapes).
                if (stage.face != null && stage.face.Has)
                {
                    foreach (var (mood, name) in new[] { (OpeningFace.Mood.Shock, "shock"), (OpeningFace.Mood.Sad, "sad"), (OpeningFace.Mood.Cry, "cry"),
                                                         (OpeningFace.Mood.Moved, "moved"), (OpeningFace.Mood.Amazed, "amazed"), (OpeningFace.Mood.Smile, "smile") })
                    {
                        stage.face.Set(mood, 0f);
                        stage.Go(OpeningStage.Shot.Face, 0f);
                        stage.Update(0f);
                        if (stage.rider != null) stage.rider.Pose(0f);
                        stage.Update(0f);
                        // Batch-mode renders don't apply blend shape weights to the skinned mesh, so bake it.
                        RenderBaked(cam, Path.Combine(dir, "opening-face-" + name + ".png"), 1600, 900, stage.rider != null ? stage.rider.gameObject : null);
                    }
                    stage.face.Set(OpeningFace.Mood.Calm, 0f);
                }
                // On an upright phone that is short of memory (B1694): the texture limit at its strongest step, as RanchMemory
                // sets it. The video, the prints on the wall and her clothes must stay sharp.
                {
                    int keepLimit = QualitySettings.globalTextureMipmapLimit;
                    QualitySettings.globalTextureMipmapLimit = 4;
                    try
                    {
                        foreach (var (s, name) in new[] { (OpeningStage.Shot.PhoneClose, "phone"), (OpeningStage.Shot.Face, "face"), (OpeningStage.Shot.Wide, "wide") })
                        {
                            if (stage.ui != null) { stage.ui.page = OpeningPhoneUI.Page.Video; stage.ui.since = 14f; stage.ui.alpha = 1f; }
                            stage.Go(s, 0f);
                            stage.Update(0f);
                            if (stage.rider != null) stage.rider.Pose(0f);
                            stage.Update(0f);
                            if (stage.rider != null) stage.rider.Pose(0f);      // again: the phone moved with the camera
                            Canvas.ForceUpdateCanvases();
                            RenderBaked(cam, Path.Combine(dir, "opening-lowmem-" + name + ".png"), 968, 2250, stage.rider != null ? stage.rider.gameObject : null);
                        }
                    }
                    finally { QualitySettings.globalTextureMipmapLimit = keepLimit; }
                }
                // Before and after for the level head (B1436): the phone-reading pose without the roll cap.
                foreach (bool lvl in new[] { false, true })
                {
                    CouchRider.levelHead = lvl;
                    stage.Go(OpeningStage.Shot.Face, 0f);
                    stage.Update(0f);
                    if (stage.rider != null) stage.rider.Pose(0f);
                    stage.Update(0f);
                    RenderBaked(cam, Path.Combine(dir, "opening-face-level" + (lvl ? "" : "-before") + ".png"), 1600, 900, stage.rider != null ? stage.rider.gameObject : null);
                }
                CouchRider.levelHead = true;
                // The opening's own screen, at phone and tablet size: Mom's words in the bubble and nothing of the
                // game's screen behind them (B691).
                {
                    stage.Go(OpeningStage.Shot.Face, 0f);
                    stage.Update(0f);
                    var storyGo = new GameObject("Opening Story (still)");
                    var story = storyGo.AddComponent<OpeningStory>();
                    try
                    {
                        story.PoseForStill(true, "Mom", "She swore it was like stepping into another world. Strange lights some nights. Horses that seem to understand every word.", stage, cam);
                        foreach (var device in new[] { "iphone", "ipad" })
                            HorseChapter.UiLook.EditorTools.HudShots.Still(cam, Path.Combine(dir, "opening-hud-" + device + ".png"), device);
                    }
                    catch (System.Exception e) { Debug.LogWarning("[Opening] screen still failed: " + e); }
                    finally { story.PoseForStill(false); UnityEngine.Object.DestroyImmediate(storyGo); }
                }
                // The phone's own pages close up, as the rider sees them, and the hands from the side.
                if (stage.ui != null)
                {
                    foreach (var pg in new[] { OpeningPhoneUI.Page.Video, OpeningPhoneUI.Page.Ringing, OpeningPhoneUI.Page.Messages })
                    {
                        stage.ui.page = pg;
                        stage.Go(OpeningStage.Shot.PhoneClose, 0f);
                        stage.Update(0f);
                        if (stage.rider != null) stage.rider.Pose(0f);
                        stage.Update(0f);
                        Canvas.ForceUpdateCanvases();
                        Render(cam, Path.Combine(dir, "opening-phone-" + pg.ToString().ToLowerInvariant() + ".png"), 1600, 900);
                        if (stage.ui.Texture != null)
                        {
                            // What the glass shows, straight from the filmed texture.
                            var keepRt = RenderTexture.active;
                            RenderTexture.active = stage.ui.Texture;
                            var tex = new Texture2D(stage.ui.Texture.width, stage.ui.Texture.height, TextureFormat.RGB24, false);
                            tex.ReadPixels(new Rect(0, 0, tex.width, tex.height), 0, 0);
                            tex.Apply();
                            RenderTexture.active = keepRt;
                            File.WriteAllBytes(Path.Combine(dir, "opening-glass-" + pg.ToString().ToLowerInvariant() + ".png"), tex.EncodeToPNG());
                            UnityEngine.Object.DestroyImmediate(tex);
                        }
                        else Debug.LogWarning("[Opening] phone pages are not filmed onto the glass");
                    }
                    if (stage.phone != null)
                    {
                        // Hands check: the phone's front from below her chin (her side of the glass), then its edge.
                        var ph = stage.phone;
                        var keep0 = stage.phoneFacesCamera;
                        stage.phoneFacesCamera = 0f;
                        stage.ui.page = OpeningPhoneUI.Page.Video;
                        stage.Update(0f);
                        if (stage.rider != null)
                        {
                            stage.rider.logHands = 2; stage.rider.Pose(0f);
                            Debug.Log("[Opening] hands check: " + stage.rider.SkinThroughPhone(0.038f, 0.078f, 0.006f));
                        }
                        Vector3 eye = ph.position + ph.forward * 0.24f - Vector3.up * 0.12f + ph.right * 0.06f;
                        cam.transform.SetPositionAndRotation(eye, Quaternion.LookRotation(ph.position - eye, ph.up));
                        cam.fieldOfView = 40f;
                        Canvas.ForceUpdateCanvases();
                        // Baked: the skin exactly as the bones stand now (a batch render of the live skin can lag
                        // the pose). The live render is kept beside it to compare.
                        var fig = stage.rider != null ? stage.rider.gameObject : null;
                        RenderBaked(cam, Path.Combine(dir, "opening-hands-front.png"), 1200, 900, fig);
                        Render(cam, Path.Combine(dir, "opening-hands-front-live.png"), 1200, 900);
                        Vector3 side = ph.position + ph.right * 0.32f - ph.forward * 0.06f + ph.up * 0.04f;
                        cam.transform.SetPositionAndRotation(side, Quaternion.LookRotation(ph.position - side, Vector3.up));
                        RenderBaked(cam, Path.Combine(dir, "opening-hands-side.png"), 1200, 900, fig);
                        Vector3 back = ph.position - ph.forward * 0.24f + ph.up * 0.02f;
                        cam.transform.SetPositionAndRotation(back, Quaternion.LookRotation(ph.position - back, ph.up));
                        RenderBaked(cam, Path.Combine(dir, "opening-hands-back.png"), 1200, 900, fig);
                        stage.phoneFacesCamera = keep0;
                    }
                }
                // Lighting check for the skin: the face again with only the window light, then with only the lamp.
                stage.Go(OpeningStage.Shot.Face, 0f); stage.Update(0f);
                if (stage.rider != null) stage.rider.Pose(0f);
                var sunL = RenderSettings.sun;
                if (stage.lamp != null) stage.lamp.enabled = false;
                Render(cam, Path.Combine(dir, "opening-diag-windowonly.png"), 800, 450);
                if (stage.lamp != null) stage.lamp.enabled = true;
                if (sunL != null) sunL.enabled = false;
                Render(cam, Path.Combine(dir, "opening-diag-lamponly.png"), 800, 450);
                if (sunL != null) sunL.enabled = true;
                if (stage.rider != null)
                    foreach (var r in stage.rider.GetComponentsInChildren<Renderer>())
                        foreach (var m in r.sharedMaterials)
                            if (m != null)
                                Debug.Log($"[Opening] rider mat {r.name}/{m.name} shader={m.shader.name} base={(m.HasProperty("_BaseMap") && m.GetTexture("_BaseMap") ? m.GetTexture("_BaseMap").name : "none")} col={(m.HasProperty("_BaseColor") ? m.GetColor("_BaseColor").ToString() : "-")} smooth={(m.HasProperty("_Smoothness") ? m.GetFloat("_Smoothness") : -1f)} emis={m.IsKeywordEnabled("_EMISSION")} probes={r.lightProbeUsage}");
                foreach (var l in UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None))
                    if (l.enabled) Debug.Log($"[Opening] light {l.name} {l.type} int={l.intensity} col={l.color} range={l.range} pos={l.transform.position}");
                Debug.Log($"[Opening] ambient {RenderSettings.ambientMode} sky={RenderSettings.ambientSkyColor} probe0={RenderSettings.ambientProbe[0, 0]:F3} refl={RenderSettings.reflectionIntensity}");
            }
            catch (Exception e) { Debug.LogWarning("[Opening] shots failed: " + e); }
            finally
            {
                stage.Dispose();
                RenderSettings.ambientProbe = fillProbe;
                cam.transform.SetParent(keepParent, true);
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
                cam.fieldOfView = keepFov;
            }
        }

        /// <summary>The drive to the farm as the story frames it: the follow camera on the lane, and the yard
        /// camera as the car comes up the drive and once it has stopped (opening-drive-*.png).</summary>
        static void DriveShots(Camera cam, string dir)
        {
            var src = AssetDatabase.LoadAssetAtPath<GameObject>(Gen + "/Car.prefab");
            if (src == null) { Debug.LogWarning("[Opening] no car prefab for the drive shots"); return; }
            var go = UnityEngine.Object.Instantiate(src);
            var car = go.GetComponent<OpeningCar>();
            float fov = cam.fieldOfView;
            try
            {
                float L = OpeningDrive.Length;
                Debug.Log($"[Opening] drive {L:0.0} m, bend at {OpeningDrive.BendAt:0.0} m, {OpeningDrive.Duration():0.0} s");
                cam.fieldOfView = 50f;
                foreach (var (name, s, yard) in new[] { ("chase", 30f, false), ("bend", OpeningDrive.BendAt - 4f, false),
                                                         ("yard", L - 14f, true), ("parked", L, true) })
                {
                    OpeningCar.dustCam = cam;
                    car.ClearDust();
                    if (!yard)
                        // Drive the last 20 m up to the shot so its dust trail is there, as in the game.
                        for (int k = 40; k > 0; k--)
                        {
                            OpeningDrive.Pose(s - k * 0.5f, car, out var pk, out var rk, out var sk);
                            go.transform.SetPositionAndRotation(pk, rk);
                            car.Roll(0.5f, sk);
                            car.StepDust(0.5f / OpeningDrive.Cruise);
                        }
                    OpeningDrive.Pose(s, car, out var p, out var r, out var steer);
                    go.transform.SetPositionAndRotation(p, r);
                    car.Roll(yard ? 3f : 0.5f, steer);                              // 3 m: a jump, so no puff in the yard stills
                    Vector3 cp; Quaternion cr;
                    if (yard)
                    {
                        cp = OpeningDrive.YardCamera();
                        cr = Quaternion.LookRotation(p + Vector3.up * 0.9f - cp);
                    }
                    else OpeningDrive.Chase(p, r, out cp, out cr);
                    cam.transform.SetPositionAndRotation(cp, cr);
                    car.StepDust(0f);                                               // turn the puffs to this shot's camera (they faced the last shot's)
                    Debug.Log("[Opening] dust: " + car.DustInfo());
                    Debug.Log($"[Opening] drive shot {name}: car {p} heading {r.eulerAngles.y:0} steer {steer:0}, camera {cp}");
                    Render(cam, Path.Combine(dir, "opening-drive-" + name + ".png"), 1600, 900);
                }
                // Stepping out (B589): half way down from the yard camera, then the player's own eyes by the door.
                OpeningStory.StepOutPose(go.transform, out var feet, out var facing);
                Vector3 a = OpeningDrive.YardCamera(), b = feet + Vector3.up * 1.62f;
                Vector3 mid = (a + b) * 0.5f;
                mid.y = Mathf.Max(a.y, b.y, OpeningDrive.Ground(mid) + 2.6f);
                Vector3 carAt = go.transform.position + Vector3.up * 0.9f;
                Vector3 half = Vector3.Lerp(Vector3.Lerp(a, mid, 0.5f), Vector3.Lerp(mid, b, 0.5f), 0.5f);
                cam.transform.SetPositionAndRotation(half, Quaternion.Slerp(Quaternion.LookRotation(carAt - half), facing, 0.09f));   // as GlideToEyes at u = 0.5
                car.StepDust(0f);
                Render(cam, Path.Combine(dir, "opening-drive-stepout-mid.png"), 1600, 900);
                cam.transform.SetPositionAndRotation(b, facing);
                Debug.Log($"[Opening] step out: feet {feet}, facing {facing.eulerAngles.y:0}");
                Render(cam, Path.Combine(dir, "opening-drive-stepout.png"), 1600, 900);
            }
            finally
            {
                UnityEngine.Object.DestroyImmediate(go);
                cam.fieldOfView = fov;
            }
        }

        /// <summary>Mom's two farm photos as the story takes them (OpeningStory.PhotoPose): the ranch repaired
        /// ("fifteen years ago") and as run down as the game starts, as opening-photo-then/now.png.</summary>
        static void FarmPhotoShots(Camera cam, string dir)
        {
            if (!OpeningStory.PhotoPose(out var pos, out var rot)) { Debug.LogWarning("[Opening] no barn/house for the farm photos"); return; }
            var spots = UnityEngine.Object.FindObjectsByType<Ranch.RanchRepairSpot>(FindObjectsSortMode.None);
            var sun = RenderSettings.sun;
            Color sunColor = sun != null ? sun.color : Color.white;
            float sunInt = sun != null ? sun.intensity : 1f;
            float fov = cam.fieldOfView;
            cam.transform.SetPositionAndRotation(pos, rot);
            cam.fieldOfView = 46f;
            Debug.Log($"[Opening] farm photo pose {pos} looking {rot.eulerAngles}, {spots.Length} repair spots");
            try
            {
                for (int i = 0; i < 2; i++)
                {
                    bool repaired = i == 0;
                    foreach (var s in spots) s.Show(repaired);
                    if (sun != null)
                    {
                        sun.color = repaired ? new Color(1f, 0.88f, 0.7f) : new Color(0.86f, 0.88f, 0.92f);
                        sun.intensity = sunInt * (repaired ? 1.05f : 0.8f);
                    }
                    Render(cam, Path.Combine(dir, repaired ? "opening-photo-then.png" : "opening-photo-now.png"), 1280, 960);
                }
            }
            finally
            {
                foreach (var s in spots) s.Show(s.Fixed);
                if (sun != null) { sun.color = sunColor; sun.intensity = sunInt; }
                cam.fieldOfView = fov;
            }
        }

        /// <summary>Edit mode does not rebuild the fill light from the three ambient colors (the game does, every frame), so
        /// these stills had shown the room under the scene's saved light. Hands the renderer a match of what the game has.</summary>
        static void MatchFill()
        {
            Color up = RenderSettings.ambientSkyColor.linear, side = RenderSettings.ambientEquatorColor.linear, down = RenderSettings.ambientGroundColor.linear;
            var sh = new SphericalHarmonicsL2();
            sh.AddAmbientLight(side);
            sh.AddDirectionalLight(Vector3.up, up - side, 0.5f);
            sh.AddDirectionalLight(Vector3.down, down - side, 0.5f);
            RenderSettings.ambientMode = AmbientMode.Custom;
            RenderSettings.ambientProbe = sh;
        }

        /// <summary>Renders with the figure's skinned meshes swapped for baked copies (pose and blend shapes as set).</summary>
        static void RenderBaked(Camera cam, string outPath, int width, int height, GameObject figure)
        {
            if (!global::Ranch.EditorTools.ShotFilter.Want(outPath)) return;   // only the stills this build asks for (B610)
            var copies = new List<GameObject>();
            var hidden = new List<SkinnedMeshRenderer>();
            try
            {
                if (figure != null)
                    foreach (var smr in figure.GetComponentsInChildren<SkinnedMeshRenderer>())
                    {
                        if (!smr.enabled || !smr.gameObject.activeInHierarchy) continue;
                        var mesh = new Mesh();
                        smr.BakeMesh(mesh, true);
                        var go = new GameObject("baked " + smr.name) { layer = smr.gameObject.layer };
                        go.transform.SetPositionAndRotation(smr.transform.position, smr.transform.rotation);
                        go.AddComponent<MeshFilter>().sharedMesh = mesh;
                        go.AddComponent<MeshRenderer>().sharedMaterials = smr.sharedMaterials;
                        smr.enabled = false; hidden.Add(smr); copies.Add(go);
                    }
                Render(cam, outPath, width, height);
            }
            finally
            {
                foreach (var go in copies) { UnityEngine.Object.DestroyImmediate(go.GetComponent<MeshFilter>().sharedMesh); UnityEngine.Object.DestroyImmediate(go); }
                foreach (var smr in hidden) if (smr != null) smr.enabled = true;
            }
        }

        static void Render(Camera cam, string outPath, int width, int height)
        {
            if (!global::Ranch.EditorTools.ShotFilter.Want(outPath)) return;   // only the stills this build asks for (B610)
            var rt = new RenderTexture(width, height, 24, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB);
            rt.Create();
            for (int pass = 0; pass < 2; pass++)
            {
                var request = new RenderPipeline.StandardRequest { destination = rt };
                if (RenderPipeline.SupportsRenderRequest(cam, request)) RenderPipeline.SubmitRenderRequest(cam, request);
                else { cam.targetTexture = rt; cam.Render(); cam.targetTexture = null; }
            }
            var prev = RenderTexture.active;
            RenderTexture.active = rt;
            var tex = new Texture2D(width, height, TextureFormat.RGB24, false);
            tex.ReadPixels(new Rect(0, 0, width, height), 0, 0);
            tex.Apply();
            RenderTexture.active = prev;
            string full = Path.GetFullPath(outPath);
            Directory.CreateDirectory(Path.GetDirectoryName(full));
            File.WriteAllBytes(full, tex.EncodeToPNG());
            UnityEngine.Object.DestroyImmediate(tex);
            rt.Release();
            Debug.Log("[Opening] screenshot -> " + full);
        }
    }
}
