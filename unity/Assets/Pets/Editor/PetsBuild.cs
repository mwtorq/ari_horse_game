using System;
using System.IO;
using Ranch;
using Ranch.EditorTools;
using UnityEditor;
using UnityEngine;

namespace Pets.EditorTools
{
    /// <summary>Import settings for the pets (B1718): bodies keep their bones and no animation of their own (PetMotion
    /// reads the movements), and coats are kept small in memory.</summary>
    public class PetImportRules : AssetPostprocessor
    {
        const string Home = "Assets/Pets/Resources/Pets/";

        void OnPreprocessModel()
        {
            if (!assetPath.StartsWith(Home)) return;
            var mi = (ModelImporter)assetImporter;
            mi.importCameras = false;
            mi.importLights = false;
            mi.importBlendShapes = false;
            mi.isReadable = false;
            mi.importAnimation = false;
            mi.materialImportMode = ModelImporterMaterialImportMode.None;
            mi.meshCompression = ModelImporterMeshCompression.Medium;
            bool body = assetPath.StartsWith(Home + "Models/");
            mi.animationType = body ? ModelImporterAnimationType.Generic : ModelImporterAnimationType.None;
            if (body)
            {
                mi.avatarSetup = ModelImporterAvatarSetup.NoAvatar;
                mi.optimizeGameObjects = false;         // PetMotion turns the bones itself
            }
        }

        void OnPreprocessTexture()
        {
            if (!assetPath.StartsWith(Home)) return;
            var ti = (TextureImporter)assetImporter;
            ti.sRGBTexture = true;
            ti.mipmapEnabled = true;
            ti.anisoLevel = 2;
            ti.maxTextureSize = 1024;
            ti.textureCompression = TextureImporterCompression.Compressed;
            foreach (var platform in new[] { "iPhone", "Android" })
                ti.SetPlatformTextureSettings(new TextureImporterPlatformSettings { name = platform, overridden = true, maxTextureSize = 1024, format = TextureImporterFormat.ASTC_6x6 });
        }
    }

    /// <summary>The material the pets' coats are copies of, the walk check of the ranch house, and the stills:
    /// pets-* in the world ([shots: pets]) and hud-pets-* for the screens ([shots: hud-pets]).</summary>
    public static class PetsBuild
    {
        const string LookPath = "Assets/Pets/Resources/Pets/PetLook.mat";

        [InitializeOnLoadMethod]
        static void Register()
        {
            var panels = HorseChapter.UiLook.EditorTools.HudShots.Panels;
            panels.RemoveAll(p => p.name.StartsWith("pets-"));
            panels.Add(("pets-book", on => Show(on, 1)));
            panels.Add(("pets-card", on => Show(on, 2)));
            panels.Add(("pets-name", on => Show(on, 3)));
            panels.Add(("pets-mine", on => Show(on, 4)));
        }

        static GameObject holder;

        static void Show(bool on, int mode)
        {
            if (!on)
            {
                if (holder != null) UnityEngine.Object.DestroyImmediate(holder);
                holder = null;
                return;
            }
            EnsureLook();
            if (holder == null) holder = new GameObject("PetsStill");
            var pages = holder.GetComponent<PetPages>();
            if (pages == null) pages = holder.AddComponent<PetPages>();
            pages.ForStill(mode);
        }

        /// <summary>Makes the coat material: lit, matt, and seen from both sides (ears and fringes are single sheets).</summary>
        public static void EnsureLook()
        {
            if (AssetDatabase.LoadAssetAtPath<Material>(LookPath) != null) return;
            var m = new Material(Shader.Find("Universal Render Pipeline/Lit"));
            m.SetFloat("_Cull", 0f);
            m.SetFloat("_Smoothness", 0.12f);
            m.SetFloat("_Metallic", 0f);
            m.doubleSidedGI = true;
            AssetDatabase.CreateAsset(m, LookPath);
            AssetDatabase.SaveAssets();
        }

        /// <summary>Called while the ranch scene is built.</summary>
        public static void AddToScene(Transform world)
        {
            EnsureLook();
            var house = UnityEngine.Object.FindFirstObjectByType<RanchHouse>();
            if (house != null) PetHome.Check(house);
            else Debug.LogWarning("[Pets] no ranch house in the scene");
            int bodies = 0, bad = 0, bent = 0;
            foreach (var kind in PetKinds.All)
                foreach (var coat in kind.coats)
                    foreach (bool young in new[] { false, true })
                    {
                        var info = new PetInfo { kind = Array.IndexOf(PetKinds.All, kind), coat = Array.IndexOf(kind.coats, coat), young = young };
                        bodies++;
                        if (Resources.Load<GameObject>("Pets/Models/" + info.Body) == null || Resources.Load<TextAsset>("Pets/Models/" + info.Body + "_moves") == null || Resources.Load<Texture2D>(coat.Picture(young)) == null)
                        { bad++; Debug.LogWarning($"[Pets] FAIL: {info.Title}, {coat.name} has no model, movements or picture"); }
                    }
            foreach (var guid in AssetDatabase.FindAssets("t:GameObject", new[] { "Assets/Pets/Resources/Pets/Models" }))
                if (!AtRest(AssetDatabase.LoadAssetAtPath<GameObject>(AssetDatabase.GUIDToAssetPath(guid)))) { bad++; bent++; }
            Debug.Log($"[Pets] {bodies} kinds of pet, {bad} with something missing");
            if (bent > 0 && Application.isBatchMode) EditorApplication.Exit(1);       // B1737: they would stand wrong in every pose
        }

        /// <summary>PetMotion turns the bones from where the file leaves them, so they must stand as the skin was bound to them. Files
        /// saved in mid-movement hung every cat's head to the floor (Dec 26, 2026).</summary>
        static bool AtRest(GameObject model)
        {
            foreach (var r in model.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                var bind = r.sharedMesh.bindposes;
                for (int i = 0; i < bind.Length; i++)
                {
                    var stands = r.transform.worldToLocalMatrix * r.bones[i].localToWorldMatrix * bind[i];
                    float off = Quaternion.Angle(Quaternion.identity, stands.rotation);
                    if (off < 3f) continue;
                    Debug.LogError($"[Pets] FAIL: {model.name}'s bone {r.bones[i].name} is {off:F0} degrees from rest in its file; export it with build_pets.py again");
                    return false;
                }
            }
            return true;
        }

        static bool Want(string dir, string name) => ShotFilter.Want(Path.Combine(dir, name + ".png"));

        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            if (cam == null || !ShotFilter.Any("pets-")) return;
            EnsureLook();
            var pos = cam.transform.position; var rot = cam.transform.rotation; float fov = cam.fieldOfView, near = cam.nearClipPlane;
            cam.nearClipPlane = 0.05f;
            GameObject made = null;
            void Look(Transform of, Vector3 eye, Vector3 at, float angle, string name)
            {
                if (!Want(dir, name)) return;
                cam.transform.position = of.TransformPoint(eye);
                cam.transform.LookAt(of.TransformPoint(at));
                cam.fieldOfView = angle;
                // Indoors the game lights a hall with its own fill; far off, a very near clip plane blurs this renderer's depth.
                var mode = RenderSettings.ambientMode; var probe = RenderSettings.ambientProbe;
                cam.nearClipPlane = of.name.StartsWith("LM_") ? 0.3f : 0.05f;
                World.EditorTools.WorldBuilder.HallFill(of.name.StartsWith("LM_") ? World.HallLight.Measure(cam.transform.position) : 0f);
                try { using (People.EditorTools.PeopleShots.PoseForStills()) render(cam, Path.Combine(dir, name + ".png")); }
                finally { RenderSettings.ambientMode = mode; RenderSettings.ambientProbe = probe; }
            }
            try
            {
                var center = GameObject.Find(PetCenter.Model);
                if (center != null)
                {
                    made = PetCenter.ForStill(center.transform, 3);
                    var t = center.transform;
                    Look(t, new Vector3(9f, 2.2f, 34f), new Vector3(0f, 4f, 10f), 55f, "pets-center-front");
                    Look(t, new Vector3(2.5f, 1.7f, 7.5f), new Vector3(-0.5f, 1.3f, -3f), 68f, "pets-center-desk");
                    Look(t, new Vector3(-11.2f, 1.6f, 6.5f), new Vector3(-15.2f, 0.7f, -3f), 66f, "pets-center-dogs");
                    Look(t, new Vector3(-12.6f, 1.35f, 2.8f), new Vector3(-15.1f, 0.4f, 2.8f), 58f, "pets-center-dog");
                    Look(t, new Vector3(-11.6f, 1.4f, -1.2f), new Vector3(-9.6f, 0.2f, -3f), 58f, "pets-center-puppies");
                    Look(t, new Vector3(9.6f, 1.6f, 5.6f), new Vector3(13f, 0.6f, -2f), 68f, "pets-center-cats");
                    Look(t, new Vector3(9.4f, 1.4f, -3f), new Vector3(11.2f, 0.25f, -4.6f), 55f, "pets-center-kittens");
                    UnityEngine.Object.DestroyImmediate(made);
                }
                else Debug.LogWarning("[Pets] no " + PetCenter.Model + " in the scene: no stills of it");

                var house = UnityEngine.Object.FindFirstObjectByType<RanchHouse>();
                if (house != null)
                {
                    PetInfo P(string kind, int coat, bool young, string name) => new PetInfo { kind = PetKinds.Find(kind), coat = coat, young = young, name = name };
                    made = PetHome.ForStill(house,
                        new[] { P("tabby", 2, false, "Ginger"), P("bernese", 0, false, "Bear"), P("corgi", 0, true, "Biscuit"), P("dalmatian", 0, false, "Dot"), P("siamese", 0, false, "Luna") },
                        new[] { "Sleep", "Sleep", "Happy", "Eat", "Sit" },
                        new[] { Vector3.zero, Vector3.zero, new Vector3(2.4f, 0.72f, 1.5f), Vector3.zero, new Vector3(1.6f, 0.72f, 1.2f) },
                        new[] { 150f, 60f, 20f, -90f, 60f });
                    var t = house.transform;
                    // The same way HouseShots looks at the rooms (Blender x, y, z is -x, z, -y here).
                    Look(t, new Vector3(1.4f, 2.1f, 3.1f), new Vector3(3f, 0.9f, -1.4f), 72f, "pets-home-living");
                    Look(t, new Vector3(3.5f, 2.3f, -1.35f), new Vector3(3f, 0.72f, -2.115f), 62f, "pets-home-fire");
                    Look(t, new Vector3(-2.2f, 1.9f, -2.6f), new Vector3(-4.6f, 0.9f, -1f), 62f, "pets-home-kitchen");
                    Look(t, new Vector3(-1.7f, 4.7f, 1.4f), new Vector3(-4f, 3.5f, 2.2f), 66f, "pets-home-bedroom");
                    UnityEngine.Object.DestroyImmediate(made);
                }
            }
            finally
            {
                if (made != null) UnityEngine.Object.DestroyImmediate(made);
                cam.transform.SetPositionAndRotation(pos, rot);
                cam.fieldOfView = fov; cam.nearClipPlane = near;
            }
        }
    }
}
