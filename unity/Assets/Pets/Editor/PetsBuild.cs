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
            if (assetPath.StartsWith(Home + "Shop/")) { ti.alphaIsTransparency = true; ti.mipmapEnabled = false; ti.wrapMode = TextureWrapMode.Clamp; }      // cut-out pictures on the shop cards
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
            panels.Add(("pets-own", on => Show(on, 5)));
            panels.Add(("pets-shop", on => Show(on, 6)));
            panels.Add(("pets-kennel-play", on => Kennel(on, 1)));
            panels.Add(("pets-kennel-food", on => Kennel(on, 2)));
            panels.Add(("pets-kennel-pour", on => Kennel(on, 3)));
            panels.Add(("pets-kennel-home", on => Kennel(on, 4)));
        }

        static PetKennel kennel;

        /// <summary>The play kennel's buttons and banner at one step of the visit (B1742, B1743).</summary>
        static void Kennel(bool on, int step)
        {
            if (kennel != null) { kennel.EndStill(); kennel = null; }
            if (!on) return;
            EnsureLook();
            var center = GameObject.Find(PetCenter.Model);
            if (center == null) return;
            kennel = PetKennel.ForStill(UnityEngine.Object.FindFirstObjectByType<RanchPlayer>(), center.transform, new PetInfo { kind = PetKinds.Find("corgi"), male = true, name = "Biscuit" }, "Happy", "PetBall", step);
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
            foreach (var thing in new[] { "PetBall", "PetBone", "PetBell", "PetMouse", "PetBowl", "PetKibble", "PetSip", "PetPouch", "PetRope", "PetDisc", "PetWand", "PetFish", "PetBowlStone", "PetBowlSteel", "PetFeeder" })
                if (Resources.Load<GameObject>("Pets/Things/" + thing) == null) { bad++; Debug.LogWarning("[Pets] FAIL: no model " + thing); }
            foreach (var bag in new[] { "PetPackF", "PetPackM" })
                if (Resources.Load<GameObject>("Pets/Bags/" + bag) == null) { bad++; Debug.LogWarning("[Pets] FAIL: no model " + bag); }
            foreach (var g in PetGoods.All)
            {
                if (PetGoods.Picture(g.id) == null) { bad++; Debug.LogWarning("[Pets] FAIL: no shop picture of " + g.name); }
                if (g.shelf == PetGoods.Shelf.Backpack && Resources.Load<Texture2D>("Pets/Bags/bag_" + g.id.Substring(9)) == null) { bad++; Debug.LogWarning("[Pets] FAIL: no cloth for " + g.name); }
            }
            foreach (var kind in PetKinds.All)
                foreach (var trick in PetTricks.Of(new PetInfo { kind = Array.IndexOf(PetKinds.All, kind) }))
                    if (trick != "circle" && trick != "weave" && PetTricks.Find(trick) == null) { bad++; Debug.LogWarning($"[Pets] FAIL: {kind.name} has no movement for {trick}"); }
            Debug.Log($"[Pets] {bodies} kinds of pet, {bad} with something missing");
            if (bent > 0 && Application.isBatchMode) global::World.EditorTools.SceneChecks.Fail();       // B1737: they would stand wrong in every pose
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

        /// <summary>Out with you (B1744 to B1746): dogs beside the horse, a cat in the saddle pouch, and in the car and the truck.</summary>
        static void Out(Camera cam, string dir, Action<Camera, string> render, Func<string, int, bool, string, PetInfo> P, Action<Transform, Vector3, Vector3, float, string> look)
        {
            if (!Want(dir, "pets-ride-dogs") && !Want(dir, "pets-ride-pouch") && !Want(dir, "pets-ride-behind") && !Want(dir, "pets-ride-backpack") && !Want(dir, "pets-car") && !Want(dir, "pets-truck")) return;
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            if (player == null) return;
            Vector3 open = player.transform.position + player.transform.forward * 12f;
            if (Physics.Raycast(open + Vector3.up * 30f, Vector3.down, out var hit, 80f)) open.y = hit.point.y;
            var along = Quaternion.LookRotation(player.transform.right, Vector3.up);
            PetPack pack = null;
            GameObject car = null;
            RanchHorse horse = null;
            foreach (var h in UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None)) if (!h.wild && h.seat != null && (horse == null || h.name.StartsWith("Horse"))) horse = h;
            Vector3 was = Vector3.zero; Quaternion turned = Quaternion.identity;
            if (horse != null) { was = horse.transform.position; turned = horse.transform.rotation; }
            try
            {
                if (horse != null)
                {
                    horse.transform.SetPositionAndRotation(open, along);
                    Physics.SyncTransforms();
                    var anim = horse.GetComponentInChildren<Animator>();
                    if (anim != null) { anim.Rebind(); anim.SetFloat("Speed", horse.gaitSpeeds[Mathf.Min(3, horse.gaitSpeeds.Length - 1)]); anim.Update(0f); anim.Update(0.37f); }
                    foreach (var smr in horse.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                    pack = PetPack.ForStill(player, null, horse, "backpack_navy", P("tabby", 2, false, "Ginger"), P("yorkie", 0, false, "Teddy"), P("bordercollie", 0, false, "Scout"), P("shepherd", 0, false, "Max"), P("dalmatian", 0, false, "Dot"), P("corgi", 0, false, "Biscuit"));
                    player.SeatRider(horse);
                    if (player.riderFigure != null)
                    {
                        var ra = player.riderFigure.GetComponent<Animator>();
                        foreach (var smr in player.riderFigure.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                        if (ra != null) { ra.Rebind(); ra.SetBool("Riding", true); ra.Update(0f); ra.Update(0.4f); ra.Update(0.4f); }
                    }
                    var t = horse.transform;
                    look(t, new Vector3(4.6f, 1.9f, 5.6f), new Vector3(0f, 0.8f, -0.4f), 46f, "pets-ride-dogs");
                    look(t, new Vector3(2.1f, 2.15f, -2.3f), new Vector3(0f, 1.55f, -0.35f), 44f, "pets-ride-pouch");
                    look(t, new Vector3(0.7f, 2.9f, -6.2f), new Vector3(0f, 1.0f, 1f), 55f, "pets-ride-behind");
                    look(t, new Vector3(-1.6f, 2.5f, -1.9f), new Vector3(0f, 2.05f, -0.15f), 40f, "pets-ride-backpack");
                    pack.EndStill(); pack = null;
                    horse.transform.SetPositionAndRotation(was, turned);
                }
                foreach (var (still, model, tow) in new[] { ("pets-car", "OpeningGen/Car", false), ("pets-truck", "Trailer/Truck", true) })
                {
                    var prefab = Resources.Load<GameObject>(model);
                    if (prefab == null || !Want(dir, still)) continue;
                    car = new GameObject("PetCarStill");
                    var body = UnityEngine.Object.Instantiate(prefab, car.transform);
                    body.transform.localPosition = Vector3.zero;
                    car.transform.SetPositionAndRotation(open, along);
                    var v = car.AddComponent<Vehicles.VehicleDrive>();
                    v.displayName = tow ? "truck" : "car";
                    pack = tow ? PetPack.ForStill(player, v, null, null, P("corgi", 1, true, "Pip"), P("jackrussell", 0, false, "Ziggy"), P("shepherd", 0, false, "Max"), P("dalmatian", 0, false, "Dot"), P("siamese", 0, false, "Luna"))
                               : PetPack.ForStill(player, v, null, null, P("tabby", 2, false, "Ginger"), P("corgi", 0, false, "Biscuit"), P("bordercollie", 0, false, "Scout"), P("shepherd", 0, false, "Max"));
                    look(car.transform, tow ? new Vector3(4.6f, 2.5f, -3.6f) : new Vector3(4.4f, 1.9f, 1.6f), new Vector3(0f, 1.05f, tow ? -0.6f : -0.3f), 44f, still);
                    pack.EndStill(); pack = null;
                    UnityEngine.Object.DestroyImmediate(car); car = null;
                }
            }
            catch (Exception e) { Debug.LogWarning("[Pets] stills out with you stopped: " + e); }
            finally
            {
                if (pack != null) pack.EndStill();
                if (car != null) UnityEngine.Object.DestroyImmediate(car);
                if (horse != null) horse.transform.SetPositionAndRotation(was, turned);
                player.SeatRider(null);
            }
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
                finally { RenderSettings.ambientMode = mode; RenderSettings.ambientProbe = probe; World.HallLight.Mirror(false); }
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

                PetInfo P(string kind, int coat, bool young, string name) => new PetInfo { kind = PetKinds.Find(kind), coat = coat, young = young, name = name };
                if (center != null)
                {
                    // The play kennel (B1742, B1743).
                    var t = center.transform;
                    void Room(PetInfo who, string pose, string toy, Vector3 eye, Vector3 at, string name)
                    {
                        if (!Want(dir, name)) return;
                        var k = PetKennel.ForStill(UnityEngine.Object.FindFirstObjectByType<RanchPlayer>(), t, who, pose, toy, 0);
                        try { Look(t, eye, at, 62f, name); } finally { k.EndStill(); }
                    }
                    Room(P("corgi", 0, false, "Biscuit"), "Happy", "PetBall", new Vector3(3.3f, 1.6f, -8.7f), new Vector3(2.6f, 0.35f, -11.6f), "pets-kennel-dog");
                    Room(P("tabby", 2, false, "Ginger"), "Stand", "PetMouse", new Vector3(3.6f, 1.25f, -9.6f), new Vector3(2.8f, 0.2f, -11.4f), "pets-kennel-cat");
                    Room(P("bordercollie", 0, false, "Scout"), "Eat", null, new Vector3(2.7f, 1.25f, -9.3f), new Vector3(0.9f, 0.25f, -10.8f), "pets-kennel-food");
                }
                Out(cam, dir, render, P, (of, eye, at, angle, name) => Look(of, eye, at, angle, name));

                var house = UnityEngine.Object.FindFirstObjectByType<RanchHouse>();
                if (house != null)
                {
                    made = PetHome.ForStill(house,
                        new[] { P("tabby", 2, false, "Ginger"), P("bernese", 0, false, "Bear"), P("corgi", 0, true, "Biscuit"), P("dalmatian", 0, false, "Dot"), P("siamese", 0, false, "Luna") },
                        new[] { "Sleep", "Sleep", "Happy", "Eat", "Sit" },
                        new[] { Vector3.zero, Vector3.zero, new Vector3(2.4f, 0.72f, 1.5f), Vector3.zero, new Vector3(1.6f, 0.72f, 1.2f) },
                        new[] { 150f, 60f, 20f, -90f, 60f });
                    var t = house.transform;
                    // The same way HouseShots looks at the rooms (Blender x, y, z is -x, z, -y here).
                    // A few of the tricks, held at their height (B1797).
                    if (Want(dir, "pets-tricks"))
                    {
                        var row = new GameObject("PetTricksStill");
                        row.transform.SetParent(house.transform, false);
                        int n = 0;
                        foreach (var (who, trick, s) in new[] { (P("jackrussell", 0, false, "Ziggy"), "beg", 1.6f), (P("corgi", 0, false, "Biscuit"), "paw", 1.3f), (P("greatdane", 0, false, "Duke"), "bow", 1.5f), (P("siamese", 0, false, "Luna"), "dance", 1.6f) })
                        {
                            var pet = PetMaker.Make(who, row.transform);
                            if (pet == null) continue;
                            var at = house.transform.TransformPoint(new Vector3(-3.6f + n * 1.7f, 0f, 9f));
                            if (Physics.Raycast(at + Vector3.up * 4f, Vector3.down, out var g, 12f, ~0, QueryTriggerInteraction.Ignore)) at.y = g.point.y;
                            pet.transform.SetPositionAndRotation(at, house.transform.rotation * Quaternion.Euler(0f, 25f, 0f));
                            pet.motion.SetAct(trick, who.Body, s);
                            n++;
                        }
                        try { Look(t, new Vector3(-0.6f, 1.4f, 14f), new Vector3(-1f, 0.3f, 9f), 52f, "pets-tricks"); } finally { UnityEngine.Object.DestroyImmediate(row); }
                    }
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
