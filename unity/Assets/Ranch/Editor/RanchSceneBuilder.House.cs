using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace Ranch.EditorTools
{
    /// <summary>
    /// The walk-in ranch house (B191): rooms, furniture, lamps, doors, the bed and the day clock.
    /// The house model and Data/house.json come from Tools/blender/build_house.py, the furniture from
    /// Tools/blender/build_house_props.py (Poly Haven, CC0). Blender model coordinates as for the barn.
    /// </summary>
    public static partial class RanchSceneBuilder
    {
        [Serializable] class HouseMaterialSpec
        {
            public string name, @base, normal, metallicGloss, occlusion, cull;
            public float[] color, emission;
            public float smoothness, metallic, alphaClip, normalScale, alpha = 1f;
            public bool instancing;
        }
        [Serializable] class HouseMaterialFile { public HouseMaterialSpec[] materials; }
        [Serializable] class HouseProp { public string model; public float[] pos; public float yaw; public bool solid; public float[] tilt; }
        [Serializable] class HousePropSize { public string model; public float[] size; }
        [Serializable] class HousePropSizes { public HousePropSize[] items; }
        [Serializable] class HouseLamp { public float[] pos, color; public float intensity, range; public bool down; }
        [Serializable] class HouseFire { public float[] pos; }
        [Serializable] class HouseDoorSpec { public float[] pos; public float yaw, open; }
        [Serializable] class HouseBedSpec { public float[] pos, wake; public float wakeYaw; }
        [Serializable] class HouseRamp { public float[] a, b; public float width; }
        [Serializable] class HouseRoom { public float[] min, max; }
        [Serializable] class HouseData
        {
            public float floor, upstairs;
            public HouseProp[] props;
            public HouseLamp[] lamps;
            public HouseFire[] fires;
            public HouseDoorSpec[] doors;
            public HouseBedSpec bed;
            public HouseRamp[] ramps;
            public HouseRoom[] rooms;
        }

        static Vector3 L(float[] p) => new Vector3(-p[0], p[2], -p[1]);

        /// <summary>Materials for the inside (Art/House/*.json), made like the ranch's, plus see-through glass and
        /// a glowing ember material.</summary>
        static void LoadHouseMaterials()
        {
            foreach (var file in new[] { "interior_materials.json", "props_materials.json" })
            {
                string path = Path.GetFullPath($"{Art}/House/{file}");
                if (!File.Exists(path)) continue;
                var list = JsonUtility.FromJson<HouseMaterialFile>(File.ReadAllText(path));
                foreach (var h in list.materials ?? new HouseMaterialSpec[0])
                {
                    if (Materials.ContainsKey(h.name)) continue;
                    var m = CreateMaterial(new MaterialSpec
                    {
                        name = h.name, @base = h.@base, normal = h.normal, metallicGloss = h.metallicGloss,
                        occlusion = h.occlusion, cull = h.cull, color = h.color, smoothness = h.smoothness,
                        metallic = h.metallic, alphaClip = h.alphaClip, normalScale = h.normalScale, instancing = h.instancing,
                    });
                    if (h.alpha < 0.99f)
                    {
                        m.SetFloat("_Surface", 1f);
                        m.SetFloat("_Blend", 0f);
                        m.SetFloat("_SrcBlend", (float)BlendMode.SrcAlpha);
                        m.SetFloat("_DstBlend", (float)BlendMode.OneMinusSrcAlpha);
                        m.SetFloat("_SrcBlendAlpha", (float)BlendMode.One);
                        m.SetFloat("_DstBlendAlpha", (float)BlendMode.OneMinusSrcAlpha);
                        m.SetFloat("_ZWrite", 0f);
                        m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
                        m.SetOverrideTag("RenderType", "Transparent");
                        m.renderQueue = (int)RenderQueue.Transparent;
                        var c = m.GetColor("_BaseColor");
                        c.a = h.alpha;
                        m.SetColor("_BaseColor", c);
                        m.SetShaderPassEnabled("ShadowCaster", false);
                    }
                    if (h.emission != null && h.emission.Length >= 3)
                    {
                        m.SetColor("_EmissionColor", new Color(h.emission[0], h.emission[1], h.emission[2]));
                        m.EnableKeyword("_EMISSION");
                        // Lamp glass shows its own light: lit by the room, the bowls hung as dark shapes at night (B1663).
                        // The keyword stays on, so the drawn style leaves the glass alone.
                        var glow = h.name == "ip_lampglass" ? Shader.Find("Universal Render Pipeline/Unlit") : null;
                        if (glow != null) { m.shader = glow; m.SetColor("_BaseColor", new Color(1f, 0.93f, 0.78f)); m.EnableKeyword("_EMISSION"); }
                        m.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
                    }
                    EditorUtility.SetDirty(m);
                    Materials[h.name] = m;
                }
            }
        }

        /// <summary>Furnishes the placed house and hangs its doors. Called right after the house is placed (its
        /// mesh colliders are on already).</summary>
        static void BuildHouseInside(Transform house) => BuildHouseInside(house, true);

        /// <summary>For the world's farmhouses, which are the ranch's house model (B1763): the same finished rooms, furniture,
        /// lamps and doors, with the wall colors dealt out differently at each farm. No bed to sleep in: that is yours.</summary>
        public static void BuildFarmHouseInside(Transform house) => BuildHouseInside(house, false);

        /// <summary>The rooms' daylight (B2324): walls, ceilings and floors darken away from the windows, in the corners and under the
        /// furniture. The game's fill light is the same everywhere in a room, so they were flat areas of one color. The model is the
        /// rooms' surfaces once more, a hair in front of the real ones, with the shade baked by Tools/blender/build_house_shade.py;
        /// every house has the same rooms, so they share it. False when the model or its picture is missing.</summary>
        static bool BuildRoomShade(Transform inside)
        {
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>($"{Art}/House/Textures/house_shade.png");
            var shader = Shader.Find("Universal Render Pipeline/Unlit");
            if (tex == null || shader == null || !File.Exists(Path.GetFullPath($"{Art}/Models/HouseShade.fbx")))
            {
                Debug.LogWarning("[Ranch] no room shade: picture, model or shader missing");
                return false;
            }
            if (!Materials.TryGetValue("house_shade", out var mat) || mat == null)
            {
                mat = ShadeMaterial("house_shade", shader, tex, Color.white);   // black picture, its alpha is the shade
            }
            var inst = (GameObject)PrefabUtility.InstantiatePrefab(Prefab("HouseShade"), inside);
            inst.transform.localPosition = Vector3.zero;
            foreach (var r in inst.GetComponentsInChildren<Renderer>(true))
            {
                r.sharedMaterial = mat;
                r.shadowCastingMode = ShadowCastingMode.Off;
                r.receiveShadows = false;
            }
            return true;
        }

        /// <summary>An unlit see-through material for baked shade, drawn before the window glass.</summary>
        static Material ShadeMaterial(string name, Shader shader, Texture2D tex, Color tint)
        {
            var mat = new Material(shader) { name = name };
            mat.SetTexture("_BaseMap", tex);
            mat.SetColor("_BaseColor", tint);
            mat.SetFloat("_Surface", 1f);
            mat.SetFloat("_Blend", 0f);
            mat.SetFloat("_SrcBlend", (float)BlendMode.SrcAlpha);
            mat.SetFloat("_DstBlend", (float)BlendMode.OneMinusSrcAlpha);
            mat.SetFloat("_SrcBlendAlpha", (float)BlendMode.One);
            mat.SetFloat("_DstBlendAlpha", (float)BlendMode.OneMinusSrcAlpha);
            mat.SetFloat("_ZWrite", 0f);
            mat.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
            mat.SetOverrideTag("RenderType", "Transparent");
            mat.renderQueue = (int)RenderQueue.Transparent - 10;
            AssetDatabase.CreateAsset(mat, $"{Gen}/Materials/{name}.mat");
            Materials[name] = mat;
            return mat;
        }

        /// <summary>Soft shade on the floor under every piece of furniture that stands on it (B2151, build 3765: room lamps
        /// cast no shadows, so chairs and tables seemed to hover). One mesh and one draw call for the whole house; every house
        /// has the same rooms, so they share it.</summary>
        static void BuildFurnitureShade(Transform inside, HouseData data, Dictionary<string, Vector3> sizes)
        {
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>($"{Art}/House/Textures/furniture_shade.png");
            var shader = Shader.Find("Universal Render Pipeline/Unlit");
            if (tex == null || shader == null) { Debug.LogWarning("[Ranch] no furniture shade: picture or shader missing"); return; }
            if (!Materials.TryGetValue("furniture_shade", out var mat) || mat == null)
            {
                mat = ShadeMaterial("furniture_shade", shader, tex, new Color(0.05f, 0.035f, 0.02f, 0.62f));
            }
            string meshPath = $"{Gen}/FurnitureShade.asset";
            var mesh = farmHouses > 0 ? AssetDatabase.LoadAssetAtPath<Mesh>(meshPath) : null;
            if (mesh == null)
            {
                var v = new List<Vector3>();
                var uv = new List<Vector2>();
                var tri = new List<int>();
                float[] at = { 0f, 0.36f, 0.64f, 1f };
                foreach (var p in data.props ?? new HouseProp[0])
                {
                    if (!p.solid || !sizes.TryGetValue(p.model, out var s)) continue;
                    if (Mathf.Abs(p.pos[2] - data.floor) > 0.02f && Mathf.Abs(p.pos[2] - data.upstairs) > 0.02f) continue;
                    var turn = Quaternion.Euler(0f, -p.yaw, 0f);
                    var mid = L(p.pos) + Vector3.up * 0.016f;              // over the rugs, which are 12 mm thick
                    const float soft = 0.16f;                              // how far the shade runs out past the piece
                    float hx = s.x / 2f, hz = s.y / 2f, ix = Mathf.Max(0.02f, hx - soft), iz = Mathf.Max(0.02f, hz - soft);
                    float[] xs = { -hx - soft, -ix, ix, hx + soft }, zs = { -hz - soft, -iz, iz, hz + soft };
                    int first = v.Count;
                    for (int j = 0; j < 4; j++)
                        for (int i = 0; i < 4; i++)
                        {
                            v.Add(mid + turn * new Vector3(xs[i], 0f, zs[j]));
                            uv.Add(new Vector2(at[i], at[j]));
                        }
                    for (int j = 0; j < 3; j++)
                        for (int i = 0; i < 3; i++)
                        {
                            int a = first + j * 4 + i;
                            tri.AddRange(new[] { a, a + 4, a + 5, a, a + 5, a + 1 });
                        }
                }
                if (v.Count == 0) return;
                mesh = new Mesh { name = "FurnitureShade" };
                mesh.SetVertices(v);
                mesh.SetUVs(0, uv);
                mesh.SetTriangles(tri, 0);
                mesh.RecalculateNormals();
                mesh.RecalculateBounds();
                AssetDatabase.CreateAsset(mesh, meshPath);
            }
            var go = new GameObject("FurnitureShade");
            go.transform.SetParent(inside, false);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = go.AddComponent<MeshRenderer>();
            r.sharedMaterial = mat;
            r.shadowCastingMode = ShadowCastingMode.Off;
            r.receiveShadows = false;
        }

        static int farmHouses;

        /// <summary>Gives a farmhouse its own wall colors out of the ones there are.</summary>
        static void DealWallColors(Transform house, int turn)
        {
            string[] walls = { "ip_wall_cream", "ip_wall_sage", "ip_wall_blue", "ip_wallpaper" };
            foreach (var r in house.GetComponentsInChildren<Renderer>(true))
            {
                var shared = r.sharedMaterials;
                bool changed = false;
                for (int i = 0; i < shared.Length; i++)
                {
                    int at = shared[i] ? Array.IndexOf(walls, shared[i].name) : -1;
                    if (at < 0 || !Materials.TryGetValue(walls[(at + turn) % walls.Length], out var mat)) continue;
                    shared[i] = mat;
                    changed = true;
                }
                if (changed) r.sharedMaterials = shared;
            }
        }

        static void BuildHouseInside(Transform house, bool home)
        {
            string path = Path.GetFullPath(Data + "/house.json");
            if (!File.Exists(path)) return;
            LoadHouseMaterials();
            // The house prefab was made before these materials existed: give its renderers the inside ones by name.
            foreach (var r in house.GetComponentsInChildren<Renderer>(true))
            {
                var shared = r.sharedMaterials;
                bool changed = false;
                for (int i = 0; i < shared.Length; i++)
                {
                    string key = shared[i] ? shared[i].name : "";
                    if (Materials.TryGetValue(key, out var mat) && shared[i] != mat) { shared[i] = mat; changed = true; }
                }
                if (changed) r.sharedMaterials = shared;
            }
            if (home) farmHouses = 0;
            else DealWallColors(house, 1 + farmHouses++ % 3);
            var data = JsonUtility.FromJson<HouseData>(File.ReadAllText(path));
            var sizes = new Dictionary<string, Vector3>();
            string sizePath = Path.GetFullPath(Data + "/house_props.json");
            if (File.Exists(sizePath))
                foreach (var it in JsonUtility.FromJson<HousePropSizes>(File.ReadAllText(sizePath)).items ?? new HousePropSize[0])
                    if (it.size != null && it.size.Length >= 3) sizes[it.model] = new Vector3(it.size[0], it.size[1], it.size[2]);

            var inside = new GameObject("HouseInside").transform;
            inside.SetParent(house, false);
            int props = 0;
            foreach (var p in data.props ?? new HouseProp[0])
            {
                if (!File.Exists(Path.GetFullPath($"{Art}/Models/{p.model}.fbx"))) { Debug.LogWarning("[Ranch] house prop missing: " + p.model); continue; }
                var holder = new GameObject(p.model).transform;
                holder.SetParent(inside, false);
                holder.localPosition = L(p.pos);
                // Blender Rz(yaw)*Ry(ty)*Rx(tx) in Unity axes.
                float tx = p.tilt != null && p.tilt.Length > 1 ? p.tilt[0] : 0f, ty = p.tilt != null && p.tilt.Length > 1 ? p.tilt[1] : 0f;
                holder.localRotation = Quaternion.Euler(0f, -p.yaw, 0f) * Quaternion.Euler(0f, 0f, ty) * Quaternion.Euler(tx, 0f, 0f);
                var inst = (GameObject)PrefabUtility.InstantiatePrefab(Prefab(p.model), holder);
                inst.transform.localPosition = Vector3.zero;
                if (p.solid && sizes.TryGetValue(p.model, out var s))
                {
                    var box = holder.gameObject.AddComponent<BoxCollider>();
                    // At least 1.1 m tall, so low furniture (an ottoman, a side table) is walked round, never stepped
                    // up onto, where you could end up stuck or in a doorway's way (B654).
                    float tall = Mathf.Max(s.z, 1.1f);
                    box.size = new Vector3(s.x, tall, s.y);
                    box.center = new Vector3(0f, tall / 2f, 0f);
                }
                // The house's chairs, sofa and bench: exact places to sit (the H_ rows of World/Data/seats.json, measured on
                // the models), because their collider boxes say nothing about how high the seat is.
                global::World.EditorTools.WorldTown.AddSeats(holder.gameObject, p.model, false);
                foreach (var r in inst.GetComponentsInChildren<Renderer>(true)) r.shadowCastingMode = ShadowCastingMode.On;
                props++;
            }

            if (!BuildRoomShade(inside)) BuildFurnitureShade(inside, data, sizes);

            var lights = new GameObject("HouseLamps").transform;
            lights.SetParent(inside, false);
            foreach (var l in data.lamps ?? new HouseLamp[0])
            {
                var go = new GameObject("HouseLamp");
                go.transform.SetParent(lights, false);
                go.transform.localPosition = L(l.pos);
                var light = go.AddComponent<Light>();
                light.type = LightType.Point;
                if (l.down)
                {
                    // A ceiling bowl: light goes down and out, none straight up onto the ceiling.
                    light.type = LightType.Spot;
                    light.spotAngle = 150f;
                    light.innerSpotAngle = 80f;
                    go.transform.rotation = Quaternion.Euler(90f, 0f, 0f);
                }
                light.color = new Color(l.color[0], l.color[1], l.color[2]);
                light.intensity = l.intensity;
                light.range = l.range;
                light.shadows = LightShadows.None;
            }
            foreach (var f in data.fires ?? new HouseFire[0])
            {
                var go = new GameObject("Firelight");
                go.transform.SetParent(lights, false);
                go.transform.localPosition = L(f.pos);
                var light = go.AddComponent<Light>();
                light.type = LightType.Point;
                light.color = new Color(1f, 0.55f, 0.25f);
                light.intensity = 2.2f;
                light.range = 5.5f;
                light.shadows = LightShadows.None;
                go.AddComponent<Ranch.RanchFlicker>().baseIntensity = 2.2f;
            }

            int doors = 0;
            if (File.Exists(Path.GetFullPath($"{Art}/Models/HouseDoor.fbx")))
            {
                foreach (var d in data.doors ?? new HouseDoorSpec[0])
                {
                    var hinge = new GameObject("HouseDoor " + (++doors)).transform;
                    hinge.SetParent(house, false);                 // not under HouseInside: doors show from outside
                    hinge.localPosition = L(d.pos);
                    hinge.localRotation = Quaternion.Euler(0f, -d.yaw, 0f);
                    var leaf = (GameObject)PrefabUtility.InstantiatePrefab(Prefab("HouseDoor"), hinge);
                    leaf.transform.localPosition = Vector3.zero;
                    var box = leaf.AddComponent<BoxCollider>();
                    box.center = new Vector3(-0.52f, 1.1f, 0f);    // the leaf runs along Blender +x, Unity -x
                    box.size = new Vector3(1.04f, 2.2f, 0.08f);
                    var door = hinge.gameObject.AddComponent<Ranch.RanchDoor>();
                    door.openAngle = d.open;
                    door.midpoint = hinge.TransformPoint(new Vector3(-0.52f, 0f, 0f));
                }
            }

            foreach (var rp in data.ramps ?? new HouseRamp[0])
            {
                Vector3 a = house.TransformPoint(L(rp.a)), b = house.TransformPoint(L(rp.b));
                Vector3 along = b - a;
                var ramp = new GameObject("StairRamp");
                ramp.transform.SetParent(house, true);
                var rot = Quaternion.LookRotation(along.normalized, Vector3.up);
                ramp.transform.SetPositionAndRotation((a + b) / 2f - rot * Vector3.up * 0.05f, rot);
                var box = ramp.AddComponent<BoxCollider>();
                box.size = new Vector3(rp.width, 0.1f, along.magnitude);
            }

            if (home && data.bed != null && data.bed.pos != null)
            {
                var bed = new GameObject("Bed");
                bed.transform.SetParent(house, false);
                bed.transform.localPosition = L(data.bed.pos);
                var rb = bed.AddComponent<Ranch.RanchBed>();
                rb.wakeSpot = house.TransformPoint(L(data.bed.wake)) + Vector3.up * 0.05f;
                // Blender yaw 0 faces -y (Unity +z); the holder's own turn adds on.
                rb.wakeYaw = house.eulerAngles.y - data.bed.wakeYaw;
                // The front porch, just outside the front door (house frame -0.53, -3.66), facing out (B536).
                rb.porchSpot = house.TransformPoint(L(new[] { -0.5f, -5.0f, 0.72f }));
                rb.porchYaw = house.eulerAngles.y;
            }

            if (!home)
            {
                var farm = house.gameObject.AddComponent<Ranch.FarmHouse>();
                farm.inside = inside.gameObject;
                farm.lamps = lights.GetComponentsInChildren<Light>(true).Where(x => x.name == "HouseLamp").ToArray();
                Debug.Log($"[Ranch] farmhouse at ({house.position.x:F0}, {house.position.z:F0}): {props} pieces of furniture, {data.lamps?.Length ?? 0} lamps, {doors} doors");
                return;
            }

            var rh = house.gameObject.AddComponent<Ranch.RanchHouse>();
            rh.inside = inside.gameObject;
            rh.lamps = lights.GetComponentsInChildren<Light>(true).Where(x => x.name == "HouseLamp").ToArray();
            var mins = new List<Vector3>();
            var maxs = new List<Vector3>();
            foreach (var room in data.rooms ?? new HouseRoom[0])
            {
                Vector3 a = L(room.min), b = L(room.max);
                mins.Add(Vector3.Min(a, b));
                maxs.Add(Vector3.Max(a, b));
            }
            rh.roomMin = mins.ToArray();
            rh.roomMax = maxs.ToArray();

            // Indoor reflections: a probe baked from inside, so the floors and the tub don't mirror the sky.
            try
            {
                var probeGo = new GameObject("HouseProbe");
                probeGo.transform.SetParent(inside, false);
                probeGo.transform.localPosition = new Vector3(0f, 2.4f, 0f);
                var probe = probeGo.AddComponent<ReflectionProbe>();
                probe.mode = ReflectionProbeMode.Custom;
                probe.size = new Vector3(11f, 6f, 8f);
                probe.boxProjection = true;
                probe.resolution = 64;
                probe.importance = 2;
                probe.blendDistance = 0.5f;
                string probePath = Gen + "/HouseProbe.exr";
                if (Lightmapping.BakeReflectionProbe(probe, probePath))
                {
                    AssetDatabase.ImportAsset(probePath);
                    probe.customBakedTexture = AssetDatabase.LoadAssetAtPath<Texture>(probePath);
                }
                else UnityEngine.Object.DestroyImmediate(probeGo);
            }
            catch (Exception e) { Debug.LogWarning("[Ranch] house reflection probe skipped: " + e.Message); }

            // The day clock rides on the sun.
            if (RenderSettings.sun != null && RenderSettings.sun.GetComponent<Ranch.RanchClock>() == null)
                RenderSettings.sun.gameObject.AddComponent<Ranch.RanchClock>();

            Debug.Log($"[Ranch] house: {props} pieces of furniture, {data.lamps?.Length ?? 0} lamps, {doors} doors");
            try { HouseShots(house); }
            catch (Exception e) { Debug.LogWarning("[Ranch] house screenshots skipped: " + e.Message); }
        }

        /// <summary>CI stills of the house (outside and four rooms), next to the ranch screenshot.</summary>
        static void HouseShots(Transform house)
        {
            string dir = null;
            var args = Environment.GetCommandLineArgs();
            for (int i = 0; i < args.Length - 1; i++)
                if (args[i] == "-ranchScreenshot") dir = Path.GetDirectoryName(Path.GetFullPath(args[i + 1]));
            if (dir == null) return;                    // only in CI builds
            Directory.CreateDirectory(dir);
            ShaderUtil.allowAsyncCompilation = false;
            float fl = 0.72f, uf = 3.3f;
            var shots = new (string name, Vector3 pos, Vector3 target, float fov)[]
            {
                ("house-front", new Vector3(9.5f, -19f, 4.2f), new Vector3(-0.8f, 0f, 3.2f), 40f),
                ("house-hall", new Vector3(-0.5f, -3.3f, fl + 1.62f), new Vector3(0.4f, 2f, fl + 1.8f), 70f),
                ("house-living", new Vector3(-1.6f, -2.9f, fl + 1.62f), new Vector3(-3.4f, 2.5f, fl + 0.9f), 72f),
                ("house-kitchen", new Vector3(1.6f, -3.2f, fl + 1.62f), new Vector3(3.8f, 2.2f, fl + 0.9f), 72f),
                ("house-mudroom", new Vector3(-6.9f, 0.3f, fl + 1.35f), new Vector3(-7.6f, 2.6f, fl + 0.35f), 55f),   // B1648
                ("house-bedroom", new Vector3(1.5f, -3f, uf + 1.62f), new Vector3(4.6f, 1f, uf + 0.6f), 72f),
            };
            var go = new GameObject("HouseShotCamera");
            var cam = go.AddComponent<Camera>();
            cam.nearClipPlane = 0.05f;
            cam.farClipPlane = 1500f;
            var extra = cam.GetUniversalAdditionalCameraData();
            extra.renderPostProcessing = true;
            extra.antialiasing = AntialiasingMode.SubpixelMorphologicalAntiAliasing;
            var canvas = ShotMemory.Canvas(cam, 1280, 720);
            // No clock runs here, so the rooms are given the light it gives them by day, and their lamps are turned low (B2151):
            // these stills used to show the lamps' full night strength and the meadow's green shade on every ceiling.
            var keep = (RenderSettings.ambientSkyColor, RenderSettings.ambientEquatorColor, RenderSettings.ambientGroundColor);
            var own = house.GetComponent<Ranch.RanchHouse>();
            var lamps = own != null && own.lamps != null ? own.lamps.Where(x => x != null).ToArray() : new Light[0];
            var full = lamps.Select(x => x.intensity).ToArray();
            foreach (var s in shots)
            {
                bool room = s.name != "house-front";
                (RenderSettings.ambientSkyColor, RenderSettings.ambientEquatorColor, RenderSettings.ambientGroundColor) = keep;
                if (room) Ranch.RanchClock.RoomLight(1f, Color.white);
                for (int i = 0; i < lamps.Length; i++) lamps[i].intensity = full[i] * own.dayLampLevel;
                ShotMemory.MatchFill();
                Vector3 p = house.TransformPoint(new Vector3(-s.pos.x, s.pos.z, -s.pos.y));
                Vector3 t = house.TransformPoint(new Vector3(-s.target.x, s.target.z, -s.target.y));
                go.transform.SetPositionAndRotation(p, Quaternion.LookRotation(t - p, Vector3.up));
                cam.fieldOfView = s.fov;
                for (int pass = 0; pass < 2; pass++)
                {
                    var request = new RenderPipeline.StandardRequest { destination = canvas };
                    if (RenderPipeline.SupportsRenderRequest(cam, request)) RenderPipeline.SubmitRenderRequest(cam, request);
                    else { cam.targetTexture = canvas; cam.Render(); cam.targetTexture = null; }
                }
                var prev = RenderTexture.active;
                var rt = ShotMemory.Develop(canvas);
                RenderTexture.active = rt;
                var tex = new Texture2D(rt.width, rt.height, TextureFormat.RGB24, false);
                tex.ReadPixels(new Rect(0, 0, rt.width, rt.height), 0, 0);
                tex.Apply();
                RenderTexture.active = prev;
                File.WriteAllBytes(Path.Combine(dir, s.name + ".png"), tex.EncodeToPNG());
                UnityEngine.Object.DestroyImmediate(tex);
            }
            (RenderSettings.ambientSkyColor, RenderSettings.ambientEquatorColor, RenderSettings.ambientGroundColor) = keep;
            for (int i = 0; i < lamps.Length; i++) lamps[i].intensity = full[i];
            UnityEngine.Object.DestroyImmediate(go);
            Debug.Log("[Ranch] house screenshots -> " + dir);
        }
    }
}
