using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.Animations;
using UnityEditor.SceneManagement;
using UnityEngine;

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

            const string tmp = "Assets/People/PeopleShotsTmp.controller";
            foreach (var name in Who)
            {
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{name}.prefab");
                if (prefab == null) { Debug.LogWarning("[People] shots: no prefab " + name); continue; }
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab);
                go.transform.SetPositionAndRotation(Vector3.zero, Quaternion.identity);
                foreach (var mb in go.GetComponentsInChildren<MonoBehaviour>()) mb.enabled = false;   // no wander, no look-at
                var anim = go.GetComponent<Animator>();
                var states = (anim.runtimeAnimatorController as AnimatorController)?.layers[0].stateMachine.states
                    .ToDictionary(s => s.state.name, s => s.state);
                if (states == null) { Debug.LogWarning("[People] shots: no controller on " + name); UnityEngine.Object.DestroyImmediate(go); continue; }
                string tag = name.ToLowerInvariant();
                // One temporary controller: today's states (with their foot IK) plus the Dec 19 clips from Art/Before/
                // as they were imported then (no foot IK), so a single build shows before and after.
                AssetDatabase.DeleteAsset(tmp);
                var ctl = AnimatorController.CreateAnimatorControllerAtPath(tmp);
                var sm = ctl.layers[0].stateMachine;
                var clips = new Dictionary<string, AnimationClip>();
                foreach (var key in new[] { "Walk", "Talk", "Idle" })
                {
                    if (!states.TryGetValue(key, out var st) || !(st.motion is AnimationClip c)) continue;
                    var a = sm.AddState(key); a.motion = c; a.iKOnFeet = st.iKOnFeet; clips[key] = c;
                    string fbx = Path.GetFileNameWithoutExtension(AssetDatabase.GetAssetPath(c));
                    var old = AssetDatabase.LoadAllAssetsAtPath($"{PeopleBuilder.Art}/Before/Before_{fbx}.fbx").OfType<AnimationClip>()
                        .FirstOrDefault(x => !x.name.StartsWith("__preview__"));
                    if (old != null) { var b = sm.AddState("Before" + key); b.motion = old; b.iKOnFeet = false; clips["Before" + key] = old; }
                }
                var keepCtl = anim.runtimeAnimatorController;
                anim.runtimeAnimatorController = ctl;
                anim.applyRootMotion = false;
                anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                try
                {
                    foreach (var pre in new[] { "Before", "" })
                    {
                        string suf = pre == "" ? "" : "-before";
                        if (clips.TryGetValue(pre + "Walk", out var wc))
                        {
                            Vector3 hand0 = Vector3.zero; float moved = 0f;
                            for (int i = 0; i < 4; i++)
                            {
                                Pose(anim, pre + "Walk", i / 4f);
                                var hand = Bone(anim, HumanBodyBones.LeftHand);
                                if (i == 0) hand0 = hand; else moved = Mathf.Max(moved, (hand - hand0).magnitude);
                                Side(cam, anim);
                                Shoot(anim, cam, render, Path.Combine(dir, $"people-{tag}-walk-{i}{suf}.png"), pre == "");
                            }
                            float min = float.MaxValue, maxLow = float.MinValue, mmin = float.MaxValue, mmax = float.MinValue;
                            for (int i = 0; i < 24; i++)
                            {
                                Pose(anim, pre + "Walk", i / 24f);
                                float f = LowestFoot(anim); min = Mathf.Min(min, f); maxLow = Mathf.Max(maxLow, f);
                                float m = LowestVertex(anim); mmin = Mathf.Min(mmin, m); mmax = Mathf.Max(mmax, m);
                            }
                            Debug.Log($"[People] walk probe{suf} {name}: lowest foot joint-sole from {min:F3} to {maxLow:F3} m, lowest shoe vertex from {mmin:F3} to {mmax:F3} m (0 = on the ground, before the run-time ground lift), hand swing {moved:F2} m");
                        }
                        if (clips.TryGetValue(pre + "Talk", out var tc))
                        {
                            float min = float.MaxValue;
                            for (int i = 0; i < 12; i++) { Pose(anim, pre + "Talk", i / 12f); min = Mathf.Min(min, LowestFoot(anim)); }
                            Pose(anim, pre + "Talk", 0.3f);
                            Side(cam, anim, front: true);
                            Shoot(anim, cam, render, Path.Combine(dir, $"people-{tag}-talk{suf}.png"), pre == "");
                            Debug.Log($"[People] talk probe{suf} {name}: lowest foot over the clip {min:F3} m");
                        }
                    }
                    if (clips.ContainsKey("Idle"))
                    {
                        Pose(anim, "Idle", 0.25f);
                        Face(cam, anim);
                        Shoot(anim, cam, render, Path.Combine(dir, $"people-{tag}-face.png"), true);
                        Debug.Log($"[People] idle probe {name}: lowest foot {LowestFoot(anim):F3} m");
                    }
                }
                finally
                {
                    anim.runtimeAnimatorController = keepCtl;
                    UnityEngine.Object.DestroyImmediate(go);
                    AssetDatabase.DeleteAsset(tmp);
                }
            }
            Debug.Log("[People] motion shots -> " + dir);
        }

        // Animator.Update in the editor runs the real humanoid retarget and foot IK, the same path as the game.
        static void Pose(Animator anim, string state, float normalized)
        {
            anim.Rebind();
            anim.Play(state, 0, normalized);
            anim.Update(0f);
            anim.Update(0f);   // the first update after Rebind only enters the state
        }

        // Skinning only runs in the player loop, so a posed person renders in the bind pose in a batch-mode editor.
        // Bake each skinned mesh as posed and render the copies instead. lift: the run-time ground lift of
        // PersonWander.KeepFeetOnGround (raise the person until the lower sole is at the ground, at most 12 cm).
        static void Shoot(Animator anim, Camera cam, Action<Camera, string> render, string path, bool lift)
        {
            float up = 0f;
            if (lift)
            {
                var l = anim.GetBoneTransform(HumanBodyBones.LeftFoot); var r = anim.GetBoneTransform(HumanBodyBones.RightFoot);
                if (l != null && r != null)
                    up = Mathf.Clamp(anim.transform.position.y - Mathf.Min(l.position.y - anim.leftFeetBottomHeight, r.position.y - anim.rightFeetBottomHeight), 0f, 0.12f);
            }
            var copies = Bake(anim, up);
            try { render(cam, path); }
            finally { Unbake(anim, copies); }
        }

        static readonly List<SkinnedMeshRenderer> Hidden = new List<SkinnedMeshRenderer>();

        static List<GameObject> Bake(Animator anim, float up)
        {
            var list = new List<GameObject>();
            foreach (var smr in anim.GetComponentsInChildren<SkinnedMeshRenderer>())
            {
                if (!smr.enabled || !smr.gameObject.activeInHierarchy) continue;
                var mesh = new Mesh();
                smr.BakeMesh(mesh, true);
                var go = new GameObject("baked " + smr.name);
                go.transform.SetPositionAndRotation(smr.transform.position + Vector3.up * up, smr.transform.rotation);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                go.AddComponent<MeshRenderer>().sharedMaterials = smr.sharedMaterials;
                smr.enabled = false; Hidden.Add(smr);
                list.Add(go);
            }
            return list;
        }

        static void Unbake(Animator anim, List<GameObject> copies)
        {
            foreach (var go in copies) { UnityEngine.Object.DestroyImmediate(go.GetComponent<MeshFilter>().sharedMesh); UnityEngine.Object.DestroyImmediate(go); }
            foreach (var smr in Hidden) if (smr != null) smr.enabled = true;
            Hidden.Clear();
        }

        static float LowestVertex(Animator anim)
        {
            var copies = Bake(anim, 0f);
            float y = float.MaxValue;
            foreach (var go in copies)
            {
                var m = go.transform.localToWorldMatrix;
                foreach (var v in go.GetComponent<MeshFilter>().sharedMesh.vertices) y = Mathf.Min(y, m.MultiplyPoint3x4(v).y);
            }
            Unbake(anim, copies);
            return y == float.MaxValue ? 0f : y - anim.transform.position.y;
        }

        static Vector3 Bone(Animator a, HumanBodyBones b) { var t = a.GetBoneTransform(b); return t != null ? t.position : Vector3.zero; }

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
