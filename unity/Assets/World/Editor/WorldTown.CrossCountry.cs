using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// The Cross Country Course's fences, flags, numbers, start box, finish and show-day things (user, Dec 26, 2026:
    /// "Cross Country Course is just a field?"; B1690), on the ground WorldBuilder.ShapeCourse has shaped. The models
    /// are from Tools/world/build_cross_country.py, the places from Ranch.CrossCountryLayout. All of it is one object
    /// under Places, so it switches off by distance as a whole.
    /// </summary>
    public static partial class WorldTown
    {
        static void PlaceCourse(Transform parent)
        {
            var root = new GameObject(CrossCountryLayout.RootName).transform;
            root.SetParent(parent, false);
            root.position = new Vector3(1590f, WorldBuilder.CoursePondLevel, -540f);
            var course = root.gameObject.AddComponent<CrossCountryCourse>();
            var fences = CrossCountryLayout.Fences;
            course.fences = new RanchJump[fences.Length];
            course.flags = new Transform[fences.Length];
            course.numbers = new Transform[CrossCountryLayout.PerRound];
            for (int i = 0; i < fences.Length; i++)
            {
                var f = fences[i];
                var at = new Vector3(f.at.x, WorldBuilder.CourseFenceLevel[i], f.at.y);
                var go = Stand(root, f.model, at, f.heading + 180f, true);
                // One solid box, which the horses' own jump code looks for; the horse passes through it in the air.
                var solid = go.AddComponent<BoxCollider>();
                solid.center = new Vector3(0f, f.height / 2f, 0f);
                solid.size = new Vector3(3.9f, f.height, f.depth);
                course.fences[i] = go.AddComponent<RanchJump>();
                course.flags[i] = Stand(root, "XcFlags", at, f.heading + 180f, false).transform;
                if (f.model == "XcTrakehner" || f.model == "XcDitchRails")
                {
                    // the boarded edges of a ditch carry hooves at the level of the turf; not part of the jump itself,
                    // so they still hold a horse that is landing
                    var edge = new GameObject("DitchEdges").transform;
                    edge.SetParent(root, false);
                    edge.SetPositionAndRotation(at, Quaternion.Euler(0f, f.heading + 180f, 0f));
                    foreach (int side in new[] { -1, 1 })
                    {
                        var b = edge.gameObject.AddComponent<BoxCollider>();
                        b.center = new Vector3(0f, -0.3f, side * 1.84f);
                        b.size = new Vector3(4.8f, 0.6f, 1.84f);
                    }
                }
            }
            for (int n = 0; n < course.numbers.Length; n++) course.numbers[n] = Stand(root, "XcNumber" + (n + 1), root.position, 0f, false).transform;
            course.Lay(CrossCountryCourse.Usual);

            var water = Stand(root, "XcWater", new Vector3(CrossCountryLayout.Pond.x, WorldBuilder.CoursePondLevel - CrossCountryLayout.WaterBelow, CrossCountryLayout.Pond.y), 0f, true);
            foreach (var r in water.GetComponentsInChildren<Renderer>()) r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;

            Vector3 On(float x, float z) => new Vector3(x, WorldBuilder.GroundAt(x, z), z);
            void Solid(GameObject go, Vector3 center, Vector3 size) { var b = go.AddComponent<BoxCollider>(); b.center = center; b.size = size; }

            Vector2 s = CrossCountryLayout.StartBox, e = CrossCountryLayout.Finish;
            var box = Stand(root, "XcStartBox", On(s.x, s.y), CrossCountryLayout.StartHeading, true);
            Solid(box, new Vector3(2.5f, 0.65f, 0f), new Vector3(0.14f, 1.3f, 5.1f));
            Solid(box, new Vector3(-2.5f, 0.65f, 0f), new Vector3(0.14f, 1.3f, 5.1f));
            Solid(box, new Vector3(2.12f, 0.65f, -2.5f), new Vector3(0.8f, 1.3f, 0.14f));
            Solid(box, new Vector3(-2.12f, 0.65f, -2.5f), new Vector3(0.8f, 1.3f, 0.14f));
            var arch = Stand(root, "XcFinish", On(e.x, e.y), CrossCountryLayout.FinishHeading + 180f, true);
            Solid(arch, new Vector3(3.2f, 1.6f, 0f), new Vector3(0.2f, 3.2f, 0.2f));
            Solid(arch, new Vector3(-3.2f, 1.6f, 0f), new Vector3(0.2f, 3.2f, 0.2f));

            // Show day: the course board where you arrive, the secretary's tents, a rail and water for the horses,
            // benches by the finish, and ropes that keep people off the track.
            var kit = new (string model, float x, float z, float yaw)[]
            {
                ("XcBoard", 1514f, -454f, 315f),
                ("FairTent", 1512f, -478f, 0f), ("FairTent", 1521f, -478f, 0f),
                ("HitchRail", 1499f, -458f, 90f), ("WaterTrough", 1498f, -464f, 90f), ("HayStack", 1497f, -471f, 20f),
                ("Bench", 1512f, -423.5f, 180f), ("Bench", 1516f, -423.5f, 180f), ("Bench", 1536f, -423.5f, 180f), ("Bench", 1540f, -423.5f, 180f),
                ("XcRope", 1508f, -426f, 0f), ("XcRope", 1514f, -426f, 0f), ("XcRope", 1520f, -426f, 0f), ("XcRope", 1534f, -426f, 0f), ("XcRope", 1540f, -426f, 0f),
                ("XcRope", 1541f, -468f, 0f), ("XcRope", 1547f, -468f, 0f), ("XcRope", 1553f, -468f, 0f),
                ("XcRope", 1541f, -456f, 0f), ("XcRope", 1547f, -456f, 0f), ("XcRope", 1553f, -456f, 0f),
            };
            foreach (var k in kit)
            {
                var go = Stand(root, k.model, On(k.x, k.z), k.yaw, true);
                if (k.model == "XcRope") Solid(go, new Vector3(0f, 0.5f, 0f), new Vector3(6f, 1f, 0.08f));
                else if (k.model == "XcBoard") Solid(go, new Vector3(0f, 1.1f, 0f), new Vector3(2.9f, 2.2f, 0.2f));
                else
                {
                    AddColliders(go.transform.GetChild(0).gameObject, 1, k.model);
                    if (k.model == "Bench") AddSeats(go.transform.GetChild(0).gameObject, k.model);
                }
            }
            Debug.Log($"[World] Cross Country Course placed: {fences.Length} fences, {CrossCountryLayout.PerRound} to a round");
        }

        static GameObject Stand(Transform root, string model, Vector3 at, float yaw, bool fixedHere)
        {
            var h = new GameObject(model).transform;
            h.SetParent(root, false);
            h.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            var prefab = PrefabFor(model);
            if (prefab == null) { Debug.LogError("[World] Cross Country Course model missing: " + model); return h.gameObject; }
            var inst = (GameObject)UnityEditor.PrefabUtility.InstantiatePrefab(prefab, h);
            inst.transform.localPosition = Vector3.zero;
            inst.transform.localRotation = Quaternion.identity;
            if (fixedHere)
                foreach (var r in inst.GetComponentsInChildren<Renderer>(true))
                    UnityEditor.GameObjectUtility.SetStaticEditorFlags(r.gameObject, UnityEditor.StaticEditorFlags.BatchingStatic);
            return h.gameObject;
        }
    }
}
