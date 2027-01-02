using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.Animations;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Generates the M1 ranch scene, URP pipeline and grading from the data in Assets/Ranch/Art and Assets/Ranch/Data.
    /// Layout coordinates are Blender space (Z up); B2U applies the same axis change Unity uses for Blender FBX files.
    /// </summary>
    public static partial class RanchSceneBuilder
    {
        public const string ScenePath = Gen + "/Ranch.unity";
        const string Art = "Assets/Ranch/Art";
        const string Data = "Assets/Ranch/Data";
        const string Gen = "Assets/Ranch/Generated";

        [Serializable] class MaterialSpec
        {
            public string name, @base, normal, metallicGloss, occlusion, cull;
            public float[] color;
            public float smoothness, metallic, alphaClip, normalScale;
            public float tile;      // repeats of the picture for each repeat drawn into the model; 0 leaves it at 1
            public bool instancing;
        }
        [Serializable] class TerrainLayerSpec { public string key, @base, normal; public float tile; }
        [Serializable] class MaterialFile { public MaterialSpec[] materials; public TerrainLayerSpec[] terrain; }

        [Serializable] class TerrainSpec { public float size, height, grassDistance; public int heightRes, splatRes, detailRes; }
        [Serializable] class CameraSpec { public float[] pos, target; public float fovY; }
        [Serializable] class SunSpec { public float[] dir, color; public float intensity; }
        [Serializable] class Placement { public string model; public float[] pos; public float rot, scale; }
        [Serializable] class HorseSpec { public string model, name, data, objectName; public float[] pos; public float rot, seatY, legSpread; }
        [Serializable] class PropSpec { public string model, kind; public float[] pos; public float rot; public bool inBarn; }
        [Serializable] class DetailSpec { public string model; public float minW, maxW, minH, maxH; }
        [Serializable] class FenceSpec { public string kind; public float[] flat; public int part; public bool horses; }      // part: the run (its place in the list) whose repair covers this piece; horses: opens for horses walking themselves
        [Serializable] class Layout
        {
            public TerrainSpec terrain;
            public CameraSpec camera;
            public SunSpec sun;
            public Placement house, barn;
            public HorseSpec[] horses;
            public PropSpec[] props;
            public FenceSpec[] fences;
            public Placement[] trees, shrubs;
            public DetailSpec[] details;
        }

        static Vector3 B2U(float x, float y, float z) => new Vector3(-x, z, -y);

        static readonly Dictionary<string, Material> Materials = new Dictionary<string, Material>();
        static readonly Dictionary<string, GameObject> Prefabs = new Dictionary<string, GameObject>();
        static Terrain terrain;

        [MenuItem("Ranch/Build M1 Scene")]
        public static void BuildMenu() => Build();

        public static string Build()
        {
            HorseControllers.Clear();
            RundownReset();
            Materials.Clear();
            Prefabs.Clear();
            if (AssetDatabase.IsValidFolder(Gen)) AssetDatabase.DeleteAsset(Gen);
            AssetDatabase.CreateFolder("Assets/Ranch", "Generated");
            AssetDatabase.CreateFolder(Gen, "Materials");
            AssetDatabase.CreateFolder(Gen, "Prefabs");

            ConfigurePipeline();
            var layout = JsonUtility.FromJson<Layout>(ReadText(Data + "/layout.json"));
            var mats = JsonUtility.FromJson<MaterialFile>(ReadText(Art + "/materials.json"));
            foreach (var spec in mats.materials) Materials[spec.name] = CreateMaterial(spec);
            // The rooms' materials too, before any house prefab is made: the neighbors' farmhouses are placed from that
            // prefab, and stood there with bare, flat brown rooms because it was made without them (B1763).
            Unpainted.Clear();
            GoodsInWalls.Clear();
            LoadHouseMaterials();

            var scene = EditorSceneManager.NewScene(NewSceneSetup.EmptyScene, NewSceneMode.Single);
            BuildTerrain(layout.terrain, mats.terrain, layout.details ?? new DetailSpec[0]);
            BuildLighting(layout.sun);
            BuildCamera(layout.camera);
            BuildVolume();

            var world = new GameObject("Ranch").transform;
            var house = Place("House", layout.house, world);
            AddMeshColliders(house);
            try { BuildHouseInside(house); }
            catch (Exception e) { Debug.LogWarning("[Ranch] house inside skipped: " + e); }
            var barn = Place("Barn", layout.barn, world);
            AddMeshColliders(barn);
            ranchBarn = barn;
            try { BuildBarnInside(barn); }
            catch (Exception e) { Debug.LogWarning("[Ranch] barn inside skipped: " + e); }
            try { BuildCats(barn); }
            catch (Exception e) { Debug.LogWarning("[Ranch] barn cats skipped: " + e); }
            foreach (var t in layout.trees) AddTrunkCollider(Place(t.model, t, world), t.model);
            foreach (var s in layout.shrubs) Place(s.model, s, world).gameObject.AddComponent<Ranch.RanchBush>();   // parts around you (B1926)
            var fencePieces = new SortedDictionary<int, List<Transform>>();
            for (int fi = 0; fi < layout.fences.Length; fi++)
            {
                int first = world.childCount, run = layout.fences[fi].part > 0 ? layout.fences[fi].part : fi;
                BuildFence(layout.fences[fi], world);
                if (!fencePieces.TryGetValue(run, out var list)) fencePieces[run] = list = new List<Transform>();
                for (int i = first; i < world.childCount; i++) list.Add(world.GetChild(i));
            }
            foreach (var run in fencePieces)
            {
                try { RundownFence(run.Key, layout.fences[run.Key], world, run.Value); }
                catch (Exception e) { Debug.LogWarning("[Ranch] rundown fence skipped: " + e); }
            }
            foreach (var prop in layout.props ?? new PropSpec[0]) BuildProp(prop, world);
            try { BuildArena(world); }                                     // practice arena beside the pasture (B486)
            catch (Exception e) { Debug.LogWarning("[Ranch] practice arena skipped: " + e); }
            try { BuildPasture(world); }                                   // pasture horses stay out of the barn (B1211)
            catch (Exception e) { Debug.LogWarning("[Ranch] home pasture skipped: " + e); }
            try { BuildHoofDust(world); }                                  // dust where hooves land on dry ground (B785)
            catch (Exception e) { Debug.LogWarning("[Ranch] hoof dust skipped: " + e); }
            try { BuildHoofPrints(world); }                                // faint prints where hooves plant on dry ground (B1001)
            catch (Exception e) { Debug.LogWarning("[Ranch] hoof prints skipped: " + e); }
            // The run-down start (B190): broken and worn versions of the house, barn, fences and yard, each a repair spot.
            try { RundownHouse(house, world); RundownBarn(barn, world); RundownYard(world); }
            catch (Exception e) { Debug.LogWarning("[Ranch] rundown skipped: " + e); }
            foreach (var horse in layout.horses ?? new HorseSpec[0])
            {
                if (!string.IsNullOrEmpty(horse.model) && horse.pos != null && horse.pos.Length >= 2 &&
                    File.Exists(Path.GetFullPath($"{Art}/Models/{horse.model}.fbx")))
                {
                    var built = BuildHorse(horse, world);
                    Breeds.EditorTools.BreedSetup.Plain(built);
                    // Nana's starter Morgan moved to the Paint body (B481) but keeps its old object name, which
                    // keys its saved needs, name and stall and which the creator looks for.
                    if (built != null && !string.IsNullOrEmpty(horse.objectName)) built.gameObject.name = horse.objectName;
                }
                else
                    Debug.LogWarning("[Ranch] horse model missing: " + horse.model);
            }
            RanchHerd[] herds = new RanchHerd[0];
            try { herds = BuildHerds(layout, world); }
            catch (Exception e) { Debug.LogWarning("[Ranch] wild herds skipped: " + e); }
            try { BuildTravelers(layout); }                                // travelers on horseback (Travelers/Editor, B790)
            catch (Exception e) { Debug.LogWarning("[Ranch] travelers skipped: " + e); }

            // People are a separate stream (unity/Assets/People); a fault there must not stop the ranch build.
            try { BuildPeople(world); }
            catch (Exception e) { Debug.LogWarning("[Ranch] people skipped: " + e); }

            // The wider world is built by its own code when that code is present (unity/Assets/World).
            var worldBuilder = AppDomain.CurrentDomain.GetAssemblies()
                .Select(asm => asm.GetType("World.EditorTools.WorldBuilder")).FirstOrDefault(t => t != null);
            var worldBuild = worldBuilder?.GetMethod("Build", new[] { typeof(UnityEngine.SceneManagement.Scene) });
            if (worldBuild != null)
            {
                worldBuild.Invoke(null, new object[] { scene });
                // With the world present the ranch edge no longer applies: the world has its own walls at
                // the map edge, and the view has to reach across it. The round limit must take in the square
                // world's corners too (B1250; user, Dec 25: by Westgate Mall in the far north-east corner, 5.6 km
                // out, steps were set back): 9 km a side puts a corner 6.4 km from the middle, so 6600 m.
                foreach (var pl in UnityEngine.Object.FindObjectsByType<Ranch.RanchPlayer>(FindObjectsSortMode.None))
                {
                    pl.boundsCenter = Vector3.zero;
                    pl.boundsRadius = 6600f;
                }
                foreach (var hs in UnityEngine.Object.FindObjectsByType<Ranch.RanchHorse>(FindObjectsSortMode.None))
                {
                    hs.boundsCenter = Vector3.zero;
                    hs.boundsRadius = 6600f;
                }
                foreach (var c in UnityEngine.Object.FindObjectsByType<Camera>(FindObjectsSortMode.None)) c.farClipPlane = 3000f;
                // Farm owners and show hosts stand at their places in the world (people thread's placer).
                try
                {
                    var placer = AppDomain.CurrentDomain.GetAssemblies()
                        .Select(asm => asm.GetType("People.EditorTools.CastPlacer")).FirstOrDefault(t => t != null);
                    var place = placer?.GetMethod("PlaceWorldCast", new[] { typeof(Transform) });
                    if (place != null) place.Invoke(null, new object[] { world });
                }
                catch (Exception e) { Debug.LogWarning("[Ranch] world cast skipped: " + e); }
                // The championship notice board on the town plaza (B235).
                try { BuildNoticeBoard(world); }
                catch (Exception e) { Debug.LogWarning("[Ranch] notice board skipped: " + e); }
                // Economy thread (unity/Assets/Economy): farm stand, Rosa's show pen, things to gather (B80, B82, B46).
                try
                {
                    var econ = AppDomain.CurrentDomain.GetAssemblies()
                        .Select(asm => asm.GetType("Economy.EditorTools.EconomyBuild")).FirstOrDefault(t => t != null);
                    econ?.GetMethod("AddToScene", new[] { typeof(Transform) })?.Invoke(null, new object[] { world });
                }
                catch (Exception e) { Debug.LogWarning("[Ranch] economy skipped: " + e); }
                // Training thread (unity/Assets/Training): two training tracks by the ranch, the training farm near town (B501, B502).
                try
                {
                    var training = AppDomain.CurrentDomain.GetAssemblies()
                        .Select(asm => asm.GetType("Training.EditorTools.TrainingBuild")).FirstOrDefault(t => t != null);
                    training?.GetMethod("AddToScene", new[] { typeof(Transform) })?.Invoke(null, new object[] { world });
                }
                catch (Exception e) { Debug.LogWarning("[Ranch] training places skipped: " + e); }
                // City jobs thread (unity/Assets/Jobs): coworkers and kit at the city job places (B748).
                try
                {
                    var jobs = AppDomain.CurrentDomain.GetAssemblies()
                        .Select(asm => asm.GetType("Jobs.EditorTools.JobsBuild")).FirstOrDefault(t => t != null);
                    jobs?.GetMethod("AddToScene", new[] { typeof(Transform) })?.Invoke(null, new object[] { world });
                }
                catch (Exception e) { Debug.LogWarning("[Ranch] city job places skipped: " + e); }
                // Theater thread (unity/Assets/Theater): the Grand Theater's hall under the theater in the city (B731).
                try
                {
                    var theater = AppDomain.CurrentDomain.GetAssemblies()
                        .Select(asm => asm.GetType("Theater.EditorTools.TheaterBuild")).FirstOrDefault(t => t != null);
                    theater?.GetMethod("AddToScene", new[] { typeof(Transform) })?.Invoke(null, new object[] { world });
                }
                catch (Exception e) { Debug.LogWarning("[Ranch] theater hall skipped: " + e); }
                // Pets (unity/Assets/Pets): their coat material, and the check that they can walk the ranch house (B1718).
                try
                {
                    var petsBuild = AppDomain.CurrentDomain.GetAssemblies()
                        .Select(asm => asm.GetType("Pets.EditorTools.PetsBuild")).FirstOrDefault(t => t != null);
                    petsBuild?.GetMethod("AddToScene", new[] { typeof(Transform) })?.Invoke(null, new object[] { world });
                }
                catch (Exception e) { Debug.LogWarning("[Ranch] pets skipped: " + e); }
                // City life (unity/Assets/CityLife): traffic, sidewalk walkers and riders on the city streets (B1050-B1053).
                try
                {
                    var city = AppDomain.CurrentDomain.GetAssemblies()
                        .Select(asm => asm.GetType("CityLife.EditorTools.CityLifeBuild")).FirstOrDefault(t => t != null);
                    city?.GetMethod("AddToScene", new[] { typeof(Transform) })?.Invoke(null, new object[] { world });
                }
                catch (Exception e) { Debug.LogWarning("[Ranch] city life skipped: " + e); }
                // Wild herds get the wider land: a short ride out, still well inside the map.
                foreach (var herd in herds) { herd.minRange = 160f; herd.maxRange = 460f; }
                RenderSettings.fogStartDistance = 300f;
                RenderSettings.fogEndDistance = 2600f;
            }

            try { BuildBarnWings(ranchBarn); }                             // before the gear, which fits out every stall (B1852)
            catch (Exception e) { Debug.LogError("[Ranch] barn wings failed: " + e); }
            // Tack room, food room, wheelbarrow, hose, auto-care and martingales (Backlog/Editor/RanchSceneBuilder.BarnGear.cs, B260-B266).
            try { BuildBarnGear(ranchBarn); }
            catch (Exception e) { Debug.LogWarning("[Ranch] barn gear skipped: " + e); }
            try { ShortenStirrups(); }                               // irons at the rider's reach (B626)
            catch (Exception e) { Debug.LogWarning("[Ranch] stirrups skipped: " + e); }
            try { FinishTravelers(); }                                     // after tack and stirrups (B790)
            catch (Exception e) { Debug.LogWarning("[Ranch] travelers skipped: " + e); }

            try { RundownFinish(); }
            catch (Exception e) { Debug.LogWarning("[Ranch] rundown finish skipped: " + e); }

            // The opening story's apartment (unity/Assets/Opening): its prefab, plus CI screenshots of it.
            try
            {
                var opening = AppDomain.CurrentDomain.GetAssemblies()
                    .Select(asm => asm.GetType("Opening.EditorTools.OpeningSetBuilder")).FirstOrDefault(t => t != null);
                opening?.GetMethod("BuildAndShoot", Type.EmptyTypes)?.Invoke(null, null);
            }
            catch (Exception e) { Debug.LogWarning("[Ranch] opening set skipped: " + e); }

            try { Rider.EditorTools.SnowCapsBuild.Build(Gen); }               // snow on the fences in winter (B2338)
            catch (Exception e) { Debug.LogWarning("[Ranch] snow caps skipped: " + e); }

            EditorSceneManager.SaveScene(scene, ScenePath);
            EditorBuildSettings.scenes = new[] { new EditorBuildSettingsScene(ScenePath, true) };
            AssetDatabase.SaveAssets();
            Debug.Log("[Ranch] scene generated: " + ScenePath);
            return ScenePath;
        }

        static string ReadText(string assetPath) => File.ReadAllText(Path.GetFullPath(assetPath));

        // ------------------------------------------------------------------ pipeline + grading
        static void ConfigurePipeline()
        {
            var rendererData = ScriptableObject.CreateInstance<UniversalRendererData>();
            rendererData.postProcessData = AssetDatabase.LoadAssetAtPath<PostProcessData>(
                "Packages/com.unity.render-pipelines.universal/Runtime/Data/PostProcessData.asset");
            AssetDatabase.CreateAsset(rendererData, Gen + "/RanchRenderer.asset");

            var urp = UniversalRenderPipelineAsset.Create(rendererData);
            urp.supportsHDR = true;
            urp.msaaSampleCount = 4;
            urp.renderScale = 1f;
            urp.shadowDistance = 90f;
            urp.shadowCascadeCount = 2;
            urp.mainLightShadowmapResolution = 2048;
            // Depth bias 2 (default 1): at 1 the rider and townsfolk faces shaded themselves in sunlight (pale bands
            // round the eyes and temples, shadow acne; found by the people thread, Dec 23, 2026).
            urp.shadowDepthBias = 2.2f;
            // Normal bias draws everything thinner in the shadow map, by about 11 cm at 1 with soft shadows: nobody's legs cast
            // a shadow, so people standing in the sun hung in the air over the shadow of their chest (build 3766, the trainer).
            urp.shadowNormalBias = 0.6f;
            AssetDatabase.CreateAsset(urp, Gen + "/RanchURP.asset");
            var so = new SerializedObject(urp);
            SetBool(so, "m_SoftShadowsSupported", true);
            // The sharp near half of the shadow map ends at 16 m, not 22: finer steps close up, for both biases above too.
            var split = so.FindProperty("m_Cascade2Split");
            if (split != null) split.floatValue = 0.18f; else Debug.LogWarning("[Ranch] URP field missing: m_Cascade2Split");
            SetBool(so, "m_UseSRPBatcher", true);
            // Lamps (the barn's, and any the world adds) are lit per pixel, without shadows. At most four light one
            // object (B790): with two, a room built as one piece showed only its two nearest lamps and the rest of it
            // looked flat. Devices with 3 GB or less keep two (RanchBootstrap).
            SetInt(so, "m_AdditionalLightsRenderingMode", 1);
            SetInt(so, "m_AdditionalLightsPerObjectLimit", 4);
            // Lamp shadows only for the one soft-shadow lamp of each city hall (landmarks.json "shadowLamp", B1038), in
            // a 1024 atlas (about 2 MB, agreed with the memory thread, B809); 3 GB devices switch them off at start
            // (RanchBootstrap.FitTiny). Every other lamp keeps LightShadows.None.
            SetBool(so, "m_AdditionalLightShadowsSupported", true);
            SetInt(so, "m_AdditionalLightsShadowmapResolution", 1024);
            so.ApplyModifiedPropertiesWithoutUndo();

            GraphicsSettings.defaultRenderPipeline = urp;
            int levels = QualitySettings.names.Length;
            for (int i = 0; i < levels; i++)
            {
                QualitySettings.SetQualityLevel(i, false);
                QualitySettings.renderPipeline = urp;
            }
            QualitySettings.SetQualityLevel(levels - 1, true);
            EditorUtility.SetDirty(urp);
        }

        static void SetBool(SerializedObject so, string name, bool v)
        {
            var p = so.FindProperty(name);
            if (p != null) p.boolValue = v; else Debug.LogWarning("[Ranch] URP field missing: " + name);
        }

        static void SetInt(SerializedObject so, string name, int v)
        {
            var p = so.FindProperty(name);
            if (p != null) p.intValue = v; else Debug.LogWarning("[Ranch] URP field missing: " + name);
        }

        static void BuildVolume()
        {
            var profile = ScriptableObject.CreateInstance<VolumeProfile>();
            AssetDatabase.CreateAsset(profile, Gen + "/RanchGrading.asset");

            var tone = profile.Add<Tonemapping>(true);
            tone.mode.value = TonemappingMode.Neutral;
            var color = profile.Add<ColorAdjustments>(true);
            color.postExposure.value = 0f;
            color.contrast.value = 9f;
            color.saturation.value = 6f;
            color.colorFilter.value = new Color(1f, 0.995f, 0.98f);
            color.hueShift.overrideState = false;
            var wb = profile.Add<WhiteBalance>(true);
            wb.temperature.value = 1f;
            wb.tint.value = 0f;
            var bloom = profile.Add<Bloom>(true);
            bloom.threshold.value = 1.05f;
            bloom.intensity.value = 0.12f;
            bloom.scatter.value = 0.6f;
            var vig = profile.Add<Vignette>(true);
            vig.intensity.value = 0.16f;
            vig.smoothness.value = 0.45f;
            foreach (var c in profile.components) AssetDatabase.AddObjectToAsset(c, profile);
            EditorUtility.SetDirty(profile);

            var go = new GameObject("Global Volume");
            var vol = go.AddComponent<Volume>();
            vol.isGlobal = true;
            vol.sharedProfile = profile;
        }

        // ------------------------------------------------------------------ materials + prefabs
        static Texture2D Tex(string rel) =>
            string.IsNullOrEmpty(rel) ? null : AssetDatabase.LoadAssetAtPath<Texture2D>(rel.StartsWith("Assets/") ? rel : Art + "/" + rel);

        static Material CreateMaterial(MaterialSpec s)
        {
            // Leaf cards take Ranch/Leaf (B1984): URP Lit's light from the ground, but crown tops lighter and warmer
            // seen from above, where URP Lit left forests as dark patches on the grass.
            // So does the crown's solid core (_CFlat 1): in URP Lit its own shade drew it as black holes between the leaves.
            var leafShader = s.name == "leaf_cards" || s.name == "canopy_core" ? Shader.Find("Ranch/Leaf") : null;
            // Grass and flower tufts take Ranch/Tuft (B1984): URP Lit's light, with the far land's light and dark clumps.
            if (s.name == "ground_tufts")
            {
                var tuft = Shader.Find("Ranch/Tuft");
                if (tuft != null && !ShaderUtil.ShaderHasError(tuft)) leafShader = tuft;
                else Debug.LogError("[Ranch] Ranch/Tuft missing or broken: the grass keeps URP Lit's one even green");
            }
            var m = new Material(leafShader != null ? leafShader : Shader.Find("Universal Render Pipeline/Lit")) { name = s.name };
            var c = s.color != null && s.color.Length >= 3 ? new Color(s.color[0], s.color[1], s.color[2]) : Color.white;
            m.SetColor("_BaseColor", c);
            if (leafShader != null && s.name == "canopy_core")
            {
                m.SetFloat("_CFlat", 1f);
                m.SetFloat("_Cull", (float)CullMode.Back);
            }
            var baseTex = Tex(s.@base);
            if (baseTex) m.SetTexture("_BaseMap", baseTex);
            var nrm = Tex(s.normal);
            if (nrm)
            {
                m.SetTexture("_BumpMap", nrm);
                m.SetFloat("_BumpScale", s.normalScale > 0f ? s.normalScale : 1f);
                m.EnableKeyword("_NORMALMAP");
            }
            var ms = Tex(s.metallicGloss);
            if (ms)
            {
                m.SetTexture("_MetallicGlossMap", ms);
                m.EnableKeyword("_METALLICSPECGLOSSMAP");
            }
            if (s.tile > 0f)
            {
                m.SetTextureScale("_BaseMap", new Vector2(s.tile, s.tile));
                m.SetTextureScale("_BumpMap", new Vector2(s.tile, s.tile));
            }
            m.SetFloat("_Metallic", s.metallic);
            m.SetFloat("_Smoothness", s.smoothness);
            var ao = Tex(s.occlusion);
            if (ao)
            {
                m.SetTexture("_OcclusionMap", ao);
                m.SetFloat("_OcclusionStrength", 1f);
                m.EnableKeyword("_OCCLUSIONMAP");
            }
            // Hair and leather mirror no sky (B1984, build 3769): inside a barn the sky showed as a blue and purple rim along the
            // edges of a horse, and as a blue sheen on a black saddle seat. People's skin and hair have had it off all along.
            if (s.name.StartsWith("horse_coat") || s.name.StartsWith("akhal_coat") || s.name.EndsWith("_hair") || s.name == "horse_tack" || (s.name.StartsWith("tack_") && s.metallic < 0.1f))
            {
                m.SetFloat("_EnvironmentReflections", 0f);
                m.EnableKeyword("_ENVIRONMENTREFLECTIONS_OFF");
            }
            if (s.cull == "off")
            {
                m.SetFloat("_Cull", (float)CullMode.Off);
                m.doubleSidedGI = true;
            }
            if (s.alphaClip > 0f)
            {
                m.SetFloat("_AlphaClip", 1f);
                m.SetFloat("_Cutoff", s.alphaClip);
                m.EnableKeyword("_ALPHATEST_ON");
                m.SetOverrideTag("RenderType", "TransparentCutout");
                m.renderQueue = (int)RenderQueue.AlphaTest;
            }
            m.enableInstancing = s.instancing;
            AssetDatabase.CreateAsset(m, $"{Gen}/Materials/{s.name}.mat");
            return m;
        }

        /// <summary>Parts of ranch models left without their material, which the game draws flat and plain; the build fails
        /// on them (B1763).</summary>
        public static readonly List<string> Unpainted = new List<string>();

        static GameObject Prefab(string model)
        {
            if (Prefabs.TryGetValue(model, out var cached)) return cached;
            var src = AssetDatabase.LoadAssetAtPath<GameObject>($"{Art}/Models/{model}.fbx");
            if (src == null) throw new Exception("[Ranch] missing model " + model);
            var inst = (GameObject)PrefabUtility.InstantiatePrefab(src);
            foreach (var r in inst.GetComponentsInChildren<Renderer>(true))
            {
                var shared = r.sharedMaterials;
                for (int i = 0; i < shared.Length; i++)
                {
                    string key = shared[i] ? shared[i].name : "";
                    if (Materials.TryGetValue(key, out var mat)) shared[i] = mat;
                    else
                    {
                        Debug.LogWarning($"[Ranch] no material spec for '{key}' on {model}");
                        if (!Unpainted.Contains($"'{key}' on {model}")) Unpainted.Add($"'{key}' on {model}");
                    }
                }
                r.sharedMaterials = shared;
            }
            if (WalkInBarns.Contains(model)) PartLeanTo(inst, model);
            var prefab = PrefabUtility.SaveAsPrefabAsset(inst, $"{Gen}/Prefabs/{model}.prefab");
            UnityEngine.Object.DestroyImmediate(inst);
            Prefabs[model] = prefab;
            return prefab;
        }

        static float GroundY(Vector3 p) => terrain.SampleHeight(p) + terrain.transform.position.y;

        static Transform Spawn(string model, float bx, float by, float yawDeg, float scale, Transform parent)
        {
            var holder = new GameObject(model).transform;
            holder.SetParent(parent, false);
            var p = B2U(bx, by, 0f);
            p.y = GroundY(p);
            holder.position = p;
            holder.rotation = Quaternion.Euler(0f, -yawDeg, 0f);
            holder.localScale = Vector3.one * (scale > 0f ? scale : 1f);
            var inst = (GameObject)PrefabUtility.InstantiatePrefab(Prefab(model), holder);
            inst.transform.localPosition = Vector3.zero;
            return holder;
        }

        static Transform Place(string model, Placement p, Transform parent) =>
            Spawn(model, p.pos[0], p.pos[1], p.rot, p.scale, parent);

        [Serializable] class BarnStall { public float x, y, z; }
        [Serializable] class BarnGate { public float x, y, z; public int side; }
        [Serializable] class BarnData { public float floor; public float[] door; public BarnStall[] stalls; public BarnGate[] gates; }

        /// <summary>Stall markers and two lamps inside the barn, from the barn generator's data file (Blender
        /// model coordinates: x right, y back, z up; the model's front faces -y).</summary>
        static void BuildBarnInside(Transform barn) { BuildBarnInside(barn, true); }

        /// <summary>For the world's farm barns, which reuse the ranch barn model: the same swinging stall
        /// gates and one lamp, stalls for the farm's own horses (Backlog.FarmHorses, B1917; only the ranch's own barn keeps yours), and the tack room and
        /// food room fitted out like the ranch's (B1841).</summary>
        public static void BuildFarmBarnInside(Transform barn)
        {
            BuildBarnInside(barn, false);
            try { FitFarmTackRoom(barn); }
            catch (Exception e) { Debug.LogError("[Backlog] farm tack room failed: " + e); }
        }

        static void BuildBarnInside(Transform barn, bool home)
        {
            string path = Path.GetFullPath(Data + "/barn.json");
            if (!File.Exists(path)) return;
            var data = JsonUtility.FromJson<BarnData>(File.ReadAllText(path));
            int n = 0;
            foreach (var st in data.stalls ?? new BarnStall[0])
            {
                var go = new GameObject("Stall " + (++n));
                go.transform.SetParent(barn, false);
                go.transform.localPosition = new Vector3(-st.x, st.z, -st.y);
                // A stalled horse stands facing the aisle.
                go.transform.localRotation = Quaternion.LookRotation(new Vector3(st.x > 0f ? 1f : -1f, 0f, 0f));
                Backlog.FarmStall farm = null;
                if (home)
                {
                    var stall = go.AddComponent<Ranch.RanchStall>();
                    stall.number = n;
                    stall.runs = st.x > 0f ? 1f : -1f;              // the gate is at the end of the stall nearer the barn door
                }
                else
                {
                    go.name = "Farm Stall " + n;                    // a neighbor's horse lives here, not one of yours (B1917)
                    farm = go.AddComponent<Backlog.FarmStall>();
                }
                // The horse's name on a brass plate (B1759), on the fixed boards beside the gate, facing the aisle. The
                // boards' aisle side is 2.16 m from the middle of the barn (build_env.py: DW less half their thickness).
                if (File.Exists(Path.GetFullPath($"{Art}/Models/StallPlate.fbx")))
                {
                    float side = st.x > 0f ? 1f : -1f;
                    var plate = new GameObject("StallPlate " + n);
                    plate.transform.SetParent(barn, false);
                    plate.transform.localPosition = new Vector3(-side * 2.16f, st.z + 1.13f, -(st.y + 0.2f));
                    plate.transform.localRotation = Quaternion.LookRotation(new Vector3(side, 0f, 0f));
                    var board = (GameObject)PrefabUtility.InstantiatePrefab(Prefab("StallPlate"), plate.transform);
                    board.transform.localPosition = Vector3.zero;
                    var brass = plate.AddComponent<Ranch.RanchStallPlate>();
                    brass.number = n;
                    if (farm != null) farm.plate = brass;
                }
            }
            // A hinged gate on each stall's post: shut until you (or a horse) come up to it, then it swings into the stall.
            int gates = 0;
            if (File.Exists(Path.GetFullPath($"{Art}/Models/StallGate.fbx")))
            {
                foreach (var g in data.gates ?? new BarnGate[0])
                {
                    var hinge = new GameObject("StallGate " + (++gates));
                    hinge.transform.SetParent(barn, false);
                    hinge.transform.localPosition = new Vector3(-g.x, g.z, -g.y);
                    var leaf = (GameObject)PrefabUtility.InstantiatePrefab(Prefab("StallGate"), hinge.transform);
                    leaf.transform.localPosition = Vector3.zero;
                    var swing = hinge.AddComponent<Ranch.RanchGate>();
                    swing.openAngle = g.side > 0 ? -88f : 88f;      // the closed leaf runs along +Z; the stall is on the wall side
                    swing.openDistance = 1.7f;
                    swing.closeDistance = 2.0f;
                    swing.swingsPerSecond = 1.2f;
                    swing.anyHorse = true;
                    swing.midpoint = hinge.transform.TransformPoint(new Vector3(0f, 0f, 0.72f));
                    AddGateLeaf(hinge);
                }
            }
            foreach (float along in home ? new[] { -5.2f, 0f, 5.2f } : new[] { 0f })
            {
                var lamp = new GameObject("BarnLamp");
                lamp.transform.SetParent(barn, false);
                lamp.transform.localPosition = new Vector3(0f, 3.5f, along);
                var light = lamp.AddComponent<Light>();
                light.type = LightType.Point;
                light.color = new Color(1f, 0.86f, 0.66f);
                light.intensity = 6f;
                light.range = home ? 12f : 16f;
                light.shadows = LightShadows.None;
            }
            if (home)
            {
                // Loose horses use this to come and go through the doorway instead of walking at the walls.
                var door = barn.gameObject.AddComponent<Ranch.RanchBarn>();
                door.half = new Vector2(5.5f, 8f);
                door.doorOutside = new Vector3(0f, 0f, 11f);
                Debug.Log($"[Ranch] barn: {n} stalls, {gates} gates");
            }
        }

        // ------------------------------------------------------------------ colliders for walking
        static void AddMeshColliders(Transform holder)
        {
            foreach (var mf in holder.GetComponentsInChildren<MeshFilter>(true))
            {
                if (mf.sharedMesh == null) continue;
                var mc = mf.gameObject.AddComponent<MeshCollider>();
                mc.sharedMesh = mf.sharedMesh;
            }
        }

        /// <summary>Near trees get a trunk capsule (radius in model meters; the holder's scale applies). Far trees are out of reach.</summary>
        static void AddTrunkCollider(Transform holder, string model)
        {
            float radius = model == "TreeHero" ? 0.6f : model == "TreeA" ? 0.65f : model == "TreeB" ? 0.75f : model == "TreeC" ? 0.55f : 0f;
            if (radius <= 0f) return;
            var cap = holder.gameObject.AddComponent<CapsuleCollider>();
            cap.direction = 1;
            cap.radius = radius;
            cap.height = 5f;
            cap.center = new Vector3(0f, 2.5f, 0f);
        }

        /// <summary>A stall gate's leaf is solid (B1868): StallGate.fbx, 0.08 to 1.36 m from its hinge (build_env.py).</summary>
        static void AddGateLeaf(GameObject hinge)
        {
            var box = hinge.AddComponent<BoxCollider>();
            box.center = new Vector3(0f, 0.85f, 0.72f);
            box.size = new Vector3(0.1f, 1.18f, 1.28f);
        }

        /// <summary>Fence models run along Blender +X from their origin, which is Unity local -X.</summary>
        static BoxCollider AddRailCollider(Transform holder, float length, float height)
        {
            var box = holder.gameObject.AddComponent<BoxCollider>();
            box.center = new Vector3(-length / 2f, height / 2f, 0f);
            box.size = new Vector3(length, height, 0.22f);
            return box;
        }

        static void BuildFence(FenceSpec f, Transform parent)
        {
            var pts = new List<Vector2>();
            for (int i = 0; i + 1 < f.flat.Length; i += 2) pts.Add(new Vector2(f.flat[i], f.flat[i + 1]));
            if (f.kind == "gate")
            {
                var d = pts[1] - pts[0];
                var gate = Spawn("FenceGate", pts[0].x, pts[0].y, Mathf.Atan2(d.y, d.x) * Mathf.Rad2Deg, 1f, parent);
                var gateBox = AddRailCollider(gate, 3.6f, 1.4f);
                var swing = gate.gameObject.AddComponent<Ranch.RanchGate>();
                swing.midpoint = gate.TransformPoint(gateBox.center);
                swing.stabling = f.horses;
                gateBox.center += new Vector3(0f, 0f, 0.1f);      // the rails hang 12 cm to one side of the post (build_env.py)
                return;
            }
            string model = f.kind == "picket" ? "FencePicket" : "FenceBoard";
            float seg = f.kind == "picket" ? 2.0f : 2.4f;
            for (int s = 0; s + 1 < pts.Count; s++)
            {
                var a = pts[s];
                var b = pts[s + 1];
                float len = Vector2.Distance(a, b);
                int k = Mathf.Max(1, Mathf.RoundToInt(len / seg));
                float ang = Mathf.Atan2(b.y - a.y, b.x - a.x) * Mathf.Rad2Deg;
                for (int i = 0; i < k; i++)
                {
                    var p = Vector2.Lerp(a, b, (float)i / k);
                    var h = Spawn(model, p.x, p.y, ang, 1f, parent);
                    h.localScale = new Vector3(len / k / seg, 1f, 1f);
                    AddRailCollider(h, seg, f.kind == "picket" ? 1.2f : 1.4f);
                }
            }
            var end = pts[pts.Count - 1];
            Spawn("FencePost", end.x, end.y, 0f, 1f, parent);
        }

        // ------------------------------------------------------------------ terrain
        static void BuildTerrain(TerrainSpec t, TerrainLayerSpec[] layers, DetailSpec[] details)
        {
            var td = new TerrainData();
            td.heightmapResolution = t.heightRes;
            td.size = new Vector3(t.size, t.height, t.size);

            var raw = File.ReadAllBytes(Path.GetFullPath(Data + "/terrain_height.bytes"));
            int n = t.heightRes;
            var h = new float[n, n];
            for (int r = 0; r < n; r++)
                for (int c = 0; c < n; c++)
                    h[r, c] = BitConverter.ToUInt16(raw, (r * n + c) * 2) / 65535f;
            td.SetHeights(0, 0, h);

            // The TerrainData must be an asset BEFORE its layers and splat weights are set. The splat textures are
            // sub-assets; set on an in-memory TerrainData they are dropped when the scene is saved and reopened, and
            // the whole terrain falls back to the first layer (this is why the lane rendered as grass).
            AssetDatabase.CreateAsset(td, Gen + "/RanchTerrain.asset");

            var tl = new TerrainLayer[layers.Length];
            for (int i = 0; i < layers.Length; i++)
            {
                tl[i] = new TerrainLayer
                {
                    diffuseTexture = Tex(layers[i].@base),
                    normalMapTexture = Tex(layers[i].normal),
                    tileSize = new Vector2(layers[i].tile, layers[i].tile),
                    normalScale = 1f,
                    smoothness = 0f,
                    metallic = 0f,
                };
                // The dry tan lane rendered as dark mud in the stills (about half its texture's brightness, while
                // the grass held about 80%). Lift the path layer toward the concept's sunlit dirt lane.
                if (layers[i].key == "path")
                {
                    tl[i].diffuseRemapMin = Vector4.zero;
                    // The lift to 1.3 made up for the ground getting no sky fill light (B789). With the fill back the
                    // lane and the arena sand went a pale cream (path about (179,173,129) against (129,113,71) before,
                    // checks 51548320665 and 51590931957; the seasons thread saw the same in the yard): the blue sky fill
                    // lifts blue most. Scaled per channel back to the dry tan of before (0.56/0.46/0.36 came out a little
                    // red and damp-looking in check 51598404627, so blue and green are up a touch).
                    tl[i].diffuseRemapMax = new Vector4(0.55f, 0.52f, 0.50f, 1f);      // less orange (build 3765, season-yard-summer)
                    tl[i].normalScale = 0.7f;
                }
                AssetDatabase.CreateAsset(tl[i], $"{Gen}/Layer_{layers[i].key}.terrainlayer");
            }
            td.alphamapResolution = t.splatRes;
            td.terrainLayers = tl;
            var splatRaw = File.ReadAllBytes(Path.GetFullPath(Data + "/terrain_splat.bytes"));
            int sr = t.splatRes, ch = layers.Length;
            var a = new float[sr, sr, ch];
            for (int r = 0; r < sr; r++)
                for (int c = 0; c < sr; c++)
                    for (int k = 0; k < ch; k++)
                        a[r, c, k] = splatRaw[(r * sr + c) * ch + k] / 255f;
            td.SetAlphamaps(0, 0, a);

            // Ground cover: one density byte per cell per layer, in the order of layout.details.
            td.SetDetailResolution(t.detailRes, 32);
            td.SetDetailScatterMode(DetailScatterMode.InstanceCountMode);
            int layerCount = details.Length;
            if (layerCount > 0)
            {
                var protos = new DetailPrototype[layerCount];
                for (int i = 0; i < layerCount; i++) protos[i] = GrassPrototype(details[i]);
                td.detailPrototypes = protos;
                var detailRaw = File.ReadAllBytes(Path.GetFullPath(Data + "/grass_density.bytes"));
                int dr = t.detailRes;
                if (detailRaw.Length != dr * dr * layerCount)
                    throw new Exception($"[Ranch] grass_density.bytes is {detailRaw.Length} bytes, expected {dr * dr * layerCount}");
                for (int layer = 0; layer < layerCount; layer++)
                {
                    var d = new int[dr, dr];
                    for (int r = 0; r < dr; r++)
                        for (int c = 0; c < dr; c++)
                            d[r, c] = detailRaw[(r * dr + c) * layerCount + layer];
                    td.SetDetailLayer(0, 0, layer, d);
                }
            }
            EditorUtility.SetDirty(td);
            AssetDatabase.SaveAssets();

            var go = Terrain.CreateTerrainGameObject(td);
            go.name = "Terrain";
            go.transform.position = new Vector3(-t.size / 2f, 0f, -t.size / 2f);
            terrain = go.GetComponent<Terrain>();
            var tm = new Material(Shader.Find("World/Terrain/Lit") ?? Shader.Find("Universal Render Pipeline/Terrain/Lit")) { name = "RanchTerrain" };
            // Sky fill light on the ground (B789). On phones URP works the sky's fill light out per vertex, and the
            // terrain shader's normal-mapped path passes none on (its "SH" is zero) unless the terrain's per-pixel
            // normal is on. A material made in code has that switch's value but not its keyword, so the ranch ground
            // got no fill at all: slopes facing away from the sun went near black in every season.
            tm.SetFloat("_EnableInstancedPerPixelNormal", 1f);
            tm.EnableKeyword("_TERRAIN_INSTANCED_PERPIXEL_NORMAL");
            AssetDatabase.CreateAsset(tm, Gen + "/Materials/RanchTerrain.mat");
            terrain.materialTemplate = tm;
            terrain.drawInstanced = true;
            terrain.heightmapPixelError = 4f;
            terrain.basemapDistance = 250f;
            terrain.detailObjectDistance = t.grassDistance;
            terrain.detailObjectDensity = 1f;
            terrain.shadowCastingMode = ShadowCastingMode.On;
        }

        static DetailPrototype GrassPrototype(DetailSpec d) => new DetailPrototype
        {
            prototype = Prefab(d.model),
            usePrototypeMesh = true,
            renderMode = DetailRenderMode.VertexLit,
            useInstancing = true,
            minWidth = d.minW > 0f ? d.minW : 0.8f,
            maxWidth = d.maxW > 0f ? d.maxW : 1.3f,
            minHeight = d.minH > 0f ? d.minH : 0.75f,
            maxHeight = d.maxH > 0f ? d.maxH : 1.25f,
            noiseSpread = 0.4f,
            alignToGround = 0.9f,        // as World.WorldGrass: no shelves of tufts on a slope (B1984)
            healthyColor = Color.white,
            dryColor = new Color(0.95f, 0.94f, 0.86f),
        };

        // ------------------------------------------------------------------ light, sky, camera
        static void BuildLighting(SunSpec sun)
        {
            var go = new GameObject("Sun");
            var light = go.AddComponent<Light>();
            light.type = LightType.Directional;
            light.color = new Color(sun.color[0], sun.color[1], sun.color[2]);
            light.intensity = sun.intensity;
            light.shadows = LightShadows.Soft;
            light.shadowStrength = RanchClock.DayShadow;
            go.transform.rotation = Quaternion.LookRotation(B2U(sun.dir[0], sun.dir[1], sun.dir[2]).normalized);
            RenderSettings.sun = light;

            var cube = AssetDatabase.LoadAssetAtPath<Cubemap>(Art + "/Sky/sky_farm_2k.hdr");
            // A change to the import rules alone does not import a picture again when the build starts from a saved
            // Library, so the sky kept its smaller copies, and the thin lines where the cube's faces meet, through
            // build 3748 (B1984). A sky that still has them is imported again here, under the rules as they now stand.
            if (cube != null && cube.mipmapCount > 1)
            {
                Debug.Log($"[Ranch] sky picture still had {cube.mipmapCount} sizes: importing it again");
                AssetDatabase.ImportAsset(Art + "/Sky/sky_farm_2k.hdr", ImportAssetOptions.ForceUpdate);
                cube = AssetDatabase.LoadAssetAtPath<Cubemap>(Art + "/Sky/sky_farm_2k.hdr");
                Debug.Log($"[Ranch] sky picture now has {(cube != null ? cube.mipmapCount : 0)} sizes");
            }
            var sky = new Material(Shader.Find("Ranch/Skybox/Cubemap") ?? Shader.Find("Skybox/Cubemap")) { name = "RanchSky" };
            if (cube) sky.SetTexture("_Tex", cube);
            else Debug.LogWarning("[Ranch] sky cubemap failed to import");
            sky.SetFloat("_Exposure", 1.15f);
            sky.SetFloat("_Rotation", 0f);
            AssetDatabase.CreateAsset(sky, Gen + "/Materials/RanchSky.mat");
            RenderSettings.skybox = sky;

            RenderSettings.ambientMode = AmbientMode.Trilight;
            // Sun and fill are balanced so sunlit white paint lands just under clipping before the Neutral tonemap.
            // (The first M1 render used a sun of 2.4 with a bright fill, which washed the whole frame out.)
            RenderSettings.ambientSkyColor = RanchClock.DaySky;
            RenderSettings.ambientEquatorColor = RanchClock.DaySide;
            RenderSettings.ambientGroundColor = RanchClock.DayGround;
            if (cube)
            {
                RenderSettings.defaultReflectionMode = DefaultReflectionMode.Custom;
                // What surfaces mirror: the same sky without its sun, which the Sun light already gives them (B1757).
                var mirrored = AssetDatabase.LoadAssetAtPath<Cubemap>(Art + "/Sky/sky_farm_reflect.hdr");
                if (!mirrored) Debug.LogWarning("[Ranch] mirrored sky failed to import");
                RenderSettings.customReflectionTexture = mirrored ? mirrored : cube;
                RenderSettings.reflectionIntensity = 0.55f;
            }
            RenderSettings.fog = true;
            RenderSettings.fogMode = FogMode.Linear;
            RenderSettings.fogColor = new Color(0.72f, 0.83f, 0.95f);
            // Mixed in true color the same haze covers dark woods and hills about twice as thickly as it did on a screen's own
            // numbers, and wide views went to flat gray bands from 400 m out (B2320, build 3769). So it starts later: about as
            // much as before at every distance to the eye, and all of it still where the view ends.
            RenderSettings.fogStartDistance = 420f;
            RenderSettings.fogEndDistance = 1500f;
        }

        static void BuildCamera(CameraSpec c)
        {
            var go = new GameObject("Main Camera") { tag = "MainCamera" };
            var cam = go.AddComponent<Camera>();
            cam.fieldOfView = c.fovY;
            cam.nearClipPlane = 0.1f;          // was 0.3, wider than the body: walls were cut open up close (B560)
            cam.farClipPlane = 1500f;
            cam.clearFlags = CameraClearFlags.Skybox;
            go.transform.position = B2U(c.pos[0], c.pos[1], c.pos[2]);
            go.transform.LookAt(B2U(c.target[0], c.target[1], c.target[2]));
            var data = cam.GetUniversalAdditionalCameraData();
            data.renderPostProcessing = true;
            data.antialiasing = AntialiasingMode.SubpixelMorphologicalAntiAliasing;
            data.antialiasingQuality = AntialiasingQuality.High;
            go.AddComponent<AudioListener>();
            go.AddComponent<Ranch.RanchBootstrap>();

            // The camera rides on a walking rig. It keeps the concept pose in the saved scene (and the CI screenshot);
            // RanchPlayer raises it to eye height once the player first moves.
            var rig = new GameObject("Player");
            var feet = go.transform.position;
            feet.y = GroundY(feet);
            rig.transform.position = feet;
            var body = rig.AddComponent<CharacterController>();
            body.height = 1.75f;
            body.radius = 0.3f;
            body.center = new Vector3(0f, 0.9f, 0f);
            body.stepOffset = 0.35f;
            body.slopeLimit = 50f;
            body.skinWidth = 0.04f;
            go.transform.SetParent(rig.transform, true);
            var player = rig.AddComponent<Ranch.RanchPlayer>();
            rig.AddComponent<Ranch.RanchChampionship>();     // town championships (B235)
            player.view = go.transform;
            player.boundsCenter = B2U(2f, 10f, 0f);
        }

        // ------------------------------------------------------------------ care props and jumps
        // prefab, Blender x, Blender y, facing (0 looks down the lane toward the gate), talking
        static readonly (string prefab, float x, float y, float rot, bool talk)[] PeopleSpots =
        {
            ("Townsfolk_Frank", -7.0f, 17.0f, 20f, false),
            ("Townsfolk_Mary", -8.0f, 18.6f, -40f, false),
            ("Townsfolk_Rosa", 11.4f, 4.4f, -70f, true),
            ("Townsfolk_Juan", 12.5f, 3.9f, 110f, true),
            ("Townsfolk_Ray", 3.4f, 14.0f, -60f, true),
            ("Townsfolk_Mark", 4.5f, 14.5f, 120f, true),
            ("Townsfolk_Gary", 13.0f, 31.0f, 10f, false),
            ("Background_Female_Adult_04", 1.6f, 2.0f, 15f, false),
            ("Background_Male_Adult_05", -3.0f, 8.0f, -20f, false),
            ("Background_Female_Adult_08", 14.0f, 29.6f, 190f, true),
            ("Background_Male_Adult_13", 20.0f, 28.0f, 30f, false),
            ("Background_Female_Adult_13", 6.0f, 24.0f, 0f, false),
            ("Background_Wood_Male_01", -2.0f, 30.0f, -30f, false),
            // The stablehands (Danny, Joe, Addie, Caroline) stand in town now; the people track places them (B230).
        };

        static void BuildPeople(Transform parent)
        {
            People.EditorTools.PeopleBuilder.EnsureBuilt();
            string dir = People.EditorTools.PeopleBuilder.PrefabDir;

            // The rider figure is hidden until the player mounts; RanchPlayer seats it on the horse.
            var riderPrefab = AssetDatabase.LoadAssetAtPath<GameObject>(dir + "/Rider.prefab");
            var player = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchPlayer>();
            if (riderPrefab != null && player != null)
            {
                var rider = (GameObject)PrefabUtility.InstantiatePrefab(riderPrefab);
                rider.name = "Rider";
                player.riderFigure = rider.transform;
                player.riderAnchor = rider.transform.Find("SeatAnchor");
                rider.SetActive(false);
                Creator.EditorTools.CreatorSetup.Install(player, rider);   // character creator (B225): boy figure and picks
            }
            else Debug.LogWarning("[Ranch] rider prefab or player missing");

            var group = new GameObject("People").transform;
            group.SetParent(parent, false);
            int placed = 0;
            foreach (var spot in PeopleSpots)
            {
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{dir}/{spot.prefab}.prefab");
                if (prefab == null) { Debug.LogWarning("[Ranch] person prefab missing: " + spot.prefab); continue; }
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, group);
                var pos = B2U(spot.x, spot.y, 0f);
                pos.y = GroundY(pos);
                go.transform.SetPositionAndRotation(pos, Quaternion.Euler(0f, -spot.rot, 0f));
                var cap = go.AddComponent<CapsuleCollider>();
                cap.center = new Vector3(0f, 0.88f, 0f);
                cap.height = 1.76f;
                cap.radius = 0.26f;
                go.AddComponent<Ranch.RanchPerson>().talking = spot.talk;
                placed++;
            }
            Debug.Log($"[Ranch] people placed: {placed} of {PeopleSpots.Length}");
        }

        static Transform ranchBarn;

        /// <summary>Two barn cats (B209): a gray one on the hay bales and a ginger one on a feed barrel, each
        /// washing a paw. Spots are in the barn model's own coordinates like the stalls (x right, y back, z up).</summary>
        static void BuildCats(Transform barn)
        {
            if (!File.Exists(Path.GetFullPath($"{Art}/Models/BarnCat.fbx"))) return;
            var clip = AssetDatabase.LoadAllAssetsAtPath($"{Art}/Models/BarnCat.fbx").OfType<AnimationClip>()
                .FirstOrDefault(c => !c.name.StartsWith("__preview__"));
            AnimatorController ctrl = null;
            if (clip != null)
            {
                ctrl = AnimatorController.CreateAnimatorControllerAtPath($"{Gen}/BarnCat.controller");
                ctrl.AddParameter(new AnimatorControllerParameter { name = "Pace", type = AnimatorControllerParameterType.Float, defaultFloat = 1f });
                var state = ctrl.layers[0].stateMachine.AddState("Groom");
                state.motion = clip;
                state.speedParameterActive = true;
                state.speedParameter = "Pace";
            }
            // The walking cat (B572): a second model, shown while a cat walks between its places in the barn.
            AnimatorController walkCtrl = null;
            float walkSpeed = 0.22f;
            bool hasWalk = File.Exists(Path.GetFullPath($"{Art}/Models/BarnCatWalk.fbx"));
            if (hasWalk)
            {
                var wclip = AssetDatabase.LoadAllAssetsAtPath($"{Art}/Models/BarnCatWalk.fbx").OfType<AnimationClip>()
                    .FirstOrDefault(c => !c.name.StartsWith("__preview__"));
                if (wclip != null)
                {
                    walkCtrl = AnimatorController.CreateAnimatorControllerAtPath($"{Gen}/BarnCatWalk.controller");
                    walkCtrl.AddParameter(new AnimatorControllerParameter { name = "Pace", type = AnimatorControllerParameterType.Float, defaultFloat = 1f });
                    var ws = walkCtrl.layers[0].stateMachine.AddState("Walk");
                    ws.motion = wclip;
                    ws.speedParameterActive = true;
                    ws.speedParameter = "Pace";
                }
                string wj = Path.GetFullPath(Data + "/cat_walk.json");
                if (File.Exists(wj))
                {
                    var m = System.Text.RegularExpressions.Regex.Match(File.ReadAllText(wj), "\"speed\"\\s*:\\s*([0-9.]+)");
                    if (m.Success) walkSpeed = float.Parse(m.Groups[1].Value, System.Globalization.CultureInfo.InvariantCulture);
                }
            }
            // name, x, y, z, facing (degrees, 0 = toward the front door), coat texture, fur texture, pace, size
            var cats = new (string name, float x, float y, float z, float face, string coat, string fur, float pace, float size)[]
            {
                ("Gray barn cat", -3.42f, 7.36f, 0.2f + 0.72f, 35f, "", "", 1f, 1f),
                ("Ginger barn cat", 3.0f, 7.35f, 0.2f + 0.87f, -30f, "Textures/cat_coat_ginger.jpg", "Textures/cat_fur_ginger_atlas.png", 0.82f, 0.92f),
            };
            int n = 0;
            foreach (var c in cats)
            {
                var holder = new GameObject(c.name).transform;
                holder.SetParent(barn, false);
                holder.localPosition = new Vector3(-c.x, c.z, -c.y);
                // The model faces Unity +Z; the barn's front door is at local +Z.
                holder.localRotation = Quaternion.Euler(0f, c.face, 0f);
                holder.localScale = Vector3.one * c.size;
                var inst = (GameObject)PrefabUtility.InstantiatePrefab(Prefab("BarnCat"), holder);
                inst.transform.localPosition = Vector3.zero;
                var an = inst.GetComponent<Animator>();
                if (an == null) an = inst.AddComponent<Animator>();
                an.runtimeAnimatorController = ctrl;
                an.applyRootMotion = false;
                an.cullingMode = AnimatorCullingMode.CullUpdateTransforms;
                var cat = holder.gameObject.AddComponent<Ranch.RanchCat>();
                cat.coat = Tex(c.coat);
                cat.fur = Tex(c.fur);
                cat.pace = c.pace;
                cat.startAt = n * 0.37f;
                if (hasWalk && walkCtrl != null)
                {
                    var walker = (GameObject)PrefabUtility.InstantiatePrefab(Prefab("BarnCatWalk"), holder);
                    walker.name = "Walking";
                    walker.transform.localPosition = Vector3.zero;
                    var wa = walker.GetComponent<Animator>();
                    if (wa == null) wa = walker.AddComponent<Animator>();
                    wa.runtimeAnimatorController = walkCtrl;
                    wa.applyRootMotion = false;
                    wa.cullingMode = AnimatorCullingMode.CullUpdateTransforms;
                    walker.SetActive(false);
                    cat.walker = walker;
                    cat.walkerCoat = Tex(n == 0 ? "Textures/cat_walk_gray.jpg" : "Textures/cat_walk_ginger.jpg");
                    cat.walkSpeed = walkSpeed;
                    cat.sitter = inst;
                    // The walking model's standing pose (its bind pose), which the game stands and sits it from (B655).
                    var cRestBones = new List<Transform>(); var cRestRot = new List<Quaternion>(); var cRestPos = new List<Vector3>();
                    foreach (var cSmr in walker.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                    {
                        if (cSmr.sharedMesh == null) continue;
                        var cBones = cSmr.bones;
                        var cBind = cSmr.sharedMesh.bindposes;
                        if (cBind.Length != cBones.Length) continue;
                        for (int bi = 0; bi < cBones.Length; bi++)
                        {
                            if (cBones[bi] == null || cRestBones.Contains(cBones[bi])) continue;
                            int bj = System.Array.IndexOf(cBones, cBones[bi].parent);
                            if (bj < 0) continue;                       // the top bone keeps what the clip gives it
                            var cRel = cBind[bj] * cBind[bi].inverse;      // the bone in its parent's space at bind
                            Vector3 cz = cRel.GetColumn(2), cy = cRel.GetColumn(1);
                            if (cz.sqrMagnitude < 1e-10f || cy.sqrMagnitude < 1e-10f) continue;
                            cRestBones.Add(cBones[bi]); cRestRot.Add(Quaternion.LookRotation(cz, cy)); cRestPos.Add(cRel.GetColumn(3));
                        }
                    }
                    cat.restBones = cRestBones.ToArray(); cat.restRot = cRestRot.ToArray(); cat.restPos = cRestPos.ToArray();
                    if (cRestBones.Count > 0)
                    {
                        float cOff = 0f;
                        for (int bi = 0; bi < cRestBones.Count; bi++) cOff = Mathf.Max(cOff, (cRestBones[bi].localPosition - cRestPos[bi]).magnitude);
                        Debug.Log($"[Ranch] cat standing pose: {cRestBones.Count} bones from the bind pose; farthest from the model's own pose {cOff:0.000} (bone units)");
                    }
                }
                // Other places it sits (B572): by the stall fronts along the aisle and by the back bay, on the floor
                // (barn frame x, y; floor 0.2), clear of the middle where horses walk. Each cat has its own side.
                var spots = n == 0
                    ? new[] { (-1.75f, 4.6f, 70f), (-1.75f, -1.4f, 110f), (-1.2f, 7.1f, 160f) }
                    : new[] { (1.75f, 2.2f, -70f), (1.75f, -3.6f, -110f), (1.1f, 6.9f, -160f) };
                cat.perches = spots.Select(sp => new Vector3(sp.Item1 * -1f, 0.2f, -sp.Item2)).ToArray();
                cat.perchFacing = spots.Select(sp => sp.Item3).ToArray();
                n++;
            }
            Debug.Log($"[Ranch] barn cats: {n}, clip {(clip != null ? clip.name : "none")}");
        }

        /// <summary>The wash pad (3.3 x 4.6 m, top 0.12 below the holder) sits 3 cm proud of the highest ground under
        /// it, and no grass grows through it: the terrain's ground cover is cleared under the pad and half a meter
        /// around it.</summary>
        static void SeatWashPad(Transform holder)
        {
            if (terrain == null) return;
            const float hx = 1.65f, hz = 2.3f, top = -0.12f, margin = 0.5f;
            float high = float.MinValue;
            for (int i = 0; i <= 6; i++)
                for (int j = 0; j <= 8; j++)
                {
                    Vector3 w = holder.TransformPoint(new Vector3(-hx + 2f * hx * i / 6f, 0f, -hz + 2f * hz * j / 8f));
                    high = Mathf.Max(high, terrain.SampleHeight(w) + terrain.transform.position.y);
                }
            float lift = high + 0.03f - holder.TransformPoint(new Vector3(0f, top, 0f)).y;
            if (lift > 0f) holder.position += Vector3.up * Mathf.Min(lift, 0.6f);

            int cleared = ClearGroundCover(holder, hx, hz, margin);
            Debug.Log($"[Ranch] wash pad: lifted {Mathf.Max(0f, lift):0.00} m, ground cover cleared in {cleared} cells");
        }

        /// <summary>Clears the terrain's grass and flowers in a box of half sizes hx, hz (plus margin) around the
        /// holder, in its own frame, so nothing grows through a pad or a bed. Returns the cells cleared.</summary>
        static int ClearGroundCover(Transform holder, float hx, float hz, float margin)
        {
            if (terrain == null) return 0;
            var td = terrain.terrainData;
            int res = td.detailResolution, layers = td.detailPrototypes.Length;
            Vector3 size = td.size, origin = terrain.transform.position;
            int x0 = res, x1 = -1, z0 = res, z1 = -1;
            foreach (var c in new[] { new Vector3(-hx - margin, 0f, -hz - margin), new Vector3(hx + margin, 0f, -hz - margin),
                                      new Vector3(-hx - margin, 0f, hz + margin), new Vector3(hx + margin, 0f, hz + margin) })
            {
                Vector3 w = holder.TransformPoint(c) - origin;
                int cx = Mathf.FloorToInt(w.x / size.x * res), cz = Mathf.FloorToInt(w.z / size.z * res);
                x0 = Mathf.Min(x0, cx); x1 = Mathf.Max(x1, cx); z0 = Mathf.Min(z0, cz); z1 = Mathf.Max(z1, cz);
            }
            x0 = Mathf.Clamp(x0, 0, res - 1); x1 = Mathf.Clamp(x1, 0, res - 1); z0 = Mathf.Clamp(z0, 0, res - 1); z1 = Mathf.Clamp(z1, 0, res - 1);
            int wdt = x1 - x0 + 1, hgt = z1 - z0 + 1;
            if (wdt <= 0 || hgt <= 0) return 0;
            int cleared = 0;
            for (int l = 0; l < layers; l++)
            {
                var d = td.GetDetailLayer(x0, z0, wdt, hgt, l);
                for (int r = 0; r < hgt; r++)
                    for (int c = 0; c < wdt; c++)
                    {
                        Vector3 wp = origin + new Vector3((x0 + c + 0.5f) / res * size.x, 0f, (z0 + r + 0.5f) / res * size.z);
                        Vector3 lp = holder.InverseTransformPoint(wp);
                        if (Mathf.Abs(lp.x) <= hx + margin && Mathf.Abs(lp.z) <= hz + margin && d[r, c] != 0) { d[r, c] = 0; cleared++; }
                    }
                td.SetDetailLayer(x0, z0, l, d);
            }
            EditorUtility.SetDirty(td);
            return cleared;
        }

        /// <summary>A prop marked inBarn stands on the barn floor; its position is in the barn model's own
        /// coordinates (x right, y back, front door at -y), like the stalls in barn.json. A prop with no model
        /// is only a station at something already modeled (the hay station is the barn's stacked bales).</summary>
        static void BuildProp(PropSpec p, Transform parent)
        {
            bool bare = string.IsNullOrEmpty(p.model);
            if (!bare && !File.Exists(Path.GetFullPath($"{Art}/Models/{p.model}.fbx"))) { Debug.LogWarning("[Ranch] prop model missing: " + p.model); return; }
            Transform holder;
            if (bare)
            {
                holder = new GameObject(p.kind == "hay" ? "HayStack" : p.kind == "grain" ? "GrainBin" : p.kind).transform;
                holder.SetParent(parent, false);
            }
            else holder = Spawn(p.model, p.inBarn ? 0f : p.pos[0], p.inBarn ? 0f : p.pos[1], p.rot, 1f, parent);
            if (p.inBarn)
            {
                if (ranchBarn == null) { Debug.LogWarning("[Ranch] no barn for prop " + holder.name); return; }
                holder.SetParent(ranchBarn, false);
                holder.localPosition = new Vector3(-p.pos[0], 0.2f, -p.pos[1]);      // 0.2 = the barn floor above the ground
                holder.localRotation = Quaternion.Euler(0f, -p.rot, 0f);
                holder.localScale = Vector3.one;
            }
            var go = holder.gameObject;
            switch (p.kind)
            {
                case "trough":
                {
                    var box = go.AddComponent<BoxCollider>();
                    box.center = new Vector3(0f, 0.31f, 0f);
                    box.size = new Vector3(1.9f, 0.62f, 0.78f);
                    var st = go.AddComponent<Ranch.RanchStation>();
                    st.kind = Ranch.RanchStation.Kind.Trough;
                    var water = (GameObject)PrefabUtility.InstantiatePrefab(Prefab("TroughWater"), holder);
                    water.transform.localPosition = new Vector3(0f, 0.2f, 0f);
                    st.water = water.transform;
                    break;
                }
                case "pump":
                {
                    var cap = go.AddComponent<CapsuleCollider>();
                    cap.center = new Vector3(0f, 0.65f, 0f);
                    cap.radius = 0.16f;
                    cap.height = 1.3f;
                    var st = go.AddComponent<Ranch.RanchStation>();
                    st.kind = Ranch.RanchStation.Kind.Pump;
                    st.reach = 2.0f;
                    break;
                }
                case "hay":
                {
                    if (!bare)
                    {
                        var box = go.AddComponent<BoxCollider>();
                        box.center = new Vector3(0f, 0.36f, -0.3f);
                        box.size = new Vector3(2.1f, 0.72f, 1.15f);
                    }
                    var st = go.AddComponent<Ranch.RanchStation>();
                    st.kind = Ranch.RanchStation.Kind.Hay;
                    st.reach = 2.6f;
                    break;
                }
                case "wash":
                {
                    // Wash rack behind the barn (Tools/blender/build_washrack.py): walkable pad and two tie posts.
                    var pad = go.AddComponent<BoxCollider>();
                    pad.center = new Vector3(0.095f, -0.5f, 0f);     // reaches the barn foundation at +x
                    pad.size = new Vector3(3.49f, 0.76f, 4.6f);
                    foreach (float x in new[] { -1.2f, 1.2f })
                    {
                        var post = go.AddComponent<BoxCollider>();
                        post.center = new Vector3(x, 0.63f, -1.95f);
                        post.size = new Vector3(0.16f, 2.2f, 0.16f);
                    }
                    var st = go.AddComponent<Ranch.RanchStation>();
                    st.kind = Ranch.RanchStation.Kind.Wash;
                    st.reach = 3.0f;
                    SeatWashPad(holder);
                    break;
                }
                case "garden":
                {
                    // Kitchen garden (Tools/blender/build_garden.py, backlog B247): six raised beds in two rows. What
                    // grows in them is loaded when it is planted (Backlog.Garden, Backlog.GardenPlants; B1508).
                    if (Materials.TryGetValue("garden_plants", out var plantLook)) go.AddComponent<Backlog.GardenPlants>().look = plantLook;
                    else Debug.LogWarning("[Ranch] garden: no garden_plants material, the beds will grow without their look");
                    float low = float.MaxValue;
                    foreach (float x in new[] { -2.3f, 0f, 2.3f })
                        foreach (float z in new[] { -1.05f, 1.05f })
                            low = Mathf.Min(low, GroundY(holder.TransformPoint(new Vector3(x, 0f, z))));
                    if (low < float.MaxValue) holder.position = new Vector3(holder.position.x, low, holder.position.z);
                    int n = 0;
                    foreach (float by in new[] { -0.8f, 0.8f })
                        foreach (float bx in new[] { -1.6f, 0f, 1.6f })
                        {
                            var bed = new GameObject("GardenBed" + n++).transform;
                            bed.SetParent(holder, false);
                            bed.localPosition = new Vector3(-bx, 0.37f, -by);        // the soil top, in the model's frame
                            var col = go.AddComponent<BoxCollider>();
                            col.center = new Vector3(-bx, 0.225f, -by);
                            col.size = new Vector3(1.26f, 0.45f, 0.48f);
                        }
                    // Water at the garden itself (B1802): a hand pump beside the can, its spout toward it. It is no
                    // RanchStation: the barn's pump is the one that fills the trough and can be repaired.
                    var pump = new GameObject("GardenPump").transform;
                    pump.SetParent(holder, false);
                    pump.localPosition = new Vector3(-3.01f, 0f, -0.2f);
                    pump.localRotation = Quaternion.Euler(0f, -137f, 0f);
                    pump.position = new Vector3(pump.position.x, GroundY(pump.position) - 0.03f, pump.position.z);
                    var pumpLook = (GameObject)PrefabUtility.InstantiatePrefab(Prefab("WaterPump"), pump);
                    pumpLook.transform.localPosition = Vector3.zero;
                    var pumpBody = pump.gameObject.AddComponent<CapsuleCollider>();
                    pumpBody.center = new Vector3(0f, 0.65f, 0f);
                    pumpBody.radius = 0.16f;
                    pumpBody.height = 1.3f;
                    int cleared = ClearGroundCover(holder, 3.45f, 1.35f, 0.35f);
                    Debug.Log($"[Ranch] garden: {n} beds, ground cover cleared in {cleared} cells");
                    break;
                }
                case "grain":
                {
                    // The barn's lidded feed barrels (build_env.py) hold the free grain (design point 13).
                    var st = go.AddComponent<Ranch.RanchStation>();
                    st.kind = Ranch.RanchStation.Kind.Grain;
                    st.reach = 2.2f;
                    break;
                }
                case "jump":
                {
                    var box = go.AddComponent<BoxCollider>();
                    box.center = new Vector3(0f, 0.39f, 0f);
                    box.size = new Vector3(3.3f, 0.78f, 0.14f);
                    var jump = go.AddComponent<Ranch.RanchJump>();
                    // Standards and two loose poles in place of the one-piece model, so the top rail can fall.
                    if (File.Exists(Path.GetFullPath($"{Art}/Models/JumpStandards.fbx")) && File.Exists(Path.GetFullPath($"{Art}/Models/JumpPole.fbx")))
                    {
                        UnityEngine.Object.DestroyImmediate(holder.GetChild(0).gameObject);
                        var stands = (GameObject)PrefabUtility.InstantiatePrefab(Prefab("JumpStandards"), holder);
                        stands.transform.localPosition = Vector3.zero;
                        var poles = new List<Transform>();
                        foreach (float height in new[] { 0.72f, 0.42f })
                        {
                            var pole = (GameObject)PrefabUtility.InstantiatePrefab(Prefab("JumpPole"), holder);
                            pole.transform.localPosition = new Vector3(0f, height, 0f);
                            pole.name = "Pole";
                            poles.Add(pole.transform);
                        }
                        jump.poles = poles.ToArray();
                    }
                    break;
                }
            }
        }

        // ------------------------------------------------------------------ horse
        [Serializable] class HorseClipSpeeds { public float Walk = 1.3f, Trot = 3f, Canter = 5f, Gallop = 5f; }
        [Serializable] class HorseJump { public string clip = "Jump"; public float start, takeoff = 1f, air = 0.4f, length = 2f, speed = 5f; }
        [Serializable] class HorseData
        {
            public HorseClipSpeeds clipSpeeds = new HorseClipSpeeds();
            public HorseJump jump = new HorseJump();
            public float[] gaits;
        }

        public static AnimationClip HorseClip(string model, string name)
        {
            return Grounded(model, name, AssetDatabase.LoadAllAssetsAtPath($"{Art}/Models/{model}.fbx").OfType<AnimationClip>()
                .FirstOrDefault(c => !c.name.StartsWith("__preview__") && (c.name == name || c.name.EndsWith("|" + name))));
        }

        static readonly Dictionary<string, AnimatorController> HorseControllers = new Dictionary<string, AnimatorController>();

        // Coats for herd horses: a multiplier on the model's own coat, and a plain name for it.
        // Each has a name, a coat texture made by Tools/blender/coat_variants.py ("" = the model's own), a tint
        // on it and a tint for mane and tail. Every wild horse draws one at random when a new game starts.
        static readonly (string name, string tex, Color tint, Color hair)[] PaintCoats =
        {
            ("Pinto", "", Color.white, Color.white),
            ("Dark pinto", "", new Color(0.6f, 0.5f, 0.44f), new Color(0.7f, 0.65f, 0.6f)),
            ("Black pinto", "Textures/horse_coat_piebald.jpg", Color.white, new Color(0.45f, 0.45f, 0.45f)),
            ("Bay", "Textures/horse_coat_bay.jpg", Color.white, new Color(0.3f, 0.28f, 0.27f)),
            ("Dark bay", "Textures/horse_coat_bay.jpg", new Color(0.66f, 0.6f, 0.58f), new Color(0.25f, 0.24f, 0.24f)),
            ("Chestnut", "Textures/horse_coat_chestnut.jpg", Color.white, new Color(0.85f, 0.6f, 0.45f)),
            ("Black", "Textures/horse_coat_black.jpg", Color.white, new Color(0.22f, 0.22f, 0.22f)),
            ("Buckskin", "Textures/horse_coat_palomino.jpg", Color.white, new Color(0.3f, 0.28f, 0.27f)),
            ("Dun", "Textures/horse_coat_buckskin.jpg", Color.white, new Color(0.4f, 0.36f, 0.33f)),
        };
        static readonly (string name, string tex, Color tint, Color hair)[] AkhalCoats =
        {
            ("Bay", "", Color.white, Color.white),
            ("Dark bay", "", new Color(0.62f, 0.56f, 0.54f), Color.white),
            ("Black", "Textures/akhal_coat_black.jpg", Color.white, new Color(0.5f, 0.5f, 0.5f)),
            ("Chestnut", "Textures/akhal_coat_chestnut.jpg", Color.white, new Color(1f, 0.8f, 0.65f)),
            ("Palomino", "Textures/akhal_coat_palomino.jpg", Color.white, Color.white),
            ("Gray", "Textures/akhal_coat_gray.jpg", Color.white, new Color(0.8f, 0.8f, 0.8f)),
        };

        /// <summary>Three wild herds of five to seven. They are built parked out on the land; RanchHerd moves
        /// each one to a random open spot when the game starts.</summary>
        // Wild Horse Flats (world data places list): middle and size of the open ground, and its herd.
        static readonly Vector3 FlatsCenter = new Vector3(-3000f, 0f, 420f);
        const float FlatsRadius = 380f;
        const int FlatsHerdSize = 8;

        static RanchHerd[] BuildHerds(Layout layout, Transform parent)
        {
            var specs = (layout.horses ?? new HorseSpec[0])
                .Where(h => h.pos != null && File.Exists(Path.GetFullPath($"{Art}/Models/{h.model}.fbx"))).ToArray();
            if (specs.Length == 0) return new RanchHerd[0];
            // The paint horse is half the triangles of the Akhal-Teke, so it makes up most of each herd.
            var light = specs.OrderBy(h => h.model.Contains("Akhal") ? 1 : 0).ToArray();
            var rng = new System.Random(4217);
            var root = new GameObject("WildHerds").transform;
            root.SetParent(parent, false);
            var herds = new List<RanchHerd>();
            int[] sizes = Breeds.EditorTools.BreedSetup.HerdSizes;   // herds 4 and 5 carry the chart breeds (Dec 23)
            string[] kinds = { "mare", "mare", "mare", "colt", "filly", "mare", "stallion" };
            Vector3 center = B2U(2f, 10f, 0f);
            var used = new HashSet<string>();
            // With the world present, one more herd lives out on Wild Horse Flats, the open grass on the old sea
            // bed about 3 km west of the ranch (map place at Unity x -3000, z 420, radius 380 m; sea thread, Dec 24).
            bool flats = AppDomain.CurrentDomain.GetAssemblies().Any(asm => asm.GetType("World.EditorTools.WorldBuilder") != null);
            int herdCount = sizes.Length + (flats ? 1 : 0);
            for (int k = 0; k < herdCount; k++)
            {
                bool onFlats = k == sizes.Length;
                var go = new GameObject(onFlats ? "HerdWildHorseFlats" : "Herd" + (k + 1));
                go.transform.SetParent(root, false);
                // Herds 4 and 5 sit between the first three, a little farther out.
                float ang = (k < 3 ? 40f + 120f * k : 100f + 120f * (k - 3)) * Mathf.Deg2Rad, hr = k < 3 ? 150f : 200f;
                float bx = 2f + Mathf.Sin(ang) * hr, by = 10f + Mathf.Cos(ang) * hr;
                if (onFlats) { bx = -FlatsCenter.x; by = -FlatsCenter.z; }          // B2U(x, y) = (-x, z, -y)
                go.transform.position = B2U(bx, by, 0f);
                var herd = go.AddComponent<RanchHerd>();
                var members = new List<RanchHorse>();
                int count = onFlats ? FlatsHerdSize : sizes[k];
                for (int i = 0; i < count; i++)
                {
                    // Mostly the lighter model; one of the other in each herd.
                    var src = i == 2 && specs.Length > 1 ? light[light.Length - 1] : light[0];
                    // Breeds (Assets/Breeds): each wild horse is a breed built on one of the two models.
                    string breed = Breeds.EditorTools.BreedSetup.WildBreed(k, i);
                    var breedSrc = specs.FirstOrDefault(sp => sp.model == Breeds.EditorTools.BreedSetup.ModelFor(breed));
                    if (breedSrc != null) src = breedSrc;
                    bool akhal = src.model.Contains("Akhal");
                    var coats = akhal ? AkhalCoats : PaintCoats;
                    int pick = rng.Next(coats.Length);
                    var coat = coats[pick];
                    float a = i * 137.5f * Mathf.Deg2Rad, r = i == 0 ? 0f : 4.5f + 2.6f * Mathf.Sqrt(i);
                    string label = coat.name + " " + kinds[i % kinds.Length];
                    if (!used.Add(label)) label = (akhal ? "Tall " : "Young ") + label.ToLowerInvariant();
                    used.Add(label);
                    var spec = new HorseSpec
                    {
                        model = src.model, data = src.data, seatY = src.seatY, legSpread = src.legSpread, name = label,
                        pos = new[] { bx + Mathf.Sin(a) * r, by + Mathf.Cos(a) * r }, rot = rng.Next(360),
                    };
                    var horse = BuildHorse(spec, root);
                    horse.gameObject.name = onFlats ? $"WildFlats_{i + 1}" : $"Wild{k + 1}_{i + 1}";
                    horse.wild = true;
                    horse.coatTint = coat.tint;
                    horse.coatTextures = coats.Select(c => Tex(c.tex)).ToArray();
                    horse.coatTints = coats.Select(c => c.tint).ToArray();
                    horse.hairTints = coats.Select(c => c.hair).ToArray();
                    horse.coatNames = coats.Select(c => c.name).ToArray();
                    horse.coatIndex = pick;
                    horse.kind = kinds[i % kinds.Length];
                    horse.SetTack(false);                                   // no saddle or shoes in the wild
                    horse.ranchHome = B2U(specs[0].pos[0], specs[0].pos[1], 0f);
                    float size = kinds[i % kinds.Length] == "colt" || kinds[i % kinds.Length] == "filly" ? 0.9f : 0.96f + (float)rng.NextDouble() * 0.08f;
                    horse.transform.localScale = Vector3.one * size;
                    if (!Breeds.EditorTools.BreedSetup.Apply(horse, breed)) Breeds.EditorTools.BreedSetup.Plain(horse);
                    // Many horses: animate and skin only what the camera can see.
                    foreach (var an in horse.GetComponentsInChildren<Animator>(true)) an.cullingMode = AnimatorCullingMode.CullUpdateTransforms;
                    foreach (var smr in horse.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.updateWhenOffscreen = false;
                    members.Add(horse);
                }
                herd.members = members.ToArray();
                if (onFlats)
                {
                    // It roams the whole of the Flats and is put down only once its land has streamed in (RanchHerd).
                    herd.roamCenter = FlatsCenter;
                    herd.roamRadius = FlatsRadius;
                }
                herd.ranchCenter = center;
                herd.minRange = 110f;
                herd.maxRange = 215f;
                herd.adoptSpot = B2U(specs[0].pos[0] + 3f, specs[0].pos[1] + 3f, 0f);
                herd.adoptSpot.y = GroundY(herd.adoptSpot);
                herds.Add(herd);
            }
            Debug.Log($"[Ranch] wild herds: {herds.Count}, horses {herds.Sum(h => h.members.Length)}");
            return herds.ToArray();
        }

        static RanchHorse BuildHorse(HorseSpec h, Transform parent)
        {
            var holder = Spawn(h.model, h.pos[0], h.pos[1], h.rot, 1f, parent);
            var inst = holder.GetChild(0);
            // The model hangs under a pivot so slope tilt and turn lean do not fight the import rotation.
            var tilt = new GameObject("Tilt").transform;
            tilt.SetParent(holder, false);
            inst.SetParent(tilt, false);

            var fbx = $"{Art}/Models/{h.model}.fbx";
            var names = AssetDatabase.LoadAllAssetsAtPath(fbx).OfType<AnimationClip>()
                .Where(c => !c.name.StartsWith("__preview__")).Select(c => c.name).ToArray();
            Debug.Log("[Ranch] horse clips: " + string.Join(", ", names));
            AnimationClip idle = HorseClip(h.model, "Idle"), walk = HorseClip(h.model, "Walk"), trot = HorseClip(h.model, "Trot"),
                gallop = HorseClip(h.model, "Gallop"), eat = HorseClip(h.model, "Eat");
            if (idle == null || walk == null || gallop == null) throw new Exception("[Ranch] horse is missing Idle, Walk or Gallop");
            if (trot == null) trot = walk;

            var data = new HorseData();
            string dataPath = Path.GetFullPath(Data + "/" + (string.IsNullOrEmpty(h.data) ? "horse_paint" : h.data) + ".json");
            if (File.Exists(dataPath)) data = JsonUtility.FromJson<HorseData>(File.ReadAllText(dataPath));
            var cs = data.clipSpeeds;

            // Gait ground speeds: halt, walk, trot, canter, gallop, from the horse's data file. Each gait has
            // its own clip, played at exactly the pace that covers the ground at that speed, so hooves do not
            // slide and legs do not whirl.
            float[] gaits = data.gaits != null && data.gaits.Length == 5 ? data.gaits : new[] { 0f, 1.4f, 3.2f, 5.6f, 9f };
            var canter = HorseClip(h.model, "Canter");
            if (!HorseControllers.TryGetValue(h.model, out AnimatorController ctrl) || ctrl == null)
            {
            ctrl = AnimatorController.CreateAnimatorControllerAtPath($"{Gen}/{h.model}.controller");
            ctrl.AddParameter("Speed", AnimatorControllerParameterType.Float);
            ctrl.AddParameter("Turn", AnimatorControllerParameterType.Float);
            ctrl.AddParameter("Graze", AnimatorControllerParameterType.Bool);
            ctrl.AddParameter(new AnimatorControllerParameter { name = "JumpRate", type = AnimatorControllerParameterType.Float, defaultFloat = 1f });
            ctrl.AddParameter("Backing", AnimatorControllerParameterType.Bool);
            ctrl.AddParameter(new AnimatorControllerParameter { name = "BackRate", type = AnimatorControllerParameterType.Float, defaultFloat = 0.4f });
            ctrl.AddParameter("Look", AnimatorControllerParameterType.Trigger);
            var sm = ctrl.layers[0].stateMachine;
            var move = ctrl.CreateBlendTreeInController("Move", out BlendTree tree, 0);
            tree.blendType = BlendTreeType.Simple1D;
            tree.blendParameter = "Speed";
            tree.useAutomaticThresholds = false;
            tree.AddChild(MakeCalmIdle(h.model, idle) ?? idle, 0f);       // head ahead at a halt
            tree.AddChild(walk, gaits[1]);
            tree.AddChild(trot, gaits[2]);
            tree.AddChild(canter != null ? canter : gallop, gaits[3]);
            tree.AddChild(gallop, gaits[4]);
            var kids = tree.children;
            kids[1].timeScale = Mathf.Clamp(gaits[1] / Mathf.Max(0.1f, cs.Walk), 0.6f, 2.2f);
            kids[2].timeScale = Mathf.Clamp(gaits[2] / Mathf.Max(0.1f, cs.Trot), 0.6f, 2.2f);
            kids[3].timeScale = Mathf.Clamp(gaits[3] / Mathf.Max(0.1f, canter != null ? cs.Canter : cs.Gallop), 0.6f, 2.2f);
            kids[4].timeScale = Mathf.Clamp(gaits[4] / Mathf.Max(0.1f, cs.Gallop), 0.6f, 2.2f);
            // Each gait starts on the feet the one below it stands on, so changes of gait don't scissor the legs (B648).
            var phase = GaitPhases(h.model, new[] { walk, trot, canter != null ? canter : gallop, gallop });
            for (int g = 0; g < 4; g++) kids[g + 1].cycleOffset = phase[g];
            tree.children = kids;
            Debug.Log($"[Ranch] {h.model} gait speeds {string.Join(", ", gaits)}; clip pace x{kids[1].timeScale:0.00}, x{kids[2].timeScale:0.00}, x{kids[3].timeScale:0.00}, x{kids[4].timeScale:0.00}");
            sm.defaultState = move;
            if (eat != null)
            {
                var graze = sm.AddState("Graze");
                graze.motion = eat;
                var to = move.AddTransition(graze);
                to.hasExitTime = false;
                to.duration = 0.6f;
                to.AddCondition(AnimatorConditionMode.If, 0f, "Graze");
                var back = graze.AddTransition(move);
                back.hasExitTime = false;
                back.duration = 0.5f;
                back.AddCondition(AnimatorConditionMode.IfNot, 0f, "Graze");
            }

            // Now and then a standing horse throws its head up to look at something and paws the ground with a
            // forefoot (B782): the model's own IdleLook clip, played once. RanchHorseFace starts it, never under a rider.
            var lookClip = HorseClip(h.model, "IdleLook");
            if (lookClip != null)
            {
                var look = sm.AddState("Look");
                look.motion = lookClip;
                var into = move.AddTransition(look);
                into.hasExitTime = false;
                into.duration = 0.45f;
                into.AddCondition(AnimatorConditionMode.If, 0f, "Look");
                var outof = look.AddTransition(move);
                outof.hasExitTime = true;
                outof.exitTime = 0.9f;
                outof.duration = 0.45f;
                // Asked to move off (or to graze, rein back or jump), it stops looking at once.
                var go = look.AddTransition(move);
                go.hasExitTime = false;
                go.duration = 0.3f;
                go.AddCondition(AnimatorConditionMode.Greater, 0.3f, "Speed");
                foreach (var flag in new[] { "Graze", "Backing" })
                {
                    var stop = look.AddTransition(move);
                    stop.hasExitTime = false;
                    stop.duration = 0.3f;
                    stop.AddCondition(AnimatorConditionMode.If, 0f, flag);
                }
            }

            // Turned out (B1332): the model's own Buck clip, played once as the horse sets off across the pasture.
            var buckClip = HorseClip(h.model, "Buck");
            if (buckClip != null)
            {
                ctrl.AddParameter("Buck", AnimatorControllerParameterType.Trigger);
                var buck = sm.AddState("Buck");
                buck.motion = MakeBigBuck(h.model, buckClip) ?? buckClip;
                var into = move.AddTransition(buck);
                into.hasExitTime = false;
                into.duration = 0.25f;
                into.AddCondition(AnimatorConditionMode.If, 0f, "Buck");
                var outof = buck.AddTransition(move);
                outof.hasExitTime = true;
                outof.exitTime = 0.85f;
                outof.duration = 0.35f;
                foreach (var flag in new[] { "Graze", "Backing" })
                {
                    var stop = buck.AddTransition(move);
                    stop.hasExitTime = false;
                    stop.duration = 0.3f;
                    stop.AddCondition(AnimatorConditionMode.If, 0f, flag);
                }
            }

            // Hard halt (B1000): pulled up from a canter or faster, the horse plays the model's own RunStop clip once,
            // hind legs planted under it, and RanchHorse stops the body in the first half of it.
            var runStop = HorseClip(h.model, "RunStop");
            if (runStop != null)
            {
                ctrl.AddParameter("Halting", AnimatorControllerParameterType.Bool);
                // The clip alone is a reining slide: the forehand comes up about 25 degrees, which reads as a rear
                // under a rider whose seat keeps level (check 51599855930). Blended 55% with the calm stand, the hind
                // legs still come under and the front lifts, as in a hard stop on an ordinary saddle horse. The stand
                // is time-scaled to the clip's length so the blend keeps the clip's own two seconds.
                ctrl.AddParameter(new AnimatorControllerParameter { name = "HaltDepth", type = AnimatorControllerParameterType.Float, defaultFloat = 0.55f });
                var halt = sm.AddState("RunStop");
                var stand = kids[0].motion as AnimationClip;
                if (stand != null)
                {
                    var softened = new BlendTree { name = "HardHalt", blendType = BlendTreeType.Simple1D, blendParameter = "HaltDepth", useAutomaticThresholds = false };
                    AssetDatabase.AddObjectToAsset(softened, ctrl);
                    softened.AddChild(stand, 0f);
                    softened.AddChild(runStop, 1f);
                    var both = softened.children;
                    both[0].timeScale = Mathf.Max(0.1f, stand.length / Mathf.Max(0.1f, runStop.length));
                    softened.children = both;
                    halt.motion = softened;
                }
                else halt.motion = runStop;
                var into = move.AddTransition(halt);
                into.hasExitTime = false;
                into.duration = 0.2f;
                into.AddCondition(AnimatorConditionMode.If, 0f, "Halting");
                into.AddCondition(AnimatorConditionMode.Greater, 1f, "Speed");
                var done = halt.AddTransition(move);
                done.hasExitTime = true;
                done.exitTime = 0.9f;
                done.duration = 0.3f;
                // Asked to go on again (or anything else that ends the halt), it leaves the clip at once.
                var off = halt.AddTransition(move);
                off.hasExitTime = false;
                off.duration = 0.3f;
                off.AddCondition(AnimatorConditionMode.IfNot, 0f, "Halting");
            }

            // Rein back: diagonal pairs stepping backward, slow and short (RanchSceneBuilder.ReinBack.cs).
            var reinBack = trot != walk ? MakeReinBack(h.model, trot) : null;
            if (reinBack != null)
            {
                var rb = sm.AddState("ReinBack");
                rb.motion = reinBack;
                rb.speedParameter = "BackRate";
                rb.speedParameterActive = true;
                var into = move.AddTransition(rb);
                into.hasExitTime = false;
                into.duration = 0.3f;
                into.AddCondition(AnimatorConditionMode.If, 0f, "Backing");
                var outof = rb.AddTransition(move);
                outof.hasExitTime = false;
                outof.duration = 0.3f;
                outof.AddCondition(AnimatorConditionMode.IfNot, 0f, "Backing");
            }

            // The jump clip carries its own rise and landing. RanchHorse starts it and sets its pace.
            var jump = HorseClip(h.model, string.IsNullOrEmpty(data.jump.clip) ? "Jump" : data.jump.clip);
            if (jump != null)
            {
                var leap = sm.AddState("Jump");
                leap.motion = jump;
                leap.speedParameter = "JumpRate";
                leap.speedParameterActive = true;
                var down = leap.AddTransition(move);
                down.hasExitTime = true;
                down.exitTime = 0.9f;
                down.duration = 0.1f;
            }
            else Debug.LogWarning("[Ranch] no jump clip for " + h.model);
            HorseControllers[h.model] = ctrl;
            }

            var model = inst.gameObject;
            var animator = model.GetComponent<Animator>();
            if (animator == null) animator = model.AddComponent<Animator>();
            animator.runtimeAnimatorController = ctrl;
            animator.applyRootMotion = false;
            animator.cullingMode = AnimatorCullingMode.AlwaysAnimate;
            foreach (var smr in model.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.updateWhenOffscreen = true;

            // Physics body: fences, buildings, trees and the ground stop it like they stop the player.
            var body = holder.gameObject.AddComponent<CharacterController>();
            body.height = 1.7f;
            body.radius = 0.45f;
            body.center = new Vector3(0f, 0.9f, 0f);
            body.stepOffset = 0.35f;
            body.slopeLimit = 45f;
            body.skinWidth = 0.05f;

            var seat = new GameObject("Seat").transform;
            seat.SetParent(tilt, false);
            seat.localPosition = new Vector3(0f, (h.seatY > 0f ? h.seatY : 1.5f) + GroundedLift(h.model, "Idle"), -0.05f);

            var horse = holder.gameObject.AddComponent<Ranch.RanchHorse>();
            horse.model = tilt;
            horse.seat = seat;
            var spineBones = tilt.GetComponentsInChildren<Transform>(true)
                .Where(b => b.name.ToLowerInvariant().Contains("spine")).ToArray();
            horse.backBone = spineBones.Length > 0 ? spineBones[Mathf.Min(1, spineBones.Length - 1)] : null;
            horse.riderLegSpread = h.legSpread > 0f ? h.legSpread : 13f;
            horse.jumpClipSpeed = data.jump.speed;
            horse.jumpStart = data.jump.start * data.jump.length;
            horse.jumpTakeoff = data.jump.takeoff;
            horse.jumpAir = data.jump.air;
            horse.jumpLength = data.jump.length;
            horse.home = holder.position;
            horse.gaitSpeeds = gaits;
            horse.reinBackClipSpeed = Mathf.Max(0.2f, cs.Trot * ReinBackShare);
            horse.boundsCenter = B2U(2f, 10f, 0f);
            horse.boundsRadius = 240f;
            var needs = holder.gameObject.AddComponent<Ranch.HorseNeeds>();
            needs.displayName = string.IsNullOrEmpty(h.name) ? "Horse" : h.name;

            idle.SampleAnimation(model, 0f);
            return horse;
        }
    }
}
