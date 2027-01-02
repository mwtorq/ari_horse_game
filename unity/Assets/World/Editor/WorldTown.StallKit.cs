using System.Collections.Generic;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// What hangs and stands in the box stalls of the City Horse Market, the Equestrian Center and the City Arena (B1984): a hay
    /// net, a water bucket, a folded blanket on the stall front and hay bales. They were a cone, a drum and plain blocks baked
    /// into the landmarks. Tools/blender/town_stall_kit.py makes the models and writes the places to landmarks.json "kitFlat":
    /// 6 numbers a thing, in the landmark's own space: x, y, z of the floor under it, the way out of its wall (x, z), which model.
    /// Each is drawn only while it is near enough to see (about 40 m), so 66 furnished stalls cost nothing from the street.
    /// </summary>
    public static partial class WorldTown
    {
        static readonly Dictionary<string, float[]> ModelKits = new Dictionary<string, float[]>();
        static readonly string[] KitModels = { "StallBucket", "StallHayNet", "StallBlanketRed", "StallBlanketNavy", "StallBales" };   // same order as town_stall_kit.MODELS

        static void AddStallKit(GameObject inst, string model)
        {
            if (!ModelKits.TryGetValue(model, out var kit)) return;
            int placed = 0;
            for (int i = 0; i + 5 < kit.Length; i += 6)
            {
                int which = Mathf.RoundToInt(kit[i + 5]);
                if (which < 0 || which >= KitModels.Length) continue;
                var prefab = PrefabFor(KitModels[which]);
                if (prefab == null) continue;
                var spot = new GameObject("StallKit " + KitModels[which]);
                spot.transform.SetParent(inst.transform, false);
                spot.transform.localPosition = new Vector3(kit[i], kit[i + 1], kit[i + 2]);
                spot.transform.localRotation = Quaternion.LookRotation(new Vector3(kit[i + 3], 0f, kit[i + 4]), Vector3.up);
                var thing = Object.Instantiate(prefab, spot.transform);
                foreach (var mf in thing.GetComponentsInChildren<MeshFilter>(true)) mf.name = "StallKit Shape";       // Moves(): no collider in its exact shape
                thing.transform.localPosition = Vector3.zero;
                thing.transform.localRotation = Quaternion.identity;
                // solid as the old ones were, each as a plain box
                if (which != 2 && which != 3)
                {
                    var box = spot.AddComponent<BoxCollider>();
                    box.center = which == 0 ? new Vector3(0f, 1f, 0.24f) : which == 1 ? new Vector3(0f, 1.28f, 0.24f) : new Vector3(0f, 0.37f, 0.62f);
                    box.size = which == 0 ? new Vector3(0.32f, 0.3f, 0.32f) : which == 1 ? new Vector3(0.44f, 0.6f, 0.44f) : new Vector3(1.0f, 0.74f, 1.0f);
                }
                Cull(spot, which == 4 ? 0.025f : 0.02f);
                placed++;
            }
            Debug.Log($"[World] stall kit: {model} has {placed} nets, buckets, blankets and bales in its stalls");
        }
    }
}
