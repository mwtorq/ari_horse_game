using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace CityLife.EditorTools
{
    /// <summary>The city's delivery trucks (B2528, Tools/city/build_box_truck.py): the heavy-duty pickup's cab with a 14-foot box behind it, in
    /// three firms' colors. Two drive in the traffic (CityLifeBuild.BuildCars); others stand at the curb with their hazard lights
    /// blinking and a hand truck of cartons behind them, and by day two people talk there (CityCrew). Each takes the room of two
    /// parked cars.</summary>
    static class CityTruckBuild
    {
        const string Art = "Assets/CityLife/Art/Box_Truck";
        const int Pool = 2;
        const float Shown = 140f;
        /// <summary>Numbers from the builder: the rear axle, the nose and the tail, and how far in the double rear wheels go under the box.</summary>
        const float Axle = -2.45f, Nose = 2.72f, Tail = -4.78f, WheelsIn = 0.13f;
        /// <summary>From the middle of the truck's own space to the middle of the whole truck.</summary>
        internal const float Middle = (Nose + Tail) * 0.5f, HalfLong = (Nose - Tail) * 0.5f, HalfWide = 1.2f;
        static Material boxLook;

        static MeshFilter Find(string name)
        {
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(Art + ".fbx");
            return model != null ? model.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.name == name) : null;
        }

        static Material BoxLook()
        {
            if (boxLook != null) return boxLook;
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(Art + "_col.jpg");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            if (picture == null || lit == null) return null;
            boxLook = new Material(lit) { name = "Delivery_Box" };
            boxLook.SetTexture("_BaseMap", picture);
            boxLook.SetFloat("_Smoothness", 0.35f);
            return boxLook;
        }

        /// <summary>Turns a heavy-duty pickup (VehTruckHD_white, unpacked and standing unturned) into a delivery truck: another cab, another
        /// glass, the box, and the rear wheels farther back.</summary>
        internal static bool Convert(Transform car, int firm)
        {
            MeshFilter cab = Find("Truck_Cab"), glass = Find("Truck_Glass"), box = Find("Truck_Box_" + firm);
            var own = car.GetComponentsInChildren<MeshFilter>(true);
            MeshFilter oldBody = own.FirstOrDefault(f => f.name == "TruckBody"), oldGlass = own.FirstOrDefault(f => f.name == "TruckGlass");
            if (cab == null || glass == null || box == null || oldBody == null || oldGlass == null || BoxLook() == null)
            { Debug.LogWarning("[CityLife] delivery trucks FAIL: Box_Truck files or the pickup's parts are missing"); return false; }
            // The cab's parts say which material they want in their second map: an importer may order them its own way.
            var own5 = oldBody.GetComponent<MeshRenderer>().sharedMaterials;
            var kinds = new[] { "_Body", "_Optics", "_Black", "_Amber", "_Mirror" };
            var mesh = cab.sharedMesh; var tell = mesh.uv2;
            var paint = new Material[mesh.subMeshCount];
            for (int i = 0; i < paint.Length && tell.Length == mesh.vertexCount; i++)
            {
                int kind = Mathf.Clamp(Mathf.FloorToInt(tell[mesh.GetTriangles(i)[0]].x * 8f), 0, kinds.Length - 1);
                paint[i] = own5.FirstOrDefault(m => m != null && m.name.Contains(kinds[kind]));
            }
            if (paint.Length != kinds.Length || paint.Any(m => m == null)) { Debug.LogWarning($"[CityLife] delivery trucks FAIL: {paint.Count(m => m != null)} of the cab's {paint.Length} parts found their paint"); return false; }
            void Put(MeshFilter part, string name, params Material[] looks)
            {
                var go = Object.Instantiate(part.gameObject, car);                     // keeps the model file's own turn
                go.name = name;
                go.transform.localPosition = Vector3.zero;
                var mr = go.GetComponent<MeshRenderer>();
                mr.sharedMaterials = looks;
                mr.shadowCastingMode = name == "TruckGlass" ? UnityEngine.Rendering.ShadowCastingMode.Off : UnityEngine.Rendering.ShadowCastingMode.On;
            }
            var window = oldGlass.GetComponent<MeshRenderer>().sharedMaterial;
            Object.DestroyImmediate(oldBody.gameObject);
            Object.DestroyImmediate(oldGlass.gameObject);
            Put(cab, "TruckBody", paint);
            Put(glass, "TruckGlass", window);
            Put(box, "Truck_Box", BoxLook());
            foreach (var w in car.GetComponentsInChildren<Transform>(true).Where(t => t.name.StartsWith("Wheel_R")).ToArray())
            {
                var r = w.GetComponentInChildren<Renderer>(true);
                if (r == null) continue;
                Vector3 hub = car.InverseTransformPoint(r.bounds.center);
                w.position += car.TransformVector(new Vector3(-Mathf.Sign(hub.x) * WheelsIn, 0f, Axle - hub.z));
            }
            return true;
        }

        /// <summary>Takes pairs of parking places next to each other out of the lists and lets a delivery truck stand there, at least 150 m apart.</summary>
        internal static string Make(CityLife cl, Transform root, List<Vector3> spots, List<float> yaws)
        {
            var goods = Find("Truck_Load");
            if (goods == null || BoxLook() == null) { Debug.LogWarning("[CityLife] delivery trucks FAIL: Box_Truck files missing"); return "none"; }
            var rnd = new System.Random(2528);
            var at = new List<Vector3>(); var turn = new List<float>();
            for (int i = 0; i + 1 < spots.Count; i++)
            {
                Vector3 way = Quaternion.Euler(0f, yaws[i], 0f) * Vector3.forward, gap = CityLife.Flat(spots[i + 1] - spots[i]);
                float along = Vector3.Dot(gap, way);
                if (Mathf.Abs(Mathf.DeltaAngle(yaws[i], yaws[i + 1])) > 1f || along < 5.9f || along > 7.4f || (gap - way * along).sqrMagnitude > 0.01f) continue;
                if (rnd.NextDouble() > 0.35) continue;
                Vector3 mid = (spots[i] + spots[i + 1]) * 0.5f;
                if (at.Any(o => CityLife.Flat(o - mid).sqrMagnitude < 150f * 150f)) continue;
                at.Add(mid); turn.Add(yaws[i]);
                spots.RemoveRange(i, 2); yaws.RemoveRange(i, 2);
                i--;
            }
            if (at.Count == 0) { Debug.LogWarning("[CityLife] delivery trucks FAIL: no two parking places in a row"); return "none"; }

            var prefab = CityLifeBuild.VehicleModel("VehTruckHD_white");
            if (prefab == null) { Debug.LogWarning("[CityLife] delivery trucks FAIL: no heavy-duty pickup"); return "none"; }
            var holder = new GameObject("Delivery trucks").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            People.EditorTools.PeopleBuilder.EnsureBuilt();
            const float Ahead = 2.66f;                                                  // the truck stands toward the front of its room: the cartons are behind it
            float view = 2f * Mathf.Tan(30f * Mathf.Deg2Rad), size = 1f;
            var pool = new List<GameObject>();
            int people = 0, blink = 0;
            for (int k = 0; k < Pool; k++)
            {
                var site = new GameObject("DeliveryTruck_" + (k + 1)) { layer = 2 };
                site.transform.SetParent(holder, false);
                var truck = (GameObject)PrefabUtility.InstantiatePrefab(prefab, site.transform);
                PrefabUtility.UnpackPrefabInstance(truck, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                truck.name = "Truck";
                truck.transform.localPosition = Vector3.zero;
                truck.transform.localRotation = Quaternion.identity;
                foreach (var c in truck.GetComponentsInChildren<Collider>(true)) Object.DestroyImmediate(c);
                if (!Convert(truck.transform, 1 + k)) { Object.DestroyImmediate(holder.gameObject); return "none"; }
                CityLifeBuild.CleanWheels(truck.transform);
                CityLifeBuild.Plates(truck.transform, truck.GetComponentsInChildren<Renderer>(true), k + 1);
                CityLifeBuild.UnderBody(truck.transform, new Vector3(0f, 0.04f, Middle), new Vector2(2.1f, HalfLong * 2f - 0.3f));
                var things = new List<GameObject>();
                foreach (int side in new[] { -1, 1 })                                   // both sides at one beat: the hazard lights
                {
                    var lamp = CityLifeBuild.TurnLamps(truck.transform, side, 0.2f + k * 0.45f);
                    if (lamp != null) { lamp.SetActive(true); blink++; things.Add(lamp); }
                }
                truck.transform.localPosition = new Vector3(0f, 0f, Ahead);

                var unloading = new GameObject("Unloading");
                unloading.transform.SetParent(site.transform, false);
                things.Insert(0, unloading);
                var load = Object.Instantiate(goods.gameObject, unloading.transform);
                load.name = "Cartons";
                load.transform.localPosition = new Vector3(0.05f, 0f, -3.15f);
                load.GetComponent<MeshRenderer>().sharedMaterial = BoxLook();

                var seen = site.GetComponentsInChildren<Renderer>(true);
                var lods = site.AddComponent<LODGroup>();
                lods.fadeMode = LODFadeMode.None;
                lods.SetLODs(new[] { new LOD(0.01f, seen) });
                lods.RecalculateBounds();
                lods.SetLODs(new[] { new LOD(Mathf.Min(0.9f, lods.size / (Shown * view)), seen) });
                size = lods.size;
                void Solid(Vector3 c, Vector3 s) { var b = site.AddComponent<BoxCollider>(); b.center = c; b.size = s; }
                Solid(new Vector3(0f, 2.05f, Ahead - 2.39f), new Vector3(2.4f, 2.14f, 4.3f));          // the box, the cab, and what is under the box
                Solid(new Vector3(0f, 1.08f, Ahead + 1.33f), new Vector3(1.94f, 1.72f, 2.78f));
                Solid(new Vector3(0f, 0.6f, Ahead - 2.39f), new Vector3(2.2f, 0.8f, 4.5f));
                var stack = unloading.AddComponent<BoxCollider>(); stack.center = new Vector3(0.05f, 0.5f, -3.25f); stack.size = new Vector3(1.3f, 1.0f, 0.95f);

                var crew = site.AddComponent<CityCrew>();
                crew.things = things.ToArray();
                Animator Person(string who, Vector3 spot, float yaw)
                {
                    var body = AssetDatabase.LoadAssetAtPath<GameObject>($"{People.EditorTools.PeopleBuilder.PrefabDir}/Background_{who}.prefab");
                    if (body == null) { Debug.LogWarning("[CityLife] delivery trucks FAIL: no body " + who); return null; }
                    var p = (GameObject)PrefabUtility.InstantiatePrefab(body, site.transform);
                    PrefabUtility.UnpackPrefabInstance(p, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                    p.name = "Delivery_" + who;
                    p.transform.localPosition = spot;
                    p.transform.localRotation = Quaternion.Euler(0f, yaw, 0f);
                    foreach (var mb in p.GetComponents<MonoBehaviour>())
                    {
                        string n = mb != null ? mb.GetType().FullName : "";
                        if (n == "People.PersonWander" || n == "People.PersonInfo" || n == "People.MerWander") Object.DestroyImmediate(mb);
                    }
                    foreach (var c in p.GetComponentsInChildren<Collider>(true)) Object.DestroyImmediate(c);
                    var solid = p.AddComponent<CapsuleCollider>();
                    solid.center = new Vector3(0f, 0.9f, 0f); solid.height = 1.8f; solid.radius = 0.25f;
                    var an = p.GetComponent<Animator>();
                    an.applyRootMotion = false;
                    an.cullingMode = AnimatorCullingMode.AlwaysAnimate;                // CityCrew stops it from 55 m off
                    p.SetActive(false);
                    people++;
                    return an;
                }
                crew.digger = Person(k == 0 ? "Wood_Male_01" : "Male_Adult_08", new Vector3(-0.32f, 0f, -4.25f), 75f);
                crew.other = Person(k == 0 ? "Female_Adult_07" : "Male_Adult_02", new Vector3(0.62f, 0f, -4.35f), 300f);
                foreach (var t in site.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = 2;
                site.SetActive(false);
                pool.Add(site);
            }
            if (blink < pool.Count * 2) Debug.LogWarning("[CityLife] delivery trucks FAIL: no hazard lights");
            if (people < pool.Count * 2) Debug.LogWarning("[CityLife] delivery trucks FAIL: nobody unloads");
            var mover = holder.gameObject.AddComponent<CityParking>();
            mover.life = cl;
            mover.spots = at.ToArray(); mover.yaws = turn.ToArray();
            mover.cars = pool.ToArray();
            mover.halves = Enumerable.Repeat(new Vector3(1.03f, 0.7f, 5.6f), pool.Count).ToArray();
            mover.radius = 5.6f;
            mover.lodSize = size; mover.lodEnd = size / (Shown * view);
            return $"{at.Count} places at the curb, a pool of {pool.Count} with {people} people";
        }
    }
}
