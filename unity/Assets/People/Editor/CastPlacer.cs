using System.Collections.Generic;
using System;
using System.IO;
using UnityEditor;
using UnityEngine;

namespace People.EditorTools
{
    /// <summary>
    /// Places the people who live away from the ranch and town (farm owners, show hosts) at their spots on the
    /// world map, from Data/cast_spots.json. Each spot is an offset (dx, dz) from its place's centre in
    /// Assets/World/Data/world.json "places" (farm_heather, dressage, town, ...), so when the world thread moves a
    /// place its people go with it; <see cref="Spots"/> returns them resolved to world x, z. Each person is dropped onto whatever collider is below (terrain or floor) and given a PersonWander radius.
    /// Entries whose place is "ranch" are skipped here: the ranch scene places those. (The stablehands moved to town, by Mark's Equipment, Dec 19.)
    /// Call after the world and ranch geometry exist:  People.EditorTools.CastPlacer.PlaceWorldCast(parent)
    /// </summary>
    public static class CastPlacer
    {
        const string SpotsFile = PeopleBuilder.Root + "/Data/cast_spots.json";

        const string WorldFile = "Assets/World/Data/world.json";

        [Serializable] public class Spot { public string prefab, place; public float dx, dz, yaw, wander, dy, lane; public string name, role; [NonSerialized] public float x, z; }
        [Serializable] class SpotFile { public Spot[] spots; }

        /// <summary>All spots, including the ranch ones (x/z unused for those), for callers that place people themselves.</summary>
        public static Spot[] Spots()
        {
            var path = Path.GetFullPath(SpotsFile);
            if (!File.Exists(path)) { Debug.LogWarning("[People] no cast_spots.json"); return new Spot[0]; }
            var spots = JsonUtility.FromJson<SpotFile>(File.ReadAllText(path)).spots ?? new Spot[0];
            string world = File.Exists(WorldFile) ? File.ReadAllText(WorldFile) : "";
            int at = world.IndexOf("\"places\"", StringComparison.Ordinal);
            string places = at >= 0 ? world.Substring(at) : "";
            foreach (var s in spots)
            {
                s.x = s.dx; s.z = s.dz;
                if (s.place == "ranch" || places.Length == 0) continue;
                // "farm_heather": [470.0, 930.0]  (a bare number such as "townR": 64.0 is a radius, not a centre)
                var m = System.Text.RegularExpressions.Regex.Match(places,
                    "\"" + System.Text.RegularExpressions.Regex.Escape(s.place) + "\"\\s*:\\s*\\[\\s*(-?[0-9.eE+-]+)\\s*,\\s*(-?[0-9.eE+-]+)");
                if (m.Success)
                {
                    s.x += float.Parse(m.Groups[1].Value, System.Globalization.CultureInfo.InvariantCulture);
                    s.z += float.Parse(m.Groups[2].Value, System.Globalization.CultureInfo.InvariantCulture);
                }
                else Debug.LogWarning($"[People] place '{s.place}' not in world.json; {s.prefab} uses its offset as world x, z");
            }
            return spots;
        }

        public static int PlaceWorldCast(Transform parent)
        {
            PeopleBuilder.EnsureBuilt();
            Physics.SyncTransforms();   // edit-mode scene: make the just-built terrain and props visible to raycasts
            var group = new GameObject("Cast").transform;
            group.SetParent(parent, false);
            int placed = 0, total = 0, recoloured = 0;
            var seen = new Dictionary<string, int>();
            var all = Spots();
            int spread = Spread(all);
            foreach (var s in all)
            {
                if (s.place == "ranch") continue;
                total++;
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{s.prefab}.prefab");
                if (prefab == null) { Debug.LogWarning("[People] cast prefab missing: " + s.prefab); continue; }
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, group);
                var pos = new Vector3(s.x, 0f, s.z);
                pos.y = s.dy > 0f ? SeaFloorY(pos) + s.dy : GroundY(pos, s.role == "shopkeeper");
                go.transform.SetPositionAndRotation(pos, Quaternion.Euler(0f, s.yaw, 0f));
                var cap = go.AddComponent<CapsuleCollider>();
                cap.center = new Vector3(0f, 0.88f, 0f);
                cap.height = 1.76f;
                cap.radius = 0.26f;
                var w = go.GetComponent<PersonWander>();
                if (w != null) { w.radius = s.wander; w.lane = s.lane; }
                // Clothing variety (B643): the same background body turns up 4 to 10 times, so every second and third
                // copy wears one of its other outfit colourings (Tools/people/make_outfit_variants.py).
                if (s.prefab.StartsWith("Background_"))
                {
                    seen.TryGetValue(s.prefab, out int k); seen[s.prefab] = k + 1;
                    if (k % 3 != 0 && Outfit(go, "v" + (k % 3))) recoloured++;
                    // And each copy is a little taller or shorter, with lighter or darker hair
                    // (PersonTint), so two copies of one body don't read as twins (user: "duplicate people").
                    var rnd = new System.Random(Mathf.RoundToInt(s.x * 31f + s.z * 17f) ^ s.prefab.GetHashCode());
                    bool child = s.prefab.Contains("_Child_");
                    float h = 1f + ((float)rnd.NextDouble() * 2f - 1f) * (child ? 0.06f : 0.045f);
                    go.transform.localScale = Vector3.one * h;
                    var tint = go.AddComponent<PersonTint>();
                    tint.hair = (float)rnd.NextDouble() * 2f - 1f;
                }
                var info = go.GetComponent<PersonInfo>();
                if (info != null)
                {
                    // A background body can stand in as a named person (the small-town shopkeepers): name and role
                    // from the spot, so their hours and PersonWander.IsAround(name) follow the shop.
                    if (!string.IsNullOrEmpty(s.name)) info.displayName = s.name;
                    if (!string.IsNullOrEmpty(s.role)) info.role = s.role;
                }
                var mw = go.GetComponent<MerWander>();
                if (mw != null)
                {
                    mw.radius = s.wander;
                    mw.heightRange = Mathf.Clamp(s.dy - 0.8f, 0.3f, mw.heightRange);   // never down into the sea floor
                }
                placed++;
            }
            Debug.Log($"[People] world cast placed: {placed} of {total}, {recoloured} in another outfit colouring, {spread} background bodies swapped to spread look-alikes apart");
            return placed;
        }

        /// <summary>Background bodies are handed out again, within the same kind (women, men, children), so that
        /// copies of one body stand as far apart as the spots allow: each spot in turn takes the body whose nearest
        /// copy so far is farthest away (fewest uses on a tie). Named stand-ins keep their spot's name and role.
        /// Bodies tied to a job (Wood_Male_01) keep their spots. Returns how many spots changed body.</summary>
        static int Spread(Spot[] spots)
        {
            string Kind(string p) => p.Contains("Wood_Male") ? null : p.Contains("_Child_") ? "child"
                : p.Contains("Female") ? "woman" : p.Contains("Male") ? "man" : null;
            // Every background body that was built, not only those the spots name (B646: 35 more bodies).
            var bodies = new Dictionary<string, List<string>>();
            foreach (var f in Directory.GetFiles(PeopleBuilder.PrefabDir, "Background_*.prefab"))
            {
                var p = Path.GetFileNameWithoutExtension(f);
                var k = Kind(p);
                if (k == null) continue;
                if (!bodies.TryGetValue(k, out var l)) bodies[k] = l = new List<string>();
                l.Add(p);
            }
            foreach (var l in bodies.Values) l.Sort(StringComparer.Ordinal);
            var at = new Dictionary<string, List<Vector2>>();
            int changed = 0;
            foreach (var s in spots)
            {
                var k = s.place == "ranch" || s.prefab == null || !s.prefab.StartsWith("Background_") ? null : Kind(s.prefab);
                if (k == null) continue;
                var here = new Vector2(s.x, s.z);
                string best = s.prefab; float bestD = -1f; int bestUses = int.MaxValue;
                if (!bodies.ContainsKey(k)) continue;
                bool inCity = s.place != null && s.place.StartsWith("city");
                foreach (var b in bodies[k])
                {
                    if (CityOnly(b) && !inCity) continue;   // office clothes, uniforms: city streets only
                    at.TryGetValue(b, out var l);
                    float d = float.MaxValue;
                    if (l != null) foreach (var q in l) d = Mathf.Min(d, (q - here).magnitude);
                    int uses = l?.Count ?? 0;
                    if (d > bestD + 0.01f || (Mathf.Abs(d - bestD) <= 0.01f && uses < bestUses)) { best = b; bestD = d; bestUses = uses; }
                }
                if (best != s.prefab) changed++;
                s.prefab = best;
                if (!at.TryGetValue(best, out var list)) at[best] = list = new List<Vector2>();
                list.Add(here);
            }
            return changed;
        }

        /// <summary>Bodies dressed for the city (office clothes, uniforms, a chef): never in the ranch-country towns.</summary>
        static bool CityOnly(string prefab)
        {
            foreach (var t in new[] { "Business_", "Chef_", "Delivery_", "Construction_", "Security_", "Police_", "Female_Adult_02", "Female_Adult_15", "Male_Adult_17" })
                if (prefab.Contains(t)) return true;
            return false;
        }

        /// <summary>Swaps each body material of a placed person for its outfit variant (PeopleBuilder makes them as
        /// Generated/Materials/&lt;material&gt;__&lt;variant&gt;.mat). False when the body has no such variant.</summary>
        internal static bool Outfit(GameObject go, string variant)
        {
            bool any = false;
            foreach (var r in go.GetComponentsInChildren<Renderer>(true))
            {
                var mats = r.sharedMaterials;
                for (int i = 0; i < mats.Length; i++)
                {
                    if (mats[i] == null || !mats[i].name.EndsWith("_body")) continue;
                    var v = AssetDatabase.LoadAssetAtPath<Material>($"{PeopleBuilder.Root}/Generated/Materials/{mats[i].name}__{variant}.mat");
                    if (v != null) { mats[i] = v; any = true; }
                }
                if (any) r.sharedMaterials = mats;
            }
            return any;
        }

        /// <summary>Sea floor under p from World.WorldSea.GroundAt (looked up by name, so People does not depend on World
        /// at compile time); falls back to the highest collider below.</summary>
        static float SeaFloorY(Vector3 p)
        {
            var t = Type.GetType("World.WorldSea, Assembly-CSharp");
            var m = t?.GetMethod("GroundAt", new[] { typeof(Vector3) });
            if (m != null) return (float)m.Invoke(null, new object[] { p });
            return GroundY(p);
        }

        // indoors: the shop floor, not its roof (the highest hit within 2 m of the lowest one)
        static float GroundY(Vector3 p, bool indoors = false)
        {
            float best = float.NegativeInfinity;
            var hits = Physics.RaycastAll(new Vector3(p.x, 2000f, p.z), Vector3.down, 4000f, ~0, QueryTriggerInteraction.Ignore);
            float low = float.PositiveInfinity;
            if (indoors) foreach (var h in hits) low = Mathf.Min(low, h.point.y);
            foreach (var h in hits)
                if (h.point.y > best && (!indoors || h.point.y <= low + 2f)) best = h.point.y;
            if (!float.IsNegativeInfinity(best)) return best;
            var t = Terrain.activeTerrains;
            foreach (var terrain in t)
            {
                var o = terrain.transform.position;
                var size = terrain.terrainData.size;
                if (p.x >= o.x && p.x <= o.x + size.x && p.z >= o.z && p.z <= o.z + size.z)
                    return terrain.SampleHeight(p) + o.y;
            }
            Debug.LogWarning($"[People] no ground under cast spot {p}");
            return 0f;
        }
    }
}
