using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace World.EditorTools
{
    /// <summary>
    /// The Observation Tower's exhibit on how the game was made (B1717). The room is part of the tower's model
    /// (obs_exhibit in Tools/world/build_landmarks.py); this makes the prefab of everything that stands in it, from
    /// LmTowerExhibit.fbx and World/Data/exhibit.json (Tools/world/build_exhibit.py) and the panels' pictures
    /// (Tools/world/make_exhibit.py), for World.WorldExhibit to load when you come. It also tells the elevator where
    /// the floor is, and takes the stills.
    /// </summary>
    public static partial class WorldBuilder
    {
        /// <summary>The exhibit's floor over the street: OBS_EXHIBIT in build_landmarks.py says the same.</summary>
        const float ObsExhibit = 94f;
        const string ExhibitFolder = "Assets/Resources/WorldExhibit";

        [Serializable] class ExhibitPicture { public string id; public float x, y, z, face, tilt, w, h; }
        [Serializable] class ExhibitFile { public ExhibitPicture[] panels, screens; }

        static void BuildExhibit(Transform tower, WorldLookout look)
        {
            Vector3 Spot(float x, float y, float z) => tower.TransformPoint(new Vector3(-x, z, -y));
            float Yaw(float x, float y)                             // the way (x, y) of the model looks
            {
                Vector3 d = Spot(x, y, 0f) - Spot(0f, 0f, 0f);
                return Mathf.Atan2(d.x, d.z) * Mathf.Rad2Deg;
            }
            look.exhibit = Spot(0f, 0f, ObsExhibit);
            look.exhibitSpot = Spot(0f, -4.3f, ObsExhibit + 0.02f);
            look.exhibitDoor = Spot(0f, -3.4f, ObsExhibit + 0.02f);
            look.exhibitYaw = Yaw(0f, -1f);
            look.exhibitStairs = Spot(0f, 3.7f, ObsExhibit + 0.02f);
            look.exhibitStairsYaw = Yaw(0f, 1f);
            const float a = 125f * Mathf.Deg2Rad;                   // the stair door's bearing in the ticket hall
            look.hallStairs = Spot(Mathf.Sin(a) * 5.15f, Mathf.Cos(a) * 5.15f, 1.24f);
            look.hallStairsYaw = Yaw(Mathf.Sin(a), Mathf.Cos(a));
            var show = look.gameObject.AddComponent<WorldExhibit>();
            show.floor = look.exhibit;
            show.turn = tower.rotation;

            if (!AssetDatabase.IsValidFolder("Assets/Resources")) AssetDatabase.CreateFolder("Assets", "Resources");
            if (AssetDatabase.IsValidFolder(ExhibitFolder)) AssetDatabase.DeleteAsset(ExhibitFolder);
            AssetDatabase.CreateFolder("Assets/Resources", "WorldExhibit");
            var model = WorldTown.PrefabFor("LmTowerExhibit");
            if (model == null) { Debug.LogError("[World] exhibit FAIL: no LmTowerExhibit model"); return; }
            var root = new GameObject("LmTowerExhibit");
            try
            {
                var inst = (GameObject)PrefabUtility.InstantiatePrefab(model, root.transform);
                inst.transform.localPosition = Vector3.zero;
                int solid = 0;
                foreach (var f in inst.GetComponentsInChildren<MeshFilter>(true))
                {
                    if (f.sharedMesh == null || f.name.EndsWith("_Bare", StringComparison.Ordinal)) continue;
                    f.gameObject.AddComponent<MeshCollider>().sharedMesh = f.sharedMesh;
                    solid++;
                }
                int seats = WorldTown.AddSeats(inst, "LmTowerExhibit");

                var file = JsonUtility.FromJson<ExhibitFile>(File.ReadAllText(Path.GetFullPath("Assets/World/Data/exhibit.json")));
                var pictures = new GameObject("Pictures").transform;
                pictures.SetParent(root.transform, false);
                var quad = ExhibitQuad();
                int hung = 0;
                foreach (var (p, name) in file.panels.Select(p => (p, WorldExhibit.PanelName)).Concat(file.screens.Select(p => (p, "Screen "))))
                {
                    var tex = AssetDatabase.LoadAssetAtPath<Texture2D>(WorldImportRules.ExhibitRoot + p.id + ".jpg");
                    if (tex == null) { Debug.LogError("[World] exhibit FAIL: no picture " + p.id); continue; }
                    var go = new GameObject(name + p.id);
                    go.transform.SetParent(pictures, false);
                    // face: the way it looks, as a yaw; tilt: how far it leans back. A quad is seen from behind its forward.
                    float lean = p.tilt * Mathf.Deg2Rad;
                    Vector3 front = Quaternion.Euler(0f, p.face, 0f) * new Vector3(0f, Mathf.Sin(lean), Mathf.Cos(lean));
                    Vector3 up = Quaternion.Euler(0f, p.face, 0f) * new Vector3(0f, Mathf.Cos(lean), -Mathf.Sin(lean));
                    go.transform.localPosition = new Vector3(p.x, p.y, p.z) + front * 0.004f;
                    go.transform.localRotation = Quaternion.LookRotation(-front, up);
                    go.transform.localScale = new Vector3(p.w, p.h, 1f);
                    go.AddComponent<MeshFilter>().sharedMesh = quad;
                    // unlit, like a panel under its own lamp: lit paper went gray between the room's lamps
                    var m = new Material(Shader.Find("Universal Render Pipeline/Unlit")) { name = "Exhibit_" + p.id };
                    m.SetTexture("_BaseMap", tex);
                    m.SetColor("_BaseColor", name == WorldExhibit.PanelName ? new Color(0.9f, 0.89f, 0.87f) : Color.white);
                    AssetDatabase.CreateAsset(m, ExhibitFolder + "/Exhibit_" + p.id + ".mat");
                    var r = go.AddComponent<MeshRenderer>();
                    r.sharedMaterial = m;
                    r.shadowCastingMode = ShadowCastingMode.Off;
                    r.receiveShadows = false;
                    hung++;
                }

                // Six warm lamps on the track. Each piece takes light from its nearest two (the render settings' limit),
                // so they reach across to the next one.
                for (int i = 0; i < 6; i++)
                {
                    float b = (i + 0.5f) * 60f * Mathf.Deg2Rad;
                    var go = new GameObject("Exhibit light");
                    go.transform.SetParent(root.transform, false);
                    go.transform.localPosition = new Vector3(Mathf.Sin(b) * 6.9f, 3.7f, Mathf.Cos(b) * 6.9f);
                    var l = go.AddComponent<Light>();
                    l.type = LightType.Point;
                    l.color = new Color(1f, 0.9f, 0.76f);
                    l.intensity = 3.2f;
                    l.range = 9f;
                    l.shadows = LightShadows.None;
                    l.renderMode = LightRenderMode.ForcePixel;
                }
                PrefabUtility.SaveAsPrefabAsset(root, ExhibitFolder + "/Exhibit.prefab");
                Debug.Log($"[World] exhibit: {solid} solid pieces, {seats} seats, {hung} pictures, floor at {look.exhibit}");
            }
            finally { UnityEngine.Object.DestroyImmediate(root); }
        }

        /// <summary>A 1 x 1 picture, seen looking along its forward.</summary>
        static Mesh ExhibitQuad()
        {
            var m = new Mesh { name = "Exhibit Quad" };
            m.vertices = new[] { new Vector3(-0.5f, -0.5f, 0f), new Vector3(0.5f, -0.5f, 0f), new Vector3(-0.5f, 0.5f, 0f), new Vector3(0.5f, 0.5f, 0f) };
            m.uv = new[] { new Vector2(0f, 0f), new Vector2(1f, 0f), new Vector2(0f, 1f), new Vector2(1f, 1f) };
            m.normals = new[] { Vector3.back, Vector3.back, Vector3.back, Vector3.back };
            m.triangles = new[] { 0, 2, 1, 2, 3, 1 };
            m.RecalculateBounds();
            AssetDatabase.CreateAsset(m, ExhibitFolder + "/Quad.asset");
            return m;
        }

        /// <summary>Stills of the exhibit floor: [shots: world-exhibit].</summary>
        static void ExhibitShots(string dir)
        {
            var look = UnityEngine.Object.FindFirstObjectByType<WorldLookout>(FindObjectsInactive.Include);
            var show = look != null ? look.GetComponent<WorldExhibit>() : null;
            if (show == null) { Debug.LogWarning("[World] exhibit stills: no exhibit"); return; }
            if (!global::Ranch.EditorTools.ShotFilter.Any("world-exhibit")) return;
            var cam = ShotCamera(68f, 3000f);
            cam.nearClipPlane = 0.1f;
            var mode = RenderSettings.ambientMode; var probe = RenderSettings.ambientProbe;
            float fogFrom = RenderSettings.fogStartDistance, fogTo = RenderSettings.fogEndDistance;
            // a bearing and a distance from the middle, as build_exhibit.py counts them
            Vector3 At(float r, float deg, float up) => show.floor + show.turn * new Vector3(-Mathf.Sin(deg * Mathf.Deg2Rad) * r, up, -Mathf.Cos(deg * Mathf.Deg2Rad) * r);
            try
            {
                global::Ranch.RanchMemory.CheckBegin();
                global::Ranch.RanchMemory.CheckStart(look.deck, 1650f, 1450f);
                if (show.StillShow() == null) { Debug.LogError("[World] exhibit FAIL: the prefab doesn't load"); return; }
                look.StillShow(cam, 1450f);
                var views = new (string name, Vector3 from, Vector3 to)[]
                {
                    ("arrive", At(3.9f, 187f, 1.65f), At(7.3f, 180f, 1.45f)),
                    ("horses", At(3.9f, 262f, 1.6f), At(7.1f, 272f, 1.0f)),
                    ("gallop", At(3.6f, 6f, 1.6f), At(7f, 0f, 1.1f)),
                    ("relief", At(3.4f, 96f, 2.0f), At(7.2f, 90f, 0.6f)),
                    ("building", At(3.9f, 52f, 1.6f), At(7.2f, 45f, 1.0f)),
                    ("devices", At(4.6f, 130f, 1.5f), At(7.1f, 135f, 1.05f)),
                    ("desk", At(4.6f, 215f, 1.6f), At(7.2f, 226f, 0.9f)),
                    ("samples", At(4.4f, 322f, 1.6f), At(7.1f, 315f, 0.9f)),
                    ("timeline", At(5.2f, 86f, 1.6f), At(2.7f, 86f, 1.5f)),
                    ("window", At(9.0f, 60f, 1.65f), At(11.4f, 20f, 1.6f)),
                    ("wide", At(10.6f, 150f, 1.9f), At(5f, 60f, 1.2f)),
                    ("elevator", At(6.6f, 196f, 1.65f), At(2.9f, 180f, 1.5f)),
                    ("stairs", At(6.2f, 20f, 1.65f), At(2.6f, 0f, 1.4f)),
                    ("hall", look.hallStairs + Quaternion.Euler(0f, look.hallStairsYaw, 0f) * new Vector3(0.6f, 1.6f, 1.6f), look.hallStairs + Quaternion.Euler(0f, look.hallStairsYaw, 0f) * new Vector3(-0.3f, 1.5f, -1f)),
                    ("outside", show.floor + new Vector3(28f, -6f, -52f), show.floor + new Vector3(0f, 2f, 0f)),
                };
                foreach (var v in views)
                {
                    cam.transform.SetPositionAndRotation(v.from, Quaternion.LookRotation(v.to - v.from));
                    HallFill(HallLight.Measure(v.from));
                    Render(cam, $"{dir}/world-exhibit-{v.name}.png", 1280, 720);
                    RenderSettings.ambientMode = mode; RenderSettings.ambientProbe = probe; HallLight.Mirror(false);
                }
                TowerNight(look, () =>
                {
                    Vector3 p = At(10.6f, 150f, 1.9f);
                    var m0 = RenderSettings.ambientMode; var p0 = RenderSettings.ambientProbe;
                    cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(At(5f, 60f, 1.2f) - p));
                    HallFill(HallLight.Measure(p));
                    Render(cam, $"{dir}/world-exhibit-night.png", 1280, 720);
                    RenderSettings.ambientMode = m0; RenderSettings.ambientProbe = p0; HallLight.Mirror(false);
                });
            }
            finally
            {
                look.StillHide();
                show.StillHide();
                RenderSettings.ambientMode = mode; RenderSettings.ambientProbe = probe; HallLight.Mirror(false);
                RenderSettings.fogStartDistance = fogFrom;
                RenderSettings.fogEndDistance = fogTo;
                global::Ranch.RanchMemory.CheckEnd();
                UnityEngine.Object.DestroyImmediate(cam.gameObject);
            }
        }
    }
}
