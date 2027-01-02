using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace CityLife.EditorTools
{
    /// <summary>Horse-drawn carriages waiting beside Central Park (B2430): an open carriage for four at the park's curb, a horse in
    /// harness between its shafts and a driver in a top hat on the sidewalk. Each takes the room of two parked cars. The four
    /// passengers' seats can be sat on, from the sidewalk.</summary>
    static class CityCarriageBuild
    {
        const int Pool = 2, Most = 6;
        const float Shown = 90f, Ahead = 3.35f, Back = -1.8f;              // the loops, and the carriage's middle, along the place
        /// <summary>Central Park's middle, and how far its four streets run from it.</summary>
        static readonly Vector2 Park = new Vector2(3709f, 3609f);
        const float Street = 74f;
        static readonly Vector3 DriverAt = new Vector3(1.68f, 0f, 1.35f);
        const float DriverYaw = -62f;
        /// <summary>Business_Male_04's hat: from his head's bone, in his own upright axes (measured on the model).</summary>
        static readonly Vector3 HatAt = new Vector3(0.003f, 0.142f, 0.014f);

        /// <summary>Takes pairs of parking places next to each other, on the park's side of its four streets, for the carriages.</summary>
        internal static string Make(CityLife cl, Transform root, List<Vector3> spots, List<float> yaws)
        {
            const string art = "Assets/CityLife/Art/Carriage";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.jpg");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            MeshFilter Find(string name) => model != null ? model.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.name == name) : null;
            MeshFilter near = Find("Carriage"), far = Find("Carriage_Far"), shafts = Find("Carriage_Shafts"), hat = Find("Carriage_Hat");
            if (near == null || far == null || shafts == null || hat == null || picture == null || lit == null) { Debug.LogWarning("[CityLife] carriages FAIL: Carriage files missing"); return "none"; }

            // ---- where
            var at = new List<Vector3>(); var turn = new List<float>();
            int beside = 0, stood = 0;
            for (int i = 0; i + 1 < spots.Count && at.Count < Most; i++)
            {
                float Off(Vector3 p) => Mathf.Max(Mathf.Abs(p.x - Park.x), Mathf.Abs(p.z - Park.y));
                if (Off(spots[i]) > Street - 4f || Off(spots[i]) < Street - 8f || Off(spots[i + 1]) > Street - 4f) continue;
                Vector3 way = Quaternion.Euler(0f, yaws[i], 0f) * Vector3.forward, gap = CityLife.Flat(spots[i + 1] - spots[i]);
                float along = Vector3.Dot(gap, way);
                if (Mathf.Abs(Mathf.DeltaAngle(yaws[i], yaws[i + 1])) > 1f || along < 5.9f || along > 7.4f || (gap - way * along).sqrMagnitude > 0.01f) continue;
                beside++;
                Vector3 mid = (spots[i] + spots[i + 1]) * 0.5f;
                if (at.Any(o => CityLife.Flat(o - mid).sqrMagnitude < 30f * 30f)) continue;
                // Room on the sidewalk for the driver: no tree, lamp or bench there.
                Vector3 man = mid + Quaternion.Euler(0f, yaws[i], 0f) * DriverAt;
                man.y = cl.walkY;
                if (Physics.CheckCapsule(man + Vector3.up * 0.45f, man + Vector3.up * 1.6f, 0.35f, ~(1 << 2), QueryTriggerInteraction.Ignore)) { stood++; continue; }
                at.Add(mid); turn.Add(yaws[i]);
                spots.RemoveRange(i, 2); yaws.RemoveRange(i, 2);
                i--;
            }
            if (at.Count == 0) { Debug.LogWarning($"[CityLife] carriages FAIL: no place beside Central Park ({beside} pairs of parking places, {stood} with something where the driver stands)"); return "none"; }

            // ---- the pool
            var look = new Material(lit) { name = "City_Landau" };
            look.SetTexture("_BaseMap", picture);
            look.SetFloat("_Smoothness", 0.45f);
            var leather = new Material(lit) { name = "City_Reins" };
            leather.SetColor("_BaseColor", new Color(0.07f, 0.06f, 0.055f));
            leather.SetFloat("_Smoothness", 0.35f);
            MeshRenderer Part(MeshFilter what, Transform under, bool shadow)
            {
                var go = Object.Instantiate(what.gameObject, under);                 // keeps the model file's own turn
                go.name = what.name;
                go.layer = 2;
                go.transform.localPosition = Vector3.zero;
                var mr = go.GetComponent<MeshRenderer>();
                mr.sharedMaterial = look;
                mr.shadowCastingMode = shadow ? UnityEngine.Rendering.ShadowCastingMode.On : UnityEngine.Rendering.ShadowCastingMode.Off;
                return mr;
            }
            Transform Empty(string name, Transform under, Vector3 where)
            {
                var t = new GameObject(name) { layer = 2 }.transform;
                t.SetParent(under, false);
                t.localPosition = where;
                return t;
            }
            var holder = new GameObject("Carriages").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            People.EditorTools.PeopleBuilder.EnsureBuilt();
            float view = 2f * Mathf.Tan(30f * Mathf.Deg2Rad), size = 1f;
            var pool = new List<GameObject>();
            int drivers = 0;
            for (int k = 0; k < Pool; k++)
            {
                var site = new GameObject("CarriagePlace_" + (k + 1)) { layer = 2 };
                site.transform.SetParent(holder, false);
                var carriage = site.AddComponent<CityCarriage>();
                carriage.number = k;
                var rig = Empty("Carriage", site.transform, new Vector3(0f, 0f, Back));
                carriage.rig = rig.gameObject;
                carriage.shafts = Empty("Shafts", rig, new Vector3(0f, CityCarriage.Hinge.x, CityCarriage.Hinge.y));
                var lods = rig.gameObject.AddComponent<LODGroup>();
                lods.fadeMode = LODFadeMode.None;
                var close = Part(near, rig, true); var off = Part(far, rig, false); var poles = Part(shafts, carriage.shafts, true);
                lods.SetLODs(new[] { new LOD(0.3f, new Renderer[] { close, poles }), new LOD(0.05f, new Renderer[] { off, poles }) });
                lods.RecalculateBounds();
                lods.SetLODs(new[] { new LOD(Mathf.Min(0.9f, lods.size / (22f * view)), new Renderer[] { close, poles }), new LOD(lods.size / (Shown * view), new Renderer[] { off, poles }) });
                size = lods.size;
                carriage.lamps = Lamps(rig);
                // The reins and the traces; CityCarriage hangs them once the horse is there.
                carriage.straps = new[] { "ReinL", "ReinR", "TraceL", "TraceR" }.Select(n =>
                {
                    var s = Empty(n, rig, Vector3.zero).gameObject.AddComponent<LineRenderer>();
                    s.sharedMaterial = leather;
                    s.useWorldSpace = false;
                    s.positionCount = 0;
                    s.startWidth = s.endWidth = n[0] == 'R' ? 0.016f : 0.028f;
                    s.numCornerVertices = 1;
                    s.generateLightingData = true;
                    s.shadowCastingMode = n[0] == 'R' ? UnityEngine.Rendering.ShadowCastingMode.Off : UnityEngine.Rendering.ShadowCastingMode.On;
                    return s;
                }).ToArray();
                // Solid: the body up to its seats, the seat backs, the driver's box and the wheels on each side.
                void Solid(Vector3 c, Vector3 s) { var b = rig.gameObject.AddComponent<BoxCollider>(); b.center = c; b.size = s; }
                Solid(new Vector3(0f, 0.50f, 0.02f), new Vector3(1.66f, 0.72f, 2.74f));
                Solid(new Vector3(0f, 1.15f, -1.20f), new Vector3(1.12f, 0.60f, 0.24f));
                Solid(new Vector3(0f, 1.25f, 0.98f), new Vector3(1.0f, 0.80f, 0.44f));
                Solid(new Vector3(0f, 1.05f, 1.45f), new Vector3(0.84f, 0.60f, 0.52f));
                Solid(new Vector3(0f, 0.80f, 2.55f), new Vector3(0.96f, 0.50f, 1.70f));

                // Two places on each seat. They are got into from the sidewalk; the one on the box is the driver's.
                foreach (var (x, z, yaw) in new[] { (0.235f, -0.80f, 0f), (-0.235f, -0.80f, 0f), (0.235f, 0.42f, 180f), (-0.235f, 0.42f, 180f) })
                {
                    float top = yaw == 0f ? 0.965f : 0.945f;
                    var place = Empty("SeatSpot", rig, new Vector3(x, top, z));
                    place.localRotation = Quaternion.Euler(0f, yaw, 0f);
                    var spot = place.gameObject.AddComponent<global::World.SeatSpot>();
                    spot.width = 0.46f; spot.depth = 0.44f; spot.height = top - 0.563f; spot.back = true;
                    spot.model = rig;
                }

                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>(People.EditorTools.PeopleBuilder.PrefabDir + "/Background_Business_Male_04.prefab");
                if (prefab == null) Debug.LogWarning("[CityLife] carriages FAIL: no body Business_Male_04 for the driver");
                else
                {
                    var p = (GameObject)PrefabUtility.InstantiatePrefab(prefab, rig);
                    PrefabUtility.UnpackPrefabInstance(p, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                    p.name = "CarriageDriver";
                    p.transform.localPosition = new Vector3(DriverAt.x, cl.walkY - cl.roadY, DriverAt.z - Back);
                    p.transform.localRotation = Quaternion.Euler(0f, DriverYaw, 0f);
                    foreach (var mb in p.GetComponents<MonoBehaviour>())
                    {
                        string n = mb != null ? mb.GetType().FullName : "";
                        if (n == "People.PersonWander" || n == "People.PersonInfo" || n == "People.MerWander") Object.DestroyImmediate(mb);
                    }
                    foreach (var c in p.GetComponentsInChildren<Collider>(true)) Object.DestroyImmediate(c);
                    foreach (var t in p.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = 2;
                    var body = p.AddComponent<CapsuleCollider>();
                    body.center = new Vector3(0f, 0.9f, 0f); body.height = 1.8f; body.radius = 0.25f;
                    var an = p.GetComponent<Animator>();
                    an.applyRootMotion = false;
                    an.cullingMode = AnimatorCullingMode.AlwaysAnimate;                // CityCarriage stops it from 55 m off
                    carriage.driver = an;
                    // His hat, held by the head's bone: he stands upright in the file, so it goes on from above.
                    var head = p.GetComponentsInChildren<Transform>(true).FirstOrDefault(t => t.name.EndsWith(" Head") || t.name.EndsWith("_Head"));
                    if (head == null) Debug.LogWarning("[CityLife] carriages FAIL: no head bone for the driver's hat");
                    else
                    {
                        float tall = p.transform.lossyScale.y;
                        var worn = Empty("TopHat", p.transform, Vector3.zero);
                        worn.SetPositionAndRotation(head.position + p.transform.rotation * (HatAt * tall), p.transform.rotation * Quaternion.Euler(-4f, 0f, 0f));
                        Part(hat, worn, true);
                        worn.SetParent(head, true);
                    }
                    drivers++;
                }
                rig.gameObject.SetActive(false);
                site.SetActive(false);
                pool.Add(site);
            }
            var mover = holder.gameObject.AddComponent<CityParking>();
            mover.life = cl;
            mover.spots = at.ToArray();
            mover.yaws = turn.ToArray();
            mover.cars = pool.ToArray();
            mover.halves = Enumerable.Repeat(new Vector3(0.9f, 0.7f, 3.5f), pool.Count).ToArray();
            mover.radius = 3.8f;
            mover.lodSize = size; mover.lodEnd = size / (Shown * view);
            return $"{at.Count} places beside Central Park, a pool of {pool.Count} with {drivers} drivers";
        }

        static Mesh flame, glow;
        static Material flameLook, glowLook;

        /// <summary>The two lamps after dark: their panes lit warm, and the halo an eye sees round them (CityLife/LampGlare, from
        /// ahead, behind and the side each lamp is on). CityCarriage switches them on.</summary>
        static GameObject Lamps(Transform rig)
        {
            var go = new GameObject("Lamps") { layer = 2 };
            go.transform.SetParent(rig, false);
            var unlit = Shader.Find("Universal Render Pipeline/Unlit"); var halo = Shader.Find("CityLife/LampGlare");
            if (unlit == null || halo == null || !halo.isSupported) { Debug.LogWarning("[CityLife] carriages FAIL: no shader for the lamps"); return go; }
            if (flame == null)
            {
                flameLook = new Material(unlit) { name = "City_CarriageLamp" };
                flameLook.SetColor("_BaseColor", new Color(2.3f, 1.35f, 0.52f));
                glowLook = new Material(halo) { name = "City_CarriageGlow" };
                foreach (string c in new[] { "_Head", "_Tail" }) glowLook.SetColor(c, new Color(1f, 0.74f, 0.42f));
                glowLook.SetFloat("_Strength", 0.55f);
                glowLook.SetFloat("_Sheen", 0f);
                // The panes: four sides of a box a hair outside the glass (build_carriage.py: 9.5 by 14.5 cm).
                var v = new List<Vector3>(); var t = new List<int>();
                var gv = new List<Vector3>(); var gn = new List<Vector3>(); var uv = new List<Vector2>(); var kind = new List<Vector2>(); var gt = new List<int>();
                foreach (float side in new[] { -1f, 1f })
                {
                    var c = new Vector3(side * 0.505f, 1.30f, 1.00f);
                    for (int k = 0; k < 4; k++)
                    {
                        var turn = Quaternion.Euler(0f, 90f * k, 0f);
                        Vector3 f = turn * Vector3.forward * 0.049f, r = turn * Vector3.right * 0.043f, u = Vector3.up * 0.068f;
                        int i = v.Count;
                        v.Add(c + f - r - u); v.Add(c + f + r - u); v.Add(c + f + r + u); v.Add(c + f - r + u);
                        t.AddRange(new[] { i, i + 1, i + 2, i, i + 2, i + 3 });
                    }
                    foreach (var way in new[] { Vector3.forward, Vector3.back, Vector3.right * side })
                    {
                        int i = gv.Count;
                        foreach (var corner in new[] { new Vector2(-1f, -1f), new Vector2(-1f, 1f), new Vector2(1f, 1f), new Vector2(1f, -1f) })
                        { gv.Add(c); gn.Add(way); uv.Add(corner); kind.Add(new Vector2(0.34f, 1f)); }
                        gt.AddRange(new[] { i, i + 1, i + 2, i, i + 2, i + 3 });
                    }
                }
                flame = new Mesh { name = "CarriageLamps" };
                flame.SetVertices(v); flame.SetTriangles(t, 0); flame.RecalculateNormals(); flame.RecalculateBounds();
                glow = new Mesh { name = "CarriageGlow" };
                glow.SetVertices(gv); glow.SetNormals(gn); glow.SetUVs(0, uv); glow.SetUVs(1, kind); glow.SetTriangles(gt, 0); glow.RecalculateBounds();
                var box = glow.bounds; box.Expand(1.5f); glow.bounds = box;
            }
            foreach (var (mesh, look) in new[] { (flame, flameLook), (glow, glowLook) })
            {
                var part = new GameObject(mesh.name) { layer = 2 };
                part.transform.SetParent(go.transform, false);
                part.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = part.AddComponent<MeshRenderer>();
                mr.sharedMaterial = look;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                mr.receiveShadows = false;
            }
            go.SetActive(false);
            return go;
        }

        // ------------------------------------------------------------------ the build's stills

        internal static CityParking Places(CityLife cl) => cl.GetComponentsInChildren<CityParking>(true).FirstOrDefault(p => p.name == "Carriages");

        static readonly List<GameObject> baked = new List<GameObject>();
        static readonly List<SkinnedMeshRenderer> hidden = new List<SkinnedMeshRenderer>();

        /// <summary>The carriages that FillAround has put out get their horse and driver (nothing runs in the editor).</summary>
        internal static void Pose(CityLife cl)
        {
            Clear(cl);
            var roads = Object.FindFirstObjectByType<Travelers.TravelerRoads>(FindObjectsInactive.Include);
            foreach (var c in cl.GetComponentsInChildren<CityCarriage>())
            {
                if (!c.Hitch(roads)) { Debug.LogWarning("[CityLife] carriages FAIL: no traveler's horse for a still"); continue; }
                c.Show(true);
                c.Light();
                CityLifeBuild.Bake(c.driver, 0.4f, baked, hidden, "Idle");
            }
        }

        internal static void Clear(CityLife cl)
        {
            CityLifeBuild.Unbake(baked, hidden);
            baked.Clear(); hidden.Clear();
            foreach (var c in cl.GetComponentsInChildren<CityCarriage>(true)) c.Unhitch();
        }
    }
}
