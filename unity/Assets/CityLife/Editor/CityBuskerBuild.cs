using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace CityLife.EditorTools
{
    /// <summary>The places of the city's street musician (B2536): on wide, clear sidewalks at least 170 m apart, their back to the street, so
    /// that people pass in front of the open guitar case. One musician for all of them, at the place nearest to you.</summary>
    static class CityBuskerBuild
    {
        const string Art = "Assets/CityLife/Art/Busker";
        const float Shown = 80f;

        internal static string Make(CityLife cl, Transform root, System.Func<int, Vector3, bool> wide)
        {
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(Art + ".fbx");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(Art + "_col.jpg");
            var tune = AssetDatabase.LoadAssetAtPath<AudioClip>(Art + "_Guitar.ogg");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            MeshFilter Find(string name) => model != null ? model.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.name == name) : null;
            People.EditorTools.PeopleBuilder.EnsureBuilt();
            var body = AssetDatabase.LoadAssetAtPath<GameObject>($"{People.EditorTools.PeopleBuilder.PrefabDir}/Background_Delivery_Male_01.prefab");
            if (picture == null || tune == null || lit == null || body == null || Find("Busker_Guitar") == null || Find("Busker_Case") == null || Find("Busker_Strap") == null)
            { Debug.LogWarning("[CityLife] street musician FAIL: Busker files or the body are missing"); return "none"; }

            // ---- where
            var people = Object.FindObjectsByType<Animator>(FindObjectsInactive.Include, FindObjectsSortMode.None).Select(a => a.transform.position).ToArray();
            var rnd = new System.Random(2536);
            var spots = new List<Vector3>(); var yaws = new List<float>();
            Physics.SyncTransforms();
            foreach (int s in Enumerable.Range(0, cl.segA.Length).OrderBy(_ => rnd.Next()))
                foreach (int side in new[] { -1, 1 })
                {
                    Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]), d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x) * side;
                    if (!wide(s, r)) continue;
                    foreach (float along in new[] { -3f, 3f, -9f, 9f, -15f, 15f })
                    {
                        Vector3 c = Vector3.Lerp(pa, pb, 0.5f) + d * along + r * 9.05f;
                        c.y = cl.walkY;
                        if (spots.Any(o => CityLife.Flat(o - c).sqrMagnitude < 170f * 170f)) break;
                        var rot = Quaternion.LookRotation(r, Vector3.up);
                        if (Physics.CheckBox(c + r * 0.5f + Vector3.up * 1.1f, new Vector3(1.1f, 1.0f, 1.1f), rot, ~(1 << 2), QueryTriggerInteraction.Ignore)) continue;
                        if (cl.busStops.Any(b => (b - new Vector2(c.x, c.z)).sqrMagnitude < 100f) || people.Any(q => CityLife.Flat(q - c).sqrMagnitude < 9f)) continue;
                        bool paved = true;
                        foreach (var at in new[] { new Vector3(-0.6f, 1f, 0.9f), new Vector3(0.7f, 1f, 0.9f), new Vector3(0f, 1f, 0f) })
                            paved &= Physics.Raycast(c + rot * at, Vector3.down, out RaycastHit hit, 2f, ~(1 << 2), QueryTriggerInteraction.Ignore) && Mathf.Abs(hit.point.y - cl.walkY) < 0.03f;
                        if (!paved) continue;
                        spots.Add(c); yaws.Add(rot.eulerAngles.y);
                        break;
                    }
                }
            if (spots.Count == 0) { Debug.LogWarning("[CityLife] street musician FAIL: no clear place on a wide sidewalk"); return "none"; }

            // ---- the one who plays
            var look = new Material(lit) { name = "Busker_Things" };
            look.SetTexture("_BaseMap", picture);
            look.SetFloat("_Smoothness", 0.42f);
            Transform Piece(string name, Transform under)
            {
                var part = Find(name);
                var one = new Mesh { name = "City_" + name };
                one.CombineMeshes(new[] { new CombineInstance { mesh = part.sharedMesh, transform = part.transform.localToWorldMatrix } }, true, true);
                var g = new GameObject(name);
                g.transform.SetParent(under, false);
                g.AddComponent<MeshFilter>().sharedMesh = one;
                g.AddComponent<MeshRenderer>().sharedMaterial = look;
                return g.transform;
            }
            var holder = new GameObject("Street musician").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var site = new GameObject("Busker");
            site.transform.SetParent(holder, false);
            var act = new GameObject("Act");
            act.transform.SetParent(site.transform, false);
            var p = (GameObject)PrefabUtility.InstantiatePrefab(body, act.transform);
            PrefabUtility.UnpackPrefabInstance(p, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
            p.name = "Musician_Delivery_Male_01";
            p.transform.localPosition = Vector3.zero;
            p.transform.localRotation = Quaternion.identity;
            foreach (var mb in p.GetComponents<MonoBehaviour>())
            {
                string n = mb != null ? mb.GetType().FullName : "";
                if (n == "People.PersonWander" || n == "People.PersonInfo" || n == "People.MerWander") Object.DestroyImmediate(mb);
            }
            foreach (var c in p.GetComponentsInChildren<Collider>(true)) Object.DestroyImmediate(c);
            var solid = p.AddComponent<CapsuleCollider>();
            solid.center = new Vector3(0f, 0.9f, 0.05f); solid.height = 1.8f; solid.radius = 0.3f;
            var an = p.GetComponent<Animator>();
            if (an != null) an.enabled = false;                                          // CityBusker sets every joint

            var b2 = site.AddComponent<CityBusker>();
            b2.act = act; b2.player = p.transform;
            var strap = Piece("Busker_Strap", p.transform);                              // made for the body as it stands in its model, which is how it stands now
            var chest = p.GetComponentsInChildren<Transform>(true).FirstOrDefault(t => t.name.EndsWith(" Spine2"));
            if (chest == null) { Debug.LogWarning("[CityLife] street musician FAIL: no spine on the body"); Object.DestroyImmediate(holder.gameObject); return "none"; }
            strap.SetParent(chest, true);
            b2.guitar = Piece("Busker_Guitar", act.transform);
            var box = Piece("Busker_Case", act.transform);
            box.localPosition = new Vector3(0.1f, 0f, 0.95f);
            var hard = box.gameObject.AddComponent<BoxCollider>();
            hard.center = new Vector3(0f, 0.22f, -0.02f); hard.size = new Vector3(1.2f, 0.44f, 0.55f);
            var sound = site.AddComponent<AudioSource>();
            sound.clip = tune; sound.loop = true; sound.playOnAwake = false;
            sound.spatialBlend = 1f; sound.rolloffMode = AudioRolloffMode.Linear; sound.minDistance = 2.5f; sound.maxDistance = 32f;
            sound.dopplerLevel = 0f; sound.volume = 0.55f; sound.priority = 150;
            b2.tune = sound;
            if (!b2.Fit()) { Debug.LogWarning("[CityLife] street musician FAIL: joints missing on the body"); Object.DestroyImmediate(holder.gameObject); return "none"; }
            b2.Place();

            var seen = act.GetComponentsInChildren<Renderer>(true);
            var lods = site.AddComponent<LODGroup>();
            lods.fadeMode = LODFadeMode.None;
            lods.SetLODs(new[] { new LOD(0.01f, seen) });
            lods.RecalculateBounds();
            float view = 2f * Mathf.Tan(30f * Mathf.Deg2Rad), size = lods.size;
            lods.SetLODs(new[] { new LOD(Mathf.Min(0.9f, size / (Shown * view)), seen) });
            foreach (var t in site.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = 2;
            act.SetActive(false);
            site.SetActive(false);
            var mover = holder.gameObject.AddComponent<CityParking>();
            mover.life = cl;
            mover.spots = spots.ToArray(); mover.yaws = yaws.ToArray();
            mover.cars = new[] { site };
            mover.halves = new[] { new Vector3(0.8f, 0.7f, 0.4f) };
            mover.radius = 1.3f;
            mover.lodSize = size; mover.lodEnd = size / (Shown * view);
            return $"{spots.Count} places";
        }
    }
}
