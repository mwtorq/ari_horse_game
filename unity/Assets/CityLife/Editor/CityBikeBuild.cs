using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace CityLife.EditorTools
{
    /// <summary>The people who ride bicycles along the city's streets (B2392): the same bicycle as in the racks, with wheels and
    /// crank that turn (Tools/city/build_ride_bike.py), and a rider whom <see cref="CityCyclist"/> keeps on it.</summary>
    static class CityBikeBuild
    {
        // Bodies in trousers and flat shoes, each with an outfit and a color of bicycle.
        static readonly (string body, int outfit, int color)[] Riders = { ("Male_Adult_17", 1, 0), ("Female_Adult_17", 0, 1), ("Male_Adult_09", 2, 3) };

        internal static CityCar[] Make(Transform root, Material[] colors)
        {
            const string art = "Assets/CityLife/Art/Ride_Bike";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.jpg");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            if (model == null || picture == null || lit == null || colors == null || colors.Length == 0) { Debug.LogWarning("[CityLife] bicycles FAIL: Ride_Bike files or the racks' colors are missing"); return new CityCar[0]; }
            var look = new Material(lit) { name = "Ride_Bike" };
            look.SetTexture("_BaseMap", picture);
            look.SetFloat("_Smoothness", 0.28f);
            var made = new Dictionary<string, (Mesh mesh, bool[] enamel)>();
            // Each part's own points, whatever turn the importer gives its object: wheels and crank turn about their own axle.
            MeshRenderer Part(string name, Transform under, Vector3 at, Material color, bool shadow)
            {
                if (!made.TryGetValue(name, out var m))
                {
                    var f = model.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(x => x.name == "Ride_" + name);
                    if (f == null || f.sharedMesh == null) { Debug.LogWarning("[CityLife] bicycles FAIL: no Ride_" + name); return null; }
                    int subs = f.sharedMesh.subMeshCount;
                    var mesh = new Mesh { name = "City_Ride_" + name };
                    mesh.CombineMeshes(Enumerable.Range(0, subs).Select(i => new CombineInstance { mesh = f.sharedMesh, subMeshIndex = i, transform = f.transform.localToWorldMatrix }).ToArray(), false, true);
                    made[name] = m = (mesh, Enumerable.Range(0, subs).Select(i => i == 1).ToArray());      // the second part is the painted tubes
                }
                var go = new GameObject(name) { layer = 2 };
                go.transform.SetParent(under, false);
                go.transform.localPosition = at;
                go.AddComponent<MeshFilter>().sharedMesh = m.mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterials = m.enamel.Select(e => e ? color : look).ToArray();
                mr.shadowCastingMode = shadow ? UnityEngine.Rendering.ShadowCastingMode.On : UnityEngine.Rendering.ShadowCastingMode.Off;
                return mr;
            }
            People.EditorTools.PeopleBuilder.EnsureBuilt();
            var list = new List<CityCar>();
            Mesh shade = null;
            for (int k = 0; k < Riders.Length; k++)
            {
                var (who, outfit, color) = Riders[k];
                var person = AssetDatabase.LoadAssetAtPath<GameObject>($"{People.EditorTools.PeopleBuilder.PrefabDir}/Background_{who}.prefab");
                if (person == null) { Debug.LogWarning("[CityLife] bicycles FAIL: no body " + who); continue; }
                var go = new GameObject("CityBike_" + (k + 1)) { layer = 2 };
                go.transform.SetParent(root, false);
                go.transform.localPosition = new Vector3(k * 3f, 0f, 24f);
                var lean = new GameObject("Lean") { layer = 2 }.transform;
                lean.SetParent(go.transform, false);
                var paint = colors[color % colors.Length];
                var frame = Part("Frame", lean, Vector3.zero, paint, true);
                var back = Part("Wheel", lean, new Vector3(0f, CityCyclist.Radius, CityCyclist.RearAxle), paint, true);
                var ahead = Part("Wheel", lean, new Vector3(0f, CityCyclist.Radius, CityCyclist.FrontAxle), paint, true);
                var crank = Part("Crank", lean, new Vector3(0f, CityCyclist.CrankY, CityCyclist.CrankZ), paint, true);
                var far = Part("Far", lean, Vector3.zero, paint, false);
                if (frame == null || back == null || ahead == null || crank == null || far == null) { Object.DestroyImmediate(go); continue; }
                var steps = lean.gameObject.AddComponent<LODGroup>();
                steps.fadeMode = LODFadeMode.None;
                steps.SetLODs(new[] { new LOD(0.07f, new Renderer[] { frame, back, ahead, crank }), new LOD(0.006f, new Renderer[] { far }) });
                steps.RecalculateBounds();

                var body = (GameObject)PrefabUtility.InstantiatePrefab(person, lean);
                PrefabUtility.UnpackPrefabInstance(body, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                body.name = "Rider_" + who;
                body.transform.localPosition = Vector3.zero;
                body.transform.localRotation = Quaternion.identity;
                // Nobody who strolls about, and no loosened hands: they hold the grips.
                foreach (var mb in body.GetComponents<MonoBehaviour>())
                {
                    string n = mb != null ? mb.GetType().FullName : "";
                    if (n == "People.PersonWander" || n == "People.PersonInfo" || n == "People.MerWander" || n == "People.RelaxedPose") Object.DestroyImmediate(mb);
                }
                foreach (var c in body.GetComponentsInChildren<Collider>(true)) Object.DestroyImmediate(c);
                if (outfit > 0) People.EditorTools.CastPlacer.Outfit(body, "v" + outfit);
                foreach (var t in body.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = 2;
                foreach (var smr in body.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.updateWhenOffscreen = false;
                var anim = body.GetComponentInChildren<Animator>(true);
                if (anim != null) anim.enabled = false;                       // the joints are the cyclist's own

                var car = go.AddComponent<CityCar>();
                car.bike = true;
                car.wheels = new[] { back.transform, ahead.transform };
                car.front = new[] { false, false };
                car.wheelRadius = CityCyclist.Radius;
                car.wheelbase = CityCyclist.FrontAxle - CityCyclist.RearAxle;
                car.halfWidth = 0.30f; car.halfLength = 0.88f;
                var rider = go.AddComponent<CityCyclist>();
                rider.lean = lean; rider.crank = crank.transform; rider.body = body.transform;
                if (!rider.Fit()) { Debug.LogWarning("[CityLife] bicycles FAIL: " + who + " has other joints than the riders need"); Object.DestroyImmediate(go); continue; }
                var solid = go.AddComponent<BoxCollider>();
                solid.center = new Vector3(0f, 0.90f, 0.03f); solid.size = new Vector3(0.52f, 1.74f, 1.74f);
                var rb = go.AddComponent<Rigidbody>();
                rb.isKinematic = true; rb.useGravity = false;
                CityLifeBuild.UnderShade(go.transform, shade ??= CityLifeBuild.ShadeMesh("City_Underbike", 2, 0.34f, 0.95f), 0.04f);
                go.SetActive(false);
                list.Add(car);
            }
            Debug.Log($"[CityLife] bicycles: {list.Count} people ride one");
            return list.ToArray();
        }
    }
}
