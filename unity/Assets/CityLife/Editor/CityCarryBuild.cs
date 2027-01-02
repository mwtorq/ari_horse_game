using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace CityLife.EditorTools
{
    /// <summary>
    /// Shopping bags, briefcases and coffee cups for the city walkers (B1168), shared by every walker that carries one:
    /// open paper bags with something in them, a leather briefcase with brass latches, and a takeaway cup with a card
    /// sleeve and lid, from Art/Carry_Items.fbx (B2109, Tools/city/build_carry_items.py). The plain shapes made in code
    /// below stand in only if that file is missing. Office
    /// workers mostly carry a briefcase or a coffee; others now and then a shopping bag or a coffee; children now and then a balloon or an ice cream cone (B2513).
    /// </summary>
    static class CityCarryBuild
    {
        static readonly Dictionary<string, (Mesh mesh, Material[] mats)> made = new Dictionary<string, (Mesh, Material[])>();
        static readonly Dictionary<string, Material> mats = new Dictionary<string, Material>();

        static Material Mat(string name, Color c, float smooth, float metal = 0f)
        {
            if (mats.TryGetValue(name, out var m) && m != null) return m;
            var sh = Shader.Find("Universal Render Pipeline/Lit") ?? Shader.Find("Standard");
            m = new Material(sh) { name = "CityCarry_" + name };
            m.SetColor("_BaseColor", c);
            m.SetFloat("_Smoothness", smooth);
            m.SetFloat("_Metallic", metal);
            return mats[name] = m;
        }

        /// <summary>Gives walker go something to carry (or nothing), from its body name and a seeded roll, or what sure says.</summary>
        public static void Give(GameObject go, string body, bool child, System.Random rnd, string sure = null)
        {
            if (child) return;
            var anim = go.GetComponent<Animator>();
            var hand = anim != null && anim.isHuman ? anim.GetBoneTransform(HumanBodyBones.RightHand) : null;
            if (hand == null) return;
            double r = rnd.NextDouble();
            bool office = body.Contains("Business");
            string kind = office ? (r < 0.4 ? "brief" : r < 0.6 ? "cup" : null) : (r < 0.28 ? (rnd.Next(2) == 0 ? "bag_kraft" : "bag_white") : r < 0.42 ? "cup" : null);
            kind = sure ?? kind;
            if (kind == null) return;
            if (kind.StartsWith("stroller_")) { var w = go.GetComponent<CityWalker>(); if (w != null) w.push = Pushed(go, kind.Substring(9)); return; }
            var (mesh, ms) = Model(kind);
            var item = new GameObject("Carry_" + kind);
            item.transform.SetParent(go.transform, false);
            item.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mr = item.AddComponent<MeshRenderer>();
            mr.sharedMaterials = ms;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.On;
            item.layer = go.layer;
            var c = go.AddComponent<CityCarry>();
            c.hand = hand; c.item = item.transform;
            // Pivots are at the grip: handles for bags and the case, the middle of the cup.
            c.cup = kind == "cup";
            c.Place();
        }

        /// <summary>A stroller (B2387) in the navy or sand fabric: the body, and the two pairs of wheels about their axles.</summary>
        public static Transform Stroller(Transform parent, string fabric, int layer, out Transform rear, out Transform front)
        {
            rear = front = null;
            const string art = "Assets/CityLife/Art/Stroller";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.jpg");
            if (model == null || picture == null) { Debug.LogWarning("[CityLife] strollers FAIL: Stroller.fbx or Stroller_col.jpg is missing"); return null; }
            var look = Mat("Stroller", Color.white, 0.22f);
            look.SetTexture("_BaseMap", picture);
            var cart = new GameObject("Stroller_" + fabric) { layer = layer }.transform;
            cart.SetParent(parent, false);
            Transform Part(string name, Vector3 axle)
            {
                string key = "stroller_" + name;
                if (!made.TryGetValue(key, out var m) || m.mesh == null)
                {
                    MeshFilter part = null;
                    foreach (var f in model.GetComponentsInChildren<MeshFilter>(true)) if (f.name == "Stroller_" + name) part = f;
                    if (part == null) { Debug.LogWarning("[CityLife] strollers FAIL: no Stroller_" + name); return null; }
                    var one = new Mesh { name = "City_" + key };
                    one.CombineMeshes(new[] { new CombineInstance { mesh = part.sharedMesh, transform = Matrix4x4.Translate(-axle) * part.transform.localToWorldMatrix } }, true, true);
                    made[key] = m = (one, new[] { look });
                }
                var go = new GameObject(name) { layer = layer };
                go.transform.SetParent(cart, false);
                go.transform.localPosition = axle;
                go.AddComponent<MeshFilter>().sharedMesh = m.mesh;
                go.AddComponent<MeshRenderer>().sharedMaterials = m.mats;
                return go.transform;
            }
            Part(fabric, Vector3.zero);
            rear = Part("Rear", new Vector3(0f, CityStroller.Rear.x, CityStroller.Rear.y));
            front = Part("Front", new Vector3(0f, CityStroller.Front.x, CityStroller.Front.y));
            var solid = cart.gameObject.AddComponent<BoxCollider>();
            solid.center = new Vector3(0f, 0.52f, 0.52f); solid.size = new Vector3(0.50f, 0.98f, 0.76f);
            return cart;
        }

        static readonly string[] Cloths = { "black", "navy", "black", "wine", "black", "green", "navy" };

        /// <summary>An umbrella (B2503, Tools/city/build_umbrella.py), put away until it rains. Every other one or so is black.</summary>
        public static void Umbrella(GameObject go, int which)
        {
            const string art = "Assets/CityLife/Art/Umbrella";
            string kind = "Umbrella_" + Cloths[which % Cloths.Length];
            if (!made.TryGetValue(kind, out var m) || m.mesh == null)
            {
                var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
                var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.jpg");
                MeshFilter part = null;
                if (model != null) foreach (var f in model.GetComponentsInChildren<MeshFilter>(true)) if (f.name == kind) part = f;
                if (part == null || picture == null) { Debug.LogWarning("[CityLife] umbrellas FAIL: no " + kind + " or Umbrella_col.jpg"); return; }
                var one = new Mesh { name = "City_" + kind };
                one.CombineMeshes(new[] { new CombineInstance { mesh = part.sharedMesh, transform = part.transform.localToWorldMatrix } }, true, true);
                var look = Mat("Umbrella", Color.white, 0.42f);               // wet cloth
                look.SetTexture("_BaseMap", picture);
                made[kind] = m = (one, new[] { look });
            }
            var item = new GameObject(kind) { layer = go.layer };
            item.transform.SetParent(go.transform, false);
            item.AddComponent<MeshFilter>().sharedMesh = m.mesh;
            item.AddComponent<MeshRenderer>().sharedMaterials = m.mats;
            item.SetActive(false);
            go.AddComponent<CityUmbrella>().item = item.transform;
        }

        static readonly string[] Treats = { "red", null, "cone", null, "yellow", "cone", null, "blue" };

        /// <summary>What the city's n-th child has in hand (B2513, Tools/city/build_kid_treats.py): a balloon on a string, an ice cream cone, or nothing.</summary>
        public static void Treat(GameObject go, int which)
        {
            string kind = Treats[which % Treats.Length];
            if (kind == null) return;
            var anim = go.GetComponent<Animator>();
            var hand = anim != null && anim.isHuman ? anim.GetBoneTransform(HumanBodyBones.RightHand) : null;
            const string art = "Assets/CityLife/Art/Kid_Treats";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.jpg");
            if (hand == null || model == null || picture == null) { Debug.LogWarning("[CityLife] treats FAIL: no hand, or Kid_Treats.fbx or Kid_Treats_col.jpg is missing"); return; }
            bool cone = kind == "cone";
            if (!made.TryGetValue("Treat_" + kind, out var m) || m.mesh == null)
            {
                MeshFilter part = null;
                foreach (var f in model.GetComponentsInChildren<MeshFilter>(true)) if (f.name == "Treat_" + kind) part = f;
                if (part == null) { Debug.LogWarning("[CityLife] treats FAIL: no Treat_" + kind); return; }
                var one = new Mesh { name = "City_Treat_" + kind };
                one.CombineMeshes(new[] { new CombineInstance { mesh = part.sharedMesh, transform = part.transform.localToWorldMatrix } }, true, true);
                var look = Mat(cone ? "Cone" : "Balloon", Color.white, cone ? 0.25f : 0.82f);                 // stretched latex shines
                look.SetTexture("_BaseMap", picture);
                made["Treat_" + kind] = m = (one, new[] { look });
            }
            Transform Piece(string name, Mesh mesh, Material[] mats)
            {
                var g = new GameObject(name) { layer = go.layer };
                g.transform.SetParent(go.transform, false);
                if (mesh != null) { g.AddComponent<MeshFilter>().sharedMesh = mesh; g.AddComponent<MeshRenderer>().sharedMaterials = mats; }
                return g.transform;
            }
            var c = go.AddComponent<CityCarry>();
            c.hand = hand;
            c.cup = cone;
            c.item = Piece(cone ? "Treat_cone" : "Treat_string_end", cone ? m.mesh : null, m.mats);
            if (cone) { c.girth = 0.0165f; c.lipUp = 0.124f; c.lipOut = 0.024f; c.sips = new Vector2(5f, 11f); }      // held by the waffle, and tasted often
            c.Place();
            if (cone) return;
            if (!made.TryGetValue("Treat_string", out var s) || s.mesh == null)
            {
                var kit = new CityPlayground.Kit();
                kit.Tube(new List<Vector3> { Vector3.zero, Vector3.up * 0.5f, Vector3.up }, 0.0016f, 4, false);
                var thread = new Mesh { name = "City_Treat_string" };
                thread.SetVertices(kit.v); thread.SetNormals(kit.n); thread.SetUVs(0, kit.uv); thread.SetTriangles(kit.t, 0);
                thread.RecalculateBounds();
                made["Treat_string"] = s = (thread, new[] { Mat("BalloonString", new Color(0.86f, 0.86f, 0.84f), 0.1f) });
            }
            var b = go.AddComponent<CityBalloon>();
            b.held = c.item;
            b.balloon = Piece("Treat_balloon", m.mesh, m.mats);
            b.line = Piece("Treat_string", s.mesh, s.mats);
            b.Place();
        }

        static CityStroller Pushed(GameObject go, string fabric)
        {
            var cart = Stroller(go.transform, fabric, go.layer, out Transform rear, out Transform front);
            if (cart == null) return null;
            cart.localScale = Vector3.one / Mathf.Max(0.01f, go.transform.lossyScale.y);          // people differ in height, strollers don't
            var s = go.AddComponent<CityStroller>();
            s.cart = cart; s.rear = rear; s.front = front;
            s.Place();
            return s;
        }

        /// <summary>A kick scooter and a helmet for the city's n-th child (B2530, Tools/city/build_kick_scooter.py), if that is one who rides:
        /// a boy early in the pool and a girl, both with nothing in hand (<see cref="Treats"/>).</summary>
        public static void Scooter(GameObject go, int which)
        {
            if (which != 1 && which != 6) return;
            const string art = "Assets/CityLife/Art/Kick_Scooter";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.png");
            if (model == null || picture == null) { Debug.LogWarning("[CityLife] scooters FAIL: Kick_Scooter.fbx or Kick_Scooter_col.png is missing"); return; }
            bool girl = go.name.Contains("Female");
            Transform Piece(string name, Transform under)
            {
                if (!made.TryGetValue(name, out var m) || m.mesh == null)
                {
                    MeshFilter part = null;
                    foreach (var f in model.GetComponentsInChildren<MeshFilter>(true)) if (f.name == name) part = f;
                    if (part == null) { Debug.LogWarning("[CityLife] scooters FAIL: no " + name); return null; }
                    var one = new Mesh { name = "City_" + name };
                    one.CombineMeshes(new[] { new CombineInstance { mesh = part.sharedMesh, transform = part.transform.localToWorldMatrix } }, true, true);
                    var look = Mat("Scooter", Color.white, 0.55f);
                    look.SetTexture("_BaseMap", picture);
                    made[name] = m = (one, new[] { look });
                }
                var g = new GameObject(name) { layer = go.layer };
                g.transform.SetParent(under, false);
                g.AddComponent<MeshFilter>().sharedMesh = m.mesh;
                g.AddComponent<MeshRenderer>().sharedMaterials = m.mats;
                return g.transform;
            }
            var s = go.AddComponent<CityScooter>();
            s.board = Piece(girl ? "Scooter_1" : "Scooter_0", go.transform);
            var helmet = Piece(girl ? "Helmet_Female" : "Helmet_Male", go.transform);                 // made for the head as the body stands in its model, which is how it stands now
            Transform head = null;
            foreach (var t in go.GetComponentsInChildren<Transform>(true)) if (t.name.EndsWith(" Head")) head = t;
            if (s.board == null || helmet == null || head == null) { Debug.LogWarning("[CityLife] scooters FAIL: parts missing"); return; }
            float scale = Mathf.Max(0.01f, go.transform.lossyScale.y), high = (head.position.y - go.transform.position.y) / scale, should = girl ? 1.249f : 1.254f;
            if (Mathf.Abs(high - should) > 0.02f) Debug.LogWarning($"[CityLife] scooters FAIL: the head of {go.name} is {high:0.000} m up, its helmet was made for {should:0.000}");
            helmet.SetParent(head, true);
            s.board.localScale = Vector3.one / scale;                                   // children differ in height, scooters don't
            if (!s.Fit()) { Debug.LogWarning("[CityLife] scooters FAIL: joints missing on " + go.name); return; }
            s.Place();
        }

        static (Mesh, Material[]) Model(string kind)
        {
            if (made.TryGetValue(kind, out var m) && m.mesh != null) return m;
            const string art = "Assets/CityLife/Art/Carry_Items";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.jpg");
            MeshFilter part = null;
            if (model != null) foreach (var f in model.GetComponentsInChildren<MeshFilter>(true)) if (f.name == "Carry_" + kind) part = f;
            if (part != null && part.sharedMesh != null && picture != null)
            {
                var one = new Mesh { name = "CityCarry_" + kind };
                one.CombineMeshes(new[] { new CombineInstance { mesh = part.sharedMesh, transform = part.transform.localToWorldMatrix } }, true, true);
                var look = Mat("Items", Color.white, 0.25f);
                look.SetTexture("_BaseMap", picture);
                return made[kind] = (one, new[] { look });
            }
            Debug.LogWarning("[CityLife] carried items FAIL: no Carry_" + kind + " in Carry_Items.fbx, plain shapes used");
            var parts = new List<(CityPlayground.Kit kit, Material mat)>();
            CityPlayground.Kit K(Material mat) { var k = new CityPlayground.Kit(); parts.Add((k, mat)); return k; }
            if (kind.StartsWith("bag"))
            {
                bool kraft = kind == "bag_kraft";
                var paper = K(kraft ? Mat("Kraft", new Color(0.66f, 0.5f, 0.33f), 0.15f) : Mat("WhitePaper", new Color(0.86f, 0.85f, 0.82f), 0.2f));
                // A gusseted paper bag 32 x 12 x 38 cm hanging below the handles, its top edge folded over.
                paper.Box(new Vector3(0f, -0.06f - 0.19f, 0f), new Vector3(0.12f, 0.38f, 0.32f), Quaternion.identity);
                paper.Box(new Vector3(0f, -0.075f, 0f), new Vector3(0.124f, 0.03f, 0.324f), Quaternion.identity);
                var band = K(kraft ? Mat("BagBandGreen", new Color(0.12f, 0.3f, 0.18f), 0.25f) : Mat("BagBandNavy", new Color(0.1f, 0.14f, 0.3f), 0.25f));
                band.Box(new Vector3(0f, -0.3f, 0f), new Vector3(0.122f, 0.07f, 0.322f), Quaternion.identity);
                var handle = K(kraft ? Mat("KraftCord", new Color(0.55f, 0.42f, 0.28f), 0.1f) : Mat("WhiteCord", new Color(0.8f, 0.8f, 0.78f), 0.1f));
                foreach (float x in new[] { -0.045f, 0.045f })
                {
                    var path = new List<Vector3>();
                    for (int i = 0; i <= 10; i++)
                    {
                        float a = Mathf.PI * i / 10f;
                        path.Add(new Vector3(x, -0.06f + Mathf.Sin(a) * 0.065f, -Mathf.Cos(a) * 0.06f));
                    }
                    handle.Tube(path, 0.0035f, 6, false);
                }
            }
            else if (kind == "brief")
            {
                var leather = K(Mat("Leather", new Color(0.12f, 0.08f, 0.06f), 0.35f));
                leather.Box(new Vector3(0f, -0.06f - 0.16f, 0f), new Vector3(0.09f, 0.31f, 0.42f), Quaternion.identity);
                leather.Tube(new List<Vector3> { new Vector3(0f, -0.06f, -0.06f), new Vector3(0f, 0f, -0.05f), new Vector3(0f, 0.005f, 0.05f), new Vector3(0f, -0.06f, 0.06f) }, 0.009f, 8, true);
                var brass = K(Mat("Brass", new Color(0.72f, 0.58f, 0.3f), 0.7f, 0.9f));
                foreach (float z in new[] { -0.12f, 0.12f }) brass.Box(new Vector3(0f, -0.1f, z), new Vector3(0.096f, 0.03f, 0.03f), Quaternion.identity);
            }
            else
            {
                // Takeaway cup: tapered white cup, brown card sleeve, white lid.
                var cup = K(Mat("CupWhite", new Color(0.9f, 0.9f, 0.88f), 0.35f));
                var ring = new List<Vector3> { new Vector3(0f, -0.065f, 0f), new Vector3(0f, 0.065f, 0f) };
                cup.Sweep(ring, Circle(0.037f, 16), Vector3.forward, true);
                cup.Sweep(new List<Vector3> { new Vector3(0f, 0.065f, 0f), new Vector3(0f, 0.078f, 0f) }, Circle(0.044f, 16), Vector3.forward, true);
                var sleeve = K(Mat("CupSleeve", new Color(0.5f, 0.35f, 0.22f), 0.15f));
                sleeve.Sweep(new List<Vector3> { new Vector3(0f, -0.025f, 0f), new Vector3(0f, 0.035f, 0f) }, Circle(0.04f, 16), Vector3.forward, false);
            }
            // Gather into one mesh with a submesh per part.
            var mesh = new Mesh { name = "CityCarry_" + kind };
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>();
            var subs = new List<List<int>>(); var ms = new List<Material>();
            foreach (var (kit, mat) in parts)
            {
                int at = v.Count;
                v.AddRange(kit.v); n.AddRange(kit.n); uv.AddRange(kit.uv);
                var t = new List<int>(); foreach (int i in kit.t) t.Add(i + at);
                subs.Add(t); ms.Add(mat);
            }
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv);
            mesh.subMeshCount = subs.Count;
            for (int i = 0; i < subs.Count; i++) mesh.SetTriangles(subs[i], i);
            mesh.RecalculateBounds();
            var res = (mesh, ms.ToArray());
            made[kind] = res;
            return res;
        }

        static List<Vector2> Circle(float r, int sides)
        {
            var l = new List<Vector2>();
            for (int i = 0; i < sides; i++) { float a = -i * Mathf.PI * 2f / sides; l.Add(new Vector2(Mathf.Cos(a), Mathf.Sin(a)) * r); }
            return l;
        }
    }
}
