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
    ///   the two town horse barns (B424, B425): Rosa's sale barn and Juan's stud barn take the place of their
    ///   shop houses, with stall slots where the horses on show stand (Economy.RosaPen, Economy.StudBarn);
    ///   the things to gather in the world (B80): firewood, herbs and mushrooms in the forests, shells on the
    ///   beach, crystals at the cave and the gem mine, and herbs in the meadows around the ranch.
    /// Models come from Assets/Economy/Art (Tools/blender/build_economy.py) with materials from its materials.json.
    /// Also writes CI stills (Shots), called by RanchBuild after the other stills.
    /// </summary>
    public static partial class EconomyBuild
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
        [Serializable] class BarnSlot { public float x, z; }
        [Serializable] class BarnBox { public float[] c, s; public string n; }
        [Serializable] class BarnSpec { public string model; public float width, depth; public BarnSlot[] slots; public BarnBox[] boxes; }
        [Serializable] class BarnFile { public MatSpec[] materials; public BarnSpec[] barns; }
        public const string OldShops = "EconomyOldShops";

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
            foreach (string more in new[] { "/stone_materials.json", "/dive_materials.json", "/divekit_materials.json", "/wreck_materials.json" })      // copper and quarry stone (B1682, B1691), finds on the sea bed (B1524) and in the Sunken Ship (B1536)
                if (File.Exists(Path.GetFullPath(Art + more)))
                    foreach (var m in JsonUtility.FromJson<MatFile>(File.ReadAllText(Path.GetFullPath(Art + more))).materials)
                        Mats[m.name] = MakeMaterial(m);
            terrains = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsSortMode.None);
            Physics.SyncTransforms();
            var root = new GameObject("Economy").transform;
            root.SetParent(world, true);
            try { BuildStand(root); } catch (Exception e) { Debug.LogWarning("[Economy] farm stand skipped: " + e); }
            try { BuildBarns(root); } catch (Exception e) { Debug.LogWarning("[Economy] town barns skipped: " + e); }
            try { BuildGathering(root); } catch (Exception e) { Debug.LogWarning("[Economy] gathering skipped: " + e); }
            try { BuildVineyard(root); } catch (Exception e) { Debug.LogWarning("[Economy] vineyard grapes skipped: " + e); }
            try { BuildDiveSites(world); } catch (Exception e) { Debug.LogWarning("[Economy] dive sites skipped: " + e); }
            try { BuildWreck(world); } catch (Exception e) { Debug.LogWarning("[Economy] sunken ship skipped: " + e); }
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
            foreach (var c in new[] { new Vector3(-1.2f, 0, -0.5f), new Vector3(1.2f, 0, -0.5f), new Vector3(-1.2f, 0, 0.5f), new Vector3(1.2f, 0, 0.5f), new Vector3(1.75f, 0, 1.25f) })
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
            // What lies on the counter is what is for sale (B1930): the found things as the models they are gathered as.
            var wares = new (string id, string model)[]
            {
                ("crystal", "GatherCrystals"), ("granite", "GatherGranite"), ("slate", "GatherSlate"), ("limestone", "GatherLimestone"), ("flint", "GatherFlint"),
                ("copper", "GatherCopper"), ("stone", "GatherStones"), ("wood", "GatherFirewood"), ("herb", "GatherHerbs"), ("mushroom", "GatherMushrooms"),
                ("shell", "GatherShells"), ("flower", "GatherFlowers"), ("seaweed", "DiveSeaweed"), ("kelp", "DiveKelp1"), ("sanddollar", "DiveSandDollar"),
                ("seaglass", "DiveSeaGlass"), ("oldcoin", "DiveCoins"), ("redcoral", "DiveRedCoral"), ("pearl", "DivePearl"), ("blackpearl", "DiveBlackPearl"),
                ("aquamarine", "DiveAquamarine"), ("seaopal", "DiveOpal"), ("brass", "WreckBrass"), ("china", "WreckChina"), ("silk", "WreckSilk"),
            };
            var wareIds = new List<string>();
            var wareModels = new List<GameObject>();
            var shelf = new GameObject("Wares").transform;
            shelf.SetParent(go.transform, false);
            foreach (var (id, model) in wares)
            {
                if (!File.Exists(Path.GetFullPath($"{Art}/Models/{model}.fbx"))) { Debug.LogWarning("[Economy] farm stand: no model " + model); continue; }
                var ware = Place(model, go.transform.position, 0f, shelf, "Ware_" + id);
                foreach (var c in ware.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
                ware.SetActive(false);
                wareIds.Add(id);
                wareModels.Add(ware);
            }
            stand.wareIds = wareIds.ToArray();
            stand.wareModels = wareModels.ToArray();
            // Solid counter and the A-frame board; customers stand on the road side.
            var box = go.AddComponent<BoxCollider>();
            box.center = new Vector3(0f, 0.45f, 0f);
            box.size = new Vector3(2.45f, 0.9f, 1.0f);
            var sign = go.AddComponent<BoxCollider>();
            sign.center = new Vector3(1.75f, 0.7f, 1.25f);   // the model is mirrored left to right on import (B1969)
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

        // ------------------------------------------------------------------ town horse barns (B424, B425)

        static readonly Vector2 Plaza = new Vector2(440f, 30f);

        /// <summary>Nothing on a town barn's walk can be walked through (user, Dec 27, 2026, B1831: "Walking through items at Juan's"):
        /// whatever is drawn there between shin and chest height has to lie in one of the barn's collider boxes. A failure is
        /// logged as "[Economy] solid FAIL" and fails a batch-mode build: add the box to "solid" in build_sale_barns.py.</summary>
        static void CheckSolid(GameObject barn, BarnSpec spec)
        {
            const float Low = 0.25f, High = 1.5f, Slack = 0.12f;
            float walk = spec.depth * 0.5f - 2.3f;                // the stall fronts; the horses' side is shut to people
            int bad = 0, seen = 0;
            Vector3 where = Vector3.zero;
            foreach (var mf in barn.GetComponentsInChildren<MeshFilter>())
            {
                if (mf.sharedMesh == null || mf.sharedMesh.vertexCount == 0) continue;
                using var data = MeshUtility.AcquireReadOnlyMeshData(mf.sharedMesh);
                using var verts = new Unity.Collections.NativeArray<Vector3>(data[0].vertexCount, Unity.Collections.Allocator.TempJob);
                data[0].GetVertices(verts);
                for (int i = 0; i < verts.Length; i++)
                {
                    Vector3 p = barn.transform.InverseTransformPoint(mf.transform.TransformPoint(verts[i]));
                    if (p.y < Low || p.y > High || p.z < walk) continue;
                    seen++;
                    bool held = false;
                    foreach (var b in spec.boxes)
                        if (Mathf.Abs(p.x - b.c[0]) < b.s[0] * 0.5f + Slack && Mathf.Abs(p.y - b.c[1]) < b.s[1] * 0.5f + Slack && Mathf.Abs(p.z - b.c[2]) < b.s[2] * 0.5f + Slack) { held = true; break; }
                    if (!held) { bad++; where = p; }
                }
            }
            Debug.Log($"[Economy] solid check (B1831): {barn.name}, {seen} points on its walk, {bad} in nothing solid");
            if (bad == 0 && seen > 0) return;
            Debug.LogError(seen == 0 ? $"[Economy] solid FAIL {barn.name}: nothing found on its walk" : $"[Economy] solid FAIL {barn.name}: people can walk through what stands at {where} (its own space)");
            if (Application.isBatchMode) global::World.EditorTools.SceneChecks.Fail();
        }

        /// <summary>
        /// Rosa's Horse Sales and Juan's Breeding Barn become barns: the world's shop house (Shop_Rosa, Shop_Juan) and
        /// its hanging sign are taken out of the build (kept inactive and tagged EditorOnly for the before stills) and a
        /// barn from Tools/blender/build_sale_barns.py stands in its place, its covered walk where the shop front
        /// was. Each barn carries horse slots: "RosaShowPen" with PenSlot0-4 (Economy.RosaPen puts the horses for
        /// sale in them) and "JuanStudBarn" with StudSlot0-1 (Economy.StudBarn, Juan's studs). The shopkeeper moves
        /// from behind the old counter to the walk.
        /// </summary>
        static void BuildBarns(Transform root)
        {
            string json = Path.GetFullPath(Art + "/barns.json");
            if (!File.Exists(json)) { Debug.LogWarning("[Economy] no barns.json; town barns skipped"); return; }
            var file = JsonUtility.FromJson<BarnFile>(File.ReadAllText(json));
            foreach (var m in file.materials) Mats[m.name] = MakeMaterial(m);
            var old = new GameObject(OldShops);
            old.transform.SetParent(root, false);
            old.tag = "EditorOnly";
            var all = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsSortMode.None);
            // (shop house, barn model, barn root name, slot name, shopkeeper, where the keeper stands on the walk: x, z)
            var jobs = new[]
            {
                ("Shop_Rosa", "SaleBarnRosa", RosaPen.PenName, "PenSlot", "Townsfolk_Rosa", -5.5f, 2.75f),
                ("Shop_Juan", "StudBarnJuan", StudBarn.BarnName, "StudSlot", "Townsfolk_Juan", -0.9f, 2.7f),
            };
            foreach (var (shopName, model, rootName, slotName, keeper, kx, kz) in jobs)
            {
                var spec = Array.Find(file.barns, b => b.model == model);
                Transform shop = null;
                foreach (var t in all) if (t != null && t.name == shopName && t.parent != null && t.parent.name == "Places") { shop = t; break; }
                if (spec == null || shop == null) { Debug.LogWarning($"[Economy] {shopName} or {model} not found; barn skipped"); continue; }
                Vector3 at = shop.position;
                float yaw = shop.eulerAngles.y;
                // The shop house was 10 m deep, centered here: its front stood 5 m toward the plaza. The barn's walk
                // edge goes on that line.
                Vector3 fwd = Quaternion.Euler(0f, yaw, 0f) * Vector3.forward;
                Vector3 center = at + fwd * (5f - spec.depth / 2f);
                // The hanging shop sign in front of it goes too.
                foreach (var t in all)
                    if (t != null && t.name == "ShopSignBig" && t.gameObject.activeSelf && (t.position - at).sqrMagnitude < 8f * 8f + 30f) t.SetParent(old.transform, true);
                shop.SetParent(old.transform, true);
                // The barn is wider than the shop it replaces and has no door to shut: after hours its whole walk is closed (B1736).
                foreach (var room in UnityEngine.Object.FindObjectsByType<World.ShopRoom>(FindObjectsSortMode.None))
                {
                    if (!room.name.StartsWith("ShopDoor " + shopName.Substring(5))) continue;
                    room.width = spec.width;
                    room.depth = spec.depth;
                    if (room.shut != null) UnityEngine.Object.DestroyImmediate(room.shut);
                    if (room.swing != null) UnityEngine.Object.DestroyImmediate(room.swing);
                }

                var barn = Place(model, center, yaw, root, rootName);
                foreach (var b in spec.boxes)
                {
                    // A named box is an object of its own: the bench gets its Sit button by its name.
                    var on = barn;
                    if (!string.IsNullOrEmpty(b.n)) { on = new GameObject(b.n); on.transform.SetParent(barn.transform, false); }
                    var col = on.AddComponent<BoxCollider>();
                    col.center = new Vector3(b.c[0], b.c[1], b.c[2]);
                    col.size = new Vector3(b.s[0], b.s[1], b.s[2]);
                }
                CheckSolid(barn, spec);
                foreach (var r in barn.GetComponentsInChildren<Renderer>(true))
                    GameObjectUtility.SetStaticEditorFlags(r.gameObject, StaticEditorFlags.BatchingStatic);
                for (int i = 0; i < spec.slots.Length; i++)
                {
                    var sl = new GameObject(slotName + i).transform;
                    sl.SetParent(barn.transform, false);
                    sl.localPosition = new Vector3(spec.slots[i].x, 0.1f, spec.slots[i].z);
                    // Head to the plaza, turned a little so each horse shows its side.
                    sl.localRotation = Quaternion.Euler(0f, (i % 2 == 0 ? 1f : -1f) * (14f + 5f * (i % 3)), 0f);
                }
                // A warm lamp under the walk roof, like the shop lamps.
                var lampGo = new GameObject("BarnLamp");
                lampGo.transform.SetParent(barn.transform, false);
                lampGo.transform.localPosition = new Vector3(0f, 2.2f, 2.4f);
                var lamp = lampGo.AddComponent<Light>();
                lamp.type = LightType.Point;
                lamp.color = new Color(1f, 0.86f, 0.62f);
                lamp.intensity = 3f;
                lamp.range = 10f;
                lamp.shadows = LightShadows.None;
                foreach (var t in all)
                {
                    if (t == null || t.name != keeper || t.parent == null || t.parent.name != "People") continue;
                    Vector3 kp = barn.transform.TransformPoint(new Vector3(kx, 0.12f, kz));
                    t.SetPositionAndRotation(kp, Quaternion.Euler(0f, yaw, 0f));
                    break;
                }
                Debug.Log($"[Economy] {rootName}: {model} at {center}, {spec.slots.Length} slots");
            }
            old.SetActive(false);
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
                ("shell", "GatherShells", -1669f, 1943f, 170f, 10, 1, 31, sand, 0f),
                ("crystal", "GatherCrystals", -1055f, 1930f, 26f, 4, 1, 41, any, 0f),
                // the gem mine's yard (B1454): these rocks stayed at the mine's old spot, 850 m away, when the world grew
                ("crystal", "GatherCrystals", 2750f, 2650f, 32f, 7, 1, 42, any, 9f),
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
                ("shell", "GatherShells", -1669f, 1943f, 170f, 6, 1, 74, sand, 0f),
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
            placed += PlaceStones(holder);
            Debug.Log($"[Economy] gather spots placed: {placed}");
            // the Gem Mine's yard: its rocks come up in a new place each time (B1890)
            Physics.SyncTransforms();
            var yard = new List<GatherSpot>();
            foreach (var s in holder.GetComponentsInChildren<GatherSpot>(true)) if (s.item == "crystal" && s.mine) yard.Add(s);
            MakeBed(holder, "GemYard", yard, OpenGround(yard, new Vector2(2750f, 2650f), new Vector2(32f, 32f), 9f, 45));
            foreach (var t in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (!t.name.StartsWith("CaveSystem", StringComparison.Ordinal) || (t.parent != null && t.parent.name.StartsWith("CaveSystem", StringComparison.Ordinal))) continue;
                var veins = new List<GatherSpot>(t.GetComponentsInChildren<GatherSpot>(true));
                if (t.name.StartsWith("CaveSystem8", StringComparison.Ordinal))
                    foreach (var s in holder.GetComponentsInChildren<GatherSpot>(true)) if (s.id >= 8200 && s.id < 8300) veins.Add(s);
                if (veins.Count > 0) MakeBed(holder, t.name + "Bed", veins, BesideWalls(veins, t));
            }
        }

        // ------------------------------------------------------------------ random places (B1890)

        static void MakeBed(Transform holder, string name, List<GatherSpot> spots, List<Vector3> places)
        {
            var bed = new GameObject(name).AddComponent<GatherBed>();
            bed.transform.SetParent(holder, false);
            foreach (var s in spots) { places.Add(s.transform.position); s.bed = bed; }
            bed.places = places.ToArray();
            string line = $"[Economy] {name}: {places.Count} places for {spots.Count} finds (B1890)";
            if (places.Count < spots.Count * 2) Debug.LogWarning(line + ", too few to look random"); else Debug.Log(line);
        }

        static bool Apart(List<GatherSpot> spots, List<Vector3> places, Vector3 p, float gap) =>
            !places.Exists(q => (q - p).sqrMagnitude < gap * gap) && !spots.Exists(s => (s.transform.position - p).sqrMagnitude < gap * gap);

        /// <summary>Open ground in a yard: gentle, nothing on it or over it, 3 m from every other place.</summary>
        static List<Vector3> OpenGround(List<GatherSpot> spots, Vector2 at, Vector2 half, float inner, int want)
        {
            var found = new List<Vector3>();
            var rng = new System.Random(1890);
            for (int tries = 0; tries < want * 200 && found.Count < want; tries++)
            {
                double ang = rng.NextDouble() * Math.PI * 2;
                float share = Mathf.Sqrt((float)rng.NextDouble());
                var p = new Vector2((float)Math.Cos(ang) * half.x, (float)Math.Sin(ang) * half.y) * share;
                if (p.magnitude < inner) continue;
                p += at;
                if (TerrainAt(p.x, p.y) == null || Slope(p.x, p.y) > 24f) continue;
                var spot = new Vector3(p.x, Ground(p.x, p.y) - 0.02f, p.y);
                if (!Apart(spots, found, spot, 3f) || !Clear(p.x, p.y, spot.y)) continue;
                found.Add(spot);
            }
            return found;
        }

        /// <summary>A cave's floor along its walls: level rock with the wall close on one side and 2.2 m or more to walk and
        /// ride past on the other, nothing standing there. Looked for around every lantern (CaveLight) of the model.</summary>
        static List<Vector3> BesideWalls(List<GatherSpot> spots, Transform cave)
        {
            var found = new List<Vector3>();
            var rng = new System.Random(8901);
            var lights = new List<Transform>();
            foreach (var t in cave.GetComponentsInChildren<Transform>(true)) if (t.name.StartsWith("CaveLight", StringComparison.Ordinal)) lights.Add(t);
            bool OfCave(Collider c) => c != null && c.transform.IsChildOf(cave);
            foreach (var lamp in lights)
                for (int tries = 0, got = 0; tries < 160 && got < 6; tries++)
                {
                    double ang = rng.NextDouble() * Math.PI * 2;
                    float far = Mathf.Lerp(0.8f, 9f, (float)rng.NextDouble());
                    var dir = new Vector3((float)Math.Cos(ang), 0f, (float)Math.Sin(ang));
                    // never through a wall: the place must be in sight of the lantern
                    if (Physics.Raycast(lamp.position, dir, far, ~0, QueryTriggerInteraction.Ignore)) continue;
                    if (!Physics.Raycast(lamp.position + dir * far, Vector3.down, out RaycastHit floor, 8f, ~0, QueryTriggerInteraction.Ignore)) continue;
                    if (!OfCave(floor.collider) || floor.normal.y < 0.92f) continue;
                    if (!Apart(spots, found, floor.point, 2f)) continue;
                    Vector3 mid = floor.point + Vector3.up * 0.9f;
                    float near = 99f;
                    Vector3 toWall = Vector3.zero;
                    for (int k = 0; k < 16; k++)
                    {
                        var d = Quaternion.Euler(0f, k * 22.5f, 0f) * Vector3.forward;
                        if (Physics.Raycast(mid, d, out RaycastHit w, 2.5f, ~0, QueryTriggerInteraction.Ignore) && w.distance < near) { near = w.distance; toWall = d; }
                    }
                    if (near < 0.75f || near > 1.5f) continue;
                    if (Physics.Raycast(mid, -toWall, 2.8f, ~0, QueryTriggerInteraction.Ignore)) continue;
                    if (Physics.CheckSphere(floor.point + Vector3.up * 0.8f, 0.55f, ~0, QueryTriggerInteraction.Ignore)) continue;
                    found.Add(floor.point - Vector3.up * 0.02f);
                    got++;
                }
            return found;
        }

        /// <summary>Copper in Copper Pond (B1691) and the Old Quarry's stone (B1682). Their ids start at 8000 so they never
        /// move the ids of the areas above, or each other's, whatever is added later.</summary>
        static int PlaceStones(Transform holder)
        {
            // (item, model, center, half size, inner share kept clear, count, shown at once (0 = all), first id, ground heights)
            var beds = new (string item, string model, Vector2 at, Vector2 half, float inner, int n, int roams, int first, float low, float high)[]
            {
                ("copper", "GatherCopper", new Vector2(1993f, 385f), new Vector2(62f, 44f), 0.55f, 28, 7, 8000, 21.4f, 22.7f),      // water at 21.7 m: ankle to shin deep at most, so they show
                ("granite", "GatherGranite", new Vector2(1700f, 3710f), new Vector2(47f, 47f), 0.15f, 7, 0, 8100, -999f, 999f),
                ("limestone", "GatherLimestone", new Vector2(1700f, 3710f), new Vector2(47f, 47f), 0.15f, 7, 0, 8120, -999f, 999f),
                ("slate", "GatherSlate", new Vector2(1700f, 3710f), new Vector2(47f, 47f), 0.15f, 6, 0, 8140, -999f, 999f),
                ("flint", "GatherFlint", new Vector2(1700f, 3710f), new Vector2(47f, 47f), 0.15f, 8, 0, 8160, -999f, 999f),
            };
            int placed = 0;
            var taken = new List<Vector2>();
            foreach (var b in beds)
            {
                var rng = new System.Random(b.first);
                int got = 0;
                for (int tries = 0; tries < b.n * 120 && got < b.n; tries++)
                {
                    double ang = rng.NextDouble() * Math.PI * 2;
                    float share = Mathf.Sqrt(Mathf.Lerp(b.inner * b.inner, 1f, (float)rng.NextDouble()));
                    float yaw = (float)(rng.NextDouble() * 360.0);
                    var p = b.at + new Vector2((float)Math.Cos(ang) * b.half.x, (float)Math.Sin(ang) * b.half.y) * share;
                    if (TerrainAt(p.x, p.y) == null || Slope(p.x, p.y) > 24f) continue;
                    float y = Ground(p.x, p.y);
                    if (y < b.low || y > b.high || taken.Exists(q => (q - p).sqrMagnitude < 9f) || !Clear(p.x, p.y, y)) continue;
                    var go = Place(b.model, new Vector3(p.x, y - 0.02f, p.y), yaw, holder, $"Gather {b.item} {b.first + got}");
                    var spot = go.AddComponent<GatherSpot>();
                    spot.item = b.item;
                    spot.id = b.first + got;
                    spot.roams = b.roams;
                    ClearDetail(go.transform, 0.5f, 0.5f);
                    taken.Add(p);
                    got++;
                }
                placed += got;
                if (got < b.n) Debug.LogWarning($"[Economy] only {got} of {b.n} {b.item} spots fit near ({b.at.x}, {b.at.y})");
            }
            Physics.SyncTransforms();
            var cut = new List<GatherSpot>();
            foreach (var s in holder.GetComponentsInChildren<GatherSpot>(true)) if (s.id >= 8100 && s.id < 8200) cut.Add(s);
            MakeBed(holder, "QuarryYard", cut, OpenGround(cut, new Vector2(1700f, 3710f), new Vector2(47f, 47f), 7f, 90));
            // the cut stone lying in the quarry's gallery (B1679): marks in the CaveSystem8 model, ids from 8200
            string[] kinds = { "granite", "limestone", "slate", "flint" }, shapes = { "GatherGranite", "GatherLimestone", "GatherSlate", "GatherFlint" };
            int inside = 0;
            foreach (var t in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (!t.name.StartsWith("QuarryFind", StringComparison.Ordinal) || !int.TryParse(t.name.Substring(10), out int k)) continue;
                Vector3 p = t.position;
                if (Physics.Raycast(p + Vector3.up * 1.5f, Vector3.down, out RaycastHit hit, 3f, ~0, QueryTriggerInteraction.Ignore)) p = hit.point;
                var spot = Place(shapes[k % 4], p - Vector3.up * 0.02f, t.eulerAngles.y, holder, $"Gather {kinds[k % 4]} {8200 + k}").AddComponent<GatherSpot>();
                spot.item = kinds[k % 4];
                spot.id = 8200 + k;
                spot.amount = 2;
                inside++;
            }
            Debug.Log($"[Economy] cut stone in the Old Quarry's gallery: {inside}");
            return placed + inside;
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
        /// economy-stand-closed.png, the town barn stills (PenShots) and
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
            catch (Exception e) { Debug.LogWarning("[Economy] barn shots failed: " + e); }
            try { GatherShots(dir, render, cam); }
            catch (Exception e) { Debug.LogWarning("[Economy] gather shots failed: " + e); }
            try { DiveShots(dir, render, cam); }
            catch (Exception e) { Debug.LogWarning("[Economy] dive shots failed: " + e); }
            try { PracticeShots(dir, render, cam); }
            catch (Exception e) { Debug.LogWarning("[Economy] practice jump shots failed: " + e); }
            cam.transform.SetPositionAndRotation(keepPos, keepRot);
        }

        /// <summary>economy-rosa-barn-{before,after,close}.png and economy-juan-barn-{before,after}.png: the old shop
        /// house (kept EditorOnly for this), then the barn with horses standing in its stalls.</summary>
        static void PenShots(string dir, Action<Camera, string> render, Camera cam)
        {
            GameObject old = null;
            foreach (var t in Resources.FindObjectsOfTypeAll<Transform>())
                if (t.name == OldShops && t.gameObject.scene.IsValid()) { old = t.gameObject; break; }
            var jobs = new[]
            {
                (RosaPen.PenName, "PenSlot", "rosa", new[] { "Quarter Horse", "Arabian", "Appaloosa", "Thoroughbred", "Friesian" }),
                (StudBarn.BarnName, "StudSlot", "juan", new[] { "Friesian", "Arabian" }),
            };
            foreach (var (rootName, slotName, tag, breeds) in jobs)
            {
                var barn = GameObject.Find(rootName);
                if (barn == null) continue;
                var p = barn.transform;
                cam.transform.position = p.TransformPoint(new Vector3(-6.5f, 3.4f, 17.5f));
                cam.transform.LookAt(p.TransformPoint(new Vector3(0f, 1.9f, 0f)));
                if (old != null)
                {
                    barn.SetActive(false);
                    old.SetActive(true);
                    render(cam, Path.Combine(dir, $"economy-{tag}-barn-before.png"));
                    old.SetActive(false);
                    barn.SetActive(true);
                }
                var made = new List<GameObject>();
                try
                {
                    for (int i = 0; i < breeds.Length; i++)
                    {
                        var slot = p.Find(slotName + i);
                        var src = Backlog.HorseDealer.Template(breeds[i]) ?? Backlog.HorseDealer.Template("Mustang");
                        if (slot == null || src == null) continue;
                        var go = RosaPen.MakeDisplay(src, i, slot, "ShotHorse" + i);
                        if (go != null) made.Add(go);
                    }
                    render(cam, Path.Combine(dir, $"economy-{tag}-barn-after.png"));
                    cam.transform.position = p.TransformPoint(new Vector3(2.5f, 1.75f, 7.2f));
                    cam.transform.LookAt(p.TransformPoint(new Vector3(-1.5f, 1.3f, 0f)));
                    render(cam, Path.Combine(dir, $"economy-{tag}-barn-close.png"));
                }
                finally { foreach (var g in made) UnityEngine.Object.DestroyImmediate(g); }
            }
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
                if (s.transform.position.y < -2f || !done.Add(s.item)) continue;       // the sea bed's have their own stills (DiveShots)
                var t = s.transform;
                float d = s.item == "wood" ? 2.6f : s.item == "crystal" || s.item == "flower" ? 2.0f : 1.4f;
                Vector3 eye = t.position + new Vector3(d * 0.7f, d * 0.55f, -d * 0.7f);
                if (s.item == "grapes") eye = t.position + t.forward * 1.3f + t.right * 0.6f + Vector3.up * 0.25f;     // from the grass between the rows
                cam.transform.position = eye;
                cam.transform.LookAt(t.position + Vector3.up * (s.item == "grapes" ? -0.1f : 0.12f));
                render(cam, Path.Combine(dir, $"economy-gather-{s.item}.png"));
            }
            VineyardShots(dir, render, cam);
        }
    }
}
