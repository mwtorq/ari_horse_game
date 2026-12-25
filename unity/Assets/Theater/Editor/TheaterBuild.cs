using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace Theater.EditorTools
{
    /// <summary>
    /// Puts the Grand Theater's hall into the generated scene (B731; called by RanchSceneBuilder.Build after the world
    /// and the other threads' pieces). The hall (Assets/Theater/Art/Models/TheaterHall.fbx, from
    /// Tools/theater/build_theater_hall.py) lies 30 m under the theater in the city, so the street and the city stay as
    /// the world thread made them: walking or riding into the theater's glass doors takes you to the backstage stable,
    /// and the stage door brings you back out to the street. Adds the stage manager, the lights, the follow spot, the
    /// mark glows, trick riding's hoop and an unseen wall at the front of the stage. Also writes CI stills (Shots).
    /// </summary>
    public static class TheaterBuild
    {
        const string Model = "Assets/Theater/Art/Models/TheaterHall.fbx";
        const string Tex = "Assets/Theater/Art/Textures/";
        const string TownTex = "Assets/World/Art/Textures/Town/";
        const string Gen = "Assets/Theater/Generated";
        const string PeoplePrefabs = "Assets/People/Prefabs/";
        public const string RootName = "Grand Theater Hall";

        // The Grand Theater in the city (props.json "landmarks": LmTheater at 3598, 3276, doors facing +z). The glass
        // doors are 15.3 m in front of its middle, the paving top is found by a ray (34.8 m when this was written).
        static readonly Vector2 TheaterAt = new Vector2(3598f, 3276f);
        const float DoorAhead = 15.3f, Below = 30f;

        class Spec
        {
            public string tex, nor; public Color tint; public float smooth, metal, emit;
            public Spec(string tex, string nor, Color tint, float smooth = 0.1f, float metal = 0f, float emit = 0f)
            { this.tex = tex; this.nor = nor; this.tint = tint; this.smooth = smooth; this.metal = metal; this.emit = emit; }
        }

        static Color C(float r, float g, float b) => new Color(r, g, b);

        static readonly Dictionary<string, Spec> Specs = new Dictionary<string, Spec>
        {
            { "th_velvet", new Spec(Tex + "theater_velvet_diff.jpg", Tex + "theater_velvet_nor.jpg", C(0.62f, 0.16f, 0.15f), 0.18f) },
            { "th_seat", new Spec(Tex + "theater_velvet_diff.jpg", Tex + "theater_velvet_nor.jpg", C(0.55f, 0.15f, 0.14f), 0.15f) },
            { "th_velvet_dark", new Spec(Tex + "theater_velvet_diff.jpg", Tex + "theater_velvet_nor.jpg", C(0.07f, 0.06f, 0.07f), 0.1f) },
            { "th_drop", new Spec(Tex + "theater_velvet_diff.jpg", Tex + "theater_velvet_nor.jpg", C(0.10f, 0.16f, 0.36f), 0.1f) },
            { "th_backdrop", new Spec(Tex + "theater_backdrop_diff.jpg", null, C(1f, 1f, 1f), 0.05f) },
            { "th_wood", new Spec(Tex + "theater_planks_diff.jpg", Tex + "theater_planks_nor.jpg", C(0.95f, 0.9f, 0.85f), 0.25f) },
            { "th_board", new Spec(Tex + "theater_planks_diff.jpg", Tex + "theater_planks_nor.jpg", C(0.55f, 0.48f, 0.42f), 0.12f) },
            // Matte, darker footing: under the stage wash the lighter tint read as a flat bright yellow sheet.
            { "th_sand", new Spec(Tex + "theater_sand_diff.jpg", Tex + "theater_sand_nor.jpg", C(0.70f, 0.63f, 0.54f), 0.02f) },
            { "th_carpet", new Spec(Tex + "theater_carpet_diff.jpg", Tex + "theater_carpet_nor.jpg", C(1.0f, 0.42f, 0.40f), 0.05f) },
            { "th_wall", new Spec(TownTex + "town_plaster_diff.jpg", TownTex + "town_plaster_nor.jpg", C(0.92f, 0.84f, 0.70f), 0.1f) },
            { "th_wall_low", new Spec(TownTex + "town_plaster_diff.jpg", TownTex + "town_plaster_nor.jpg", C(0.42f, 0.11f, 0.12f), 0.2f) },
            { "th_ceiling", new Spec(TownTex + "town_plaster_diff.jpg", TownTex + "town_plaster_nor.jpg", C(0.95f, 0.90f, 0.80f), 0.08f) },
            { "th_gold", new Spec(null, null, C(0.86f, 0.65f, 0.30f), 0.5f, 0.35f) },
            { "th_iron", new Spec(null, null, C(0.07f, 0.07f, 0.08f), 0.45f, 0.6f) },
            { "th_black", new Spec(null, null, C(0.01f, 0.01f, 0.012f), 0.05f) },
            { "th_red", new Spec(null, null, C(0.45f, 0.09f, 0.07f), 0.35f) },
            { "th_white", new Spec(null, null, C(0.92f, 0.91f, 0.88f), 0.3f) },
            { "th_rose", new Spec(null, null, C(0.72f, 0.08f, 0.12f), 0.2f) },
            { "th_leaf", new Spec(null, null, C(0.16f, 0.30f, 0.12f), 0.15f) },
            { "th_hay", new Spec("Assets/Ranch/Art/Textures/hay_diff.jpg", null, C(1.0f, 0.95f, 0.85f), 0.05f) },
            { "th_bulb", new Spec(null, null, C(1f, 0.88f, 0.66f), 0.5f, 0f, 1.6f) },
            { "th_leather", new Spec(null, null, C(0.30f, 0.16f, 0.08f), 0.35f) },
            { "th_rope", new Spec(null, null, C(0.62f, 0.52f, 0.36f), 0.05f) },
            { "th_canvas", new Spec(null, null, C(0.52f, 0.46f, 0.35f), 0.05f) },
            { "th_paper", new Spec(null, null, C(0.86f, 0.78f, 0.60f), 0.08f) },
            { "th_mirror", new Spec(null, null, C(0.62f, 0.66f, 0.68f), 0.95f, 0.9f) },
            // The audience: seated Rocketbox townsfolk sharing one atlas of their head and clothes maps (B739).
            { "th_crowd", new Spec(Tex + "theater_crowd_atlas.jpg", null, C(1f, 1f, 1f), 0.12f) },
        };

        static readonly Dictionary<string, Material> Mats = new Dictionary<string, Material>();

        static Material Mat(string key)
        {
            if (Mats.TryGetValue(key, out var cached) && cached != null) return cached;
            if (!Specs.TryGetValue(key, out var s)) { Debug.LogWarning("[Theater] no material spec for '" + key + "'"); return null; }
            Directory.CreateDirectory(Gen + "/Materials");
            string path = $"{Gen}/Materials/Theater_{key}.mat";
            AssetDatabase.DeleteAsset(path);
            var m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "Theater_" + key };
            m.SetColor("_BaseColor", s.tint);
            var t = string.IsNullOrEmpty(s.tex) ? null : AssetDatabase.LoadAssetAtPath<Texture2D>(s.tex);
            if (t != null) m.SetTexture("_BaseMap", t);
            else if (!string.IsNullOrEmpty(s.tex)) Debug.LogWarning("[Theater] texture missing: " + s.tex);
            var n = string.IsNullOrEmpty(s.nor) ? null : AssetDatabase.LoadAssetAtPath<Texture2D>(s.nor);
            if (n != null) { m.SetTexture("_BumpMap", n); m.SetFloat("_BumpScale", key == "th_sand" ? 1.8f : 1f); m.EnableKeyword("_NORMALMAP"); }
            m.SetFloat("_Smoothness", s.smooth);
            m.SetFloat("_Metallic", s.metal);
            if (s.emit > 0f)
            {
                m.EnableKeyword("_EMISSION");
                m.SetColor("_EmissionColor", s.tint * s.emit);
                m.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
            }
            // Under the street there is no sky to reflect: without this, grazing floors and the gilt mirror the
            // outdoor sky probe and turn blue.
            m.SetFloat("_EnvironmentReflections", 0f);
            m.EnableKeyword("_ENVIRONMENTREFLECTIONS_OFF");
            m.enableInstancing = true;
            AssetDatabase.CreateAsset(m, path);
            Mats[key] = m;
            return m;
        }

        static Material Glow()
        {
            if (Mats.TryGetValue("glow", out var g) && g != null) return g;
            Directory.CreateDirectory(Gen + "/Materials");
            string path = $"{Gen}/Materials/Theater_mark_glow.mat";
            AssetDatabase.DeleteAsset(path);
            var m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "Theater_mark_glow" };
            m.SetColor("_BaseColor", new Color(1f, 0.85f, 0.45f));
            m.EnableKeyword("_EMISSION");
            m.SetColor("_EmissionColor", new Color(1f, 0.8f, 0.4f) * 2.2f);
            m.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
            AssetDatabase.CreateAsset(m, path);
            Mats["glow"] = m;
            return m;
        }

        static float StreetY(float x, float z)
        {
            if (Physics.Raycast(new Vector3(x, 400f, z), Vector3.down, out RaycastHit hit, 600f, ~0, QueryTriggerInteraction.Ignore)) return hit.point.y;
            float best = 0f;
            foreach (var t in UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsSortMode.None))
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 p = t.transform.position, s = t.terrainData.size;
                if (x >= p.x && x <= p.x + s.x && z >= p.z && z <= p.z + s.z) best = t.SampleHeight(new Vector3(x, 0f, z)) + p.y;
            }
            return best;
        }

        static Transform Find(Transform root, string name) =>
            root.GetComponentsInChildren<Transform>(true).FirstOrDefault(t => t.name == name || t.name.StartsWith(name + "."));

        public static void AddToScene(Transform world)
        {
            var old = GameObject.Find(RootName);
            if (old != null) UnityEngine.Object.DestroyImmediate(old);
            var src = AssetDatabase.LoadAssetAtPath<GameObject>(Model);
            if (src == null) { Debug.LogWarning("[Theater] hall model missing: " + Model); return; }
            Physics.SyncTransforms();
            float doorZ = TheaterAt.y + DoorAhead;
            float street = StreetY(TheaterAt.x, TheaterAt.y + 30f);      // out in the street, clear of the marquee
            if (street < 5f) street = 34.85f;                                       // paving top when this was written

            var root = new GameObject(RootName);
            root.transform.SetParent(world, true);
            root.transform.position = new Vector3(TheaterAt.x, street - Below, TheaterAt.y);
            var inst = (GameObject)PrefabUtility.InstantiatePrefab(src, root.transform);
            PrefabUtility.UnpackPrefabInstance(inst, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
            inst.transform.localPosition = Vector3.zero;
            inst.transform.localRotation = Quaternion.identity;
            int seats = global::World.EditorTools.WorldTown.AddSeats(inst, "TheaterHall", false);   // B1444: sit in any seat of the house
            Debug.Log($"[Theater] seats you can sit in: {seats}");

            var stage = root.AddComponent<TheaterStage>();
            var walls = new HashSet<string> { "Stage", "StageHouse", "Auditorium", "Balcony", "Backstage" };
            var audience = new List<GameObject>();
            foreach (var r in inst.GetComponentsInChildren<MeshRenderer>(true))
            {
                var shared = r.sharedMaterials;
                for (int i = 0; i < shared.Length; i++)
                {
                    string key = shared[i] ? shared[i].name.Split(' ')[0].Split('.')[0] : "";
                    shared[i] = Mat(key) ?? shared[i];
                }
                r.sharedMaterials = shared;
                string part = r.name.Split('.')[0];
                if (walls.Contains(part))
                {
                    var mf = r.GetComponent<MeshFilter>();
                    if (mf != null && mf.sharedMesh != null) r.gameObject.AddComponent<MeshCollider>().sharedMesh = mf.sharedMesh;
                }
                if (part.StartsWith("Audience_") || part == "Seats")
                {
                    r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                    if (part.StartsWith("Audience_")) audience.Add(r.gameObject);
                }
                if (part == "Curtains") r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                GameObjectUtility.SetStaticEditorFlags(r.gameObject, part == "Hoop" || part.StartsWith("Audience_") ? 0 : StaticEditorFlags.BatchingStatic);
            }
            audience.Sort((a, b) => string.CompareOrdinal(a.name, b.name));
            stage.audience = audience.ToArray();
            // A seat with a seated townsperson in it is taken while their audience group is showing (nothing sits
            // inside another body). The groups are merged meshes, so look for the body over each seat in a grid.
            int taken = 0;
            var bodies = new List<(GameObject who, Dictionary<Vector2Int, Vector2> cells)>();
            foreach (var a in audience)
            {
                var mf = a.GetComponent<MeshFilter>();
                if (mf == null || mf.sharedMesh == null) continue;
                var cells = new Dictionary<Vector2Int, Vector2>();
                var tr = a.transform;
                foreach (var v in mf.sharedMesh.vertices)
                {
                    var w = tr.TransformPoint(v);
                    var key = new Vector2Int(Mathf.FloorToInt(w.x / 0.2f), Mathf.FloorToInt(w.z / 0.2f));
                    cells[key] = cells.TryGetValue(key, out var mm) ? new Vector2(Mathf.Min(mm.x, w.y), Mathf.Max(mm.y, w.y)) : new Vector2(w.y, w.y);
                }
                bodies.Add((a, cells));
            }
            foreach (var spot in inst.GetComponentsInChildren<global::World.SeatSpot>(true))
            {
                var p = spot.transform.position;
                var key = new Vector2Int(Mathf.FloorToInt(p.x / 0.2f), Mathf.FloorToInt(p.z / 0.2f));
                foreach (var (who, cells) in bodies)
                    if (cells.TryGetValue(key, out var mm) && mm.y > p.y + 0.35f && mm.x < p.y + 0.4f)
                    { spot.takenBy = who; taken++; break; }
            }
            Debug.Log($"[Theater] seats taken by the audience: {taken}");

            stage.arrive = Find(inst.transform, "PT_Arrive");
            stage.exit = Find(inst.transform, "PT_Exit");
            stage.manager = Find(inst.transform, "PT_Manager");
            stage.start = Find(inst.transform, "PT_Start");
            stage.marks = Enumerable.Range(0, 5).Select(i => Find(inst.transform, "PT_Mark_" + i)).ToArray();
            stage.stalls = Enumerable.Range(0, 3).Select(i => Find(inst.transform, "PT_Stall_" + i)).ToArray();
            if (stage.arrive == null || stage.exit == null || stage.start == null || stage.marks.Any(m => m == null))
            {
                Debug.LogWarning("[Theater] hall points missing; hall left out");
                UnityEngine.Object.DestroyImmediate(root);
                return;
            }
            // The empties' own rotations depend on the FBX axis conversion, so their facings are set here from
            // positions: start and marks face the house, the arrival faces the stage, stalls and manager the lane.
            Vector3 toHouse = stage.marks[0].position - stage.start.position;
            toHouse.y = 0f;
            Quaternion Face(Vector3 d) { d.y = 0f; return d.sqrMagnitude > 1e-4f ? Quaternion.LookRotation(d.normalized, Vector3.up) : Quaternion.identity; }
            stage.start.rotation = Face(toHouse);
            foreach (var mk in stage.marks) mk.rotation = Face(toHouse);
            stage.arrive.rotation = Face(stage.start.position - stage.arrive.position);
            foreach (var st in stage.stalls)
                if (st != null) st.rotation = Face(new Vector3(stage.arrive.position.x, 0f, st.position.z) - new Vector3(st.position.x, 0f, st.position.z));
            if (stage.manager != null) stage.manager.rotation = Face(new Vector3(stage.arrive.position.x, 0f, stage.manager.position.z) - new Vector3(stage.manager.position.x, 0f, stage.manager.position.z));

            // The trick riding hoop: a jump whose rail runs up and down stage, so it is taken across the stage.
            var hoopMesh = Find(inst.transform, "Hoop");
            if (hoopMesh != null)
            {
                var hoop = new GameObject("Hoop Jump");
                hoop.transform.SetParent(root.transform, true);
                var hp = Find(inst.transform, "PT_Hoop");
                hoop.transform.position = hp != null ? hp.position : hoopMesh.position;
                Vector3 rail = toHouse.normalized;
                hoop.transform.rotation = Quaternion.LookRotation(Vector3.Cross(rail, Vector3.up), Vector3.up);
                hoopMesh.SetParent(hoop.transform, true);
                var col = hoop.AddComponent<BoxCollider>();
                col.center = new Vector3(0f, 0.39f, 0f);
                col.size = new Vector3(3.3f, 0.78f, 0.14f);
                hoop.AddComponent<Ranch.RanchJump>();
                hoop.SetActive(false);
                stage.hoop = hoop;
            }

            // An unseen wall along the front of the playing area: the drop to the pit stays scenery.
            var edge = Find(inst.transform, "PT_Edge");
            if (edge != null)
            {
                var stageEdge = new GameObject("Stage Edge");
                stageEdge.transform.SetParent(root.transform, false);
                stageEdge.transform.position = edge.position + Vector3.up * 2f;
                stageEdge.transform.rotation = Quaternion.LookRotation(toHouse.normalized, Vector3.up);
                var box = stageEdge.AddComponent<BoxCollider>();
                box.size = new Vector3(36f, 4f, 0.4f);
            }

            // Glows over the five marks (lit by GrandTheater while a cue asks for one).
            var glows = new List<GameObject>();
            foreach (var mk in stage.marks)
            {
                var g = GameObject.CreatePrimitive(PrimitiveType.Cylinder);
                g.name = "Mark Glow";
                UnityEngine.Object.DestroyImmediate(g.GetComponent<Collider>());
                g.transform.SetParent(root.transform, false);
                g.transform.position = mk.position + Vector3.up * 0.03f;
                g.transform.localScale = new Vector3(1.1f, 0.006f, 1.1f);
                var gr = g.GetComponent<MeshRenderer>();
                gr.sharedMaterial = Glow();
                gr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                g.SetActive(false);
                glows.Add(g);
            }
            stage.markGlows = glows.ToArray();

            // Lights: the follow spot from the balcony rail, a warm wash over the stage, the chandelier, the stable.
            var lights = new List<Light>();
            Light Add(string name, LightType type, Vector3 at, float range, float intensity, Color color, float angle = 30f)
            {
                var go = new GameObject(name);
                go.transform.SetParent(root.transform, false);
                go.transform.position = at;
                var l = go.AddComponent<Light>();
                l.type = type;
                l.range = range;
                l.intensity = intensity;
                l.color = color;
                l.shadows = LightShadows.None;
                l.renderMode = LightRenderMode.ForcePixel;
                if (type == LightType.Spot) { l.spotAngle = angle; l.innerSpotAngle = angle * 0.6f; }
                lights.Add(l);
                return l;
            }
            var spotAt = Find(inst.transform, "PT_Spot");
            stage.spot = Add("Follow Spot", LightType.Spot, spotAt != null ? spotAt.position : stage.marks[0].position + toHouse.normalized * 33f + Vector3.up * 8f,
                70f, 420f, new Color(1f, 0.95f, 0.86f), 18f);
            stage.spot.transform.LookAt(stage.marks[0].position + Vector3.up * 1.2f);
            stage.stageLights = new[]
            {
                // The project draws only two extra lights on any one object (m_AdditionalLightsPerObjectLimit), and
                // each part of the hall is one object: so one strong wash over the stage and one front-of-house
                // light on the curtain and proscenium, not many small ones.
                Add("Stage Wash", LightType.Point, stage.marks[0].position - toHouse.normalized * 2f + Vector3.up * 7f, 28f, 120f, new Color(1f, 0.86f, 0.70f)),
                // A spot, not a point: a point light this close under the ceiling burned the plaster above the
                // proscenium to white. Aimed down at the stage, its cone still takes in the curtain and the arch.
                Add("Front Of House", LightType.Spot, stage.marks[0].position + toHouse.normalized * 12.5f + Vector3.up * 9.5f, 34f, 170f, new Color(1f, 0.88f, 0.74f), 72f),
            };
            stage.stageLights[1].transform.LookAt(stage.marks[0].position + Vector3.up * 2.5f);
            var chand = Find(inst.transform, "PT_Chandelier");
            stage.houseLights = new[]
            {
                Add("Chandelier", LightType.Point, chand != null ? chand.position : stage.marks[0].position + toHouse.normalized * 21f + Vector3.up * 12f, 40f, 70f, new Color(1f, 0.82f, 0.6f)),
            };
            // Hung over the middle of the stable, not 3 m from the back wall by the stage door: there it burned the
            // wall and its show bills to white, seen from the stage through the barn door in the backcloth.
            Add("Stable Lamp", LightType.Point, stage.arrive.position + toHouse.normalized * 3.5f + Vector3.up * 5.5f, 22f, 50f, new Color(1f, 0.86f, 0.68f));
            Add("Stable Lamp 2", LightType.Point, stage.arrive.position + Vector3.up * 5f + toHouse.normalized * 8f, 20f, 45f, new Color(1f, 0.86f, 0.68f));
            stage.lights = lights.ToArray();

            // The stage manager behind the desk.
            stage.managerPerson = Person(root.transform, "Background_Male_Adult_05", "Marlowe", stage.manager != null ? stage.manager.position : stage.arrive.position,
                stage.manager != null ? stage.manager.eulerAngles.y : 0f);

            // Ways in and out. In: the theater's glass doors on the street. Out: the stage door, to the street.
            Vector3 outside = new Vector3(TheaterAt.x, street + 0.1f, doorZ + 4.5f);
            stage.street = outside;
            stage.streetYaw = 0f;
            float arriveYaw = Quaternion.LookRotation(toHouse.normalized).eulerAngles.y;
            // With the landmarks thread's walk-in foyer (B760), the way in is its "To the house" doors on the
            // foyer's back wall; without it, the glass front doors. A ray through the middle front door finds which.
            Vector3 inAt = new Vector3(TheaterAt.x, street + 1.5f, doorZ + 0.7f);
            Vector3 inSize = new Vector3(20f, 3f, 1.4f);
            Physics.SyncTransforms();
            if (Physics.Raycast(new Vector3(TheaterAt.x, street + 1.5f, doorZ + 3f), Vector3.back, out RaycastHit wall, 25f)
                && wall.point.z < doorZ - 6f)
            {
                inAt = new Vector3(TheaterAt.x, street + 1.5f, wall.point.z + 1f);
                inSize = new Vector3(4.4f, 3f, 3f);
                Debug.Log("[Theater] foyer found, house doors at z " + wall.point.z.ToString("0.00"));
            }
            Portal(root.transform, "Theater Doors", inAt, inSize, stage.arrive.position + Vector3.up * 0.1f, arriveYaw);
            Portal(root.transform, "Stage Door", stage.exit.position + Vector3.up * 1.5f, new Vector3(3f, 3f, 1.2f), outside, 0f);

            // The hall's box, for "inside", and its renderers for switching it off from afar.
            var b = new Bounds(root.transform.position, Vector3.zero);
            var rends = root.GetComponentsInChildren<Renderer>(true);
            foreach (var r in rends) b.Encapsulate(r.bounds);
            stage.boxCenter = b.center;
            stage.boxSize = b.size + Vector3.one * 2f;
            stage.renderers = rends;
            Debug.Log($"[Theater] hall at {root.transform.position}, street {street:0.00}, box {b.size}, {rends.Length} renderers, {audience.Count} audience parts");
        }

        static void Portal(Transform parent, string name, Vector3 at, Vector3 size, Vector3 target, float yaw)
        {
            var go = new GameObject(name);
            go.transform.SetParent(parent, false);
            go.transform.position = at;
            var trig = go.AddComponent<BoxCollider>();
            trig.isTrigger = true;
            trig.size = size;
            var p = go.AddComponent<World.WorldPortal>();
            p.target = target;
            p.targetYaw = yaw;
        }

        static GameObject Person(Transform parent, string prefabName, string name, Vector3 at, float yaw)
        {
            try { People.EditorTools.PeopleBuilder.EnsureBuilt(); } catch (Exception e) { Debug.LogWarning("[Theater] people not built: " + e.Message); }
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>(PeoplePrefabs + prefabName + ".prefab");
            if (prefab == null) { Debug.LogWarning("[Theater] person prefab missing: " + prefabName); return null; }
            var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, parent);
            go.name = "StageManager_" + name;
            go.transform.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            var cap = go.AddComponent<CapsuleCollider>();
            cap.center = new Vector3(0f, 0.88f, 0f);
            cap.height = 1.76f;
            cap.radius = 0.26f;
            var info = go.GetComponent<People.PersonInfo>();
            if (info == null) info = go.AddComponent<People.PersonInfo>();
            info.displayName = name;
            info.role = "stage manager";
            info.place = "Grand Theater";
            // He keeps the theater's hours, not a townsperson's: no wandering off at 7 PM before the evening show.
            var w = go.GetComponent<People.PersonWander>();
            if (w != null) UnityEngine.Object.DestroyImmediate(w);
            return go;
        }

        // ------------------------------------------------------------------ CI stills

        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var root = GameObject.Find(RootName);
            if (cam == null || root == null) return;
            var stage = root.GetComponent<TheaterStage>();
            if (stage == null) return;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            var keepFov = cam.fieldOfView;
            // As in the game (GrandTheater.LateUpdate): under the street, the hall's own soft fill instead of the sky, and no sun.
            Color sky = RenderSettings.ambientSkyColor, eq = RenderSettings.ambientEquatorColor, gr = RenderSettings.ambientGroundColor;
            float refl = RenderSettings.reflectionIntensity;
            var sun = RenderSettings.sun;
            float sunWas = sun != null ? sun.intensity : 0f;
            try
            {
                TheaterStage.LightInside();
                if (sun != null) sun.intensity = 0f;
                foreach (var a in stage.audience) if (a != null) a.SetActive(true);
                var pit = stage.marks[0].position + (stage.marks[0].position - stage.start.position).normalized * 13f + Vector3.down * 1.2f;
                foreach (var r in UnityEngine.Object.FindObjectsByType<Renderer>(FindObjectsSortMode.None))
                    if (r.enabled && !r.transform.IsChildOf(root.transform) && r.bounds.Contains(pit))
                        Debug.Log("[Theater] drawn in the pit: " + r.name + " (" + r.GetType().Name + ")");
                Vector3 center = stage.marks[0].position, start = stage.start.position;
                Vector3 house = (center - start); house.y = 0f; house.Normalize();
                Vector3 side = Vector3.Cross(Vector3.up, house);
                var views = new (string, Vector3, Vector3)[]
                {
                    ("house", center + house * 24f + Vector3.up * 3.5f, center + Vector3.up * 2.5f - house * 2f),
                    ("stage", center - house * 4f + side * 9f + Vector3.up * 1.8f, center + house * 18f + Vector3.up * 3f),
                    ("balcony", center + house * 34f + Vector3.up * 9.5f, center + Vector3.up * 1.5f),
                    // The audience as the performer sees it from the apron, and the front rows up close (B739).
                    ("audience", center + house * 10f + side * 3f + Vector3.up * 2.2f, center + house * 22f + Vector3.up * 1.6f),
                    ("audience-close", center + house * 14.5f + side * 2f + Vector3.up * 0.6f, center + house * 19f - side * 1.5f + Vector3.up * 0.5f),
                    ("backstage", stage.arrive.position + Vector3.up * 1.7f + house * 1f, stage.stalls.Length > 1 && stage.stalls[1] != null ? stage.stalls[1].position + Vector3.up * 1f : stage.arrive.position - house * 4f),
                    ("backstage-stall", stage.stalls.Length > 1 && stage.stalls[1] != null ? stage.stalls[1].position + Vector3.ProjectOnPlane(stage.arrive.position - stage.stalls[1].position, Vector3.up).normalized * 4.5f + Vector3.up * 2f : stage.arrive.position + Vector3.up * 2f,
                        stage.stalls.Length > 1 && stage.stalls[1] != null ? stage.stalls[1].position + Vector3.up * 0.3f : stage.arrive.position - house * 4f),
                };
                cam.fieldOfView = 60f;
                foreach (var v in views)
                {
                    cam.transform.position = v.Item2;
                    cam.transform.LookAt(v.Item3);
                    render(cam, Path.Combine(dir, $"theater-{v.Item1}.png"));
                }
                RenderSettings.ambientSkyColor = sky;
                RenderSettings.ambientEquatorColor = eq;
                RenderSettings.ambientGroundColor = gr;
                RenderSettings.reflectionIntensity = refl;
                if (sun != null) sun.intensity = sunWas;
                cam.transform.position = stage.street + Vector3.up * 2f + Vector3.forward * 12f;
                cam.transform.LookAt(stage.street + Vector3.up * 3f - Vector3.forward * 6f);
                render(cam, Path.Combine(dir, "theater-doors.png"));
                TheaterStage.LightInside();
                if (sun != null) sun.intensity = 0f;
                if (stage.hoop != null)
                {
                    stage.hoop.SetActive(true);
                    cam.transform.position = stage.hoop.transform.position + house * 7f + side * 3f + Vector3.up * 1.6f;
                    cam.transform.LookAt(stage.hoop.transform.position + Vector3.up * 1.2f);
                    render(cam, Path.Combine(dir, "theater-hoop.png"));
                    stage.hoop.SetActive(false);
                }
                // The act props (dressage letters and boards, liberty pedestals, trick pennants), one still each.
                foreach (var act in new[] { GrandTheater.Act.Dressage, GrandTheater.Act.Liberty, GrandTheater.Act.Trick })
                {
                    try
                    {
                        TheaterProps.Show(stage, act);
                        cam.transform.position = center + house * 13f + side * 4f + Vector3.up * 5f;
                        cam.transform.LookAt(center - house * 2f + Vector3.up * 0.5f);
                        render(cam, Path.Combine(dir, "theater-props-" + act.ToString().ToLowerInvariant() + ".png"));
                    }
                    catch (Exception e) { Debug.LogWarning("[Theater] props still: " + e.Message); }
                    finally { TheaterProps.Hide(); }
                }
                // The playbill beside Marlowe.
                try
                {
                    TheaterPlaybill.Ensure(stage);
                    var bill = stage.GetComponentInChildren<TheaterPlaybill>(true);
                    if (bill != null)
                    {
                        var t = bill.transform;
                        cam.transform.position = t.position + t.forward * 2.4f + t.right * 0.6f + Vector3.up * 1.6f;
                        cam.transform.LookAt(t.position + Vector3.up * 1.5f);
                        render(cam, Path.Combine(dir, "theater-playbill.png"));
                        Debug.Log($"[Theater] playbill at {t.position} facing {t.forward}");
                    }
                }
                catch (Exception e) { Debug.LogWarning("[Theater] playbill still: " + e.Message); }
                Costumed(cam, center, house, side, dir, render);
            }
            finally
            {
                RenderSettings.ambientSkyColor = sky;
                RenderSettings.ambientEquatorColor = eq;
                RenderSettings.ambientGroundColor = gr;
                RenderSettings.reflectionIntensity = refl;
                if (sun != null) sun.intensity = sunWas;
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
                cam.fieldOfView = keepFov;
            }
        }

        // A real game horse (a copy of a dealer's template, made the way FoalShots makes its mare) on the first mark,
        // facing the house, in the show costume: theater-costume.png is a close three-quarter front view from the
        // house side at eye height, theater-costume-top.png looks down from above and behind at the blanket.
        static void Costumed(Camera cam, Vector3 mark, Vector3 house, Vector3 side, string dir, Action<Camera, string> render)
        {
            var src = Backlog.HorseDealer.Template("Quarter Horse") ?? Backlog.HorseDealer.Template("Morgan");
            if (src == null) { Debug.Log("[Theater] costume stills skipped: no horse template"); return; }
            GameObject go = null;
            Ranch.RanchHorse horse = null;
            float fov = cam.fieldOfView;
            try
            {
                go = Backlog.EditorTools.FoalShots.Copy(src, mark, Quaternion.LookRotation(house, Vector3.up), 1f);
                go.name = "TheaterCostumeShotHorse";
                horse = go.GetComponent<Ranch.RanchHorse>();
                if (horse == null) { Debug.LogWarning("[Theater] costume stills: copy has no RanchHorse"); return; }
                TheaterCostume.Dress(horse);
                foreach (var r in horse.GetComponentsInChildren<MeshRenderer>(true))
                    if (r.name.StartsWith("TheaterCostume_"))
                        Debug.Log($"[Theater] costume part {r.name} on {r.transform.parent.name} at {r.bounds.center} size {r.bounds.size} (horse at {horse.transform.position})");
                cam.fieldOfView = 45f;
                cam.transform.position = mark + house * 3.1f + side * 2.0f + Vector3.up * 1.6f;
                cam.transform.LookAt(mark + Vector3.up * 1.2f + house * 0.3f);
                render(cam, Path.Combine(dir, "theater-costume.png"));
                cam.transform.position = mark - house * 2.6f + side * 1.1f + Vector3.up * 3.6f;
                cam.transform.LookAt(mark + Vector3.up * 1.3f - house * 0.2f);
                render(cam, Path.Combine(dir, "theater-costume-top.png"));
                RiderCostumed(cam, horse, mark, house, side, dir, render);
            }
            catch (Exception e) { Debug.LogWarning("[Theater] costume stills failed: " + e); }
            finally
            {
                if (horse != null) TheaterCostume.Undress(horse);
                if (go != null) UnityEngine.Object.DestroyImmediate(go);
                cam.fieldOfView = fov;
            }
        }
            // The player's rider figure (a copy of the girl's prefab, made the way RiderShots makes its clothes stills) in
        // the theater show coat and top hat (TheaterRiderCostume, as at the start of an act): theater-rider.png has her
        // standing on the stage beside the costumed horse, theater-rider-mounted.png has her in the saddle. Both are
        // close three-quarter front views at eye height with the coat and hat filling about half the frame.
        static void RiderCostumed(Camera cam, Ranch.RanchHorse horse, Vector3 mark, Vector3 house, Vector3 side, string dir, Action<Camera, string> render)
        {
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>("Assets/People/Prefabs/Rider_F.prefab");
            if (prefab == null) { Debug.LogWarning("[Theater] rider stills skipped: no Rider_F prefab"); return; }
            GameObject go = null;
            float fov = cam.fieldOfView;
            try
            {
                go = UnityEngine.Object.Instantiate(prefab);
                go.name = "TheaterCostumeShotRider";
                Vector3 spot = mark + side * 1.3f + house * 0.7f;
                go.transform.SetPositionAndRotation(spot, Quaternion.LookRotation(house, Vector3.up));
                var app = go.GetComponent<People.RiderAppearance>();
                if (app == null) { Debug.LogWarning("[Theater] rider stills: the figure has no RiderAppearance"); return; }
                app.Set("hair", "bun");
                app.Set("pants", "whiteBreeches");
                app.Set("shoes", "blackTallBoots");
                Rider.TallBoots.Fit(go);
                foreach (var smr in go.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                var animator = go.GetComponent<Animator>();
                if (animator != null) { animator.Rebind(); animator.Update(0f); }
                TheaterRiderCostume.Dress(go);
                LogRiderParts(go);
                cam.fieldOfView = 40f;
                Vector3 view = (house * 0.82f + side * 0.57f).normalized;
                Vector3 aim = RiderAim(go, spot + Vector3.up * 1.45f);
                cam.transform.position = new Vector3(aim.x, spot.y + 1.6f, aim.z) + view * 2.8f;
                cam.transform.LookAt(aim);
                render(cam, Path.Combine(dir, "theater-rider.png"));

                // In the saddle, as in the act.
                if (horse == null || horse.seat == null) { Debug.Log("[Theater] mounted rider still skipped: the horse has no seat"); return; }
                var rr = go.GetComponent<Ranch.RanchRider>();
                if (rr == null) rr = go.AddComponent<Ranch.RanchRider>();
                rr.Sit(horse);
                try
                {
                    if (animator != null) { animator.Rebind(); animator.SetBool("Riding", true); animator.Update(0f); animator.Update(0.4f); animator.Update(0.4f); }
                    if (!rr.PoseStirrupsNow()) Debug.Log("[Theater] mounted rider still: no stirrups on the costumed horse");
                }
                catch (Exception e) { Debug.LogWarning("[Theater] mounted rider pose failed: " + e.Message); }
                LogRiderParts(go);
                aim = RiderAim(go, horse.seat.position + Vector3.up * 0.6f);
                cam.transform.position = aim + view * 2.9f - Vector3.up * 0.1f;
                cam.transform.LookAt(aim);
                render(cam, Path.Combine(dir, "theater-rider-mounted.png"));
            }
            catch (Exception e) { Debug.LogWarning("[Theater] rider stills failed: " + e); }
            finally
            {
                try { TheaterRiderCostume.Undress(); }
                catch (Exception e) { Debug.LogWarning("[Theater] rider undress failed: " + e.Message); }
                if (go != null) UnityEngine.Object.DestroyImmediate(go);
                cam.fieldOfView = fov;
            }
        }

        /// <summary>Halfway between the coat's middle and the top hat's crown, or the fallback if either is missing.</summary>
        static Vector3 RiderAim(GameObject rider, Vector3 fallback)
        {
            Bounds? coat = null, hat = null;
            foreach (var r in rider.GetComponentsInChildren<Renderer>(false))
            {
                if (r.name == "TheaterTopHat") hat = r.bounds;
                else if (r.sharedMaterial != null && r.sharedMaterial.name == "Theater show coat")
                { var b = coat ?? r.bounds; b.Encapsulate(r.bounds); coat = b; }
            }
            if (coat == null || hat == null) return fallback;
            Vector3 c = coat.Value.center;
            return new Vector3(c.x, (coat.Value.min.y + hat.Value.max.y) * 0.5f, c.z);
        }

        static void LogRiderParts(GameObject rider)
        {
            foreach (var r in rider.GetComponentsInChildren<Renderer>(true))
            {
                bool hat = r.name == "TheaterTopHat";
                bool coat = r.sharedMaterial != null && r.sharedMaterial.name == "Theater show coat";
                if (!hat && !coat) continue;
                var smr = r as SkinnedMeshRenderer;
                string bone = smr != null && smr.rootBone != null ? smr.rootBone.name : (r.transform.parent != null ? r.transform.parent.name : "-");
                Debug.Log($"[Theater] rider costume part {r.name} on {bone} at {r.bounds.center} size {r.bounds.size} active {r.gameObject.activeInHierarchy} (rider at {rider.transform.position})");
            }
        }
    }
}
