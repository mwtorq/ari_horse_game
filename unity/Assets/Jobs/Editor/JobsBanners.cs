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
            // jerseys pinned along the customers' side of the counter, where the stall shows them off: found by a ray from
            // the street side, so they lie against the counter's front whatever its depth (nothing floats or clips, B1434)
            // The tent's skirt has no collider (build 3710 found no front and hung nothing), so the meshes near the counter
            // get one for the length of the ray only.
            var lent = new System.Collections.Generic.List<MeshCollider>();
            Vector3 mid = root.TransformPoint(new Vector3(0f, -0.5f, 0.5f));
            foreach (var mf in UnityEngine.Object.FindObjectsByType<MeshFilter>(FindObjectsSortMode.None))
            {
                if (mf.sharedMesh == null || mf.transform.IsChildOf(root)) continue;      // (a tent's own collider is one box around all of it: the ray starts inside it, build 3713)
                var mr = mf.GetComponent<MeshRenderer>();
                if (mr == null || mr.bounds.SqrDistance(mid) > 1f) continue;
                var mc = mf.gameObject.AddComponent<MeshCollider>();
                mc.sharedMesh = mf.sharedMesh;
                lent.Add(mc);
            }
            Physics.SyncTransforms();
            float front = float.NaN;
            var ray = new Ray(root.TransformPoint(new Vector3(0f, -0.5f, 1.6f)), -root.forward);
            foreach (var mc in lent)
            {
                if (!mc.Raycast(ray, out var hit, 1.6f)) continue;
                float z = root.InverseTransformPoint(hit.point).z;
                if (Vector3.Dot(hit.normal, root.forward) > 0.7f && (float.IsNaN(front) || z > front)) front = z;
            }
            foreach (var mc in lent) UnityEngine.Object.DestroyImmediate(mc);
            if (float.IsNaN(front)) { Debug.Log("[Jobs] fan gear: no counter front found, no jerseys hung"); return; }
            Debug.Log($"[Jobs] fan gear: jerseys hung on the counter front {front:0.00} m out");
            for (int k = 0; k < 5; k++)
                JobsModels.Place(k % 2 == 0 ? "FanJerseyHungNavy" : "FanJerseyHungRed", root,
                    new Vector3(-1.2f + k * 0.6f, -0.03f, front + 0.05f), Quaternion.Euler(-3f, 0f, 0f));
        }
    }
}
