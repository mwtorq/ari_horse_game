using System;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace World.EditorTools
{
    /// <summary>
    /// The trees in the sidewalks' iron grates (B1836; user, Dec 28, 2026: "The trees on this street overwhelm the
    /// street"). They used to be the big country trees at 60% size: crowns 9 m wide from head height, 4.3 m from the middle
    /// of a 7 m road. Now each grate holds a street tree (TreeStreet, Tools/blender/build_env.py): a clear trunk to
    /// 2.3 m, a crown 4 m wide, 7 m tall. The world data still lists the old ones; ClearTrees leaves them out.
    /// </summary>
    public static partial class WorldTown
    {
        const float GrateReach = 0.6f;

        /// <summary>The middle of every tree grate the world data places.</summary>
        static Vector3[] Grates()
        {
            string json = Path.GetFullPath(Data + "/props.json");
            if (!File.Exists(json)) return new Vector3[0];
            return JsonUtility.FromJson<PropFile>(File.ReadAllText(json)).props
                .Where(p => p.m == "TreeGrate").Select(p => new Vector3(p.x, p.y, p.z)).ToArray();
        }

        static bool InGrate(Vector3[] grates, float x, float z) =>
            grates.Any(g => Mathf.Abs(g.x - x) < GrateReach && Mathf.Abs(g.z - z) < GrateReach);

        /// <summary>One street tree to a grate. Not under Places: the camera learns where the crowns are when the game
        /// starts (CameraView.Canopy), and the memory stream switches far Places off.</summary>
        static void PlaceStreetTrees(Transform holder)
        {
            var parent = new GameObject("Street Trees").transform;
            parent.SetParent(holder, false);
            var grates = Grates();
            foreach (var g in grates)
            {
                // size and turn from the place, the same on every build
                float a = Mathf.Repeat(Mathf.Sin(g.x * 12.9898f + g.z * 78.233f) * 43758.55f, 1f);
                var tree = new GameObject("TreeStreet").transform;
                tree.SetParent(parent, false);
                tree.position = g;
                tree.localScale = Vector3.one * Mathf.Lerp(0.88f, 1.06f, a);
                var model = WorldBuilder.TreeModel(WorldBuilder.RanchTree("TreeStreet"));
                model.name = "Model";
                model.transform.SetParent(tree, false);
                model.transform.localRotation = Quaternion.Euler(0f, a * 3600f % 360f, 0f) * model.transform.localRotation;
                var seen = model.GetComponentsInChildren<Renderer>();
                foreach (var r in seen) r.shadowCastingMode = ShadowCastingMode.On;
                var lod = tree.gameObject.AddComponent<LODGroup>();
                lod.fadeMode = LODFadeMode.None;
                lod.SetLODs(new[] { new LOD(0.012f, seen) });      // gone past about 500 m
                lod.RecalculateBounds();
                var trunk = tree.gameObject.AddComponent<CapsuleCollider>();
                trunk.center = new Vector3(0f, 1.5f, 0f);
                trunk.height = 3f;
                trunk.radius = 0.18f;
            }
            Debug.Log($"[World] street trees: {grates.Length}, one to a grate");
        }
    }
}
