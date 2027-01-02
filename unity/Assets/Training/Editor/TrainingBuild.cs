using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEngine;

namespace Training.EditorTools
{
    /// <summary>
    /// Puts the training places into the generated scene (called by RanchSceneBuilder.Build after the world and
    /// the other threads' pieces; backlog B501, B502):
    ///   two small training tracks a short ride east of the ranch, each a dirt oval between white rails with a
    ///   track hand beside the gap (speed sessions);
    ///   the training farm north-east of town: a jump ring with four jumps, a boarded dressage ring, a run-in shed,
    ///   hay and water, and the trainer between the rings (jumping and dressage lessons).
    /// Everything is made from models the world and the ranch already build (rails, boards, jumps, shed, trough,
    /// hay), standing on the ground as it is: the footing is painted with the terrain's path layer, and grass and
    /// trees are taken off it. Also writes CI stills (Shots), called by RanchBuild after the other stills.
    /// </summary>
    public static class TrainingBuild
    {
        const string RanchPrefabs = "Assets/Ranch/Generated/Prefabs/";
        const string TownPrefabs = "Assets/World/Generated/Prefabs/Town_";
        const string PeoplePrefabs = "Assets/People/Prefabs/";
        public const string RootName = "Training";

        // Unity x, z. The tracks are on the ranch's own ground east of the yard, one south and one north of the town
        // road, on open ground with no trees and clear of the road;
        // the farm is on level ground 60 m east of the road that runs north out of town.
        static readonly Vector2 Track1 = new Vector2(206f, -72f), Track2 = new Vector2(107f, 70f), Farm = new Vector2(494f, 200f);
        const float TrackA = 24f, TrackB = 13f, TrackHalfWidth = 4f;     // centerline half-axes and half the width of the dirt

        static Terrain[] terrains;

        public static void AddToScene(Transform world)
        {
            terrains = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsSortMode.None);
            Physics.SyncTransforms();
            var old = GameObject.Find(RootName);
            if (old != null) UnityEngine.Object.DestroyImmediate(old);
            var root = new GameObject(RootName).transform;
            root.SetParent(world, true);
            try { BuildTrack(root, "TrainingTrack1", Track1, 0f, "Walt", "Background_Male_Adult_13"); }
            catch (Exception e) { Debug.LogWarning("[Training] track 1 skipped: " + e); }
            try { BuildTrack(root, "TrainingTrack2", Track2, 0f, "Nell", "Background_Female_Adult_13"); }
            catch (Exception e) { Debug.LogWarning("[Training] track 2 skipped: " + e); }
            try { BuildFarm(root); }
            catch (Exception e) { Debug.LogWarning("[Training] training farm skipped: " + e); }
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
                    if (best == null || t.terrainData.heightmapScale.x < best.terrainData.heightmapScale.x) best = t;   // the finer one where two overlap
            }
            return best;
        }

        static float Ground(float x, float z)
        {
            var t = TerrainAt(x, z);
            return t != null ? t.SampleHeight(new Vector3(x, 0f, z)) + t.transform.position.y : 0f;
        }

        static Vector3 OnGround(Vector3 p) { p.y = Ground(p.x, p.z); return p; }

        static int PathLayer(TerrainData td)
        {
            var layers = td.terrainLayers;
            for (int i = 0; i < layers.Length; i++)
            {
                if (layers[i] == null) continue;
                string n = (layers[i].name + " " + (layers[i].diffuseTexture ? layers[i].diffuseTexture.name : "")).ToLowerInvariant();
                if (n.Contains("path")) return i;
            }
            return -1;
        }

        static void Window(float cx, float cz, float reach, Vector3 o, Vector3 s, int res, out int x0, out int z0, out int w, out int h)
        {
            x0 = Mathf.Clamp(Mathf.FloorToInt((cx - reach - o.x) / s.x * res), 0, res - 1);
            int x1 = Mathf.Clamp(Mathf.CeilToInt((cx + reach - o.x) / s.x * res), 0, res - 1);
            z0 = Mathf.Clamp(Mathf.FloorToInt((cz - reach - o.z) / s.z * res), 0, res - 1);
            int z1 = Mathf.Clamp(Mathf.CeilToInt((cz + reach - o.z) / s.z * res), 0, res - 1);
            w = x1 - x0 + 1;
            h = z1 - z0 + 1;
        }

        /// <summary>
        /// Works over the terrain around a transform: where inside(local point) is above 0 the ground is painted
        /// with the path layer (feathered over the first 1.5 m) and grass goes; trees go where it is above -margin.
        /// </summary>
        static void Footing(Transform at, float reach, Func<Vector3, float> inside, float margin)
        {
            foreach (var t in terrains)
            {
                if (t == null || t.terrainData == null) continue;
                var td = t.terrainData;
                Vector3 o = t.transform.position, s = td.size, c = at.position;
                if (c.x + reach < o.x || c.x - reach > o.x + s.x || c.z + reach < o.z || c.z - reach > o.z + s.z) continue;

                int dirt = PathLayer(td);
                if (dirt >= 0)
                {
                    int res = td.alphamapResolution, layers = td.alphamapLayers;
                    Window(c.x, c.z, reach, o, s, res, out int x0, out int z0, out int w, out int h);
                    if (w > 0 && h > 0)
                    {
                        var a = td.GetAlphamaps(x0, z0, w, h);
                        for (int r = 0; r < h; r++)
                            for (int k = 0; k < w; k++)
                            {
                                Vector3 wp = o + new Vector3((x0 + k + 0.5f) / res * s.x, 0f, (z0 + r + 0.5f) / res * s.z);
                                float ragged = (Mathf.PerlinNoise(wp.x * 0.6f + 11f, wp.z * 0.6f + 7f) - 0.5f) * 0.7f;
                                float m = Mathf.Clamp01((inside(at.InverseTransformPoint(wp)) + ragged) / 1.5f) * 0.9f;
                                if (m <= 0f) continue;
                                for (int l = 0; l < layers; l++) a[r, k, l] = a[r, k, l] * (1f - m) + (l == dirt ? m : 0f);
                            }
                        td.SetAlphamaps(x0, z0, a);
                    }
                }
                else Debug.LogWarning("[Training] no path layer on " + t.name + "; footing not painted");

                if (td.detailPrototypes.Length > 0)
                {
                    int res = td.detailResolution;
                    Window(c.x, c.z, reach, o, s, res, out int x0, out int z0, out int w, out int h);
                    for (int l = 0; l < td.detailPrototypes.Length && w > 0 && h > 0; l++)
                    {
                        var d = td.GetDetailLayer(x0, z0, w, h, l);
                        for (int r = 0; r < h; r++)
                            for (int k = 0; k < w; k++)
                            {
                                Vector3 wp = o + new Vector3((x0 + k + 0.5f) / res * s.x, 0f, (z0 + r + 0.5f) / res * s.z);
                                if (inside(at.InverseTransformPoint(wp)) > -0.3f) d[r, k] = 0;
                            }
                        td.SetDetailLayer(x0, z0, l, d);
                    }
                }

                var trees = td.treeInstances;
                if (trees != null && trees.Length > 0)
                {
                    var keep = new List<TreeInstance>(trees.Length);
                    foreach (var tr in trees)
                    {
                        Vector3 wp = o + new Vector3(tr.position.x * s.x, 0f, tr.position.z * s.z);
                        if (inside(at.InverseTransformPoint(wp)) > -margin) continue;
                        keep.Add(tr);
                    }
                    if (keep.Count != trees.Length)
                    {
                        Debug.Log($"[Training] {trees.Length - keep.Count} trees cleared at {at.name}");
                        td.SetTreeInstances(keep.ToArray(), true);
                    }
                }
                EditorUtility.SetDirty(td);
            }
        }

        // ------------------------------------------------------------------ pieces

        static GameObject Load(string path)
        {
            var p = AssetDatabase.LoadAssetAtPath<GameObject>(path);
            if (p == null) Debug.LogWarning("[Training] prefab missing: " + path);
            return p;
        }

        /// <summary>A world town model (rail, board, jump, shed) with box or mesh colliders, standing on the ground.</summary>
        static GameObject Town(string model, Vector3 at, float yaw, Transform parent, float lengthScale = 1f, bool meshCollider = false, bool collide = true)
        {
            // a model nothing in the world has used yet (the track's gate and poles) is made ready here
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>(TownPrefabs + model + ".prefab");
            if (prefab == null) prefab = World.EditorTools.WorldTown.PrefabFor(model);
            if (prefab == null) return null;
            var holder = new GameObject(model).transform;
            holder.SetParent(parent, false);
            holder.SetPositionAndRotation(OnGround(at), Quaternion.Euler(0f, yaw, 0f));
            holder.localScale = new Vector3(lengthScale, 1f, 1f);
            var inst = (GameObject)PrefabUtility.InstantiatePrefab(prefab, holder);
            inst.transform.localPosition = Vector3.zero;
            inst.transform.localRotation = Quaternion.identity;
            foreach (var mf in inst.GetComponentsInChildren<MeshFilter>(true))
            {
                if (mf.sharedMesh == null) continue;
                GameObjectUtility.SetStaticEditorFlags(mf.gameObject, StaticEditorFlags.BatchingStatic);
                if (!collide) continue;
                if (meshCollider) mf.gameObject.AddComponent<MeshCollider>().sharedMesh = mf.sharedMesh;
                else
                {
                    var box = mf.gameObject.AddComponent<BoxCollider>();
                    box.center = mf.sharedMesh.bounds.center;
                    box.size = mf.sharedMesh.bounds.size;
                }
            }
            return holder.gameObject;
        }

        /// <summary>A jump the horse takes by itself: the ranch's jump marker with a rail-sized collider (as the show ring's).</summary>
        static void Jump(string model, Vector3 at, float yaw, Transform parent)
        {
            var go = Town(model, at, yaw, parent, 1f, false, false);
            if (go == null) return;
            var rail = go.AddComponent<BoxCollider>();
            rail.center = new Vector3(0f, 0.39f, 0f);
            rail.size = new Vector3(3.3f, 0.78f, 0.14f);
            go.AddComponent<Ranch.RanchJump>();
        }

        static GameObject RanchPiece(string model, Vector3 at, float yaw, Transform parent, Vector3 boxCenter, Vector3 boxSize)
        {
            var prefab = Load(RanchPrefabs + model + ".prefab");
            if (prefab == null) return null;
            var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, parent);
            go.transform.SetPositionAndRotation(OnGround(at), Quaternion.Euler(0f, yaw, 0f));
            if (boxSize.x > 0f)
            {
                var col = go.AddComponent<BoxCollider>();
                col.center = boxCenter;
                col.size = boxSize;
            }
            else
                foreach (var mf in go.GetComponentsInChildren<MeshFilter>(true))
                {
                    if (mf.sharedMesh == null) continue;
                    var box = mf.gameObject.AddComponent<BoxCollider>();
                    box.center = mf.sharedMesh.bounds.center;
                    box.size = mf.sharedMesh.bounds.size;
                }
            return go;
        }

        /// <summary>The country's stack of hay bales (B1984: the ranch's own was five plain boxes), solid where its bales are.</summary>
        static void Hay(Vector3 at, float yaw, Transform parent)
        {
            var go = Town("HayStack", at, yaw, parent, 1f, false, false);
            if (go == null) return;
            go.transform.localScale = Vector3.one * 0.85f;
            var box = go.AddComponent<BoxCollider>();
            box.center = new Vector3(0f, 0.53f, 0f);
            box.size = new Vector3(3.9f, 1.06f, 1.04f);
        }

        /// <summary>One length of rail from a to b (world x, z) that runs with the ground: both its ends at the height of the
        /// ground there, so it meets the next length on their post. Laid level, a track on a slope had rails like stairs (B2286).</summary>
        static GameObject Rail(string model, float seg, Vector2 a, Vector2 b, Transform parent)
        {
            Vector2 m = (a + b) * 0.5f, d = b - a;
            Vector3 p0 = OnGround(new Vector3(a.x, 0f, a.y)), p1 = OnGround(new Vector3(b.x, 0f, b.y));
            float flat = d.magnitude, rise = p1.y - p0.y;
            var go = Town(model, new Vector3(m.x, 0f, m.y), 0f, parent, Mathf.Sqrt(flat * flat + rise * rise) / seg);
            if (go == null) return null;
            go.transform.SetPositionAndRotation((p0 + p1) * 0.5f,
                Quaternion.Euler(0f, Mathf.Atan2(d.x, d.y) * Mathf.Rad2Deg - 90f, 0f) * Quaternion.Euler(0f, 0f, Mathf.Atan2(rise, flat) * Mathf.Rad2Deg));
            return go;
        }

        /// <summary>A line of rails or boards from a to b (world x, z), each piece running with the ground.
        /// Pieces run along their local X and are seg meters long; a gap is left between two distances from a.</summary>
        static void Line(Transform parent, string model, float seg, Vector2 a, Vector2 b, float gapFrom = -1f, float gapTo = -1f)
        {
            float len = Vector2.Distance(a, b);
            int n = Mathf.Max(1, Mathf.RoundToInt(len / seg));
            Vector2 u = (b - a) / len;
            for (int i = 0; i < n; i++)
            {
                float t = (i + 0.5f) * len / n;
                if (gapFrom >= 0f && t >= gapFrom && t <= gapTo) continue;
                Rail(model, seg, a + u * (i * len / n), a + u * ((i + 1) * len / n), parent);
            }
        }

        static int vergeAt;

        /// <summary>The grass left standing under a length of rail (B2579), a little to the left of the way from a to b: 3 m strips that
        /// run with the ground, every fourth one with wildflowers, now and then one missing. Nothing to bump into, and not drawn
        /// from farther than about 90 m.</summary>
        static void Verge(Transform parent, Vector2 a, Vector2 b, float left = 0.22f)
        {
            vergeAt++;
            if (vergeAt % 9 == 5) return;
            Vector2 u = (b - a).normalized, off = new Vector2(-u.y, u.x) * left;
            bool turned = vergeAt % 2 == 0;
            var go = Rail(vergeAt % 4 == 0 ? "RailGrassB" : "RailGrass", 3f, (turned ? b : a) + off, (turned ? a : b) + off, parent);
            if (go == null) return;
            foreach (var c in go.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
            var drawn = go.GetComponentsInChildren<MeshRenderer>(true);
            foreach (var r in drawn) r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            if (go.GetComponentInChildren<LODGroup>(true) != null) return;
            var lod = go.AddComponent<LODGroup>();
            lod.SetLODs(new[] { new LOD(0.03f, drawn) });
            lod.RecalculateBounds();
        }

        static void VergeLine(Transform parent, Vector2 a, Vector2 b, float gapFrom = -1f, float gapTo = -1f)
        {
            float len = Vector2.Distance(a, b);
            int n = Mathf.Max(1, Mathf.RoundToInt(len / 3f));
            for (int i = 0; i < n; i++)
            {
                float mid = (i + 0.5f) * len / n;
                if (gapFrom < 0f || mid < gapFrom || mid > gapTo) Verge(parent, Vector2.Lerp(a, b, (float)i / n), Vector2.Lerp(a, b, (i + 1f) / n));
            }
        }

        // ------------------------------------------------------------------ harrowed footing (B2224)

        const float WearAcross = 8f, WearAlong = 16f, WearLift = 0.025f;

        /// <summary>The harrow's furrows and the horses' prints round a track, over the painted dirt (track_wear.py).</summary>
        static void WearRing(Transform t, string name)
        {
            const float half = TrackHalfWidth - 0.45f;
            const int cols = 6;
            float round = 2f * Mathf.PI * Mathf.Sqrt((TrackA * TrackA + TrackB * TrackB) / 2f);
            int rows = Mathf.RoundToInt(round / 1.1f);
            float repeats = Mathf.Max(1f, Mathf.Round(round / WearAlong));                          // whole, so the two ends meet
            WearSheet(t, name, rows, cols, (r, c) =>
            {
                float a = 2f * Mathf.PI * r / rows, off = -half + 2f * half * c / cols;
                return (new Vector2((TrackA + off) * Mathf.Cos(a), (TrackB + off) * Mathf.Sin(a)), new Vector2((off + half) / WearAcross, repeats * r / rows),
                    c == 0 || c == cols ? 0f : 1f);
            });
        }

        static void WearRect(Transform t, string name, float x0, float x1, float z0, float z1)
        {
            int cols = Mathf.CeilToInt((x1 - x0) / 1.2f), rows = Mathf.CeilToInt((z1 - z0) / 1.2f);
            WearSheet(t, name, rows, cols, (r, c) =>
            {
                float x = Mathf.Lerp(x0, x1, (float)c / cols), z = Mathf.Lerp(z0, z1, (float)r / rows);
                return (new Vector2(x, z), new Vector2((x - x0) / WearAcross, (z - z0) / WearAlong), c == 0 || c == cols || r == 0 || r == rows ? 0f : 1f);
            });
        }

        /// <summary>A sheet on the ground from rows and columns of (local x and z, picture spot, strength). Seen from above:
        /// columns run to the right of the rows' way.</summary>
        static void WearSheet(Transform t, string name, int rows, int cols, Func<int, int, (Vector2, Vector2, float)> at)
        {
            const string gen = "Assets/World/Generated";
            var shader = Shader.Find("World/StreetWear");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/World/Art/Textures/track_wear.png");
            if (shader == null || picture == null) { Debug.LogWarning($"[Training] footing left plain: shader {shader != null}, picture {picture != null}"); return; }
            if (!AssetDatabase.IsValidFolder(gen + "/Training")) AssetDatabase.CreateFolder(gen, "Training");
            string matPath = gen + "/Training/TrackWear.mat";
            var mat = AssetDatabase.LoadAssetAtPath<Material>(matPath);
            if (mat == null) { mat = new Material(shader) { name = "TrackWear" }; AssetDatabase.CreateAsset(mat, matPath); }
            mat.SetTexture("_BaseMap", picture);
            EditorUtility.SetDirty(mat);

            var v = new List<Vector3>();
            var uv = new List<Vector2>();
            var col = new List<Color>();
            var tris = new List<int>();
            for (int r = 0; r <= rows; r++)
                for (int c = 0; c <= cols; c++)
                {
                    var (p, pic, strong) = at(r, c);
                    Vector3 w = At(t, p.x, p.y) + Vector3.up * WearLift;
                    v.Add(t.InverseTransformPoint(w));
                    uv.Add(pic);
                    col.Add(new Color(0.5f, 0.5f, 0.5f, strong * Dirt(w)));      // the harrow leaves no furrows in the grass along the rails (build 3770)
                }
            for (int r = 0; r < rows; r++)
                for (int c = 0; c < cols; c++)
                {
                    int k = r * (cols + 1) + c, up = k + cols + 1;
                    tris.Add(k); tris.Add(up); tris.Add(k + 1);
                    tris.Add(k + 1); tris.Add(up); tris.Add(up + 1);
                }
            var mesh = new Mesh { name = "TrackWear_" + name };
            mesh.SetVertices(v); mesh.SetUVs(0, uv); mesh.SetColors(col); mesh.SetTriangles(tris, 0);
            mesh.RecalculateBounds();
            string path = $"{gen}/Training/TrackWear_{name}.asset";
            AssetDatabase.DeleteAsset(path);
            AssetDatabase.CreateAsset(mesh, path);
            var go = new GameObject("TrackWear_" + name);
            go.transform.SetParent(t, false);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            mr.receiveShadows = false;
            mr.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
            mr.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
        }

        /// <summary>How much of the ground at a spot is painted dirt: 0 where grass shows through it, 1 on bare footing.</summary>
        static float Dirt(Vector3 w)
        {
            foreach (var t in terrains)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 o = t.transform.position, s = t.terrainData.size;
                float u = (w.x - o.x) / s.x, v = (w.z - o.z) / s.z;
                if (u < 0f || v < 0f || u >= 1f || v >= 1f) continue;
                int dirt = PathLayer(t.terrainData), res = t.terrainData.alphamapResolution;
                if (dirt < 0) return 1f;
                // between the centers of four cells, as the ground itself is drawn
                float x = Mathf.Clamp(u * res - 0.5f, 0f, res - 1.001f), z = Mathf.Clamp(v * res - 0.5f, 0f, res - 1.001f);
                int i = Mathf.Min((int)x, res - 2), j = Mathf.Min((int)z, res - 2);
                var a = t.terrainData.GetAlphamaps(i, j, 2, 2);
                float share = Mathf.Lerp(Mathf.Lerp(a[0, 0, dirt], a[0, 1, dirt], x - i), Mathf.Lerp(a[1, 0, dirt], a[1, 1, dirt], x - i), z - j);
                return Mathf.SmoothStep(0f, 1f, (share - 0.45f) / 0.35f);
            }
            return 1f;
        }

        static Vector2 XZ(Transform t, float lx, float lz)
        {
            Vector3 p = t.TransformPoint(new Vector3(lx, 0f, lz));
            return new Vector2(p.x, p.z);
        }

        static Vector3 At(Transform t, float lx, float lz) => OnGround(t.TransformPoint(new Vector3(lx, 0f, lz)));

        static GameObject Person(Transform parent, string prefabName, string name, Vector3 at, float yaw)
        {
            try { People.EditorTools.PeopleBuilder.EnsureBuilt(); } catch (Exception e) { Debug.LogWarning("[Training] people not built: " + e.Message); }
            var prefab = Load(PeoplePrefabs + prefabName + ".prefab");
            if (prefab == null) return null;
            var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, parent);
            go.name = "Trainer_" + name;
            go.transform.SetPositionAndRotation(OnGround(at), Quaternion.Euler(0f, yaw, 0f));
            var cap = go.AddComponent<CapsuleCollider>();
            cap.center = new Vector3(0f, 0.88f, 0f);
            cap.height = 1.76f;
            cap.radius = 0.26f;
            var info = go.GetComponent<People.PersonInfo>();
            if (info == null) info = go.AddComponent<People.PersonInfo>();
            info.displayName = name;
            info.role = "trainer";
            info.place = "training";
            var w = go.GetComponent<People.PersonWander>();
            if (w != null) w.radius = 2.5f;
            return go;
        }

        // ------------------------------------------------------------------ training tracks (B502)

        static void BuildTrack(Transform root, string name, Vector2 center, float yaw, string hand, string handPrefab)
        {
            var t = new GameObject(name).transform;
            t.SetParent(root, false);
            t.SetPositionAndRotation(OnGround(new Vector3(center.x, 0f, center.y)), Quaternion.Euler(0f, yaw, 0f));

            // Dirt between the rails; grass off it; trees off the whole oval and a little around it.
            float outerA = TrackA + TrackHalfWidth, outerB = TrackB + TrackHalfWidth, innerA = TrackA - TrackHalfWidth, innerB = TrackB - TrackHalfWidth;
            Footing(t, outerA + 8f, lp =>
            {
                float e = Mathf.Sqrt(lp.x * lp.x / (TrackA * TrackA) + lp.z * lp.z / (TrackB * TrackB));   // 1 on the centerline
                float off = Mathf.Abs(e - 1f) * Mathf.Min(TrackA, TrackB);                                // rough meters from it
                return TrackHalfWidth - 0.6f - off;
            }, 3f + TrackHalfWidth);

            // White rails inside and outside; the way in is a gap in the outer rail at the -x end.
            var rails = new GameObject("Rails").transform;
            rails.SetParent(t, false);
            foreach (bool outer in new[] { false, true })
            {
                float a = outer ? outerA : innerA, b = outer ? outerB : innerB;
                int n = Mathf.Max(8, Mathf.RoundToInt(2f * Mathf.PI * Mathf.Sqrt((a * a + b * b) / 2f) / 3f));
                for (int i = 0; i < n; i++)
                {
                    float a0 = 2f * Mathf.PI * i / n, a1 = 2f * Mathf.PI * (i + 1) / n, mid = (a0 + a1) * 0.5f * Mathf.Rad2Deg;
                    if (outer && Mathf.Abs(Mathf.DeltaAngle(mid, 180f)) < 9f) continue;                  // the gap
                    Vector2 p0 = XZ(t, a * Mathf.Cos(a0), b * Mathf.Sin(a0)), p1 = XZ(t, a * Mathf.Cos(a1), b * Mathf.Sin(a1));
                    Rail("TrackRail", 3f, p0, p1, rails);
                    if (outer) Verge(rails, p1, p0); else Verge(rails, p0, p1);                            // on the lawn's side of both rails
                }
            }

            // A gate stands open at the gap, on the post that the rail there lacked: its rails ended in the air (B2224).
            {
                int n = Mathf.Max(8, Mathf.RoundToInt(2f * Mathf.PI * Mathf.Sqrt((outerA * outerA + outerB * outerB) / 2f) / 3f)), i = n / 2;
                while (i < n && Mathf.Abs(Mathf.DeltaAngle((i + 0.5f) * 360f / n, 180f)) < 9f) i++;
                float at = 2f * Mathf.PI * i / n;
                Vector2 post = XZ(t, outerA * Mathf.Cos(at), outerB * Mathf.Sin(at)), away = XZ(t, outerA * Mathf.Cos(at) - 3.3f, outerB * Mathf.Sin(at) - 0.9f) - post;
                Town("TrackGate", new Vector3(post.x, 0f, post.y), Mathf.Atan2(away.y, -away.x) * Mathf.Rad2Deg, t);      // the gate runs along the model's -x
            }
            foreach (var q in new[] { new Vector2(innerA - 1.3f, 0f), new Vector2(0f, innerB - 1.3f), new Vector2(1.3f - innerA, 0f), new Vector2(0f, 1.3f - innerB) })
                Town("TrackPole", At(t, q.x, q.y), 0f, t);
            Town("TrackDrag", At(t, -outerA - 2.6f, -9.5f), yaw + 64f, t, 1f, false, false);
            Town("Bench", At(t, -outerA - 0.9f, -6.9f), yaw + 90f, t);
            WearRing(t, name);

            // The track hand stands outside the gap, with a water trough and hay beside the rail.
            RanchPiece("WaterTrough", At(t, -outerA - 2.2f, 6.5f), yaw + 90f, t, new Vector3(0f, 0.31f, 0f), new Vector3(1.9f, 0.62f, 0.78f));
            Hay(At(t, -outerA - 2.9f, 11.2f), yaw + 84f, t);
            var person = Person(t, handPrefab, hand, At(t, -outerA - 3.2f, 4f), yaw - 90f);

            var spot = new GameObject("TrainerSpot").AddComponent<TrainerSpot>();
            spot.transform.SetParent(t, false);
            spot.transform.position = At(t, -outerA - 1f, 0f);
            spot.trainer = hand;
            spot.place = "the training track";
            spot.lessons = new[] { HorseTraining.Speed };
            spot.reach = 13f;
            spot.person = person;
            Debug.Log($"[Training] {name} at {t.position}");
        }

        // ------------------------------------------------------------------ training farm (B501)

        static void BuildFarm(Transform root)
        {
            var t = new GameObject("TrainingFarm").transform;
            t.SetParent(root, false);
            t.position = OnGround(new Vector3(Farm.x, 0f, Farm.y));

            // Local layout (x east, z north): jump ring on the west, dressage ring on the east, a lane between
            // them that opens to the south, the shed at its north end.
            const float jx0 = -27f, jx1 = -5f, dx0 = 5f, dx1 = 25f, z0 = -17f, z1 = 17f;
            Footing(t, 40f, lp =>
            {
                float jump = Mathf.Min(Mathf.Min(lp.x - jx0, jx1 - lp.x), Mathf.Min(lp.z - z0, z1 - lp.z));
                float dress = Mathf.Min(Mathf.Min(lp.x - dx0, dx1 - lp.x), Mathf.Min(lp.z - z0, z1 - lp.z));
                float lane = Mathf.Min(Mathf.Min(lp.x + 2.4f, 2.4f - lp.x), Mathf.Min(lp.z + 30f, 19f - lp.z));
                return Mathf.Max(jump + 0.7f, Mathf.Max(dress + 0.7f, lane));      // the rings' footing runs to their rails; the grass came a stride inside them (build 3770)
            }, 4f);

            WearRect(t, "JumpRing", jx0 + 0.5f, jx1 - 0.5f, z0 + 0.5f, z1 - 0.5f);
            WearRect(t, "DressageRing", dx0 + 0.5f, dx1 - 0.5f, z0 + 0.5f, z1 - 0.5f);

            // Jump ring: post and rail, the gate gap on the lane side.
            var jumpRing = new GameObject("JumpRing").transform;
            jumpRing.SetParent(t, false);
            // Each length has its post at its far end and its rails on the right of the way it runs, so the ring is laid clockwise:
            // the rails are on the horses' side and meet on the corner posts. The other way round they stopped short of
            // every corner, in the air (B2346).
            Line(jumpRing, "FenceRail", 3f, XZ(t, jx0, z0), XZ(t, jx0, z1));
            Line(jumpRing, "FenceRail", 3f, XZ(t, jx0, z1), XZ(t, jx1, z1));
            Line(jumpRing, "FenceRail", 3f, XZ(t, jx1, z1), XZ(t, jx1, z0), 14f, 20f);
            Line(jumpRing, "FenceRail", 3f, XZ(t, jx1, z0), XZ(t, jx0, z0));
            VergeLine(jumpRing, XZ(t, jx0, z0), XZ(t, jx0, z1));                                          // the same way around: the lawn is on the left
            VergeLine(jumpRing, XZ(t, jx0, z1), XZ(t, jx1, z1));
            VergeLine(jumpRing, XZ(t, jx1, z1), XZ(t, jx1, z0), 13f, 23.5f);                              // not where the gate swings
            VergeLine(jumpRing, XZ(t, jx1, z0), XZ(t, jx0, z0));
            // The gap is the one length in the middle. The rail after it has no post of its own there: the open gate brings it.
            {
                int n = Mathf.RoundToInt((z1 - z0) / 3f);
                float half = (z1 - z0) / n * 0.5f, far = Mathf.Repeat(n, 2) < 0.5f ? 0f : -half;
                Vector2 post = XZ(t, jx1, far), away = XZ(t, jx1 + 1.15f, far - 3.15f) - post;
                Town("TrackGate", new Vector3(post.x, 0f, post.y), Mathf.Atan2(away.y, -away.x) * Mathf.Rad2Deg, jumpRing);      // swung back along the rail, lane side
            }
            Jump("JumpVertical", At(t, -21f, -9f), 90f, jumpRing);
            Jump("JumpOxer", At(t, -11f, -6f), 90f, jumpRing);
            Jump("JumpVertical", At(t, -11f, 9f), 90f, jumpRing);
            Jump("JumpOxer", At(t, -21f, 7f), 90f, jumpRing);

            // Dressage ring: low white boards, the way in on the lane side.
            var dressRing = new GameObject("DressageRing").transform;
            dressRing.SetParent(t, false);
            Line(dressRing, "ArenaBoard", 2f, XZ(t, dx0, z0), XZ(t, dx1, z0));
            Line(dressRing, "ArenaBoard", 2f, XZ(t, dx1, z0), XZ(t, dx1, z1));
            Line(dressRing, "ArenaBoard", 2f, XZ(t, dx1, z1), XZ(t, dx0, z1));
            Line(dressRing, "ArenaBoard", 2f, XZ(t, dx0, z1), XZ(t, dx0, z0), 15.4f, 18.6f);

            VergeLine(dressRing, XZ(t, dx1, z0), XZ(t, dx0, z0));
            VergeLine(dressRing, XZ(t, dx1, z1), XZ(t, dx1, z0));
            VergeLine(dressRing, XZ(t, dx0, z1), XZ(t, dx1, z1));
            VergeLine(dressRing, XZ(t, dx0, z0), XZ(t, dx0, z1), 14.5f, 19.5f);

            // A used yard (B2579): a rail to tie up at and barrels by the shed, and a bench to watch a lesson from.
            Town("HitchRail", At(t, 7.4f, 24.2f), 0f, t);
            Town("Barrel", At(t, -5.5f, 24.6f), 20f, t);
            Town("Barrel", At(t, -6.2f, 24.9f), 75f, t);
            Town("Bench", At(t, -3.9f, 9.6f), 90f, t);
            Town("YardShrubB", At(t, -5.3f, 27.4f), 90f, t);
            Town("YardShrubA", At(t, -5.2f, 29.4f), 40f, t);

            // Yard: shed, water, hay, and the trainer where the two gates meet.
            Town("HomesteadShed", At(t, 0f, 27f), 180f, t, 1f, true);
            RanchPiece("WaterTrough", At(t, -3.6f, 20.5f), 90f, t, new Vector3(0f, 0.31f, 0f), new Vector3(1.9f, 0.62f, 0.78f));
            Hay(At(t, 4.9f, 21.8f), 40f, t);
            var june = Person(t, "Background_Female_Adult_08", "June", At(t, 1.2f, 6f), 180f);

            var spot = new GameObject("TrainerSpot").AddComponent<TrainerSpot>();
            spot.transform.SetParent(t, false);
            spot.transform.position = At(t, 0f, 2f);
            spot.trainer = "June";
            spot.place = "the training farm";
            spot.lessons = new[] { HorseTraining.Jumping, HorseTraining.Obedience };
            spot.reach = 16f;
            spot.person = june;
            Debug.Log($"[Training] training farm at {t.position}");
        }

        // ------------------------------------------------------------------ CI stills

        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var root = GameObject.Find(RootName);
            if (cam == null || root == null) return;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            try
            {
                var views = new List<(string, Transform, Vector3, Vector3)>();
                var farm = root.transform.Find("TrainingFarm");
                if (farm != null)
                {
                    views.Add(("farm", farm, new Vector3(-1f, 8.5f, -31f), new Vector3(0f, 0.5f, 2f)));
                    views.Add(("farm-trainer", farm, new Vector3(-3.5f, 1.8f, -6f), new Vector3(1.2f, 1.2f, 8f)));
                }
                foreach (string n in new[] { "TrainingTrack1", "TrainingTrack2" })
                {
                    var tr = root.transform.Find(n);
                    if (tr == null) continue;
                    string tag = n == "TrainingTrack1" ? "track1" : "track2";
                    views.Add((tag, tr, new Vector3(-52f, 12f, -22f), new Vector3(-4f, 0f, 0f)));
                    if (tag == "track1") views.Add(("track1-gate", tr, new Vector3(-37f, 1.8f, -4.5f), new Vector3(-20f, 1.0f, 3f)));
                }
                foreach (var v in views)
                {
                    Vector3 eye = v.Item2.TransformPoint(v.Item3), look = v.Item2.TransformPoint(v.Item4);
                    eye.y = Mathf.Max(eye.y, Ground(eye.x, eye.z) + 1.5f);
                    cam.transform.position = eye;
                    cam.transform.LookAt(look);
                    // "Before" hides the rails, rings, shed and people. The dirt footing and the cleared trees are
                    // part of the saved terrain and show in both frames.
                    // with the grass blades grown round the spot, as in the game: the lawns here were flat paint (build 3770)
                    using (Jobs.EditorTools.JobsBuild.NearPeople(look, 90f))
                    {
                        root.SetActive(false);
                        try { render(cam, Path.Combine(dir, $"training-{v.Item1}-before.png")); }
                        finally { root.SetActive(true); }
                        // standing easy, as in the game: unposed, a person in a still holds both arms out
                        using (People.EditorTools.PeopleShots.PoseForStills()) render(cam, Path.Combine(dir, $"training-{v.Item1}-after.png"));
                    }
                }
            }
            finally
            {
                root.SetActive(true);
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }
    }
}
