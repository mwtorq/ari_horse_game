using System;
using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace CityLife.EditorTools
{
    /// <summary>Import settings for the city's own models and textures (Assets/CityLife/Art): the inside of the bus (B1672).</summary>
    public class CityArtImportRules : AssetPostprocessor
    {
        const string Root = "Assets/CityLife/Art/";

        void OnPreprocessModel()
        {
            if (!assetPath.StartsWith(Root)) return;
            var mi = (ModelImporter)assetImporter;
            mi.importCameras = false; mi.importLights = false; mi.importBlendShapes = false; mi.importAnimation = false;
            mi.animationType = ModelImporterAnimationType.None;
            mi.materialImportMode = ModelImporterMaterialImportMode.None;       // BusInsideBuild gives it its materials
            mi.importTangents = assetPath.EndsWith("/Pocket_Gardens.fbx") || assetPath.EndsWith("/Curb_Trash.fbx") ? ModelImporterTangents.CalculateMikk : ModelImporterTangents.None;      // the rest need no relief
            mi.isReadable = assetPath.EndsWith("Bus_Outside.fbx") || assetPath.EndsWith("Carry_Items.fbx") || assetPath.EndsWith("/Picnic.fbx") || assetPath.EndsWith("/Pretzel_Cart.fbx") || assetPath.EndsWith("/Stroller.fbx") || assetPath.EndsWith("/Umbrella.fbx") || assetPath.EndsWith("/Kid_Treats.fbx") || assetPath.EndsWith("/Ride_Bike.fbx") || assetPath.EndsWith("/Box_Truck.fbx") || assetPath.EndsWith("/Kick_Scooter.fbx") || assetPath.EndsWith("/Busker.fbx");      // CityLifeBuild and CityCarryBuild join their parts
        }

        void OnPreprocessTexture()
        {
            if (!assetPath.StartsWith(Root)) return;
            var ti = (TextureImporter)assetImporter;
            ti.wrapMode = TextureWrapMode.Clamp;
            ti.mipmapEnabled = true;
            ti.anisoLevel = 4;
            ti.maxTextureSize = 2048;
            ti.npotScale = TextureImporterNPOTScale.None;
            if (assetPath.EndsWith("/Garden_Hedge.jpg")) ti.wrapMode = TextureWrapMode.Repeat;      // B2155
            if (assetPath.EndsWith("/Bus_Grain.png")) { ti.sRGBTexture = false; ti.wrapMode = TextureWrapMode.Repeat; }      // amounts, not a color (B2580)
            if (assetPath.EndsWith("/Steam_Noise.png")) { ti.sRGBTexture = false; ti.wrapMode = TextureWrapMode.Repeat; }      // amounts, not a color (B2390)
            if (assetPath.EndsWith("/Garden_Hedge_nor.jpg")) { ti.textureType = TextureImporterType.NormalMap; ti.wrapMode = TextureWrapMode.Repeat; ti.maxTextureSize = 1024; }      // B2215
            if (assetPath.EndsWith("/Curb_Leaf.png") || assetPath.EndsWith("/Garden_Leaf.png"))
            {
                // Boxwood sprigs (B2120) and garden flowers (B2155): cut out on their alpha, and as full in the distance as up close.
                ti.alphaIsTransparency = true;
                ti.mipMapsPreserveCoverage = true;
                ti.alphaTestReferenceValue = 0.4f;
            }
            if (assetPath.Contains("/Play_Tile_"))                                       // the playground's surfaces repeat (B2136)
            {
                ti.wrapMode = TextureWrapMode.Repeat;
                ti.anisoLevel = 6;
                if (assetPath.EndsWith("_nor.jpg")) ti.textureType = TextureImporterType.NormalMap;
            }
            if (assetPath.EndsWith("/Drain_Grate_nor.jpg") || assetPath.EndsWith("/Curb_Trash_nor.jpg")) ti.textureType = TextureImporterType.NormalMap;      // B2420
            if (assetPath.EndsWith("/Shelter_Glass.png")) ti.alphaIsTransparency = true;      // B2235
            if (assetPath.EndsWith("/Play_Worn.png") || assetPath.EndsWith("/Play_Mud.png")) ti.alphaIsTransparency = true;      // thins out at its edges (B2109)
            if (assetPath.EndsWith("/Gutter_Leaves.png")) { ti.alphaIsTransparency = true; ti.anisoLevel = 8; ti.maxTextureSize = 1024; }      // B2523
            if (assetPath.EndsWith("/Road_Marks.png")) { ti.alphaIsTransparency = true; ti.anisoLevel = 9; ti.maxTextureSize = 1024; }      // B2423
            if (assetPath.EndsWith("/Crosswalk_Paint.png")) { ti.alphaIsTransparency = true; ti.anisoLevel = 9; ti.maxTextureSize = 2048; }      // B2278: see-through where worn, seen far down the street
            if (assetPath.EndsWith("/Lawn_Wear.png") || assetPath.EndsWith("/Lawn_Path.png"))      // B2484: a multiplier too; the lawn repeats both ways, the path along itself
            {
                ti.sRGBTexture = false;
                ti.alphaSource = TextureImporterAlphaSource.None;
                ti.wrapModeU = TextureWrapMode.Repeat; ti.wrapModeV = assetPath.EndsWith("/Lawn_Wear.png") ? TextureWrapMode.Repeat : TextureWrapMode.Clamp;
                ti.anisoLevel = 6;
                ti.textureCompression = TextureImporterCompression.CompressedHQ;
            }
            if (assetPath.EndsWith("/Sidewalk_Wear.png") || assetPath.EndsWith("/Street_Cracks.png"))      // B2125
            {
                // Wear and shade on the sidewalks (B2103): a multiplier, not a color, and the strip repeats along the street.
                ti.sRGBTexture = false;
                ti.alphaSource = TextureImporterAlphaSource.None;
                ti.wrapModeU = TextureWrapMode.Clamp; ti.wrapModeV = TextureWrapMode.Repeat;
                ti.anisoLevel = 9;
                ti.textureCompression = TextureImporterCompression.CompressedHQ;
            }
        }
    }

    /// <summary>
    /// Builds the inside of the city bus (B1672) under the CityLife object: the model and its baked light
    /// (Tools/city/build_bus_inside.py), a driver, and riders on the seats listed in Data/bus_seats.json.
    /// </summary>
    static class BusInsideBuild
    {
        const string Dir = "Assets/CityLife/";

        [Serializable] class Seat { public float x, z; public int side, row; public bool window; }
        [Serializable] class Strap { public float x, y, z; }
        [Serializable] class Data { public float floor, seatTop; public Seat[] seats; public Strap[] straps; }

        // Who rides, and where: side of the aisle (1 is the curb side), row from the front, by the window or on the aisle, and
        // where they look (degrees from ahead; hands lie in the lap of those who look right). Your own seat is the last row on
        // the curb side, so nobody sits there. The first six ride on every device.
        static readonly (string body, int side, int row, bool window, float look)[] Seated =
        {
            ("Female_Adult_15", -1, 7, true, -24f), ("Business_Male_02", 1, 4, false, 6f), ("Business_Female_01", -1, 5, false, 10f),
            ("Male_Adult_09", 1, 2, true, 22f), ("Female_Adult_02", -1, 3, false, -14f), ("Female_Child_01", -1, 3, true, -30f),
            ("Male_Adult_17", -1, 9, true, -18f), ("Business_Female_03", 1, 0, true, 16f), ("Business_Male_03", -1, 1, true, -8f),
        };
        // Standing in the aisle with a strap in the right hand: along the bus, and which way they face.
        static readonly (string body, float z, float yaw, float look)[] Standing = { ("Business_Male_01", 0.4f, 0f, -20f), ("Female_Adult_17", 1.64f, 180f, 12f) };

        public static BusInside Make(Transform root)
        {
            try { return Build(root); }
            catch (Exception e) { Debug.LogError("[CityLife] bus inside FAIL: " + e); return null; }
        }

        static BusInside Build(Transform root)
        {
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(Dir + "Art/Bus_Inside.fbx");
            var text = AssetDatabase.LoadAssetAtPath<TextAsset>(Dir + "Data/bus_seats.json");
            if (model == null || text == null) throw new Exception("no model or no seat list");
            var data = JsonUtility.FromJson<Data>(text.text);
            var go = new GameObject("BusInside");
            go.transform.SetParent(root, false);
            var inside = go.AddComponent<BusInside>();
            var room = (GameObject)PrefabUtility.InstantiatePrefab(model, go.transform);
            room.name = "Room";
            foreach (var mr in room.GetComponentsInChildren<MeshRenderer>(true))
            {
                bool cards = mr.name.Contains("Signs");
                mr.sharedMaterial = cards ? Mat("Bus_Signs", "bus_signs.png") : Grain(Mat("Bus_Inside", "Bus_Inside_col.jpg"), mr);
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                mr.receiveShadows = false;
                if (cards) inside.cards = mr; else inside.room = mr;
            }
            if (inside.room == null || inside.cards == null) throw new Exception("the model has no Bus_Inside or no Bus_Signs");
            Check(go.transform, inside.room);

            var people = new List<BusInside.Person>();
            void Add(string body, BusInside.Pose pose, Vector3 at, Vector3 hold, float yaw, float look)
            {
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{People.EditorTools.PeopleBuilder.PrefabDir}/Background_{body}.prefab");
                if (prefab == null) { Debug.LogWarning("[CityLife] bus inside: no " + body); return; }
                var p = (GameObject)PrefabUtility.InstantiatePrefab(prefab, go.transform);
                PrefabUtility.UnpackPrefabInstance(p, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                p.name = "BusRider_" + (people.Count + 1) + "_" + body;
                foreach (var mb in p.GetComponents<MonoBehaviour>())
                {
                    if (mb == null) continue;
                    string n = mb.GetType().FullName;
                    if (n == "People.PersonWander" || n == "People.PersonInfo") UnityEngine.Object.DestroyImmediate(mb);
                }
                foreach (var c in p.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
                foreach (var t in p.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = 2;
                var tint = p.AddComponent<People.PersonTint>();
                tint.hair = (people.Count % 5) / 2f - 1f;
                var an = p.GetComponent<Animator>();
                an.applyRootMotion = false;
                an.cullingMode = AnimatorCullingMode.AlwaysAnimate;            // the pose on top is worked out afresh from it every frame
                p.transform.localPosition = pose == BusInside.Pose.Stand ? at : at - Vector3.up * 0.5f;
                people.Add(new BusInside.Person { body = an, pose = pose, at = at, hold = hold, yaw = yaw, look = look });
            }

            Add("Security_Male_01", BusInside.Pose.Drive, new Vector3(-0.66f, 1.385f, 4.74f), Vector3.zero, 0f, 0f);
            foreach (var s in Seated)
            {
                var seat = data.seats.FirstOrDefault(q => q.side == s.side && q.row == s.row && q.window == s.window);
                if (seat == null) { Debug.LogWarning($"[CityLife] bus inside: no seat {s.side} {s.row}"); continue; }
                Add(s.body, BusInside.Pose.Sit, new Vector3(seat.x, data.seatTop, seat.z), Vector3.zero, 0f, s.look);
            }
            foreach (var s in Standing)
            {
                float side = Mathf.Cos(s.yaw * Mathf.Deg2Rad);                  // the strap on their right
                var strap = data.straps.Where(q => q.x * side > 0f).OrderBy(q => Mathf.Abs(q.z - s.z)).First();
                Add(s.body, BusInside.Pose.Stand, new Vector3(strap.x * 0.4f, data.floor, strap.z - 0.1f * side), new Vector3(strap.x, strap.y, strap.z), s.yaw, s.look);
            }
            inside.people = people.ToArray();

            var lamps = new List<Light>();
            foreach (float z in new[] { 3.2f, -0.6f, -4.2f })
            {
                var l = new GameObject("BusLamp").AddComponent<Light>();
                l.transform.SetParent(go.transform, false);
                l.transform.localPosition = new Vector3(0f, 2.7f, z);
                l.type = LightType.Point;
                l.range = 4.2f;
                l.color = new Color(1f, 0.95f, 0.88f);
                l.intensity = 1.8f;
                l.shadows = LightShadows.None;
                lamps.Add(l);
            }
            inside.lamps = lamps.ToArray();
            foreach (var t in go.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = 2;
            go.SetActive(false);
            Debug.Log($"[CityLife] bus inside built: {data.seats.Length} seats, {people.Count} people");
            return inside;
        }

        static Material Mat(string name, string texture)
        {
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>(Dir + "Art/" + texture);
            var sh = Shader.Find("Universal Render Pipeline/Unlit");
            if (tex == null || sh == null) throw new Exception("no texture " + texture + " or no Unlit shader");
            var m = new Material(sh) { name = name };
            m.SetColor("_BaseColor", Color.white);
            m.SetTexture("_BaseMap", tex);
            return m;
        }

        /// <summary>The fine grain of cloth, floor and panels over the baked picture (B2580). Without it the room stays as it was.</summary>
        static Material Grain(Material m, MeshRenderer room)
        {
            var sh = Shader.Find("CityLife/BusRoom");
            var grain = AssetDatabase.LoadAssetAtPath<Texture2D>(Dir + "Art/Bus_Grain.png");
            var kinds = room.GetComponent<MeshFilter>().sharedMesh.colors32;
            int cloth = kinds.Count(c => c.r > 127), floor = kinds.Count(c => c.g > 127), panel = kinds.Count(c => c.b > 127);
            if (sh == null || !sh.isSupported || grain == null || cloth == 0 || floor == 0 || panel == 0)
            {
                Debug.LogError($"[CityLife] bus inside FAIL, no grain: shader {(sh == null ? "missing" : sh.isSupported ? "there" : "not compiled")}, picture {(grain == null ? "missing" : "there")}, cloth {cloth}, floor {floor}, panels {panel} corners");
                return m;
            }
            m.shader = sh;
            m.SetTexture("_Grain", grain);
            return m;
        }

        /// <summary>The model came in the right size and the right way round: its door steps, the lowest part, on the curb side.</summary>
        static void Check(Transform root, MeshRenderer room)
        {
            var toRoot = root.worldToLocalMatrix * room.transform.localToWorldMatrix;
            var at = room.GetComponent<MeshFilter>().sharedMesh.vertices.Select(v => toRoot.MultiplyPoint3x4(v)).ToArray();
            Vector3 lo = at[0], hi = at[0], low = Vector3.zero; int n = 0;
            foreach (var p in at) { lo = Vector3.Min(lo, p); hi = Vector3.Max(hi, p); if (p.y < 0.7f) { low += p; n++; } }
            low /= Mathf.Max(1, n);
            string text = $"from {lo.ToString("F2")} to {hi.ToString("F2")}, door steps round x {low.x:0.00}, z {low.z:0.00}";
            bool right = n > 0 && low.x > 0.5f && low.z > 1f && Mathf.Abs(hi.z - lo.z - 11.88f) < 0.2f && hi.x < 1.3f && lo.x > -1.3f && hi.y < 3.1f;
            if (right) Debug.Log("[CityLife] bus inside: " + text); else Debug.LogError("[CityLife] bus inside FAIL, wrong size or turned round: " + text);
        }

        // ------------------------------------------------------------------ stills

        /// <summary>For the stills: the inside in this bus with everyone posed, their skins baked; call the result to clear up.</summary>
        public static Action Pose(BusInside inside, CityCar bus, float hour)
        {
            var baked = new List<GameObject>(); var hidden = new List<SkinnedMeshRenderer>();
            inside.Show(bus);
            inside.Light(hour);
            foreach (var p in inside.people)
            {
                if (p.body == null) continue;
                p.body.gameObject.SetActive(true);
                p.body.Rebind();
                p.body.Update(0f); p.body.Update(0.4f);
                CityLifeBuild.Loose(p.body);
            }
            inside.PosePeople(3f);
            foreach (var p in inside.people)
            {
                if (p.body == null) continue;
                CityLifeBuild.BakeSkins(p.body, baked, hidden);
                Log(inside, p);
            }
            foreach (var b in baked) b.layer = 2;
            return () =>
            {
                foreach (var b in baked) { UnityEngine.Object.DestroyImmediate(b.GetComponent<MeshFilter>().sharedMesh); UnityEngine.Object.DestroyImmediate(b); }
                foreach (var h in hidden) if (h != null) h.enabled = true;
                inside.Hide();
            };
        }

        /// <summary>One line each: hips over the seat, feet over the floor, in centimeters.</summary>
        static void Log(BusInside inside, BusInside.Person p)
        {
            Vector3 L(HumanBodyBones b) { var t = p.body.GetBoneTransform(b); return t != null ? inside.transform.InverseTransformPoint(t.position) : Vector3.zero; }
            Vector3 hip = L(HumanBodyBones.Hips), a = L(HumanBodyBones.LeftFoot), b = L(HumanBodyBones.RightFoot), head = L(HumanBodyBones.Head);
            Debug.Log($"[CityLife] bus rider {p.body.name} {p.pose}: hips {(hip.y - p.at.y) * 100f:0} cm over the seat or floor, ankles {(a.y - BusInside.Floor) * 100f:0} and {(b.y - BusInside.Floor) * 100f:0} cm over the floor, head at {head.y:0.00} m");
        }
    }
}
