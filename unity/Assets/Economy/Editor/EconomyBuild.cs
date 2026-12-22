using System;
using System.Collections.Generic;
using System.IO;
using Ranch;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace Economy.EditorTools
{
    /// <summary>
    /// Puts the economy thread's things into the generated scene (called by RanchSceneBuilder.Build, after the
    /// world is built and before the scene is saved):
    ///   the farm stand by the ranch gate on the town road (B82), with Economy.FarmStand on it;
    ///   Rosa's show pen behind her shop in town (B46): ranch fence, water trough and five horse slots;
    ///   the things to gather in the world (B80): firewood, herbs and mushrooms in the forests, shells on the
    ///   beach, crystals at the cave and the gem mine, and herbs in the meadows around the ranch.
    /// Models come from Assets/Economy/Art (Tools/blender/build_economy.py) with materials from its materials.json.
    /// Also writes CI stills (Shots), called by RanchBuild after the other stills.
    /// </summary>
    public static class EconomyBuild
    {
        const string Art = "Assets/Economy/Art";
        const string Gen = "Assets/Economy/Generated";
        const string RanchPrefabs = "Assets/Ranch/Generated/Prefabs/";

        // World places (Assets/World/Data/props.json mapPlaces).
        static readonly Vector3 StandAt = new Vector3(5.2f, 0f, 12.3f);     // east of the drive, south of the town road
        const float StandYaw = -4f;                                          // front (+Z) to the road
        static readonly Vector2 RosaShop = new Vector2(429.7f, 54.9f);
        const float RosaYaw = 157.5f;

        [Serializable] class MatSpec { public string name, @base, normal, cull; public float[] color; public float smoothness, metallic, alphaClip, emission; }
        [Serializable] class MatFile { public MatSpec[] materials; }

        static readonly Dictionary<string, Material> Mats = new Dictionary<string, Material>();
        static readonly Dictionary<string, GameObject> Prefabs = new Dictionary<string, GameObject>();
        static Terrain[] terrains;

        public static void AddToScene(Transform world)
        {
            Mats.Clear();
            Prefabs.Clear();
            if (!File.Exists(Path.GetFullPath(Art + "/materials.json"))) { Debug.LogWarning("[Economy] no materials.json; skipped"); return; }
            if (!AssetDatabase.IsValidFolder(Gen)) AssetDatabase.CreateFolder("Assets/Economy", "Generated");
            foreach (var sub in new[] { "Materials", "Prefabs" })
                if (!AssetDatabase.IsValidFolder(Gen + "/" + sub)) AssetDatabase.CreateFolder(Gen, sub);
            foreach (var m in JsonUtility.FromJson<MatFile>(File.ReadAllText(Path.GetFullPath(Art + "/materials.json"))).materials)
                Mats[m.name] = MakeMaterial(m);
            terrains = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsSortMode.None);
            Physics.SyncTransforms();
            var root = new GameObject("Economy").transform;
            root.SetParent(world, true);
            try { BuildStand(root); } catch (Exception e) { Debug.LogWarning("[Economy] farm stand skipped: " + e); }
            try { BuildPen(root); } catch (Exception e) { Debug.LogWarning("[Economy] Rosa's pen skipped: " + e); }
            try { BuildGathering(root); } catch (Exception e) { Debug.LogWarning("[Economy] gathering skipped: " + e); }
            try { BuildPracticeJumps(root); } catch (Exception e) { Debug.LogWarning("[Economy] practice jumps skipped: " + e); }
        }

        // ------------------------------------------------------------------ materials and prefabs

        static Material MakeMaterial(MatSpec s)
        {
            string path = $"{Gen}/Materials/{s.name}.mat";
            AssetDatabase.DeleteAsset(path);
            var m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = s.name };
            var c = s.color != null && s.color.Length >= 3 ? new Color(s.color[0], s.color[1], s.color[2]) : Color.white;
            m.SetColor("_BaseColor", c);
            if (!string.IsNullOrEmpty(s.@base))
            {
                var t = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/" + s.@base);
                if (t != null) m.SetTexture("_BaseMap", t); else Debug.LogWarning("[Economy] texture missing: " + s.@base);
            }
            if (!string.IsNullOrEmpty(s.normal))
            {
                var n = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/" + s.normal);
                if (n != null) { m.SetTexture("_BumpMap", n); m.SetFloat("_BumpScale", 1f); m.EnableKeyword("_NORMALMAP"); }
            }
            m.SetFloat("_Smoothness", s.smoothness);
            m.SetFloat("_Metallic", s.metallic);
            if (s.cull == "off") { m.SetFloat("_Cull", (float)CullMode.Off); m.doubleSidedGI = true; }
            if (s.alphaClip > 0f)
            {
                m.SetFloat("_AlphaClip", 1f);
                m.SetFloat("_Cutoff", s.alphaClip);
                m.EnableKeyword("_ALPHATEST_ON");
                m.SetOverrideTag("RenderType", "TransparentCutout");
                m.renderQueue = (int)RenderQueue.AlphaTest;
            }
            if (s.emission > 0f)
            {
                m.SetColor("_EmissionColor", c * s.emission);
                m.EnableKeyword("_EMISSION");
                m.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
            }
            m.enableInstancing = true;
            AssetDatabase.CreateAsset(m, path);
            return m;
        }

        static GameObject Prefab(string model)
        {
            if (Prefabs.TryGetValue(model, out var cached)) return cached;
            var src = AssetDatabase.LoadAssetAtPath<GameObject>($"{Art}/Models/{model}.fbx");
            if (src == null) throw new Exception("[Economy] missing model " + model);
            var inst = (GameObject)PrefabUtility.InstantiatePrefab(src);
            foreach (var r in inst.GetComponentsInChildren<Renderer>(true))
            {
                var shared = r.sharedMaterials;
                for (int i = 0; i < shared.Length; i++)
                {
                    string key = shared[i] ? shared[i].name : "";
                    if (Mats.TryGetValue(key, out var mat)) shared[i] = mat;
                    else Debug.LogWarning($"[Economy] no material spec for '{key}' on {model}");
                }
                r.sharedMaterials = shared;
            }
            var prefab = PrefabUtility.SaveAsPrefabAsset(inst, $"{Gen}/Prefabs/{model}.prefab");
            UnityEngine.Object.DestroyImmediate(inst);
            Prefabs[model] = prefab;
            return prefab;
        }

        static GameObject Place(string model, Vector3 at, float yaw, Transform parent, string name = null)
        {
            var go = (GameObject)PrefabUtility.InstantiatePrefab(Prefab(model), parent);
            go.name = name ?? model;
            go.transform.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            return go;
        }

        static GameObject RanchPiece(string model, Transform parent)
        {
            var p = AssetDatabase.LoadAssetAtPath<GameObject>(RanchPrefabs + model + ".prefab");
            if (p == null) { Debug.LogWarning("[Economy] ranch prefab missing: " + model); return null; }
            return (GameObject)PrefabUtility.InstantiatePrefab(p, parent);
        }

        // ------------------------------------------------------------------ ground

        static Terrain TerrainAt(float x, float z)
        {
            Terrain best = null;
            foreach (var t in terrains)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 p = t.transform.position, s = t.terrainData.size;
                if (x >= p.x && x <= p.x + s.x && z >= p.z && z <= p.z + s.z)
                {
                    // The ranch tile overlaps the world tile under it; prefer the smaller (finer) one.
                    if (best == null || s.x < best.terrainData.size.x) best = t;
                }
            }
            return best;
        }

        static float Ground(float x, float z)
        {
            var t = TerrainAt(x, z);
            return t != null ? t.SampleHeight(new Vector3(x, 0f, z)) + t.transform.position.y : 0f;
        }

        static float Slope(float x, float z)
        {
            var t = TerrainAt(x, z);
            if (t == null) return 0f;
            Vector3 p = t.transform.position, s = t.terrainData.size;
            return t.terrainData.GetSteepness((x - p.x) / s.x, (z - p.z) / s.z);
        }

        /// <summary>How much of the ground here is painted with terrain layers whose names hold one of these words (0 to 1).</summary>
        static float LayerWeight(float x, float z, string[] kinds)
        {
            var t = TerrainAt(x, z);
            if (t == null || kinds == null || kinds.Length == 0) return 1f;
            var td = t.terrainData;
            var layers = td.terrainLayers;
            if (layers == null || layers.Length == 0) return 1f;
            Vector3 o = t.transform.position, s = td.size;
            int ax = Mathf.Clamp(Mathf.RoundToInt((x - o.x) / s.x * (td.alphamapWidth - 1)), 0, td.alphamapWidth - 1);
            int az = Mathf.Clamp(Mathf.RoundToInt((z - o.z) / s.z * (td.alphamapHeight - 1)), 0, td.alphamapHeight - 1);
            var a = td.GetAlphamaps(ax, az, 1, 1);
            float w = 0f;
            for (int l = 0; l < layers.Length && l < a.GetLength(2); l++)
            {
                string n = layers[l] != null ? layers[l].name.ToLowerInvariant() : "";
                foreach (var k in kinds) if (n.Contains(k)) { w += a[0, 0, l]; break; }
            }
            return w;
        }

        /// <summary>True when nothing but terrain is at this spot (no building, rock, fence or water above it).</summary>
        static bool Clear(float x, float z, float y)
        {
            var hits = Physics.RaycastAll(new Vector3(x, y + 60f, z), Vector3.down, 64f, ~0, QueryTriggerInteraction.Ignore);
            foreach (var h in hits) if (!(h.collider is TerrainCollider)) return false;
            foreach (var h in Physics.OverlapSphere(new Vector3(x, y + 0.6f, z), 0.9f, ~0, QueryTriggerInteraction.Ignore))
                if (!(h is TerrainCollider)) return false;
            return true;
        }

        /// <summary>Takes the grass and flowers out of a rectangle of terrain detail around a transform.</summary>
        static void ClearDetail(Transform at, float hx, float hz)
        {
            var t = TerrainAt(at.position.x, at.position.z);
            if (t == null || t.terrainData.detailPrototypes.Length == 0) return;
            var td = t.terrainData;
            int res = td.detailResolution;
            Vector3 o = t.transform.position, s = td.size;
            float r = Mathf.Sqrt(hx * hx + hz * hz) + 0.5f;
            int x0 = Mathf.Clamp(Mathf.FloorToInt((at.position.x - r - o.x) / s.x * res), 0, res - 1);
            int x1 = Mathf.Clamp(Mathf.CeilToInt((at.position.x + r - o.x) / s.x * res), 0, res - 1);
            int z0 = Mathf.Clamp(Mathf.FloorToInt((at.position.z - r - o.z) / s.z * res), 0, res - 1);
            int z1 = Mathf.Clamp(Mathf.CeilToInt((at.position.z + r - o.z) / s.z * res), 0, res - 1);
            int w = x1 - x0 + 1, h = z1 - z0 + 1;
            for (int l = 0; l < td.detailPrototypes.Length; l++)
            {
                var d = td.GetDetailLayer(x0, z0, w, h, l);
                for (int rr = 0; rr < h; rr++)
                    for (int c = 0; c < w; c++)
                    {
                        Vector3 wp = o + new Vector3((x0 + c + 0.5f) / res * s.x, 0f, (z0 + rr + 0.5f) / res * s.z);
                        Vector3 lp = at.InverseTransformPoint(wp);
                        if (Mathf.Abs(lp.x) <= hx && Mathf.Abs(lp.z) <= hz) d[rr, c] = 0;
                    }
                td.SetDetailLayer(x0, z0, l, d);
            }
            EditorUtility.SetDirty(td);
        }

        // ------------------------------------------------------------------ farm stand (B82)

        static void BuildStand(Transform root)
        {
            var rot = Quaternion.Euler(0f, StandYaw, 0f);
            // Sit it on the lowest of its four corners and the sign, so no leg floats.
            float y = float.MaxValue;
            foreach (var c in new[] { new Vector3(-1.2f, 0, -0.5f), new Vector3(1.2f, 0, -0.5f), new Vector3(-1.2f, 0, 0.5f), new Vector3(1.2f, 0, 0.5f), new Vector3(-1.75f, 0, 1.25f) })
            {
                Vector3 w = StandAt + rot * c;
                y = Mathf.Min(y, Ground(w.x, w.z));
            }
            var go = Place("FarmStand", new Vector3(StandAt.x, y - 0.02f, StandAt.z), StandYaw, root);
            var stand = go.AddComponent<FarmStand>();
            foreach (var t in go.GetComponentsInChildren<Transform>(true))
            {
                if (t.name == "SignOpen") stand.signOpen = t.gameObject;
                else if (t.name == "SignClosed") stand.signClosed = t.gameObject;
                else if (t.name == "Goods") stand.goods = t.gameObject;
                else if (t.name == "Stand") GameObjectUtility.SetStaticEditorFlags(t.gameObject, StaticEditorFlags.BatchingStatic);
            }
            if (stand.signOpen != null) stand.signOpen.SetActive(false);
            if (stand.goods != null) stand.goods.SetActive(false);
            // Solid counter and the A-frame board; customers stand on the road side.
            var box = go.AddComponent<BoxCollider>();
            box.center = new Vector3(0f, 0.45f, 0f);
            box.size = new Vector3(2.45f, 0.9f, 1.0f);
            var sign = go.AddComponent<BoxCollider>();
            sign.center = new Vector3(-1.75f, 0.7f, 1.25f);
            sign.size = new Vector3(0.9f, 1.4f, 0.5f);
            ClearDetail(go.transform, 1.9f, 1.8f);
            Debug.Log($"[Economy] farm stand at {go.transform.position}");
        }

        // ------------------------------------------------------------------ Rosa's show pen (B46)

        static Vector3 RosaPoint(float lateral, float back)
        {
            // Shop frame: forward is the door side (yaw 157.5), right is its right hand.
            var rot = Quaternion.Euler(0f, RosaYaw, 0f);
            Vector3 p = new Vector3(RosaShop.x, 0f, RosaShop.y) + rot * new Vector3(lateral, 0f, -back);
            p.y = Ground(p.x, p.z);
            return p;
        }

        static void Fence(Transform parent, Vector3 a, Vector3 b, string model = "FenceBoard", float seg = 2.4f)
        {
            float len = Vector3.Distance(new Vector3(a.x, 0, a.z), new Vector3(b.x, 0, b.z));
            int k = Mathf.Max(1, Mathf.RoundToInt(len / seg));
            for (int i = 0; i < k; i++)
            {
                Vector3 p = Vector3.Lerp(a, b, (float)i / k), q = Vector3.Lerp(a, b, (float)(i + 1) / k);
                p.y = Ground(p.x, p.z);
                Vector3 dir = q - p; dir.y = 0f;
                var piece = RanchPiece(model, parent);
                if (piece == null) return;
                // The ranch rail runs from its origin along local -x (RanchSceneBuilder.BuildFence).
                Vector3 right = -dir.normalized;
                piece.transform.SetPositionAndRotation(p, Quaternion.LookRotation(Vector3.Cross(right, Vector3.up), Vector3.up));
                piece.transform.localScale = new Vector3(len / k / seg, 1f, 1f);
                var col = piece.AddComponent<BoxCollider>();
                col.center = new Vector3(-seg / 2f, 0.7f, 0f);
                col.size = new Vector3(seg, 1.4f, 0.22f);
            }
        }

        static void BuildPen(Transform root)
        {
            var pen = new GameObject(RosaPen.PenName).transform;
            pen.SetParent(root, false);
            pen.position = RosaPoint(0f, 8.6f);
            pen.rotation = Quaternion.Euler(0f, RosaYaw, 0f);
            // 12 m along the back of the shop, 5.4 m deep (clear of the porches of the houses behind it).
            Vector3 c0 = RosaPoint(-6f, 5.9f), c1 = RosaPoint(6f, 5.9f), c2 = RosaPoint(6f, 11.3f), c3 = RosaPoint(-6f, 11.3f);
            Fence(pen, c0, c1);
            Fence(pen, c1, c2);
            Fence(pen, c2, c3);
            // The side toward the clock tower lane has the gate (closed: the horses are only on show).
            Vector3 g0 = RosaPoint(-6f, 11.3f), g1 = RosaPoint(-6f, 9.5f), g2 = RosaPoint(-6f, 5.9f);
            Fence(pen, g0, g1);
            var gate = RanchPiece("FenceGate", pen);
            if (gate != null)
            {
                Vector3 dir = g2 - g1; dir.y = 0f;
                gate.transform.SetPositionAndRotation(g1, Quaternion.LookRotation(Vector3.Cross(-dir.normalized, Vector3.up), Vector3.up));
                gate.transform.localScale = new Vector3(dir.magnitude / 3.6f, 1f, 1f);
                var col = gate.AddComponent<BoxCollider>();
                col.center = new Vector3(-1.8f, 0.7f, 0f);
                col.size = new Vector3(3.6f, 1.4f, 0.22f);
            }
            var post = RanchPiece("FencePost", pen);
            if (post != null) post.transform.position = g2;
            var trough = RanchPiece("WaterTrough", pen);
            if (trough != null)
            {
                Vector3 t = RosaPoint(5.0f, 10.4f);
                trough.transform.SetPositionAndRotation(t, Quaternion.Euler(0f, RosaYaw + 90f, 0f));
                var col = trough.AddComponent<BoxCollider>();
                col.center = new Vector3(0f, 0.31f, 0f);
                col.size = new Vector3(1.9f, 0.62f, 0.78f);
                var water = AssetDatabase.LoadAssetAtPath<GameObject>(RanchPrefabs + "TroughWater.prefab");
                if (water != null)
                {
                    var w = (GameObject)PrefabUtility.InstantiatePrefab(water, trough.transform);
                    w.transform.localPosition = new Vector3(0f, 0.2f, 0f);
                }
            }
            // Five slots, two rows, each horse broadside to the shop's back lane and the gate.
            var slots = new[] { (-3.9f, 7.3f, 80f), (0.0f, 7.4f, -100f), (3.6f, 7.2f, 85f), (-2.0f, 9.9f, -80f), (1.8f, 10.0f, 95f) };
            for (int i = 0; i < slots.Length; i++)
            {
                var s = new GameObject("PenSlot" + i).transform;
                s.SetParent(pen, false);
                s.position = RosaPoint(slots[i].Item1, slots[i].Item2);
                s.rotation = Quaternion.Euler(0f, RosaYaw + slots[i].Item3, 0f);
            }
            ClearDetail(pen, 6.2f, 2.9f);
            Debug.Log($"[Economy] Rosa's show pen at {pen.position}");
        }

        // ------------------------------------------------------------------ things to gather (B80)

        static void BuildGathering(Transform root)
        {
            var holder = new GameObject("GatherSpots").transform;
            holder.SetParent(root, false);
            int id = 1, placed = 0;
            // (item, model, center x, z, radius, count, amount, seed, ground, inner radius kept clear)
            // New areas go at the END: spot ids number in order, and the saved picked-day keys use them.
            // Ground kinds are terrain layer names (World/Editor/WorldBuilder.LayerArt); shells only on the sand.
            string[] forest = { "forest" }, wooded = { "forest", "meadow", "grass", "field" }, sand = { "beach", "sand" }, any = null, meadow = { "meadow", "grass", "field" };
            var areas = new (string item, string model, float x, float z, float r, int n, int amount, int seed, string[] ground, float inner)[]
            {
                ("wood", "GatherFirewood", -420f, 1450f, 75f, 10, 2, 11, forest, 0f),
                ("herb", "GatherHerbs", -420f, 1450f, 70f, 8, 1, 12, any, 0f),
                ("mushroom", "GatherMushrooms", -420f, 1450f, 70f, 7, 1, 13, forest, 0f),
                ("wood", "GatherFirewood", 1750f, 1500f, 70f, 6, 2, 21, forest, 0f),
                ("mushroom", "GatherMushrooms", 1750f, 1500f, 70f, 7, 1, 22, forest, 0f),
                ("shell", "GatherShells", -516f, -432f, 170f, 10, 1, 31, sand, 0f),
                ("crystal", "GatherCrystals", -1055f, 1930f, 26f, 4, 1, 41, any, 0f),
                ("crystal", "GatherCrystals", 2150f, 2050f, 42f, 7, 1, 42, any, 0f),
                ("herb", "GatherHerbs", 0f, 0f, 170f, 8, 1, 51, meadow, 70f),   // meadows around the ranch
                // B421: more close to home, around town and along the road between them.
                ("flower", "GatherFlowers", 0f, 0f, 200f, 10, 1, 61, meadow, 60f),
                ("stone", "GatherStones", 0f, 0f, 220f, 8, 2, 62, meadow, 60f),
                ("wood", "GatherFirewood", 0f, 0f, 260f, 8, 2, 63, wooded, 60f),
                ("mushroom", "GatherMushrooms", 0f, 0f, 260f, 6, 1, 64, wooded, 60f),
                ("flower", "GatherFlowers", 440f, 30f, 190f, 8, 1, 65, meadow, 80f),
                ("herb", "GatherHerbs", 440f, 30f, 190f, 8, 1, 66, meadow, 80f),
                ("stone", "GatherStones", 440f, 30f, 200f, 6, 2, 67, meadow, 80f),
                ("wood", "GatherFirewood", 440f, 30f, 260f, 6, 2, 68, wooded, 90f),
                ("flower", "GatherFlowers", 150f, 12f, 50f, 4, 1, 71, meadow, 0f),
                ("stone", "GatherStones", 260f, 20f, 50f, 4, 2, 72, meadow, 0f),
                ("herb", "GatherHerbs", 350f, 26f, 45f, 3, 1, 73, meadow, 0f),
                ("shell", "GatherShells", -516f, -432f, 170f, 6, 1, 74, sand, 0f),
            };
            foreach (var a in areas)
            {
                var rng = new System.Random(a.seed);
                int got = 0;
                for (int tries = 0; tries < a.n * 80 && got < a.n; tries++)
                {
                    double ang = rng.NextDouble() * Math.PI * 2, rr = Math.Sqrt(rng.NextDouble()) * a.r;
                    if (rr < a.inner) continue;
                    float x = a.x + (float)(Math.Cos(ang) * rr), z = a.z + (float)(Math.Sin(ang) * rr);
                    if (TerrainAt(x, z) == null || Slope(x, z) > 24f) continue;
                    if (a.ground != null && LayerWeight(x, z, a.ground) < (tries < a.n * 20 ? 0.5f : 0.25f)) continue;
                    float y = Ground(x, z);
                    if (!Clear(x, z, y)) continue;
                    var go = Place(a.model, new Vector3(x, y - 0.02f, z), (float)(rng.NextDouble() * 360.0), holder, $"Gather {a.item} {id}");
                    var spot = go.AddComponent<GatherSpot>();
                    spot.item = a.item;
                    spot.id = id;
                    spot.amount = a.amount;
                    // Rare gems (B422): the gem mine's rocks, the cave's crystals, now and then a pearl in a shell.
                    spot.mine = a.item == "crystal" && a.x > 2000f;
                    spot.gemChance = spot.mine ? 0.35f : a.item == "crystal" ? 0.12f : a.item == "shell" ? 0.04f : 0f;
                    if (a.item == "herb" || a.item == "mushroom" || a.item == "shell" || a.item == "stone") ClearDetail(go.transform, 0.45f, 0.45f);
                    if (a.item == "flower") ClearDetail(go.transform, 0.8f, 0.8f);
                    id++;
                    got++;
                }
                placed += got;
                if (got < a.n) Debug.LogWarning($"[Economy] only {got} of {a.n} {a.item} spots fit near ({a.x}, {a.z})");
            }
            Debug.Log($"[Economy] gather spots placed: {placed}");
        }

        // ------------------------------------------------------------------ practice jumps (B420)

        /// <summary>Three more schooling fences in the home paddock, copies of the paddock's own jump. Built hidden in
        /// plain sight: Economy.Kit turns their renderers and colliders off until Mark's "Practice jumps" is bought
        /// (they stay active so every horse's jump code knows their rails from the start).</summary>
        static void BuildPracticeJumps(Transform root)
        {
            RanchJump src = null;
            float best = 15f * 15f;
            foreach (var j in UnityEngine.Object.FindObjectsByType<RanchJump>(FindObjectsSortMode.None))
            {
                float d = (new Vector2(j.transform.position.x, j.transform.position.z) - new Vector2(-21f, -6.5f)).sqrMagnitude;
                if (d < best) { best = d; src = j; }
            }
            if (src == null) { Debug.LogWarning("[Economy] no paddock jump to copy"); return; }
            var holder = new GameObject("PracticeJumps").transform;
            holder.SetParent(root, false);
            // World x and z are the layout's negated (RanchSceneBuilder.B2U). Clear of the drive to the barn and the
            // paddock's own two jumps, at world (-21, -6.5) and (-26.5, -17).
            var at = new[] { (-14.5f, -11f, -10f), (-21.5f, -27f, -70f), (-31f, -24f, -150f) };
            int i = 0;
            foreach (var (x, z, yaw) in at)
            {
                var go = UnityEngine.Object.Instantiate(src.gameObject, holder);
                go.name = "PracticeJump" + (++i);
                float dy = src.transform.position.y - Ground(src.transform.position.x, src.transform.position.z);
                go.transform.SetPositionAndRotation(new Vector3(x, Ground(x, z) + dy, z), Quaternion.Euler(0f, yaw, 0f));
                ClearDetail(go.transform, 2.4f, 0.8f);
            }
            Debug.Log("[Economy] practice jumps: " + i);
        }

        // ------------------------------------------------------------------ CI stills

        /// <summary>economy-stand-{wide,close}-{before,after}.png (stand hidden, then open with goods out),
        /// economy-stand-closed.png, economy-pen-{before,after}.png (Rosa's pen empty, then with horses on show) and
        /// economy-gather-&lt;item&gt;.png (one of each thing to gather where it lies).</summary>
        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            if (cam == null) return;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            try
            {
                var stand = UnityEngine.Object.FindFirstObjectByType<FarmStand>();
                if (stand != null)
                {
                    var t = stand.transform;
                    var views = new[]
                    {
                        ("wide", t.TransformPoint(new Vector3(3.4f, 2.4f, 8.5f)), t.TransformPoint(new Vector3(-0.4f, 1.0f, 0f))),
                        ("close", t.TransformPoint(new Vector3(1.4f, 1.7f, 3.6f)), t.TransformPoint(new Vector3(-0.5f, 1.0f, 0f))),
                    };
                    foreach (var v in views)
                    {
                        cam.transform.position = v.Item2;
                        cam.transform.LookAt(v.Item3);
                        stand.gameObject.SetActive(false);
                        render(cam, Path.Combine(dir, $"economy-stand-{v.Item1}-before.png"));
                        stand.gameObject.SetActive(true);
                        stand.Show(true, true);
                        render(cam, Path.Combine(dir, $"economy-stand-{v.Item1}-after.png"));
                        if (v.Item1 == "close")
                        {
                            stand.Show(false, false);
                            render(cam, Path.Combine(dir, "economy-stand-closed.png"));
                        }
                    }
                    stand.Show(false, false);
                }
            }
            catch (Exception e) { Debug.LogWarning("[Economy] stand shots failed: " + e); }
            try { PenShots(dir, render, cam); }
            catch (Exception e) { Debug.LogWarning("[Economy] pen shots failed: " + e); }
            try { GatherShots(dir, render, cam); }
            catch (Exception e) { Debug.LogWarning("[Economy] gather shots failed: " + e); }
            try { PracticeShots(dir, render, cam); }
            catch (Exception e) { Debug.LogWarning("[Economy] practice jump shots failed: " + e); }
            cam.transform.SetPositionAndRotation(keepPos, keepRot);
        }

        static void PenShots(string dir, Action<Camera, string> render, Camera cam)
        {
            var pen = GameObject.Find(RosaPen.PenName);
            if (pen == null) return;
            var p = pen.transform;
            // From the clock-tower side, over the gate, looking into the pen.
            Vector3 eye = p.TransformPoint(new Vector3(-12.5f, 3.2f, 1.5f)), look = p.TransformPoint(new Vector3(0f, 0.9f, 0f));
            cam.transform.position = eye;
            cam.transform.LookAt(look);
            render(cam, Path.Combine(dir, "economy-pen-before.png"));
            var made = new List<GameObject>();
            string[] breeds = { "Quarter Horse", "Arabian", "Appaloosa", "Thoroughbred", "Friesian" };
            try
            {
                for (int i = 0; i < 5; i++)
                {
                    var slot = p.Find("PenSlot" + i);
                    var src = Backlog.HorseDealer.Template(breeds[i]) ?? Backlog.HorseDealer.Template("Mustang");
                    if (slot == null || src == null) continue;
                    var go = RosaPen.MakeDisplay(src, i, slot, "ShotHorse" + i);
                    if (go != null) made.Add(go);
                }
                render(cam, Path.Combine(dir, "economy-pen-after.png"));
                cam.transform.position = p.TransformPoint(new Vector3(-7.2f, 1.7f, -2.5f));
                cam.transform.LookAt(p.TransformPoint(new Vector3(0.5f, 1.0f, 0.4f)));
                render(cam, Path.Combine(dir, "economy-pen-close.png"));
            }
            finally { foreach (var g in made) UnityEngine.Object.DestroyImmediate(g); }
        }

        static void PracticeShots(string dir, Action<Camera, string> render, Camera cam)
        {
            var go = GameObject.Find("PracticeJumps");
            if (go == null) return;
            cam.transform.position = new Vector3(-4f, Ground(-4f, -2f) + 3.4f, -2f);
            cam.transform.LookAt(new Vector3(-22f, Ground(-22f, -18f) + 0.6f, -18f));
            var rs = go.GetComponentsInChildren<Renderer>(true);
            foreach (var r in rs) r.enabled = false;
            render(cam, Path.Combine(dir, "economy-practice-before.png"));
            foreach (var r in rs) r.enabled = true;
            render(cam, Path.Combine(dir, "economy-practice-after.png"));
        }

        static void GatherShots(string dir, Action<Camera, string> render, Camera cam)
        {
            var done = new HashSet<string>();
            foreach (var s in UnityEngine.Object.FindObjectsByType<GatherSpot>(FindObjectsSortMode.InstanceID))
            {
                if (!done.Add(s.item)) continue;
                var t = s.transform;
                float d = s.item == "wood" ? 2.6f : s.item == "crystal" || s.item == "flower" ? 2.0f : 1.4f;
                Vector3 eye = t.position + new Vector3(d * 0.7f, d * 0.55f, -d * 0.7f);
                cam.transform.position = eye;
                cam.transform.LookAt(t.position + Vector3.up * 0.12f);
                render(cam, Path.Combine(dir, $"economy-gather-{s.item}.png"));
            }
        }
    }
}
