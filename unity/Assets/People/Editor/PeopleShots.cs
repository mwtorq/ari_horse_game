using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.Animations;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Animations;
using UnityEngine.Playables;

namespace People.EditorTools
{
    /// <summary>
    /// CI stills of people in motion. Editor screenshots never run the Animator, so every other shot shows the bind
    /// pose. This poses a few people with a PlayableGraph at set times of their Walk, Talk and Idle clips, in an
    /// empty scene with a flat ground at y = 0, renders a side view of each walk moment plus a talk and a face
    /// close-up, and logs how far the feet go below or above the ground. Called from RanchBuild by reflection:
    ///   People.EditorTools.PeopleShots.Shots(dir, (cam, path) => Render(cam, path, w, h))
    /// Files: people-&lt;name&gt;-walk-0..3.png, -talk.png, -face.png. The scene that was open is opened again.
    /// </summary>
    public static class PeopleShots
    {
        static readonly string[] Who = { "Townsfolk_Rosa", "Townsfolk_Frank", "Background_Female_Adult_04", "Background_Male_Child_01" };

        public static void Shots(string dir, Action<Camera, string> render)
        {
            PeopleBuilder.EnsureBuilt();
            Directory.CreateDirectory(dir);
            string before = EditorSceneManager.GetActiveScene().path;
            EditorSceneManager.NewScene(NewSceneSetup.EmptyScene, NewSceneMode.Single);
            try { ShotsInScene(dir, render); }
            finally { if (!string.IsNullOrEmpty(before)) EditorSceneManager.OpenScene(before, OpenSceneMode.Single); }
        }

        static void ShotsInScene(string dir, Action<Camera, string> render)
        {
            var sun = new GameObject("Sun").AddComponent<Light>();
            sun.type = LightType.Directional;
            sun.intensity = 1.2f;
            sun.transform.rotation = Quaternion.Euler(40f, 150f, 0f);
            RenderSettings.ambientMode = UnityEngine.Rendering.AmbientMode.Flat;
            RenderSettings.ambientLight = new Color(0.55f, 0.57f, 0.6f);
            var ground = GameObject.CreatePrimitive(PrimitiveType.Plane);
            ground.transform.localScale = new Vector3(4f, 1f, 4f);
            var grid = GroundMaterial();
            if (grid != null) ground.GetComponent<Renderer>().sharedMaterial = grid;
            var cam = new GameObject("PeopleCam").AddComponent<Camera>();
            cam.clearFlags = CameraClearFlags.SolidColor;
            cam.backgroundColor = new Color(0.62f, 0.68f, 0.74f);
            cam.fieldOfView = 32f;
            cam.nearClipPlane = 0.05f;

            foreach (var name in Who)
            {
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{name}.prefab");
                if (prefab == null) { Debug.LogWarning("[People] shots: no prefab " + name); continue; }
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab);
                go.transform.SetPositionAndRotation(Vector3.zero, Quaternion.identity);
                var anim = go.GetComponent<Animator>();
                var states = (anim.runtimeAnimatorController as AnimatorController)?.layers[0].stateMachine.states
                    .ToDictionary(s => s.state.name, s => s.state);
                if (states == null) { Debug.LogWarning("[People] shots: no controller on " + name); UnityEngine.Object.DestroyImmediate(go); continue; }
                string tag = name.ToLowerInvariant();
                var graph = PlayableGraph.Create("PeopleShots");
                graph.SetTimeUpdateMode(DirectorUpdateMode.Manual);
                var output = AnimationPlayableOutput.Create(graph, "out", anim);
                try
                {
                    if (states.TryGetValue("Walk", out var walk) && walk.motion is AnimationClip wc)
                    {
                        var low = new List<float>();
                        for (int i = 0; i < 4; i++)
                        {
                            Pose(graph, output, wc, walk.iKOnFeet, wc.length * i / 4f);
                            low.Add(LowestFoot(anim));
                            Side(cam, anim);
                            render(cam, Path.Combine(dir, $"people-{tag}-walk-{i}.png"));
                        }
                        // Fine sampling for the log: how far the feet go into (negative) or above the ground.
                        float min = float.MaxValue, maxLow = float.MinValue;
                        for (int i = 0; i < 24; i++)
                        {
                            Pose(graph, output, wc, walk.iKOnFeet, wc.length * i / 24f);
                            float f = LowestFoot(anim); min = Mathf.Min(min, f); maxLow = Mathf.Max(maxLow, f);
                        }
                        Debug.Log($"[People] walk probe {name}: lowest foot over the cycle from {min:F3} to {maxLow:F3} m (0 = on the ground), foot IK {walk.iKOnFeet}");
                    }
                    if (states.TryGetValue("Talk", out var talk) && talk.motion is AnimationClip tc)
                    {
                        Pose(graph, output, tc, talk.iKOnFeet, Mathf.Min(2f, tc.length * 0.3f));
                        Side(cam, anim, front: true);
                        render(cam, Path.Combine(dir, $"people-{tag}-talk.png"));
                        Debug.Log($"[People] talk probe {name}: lowest foot {LowestFoot(anim):F3} m");
                    }
                    if (states.TryGetValue("Idle", out var idle) && idle.motion is AnimationClip ic)
                    {
                        Pose(graph, output, ic, idle.iKOnFeet, Mathf.Min(1.5f, ic.length * 0.25f));
                        Face(cam, anim);
                        render(cam, Path.Combine(dir, $"people-{tag}-face.png"));
                        Debug.Log($"[People] idle probe {name}: lowest foot {LowestFoot(anim):F3} m");
                    }
                }
                finally
                {
                    graph.Destroy();
                    UnityEngine.Object.DestroyImmediate(go);
                }
            }
            Debug.Log("[People] motion shots -> " + dir);
        }

        static void Pose(PlayableGraph graph, AnimationPlayableOutput output, AnimationClip clip, bool footIK, float t)
        {
            var p = AnimationClipPlayable.Create(graph, clip);
            p.SetApplyFootIK(footIK);
            output.SetSourcePlayable(p);
            p.SetTime(t);
            graph.Evaluate(0f);
            p.Destroy();
        }

        static float LowestFoot(Animator a)
        {
            float y = float.MaxValue;
            foreach (var b in new[] { HumanBodyBones.LeftFoot, HumanBodyBones.RightFoot, HumanBodyBones.LeftToes, HumanBodyBones.RightToes })
            {
                var t = a.GetBoneTransform(b);
                if (t != null) y = Mathf.Min(y, t.position.y - (b >= HumanBodyBones.LeftToes ? 0.02f : 0.07f));   // joint to sole
            }
            return y == float.MaxValue ? 0f : y - a.transform.position.y;
        }

        static void Side(Camera cam, Animator a, bool front = false)
        {
            var hips = a.GetBoneTransform(HumanBodyBones.Hips);
            var c = hips != null ? hips.position : a.transform.position + Vector3.up;
            var dirv = front ? new Vector3(0.45f, 0f, 1f).normalized : Vector3.right;
            cam.transform.position = new Vector3(c.x, 0.85f, c.z) + dirv * 4.2f;
            cam.transform.LookAt(new Vector3(c.x, 0.8f, c.z));
        }

        static void Face(Camera cam, Animator a)
        {
            var head = a.GetBoneTransform(HumanBodyBones.Head);
            var c = head != null ? head.position + Vector3.up * 0.07f : a.transform.position + Vector3.up * 1.6f;
            cam.transform.position = c + a.transform.forward * 0.85f;
            cam.transform.LookAt(c);
        }

        static Material GroundMaterial()
        {
            var sh = Shader.Find("Universal Render Pipeline/Lit");
            if (sh == null) return null;
            var m = new Material(sh);
            var tex = new Texture2D(64, 64) { filterMode = FilterMode.Point, wrapMode = TextureWrapMode.Repeat };
            for (int y = 0; y < 64; y++)
                for (int x = 0; x < 64; x++)
                    tex.SetPixel(x, y, ((x / 8 + y / 8) & 1) == 0 ? new Color(0.55f, 0.55f, 0.52f) : new Color(0.45f, 0.45f, 0.43f));
            tex.Apply();
            m.SetTexture("_BaseMap", tex);
            m.SetTextureScale("_BaseMap", new Vector2(40f, 40f));
            return m;
        }
    }
}
