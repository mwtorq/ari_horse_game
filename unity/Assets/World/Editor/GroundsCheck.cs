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
        [Serializable] class PropFile { public Landmark[] landmarks; }

        static GroundsCheck()
        {
            EditorSceneManager.sceneSaving += (scene, path) =>
            {
                if (done || !path.EndsWith("/Ranch.unity")) return;
                done = true;
                int bad = Run();
                if (bad > 0 && Application.isBatchMode)
                {
                    Debug.LogError($"[World] grounds check failed: {bad} landmarks reach into the street (B1586)");
                    EditorApplication.Exit(1);
                }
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
