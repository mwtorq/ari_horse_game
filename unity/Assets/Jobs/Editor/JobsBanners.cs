using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace Jobs.EditorTools
{
    /// <summary>Team banners for the stadium's fan shop (B748): a steel pole by the stadium wall with a cloth banner in
    /// the home team's colors hung from a short arm above the tent roofs, so the stall no longer stands against a bare wall.</summary>
    public static class JobsBanners
    {
        const string Gen = "Assets/Jobs/Generated";
        static Material steel, navy, red, gold, white, wood;

        static Material Mat(string name, Color c, float smooth, float metal = 0f)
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
            EditorUtility.SetDirty(m);
            return m;
        }

        /// <summary>Grain heaped in an open barrel, the lid off and leaning on its side: the stable hand scoops from it
        /// (B1984, build 3743: the scoop went into a closed blue barrel). Made to the barrel's own size.</summary>
        internal static GameObject Grain(GameObject barrel, int seed)
        {
            if (barrel == null) return null;
            var rs = barrel.GetComponentsInChildren<Renderer>();
            if (rs.Length == 0) return null;
            var b = rs[0].bounds;
            foreach (var r in rs) b.Encapsulate(r.bounds);
            float rad = Mathf.Min(b.extents.x, b.extents.z) * 0.86f;
            var rng = new System.Random(seed);
            // A low mound: rings out from the middle, a little uneven, with a dip where the last scoop went in.
            const int rings = 7, seg = 28;
            var v = new List<Vector3>();
            var tri = new List<int>();
            v.Add(new Vector3(0f, 0.045f, 0f));
            for (int i = 1; i <= rings; i++)
            {
                float u = i / (float)rings;
                for (int k = 0; k < seg; k++)
                {
                    float a = k * Mathf.PI * 2f / seg;
                    float x = Mathf.Cos(a) * rad * u, z = Mathf.Sin(a) * rad * u;
                    float dip = Mathf.Exp(-((x - rad * 0.35f) * (x - rad * 0.35f) + (z + rad * 0.1f) * (z + rad * 0.1f)) / (rad * rad * 0.06f)) * 0.035f;
                    float y = 0.045f * (1f - u * u) + (float)(rng.NextDouble() - 0.5) * 0.008f - dip;
                    v.Add(new Vector3(x, i == rings ? 0f : y, z));
                }
            }
            for (int k = 0; k < seg; k++) { tri.Add(0); tri.Add(1 + (k + 1) % seg); tri.Add(1 + k); }
            for (int i = 1; i < rings; i++)
                for (int k = 0; k < seg; k++)
                {
                    int a0 = 1 + (i - 1) * seg + k, a1 = 1 + (i - 1) * seg + (k + 1) % seg, b0 = a0 + seg, b1 = a1 + seg;
                    tri.Add(a0); tri.Add(a1); tri.Add(b1); tri.Add(a0); tri.Add(b1); tri.Add(b0);
                }
            var mesh = new Mesh { name = "GrainMound" };
            mesh.SetVertices(v);
            mesh.SetTriangles(tri, 0);
            mesh.RecalculateNormals();
            mesh.RecalculateBounds();
            var go = new GameObject("BarrelGrain");
            go.transform.SetParent(barrel.transform, true);
            go.transform.position = new Vector3(b.center.x, b.max.y + 0.004f, b.center.z);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            go.AddComponent<MeshRenderer>().sharedMaterial = Mat("Job_Grain", new Color(0.66f, 0.54f, 0.33f), 0.04f);
            // The lid, off and leaning against the barrel on its open side, clear of you and the barrel beside it.
            var lid = GameObject.CreatePrimitive(PrimitiveType.Cylinder);
            lid.name = "BarrelLid";
            UnityEngine.Object.DestroyImmediate(lid.GetComponent<Collider>());
            lid.transform.SetParent(barrel.transform, true);
            Vector3 away = -barrel.transform.right;      // toward the wheelbarrow side: the second barrel stands to its right
            lid.transform.position = new Vector3(b.center.x, b.min.y + rad * 0.98f, b.center.z) + away * (rad / 0.86f + 0.05f);
            lid.transform.rotation = Quaternion.LookRotation(Vector3.up, -away) * Quaternion.Euler(-8f, 0f, 0f);
            lid.transform.localScale = new Vector3(rad * 2f, 0.012f, rad * 2f);
            var lr = lid.GetComponent<Renderer>();
            var br = rs[0].sharedMaterial;
            lr.sharedMaterial = br != null ? br : Mat("Job_Wood", new Color(0.4f, 0.28f, 0.16f), 0.1f);
            return go;
        }

        static void Ensure()
        {
            if (steel != null && navy != null && wood != null) return;
            steel = Mat("JobsBannerSteel", new Color(0.32f, 0.33f, 0.35f), 0.45f, 0.6f);
            navy = Mat("JobsBannerNavy", new Color(0.09f, 0.14f, 0.32f), 0.18f);
            red = Mat("JobsBannerRed", new Color(0.55f, 0.09f, 0.08f), 0.18f);
            gold = Mat("JobsBannerGold", new Color(0.86f, 0.66f, 0.22f), 0.22f);
            white = Mat("JobsBannerWhite", new Color(0.86f, 0.85f, 0.8f), 0.18f);
            wood = Mat("JobsGearWood", new Color(0.42f, 0.3f, 0.18f), 0.15f);
        }

        static GameObject Part(PrimitiveType type, Transform parent, Vector3 pos, Vector3 scale, Material m, bool keepCollider = false)
        {
            var g = GameObject.CreatePrimitive(type);
            g.transform.SetParent(parent, false);
            g.transform.localPosition = pos;
            g.transform.localScale = scale;
            if (!keepCollider) Object.DestroyImmediate(g.GetComponent<Collider>());
            var r = g.GetComponent<MeshRenderer>();
            r.sharedMaterial = m;
            if (type != PrimitiveType.Cylinder) r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.On;
            return g;
        }

        /// <summary>One banner pole at <paramref name="at"/>; the cloth faces local +z (out to the street).
        /// Style 0: navy with a gold band; style 1: red with a white band.</summary>
        public static GameObject Make(Transform parent, Vector3 at, float yaw, int style)
        {
            Ensure();
            var root = new GameObject("TeamBanner").transform;
            root.SetParent(parent, false);
            root.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            Material cloth = style == 0 ? navy : red, band = style == 0 ? gold : white;
            Part(PrimitiveType.Cylinder, root, new Vector3(0f, 3.7f, 0f), new Vector3(0.1f, 3.7f, 0.1f), steel, true);      // 7.4 m pole
            Part(PrimitiveType.Cube, root, new Vector3(0f, 0.04f, 0f), new Vector3(0.36f, 0.08f, 0.36f), steel);              // base plate
            Part(PrimitiveType.Cylinder, root, new Vector3(0.62f, 7.1f, 0.06f), new Vector3(0.05f, 0.62f, 0.05f), steel)
                .transform.localRotation = Quaternion.Euler(0f, 0f, 90f);                                                       // arm
            Part(PrimitiveType.Cube, root, new Vector3(0.66f, 5.7f, 0.06f), new Vector3(1.1f, 2.8f, 0.03f), cloth);          // cloth
            Part(PrimitiveType.Cube, root, new Vector3(0.66f, 6.15f, 0.085f), new Vector3(1.1f, 0.34f, 0.01f), band);        // band
            Part(PrimitiveType.Cube, root, new Vector3(0.66f, 4.7f, 0.085f), new Vector3(1.1f, 0.12f, 0.01f), band);         // hem stripe
            Part(PrimitiveType.Cube, root, new Vector3(0.66f, 4.29f, 0.06f), new Vector3(1.14f, 0.05f, 0.05f), steel);       // bottom rod
            return root.gameObject;
        }

        /// <summary>Sports gear on the stall's counter: folded jerseys in both team colors, caps and a row of balls,
        /// set on whatever surface is under <paramref name="at"/> (the counter top), else 1 m up.</summary>
        public static GameObject Gear(Transform parent, Vector3 at, float yaw)
        {
            Ensure();
            float top = at.y + 1f;
            Physics.SyncTransforms();
            foreach (var hit in Physics.RaycastAll(at + Vector3.up * 2.4f, Vector3.down, 2.3f, ~0, QueryTriggerInteraction.Ignore))
                if (hit.normal.y > 0.7f && hit.point.y > at.y + 0.5f && hit.point.y < at.y + 1.4f) { top = hit.point.y; break; }
            Debug.Log($"[Jobs] fan gear at {at}, counter top {top - at.y:F2} m up");
            var root = new GameObject("FanGear").transform;
            root.SetParent(parent, false);
            root.SetPositionAndRotation(new Vector3(at.x, top, at.z), Quaternion.Euler(0f, yaw, 0f));
            if (JobsModels.Has("FanBallWhite")) { Goods(root); return root.gameObject; }
            // Two stacks of folded jerseys, navy and red, each with a band of the other color on top.
            for (int k = 0; k < 2; k++)
            {
                float x = k == 0 ? -0.75f : -0.3f;
                for (int n = 0; n < 4; n++)
                    Part(PrimitiveType.Cube, root, new Vector3(x, 0.035f + n * 0.065f, 0f), new Vector3(0.36f, 0.06f, 0.3f),
                        (n + k) % 2 == 0 ? navy : red).transform.localRotation = Quaternion.Euler(0f, (n % 2) * 4f - 2f, 0f);
                Part(PrimitiveType.Cube, root, new Vector3(x, 0.27f, 0f), new Vector3(0.36f, 0.012f, 0.06f), k == 0 ? gold : white);
            }
            // Caps: a dome and a brim each.
            for (int k = 0; k < 3; k++)
            {
                var cap = new GameObject("Cap").transform;
                cap.SetParent(root, false);
                cap.localPosition = new Vector3(0.12f + k * 0.2f, 0f, -0.02f);
                cap.localRotation = Quaternion.Euler(0f, k * 25f - 20f, 0f);
                Material m = k == 1 ? red : navy;
                Part(PrimitiveType.Sphere, cap, new Vector3(0f, 0.04f, 0f), new Vector3(0.17f, 0.1f, 0.17f), m);
                Part(PrimitiveType.Cube, cap, new Vector3(0f, 0.008f, 0.12f), new Vector3(0.14f, 0.012f, 0.1f), m);
            }
            // Balls in a row at the front edge.
            for (int k = 0; k < 3; k++)
                Part(PrimitiveType.Sphere, root, new Vector3(0.75f + k * 0.24f, 0.11f, 0.02f), Vector3.one * 0.22f, k == 1 ? white : gold);
            return root.gameObject;
        }

        /// <summary>The goods as real things (B1984; models of Tools/world/build_job_tools.py): two stacks of folded jerseys,
        /// caps, soccer balls on a low wooden rack so they don't roll, and jerseys on hangers along the counter's front.
        /// Local +z is the customer's side; everything stands on the counter top (y 0) or hangs against its front.</summary>
        static void Goods(Transform root)
        {
            Quaternion Yaw(float y) => Quaternion.Euler(0f, y, 0f);
            for (int k = 0; k < 2; k++)                                   // folded jerseys, four high, each a little askew
                for (int n = 0; n < 4; n++)
                    JobsModels.Place((n + k) % 2 == 0 ? "FanJerseyNavy" : "FanJerseyRed", root,
                        new Vector3(k == 0 ? -0.78f : -0.36f, n * 0.041f, 0f), Yaw((n % 2) * 5f - 2.5f + k * 3f));
            for (int k = 0; k < 3; k++)                                   // caps, bills to the customer
                JobsModels.Place(k == 1 ? "FanCapRed" : "FanCapNavy", root, new Vector3(0.02f + k * 0.25f, 0f, -0.02f), Yaw(k * 22f - 20f));
            // balls on a rack: two rails with a gap the balls sit in
            foreach (float z in new[] { -0.05f, 0.09f })
                Part(PrimitiveType.Cube, root, new Vector3(1.0f, 0.015f, z), new Vector3(0.78f, 0.03f, 0.03f), wood);
            for (int k = 0; k < 3; k++)
                JobsModels.Place(k == 1 ? "FanBallGold" : "FanBallWhite", root, new Vector3(0.75f + k * 0.25f, 0.117f, 0.02f), Quaternion.Euler(k * 70f, k * 40f + 15f, 0f));
            // (The jerseys on hangers are on their own rail beside the stall: see Rail.)
        }

        /// <summary>A garment rail beside the fan stall with three team jerseys on hangers, faces to the customers (local
        /// +z). Two tries to hang them on the counter's front by a ray found nothing to hang on (builds 3713 and 3729),
        /// so they have a rail of their own: steel uprights on feet, a top bar 1.56 m up, a peg for each hanger.</summary>
        public static GameObject Rail(Transform parent, Vector3 at, float yaw)
        {
            Ensure();
            if (!JobsModels.Has("FanJerseyHungNavy")) return null;
            var root = new GameObject("FanRail").transform;
            root.SetParent(parent, false);
            root.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            const float H = 1.56f, W = 0.85f;
            foreach (float x in new[] { -W, W })
            {
                Part(PrimitiveType.Cylinder, root, new Vector3(x, H / 2f, 0f), new Vector3(0.035f, H / 2f, 0.035f), steel);                  // upright
                Part(PrimitiveType.Cube, root, new Vector3(x, 0.02f, 0f), new Vector3(0.05f, 0.04f, 0.5f), steel);                          // foot
            }
            Part(PrimitiveType.Cylinder, root, new Vector3(0f, H, 0f), new Vector3(0.03f, W, 0.03f), steel)
                .transform.localRotation = Quaternion.Euler(0f, 0f, 90f);                                                                    // top bar
            Part(PrimitiveType.Cylinder, root, new Vector3(0f, 0.25f, 0f), new Vector3(0.025f, W, 0.025f), steel)
                .transform.localRotation = Quaternion.Euler(0f, 0f, 90f);                                                                    // low brace
            for (int k = 0; k < 3; k++)
            {
                float x = (k - 1) * 0.56f;
                Part(PrimitiveType.Cylinder, root, new Vector3(x, H - 0.005f, 0.045f), new Vector3(0.012f, 0.045f, 0.012f), steel)
                    .transform.localRotation = Quaternion.Euler(90f, 0f, 0f);                                                                // peg, out toward the customers
                JobsModels.Place(k == 1 ? "FanJerseyHungRed" : "FanJerseyHungNavy", root, new Vector3(x, H + 0.008f, 0.07f), Quaternion.identity);
            }
            var box = root.gameObject.AddComponent<BoxCollider>();      // you walk around it, not through it
            box.center = new Vector3(0f, 0.8f, 0.03f);
            box.size = new Vector3(1.85f, 1.6f, 0.5f);
            Debug.Log($"[Jobs] fan rail at {at}");
            return root.gameObject;
        }
    }
}
