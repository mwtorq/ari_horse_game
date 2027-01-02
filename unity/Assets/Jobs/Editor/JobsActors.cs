using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEngine;

namespace Jobs.EditorTools
{
    /// <summary>
    /// The job actors (B1413): the people, the kitten and the things a job stop is about, built hidden under
    /// "CityJobActors" with a Jobs.JobActors registry that Jobs.CityJobs reads. People are the plain background cast
    /// (People/Prefabs/Background_*), unpacked, with their wander script removed so only the job moves them.
    /// The cyclist is a background man in the riders' RideSit pose on a bicycle made here from tubes and wheels
    /// (no bicycle model exists in the repo, and none is downloaded); his seat and handlebar are placed from the
    /// pose itself (hips and hands), so he sits on the saddle with his hands on the grips. The picnic is a checked
    /// blanket, a basket and a mother and son by it; the fallen branch is a bark-colored limb with side twigs.
    /// Meshes and materials are saved under Assets/Jobs/Generated. Also writes CI stills (Shots): jobs-actors-*.png.
    /// </summary>
    public static class JobsActors
    {
        public const string RootName = "CityJobActors";
        const string Gen = "Assets/Jobs/Generated";
        const string PeoplePrefabs = "Assets/People/Prefabs/Background_";
        const string RiderCtrl = "Assets/People/Generated/Rider_M.controller";

        /// <summary>key, background prefab, stride (walk clip m/s); the people of CityJobs' steps.</summary>
        static readonly (string key, string prefab, float stride)[] People =
        {
            ("girl", "Female_Child_01", 1.0f), ("boy", "Male_Child_01", 1.0f), ("girl2", "Female_Child_02", 1.0f), ("boy2", "Male_Child_02", 1.0f),
            ("mom", "Female_Adult_03", 1.22f), ("fan1", "Male_Adult_07", 1.01f), ("fan2", "Female_Adult_05", 1.22f),
            ("cust1", "Female_Adult_15", 1.22f), ("cust2", "Male_Adult_09", 1.01f), ("cust3", "Male_Adult_03", 1.01f),
            ("picker1", "Female_Adult_04", 1.22f), ("picker2", "Male_Adult_08", 1.01f),       // the grape harvest at Ridge Vineyard (B1685)
        };

        public static void AddToScene(Transform world)
        {
            var old = GameObject.Find(RootName);
            if (old != null) UnityEngine.Object.DestroyImmediate(old);
            var root = new GameObject(RootName).transform;
            root.SetParent(world, true);
            var keys = new List<string>();
            var actors = new List<GameObject>();
            void Add(string key, GameObject go, bool face = true, float stride = 1.15f)
            {
                if (go == null) { Debug.LogWarning("[Jobs] actor skipped: " + key); return; }
                go.name = "JobActor_" + key;
                go.transform.SetParent(root, false);
                var a = go.GetComponent<JobActor>();
                if (a == null) a = go.AddComponent<JobActor>();
                a.facePlayer = face;
                a.stride = stride;
                go.SetActive(false);
                keys.Add(key);
                actors.Add(go);
            }
            foreach (var p in People)
            {
                try
                {
                    Add(p.key, Holder(Person(p.prefab)), true, p.stride);
                    // The pickers cut grapes at the vine until you come over (B1984: they stood idle in build 3766).
                    if (p.key.StartsWith("picker")) { var a = actors[actors.Count - 1].GetComponent<JobActor>(); a.work = "high"; a.workHeight = 1.2f; }      // hands up in the vine, elbows bent, as you cut (build 3769: "counter" held the arms out straight)
                }
                catch (Exception e) { Debug.LogWarning($"[Jobs] actor {p.key}: {e.Message}"); }
            }
            try { Add("cyclist", Cyclist(), false); } catch (Exception e) { Debug.LogWarning("[Jobs] cyclist: " + e); }
            try { Add("picnic", Picnic(), false); } catch (Exception e) { Debug.LogWarning("[Jobs] picnic: " + e); }
            try { Add("branch", Branch(), false); } catch (Exception e) { Debug.LogWarning("[Jobs] branch: " + e); }
            try { Add("kitten", Kitten(), false); } catch (Exception e) { Debug.LogWarning("[Jobs] kitten: " + e); }
            try { Add("poles", GroundPoles(), false); } catch (Exception e) { Debug.LogWarning("[Jobs] poles: " + e); }
            try { CartBuild.AddToScene(world); } catch (Exception e) { Debug.LogWarning("[Jobs] horse cart: " + e); }      // B1812
            var reg = root.gameObject.AddComponent<JobActors>();
            reg.keys = keys.ToArray();
            reg.actors = actors.ToArray();
            AssetDatabase.SaveAssets();
            Debug.Log($"[Jobs] job actors: {string.Join(", ", keys)}");
        }

        // ------------------------------------------------------------------ people

        /// <summary>A background person, unpacked, without wander or collider (the job moves them).</summary>
        static GameObject Person(string name)
        {
            var prefab = JobsBuild.Load(PeoplePrefabs + name + ".prefab");
            if (prefab == null) return null;
            var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab);
            PrefabUtility.UnpackPrefabInstance(go, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
            foreach (var w in go.GetComponentsInChildren<global::People.PersonWander>(true)) UnityEngine.Object.DestroyImmediate(w);
            foreach (var c in go.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
            var anim = go.GetComponent<Animator>();
            if (anim != null) { anim.applyRootMotion = false; anim.cullingMode = AnimatorCullingMode.CullUpdateTransforms; }
            return go;
        }

        /// <summary>An empty holder at the feet with the thing inside, so the actor's own transform is free to move and turn.</summary>
        static GameObject Holder(GameObject inside)
        {
            if (inside == null) return null;
            var h = new GameObject("actor");
            inside.transform.SetParent(h.transform, false);
            inside.transform.localPosition = Vector3.zero;
            inside.transform.localRotation = Quaternion.identity;
            return h;
        }

        // ------------------------------------------------------------------ materials and meshes

        static Material Mat(string name, Color c, float smooth, float metal = 0f, Texture tex = null)
        {
            string p = $"{Gen}/{name}.mat";
            var m = AssetDatabase.LoadAssetAtPath<Material>(p);
            if (m == null)
            {
                if (!AssetDatabase.IsValidFolder(Gen)) AssetDatabase.CreateFolder("Assets/Jobs", "Generated");
                m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = name };
                AssetDatabase.CreateAsset(m, p);
            }
            m.SetColor("_BaseColor", c);
            m.SetFloat("_Smoothness", smooth);
            m.SetFloat("_Metallic", metal);
            if (tex != null) m.SetTexture("_BaseMap", tex);
            EditorUtility.SetDirty(m);
            return m;
        }

        static Mesh Save(Mesh mesh, string name)
        {
            if (!AssetDatabase.IsValidFolder(Gen)) AssetDatabase.CreateFolder("Assets/Jobs", "Generated");
            string p = $"{Gen}/{name}.asset";
            AssetDatabase.DeleteAsset(p);
            mesh.name = name;
            mesh.RecalculateBounds();
            AssetDatabase.CreateAsset(mesh, p);
            return mesh;
        }

        static Mesh prim;
        static Mesh Cyl()
        {
            if (prim != null) return prim;
            var go = GameObject.CreatePrimitive(PrimitiveType.Cylinder);
            prim = go.GetComponent<MeshFilter>().sharedMesh;
            UnityEngine.Object.DestroyImmediate(go);
            return prim;
        }

        static Mesh cube;
        static Mesh Cube()
        {
            if (cube != null) return cube;
            var go = GameObject.CreatePrimitive(PrimitiveType.Cube);
            cube = go.GetComponent<MeshFilter>().sharedMesh;
            UnityEngine.Object.DestroyImmediate(go);
            return cube;
        }

        /// <summary>A ring: radius R around the local x axis (a wheel standing up, rolling along z), tube radius r.</summary>
        static Mesh Torus(float R, float r, int seg = 40, int side = 8)
        {
            var v = new List<Vector3>(); var n = new List<Vector3>(); var t = new List<int>();
            for (int i = 0; i <= seg; i++)
            {
                float a = i * Mathf.PI * 2f / seg;
                var c = new Vector3(0f, Mathf.Cos(a), Mathf.Sin(a));
                for (int j = 0; j <= side; j++)
                {
                    float b = j * Mathf.PI * 2f / side;
                    var dir = c * Mathf.Cos(b) + Vector3.right * Mathf.Sin(b);
                    v.Add(c * R + dir * r); n.Add(dir);
                }
            }
            for (int i = 0; i < seg; i++)
                for (int j = 0; j < side; j++)
                {
                    int a0 = i * (side + 1) + j, a1 = a0 + side + 1;
                    t.AddRange(new[] { a0, a1, a0 + 1, a0 + 1, a1, a1 + 1 });
                }
            var m = new Mesh();
            m.SetVertices(v); m.SetNormals(n); m.SetTriangles(t, 0);
            return m;
        }

        /// <summary>Parts to merge into one mesh, one submesh per material.</summary>
        class Parts
        {
            public readonly List<Material> mats = new List<Material>();
            readonly List<List<CombineInstance>> lists = new List<List<CombineInstance>>();
            public void Add(Mesh mesh, Matrix4x4 m, Material mat)
            {
                int i = mats.IndexOf(mat);
                if (i < 0) { mats.Add(mat); lists.Add(new List<CombineInstance>()); i = mats.Count - 1; }
                lists[i].Add(new CombineInstance { mesh = mesh, transform = m });
            }
            /// <summary>A tube between two points (local), radius rad.</summary>
            public void Tube(Vector3 a, Vector3 b, float rad, Material mat)
            {
                var d = b - a;
                if (d.sqrMagnitude < 1e-6f) return;
                Add(Cyl(), Matrix4x4.TRS((a + b) / 2f, Quaternion.FromToRotation(Vector3.up, d), new Vector3(rad * 2f, d.magnitude / 2f, rad * 2f)), mat);
            }
            public void Box(Vector3 at, Vector3 size, Quaternion rot, Material mat) => Add(Cube(), Matrix4x4.TRS(at, rot, size), mat);
            public GameObject Make(string name, Transform parent)
            {
                var subs = new List<CombineInstance>();
                foreach (var l in lists)
                {
                    var part = new Mesh { indexFormat = UnityEngine.Rendering.IndexFormat.UInt32 };
                    part.CombineMeshes(l.ToArray(), true, true);
                    subs.Add(new CombineInstance { mesh = part, transform = Matrix4x4.identity });
                }
                var mesh = new Mesh { indexFormat = UnityEngine.Rendering.IndexFormat.UInt32 };
                mesh.CombineMeshes(subs.ToArray(), false, true);
                foreach (var s in subs) UnityEngine.Object.DestroyImmediate(s.mesh);
                Save(mesh, name);
                var go = new GameObject(name);
                go.transform.SetParent(parent, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                go.AddComponent<MeshRenderer>().sharedMaterials = mats.ToArray();
                return go;
            }
        }

        // ------------------------------------------------------------------ the cyclist

        static GameObject Cyclist()
        {
            var man = Person("Male_Adult_18");
            if (man == null) return null;
            var anim = man.GetComponent<Animator>();
            var ctrl = AssetDatabase.LoadAssetAtPath<RuntimeAnimatorController>(RiderCtrl);
            // The relaxed arms of the background cast would pull his hands off the bars.
            foreach (var rp in man.GetComponentsInChildren<global::People.RelaxedPose>(true)) UnityEngine.Object.DestroyImmediate(rp);
            float seat = 0.9f, hipZ = 0f;
            Vector3 hands = new Vector3(0f, 1.05f, 0.42f);
            if (anim != null && ctrl != null)
            {
                anim.runtimeAnimatorController = ctrl;
                anim.Rebind();
                anim.SetBool("Riding", true);
                anim.Play("RideSit", 0, 0.3f);
                anim.Update(0f); anim.Update(0f);
                var hips = anim.GetBoneTransform(HumanBodyBones.Hips);
                var lh = anim.GetBoneTransform(HumanBodyBones.LeftHand);
                var rh = anim.GetBoneTransform(HumanBodyBones.RightHand);
                if (hips != null)
                {
                    var hl = man.transform.InverseTransformPoint(hips.position);
                    seat = hl.y - 0.09f;        // the seat bones sit about this far under the hip joints
                    hipZ = hl.z;
                }
                if (lh != null && rh != null) hands = man.transform.InverseTransformPoint((lh.position + rh.position) / 2f);
                Debug.Log($"[Jobs] cyclist pose: seat {seat:F2} m over his feet, hips z {hipZ:F2}, hands {hands}");
            }
            else Debug.LogWarning("[Jobs] cyclist: no RideSit controller at " + RiderCtrl);

            var holder = new GameObject("actor");
            var bikeT = new GameObject("Bicycle").transform;
            bikeT.SetParent(holder.transform, false);
            float saddleY = 0.93f, saddleZ = -0.16f;
            // Hands: where the pose puts them, relative to the saddle.
            float barY = Mathf.Clamp(saddleY + (hands.y - seat), saddleY + 0.02f, saddleY + 0.22f);
            float barZ = Mathf.Clamp(saddleZ + (hands.z - hipZ), 0.3f, 0.52f);
            man.transform.SetParent(holder.transform, false);
            man.transform.localPosition = new Vector3(0f, saddleY + 0.03f - seat, saddleZ - hipZ);

            var paint = Mat("JobsBikePaint", new Color(0.12f, 0.27f, 0.2f), 0.55f, 0.2f);      // a dark green city bike
            var steel = Mat("JobsBikeSteel", new Color(0.62f, 0.63f, 0.64f), 0.7f, 0.9f);
            var rubber = Mat("JobsBikeRubber", new Color(0.05f, 0.05f, 0.05f), 0.25f);
            var leather = Mat("JobsBikeSaddle", new Color(0.24f, 0.15f, 0.09f), 0.35f);
            const float R = 0.34f;
            Vector3 rear = new Vector3(0f, R, -0.5f), front = new Vector3(0f, R, 0.58f), bb = new Vector3(0f, 0.29f, 0.02f);
            Vector3 seatTop = new Vector3(0f, 0.82f, -0.12f), headTop = new Vector3(0f, 0.86f, 0.44f), headLow = new Vector3(0f, 0.68f, 0.5f);
            var f = new Parts();
            f.Tube(bb, seatTop, 0.017f, paint);
            f.Tube(seatTop, headTop, 0.015f, paint);
            f.Tube(bb, headLow, 0.019f, paint);
            f.Tube(headLow, headTop + new Vector3(0f, 0.03f, -0.015f), 0.022f, paint);
            foreach (float x in new[] { -0.055f, 0.055f })
            {
                f.Tube(bb + new Vector3(x * 0.5f, 0f, 0f), rear + new Vector3(x, 0f, 0f), 0.011f, paint);
                f.Tube(seatTop + new Vector3(x * 0.3f, -0.02f, 0f), rear + new Vector3(x, 0f, 0f), 0.009f, paint);
                f.Tube(headLow + new Vector3(x * 0.4f, 0f, 0f), front + new Vector3(x * 0.8f, 0f, 0f), 0.012f, paint);
            }
            // Seat post and saddle, stem and handlebar, cranks and pedals, mudguard over the back wheel.
            f.Tube(seatTop, new Vector3(0f, saddleY - 0.02f, saddleZ + 0.02f), 0.012f, steel);
            f.Box(new Vector3(0f, saddleY, saddleZ), new Vector3(0.15f, 0.05f, 0.27f), Quaternion.Euler(-4f, 0f, 0f), leather);
            f.Box(new Vector3(0f, saddleY - 0.005f, saddleZ - 0.06f), new Vector3(0.19f, 0.045f, 0.12f), Quaternion.identity, leather);
            var stemTop = new Vector3(0f, barY, barZ - 0.06f);
            f.Tube(headTop, stemTop, 0.012f, steel);
            f.Tube(stemTop, new Vector3(0f, barY, barZ), 0.012f, steel);
            f.Tube(new Vector3(-0.28f, barY, barZ + 0.02f), new Vector3(0.28f, barY, barZ + 0.02f), 0.011f, steel);
            foreach (float x in new[] { -1f, 1f })
                f.Tube(new Vector3(0.21f * x, barY, barZ + 0.02f), new Vector3(0.29f * x, barY, barZ + 0.02f), 0.017f, rubber);
            // The cranks, pedals and chainring turn together as one piece (JobActor turns it and puts his feet on the pedals).
            var c = new Parts();
            foreach (float x in new[] { -1f, 1f })
            {
                var crankEnd = new Vector3(0.11f * x, -0.17f * x, 0f);
                c.Tube(new Vector3(0.07f * x, 0f, 0f), crankEnd, 0.01f, steel);
                c.Box(crankEnd + new Vector3(0.05f * x, 0f, 0f), new Vector3(0.09f, 0.02f, 0.1f), Quaternion.identity, rubber);
            }
            c.Add(Cyl(), Matrix4x4.TRS(Vector3.zero, Quaternion.Euler(0f, 0f, 90f), new Vector3(0.19f, 0.004f, 0.19f)), steel);     // chainring
            c.Add(Cyl(), Matrix4x4.TRS(Vector3.zero, Quaternion.Euler(0f, 0f, 90f), new Vector3(0.05f, 0.05f, 0.05f)), steel);
            for (int i = 0; i < 9; i++)
            {
                float a0 = Mathf.Lerp(10f, 120f, i / 8f) * Mathf.Deg2Rad, a1 = Mathf.Lerp(10f, 120f, (i + 1) / 8f) * Mathf.Deg2Rad;
                var p0 = rear + new Vector3(0f, Mathf.Sin(a0), -Mathf.Cos(a0)) * (R + 0.05f) * -1f;
                var p1 = rear + new Vector3(0f, Mathf.Sin(a1), -Mathf.Cos(a1)) * (R + 0.05f) * -1f;
                p0.y = rear.y + Mathf.Abs(p0.y - rear.y); p1.y = rear.y + Mathf.Abs(p1.y - rear.y);
                f.Box((p0 + p1) / 2f, new Vector3(0.05f, 0.006f, (p1 - p0).magnitude + 0.005f), Quaternion.LookRotation(p1 - p0), paint);
            }
            f.Make("JobsBikeFrame", bikeT);
            var crank = c.Make("JobsBikeCrank", bikeT).transform;
            crank.localPosition = bb;

            var wheels = new List<Transform>();
            var tire = Save(Torus(R - 0.018f, 0.018f), "JobsBikeTire");
            var rim = Save(Torus(R - 0.04f, 0.008f, 40, 6), "JobsBikeRim");
            foreach (var at in new[] { rear, front })
            {
                var w = new Parts();
                w.Add(tire, Matrix4x4.identity, rubber);
                w.Add(rim, Matrix4x4.identity, steel);
                w.Add(Cyl(), Matrix4x4.TRS(Vector3.zero, Quaternion.Euler(0f, 0f, 90f), new Vector3(0.04f, 0.05f, 0.04f)), steel);   // hub
                for (int i = 0; i < 18; i++)
                {
                    float a = i * Mathf.PI * 2f / 18f;
                    var tip = new Vector3(0f, Mathf.Cos(a), Mathf.Sin(a)) * (R - 0.045f);
                    w.Tube(new Vector3(i % 2 == 0 ? 0.022f : -0.022f, 0f, 0f), tip, 0.0018f, steel);
                }
                var go = w.Make(at == rear ? "JobsBikeWheelRear" : "JobsBikeWheelFront", bikeT);
                go.transform.localPosition = at;
                wheels.Add(go.transform);
            }
            var a2 = holder.AddComponent<JobActor>();
            a2.riding = true;
            a2.wheels = wheels.ToArray();
            a2.wheelRadius = R;
            a2.crank = crank;
            a2.pedalL = new Vector3(-0.16f, 0.17f, 0f);
            a2.pedalR = new Vector3(0.16f, -0.17f, 0f);
            a2.bike = bikeT;
            a2.gripL = new Vector3(-0.24f, barY, barZ + 0.02f);
            a2.gripR = new Vector3(0.24f, barY, barZ + 0.02f);
            a2.ApplyPose();
            return holder;
        }

        // ------------------------------------------------------------------ the picnic, the branch, the kitten

        static Texture2D Checks()
        {
            string p = $"{Gen}/JobsPicnicChecks.asset";
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>(p);
            if (tex != null) return tex;
            if (!AssetDatabase.IsValidFolder(Gen)) AssetDatabase.CreateFolder("Assets/Jobs", "Generated");
            tex = new Texture2D(64, 64, TextureFormat.RGBA32, true) { name = "JobsPicnicChecks", wrapMode = TextureWrapMode.Repeat };
            var red = new Color(0.62f, 0.12f, 0.1f); var cream = new Color(0.86f, 0.82f, 0.72f); var mix = Color.Lerp(red, cream, 0.5f);
            for (int y = 0; y < 64; y++)
                for (int x = 0; x < 64; x++)
                {
                    bool a = (x / 8) % 2 == 0, b = (y / 8) % 2 == 0;
                    tex.SetPixel(x, y, a && b ? red : !a && !b ? cream : mix);
                }
            tex.Apply(true);
            AssetDatabase.CreateAsset(tex, p);
            return tex;
        }

        static GameObject Picnic()
        {
            var h = new GameObject("actor");
            var cloth = Mat("JobsPicnicCloth", Color.white, 0.05f, 0f, Checks());
            cloth.SetTextureScale("_BaseMap", new Vector2(3f, 2.4f));
            var p = new Parts();
            p.Box(new Vector3(0f, 0.012f, 0f), new Vector3(2.0f, 0.012f, 1.6f), Quaternion.Euler(0f, 8f, 0f), cloth);
            p.Make("JobsPicnicBlanket", h.transform);
            // A basket and a few things on the blanket.
            var basket = JobsBuild.CopyOfRanch("H_wicker_basket_02", Vector3.zero, 0f, h.transform);
            if (basket != null)
            {
                basket.transform.localPosition = new Vector3(0.6f, 0.02f, 0.5f);
                foreach (var c in basket.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
            }
            var food = new Parts();
            var plate = Mat("JobsPicnicPlate", new Color(0.9f, 0.9f, 0.88f), 0.5f);
            var bread = Mat("JobsPicnicBread", new Color(0.72f, 0.5f, 0.26f), 0.2f);
            var apple = Mat("JobsPicnicApple", new Color(0.62f, 0.09f, 0.07f), 0.55f);
            foreach (var at in new[] { new Vector3(-0.25f, 0.03f, -0.5f), new Vector3(0.0f, 0.03f, 0.45f) })
            {
                food.Add(Cyl(), Matrix4x4.TRS(at, Quaternion.identity, new Vector3(0.24f, 0.006f, 0.24f)), plate);
                food.Box(at + new Vector3(0f, 0.025f, 0f), new Vector3(0.12f, 0.035f, 0.08f), Quaternion.Euler(0f, 25f, 0f), bread);
            }
            foreach (var at in new[] { new Vector3(0.3f, 0.05f, 0.2f), new Vector3(0.38f, 0.05f, 0.28f) })
                food.Add(Cyl(), Matrix4x4.TRS(at, Quaternion.identity, new Vector3(0.075f, 0.035f, 0.075f)), apple);
            food.Make("JobsPicnicFood", h.transform);
            // A mother and her son sitting on it, facing each other across the food (build 3757: they stood on the blanket;
            // JobActor.groundSit poses them, see Add).
            var mum = Person("Female_Adult_12");
            if (mum != null) { mum.transform.SetParent(h.transform, false); mum.transform.localPosition = new Vector3(-0.85f, 0f, 0f); mum.transform.localRotation = Quaternion.Euler(0f, 90f, 0f); }
            var son = Person("Male_Child_02");
            if (son != null) { son.transform.SetParent(h.transform, false); son.transform.localPosition = new Vector3(0.8f, 0f, -0.35f); son.transform.localRotation = Quaternion.Euler(0f, -90f, 0f); }
            var sit = h.AddComponent<JobActor>();
            sit.riding = true;          // the riders' seated pose, then down onto the ground
            sit.groundSit = true;
            return h;
        }

        /// <summary>Four striped ground poles, a walking horse's step apart, for the riding lesson (JobLesson, B1810). They lie along x.</summary>
        static GameObject GroundPoles()
        {
            var h = new GameObject("actor");
            var white = Mat("JobsPoleWhite", new Color(0.86f, 0.85f, 0.81f), 0.18f);
            var blue = Mat("JobsPoleBlue", new Color(0.13f, 0.24f, 0.42f), 0.18f);
            var p = new Parts();
            const float Long = 3.2f, Step = 0.85f, Thick = 0.05f;
            for (int i = 0; i < 4; i++)
                for (int k = 0; k < 5; k++)
                {
                    float z = (i - 1.5f) * Step, x = -Long / 2f + k * Long / 5f;
                    p.Tube(new Vector3(x, Thick, z), new Vector3(x + Long / 5f, Thick, z), Thick, k % 2 == 0 ? white : blue);
                }
            p.Make("JobsGroundPoles", h.transform);
            return h;
        }

        static GameObject Branch()
        {
            var h = new GameObject("actor");
            // The modeled limb (build_job_tools.py "fallen_branch": crooked, bark-textured, forked twigs, dry leaves); the
            // plain tubes below stay as the stand-in when it is missing (build 3770: straight tubes read as a toy, 72).
            if (JobsModels.Has("FallenBranch") && JobsModels.Place("FallenBranch", h.transform, Vector3.zero, Quaternion.identity) != null) return h;
            var bark = Mat("JobsBranchBark", new Color(0.29f, 0.22f, 0.15f), 0.08f);
            var wood = Mat("JobsBranchWood", new Color(0.66f, 0.55f, 0.38f), 0.1f);
            var p = new Parts();
            // A limb about 3.4 m long lying across the path, tapering, with a broken end and side twigs.
            var pts = new[] { new Vector3(-1.7f, 0.11f, 0f), new Vector3(-0.6f, 0.09f, 0.08f), new Vector3(0.5f, 0.07f, -0.05f), new Vector3(1.7f, 0.05f, 0.06f) };
            float[] rad = { 0.1f, 0.08f, 0.06f, 0.035f };
            for (int i = 0; i < pts.Length - 1; i++) p.Tube(pts[i], pts[i + 1], rad[i], bark);
            p.Add(Cyl(), Matrix4x4.TRS(pts[0] + new Vector3(-0.01f, 0f, 0f), Quaternion.Euler(0f, 0f, 90f), new Vector3(0.19f, 0.012f, 0.19f)), wood);   // the snapped end
            var rnd = new System.Random(11);
            for (int i = 0; i < 9; i++)
            {
                float u = 0.15f + i * 0.09f;
                int k = Mathf.Min(pts.Length - 2, Mathf.FloorToInt(u * (pts.Length - 1)));
                var at = Vector3.Lerp(pts[0], pts[pts.Length - 1], u);
                float side = i % 2 == 0 ? 1f : -1f;
                // Twigs spread out sideways along the ground, rising only a little (a limb lying flat, not standing posts).
                var dir = new Vector3(0.55f + (float)rnd.NextDouble() * 0.35f, 0.03f + (float)rnd.NextDouble() * 0.1f, side * (0.5f + (float)rnd.NextDouble() * 0.5f)).normalized;
                float len = 0.35f + (float)rnd.NextDouble() * 0.55f;
                var end = at + dir * len;
                end.y = Mathf.Max(0.02f, end.y);
                p.Tube(at, end, Mathf.Max(0.008f, rad[k] * 0.3f), bark);
                var tw = end + new Vector3(0.2f, 0.01f, side * 0.1f);
                p.Tube(end, tw, 0.006f, bark);
            }
            p.Make("JobsBranch", h.transform);
            return h;
        }

        static GameObject Kitten()
        {
            var src = AssetDatabase.LoadAssetAtPath<GameObject>("Assets/Ranch/Art/Models/BarnCat.fbx");
            if (src == null) { Debug.LogWarning("[Jobs] no BarnCat.fbx"); return null; }
            var cat = (GameObject)PrefabUtility.InstantiatePrefab(src);
            PrefabUtility.UnpackPrefabInstance(cat, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
            cat.transform.localScale = Vector3.one * 0.62f;         // a half-grown kitten
            var an = cat.GetComponent<Animator>();
            if (an == null) an = cat.AddComponent<Animator>();
            var ctrl = AssetDatabase.LoadAssetAtPath<RuntimeAnimatorController>("Assets/Ranch/Generated/BarnCat.controller");
            if (ctrl != null) an.runtimeAnimatorController = ctrl;
            an.applyRootMotion = false;
            // A ginger coat of the barn cats' own (the model's material renders near black without the barn's coat).
            var coatTex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Ranch/Art/Textures/cat_coat_ginger.jpg");
            var coat = Mat("JobsKittenCoat", coatTex != null ? Color.white : new Color(0.78f, 0.5f, 0.26f), 0.15f, 0f, coatTex);
            // Her tufts and whiskers are cards cut from a fur atlas, as on the barn cats (Ranch/Art/materials.json "cat_fur":
            // cutout 0.35, both sides). With the opaque coat on them too, every card was a solid flap, and she read as a
            // lumpy ball (build 3766). The eyes keep their shine.
            var furTex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Ranch/Art/Textures/cat_fur_ginger_atlas.png");
            var fur = Mat("JobsKittenFur", Color.white, 0.1f, 0f, furTex);
            fur.SetFloat("_AlphaClip", 1f);
            fur.SetFloat("_Cutoff", 0.35f);
            fur.EnableKeyword("_ALPHATEST_ON");
            fur.SetOverrideTag("RenderType", "TransparentCutout");
            fur.renderQueue = (int)UnityEngine.Rendering.RenderQueue.AlphaTest;
            fur.SetFloat("_Cull", (float)UnityEngine.Rendering.CullMode.Off);
            fur.doubleSidedGI = true;
            EditorUtility.SetDirty(fur);
            var eye = Mat("JobsKittenEye", Color.white, 0.7f, 0f, coatTex);
            foreach (var r in cat.GetComponentsInChildren<Renderer>(true))
            {
                var shared = r.sharedMaterials;
                for (int i = 0; i < shared.Length; i++)
                {
                    string n = shared[i] != null ? shared[i].name.ToLowerInvariant() : "";
                    shared[i] = n.Contains("fur") && furTex != null ? fur : n.Contains("eye") ? eye : coat;
                }
                r.sharedMaterials = shared;
            }
            // Size from the model itself (its units differ from the barn's): a kitten about 20 cm tall sitting.
            var holder = Holder(cat);
            // A skinned mesh's bounds don't show its bones' scale: measure the posed mesh itself (baked, scale included).
            float tall = 0f;
            foreach (var smr in cat.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                var m = new Mesh();
                smr.BakeMesh(m, true);
                float lo = float.MaxValue, hi = float.MinValue;
                // The baked vertices already carry the scale: turn them only (no second scale) to measure the height.
                var rot = smr.transform.rotation;
                foreach (var v in m.vertices) { float y = (rot * v).y; lo = Mathf.Min(lo, y); hi = Mathf.Max(hi, y); }
                UnityEngine.Object.DestroyImmediate(m);
                // BakeMesh leaves out the transform's own scale here (the stills showed the same size at any scale), so add it back.
                if (hi > lo) tall = Mathf.Max(tall, (hi - lo) * Mathf.Abs(smr.transform.lossyScale.y));
            }
            if (tall > 0.01f) cat.transform.localScale *= 0.2f / tall;
            Debug.Log($"[Jobs] kitten: posed mesh {tall:F2} m tall at scale 0.62, now scale {cat.transform.localScale.x:F4}");
            // Her paws on the ground (build 3765: she hovered a hand's width over the sidewalk, as the model's origin is not
            // at its paws). Measured the same way as her height, at her new size, in the idle pose she keeps in the game
            // (build 3766: measured in the bind pose she was 0.000 off, yet the idle still hovered).
            if (an.runtimeAnimatorController != null)
            {
                an.Rebind();
                if (an.HasState(0, Animator.StringToHash("Idle"))) an.Play("Idle", 0, 0.25f); else an.Play(0, 0, 0.25f);
                an.Update(0f); an.Update(0f);
            }
            float low = float.MaxValue;
            foreach (var smr in cat.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                var m = new Mesh();
                smr.BakeMesh(m, true);
                var rot = smr.transform.rotation;
                float sy = Mathf.Abs(smr.transform.lossyScale.y);
                foreach (var v in m.vertices) low = Mathf.Min(low, smr.transform.position.y + (rot * v).y * sy);
                UnityEngine.Object.DestroyImmediate(m);
            }
            if (low < float.MaxValue)
            {
                float lift = low - holder.transform.position.y;
                if (Mathf.Abs(lift) < 0.5f) cat.transform.position -= Vector3.up * lift;
                Debug.Log($"[Jobs] kitten: paws were {lift:F3} m off the ground");
            }
            return holder;
        }

        /// <summary>The farrier's anvil on its wooden stump, with a hammer, tongs and a shoe on it (B1422).</summary>
        public static GameObject Anvil(Transform parent, Vector3 at, float yaw)
        {
            // The modeled anvil (B1984: the one built from boxes on a plain cylinder read 72% in build 3713): a London-pattern
            // anvil with horn, face and waist on a sawn log, a horseshoe beside it. Its length runs along z, as before.
            if (JobsModels.Has("Anvil"))
            {
                var hold = new GameObject("Anvil").transform;
                hold.SetParent(parent, false);
                hold.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
                JobsModels.Place("Anvil", hold, Vector3.zero, Quaternion.Euler(0f, 90f, 0f));
                var solid = hold.gameObject.AddComponent<BoxCollider>();
                solid.center = new Vector3(0f, 0.43f, 0f);
                solid.size = new Vector3(0.5f, 0.86f, 0.66f);
                return hold.gameObject;
            }
            var iron = Mat("JobsAnvilIron", new Color(0.16f, 0.16f, 0.17f), 0.45f, 0.85f);
            var face = Mat("JobsAnvilFace", new Color(0.55f, 0.56f, 0.57f), 0.75f, 0.9f);
            var stump = Mat("JobsAnvilStump", new Color(0.36f, 0.26f, 0.17f), 0.1f);
            var handle = Mat("JobsAnvilHandle", new Color(0.55f, 0.4f, 0.24f), 0.2f);
            var p = new Parts();
            p.Add(Cyl(), Matrix4x4.TRS(new Vector3(0f, 0.3f, 0f), Quaternion.identity, new Vector3(0.46f, 0.3f, 0.46f)), stump);
            p.Box(new Vector3(0f, 0.64f, 0f), new Vector3(0.2f, 0.08f, 0.32f), Quaternion.identity, iron);      // foot
            p.Box(new Vector3(0f, 0.73f, 0f), new Vector3(0.11f, 0.1f, 0.2f), Quaternion.identity, iron);       // waist
            p.Box(new Vector3(0f, 0.82f, -0.04f), new Vector3(0.14f, 0.08f, 0.42f), Quaternion.identity, iron); // body
            p.Box(new Vector3(0f, 0.865f, -0.04f), new Vector3(0.13f, 0.012f, 0.4f), Quaternion.identity, face);
            // The horn: a cone made of shrinking boxes toward the front.
            for (int i = 0; i < 5; i++)
            {
                float u = i / 5f, w = Mathf.Lerp(0.11f, 0.025f, u);
                p.Box(new Vector3(0f, 0.83f + 0.01f * u, 0.2f + i * 0.04f), new Vector3(w, w * 0.8f, 0.045f), Quaternion.identity, iron);
            }
            // A hammer, tongs and a horseshoe on the face.
            p.Tube(new Vector3(0.02f, 0.88f, -0.2f), new Vector3(0.24f, 0.88f, -0.32f), 0.012f, handle);
            p.Box(new Vector3(0.02f, 0.885f, -0.2f), new Vector3(0.04f, 0.04f, 0.1f), Quaternion.Euler(0f, -30f, 0f), iron);
            p.Tube(new Vector3(-0.03f, 0.876f, 0.02f), new Vector3(-0.3f, 0.86f, 0.12f), 0.006f, iron);
            p.Tube(new Vector3(-0.03f, 0.876f, 0.04f), new Vector3(-0.3f, 0.86f, 0.16f), 0.006f, iron);
            for (int i = 0; i < 8; i++)
            {
                float a0 = Mathf.Lerp(-110f, 110f, i / 8f) * Mathf.Deg2Rad, a1 = Mathf.Lerp(-110f, 110f, (i + 1) / 8f) * Mathf.Deg2Rad;
                var c = new Vector3(0.0f, 0.878f, -0.06f);
                var q0 = c + new Vector3(Mathf.Sin(a0), 0f, Mathf.Cos(a0)) * 0.055f;
                var q1 = c + new Vector3(Mathf.Sin(a1), 0f, Mathf.Cos(a1)) * 0.055f;
                p.Box((q0 + q1) / 2f, new Vector3(0.018f, 0.008f, (q1 - q0).magnitude + 0.004f), Quaternion.LookRotation(q1 - q0), face);
            }
            var holder = new GameObject("Anvil").transform;
            holder.SetParent(parent, false);
            holder.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            var go = p.Make("JobsAnvil", holder);
            var box = go.AddComponent<BoxCollider>();
            box.center = new Vector3(0f, 0.45f, 0f);
            box.size = new Vector3(0.5f, 0.9f, 0.6f);
            return holder.gameObject;
        }

        // ------------------------------------------------------------------ stills

        /// <summary>jobs-actors-*.png: each actor where its stop puts it, posed (the editor doesn't skin, so baked copies).</summary>
        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var root = GameObject.Find(RootName);
            if (cam == null || root == null) return;
            var reg = root.GetComponent<JobActors>();
            if (reg == null) return;
            var keepPos = cam.transform.position; var keepRot = cam.transform.rotation;
            // (still, job, stop index, actor keys at that job's stops by index, camera out/side from the stop, look height)
            var shots = new (string name, string job, int[] stopIdx, float back, float side, float h)[]
            {
                ("park-child-mother", "ranger", new[] { 1, 2 }, 9f, 7f, 2.4f),
                ("park-cyclist", "ranger", new[] { 3 }, 6f, 5f, 2f),
                ("park-picnic", "ranger", new[] { 4 }, 3.6f, 1.8f, 1.5f),      // closer and lower: from 6 m up they were small on a big lawn (build 3765)
                ("park-branch", "ranger", new[] { 5 }, 4.5f, 2.5f, 2f),
                ("stadium-fans", "steward", new[] { 1, 3 }, 9f, -2f, 2.2f),
                ("vet-kitten", "vetassist", new[] { 2 }, 1.3f, -1.1f, 0.75f),      // low and close from the shop side: from the street the trough hid her (build 3757)
                ("pony-child", "ponyrides", new[] { 0 }, 5f, 2f, 1.9f),
                ("vineyard-pickers", "harvest", new[] { 1 }, 2.2f, 3.4f, 1.7f),
            };
            foreach (var sh in shots)
            {
                var j = CityJobs.Find(sh.job);
                if (j == null) continue;
                var shown = new List<JobActor>();
                var baked = new List<GameObject>();
                Vector3 mid = Vector3.zero; int n = 0;
                GameObject horse = null, pony = null;
                try
                {
                    foreach (int i in sh.stopIdx)
                    {
                        var st = j.steps[i];
                        if (st.actor == null) continue;
                        var a = reg.Get(st.actor);
                        if (a == null) continue;
                        Vector3 pos = st.place != null ? st.place.Value.At(8f, 0f) : j.at.At(st.o ?? 0f, st.s ?? 0f);
                        // The lost girl is shown where she ends up: beside her mother.
                        if (st.then == "follow" && i + 1 < j.steps.Length) { var nx = j.steps[i + 1]; pos = j.at.At((nx.o ?? 0f) + 0.5f, (nx.s ?? 0f) + 0.8f); }
                        float yaw = float.IsNaN(st.turn) ? j.at.face + 180f : j.at.face + st.turn;
                        if (st.then == "ride") yaw = j.at.face + 5f;
                        a.gameObject.SetActive(true);
                        pos.y = JobHorses.Ground(pos);
                        a.transform.SetPositionAndRotation(pos, Quaternion.Euler(0f, yaw, 0f));
                        shown.Add(a);
                        mid += pos; n++;
                        baked.AddRange(Bake(a));
                    }
                    if (n == 0) continue;
                    mid /= n;
                    if (sh.job == "vetassist") { horse = JobHorses.Make(1); pony = JobHorses.Make(6); }
                    // The child waits for the pony you ride up on: show it there, ready for her to be lifted up (build 3770: she
                    // stood alone pointing at nothing, far from any horse).
                    if (sh.job == "ponyrides")
                    {
                        pony = JobHorses.Make(0);
                        if (pony != null)
                        {
                            var oo = j.at.Out; var ss = new Vector3(oo.z, 0f, -oo.x);
                            var pp = mid + ss * 1.3f + oo * 0.2f; pp.y = JobHorses.Ground(pp);
                            pony.transform.SetPositionAndRotation(pp, Quaternion.LookRotation(-oo, Vector3.up));
                            // She turns to it: her baked copy turns about her feet.
                            var ca = shown[0].transform.position; var tp = pp - ca; tp.y = 0f;
                            if (tp.sqrMagnitude > 0.01f)
                            {
                                var turn = Quaternion.LookRotation(tp, Vector3.up) * Quaternion.Inverse(shown[0].transform.rotation);
                                foreach (var bg in baked) if (bg != null) bg.transform.SetPositionAndRotation(ca + turn * (bg.transform.position - ca), turn * bg.transform.rotation);
                            }
                            mid = (mid + pp) * 0.5f;
                        }
                    }
                    var o = j.at.Out; var sd = new Vector3(o.z, 0f, -o.x);
                    // Look at the stop from the workplace side, a little to one side and above.
                    Vector3 eye = mid - o * sh.back + sd * sh.side;
                    if (sh.job == "ranger") { var toMid = (mid - new Vector3(j.at.x, 0f, j.at.z)); toMid.y = 0f; var dirIn = toMid.normalized; eye = mid + dirIn * sh.back + new Vector3(dirIn.z, 0f, -dirIn.x) * sh.side; }
                    if (sh.job == "steward" || sh.job == "vetassist" || sh.job == "harvest") eye = mid + o * sh.back + sd * sh.side;
                    bool small = sh.name == "vet-kitten";
                    if (small) eye = mid - o * sh.back + sd * sh.side;
                    eye.y = JobHorses.Ground(eye) + sh.h;
                    cam.transform.position = eye;
                    cam.transform.LookAt(mid + Vector3.up * (small ? 0.15f : 0.8f));
                    Debug.Log($"[Jobs] actor still {sh.name}: eye {eye}, at {mid}");
                    // The coworkers and townsfolk near the stop at ease too, not in the bind pose.
                    var jobsRoot = GameObject.Find(JobsBuild.RootName);
                    if (jobsRoot != null)
                        foreach (Transform site in jobsRoot.transform)
                            if ((site.position - mid).sqrMagnitude < 40f * 40f) baked.AddRange(JobsBuild.BakePeople(site));
                    try { using (JobsBuild.NearPeople(mid, 90f)) using (global::People.EditorTools.PeopleShots.PoseForStills()) render(cam, Path.Combine(dir, $"jobs-actors-{sh.name}.png")); }
                    finally { JobsBuild.Unbake(new List<GameObject>()); }
                }
                catch (Exception e) { Debug.LogWarning($"[Jobs] actor still {sh.name}: {e.Message}"); }
                finally
                {
                    foreach (var b in baked) { var mf = b.GetComponent<MeshFilter>(); if (mf != null) UnityEngine.Object.DestroyImmediate(mf.sharedMesh); UnityEngine.Object.DestroyImmediate(b); }
                    foreach (var smr in hidden) if (smr != null) smr.enabled = true;
                    hidden.Clear();
                    foreach (var a in shown) a.gameObject.SetActive(false);
                    if (horse != null) UnityEngine.Object.DestroyImmediate(horse);
                    if (pony != null) UnityEngine.Object.DestroyImmediate(pony);
                    JobsBuild.Memory("actor still " + sh.name, false);
                }
            }
            ToolsStill(dir, render, cam);
            cam.transform.SetPositionAndRotation(keepPos, keepRot);
        }

        /// <summary>One still of the job tasks' hand tools and loads (JobTask.Model), laid out on the sidewalk at Finn's Farrier.</summary>
        static void ToolsStill(string dir, Action<Camera, string> render, Camera cam)
        {
            var j = CityJobs.Find("farrier");
            if (j == null) return;
            // (tool, lying down, how high its grip is over the ground)
            var lay = new (string name, bool lying, float up)[] { ("fork", true, 0.02f), ("brush", false, 0.031f), ("hammer", true, 0.058f), ("rasp", true, 0.016f),
                ("bandage", false, 0.029f), ("bucket", false, 0.405f), ("hay", false, 0.085f), ("bag", false, 0.25f), ("crate", false, 0.13f) };
            var made = new List<GameObject>();
            try
            {
                // Three rows, all on the sidewalk (its curb is about 2.5 m out): the big loads at the back, the small tools
                // in the middle, and the pitchfork lying along the front.
                Vector3 mid = Vector3.zero, smallMid = Vector3.zero;
                int smalls = 0;
                // Along the sidewalk to a clear stretch: a mailbox and a trash can came to stand here (build 3770: the hay
                // flakes stood through the mailbox's legs). Tried at the old place first, then farther each way.
                float ds = 0f;
                {
                    var props = UnityEngine.Object.FindObjectsByType<Renderer>(FindObjectsSortMode.None);
                    foreach (float tryS in new[] { 0f, 1.5f, -1.5f, 3f, 4.5f, -3f, 6f })
                    {
                        Vector3 c0 = j.at.At(1.65f, 4.2f + tryS);
                        Vector3 p0 = j.at.At(1.0f, 2.8f + tryS), p1 = j.at.At(2.3f, 5.6f + tryS);
                        p0.y = p1.y = 0f;
                        var area = new Bounds(p0, Vector3.zero);
                        area.Encapsulate(p1);
                        area.center = new Vector3(area.center.x, JobHorses.Ground(c0) + 0.5f, area.center.z);
                        area.size = new Vector3(area.size.x, 0.8f, area.size.z);
                        bool clear = true;
                        foreach (var r in props)
                        {
                            if (r == null || !r.enabled || !r.gameObject.activeInHierarchy) continue;
                            var b = r.bounds;
                            if (b.size.y < 0.08f || b.size.y > 6f || b.size.x > 8f || b.size.z > 8f) continue;
                            if (b.Intersects(area)) { clear = false; break; }
                        }
                        if (clear) { ds = tryS; break; }
                    }
                    Debug.Log($"[Jobs] tools still: laid out {ds:0.0} m along the sidewalk");
                }
                for (int i = 0; i < lay.Length; i++)
                {
                    var go = JobTask.Model(lay[i].name);
                    if (go == null) { Debug.LogWarning("[Jobs] tools still: no model for " + lay[i].name); continue; }
                    made.Add(go);
                    bool fork = i == 0, small = i > 0 && i < 5;
                    Vector3 at = fork ? j.at.At(2.08f, 3.5f + ds) : small ? j.at.At(1.75f, 3.5f + ds + (i - 1) * 0.4f)      /* the fork lay on the curb's edge at 2.25 (build 3737) */ : j.at.At(1.25f, 3.3f + ds + (i - 5) * 0.6f);
                    at.y = JobHorses.Ground(at) + lay[i].up;
                    float yaw = j.at.face + (fork ? 90f : lay[i].lying ? 200f : 160f);
                    if (lay[i].name == "bandage")
                    {
                        // Stood on its end with the loose end curling away over the pavement. Lying down, the end hung under
                        // the ground (build 3729); set on the hay it could not be seen at all (build 3737).
                        at.y = JobHorses.Ground(at) + 0.0375f;
                        go.transform.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 90f));
                    }
                    else
                        go.transform.SetPositionAndRotation(at, Quaternion.Euler(lay[i].lying ? 90f : 0f, yaw, 0f));
                    mid += at;
                    if (small) { smallMid += at; smalls++; }
                }
                if (made.Count == 0) return;
                mid /= made.Count;
                // The shop front is in shade most of the day, so the still brings its own lamp.
                var lampGo = new GameObject("JobToolsStillLamp");
                made.Add(lampGo);
                var lamp = lampGo.AddComponent<Light>();
                lamp.type = LightType.Point;
                lamp.color = new Color(1f, 0.96f, 0.88f);
                lamp.intensity = 5.5f;
                lamp.range = 10f;
                lamp.shadows = LightShadows.Soft;      // each tool sits in its own shadow: without one they looked pasted on (build 3729)
                lamp.shadowStrength = 0.7f;
                lampGo.transform.position = mid + j.at.Out * 1.2f + Vector3.Cross(Vector3.up, j.at.Out) * 1.1f + Vector3.up * 3.0f;      // high, a little to one side
                float keepFov = cam.fieldOfView;
                cam.fieldOfView = 44f;                 // the tools fill the frame; at the game's wide view they were a few pixels each
                Vector3 eye = mid + j.at.Out * 1.75f;
                eye.y = JobHorses.Ground(mid) + 1.15f;
                cam.transform.position = eye;
                cam.transform.LookAt(mid);
                Debug.Log($"[Jobs] tools still: {made.Count - 1} of {lay.Length} models, eye {eye}, at {mid}");
                render(cam, Path.Combine(dir, "jobs-actors-tools.png"));
                if (smalls > 0)
                {
                    smallMid /= smalls;
                    eye = smallMid + j.at.Out * 0.85f;
                    eye.y = JobHorses.Ground(smallMid) + 0.65f;
                    cam.transform.position = eye;
                    cam.transform.LookAt(smallMid);
                    Debug.Log($"[Jobs] tools still, small tools: {smalls} models, eye {eye}, at {smallMid}");
                    render(cam, Path.Combine(dir, "jobs-actors-tools-small.png"));
                }
                cam.fieldOfView = keepFov;
            }
            catch (Exception e) { Debug.LogWarning("[Jobs] tools still: " + e.Message); }
            finally { foreach (var go in made) UnityEngine.Object.DestroyImmediate(go); }
        }

        static readonly List<SkinnedMeshRenderer> hidden = new List<SkinnedMeshRenderer>();

        /// <summary>For the site stills: shows the actor of a stop (the kitten you feed) posed at a place, as baked copies.
        /// Returns what to pass to <see cref="HideActor"/> after the picture.</summary>
        internal static List<GameObject> ShowActor(string key, Vector3 pos, float yaw)
        {
            var list = new List<GameObject>();
            var root = GameObject.Find(RootName);
            var reg = root != null ? root.GetComponent<JobActors>() : null;
            var a = reg != null ? reg.Get(key) : null;
            if (a == null) return list;
            a.gameObject.SetActive(true);
            pos.y = JobHorses.Ground(pos);
            a.transform.SetPositionAndRotation(pos, Quaternion.Euler(0f, yaw, 0f));
            list.AddRange(Bake(a));
            return list;
        }

        internal static void HideActor(string key, List<GameObject> baked)
        {
            foreach (var b in baked) { if (b == null) continue; var mf = b.GetComponent<MeshFilter>(); if (mf != null) UnityEngine.Object.DestroyImmediate(mf.sharedMesh); UnityEngine.Object.DestroyImmediate(b); }
            foreach (var smr in hidden) if (smr != null) smr.enabled = true;
            hidden.Clear();
            var root = GameObject.Find(RootName);
            var reg = root != null ? root.GetComponent<JobActors>() : null;
            var a = reg != null ? reg.Get(key) : null;
            if (a != null) a.gameObject.SetActive(false);
        }

        /// <summary>Poses every animator of an actor (Idle, RideSit for the cyclist, the cat's clip) and renders baked copies.</summary>
        static List<GameObject> Bake(JobActor a)
        {
            var list = new List<GameObject>();
            int k = 0;
            foreach (var anim in a.GetComponentsInChildren<Animator>())
            {
                try
                {
                    if (anim.runtimeAnimatorController == null) continue;
                    anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                    anim.Rebind();
                    foreach (var p in anim.parameters)
                    {
                        if (p.name == "Speed") anim.SetFloat("Speed", 0f);
                        if (p.name == "Riding") anim.SetBool("Riding", a.riding);
                    }
                    string state = a.riding && anim.HasState(0, Animator.StringToHash("RideSit")) ? "RideSit" : anim.HasState(0, Animator.StringToHash("Idle")) ? "Idle" : null;
                    float t0 = (0.25f + 0.31f * k++) % 1f;
                    // The kitten sits up at the start of her grooming clip; a quarter in she crouches with a paw lifted to
                    // her mouth, which read as a hunched lump on the sidewalk (build 3770).
                    if (anim.runtimeAnimatorController.name.Contains("BarnCat")) t0 = 0.03f;
                    if (state != null) anim.Play(state, 0, t0); else anim.Play(0, 0, t0);
                    if (anim.layerCount > 1 && state == "Idle") { anim.SetLayerWeight(1, 0f); anim.Play("Idle", 1, t0); }
                    anim.Update(0f); anim.Update(0f);
                    var relax = anim.GetComponent<global::People.RelaxedPose>();
                    if (relax != null) relax.ApplyNow();
                    if (a.riding) a.ApplyPose();          // feet on the pedals, hands on the grips
                    else if (a.work != null) a.WorkPose(0.3f);      // a picker's hands at the vine
                    var animal = new List<GameObject>();
                    foreach (var smr in anim.GetComponentsInChildren<SkinnedMeshRenderer>())
                    {
                        if (!smr.enabled || !smr.gameObject.activeInHierarchy) continue;
                        var mesh = new Mesh();
                        smr.BakeMesh(mesh, true);
                        var go = new GameObject("baked " + smr.name);
                        go.transform.SetPositionAndRotation(smr.transform.position, smr.transform.rotation);
                        go.transform.localScale = smr.transform.lossyScale;      // 1 for people; the kitten model is scaled
                        go.AddComponent<MeshFilter>().sharedMesh = mesh;
                        go.AddComponent<MeshRenderer>().sharedMaterials = smr.sharedMaterials;
                        smr.enabled = false; hidden.Add(smr);
                        list.Add(go);
                        if (!a.riding && smr.transform.lossyScale.x < 0.5f) animal.Add(go);
                    }
                    // A scaled animal model (the kitten) stands on its lowest point in the pose shown, whatever its clip does:
                    // all its parts together (build 3769: each part was set down on its own, and her whiskers lay on the ground).
                    if (animal.Count > 0)
                    {
                        float lo = float.MaxValue;
                        foreach (var go in animal) foreach (var v in go.GetComponent<MeshFilter>().sharedMesh.vertices) lo = Mathf.Min(lo, go.transform.TransformPoint(v).y);
                        float off = lo - a.transform.position.y;
                        if (lo < float.MaxValue && Mathf.Abs(off) < 0.5f) foreach (var go in animal) go.transform.position -= Vector3.up * off;
                        Debug.Log($"[Jobs] actor still {a.name}: lowest point {off:F3} m off the ground");
                    }
                }
                catch (Exception e) { Debug.LogWarning("[Jobs] actor pose skipped: " + e.Message); }
            }
            return list;
        }
    }
}
