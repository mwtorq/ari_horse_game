using System;
using System.IO;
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
            BuildWing(barn, data, 1, "BarnWingA", new Vector3(5.6f, 0f, 0f), 90f,
                      new[] { new Vector3(0f, 0f, 11.3f), new Vector3(5.5f, 0f, 12.5f), new Vector3(9f, 0f, 11.9f), new Vector3(10.15f, 0f, 10.2f), new Vector3(10.15f, 0f, 8f) },
                      new[] { new Vector3(10.15f, 0f, -11.5f), new Vector3(10.15f, 0f, -8f) });
            BuildWing(barn, data, 2, "BarnWingB", new Vector3(1f, 0f, -19f), 0f,
                      new[] { new Vector3(-13f, 0f, 12.5f), new Vector3(-14f, 0f, 3f), new Vector3(-14f, 0f, -6f), new Vector3(-12.5f, 0f, -12.5f), new Vector3(-9.5f, 0f, -14.4f), new Vector3(-7f, 0f, -14.4f) },
                      new[] { new Vector3(11.5f, 0f, -14.4f), new Vector3(8.9f, 0f, -14.4f) });
            Debug.Log("[Ranch] barn wings: 2 of 4 stalls, hidden until bought");
        }

        static void BuildWing(Transform barn, WingData data, int number, string model, Vector3 at, float yaw, Vector3[] way, Vector3[] behind)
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
        }
    }
}
