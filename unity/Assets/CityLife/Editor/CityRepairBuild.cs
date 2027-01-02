using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace CityLife.EditorTools
{
    /// <summary>Street repairs at some of the city's curbs (B2395): an open manhole behind a yellow guard, a heap of earth, a
    /// wheelbarrow and pipes between two striped barricades, a row of cones along the lane, and two workers by day. Each takes the
    /// room of two parked cars, so traffic passes as before.</summary>
    static class CityRepairBuild
    {
        const int Pool = 2;
        const float Shown = 90f, HalfLong = 5.6f;

        /// <summary>Takes pairs of parking places next to each other out of the lists and puts a repair there, at least 170 m apart.</summary>
        internal static string Make(CityLife cl, Transform root, List<Vector3> spots, List<float> yaws)
        {
            const string art = "Assets/CityLife/Art/Street_Repair";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.jpg");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            MeshFilter Find(string name) => model != null ? model.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.name == name) : null;
            MeshFilter near = Find("Repair"), far = Find("Repair_Far"), shovel = Find("Repair_Shovel");
            if (near == null || far == null || shovel == null || picture == null || lit == null) { Debug.LogWarning("[CityLife] street repairs FAIL: Street_Repair files missing"); return "none"; }

            // ---- where
            var rnd = new System.Random(2395);
            var at = new List<Vector3>(); var turn = new List<float>();
            for (int i = 0; i + 1 < spots.Count; i++)
            {
                Vector3 way = Quaternion.Euler(0f, yaws[i], 0f) * Vector3.forward, gap = CityLife.Flat(spots[i + 1] - spots[i]);
                float along = Vector3.Dot(gap, way);
                if (Mathf.Abs(Mathf.DeltaAngle(yaws[i], yaws[i + 1])) > 1f || along < 5.9f || along > 7.4f || (gap - way * along).sqrMagnitude > 0.01f) continue;
                if (rnd.NextDouble() > 0.3) continue;
                Vector3 mid = (spots[i] + spots[i + 1]) * 0.5f;
                if (at.Any(o => CityLife.Flat(o - mid).sqrMagnitude < 170f * 170f)) continue;
                at.Add(mid); turn.Add(yaws[i]);
                spots.RemoveRange(i, 2); yaws.RemoveRange(i, 2);
                i--;
            }
            if (at.Count == 0) { Debug.LogWarning("[CityLife] street repairs FAIL: no two parking places in a row"); return "none"; }

            // ---- the pool
            var look = new Material(lit) { name = "Street_Repair" };
            look.SetTexture("_BaseMap", picture);
            look.SetFloat("_Smoothness", 0.25f);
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
            var holder = new GameObject("Street repairs").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            People.EditorTools.PeopleBuilder.EnsureBuilt();
            float view = 2f * Mathf.Tan(30f * Mathf.Deg2Rad), size = 1f;
            var pool = new List<GameObject>();
            int workers = 0;
            for (int k = 0; k < Pool; k++)
            {
                var site = new GameObject("StreetRepair_" + (k + 1)) { layer = 2 };
                site.transform.SetParent(holder, false);
                var lods = site.AddComponent<LODGroup>();
                lods.fadeMode = LODFadeMode.None;
                var close = Part(near, site.transform, true); var off = Part(far, site.transform, false);
                lods.SetLODs(new[] { new LOD(0.3f, new Renderer[] { close }), new LOD(0.05f, new Renderer[] { off }) });
                lods.RecalculateBounds();
                lods.SetLODs(new[] { new LOD(Mathf.Min(0.9f, lods.size / (26f * view)), new Renderer[] { close }), new LOD(lods.size / (Shown * view), new Renderer[] { off }) });
                size = lods.size;
                // Solid, piece by piece: the workers stand on open road between them.
                void Solid(Vector3 c, Vector3 s) { var b = site.AddComponent<BoxCollider>(); b.center = c; b.size = s; }
                Solid(new Vector3(0.12f, 0.8f, -5.25f), new Vector3(0.9f, 1.6f, 0.3f));
                Solid(new Vector3(0f, 0.52f, -4.45f), new Vector3(1.52f, 1.04f, 0.5f));
                Solid(new Vector3(0f, 0.52f, 5.15f), new Vector3(1.52f, 1.04f, 0.5f));
                Solid(new Vector3(0.28f, 0.52f, -2.75f), new Vector3(1.1f, 1.04f, 1.1f));
                Solid(new Vector3(0.28f, 0.17f, 1.55f), new Vector3(1.0f, 0.34f, 0.9f));
                Solid(new Vector3(0.12f, 0.35f, 3.2f), new Vector3(0.7f, 0.7f, 1.5f));
                foreach (float z in new[] { -3.75f, -2.35f, -0.95f, 0.45f, 1.85f, 3.25f, 4.45f }) Solid(new Vector3(-0.83f, 0.36f, z), new Vector3(0.30f, 0.72f, 0.30f));

                var crew = site.AddComponent<CityCrew>();
                Animator Worker(string who, Vector3 spot, float yaw)
                {
                    var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{People.EditorTools.PeopleBuilder.PrefabDir}/Background_{who}.prefab");
                    if (prefab == null) { Debug.LogWarning("[CityLife] street repairs FAIL: no body " + who); return null; }
                    var p = (GameObject)PrefabUtility.InstantiatePrefab(prefab, site.transform);
                    PrefabUtility.UnpackPrefabInstance(p, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                    p.name = "Worker_" + who;
                    p.transform.localPosition = spot;
                    p.transform.localRotation = Quaternion.Euler(0f, yaw, 0f);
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
                    an.cullingMode = AnimatorCullingMode.AlwaysAnimate;                // CityCrew stops it from 55 m off
                    workers++;
                    return an;
                }
                crew.digger = Worker("Construction_Male_02", new Vector3(-0.05f, 0f, -0.55f), 160f);
                crew.other = Worker("Wood_Male_01", new Vector3(0.45f, 0f, 0.15f), 215f);
                if (crew.digger != null)
                {
                    crew.digger.gameObject.AddComponent<CityShovel>();
                    // The shovel stands on its tip before them; their own, so it goes home with them.
                    var tool = new GameObject("Shovel") { layer = 2 }.transform;
                    tool.SetParent(crew.digger.transform, false);
                    tool.localScale = Vector3.one / Mathf.Max(0.01f, crew.digger.transform.lossyScale.y);
                    tool.localPosition = CityShovel.Tip;
                    Vector3 stick = (CityShovel.Top - CityShovel.Tip).normalized;
                    tool.localRotation = Quaternion.LookRotation(Vector3.ProjectOnPlane(Vector3.forward, stick), stick);
                    Part(shovel, tool, true);
                    crew.digger.gameObject.SetActive(false);
                }
                if (crew.other != null) crew.other.gameObject.SetActive(false);
                site.SetActive(false);
                pool.Add(site);
            }
            var mover = holder.gameObject.AddComponent<CityParking>();
            mover.life = cl;
            mover.spots = at.ToArray();
            mover.yaws = turn.ToArray();
            mover.cars = pool.ToArray();
            mover.halves = Enumerable.Repeat(new Vector3(0.98f, 0.7f, HalfLong), pool.Count).ToArray();
            mover.radius = HalfLong;
            mover.lodSize = size; mover.lodEnd = size / (Shown * view);
            return $"{at.Count} places, a pool of {pool.Count} with {workers} workers";
        }
    }
}
