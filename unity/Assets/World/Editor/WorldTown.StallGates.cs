using System.Collections.Generic;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Stall doors that open (B2018; user, Dec 31, 2026: "And the stalls don't open", "Same in horse market stables"): the box
    /// stalls of the Equestrian Center and the City Horse Market no longer have their doors baked into the model. The builders
    /// (build_landmarks.stall_gate) write each door's hinge, the way its shut leaf runs, its length and the aisle side to
    /// landmarks.json "gatesFlat" (8 numbers a door, in the model's Unity space), and each becomes a leaf hung on that hinge with
    /// Ranch.RanchGate, the ranch barn's stall gate: it swings away from whoever walks up and shuts behind them, and waits for
    /// anyone in its way. The leaf is solid; with it open you walk into the stall.
    /// </summary>
    public static partial class WorldTown
    {
        static readonly Dictionary<string, float[]> ModelGates = new Dictionary<string, float[]>();
        static readonly Dictionary<int, Mesh> gateMesh = new Dictionary<int, Mesh>();

        /// <summary>A stall door leaf that runs from its hinge along its own +z for "length": a wood lower half, iron bars over it
        /// under a top rail, black strap hinges, a latch and a name plate (as build_horse_market.stable_barn drew them).</summary>
        static Mesh GateLeaf(float length)
        {
            int key = Mathf.RoundToInt(length * 100f);
            if (gateMesh.TryGetValue(key, out var have) && have != null) return have;
            var cubeGo = GameObject.CreatePrimitive(PrimitiveType.Cube);
            Mesh cube = cubeGo.GetComponent<MeshFilter>().sharedMesh;
            Object.DestroyImmediate(cubeGo);
            var parts = new[] { new List<CombineInstance>(), new List<CombineInstance>(), new List<CombineInstance>(), new List<CombineInstance>() };
            void Add(int to, float z, float y, float w, float h, float d) =>
                parts[to].Add(new CombineInstance { mesh = cube, transform = Matrix4x4.TRS(new Vector3(0f, y, z), Quaternion.identity, new Vector3(w, h, d)) });
            Add(0, length * 0.5f, 0.62f, 0.07f, 1.2f, length - 0.01f);                   // wood
            int bars = Mathf.Max(2, Mathf.FloorToInt((length - 0.12f) / 0.18f) + 1);
            for (int q = 0; q < bars; q++) Add(1, 0.12f + q * (length - 0.24f) / (bars - 1), 1.7f, 0.03f, 0.95f, 0.03f);
            Add(1, length * 0.5f, 2.2f, 0.05f, 0.06f, length - 0.01f);                   // iron top rail
            foreach (float y in new[] { 0.35f, 1.0f, 1.9f }) Add(2, 0.2f, y, 0.09f, 0.06f, 0.38f);   // strap hinges
            Add(2, length - 0.08f, 1.05f, 0.11f, 0.12f, 0.1f);                           // latch
            Add(3, length * 0.5f, 1.0f, 0.09f, 0.12f, 0.36f);                            // name plate
            var sub = new List<CombineInstance>();
            foreach (var part in parts)
            {
                var m = new Mesh();
                m.CombineMeshes(part.ToArray(), true, true);
                sub.Add(new CombineInstance { mesh = m, transform = Matrix4x4.identity });
            }
            var leaf = new Mesh { name = "Stall Gate " + key };
            leaf.CombineMeshes(sub.ToArray(), false, true);
            leaf.RecalculateBounds();
            foreach (var s in sub) Object.DestroyImmediate(s.mesh);
            gateMesh[key] = leaf;
            return leaf;
        }

        static void AddStallGates(GameObject inst, string model)
        {
            if (!ModelGates.TryGetValue(model, out var g)) return;
            var mats = new[] { Mat("t_wood"), Mat("t_iron"), Mat("g_black"), Mat("t_white") };
            for (int i = 0; i + 7 < g.Length; i += 8)
            {
                var hinge = new Vector3(g[i], g[i + 1], g[i + 2]);
                var along = new Vector3(g[i + 3], 0f, g[i + 4]).normalized;
                float length = g[i + 5];
                var aisle = new Vector3(g[i + 6], 0f, g[i + 7]).normalized;
                var go = new GameObject("StallGate " + (i / 8));
                go.transform.SetParent(inst.transform, false);
                go.transform.localPosition = hinge;
                go.transform.localRotation = Quaternion.LookRotation(along, Vector3.up);
                go.AddComponent<MeshFilter>().sharedMesh = GateLeaf(length);
                go.AddComponent<MeshRenderer>().sharedMaterials = mats;
                var box = go.AddComponent<BoxCollider>();                                 // long side along z: a stall gate
                box.center = new Vector3(0f, 1.15f, length * 0.5f);
                box.size = new Vector3(0.07f, 2.25f, length - 0.02f);
                var swing = go.AddComponent<Ranch.RanchGate>();
                // openAngle's sign picks the side it calls the stall's; either way it swings away from whoever comes
                swing.openAngle = Vector3.Dot(Quaternion.Euler(0f, 90f, 0f) * along, aisle) > 0f ? -88f : 88f;
                swing.openDistance = 1.7f;
                swing.closeDistance = 2.2f;
                swing.swingsPerSecond = 1.2f;
                swing.midpoint = inst.transform.TransformPoint(hinge + along * (length * 0.5f));
            }
        }
    }
}
