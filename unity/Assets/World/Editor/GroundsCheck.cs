using System;
using System.IO;
using Unity.Collections;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// A city landmark keeps to its own block (user, Dec 25, 2026, B1586: "jumps and hay sitting on sidewalk, not enclosed in the
    /// Equestrian Center"). When the build saves the game scene, every landmark model is checked against its paved block, 60 m
    /// across (134 m for the double blocks): nothing below 3 m may lie more than 0.3 m past the edge, out in the street. The
    /// props set down at a landmark by the city jobs are checked where they are placed (Jobs.EditorTools.JobsBuild).
    /// Each failure is logged as "[World] grounds FAIL model: ..." and fails a batch-mode build. Fix it in the model's builder
    /// (Tools/world/build_landmarks.py).
    /// </summary>
    [InitializeOnLoad]
    public static class GroundsCheck
    {
        const string PropsFile = "Assets/World/Data/props.json", Models = "Assets/World/Art/Models/Town/";
        const float Single = 30f, Double = 67f, Sidewalk = 2f, Slack = 0.3f, Low = 3f;
        static bool done;

        [Serializable] class Landmark { public string name, model; public float x, z; public int blocks; }
        [Serializable] class Prop { public string m; public float x, z; }
        [Serializable] class PropFile { public Landmark[] landmarks; public Prop[] props; }

        static GroundsCheck()
        {
            EditorSceneManager.sceneSaving += (scene, path) =>
            {
                if (done || !path.EndsWith("/Ranch.unity")) return;
                done = true;
                int bad = Run() + Lamps() + Streets();
                if (bad > 0 && Application.isBatchMode)
                {
                    Debug.LogError($"[World] grounds check failed: {bad} landmarks reach into the street (B1586) or have lights on their grounds (B1662), or streets are half missing (B1867)");
                }
                SceneChecks.Report(bad > 0);     // the build stops when every check has reported
            };
        }

        static Landmark[] Landmarks() => JsonUtility.FromJson<PropFile>(File.ReadAllText(PropsFile)).landmarks ?? new Landmark[0];

        /// <summary>A landmark's grounds in world x and z, inside the sidewalk round its block; null when there is no such landmark.</summary>
        public static Rect? Of(string name)
        {
            foreach (var l in Landmarks())
            {
                if (l.name != name) continue;
                float h = (l.blocks > 1 ? Double : Single) - Sidewalk;
                return Rect.MinMaxRect(l.x - h, l.z - h, l.x + h, l.z + h);
            }
            return null;
        }

        /// <summary>The city's 74 m street cells: each carries its half of the streets round it. A paved block, or the street edge
        /// of a lawn or of the canal (build_town_art.py city_block and city_edge).</summary>
        public static bool IsStreetCell(string model) => model == "CityBlock" || IsStreetEdge(model);
        public static bool IsStreetEdge(string model) => model.StartsWith("CityLawn", StringComparison.Ordinal) || model.StartsWith("CityCanal", StringComparison.Ordinal);

        /// <summary>B1867 (user, Dec 28, 2026: "Grass in the road", near Carousel Plaza): a park's cell had no street piece, so its lawn
        /// ran out to the middle of the streets round it. No cell with streets on three sides may be without one.</summary>
        static int Streets()
        {
            const float Cell = 74f;
            var cells = new System.Collections.Generic.HashSet<Vector2Int>();
            Vector2? first = null;
            foreach (var p in JsonUtility.FromJson<PropFile>(File.ReadAllText(PropsFile)).props ?? new Prop[0])
            {
                if (!IsStreetCell(p.m)) continue;
                first ??= new Vector2(p.x, p.z);
                cells.Add(new Vector2Int(Mathf.RoundToInt((p.x - first.Value.x) / Cell), Mathf.RoundToInt((p.z - first.Value.y) / Cell)));
            }
            var sides = new[] { Vector2Int.up, Vector2Int.down, Vector2Int.left, Vector2Int.right };
            var bare = new System.Collections.Generic.HashSet<Vector2Int>();
            foreach (var c in cells)
                foreach (var s in sides)
                {
                    int near = 0;
                    foreach (var t in sides) if (cells.Contains(c + s + t)) near++;
                    if (near < 3 || cells.Contains(c + s) || !bare.Add(c + s)) continue;
                    Debug.LogWarning($"[World] grounds FAIL street: no street round the city cell at {first.Value.x + (c + s).x * Cell:0}, {first.Value.y + (c + s).y * Cell:0}");
                }
            Debug.Log($"[World] street check: {cells.Count} city cells, {bare.Count} without their half of the street");
            return bare.Count;
        }

        /// <summary>B1662 (user, Dec 26: "why are there lights ON the pitch at futbol stadium?"): no street lamp stands inside a
        /// double block's grounds or a landmark's own walls, and no lamp of the stadium model is low over the pitch.</summary>
        static int Lamps()
        {
            var file = JsonUtility.FromJson<PropFile>(File.ReadAllText(PropsFile));
            int bad = 0, seen = 0;
            foreach (var l in file.landmarks ?? new Landmark[0])
            {
                float h = l.blocks > 1 ? Double - 6f : 10f;                   // the corner lamps by the street stay
                foreach (var p in file.props ?? new Prop[0])
                {
                    if (p.m != "StreetLamp") continue;
                    seen++;
                    if (Mathf.Abs(p.x - l.x) > h || Mathf.Abs(p.z - l.z) > h) continue;
                    bad++;
                    Debug.LogWarning($"[World] grounds FAIL {l.model} ({l.name}): a street lamp stands on its grounds at {p.x:0.0}, {p.z:0.0}");
                }
            }
            var src = AssetDatabase.LoadAssetAtPath<GameObject>(Models + "LmStadium.fbx");
            foreach (var r in src != null ? src.GetComponentsInChildren<MeshRenderer>(true) : new MeshRenderer[0])
            {
                var mf = r.GetComponent<MeshFilter>();
                if (mf == null || mf.sharedMesh == null) continue;
                var mats = r.sharedMaterials;
                using var data = MeshUtility.AcquireReadOnlyMeshData(mf.sharedMesh);
                using var verts = new NativeArray<Vector3>(data[0].vertexCount, Allocator.TempJob);
                data[0].GetVertices(verts);
                for (int s = 0; s < data[0].subMeshCount && s < mats.Length; s++)
                {
                    if (mats[s] == null || !mats[s].name.Contains("lamp")) continue;
                    var sub = data[0].GetSubMesh(s);
                    for (int i = sub.firstVertex; i < sub.firstVertex + sub.vertexCount; i++)
                    {
                        Vector3 p = mf.transform.localToWorldMatrix.MultiplyPoint3x4(verts[i]);
                        if (p.y > 9f || new Vector2(p.x, p.z).magnitude > 36f) continue;
                        bad++;
                        Debug.LogWarning($"[World] grounds FAIL LmStadium: a lamp stands on the field at {p}");
                        break;
                    }
                }
            }
            Debug.Log($"[World] lights on grounds check (B1662): {(seen > 0 ? "street lamps read" : "NO street lamps read")}, {bad} on a landmark's grounds");
            return bad;
        }

        static int Run()
        {
            int bad = 0, seen = 0;
            foreach (var l in Landmarks())
            {
                var src = AssetDatabase.LoadAssetAtPath<GameObject>(Models + l.model + ".fbx");
                if (src == null) { Debug.LogWarning("[World] grounds check: no model " + l.model); continue; }
                seen++;
                float edge = (l.blocks > 1 ? Double : Single) + Slack;
                Vector3 worst = Vector3.zero;
                float far = edge;
                foreach (var mf in src.GetComponentsInChildren<MeshFilter>(true))
                {
                    if (mf.sharedMesh == null || mf.sharedMesh.vertexCount == 0) continue;
                    using var data = MeshUtility.AcquireReadOnlyMeshData(mf.sharedMesh);     // reads models that are not readable too
                    using var verts = new NativeArray<Vector3>(data[0].vertexCount, Allocator.TempJob);
                    data[0].GetVertices(verts);
                    var toModel = mf.transform.localToWorldMatrix;
                    foreach (var v in verts)
                    {
                        Vector3 p = toModel.MultiplyPoint3x4(v);
                        float d = Mathf.Max(Mathf.Abs(p.x), Mathf.Abs(p.z));
                        if (p.y < Low && d > far) { far = d; worst = p; }
                    }
                }
                if (far <= edge) continue;
                bad++;
                Debug.LogWarning($"[World] grounds FAIL {l.model} ({l.name}): reaches {far - edge + Slack:0.0} m past its block at {worst}");
            }
            Debug.Log($"[World] grounds check (B1586): {seen} landmarks, {bad} reaching into the street");
            return bad;
        }
    }
}
