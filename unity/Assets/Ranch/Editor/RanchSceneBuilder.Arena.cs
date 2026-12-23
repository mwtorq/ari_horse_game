using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// The practice arena beside the home pasture (user, Dec 22, 2026; B486): "next to ranch barn should be pasture -
    /// no jumps there. there should be another mini outdoor arena next to the pasture where you can put up
    /// jumps/barrels (with buttons) to practice. you buy those at the store." A fenced 20 x 24 m ring east of the
    /// pasture fence on level ground, with a dirt footing, a gate on its south side, five jumps and three barrels.
    /// The jumps and barrels are built here and shown by Ranch.RanchArena when the player puts them up.
    /// </summary>
    public static partial class RanchSceneBuilder
    {
        // Layout coordinates (x right, y back), like layout.json.
        const float ArenaX0 = 41f, ArenaX1 = 61f, ArenaY0 = 6f, ArenaY1 = 30f, ArenaGateX = 47f, ArenaGateW = 3.6f;

        static void BuildArena(Transform world)
        {
            var root = new GameObject("PracticeArena").transform;
            root.SetParent(world, false);
            Vector3 mid = B2U((ArenaX0 + ArenaX1) / 2f, (ArenaY0 + ArenaY1) / 2f, 0f);
            mid.y = GroundY(mid);
            root.position = mid;

            // Footing first (the fence posts read the ground height, which does not change).
            PaintArena(root, (ArenaX1 - ArenaX0) / 2f, (ArenaY1 - ArenaY0) / 2f);
            ClearGroundCover(root, (ArenaX1 - ArenaX0) / 2f, (ArenaY1 - ArenaY0) / 2f, 0.6f);

            BuildFence(new FenceSpec { kind = "board", flat = new[] { ArenaX0, ArenaY0, ArenaGateX, ArenaY0 } }, world);
            BuildFence(new FenceSpec { kind = "gate", flat = new[] { ArenaGateX, ArenaY0, ArenaGateX + ArenaGateW, ArenaY0 } }, world);
            BuildFence(new FenceSpec { kind = "board", flat = new[] { ArenaGateX + ArenaGateW, ArenaY0, ArenaX1, ArenaY0, ArenaX1, ArenaY1, ArenaX0, ArenaY1, ArenaX0, ArenaY0 } }, world);

            var arena = root.gameObject.AddComponent<Ranch.RanchArena>();
            arena.half = new Vector2((ArenaX1 - ArenaX0) / 2f, (ArenaY1 - ArenaY0) / 2f);

            // Jumps: a line of two down one long side, a single across the middle, two down the other side.
            var jumps = new GameObject("ArenaJumps").transform;
            jumps.SetParent(root, false);
            var made = new List<GameObject>();
            foreach (var (x, y, rot) in new[] { (45.5f, 12f, 0f), (45.5f, 23f, 0f), (51f, 18f, 90f), (56.5f, 12f, 0f), (56.5f, 23f, 0f) })
            {
                int before = jumps.childCount;
                BuildProp(new PropSpec { model = "JumpRail", kind = "jump", pos = new[] { x, y }, rot = rot }, jumps);
                for (int i = before; i < jumps.childCount; i++) made.Add(jumps.GetChild(i).gameObject);
            }
            arena.jumps = made.ToArray();

            // Barrels: the cloverleaf triangle, two near the gate end and one at the far end.
            var barrels = new GameObject("ArenaBarrels").transform;
            barrels.SetParent(root, false);
            var drum = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "ArenaBarrel" };
            drum.SetColor("_BaseColor", new Color(0.16f, 0.27f, 0.45f));
            drum.SetFloat("_Smoothness", 0.25f);
            drum.SetFloat("_Metallic", 0.3f);
            AssetDatabase.CreateAsset(drum, Gen + "/ArenaBarrel.mat");
            var list = new List<GameObject>();
            foreach (var (x, y) in new[] { (47.5f, 15.5f), (54.5f, 15.5f), (51f, 27f) })      // clear of the jumps, so both can be up
            {
                var b = new GameObject("ArenaBarrel");
                b.transform.SetParent(barrels, false);
                Vector3 p = B2U(x, y, 0f);
                p.y = GroundY(p);
                b.transform.position = p;
                var body = GameObject.CreatePrimitive(PrimitiveType.Cylinder);          // 2 m tall, 1 m across at scale 1
                body.name = "Drum";
                body.transform.SetParent(b.transform, false);
                body.transform.localPosition = new Vector3(0f, 0.44f, 0f);
                body.transform.localScale = new Vector3(0.58f, 0.44f, 0.58f);
                body.GetComponent<Renderer>().sharedMaterial = drum;
                foreach (float h in new[] { 0.3f, 0.6f, 0.875f })
                {
                    var rib = GameObject.CreatePrimitive(PrimitiveType.Cylinder);
                    rib.name = "Rib";
                    UnityEngine.Object.DestroyImmediate(rib.GetComponent<Collider>());
                    rib.transform.SetParent(b.transform, false);
                    rib.transform.localPosition = new Vector3(0f, h, 0f);
                    rib.transform.localScale = new Vector3(0.6f, 0.012f, 0.6f);
                    rib.GetComponent<Renderer>().sharedMaterial = drum;
                }
                list.Add(b);
            }
            arena.barrels = list.ToArray();
            Debug.Log($"[Ranch] practice arena: {made.Count} jumps, {list.Count} barrels");
        }

        /// <summary>Dirt footing inside the ring: the terrain's "path" layer, feathered over the last 1.5 m.</summary>
        static void PaintArena(Transform holder, float hx, float hz)
        {
            if (terrain == null) return;
            var td = terrain.terrainData;
            int res = td.alphamapResolution, layers = td.alphamapLayers, dirt = Mathf.Min(1, layers - 1);
            Vector3 size = td.size, origin = terrain.transform.position;
            Vector3 c = holder.position - origin;
            float reach = Mathf.Max(hx, hz) + 2f;
            int x0 = Mathf.Clamp(Mathf.FloorToInt((c.x - reach) / size.x * res), 0, res - 1), x1 = Mathf.Clamp(Mathf.CeilToInt((c.x + reach) / size.x * res), 0, res - 1);
            int z0 = Mathf.Clamp(Mathf.FloorToInt((c.z - reach) / size.z * res), 0, res - 1), z1 = Mathf.Clamp(Mathf.CeilToInt((c.z + reach) / size.z * res), 0, res - 1);
            int w = x1 - x0 + 1, h = z1 - z0 + 1;
            if (w <= 0 || h <= 0) return;
            var a = td.GetAlphamaps(x0, z0, w, h);
            for (int r = 0; r < h; r++)
                for (int k = 0; k < w; k++)
                {
                    Vector3 wp = origin + new Vector3((x0 + k + 0.5f) / res * size.x, 0f, (z0 + r + 0.5f) / res * size.z);
                    Vector3 lp = holder.InverseTransformPoint(wp);
                    float inside = Mathf.Min(hx - Mathf.Abs(lp.x), hz - Mathf.Abs(lp.z));
                    float t = Mathf.Clamp01(inside / 1.5f) * 0.92f;
                    if (t <= 0f) continue;
                    for (int l = 0; l < layers; l++) a[r, k, l] = a[r, k, l] * (1f - t) + (l == dirt ? t : 0f);
                }
            td.SetAlphamaps(x0, z0, a);
            EditorUtility.SetDirty(td);
        }
    }
}
