using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// The two barn wings Mark sells (B1852): four stalls each with gates, name plates and lamps, set up beside and behind the
    /// home barn and switched off until bought (Ranch/Scripts/RanchWing.cs). Models and Data/barn_wing.json come from
    /// Tools/blender/build_barn_wing.py; the model's front faces Blender -y, which is +Z here.
    /// </summary>
    public static partial class RanchSceneBuilder
    {
        [Serializable] class WingSpot { public float x, y; }
        [Serializable] class WingData { public float floor, half, depth, walk; public WingSpot[] stalls, gates; }

        static void BuildBarnWings(Transform barn)
        {
            string path = Path.GetFullPath(Data + "/barn_wing.json");
            if (barn == null || !HasModel("BarnWingA") || !HasModel("BarnWingB") || !File.Exists(path)) { Debug.LogError("[Ranch] barn wings: models or data missing"); return; }
            var data = JsonUtility.FromJson<WingData>(File.ReadAllText(path));
            // The first leans on the barn's side wall away from the tack room; the second stands across the yard behind it.
            // The ways keep clear of the yard's fences, the wash rack and the manure heap.
            var one = BuildWing(barn, data, 1, "BarnWingA", new Vector3(5.6f, 0f, 0f), 90f,
                      new[] { new Vector3(0f, 0f, 11.3f), new Vector3(5.5f, 0f, 12.5f), new Vector3(9f, 0f, 11.9f), new Vector3(10.15f, 0f, 10.2f), new Vector3(10.15f, 0f, 8f) },
                      new[] { new Vector3(10.15f, 0f, -11.5f), new Vector3(10.15f, 0f, -8f) });
            FenceInFront(barn.parent, one);
            var two = BuildWing(barn, data, 2, "BarnWingB", new Vector3(1f, 0f, -19f), 0f,
                      new[] { new Vector3(-13f, 0f, 12.5f), new Vector3(-14f, 0f, 3f), new Vector3(-14f, 0f, -6f), new Vector3(-12.5f, 0f, -12.5f), new Vector3(-9.5f, 0f, -14.4f), new Vector3(-7f, 0f, -14.4f) },
                      new[] { new Vector3(11.5f, 0f, -14.4f), new Vector3(8.9f, 0f, -14.4f) });
            BackDoor(barn, two);
            Debug.Log("[Ranch] barn wings: 2 of 4 stalls, hidden until bought");
        }

        /// <summary>Finds the run of field fence that crosses in front of a wing's stalls, for RanchWing.OpenFront (B1857).</summary>
        static void FenceInFront(Transform world, Ranch.RanchWing wing)
        {
            const float Far = 9.1f;                              // the corner where the fence turns off toward the field is just past it
            bool Front(Vector3 at) { var p = wing.transform.InverseTransformPoint(at); return Mathf.Abs(p.x) < wing.half && p.z > 0f && p.z < Far; }
            var down = new List<GameObject>();
            Transform first = null;                              // the section at that corner
            foreach (Transform t in world)
            {
                if (t.name == "FencePost" && Front(t.position)) wing.fenceEnd = t;
                if (t.name != "FenceBoard" || !Front(t.TransformPoint(new Vector3(-1.2f, 0f, 0f)))) continue;
                if (first == null) first = t;                    // sections are built in order, from the corner to the end post
                down.Add(t.gameObject);
            }
            if (first == null || wing.fenceEnd == null) { Debug.LogError("[Ranch] barn wing: the field fence in front of it was not found"); wing.fenceEnd = null; return; }
            wing.fence = down.ToArray();
            wing.endWhole = wing.fenceEnd.localPosition;
            wing.endCut = first.localPosition;
            foreach (var s in world.GetComponentsInChildren<Ranch.RanchRepairSpot>(true))
            {
                if (!s.id.StartsWith("fence_") || !s.points.Any(Front)) continue;
                wing.fenceRepair = s;
                wing.repairWhole = s.points;
                wing.repairCut = s.points.Where(p => !Front(p)).ToArray();
                break;
            }
            Debug.Log($"[Ranch] barn wing: {down.Count} sections of field fence come down with it, repair {(wing.fenceRepair != null ? wing.fenceRepair.id + ", " + wing.repairCut.Length + " of " + wing.repairWhole.Length + " places left" : "none")}");
        }

        /// <summary>The barn's back door and the walk from it to the second wing (B1854): Tools/blender/build_barn_back.py. The barn's
        /// mesh with the opening takes the place of the closed one, for the mended and for the rundown barn.</summary>
        static void BackDoor(Transform barn, Ranch.RanchWing wing)
        {
            var built = wing.built.transform;
            AddModel("BarnBackDoor", built, built.InverseTransformPoint(barn.position), Quaternion.Inverse(built.rotation) * barn.rotation, Vector3.one);
            foreach (var mf in built.GetComponentsInChildren<MeshFilter>(true))
                if (mf.sharedMesh != null && mf.GetComponent<Collider>() == null && mf.gameObject.name.StartsWith("BarnBackDoor")) mf.gameObject.AddComponent<MeshCollider>().sharedMesh = mf.sharedMesh;
            wing.backWay = new[] { new Vector3(-0.3f, 0f, -5.2f), new Vector3(-1.3f, 0f, -6.7f), new Vector3(-1.4f, 0f, -8.2f), new Vector3(-1.4f, 0f, -12.8f) };
            wing.path = new Rect(-3.65f, wing.depth + wing.walk, 2.5f, 5.1f);
            var barns = new List<MeshFilter>();
            var shut = new List<Mesh>();
            var open = new List<Mesh>();
            var shutBody = new List<Collider>();
            var openBody = new List<Collider>();
            foreach (var mf in barn.GetComponentsInChildren<MeshFilter>(true))
            {
                string name = mf.sharedMesh != null ? mf.sharedMesh.name : "";
                if (name != "Barn" && name != "BarnRundown") continue;
                var with = Prefab(name + "Open").GetComponentInChildren<MeshFilter>(true);
                var a = mf.GetComponent<MeshRenderer>().sharedMaterials;
                var b = with.GetComponent<MeshRenderer>().sharedMaterials;
                bool same = a.Length == b.Length;
                for (int i = 0; same && i < a.Length; i++) same = a[i] == b[i];
                var body = mf.GetComponent<MeshCollider>();
                if (!same || body == null) { Debug.LogError($"[Ranch] back door: {name}Open does not match {name}, run build_barn_back.py again"); continue; }
                var opened = mf.gameObject.AddComponent<MeshCollider>();
                opened.sharedMesh = with.sharedMesh;
                opened.enabled = false;
                barns.Add(mf);
                shut.Add(mf.sharedMesh);
                open.Add(with.sharedMesh);
                shutBody.Add(body);
                openBody.Add(opened);
            }
            if (barns.Count == 0) Debug.LogError("[Ranch] back door: the barn's own mesh was not found");
            wing.barns = barns.ToArray();
            wing.shut = shut.ToArray();
            wing.open = open.ToArray();
            wing.shutBody = shutBody.ToArray();
            wing.openBody = openBody.ToArray();
        }

        static Ranch.RanchWing BuildWing(Transform barn, WingData data, int number, string model, Vector3 at, float yaw, Vector3[] way, Vector3[] behind)
        {
            var root = new GameObject("BarnWing " + number).transform;
            root.SetParent(barn, false);
            root.localPosition = at;
            root.localRotation = Quaternion.Euler(0f, yaw, 0f);
            var built = new GameObject("Built").transform;
            built.SetParent(root, false);
            var wing = root.gameObject.AddComponent<Ranch.RanchWing>();
            wing.number = number;
            wing.built = built.gameObject;
            wing.half = data.half;
            wing.depth = data.depth;
            wing.walk = data.walk;
            wing.way = way;
            wing.behind = behind;

            var house = AddModel(model, built, Vector3.zero, Quaternion.identity, Vector3.one);
            foreach (var mf in house.GetComponentsInChildren<MeshFilter>(true))
                if (mf.sharedMesh != null) mf.gameObject.AddComponent<MeshCollider>().sharedMesh = mf.sharedMesh;

            int n = 6 + (number - 1) * data.stalls.Length;
            foreach (var st in data.stalls)
            {
                var go = new GameObject("Stall " + (++n));
                go.transform.SetParent(built, false);
                go.transform.localPosition = new Vector3(-st.x, data.floor, -st.y);
                go.transform.localRotation = Quaternion.identity;                 // facing the walk
                var stall = go.AddComponent<Ranch.RanchStall>();
                stall.number = n;
                stall.wing = wing;
                stall.runs = -1f;
                stall.middle = 2.1f;
                var plate = new GameObject("StallPlate " + n);
                plate.transform.SetParent(built, false);
                plate.transform.localPosition = new Vector3(-(st.x + 0.2f), data.floor + 1.13f, data.depth + 0.04f);
                plate.transform.localRotation = Quaternion.identity;
                AddModel("StallPlate", plate.transform, Vector3.zero, Quaternion.identity, Vector3.one);
                plate.AddComponent<Ranch.RanchStallPlate>().number = n;
            }
            for (int i = 0; i < data.gates.Length; i++)
            {
                var g = data.gates[i];
                var hinge = new GameObject("WingGate " + (n - data.gates.Length + i + 1)).transform;
                hinge.SetParent(built, false);
                hinge.localPosition = new Vector3(-g.x, data.floor, -g.y);
                hinge.localRotation = Quaternion.Euler(0f, 90f, 0f);              // the closed leaf runs along the row to the next post
                AddModel("StallGate", hinge, Vector3.zero, Quaternion.identity, Vector3.one);
                var swing = hinge.gameObject.AddComponent<Ranch.RanchGate>();
                swing.openAngle = 88f;                                           // into the stall
                swing.openDistance = 1.7f;
                swing.closeDistance = 2.0f;
                swing.swingsPerSecond = 1.2f;
                swing.anyHorse = true;
                swing.midpoint = hinge.TransformPoint(new Vector3(0f, 0f, 0.72f));
                AddGateLeaf(hinge.gameObject);
            }
            foreach (float along in new[] { -3.9f, 3.9f })
            {
                var lamp = new GameObject("BarnLamp");
                lamp.transform.SetParent(built, false);
                lamp.transform.localPosition = new Vector3(along, 2.55f, data.depth + 0.5f);
                var light = lamp.AddComponent<Light>();
                light.type = LightType.Point;
                light.color = new Color(1f, 0.86f, 0.66f);
                light.intensity = 4f;
                light.range = 9f;
                light.shadows = LightShadows.None;
            }
            built.gameObject.SetActive(false);
            return wing;
        }
    }
}
