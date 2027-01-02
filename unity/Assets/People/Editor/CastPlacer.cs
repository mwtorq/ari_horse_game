using System.Collections.Generic;
using System;
using System.IO;
using System.Linq;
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

        [Serializable] public class Spot { public string prefab, place; public float dx, dz, yaw, wander, dy, lane; public string name, role; [NonSerialized] public float x, z; [NonSerialized] public string kind; [NonSerialized] public float floorY; [NonSerialized] public bool hasFloor; [NonSerialized] public Vector2 hours; [NonSerialized] public string model; }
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
            int placed = 0, total = 0, recoloured = 0, blocked = 0;
            var listed = Spots();
            var extra = CitySpots(listed);
            extra.AddRange(CountrySpots(listed));
            extra.AddRange(PropSpots());
            extra.AddRange(KeeperSpots(listed));
            extra.AddRange(ClerkSpots());
            var all = new Spot[listed.Length + extra.Count];
            listed.CopyTo(all, 0); extra.CopyTo(all, listed.Length);
            var standing = StandingNow();
            int spread = Spread(all, standing);
            // Where each body already stands in each of its outfit colorings: "body|0" (its own clothes), "body|1", "body|2".
            var worn = new Dictionary<string, List<Vector2>>();
            foreach (var kv in standing) worn[kv.Key + "|0"] = new List<Vector2>(kv.Value);
            foreach (var s in all)
                if (s.prefab != null && s.prefab.Contains("Construction_") && s.kind != "logger" && (s.place == null || !s.place.StartsWith("city")))
                    Debug.LogError($"[People] cast FAIL: a hard hat at {s.x:0}, {s.z:0} ({s.place}), outside the city and the logging camp");
            foreach (var s in all)
            {
                if (s.place == "ranch") continue;
                total++;
                // Made-up spots (city, country, fair, camp) must stand on open ground, not on a roof, a shed or a log
                // pile: try the spot, then up to 8 nearby ones, and leave the person out if none is clear.
                if (s.kind != null && s.kind != "clerk" && !ClearSpot(ref s.x, ref s.z)) { blocked++; continue; }
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{s.prefab}.prefab");
                if (prefab == null) { Debug.LogWarning("[People] cast prefab missing: " + s.prefab); continue; }
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, group);
                // People at work behind a counter must stay at it through its hours: World.WorldCrowd thins out
                // "Background_" people at random, so a clerk or a stand-in shopkeeper takes another name (B1418).
                if ((s.kind == "clerk" || s.role == "shopkeeper") && go.name.StartsWith("Background_"))
                    go.name = "Staff_" + go.name.Substring("Background_".Length);
                var pos = new Vector3(s.x, 0f, s.z);
                pos.y = s.hasFloor ? s.floorY : s.dy > 0f ? SeaFloorY(pos) + s.dy : GroundY(pos, s.role == "shopkeeper");
                go.transform.SetPositionAndRotation(pos, Quaternion.Euler(0f, s.yaw, 0f));
                var cap = go.AddComponent<CapsuleCollider>();
                cap.center = new Vector3(0f, 0.88f, 0f);
                cap.height = 1.76f;
                cap.radius = 0.26f;
                var w = go.GetComponent<PersonWander>();
                if (w != null) { w.radius = s.wander; w.lane = s.lane; if (s.kind != null) w.hours = s.kind == "clerk" ? s.hours : HoursFor(s.kind, pos); }
                // Clothing variety (B643): the same background body turns up 4 to 10 times, so each copy wears the one of
                // its three outfit colorings (Tools/people/make_outfit_variants.py) whose nearest wearer is farthest away.
                if (s.prefab.StartsWith("Background_"))
                {
                    int k = 0; float far = -1f;
                    for (int v = 0; v < 3; v++)
                    {
                        float near = Nearest(worn, s.prefab + "|" + v, new Vector2(s.x, s.z));
                        if (near > far) { far = near; k = v; }
                    }
                    if (k != 0 && Outfit(go, "v" + k)) recoloured++; else k = 0;      // (a few bodies have only their own clothes)
                    Note(worn, s.prefab + "|" + k, new Vector2(s.x, s.z));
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
                    if (!OpenWater(go.transform)) Debug.LogWarning($"[People] {s.prefab} has no open water at its spot");
                }
                placed++;
            }
            ReportLookAlikes(40f);
            Debug.Log($"[People] world cast placed: {placed} of {total}, {recoloured} in another outfit coloring, {spread} background bodies swapped to spread look-alikes apart, {blocked} made-up spots left out (no open ground)");
            return placed;
        }

        /// <summary>Moves a merperson to the nearest open water, clear of walls, arches and coral (B1574).</summary>
        static bool OpenWater(Transform who)
        {
            var own = who.GetComponent<Collider>();
            bool was = own != null && own.enabled;
            if (own != null) own.enabled = false;
            Physics.SyncTransforms();
            Vector3 at = who.position;
            bool Clear(Vector3 p) => !Physics.CheckCapsule(p + Vector3.up * 0.4f, p + Vector3.up * 1.6f, 0.9f, ~0, QueryTriggerInteraction.Ignore);
            bool found = Clear(at);
            for (int k = 0; !found && k < 32; k++)
            {
                float a = k * Mathf.PI / 4f, r = 2f + 2f * (k / 8);
                var p = at + new Vector3(Mathf.Cos(a) * r, 0f, Mathf.Sin(a) * r);
                if (found = Clear(p)) who.position = p;
            }
            if (own != null) own.enabled = was;
            return found;
        }

        /// <summary>A merperson outside the sea city: the divers' reefs (Economy/Editor/DiveBuild).</summary>
        public static GameObject PlaceMer(string prefabName, Vector3 at, float yaw, Transform parent, float radius, float heightRange)
        {
            PeopleBuilder.EnsureBuilt();
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{prefabName}.prefab");
            if (prefab == null) { Debug.LogWarning("[People] cast prefab missing: " + prefabName); return null; }
            var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, parent);
            go.transform.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            var cap = go.AddComponent<CapsuleCollider>();
            cap.center = new Vector3(0f, 0.88f, 0f);
            cap.height = 1.76f;
            cap.radius = 0.26f;
            var w = go.GetComponent<MerWander>();
            if (w != null) { w.radius = radius; w.heightRange = heightRange; }
            if (!OpenWater(go.transform)) Debug.LogWarning($"[People] {prefabName} has no open water at its spot");
            return go;
        }

        [Serializable] class Landmark { public string name, model; public float x, z, doorX, doorZ, face; }
        [Serializable] class LandmarkFile { public Landmark[] landmarks; }
        [Serializable] class Front { public string name; public float x, y, z, face; }
        [Serializable] class FrontFile { public Front[] shops, inns; }

        /// <summary>Small towns, villages and homesteads (B652): one or two people outside each small-town shop's
        /// front (shells are 9 x 10 m, so the front is ~5 m out; they stand 7 to 9 m out, to one side of the door), and
        /// one or two at each homestead (props.json "inns"), 8 to 11 m in front of the house. The main town and the
        /// city have their own cast. Background bodies, re-handed by Spread; fixed seed.</summary>
        /// <summary>True when (x, z) is open ground: the highest thing a ray down meets is level and within 0.6 m of the
        /// terrain (a plaza, a sidewalk, a road pad). Otherwise tries 8 points 2.5 m around, then 5 m around,
        /// and moves (x, z) to the first clear one.</summary>
        internal static bool ClearSpot(ref float x, ref float z)
        {
            bool Clear(float px, float pz)
            {
                var hits = Physics.RaycastAll(new Vector3(px, 2000f, pz), Vector3.down, 4000f, ~0, QueryTriggerInteraction.Ignore);
                RaycastHit top = default; bool any = false; float ground = float.NegativeInfinity;
                foreach (var h in hits)
                {
                    if (!any || h.point.y > top.point.y) { top = h; any = true; }
                    if (h.collider is TerrainCollider) ground = Mathf.Max(ground, h.point.y);
                }
                if (!any) return false;
                // Open ground = the top surface is level and within 0.6 m of the land (a road, a plaza, a porch step),
                // not a roof, a shed or a log pile standing over it.
                if (top.normal.y < 0.8f) return false;
                if (!float.IsNegativeInfinity(ground) && top.point.y - ground >= 0.6f) return false;
                // not on a seat, and not with a leg in one beside it (the log seats round a campfire, B1984)
                if (!(top.collider is TerrainCollider) && top.collider.name.ToLowerInvariant().Contains("bench")) return false;
                var feet = new Vector3(px, top.point.y, pz);
                return !Physics.CheckCapsule(feet + Vector3.up * 0.47f, feet + Vector3.up * 1.5f, 0.27f, ~0, QueryTriggerInteraction.Ignore);
            }
            if (Clear(x, z)) return true;
            foreach (float r in new[] { 2.5f, 5f })
                for (int k = 0; k < 8; k++)
                {
                    float a = k * Mathf.PI / 4f, px = x + Mathf.Cos(a) * r, pz = z + Mathf.Sin(a) * r;
                    if (Clear(px, pz)) { x = px; z = pz; return true; }
                }
            return false;
        }

        /// <summary>Daily hours for the generated crowd (B652, time of day), from a hash of the spot so they stay put
        /// between builds. City workers 8-9 AM to 5-6:30 PM. City walkers come in three kinds: commuters (7-9 AM to
        /// 5-7 PM), daytime shoppers (10 AM-noon to 3-6 PM) and an evening crowd (5-7 PM to 9-11:30 PM), so the
        /// city is busiest at the rush hours and still has a few people out late. Fair folk 9-10 AM to 6-8 PM;
        /// loggers 6:30-7 AM to 4-5 PM; campers 6:30-7:30 AM to 7-9 PM.</summary>
        static Vector2 HoursFor(string kind, Vector3 at)
        {
            var r = new System.Random(Mathf.RoundToInt(at.x * 13f) ^ Mathf.RoundToInt(at.z * 7f) ^ kind.GetHashCode());
            float a = (float)r.NextDouble(), b = (float)r.NextDouble(), g = (float)r.NextDouble();
            switch (kind)
            {
                case "cityworker": return new Vector2(8f + a, 17f + b * 1.5f);
                case "citywalker":
                    if (g < 0.4f) return new Vector2(7f + a * 2f, 17f + b * 2f);
                    if (g < 0.75f) return new Vector2(10f + a * 2f, 15f + b * 3f);
                    return new Vector2(17f + a * 2f, 21f + b * 2.5f);
                case "fair": return new Vector2(9f + a, 18f + b * 2f);
                case "logger": return new Vector2(6.5f + a * 0.5f, 16f + b);
                case "camper": case "hutkeeper": return new Vector2(6.5f + a, 19f + b * 2f);
            }
            return new Vector2(-1f, -1f);
        }

        [Serializable] class Prop { public string m; public float x, y, z, r; }
        [Serializable] class Clerk { public string m; public float x, y, z, yaw; }
        [Serializable] class ClerkFile { public Clerk[] staff; }
        const string ClerksFile = PeopleBuilder.Root + "/Data/landmark_staff.json";

        /// <summary>A clerk behind every counter of the city landmarks (B1418, user: "no one at ticket place for ferris
        /// wheel"): ticket desks and booths, box offices, tellers, cafe and snack bars, market stalls, kiosks.
        /// Points come from Data/landmark_staff.json (Tools/people/landmark_staff.py, in each model's Unity local
        /// coordinates) and stand on the hall floor of every placed copy of that model in props.json. They keep the
        /// landmark's opening hours (Economy.ShopHours.PlaceHours), to the minute (B1900); places that never close keep someone at the counter all day and night.</summary>
        internal static List<Spot> ClerkSpots()
        {
            var list = new List<Spot>();
            if (!File.Exists(ClerksFile) || !File.Exists(PropsFile)) return list;
            var staff = JsonUtility.FromJson<ClerkFile>(File.ReadAllText(ClerksFile)).staff;
            var props = JsonUtility.FromJson<PropList>(File.ReadAllText(PropsFile)).props;
            if (staff == null || props == null) return list;
            var byModel = new Dictionary<string, List<Clerk>>();
            foreach (var c in staff)
            {
                if (!byModel.TryGetValue(c.m, out var l)) byModel[c.m] = l = new List<Clerk>();
                l.Add(c);
            }
            int places = 0;
            foreach (var p in props)
            {
                if (p.m == null || !byModel.TryGetValue(p.m, out var clerks)) continue;
                places++;
                var rot = Quaternion.Euler(0f, p.r, 0f);
                var hours = Economy.ShopHours.PlaceHours(p.m, out _, out float open, out float close)
                    ? new Vector2(open, close) : new Vector2(0f, 24.5f);
                foreach (var c in clerks)
                {
                    var at = new Vector3(p.x, p.y, p.z) + rot * new Vector3(c.x, c.y, c.z);
                    list.Add(new Spot { prefab = list.Count % 2 == 0 ? "Background_Female_Adult_01" : "Background_Male_Adult_02",
                        place = "city", x = at.x, z = at.z, yaw = p.r + c.yaw, wander = 0f, role = "clerk", kind = "clerk",
                        hasFloor = true, floorY = at.y, hours = hours, model = p.m });
                }
            }
            Debug.Log($"[People] landmark clerks: {list.Count} at the counters of {places} landmarks");
            return list;
        }
        [Serializable] class Room { public string m; public float[] keeper; }
        [Serializable] class RoomFile { public Room[] shops; }

        /// <summary>First names of the shopkeepers that are women; every other owner is a man.</summary>
        static readonly HashSet<string> Women = new HashSet<string> { "Marge", "Nell", "Rhea", "Ada", "Tess", "Greta",
            "Hazel", "Dot", "Ruth", "Pearl", "Nora", "Ida", "Bea", "Vera", "Jade", "Gwen", "Rosa", "Mary", "Abby", "Liz",
            "Heather", "Arianna", "Hilary", "Olivia", "Addie", "Caroline", "June", "Mae", "Iris", "Opal", "Faye", "Lottie", "Elise", "Maxenne", "Alexis" };

        /// <summary>A shopkeeper behind the counter of every shop in props.json that has none in cast_spots.json
        /// (B652: the towns added since PR 434, and any the world adds later). The owner is the first word of the
        /// shop name ("Marge's Fish Market"), the spot is the shop model's keeper point from shop_rooms.json,
        /// facing the door, and the body is a background man or woman to match the name. Listed shopkeepers with a
        /// body of the wrong sex (Greta, Diego) are given one that matches, and are moved to that same keeper point:
        /// their listed spots are from before the towns were laid out again, 23 to 45 m from the counter (B1830).</summary>
        static List<Spot> KeeperSpots(Spot[] listed)
        {
            var list = new List<Spot>();
            const string RoomsFile = "Assets/World/Data/shop_rooms.json";
            if (!File.Exists(PropsFile) || !File.Exists(RoomsFile)) return list;
            var names = new HashSet<string>();
            var keepers = new Dictionary<string, Spot>();
            int moved = 0;
            foreach (var s in listed)
            {
                if (!string.IsNullOrEmpty(s.name)) names.Add(s.name);
                if (s.role == "shopkeeper" && !string.IsNullOrEmpty(s.name)) keepers[s.name] = s;
                if (s.prefab != null && s.prefab.StartsWith("Townsfolk_")) names.Add(s.prefab.Substring(10));
                if (s.role == "shopkeeper" && s.prefab != null && s.prefab.StartsWith("Background_") && s.name != null)
                {
                    bool woman = Women.Contains(s.name);
                    if (woman != s.prefab.Contains("Female")) s.prefab = woman ? "Background_Female_Adult_01" : "Background_Male_Adult_02";
                }
            }
            var text = File.ReadAllText(PropsFile);
            // The town's named shopkeepers (Gary, Frank, Ray ...) stand in props.json "people", placed by the world.
            foreach (System.Text.RegularExpressions.Match m in System.Text.RegularExpressions.Regex.Matches(text, "\"name\"\\s*:\\s*\"Townsfolk_([A-Za-z]+)\""))
                names.Add(m.Groups[1].Value);
            var fronts = JsonUtility.FromJson<FrontFile>(text).shops;
            var props = JsonUtility.FromJson<PropList>(text).props;
            var rooms = new Dictionary<string, float[]>();
            foreach (var r in JsonUtility.FromJson<RoomFile>(File.ReadAllText(RoomsFile)).shops ?? new Room[0])
                if (r.keeper != null && r.keeper.Length == 2) rooms[r.m] = r.keeper;
            if (fronts == null || props == null) return list;
            foreach (var f in fronts)
            {
                int cut = f.name == null ? -1 : f.name.IndexOf('\'');
                if (cut <= 0) continue;
                var owner = f.name.Substring(0, cut);
                if (names.Contains(owner) && !keepers.ContainsKey(owner)) continue;
                Prop shop = null; float bd = 12f * 12f;
                foreach (var q in props)
                {
                    if (q.m == null || !q.m.StartsWith("Shop_") || !rooms.ContainsKey(q.m)) continue;
                    float d = (q.x - f.x) * (q.x - f.x) + (q.z - f.z) * (q.z - f.z);
                    if (d < bd) { bd = d; shop = q; }
                }
                if (shop == null) continue;
                var k = rooms[shop.m];
                var at = new Vector3(shop.x, 0f, shop.z) + Quaternion.Euler(0f, shop.r, 0f) * new Vector3(k[0], 0f, k[1]);
                if (keepers.TryGetValue(owner, out var listedKeeper))
                {
                    listedKeeper.x = at.x; listedKeeper.z = at.z; listedKeeper.yaw = shop.r; listedKeeper.wander = 0f;
                    listedKeeper.floorY = f.y; listedKeeper.hasFloor = true;
                    moved++;
                    continue;
                }
                bool woman = Women.Contains(owner);
                list.Add(new Spot { prefab = woman ? "Background_Female_Adult_01" : "Background_Male_Adult_02", place = "shop",
                    x = at.x, z = at.z, yaw = shop.r, wander = 0f, name = owner, role = "shopkeeper",
                    floorY = f.y, hasFloor = true });   // the shop's floor: Gull Harbor's stand on posts over the pier, a ray down finds the pier
                names.Add(owner);
            }
            Debug.Log($"[People] shopkeepers added for shops without one: {list.Count} ({string.Join(", ", list.ConvertAll(x => x.name))}); {moved} listed ones moved behind their counters");
            return list;
        }
        [Serializable] class PropList { public Prop[] props; }

        /// <summary>People at the fairground and the logging camp (B652, the world thread's PR 434), found by the props
        /// there: two or three visitors around each fair tent and below the grandstand, a logger at each log pile, two
        /// at the sawmill and two by the campfire. Each stands on a ring just outside the prop, at a random angle.
        /// Only the camp with the sawmill has loggers. The other campfires and wood piles (the Mountain Hut, Trapper's
        /// Cabin, the Ranger Station and other camps) have campers in outdoor clothes, and the Mountain Hut its keeper
        /// (B1687, user, Dec 26, 2026: "Mountain Hut has a guy with a hardhat").</summary>
        static List<Spot> PropSpots()
        {
            var list = new List<Spot>();
            if (!File.Exists(PropsFile)) return list;
            var props = JsonUtility.FromJson<PropList>(File.ReadAllText(PropsFile)).props;
            if (props == null) return list;
            var rnd = new System.Random(434);
            bool Near(string model, Prop q, float r)
            {
                foreach (var o in props) if (o.m == model && (o.x - q.x) * (o.x - q.x) + (o.z - q.z) * (o.z - q.z) < r * r) return true;
                return false;
            }
            foreach (var p in props)
            {
                int n; float ring; string kind;
                switch (p.m)
                {
                    case "FairTent": n = 2 + (rnd.NextDouble() < 0.5 ? 1 : 0); ring = 5.5f; kind = "fair"; break;
                    case "FairWagon": n = 2; ring = 2.6f; kind = "fair"; break;                 // at its counter (B1984)
                    case "Grandstand": n = Near("PoloGoal", p, 160f) ? 5 : 3; ring = 9f; kind = "fair"; break;   // the rest of a match's crowd sits on the benches (B1984)
                    case "LogPile": n = 1; ring = 3.5f; kind = "logger"; break;
                    case "Sawmill": n = 2; ring = 8f; kind = "logger"; break;
                    case "Campfire": n = 2; ring = 2.2f; kind = "logger"; break;
                    default: continue;
                }
                if (kind == "logger" && !Near("Sawmill", p, 120f)) kind = "camper";
                bool keeper = p.m == "Campfire" && Near("MountainHut", p, 30f);
                if (p.m == "Grandstand")
                {
                    // The stand is 16 m wide; in Unity its seats rise toward local -z (back wall at z -4.7, CI probe in
                    // run 51511194418), so visitors stand along the front rail (local z +1.5 to +4), looking out at the ring.
                    for (int k = 0; k < n; k++)
                    {
                        var loc = new Vector3((float)(rnd.NextDouble() * 13 - 6.5), 0f, 1.5f + (float)rnd.NextDouble() * 2.5f);
                        var q = new Vector3(p.x, 0f, p.z) + Quaternion.Euler(0f, p.r, 0f) * loc;
                        list.Add(new Spot { prefab = list.Count % 2 == 0 ? "Background_Female_Adult_07" : "Background_Male_Adult_08", place = kind,
                            x = q.x, z = q.z, yaw = p.r + (float)(rnd.NextDouble() * 50 - 25), wander = 2f, role = "background", kind = kind });
                    }
                    continue;
                }
                if (p.m == "FairWagon")
                {
                    // Its open side is the model's -y, local +z in Unity: customers stand out from the counter and look at it.
                    for (int k = 0; k < n; k++)
                    {
                        var loc = new Vector3(-0.9f + 1.8f * k, 0f, ring + 0.5f * k);
                        var q = new Vector3(p.x, 0f, p.z) + Quaternion.Euler(0f, p.r, 0f) * loc;
                        list.Add(new Spot { prefab = list.Count % 2 == 0 ? "Background_Female_Adult_07" : "Background_Male_Adult_08", place = kind,
                            x = q.x, z = q.z, yaw = p.r + 180f + 14f - 28f * k, wander = 0f, role = "background", kind = kind });
                    }
                    continue;
                }
                for (int k = 0; k < n; k++)
                {
                    float ang = (float)(rnd.NextDouble() * 360.0);
                    var dir = Quaternion.Euler(0f, ang, 0f) * Vector3.forward;
                    var q = new Vector3(p.x, 0f, p.z) + dir * (ring + (float)rnd.NextDouble() * 1.5f);
                    list.Add(new Spot { prefab = list.Count % 2 == 0 ? "Background_Female_Adult_07" : "Background_Male_Adult_08", place = kind,
                        x = q.x, z = q.z, yaw = ang + 180f + (float)(rnd.NextDouble() * 60 - 30), wander = p.m == "Campfire" ? 0f : 3f,
                        role = "background", kind = keeper && k == 0 ? "hutkeeper" : kind });
                }
            }
            Debug.Log($"[People] fair and camp cast: {list.Count} spots");
            return list;
        }

        /// <summary>Shop and homestead fronts in props.json as (x, z, face), for stills.</summary>
        internal static List<Vector3> Fronts(bool inns)
        {
            var list = new List<Vector3>();
            if (!File.Exists(PropsFile)) return list;
            var f = JsonUtility.FromJson<FrontFile>(File.ReadAllText(PropsFile));
            var a = inns ? f.inns : f.shops;
            if (a != null) foreach (var s in a) list.Add(new Vector3(s.x, s.z, s.face));
            return list;
        }

        static List<Spot> CountrySpots(Spot[] listed)
        {
            var list = new List<Spot>();
            if (!File.Exists(PropsFile)) return list;
            var f = JsonUtility.FromJson<FrontFile>(File.ReadAllText(PropsFile));
            Vector2 town = Vector2.zero, city = Vector2.zero; bool hasTown = false, hasCity = false;
            foreach (var s in listed)
            {
                if (!hasTown && s.place == "town") { town = new Vector2(s.x - s.dx, s.z - s.dz); hasTown = true; }
                if (!hasCity && s.place == "city") { city = new Vector2(s.x - s.dx, s.z - s.dz); hasCity = true; }
            }
            bool InCity(Vector2 p) { var d = p - city; return hasCity && d.x > -1000f && d.x < 1040f && d.y > -950f && d.y < 1140f && d.x + d.y > -950f; }
            var rnd = new System.Random(652);
            void Add(Front fr, float near, float far, bool inn)
            {
                var p = new Vector2(fr.x, fr.z);
                if ((hasTown && (p - town).magnitude < 110f) || InCity(p)) return;
                var fwd = new Vector2(Mathf.Sin(fr.face * Mathf.Deg2Rad), Mathf.Cos(fr.face * Mathf.Deg2Rad));
                var side = new Vector2(fwd.y, -fwd.x);
                int n = 1 + (rnd.NextDouble() < 0.5 ? 1 : 0);
                for (int k = 0; k < n; k++)
                {
                    var q = p + fwd * (near + (float)rnd.NextDouble() * (far - near)) + side * ((k == 0 ? -1f : 1f) * (1.8f + (float)rnd.NextDouble() * 1.5f));
                    list.Add(new Spot { prefab = list.Count % 2 == 0 ? "Background_Female_Adult_04" : "Background_Male_Adult_05", place = inn ? "homestead" : "smalltown",
                        x = q.x, z = q.y, yaw = fr.face + 180f + (float)(rnd.NextDouble() * 80 - 40), wander = inn ? 5f : 3f, role = "background", kind = "country" });
                }
            }
            if (f.shops != null) foreach (var s in f.shops) Add(s, 7f, 9f, false);
            if (f.inns != null) foreach (var s in f.inns) Add(s, 8f, 11f, true);
            Debug.Log($"[People] country cast: {list.Count} spots outside small-town shops and homesteads");
            return list;
        }
        const string PropsFile = "Assets/World/Data/props.json";

        /// <summary>The resized city (B652): a worker or two outside every landmark's door, and pedestrians on the
        /// block sidewalks. Only once props.json lists "landmarks" (the world thread's 6x city), so the old small city
        /// never gets them. City layout from the world thread: a 74 m block grid centred on place "city", the
        /// sidewalk ~30 m from each block centre, streets halfway between blocks; the city is the box x -950..+990,
        /// z -900..+1090 around "city" with the corner dx + dz &lt; -900 cut off; nobody within 6 m of the Central
        /// Park fountain or on the City Arena blocks (-5..-4, 5..6). Spots are made from a fixed seed: the same
        /// every build.</summary>
        /// <summary>Place "city" (x, z) from the spots file, or zero when no spot is in the city.</summary>
        internal static Vector2 CityCentre()
        {
            foreach (var s in Spots()) if (s.place == "city") return new Vector2(s.x - s.dx, s.z - s.dz);
            return Vector2.zero;
        }

        /// <summary>A place's (x, z) from world.json, or null.</summary>
        internal static Vector2? Place(string key)
        {
            if (!File.Exists(WorldFile)) return null;
            var m = System.Text.RegularExpressions.Regex.Match(File.ReadAllText(WorldFile),
                "\"" + System.Text.RegularExpressions.Regex.Escape(key) + "\"\\s*:\\s*\\[\\s*(-?[0-9.eE+-]+)\\s*,\\s*(-?[0-9.eE+-]+)");
            if (!m.Success) return null;
            var ci = System.Globalization.CultureInfo.InvariantCulture;
            return new Vector2(float.Parse(m.Groups[1].Value, ci), float.Parse(m.Groups[2].Value, ci));
        }

        /// <summary>Every landmark door in props.json as (doorX, doorZ, face); empty before the world resize.</summary>
        internal static List<Vector3> LandmarkDoors()
        {
            var list = new List<Vector3>();
            if (!File.Exists(PropsFile)) return list;
            var lm = JsonUtility.FromJson<LandmarkFile>(File.ReadAllText(PropsFile)).landmarks;
            if (lm != null) foreach (var l in lm) list.Add(new Vector3(l.doorX, l.doorZ, l.face));
            return list;
        }

        static List<Spot> CitySpots(Spot[] listed)
        {
            var list = new List<Spot>();
            if (!File.Exists(PropsFile)) return list;
            var lm = JsonUtility.FromJson<LandmarkFile>(File.ReadAllText(PropsFile)).landmarks;
            if (lm == null || lm.Length == 0) return list;
            Vector2 city = Vector2.zero; bool found = false;
            foreach (var s in listed) if (s.place == "city") { city = new Vector2(s.x - s.dx, s.z - s.dz); found = true; break; }
            if (!found) return list;
            var rnd = new System.Random(646);
            string Body(int i) => (i % 2 == 0) ? "Background_Female_Adult_01" : "Background_Male_Adult_02";   // re-handed by Spread
            Vector2 fountain = new Vector2(float.NaN, float.NaN);
            foreach (var l in lm)
            {
                if (l.name != null && l.name.Contains("Fountain")) fountain = new Vector2(l.x, l.z);
                // Door workers: 2.5 to 4 m out from the door, facing the street, a small patch to stroll in.
                int n = 1 + (rnd.NextDouble() < 0.4 ? 1 : 0);
                var fwd = Quaternion.Euler(0f, l.face, 0f) * Vector3.forward;
                var side = Vector3.Cross(Vector3.up, fwd);
                for (int k = 0; k < n; k++)
                {
                    float out_ = 2.5f + (float)rnd.NextDouble() * 1.5f, across = (k == 0 ? -1f : 1f) * (1.2f + (float)rnd.NextDouble() * 1.5f);
                    var p = new Vector3(l.doorX, 0f, l.doorZ) + fwd * out_ + side * across;
                    list.Add(new Spot { prefab = Body(list.Count), place = "city", x = p.x, z = p.z, dx = p.x - city.x, dz = p.z - city.y,
                        yaw = l.face + (float)(rnd.NextDouble() * 50 - 25), wander = 3f, role = "background", kind = "cityworker" });
                }
            }
            // Sidewalk walkers: about one in twenty block sides (some 120 people), each walking a 15-22 m stretch along its sidewalk.
            for (int bx = -13; bx <= 13; bx++)
            for (int bz = -12; bz <= 14; bz++)
            {
                float cx = bx * 74f, cz = bz * 74f;
                if (cx < -950f || cx > 990f || cz < -900f || cz > 1090f || cx + cz < -900f) continue;
                if ((bx == -5 || bx == -4) && (bz == 5 || bz == 6)) continue;   // City Arena track
                for (int sd = 0; sd < 4; sd++)
                {
                    if (rnd.NextDouble() > 0.05) continue;
                    var n = sd == 0 ? Vector2.up : sd == 1 ? Vector2.down : sd == 2 ? Vector2.right : Vector2.left;
                    var along = new Vector2(n.y, -n.x);
                    float t = (float)(rnd.NextDouble() * 24 - 12);
                    var p = city + new Vector2(cx, cz) + n * 31.5f + along * t;
                    if (!float.IsNaN(fountain.x) && (p - fountain).magnitude < 8f) continue;
                    float yaw = Mathf.Atan2(along.x, along.y) * Mathf.Rad2Deg + (rnd.NextDouble() < 0.5 ? 180f : 0f);
                    list.Add(new Spot { prefab = Body(list.Count), place = "city", x = p.x, z = p.y, dx = p.x - city.x, dz = p.y - city.y,
                        yaw = yaw, wander = 0f, lane = 7.5f + (float)rnd.NextDouble() * 3.5f, role = "background", kind = "citywalker" });
                }
            }
            Debug.Log($"[People] city cast: {list.Count} spots from {lm.Length} landmarks and the block sidewalks");
            return list;
        }

        /// <summary>The background people already in the scene, by body. The world builder stands six on the town square
        /// before this cast comes, and handing bodies out without them put the same woman twice beside the fountain (B992).</summary>
        static Dictionary<string, List<Vector2>> StandingNow()
        {
            var at = new Dictionary<string, List<Vector2>>();
            foreach (var w in UnityEngine.Object.FindObjectsByType<PersonWander>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                if (w.name.StartsWith("Background_"))
                    Note(at, w.name.Split(' ')[0], new Vector2(w.transform.position.x, w.transform.position.z));
            Debug.Log($"[People] background people already standing: {at.Values.Sum(l => l.Count)}");
            return at;
        }

        static void Note(Dictionary<string, List<Vector2>> at, string key, Vector2 p)
        {
            if (!at.TryGetValue(key, out var l)) at[key] = l = new List<Vector2>();
            l.Add(p);
        }

        static float Nearest(Dictionary<string, List<Vector2>> at, string key, Vector2 p)
        {
            float d = float.MaxValue;
            if (at.TryGetValue(key, out var l)) foreach (var q in l) d = Mathf.Min(d, (q - p).magnitude);
            return d;
        }

        /// <summary>Logs every two people who wear the same body within sight of each other (B992), for the finished cast.</summary>
        static void ReportLookAlikes(float sight)
        {
            var by = new Dictionary<string, List<Vector3>>();
            foreach (var w in UnityEngine.Object.FindObjectsByType<PersonWander>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                string body = w.name.Split(' ')[0].Replace("Staff_", "Background_");
                if (!body.StartsWith("Background_")) continue;
                if (!by.TryGetValue(body, out var l)) by[body] = l = new List<Vector3>();
                l.Add(w.transform.position);
            }
            int pairs = 0;
            foreach (var kv in by)
                for (int i = 0; i < kv.Value.Count; i++)
                    for (int j = i + 1; j < kv.Value.Count; j++)
                    {
                        float d = Vector3.Distance(kv.Value[i], kv.Value[j]);
                        if (d >= sight) continue;
                        if (++pairs <= 20) Debug.LogWarning($"[People] look-alikes: two of {kv.Key} {d:0} m apart at {kv.Value[i]}");
                    }
            Debug.Log($"[People] look-alikes within {sight:0} m: {pairs} pairs");
        }

        /// <summary>Background bodies are handed out again, within the same kind (women, men, children), so that
        /// copies of one body stand as far apart as the spots allow: each spot in turn takes the body whose nearest
        /// copy so far is farthest away (fewest uses on a tie). Named stand-ins keep their spot's name and role.
        /// Bodies tied to a job (Wood_Male_01) keep their spots. Returns how many spots changed body.</summary>
        static int Spread(Spot[] spots, Dictionary<string, List<Vector2>> standing)
        {
            string Kind(string p) => p.Contains("Wood_Male") ? null : p.Contains("_Child_") ? "child"
                : p.Contains("Female") ? "woman" : p.Contains("Male") ? "man" : null;
            // Every background body that was built, not only those the spots name (B652: 35 more bodies).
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
            var at = standing.ToDictionary(kv => kv.Key, kv => new List<Vector2>(kv.Value));
            int changed = 0;
            // Two passes: the first hands bodies out in spot order; the second re-hands each spot with every other
            // spot already known, which splits the pairs the first pass left (2 same-body pairs within 60 m, B652).
            for (int pass = 0; pass < 2; pass++)
            foreach (var s in spots)
            {
                bool logger = s.kind == "logger", camper = s.kind == "camper" || s.kind == "hutkeeper";
                var k = logger || s.kind == "hutkeeper" ? "man" : s.place == "ranch" || s.prefab == null || !s.prefab.StartsWith("Background_") ? null : Kind(s.prefab);
                if (k == null) continue;
                var wear = s.kind == "hutkeeper" ? KeeperWear : camper ? CampWear : StaffWear(s);                       // people at work dress for the job (B1571)
                if (wear == PoliceWear) k = "man";             // the uniformed bodies are both men
                var here = new Vector2(s.x, s.z);
                if (!bodies.ContainsKey(k)) continue;
                if (pass == 1 && at.TryGetValue(s.prefab, out var mine)) mine.Remove(here);
                string first = s.prefab;
                string best = s.prefab; float bestD = -1f; int bestUses = int.MaxValue;
                bool inCity = s.place != null && s.place.StartsWith("city");
                // Loggers are men in work clothes: the woodsman and the construction worker join the everyday men.
                var pool = logger ? new List<string>(bodies[k]) { "Background_Wood_Male_01", "Background_Construction_Male_02" }
                    : camper && k == "man" ? new List<string>(bodies[k]) { "Background_Wood_Male_01" } : bodies[k];
                foreach (var b in pool)
                {
                    if (wear != null && Array.IndexOf(wear, b.Substring("Background_".Length)) < 0) continue;
                    if ((logger && b.Contains("Construction")) || camper) { }   // a hard hat only at the sawmill's camp; campers wear what CampWear lists
                    else if (CityOnly(b) && !inCity) continue;   // office clothes, uniforms: city streets only
                    at.TryGetValue(b, out var l);
                    float d = float.MaxValue;
                    if (l != null) foreach (var q in l) d = Mathf.Min(d, (q - here).magnitude);
                    int uses = l?.Count ?? 0;
                    if (d > bestD + 0.01f || (Mathf.Abs(d - bestD) <= 0.01f && uses < bestUses)) { best = b; bestD = d; bestUses = uses; }
                }
                if (pass == 0 && best != first) changed++;
                s.prefab = best;
                if (!at.TryGetValue(best, out var list)) at[best] = list = new List<Vector2>();
                list.Add(here);
            }
            return changed;
        }

        // Outdoor clothes: jackets, vests, flannel and denim shirts, long pants and boots (Delivery_Male_01 is the man in
        // the red plaid shirt and wool hat). The hut's keeper wears the canvas vest and work boots.
        static readonly string[] CampWear =
        {
            "Male_Adult_04", "Male_Adult_05", "Male_Adult_08", "Male_Adult_12", "Delivery_Male_01", "Wood_Male_01",
            "Female_Adult_04", "Female_Adult_07",
        };
        static readonly string[] KeeperWear = { "Male_Adult_05" };
        static readonly string[] PoliceWear = { "Police_Male_01", "Security_Male_01" };
        static readonly string[] FormalWear =
        {
            "Business_Female_01", "Business_Female_02", "Business_Female_03", "Female_Adult_02", "Female_Adult_05", "Female_Adult_09", "Female_Adult_15",
            "Business_Male_01", "Business_Male_02", "Business_Male_03", "Business_Male_04", "Male_Adult_02", "Male_Adult_03", "Male_Adult_07", "Male_Adult_13",
        };
        static readonly string[] NeatWear =
        {
            "Female_Adult_01", "Female_Adult_02", "Female_Adult_05", "Female_Adult_07", "Female_Adult_09", "Female_Adult_13", "Female_Adult_14", "Female_Adult_15",
            "Male_Adult_02", "Male_Adult_03", "Male_Adult_07", "Male_Adult_08", "Male_Adult_11", "Male_Adult_12", "Male_Adult_13", "Male_Adult_14",
        };
        static readonly HashSet<string> FormalPlaces = new HashSet<string>
        {
            "LM_Bank", "LM_CityHall", "LM_ConcertHall", "LM_DeptStore", "LM_DowntownTower", "LM_GlassTower", "LM_HotelTower", "LM_OldTownHall",
            "LM_Skyscraper", "LmConvention", "LmCourthouse", "LmGallery", "LmOpera", "LmTheater", "Shop_Hotel",
        };

        /// <summary>The bodies whose clothes fit a person at work (B1571, user: "guy at ticket counter at zoo and carousel
        /// was wearing a hard hat"), or null for anyone not behind a counter. Uniforms at the police station, office
        /// clothes at the bank, hotel and halls, and a neat shirt or jacket at every shop and ticket window: never a hard
        /// hat, a police cap, shorts or a hood.</summary>
        static string[] StaffWear(Spot s)
        {
            if (s.kind != "clerk" && s.role != "shopkeeper") return null;
            if (s.model == "LmPolice") return PoliceWear;
            return s.model != null && FormalPlaces.Contains(s.model) ? FormalWear : NeatWear;
        }

        /// <summary>Bodies dressed for the city (office clothes, uniforms): never in the ranch-country towns.</summary>
        static bool CityOnly(string prefab)
        {
            foreach (var t in new[] { "Business_", "Delivery_", "Construction_", "Security_", "Police_", "Female_Adult_02", "Female_Adult_15", "Male_Adult_17" })
                if (prefab.Contains(t)) return true;
            return false;
        }

        /// <summary>Swaps the body material of a placed person, and a child's head (hair color, headscarf; B2455), for its outfit
        /// variant (PeopleBuilder makes them as Generated/Materials/&lt;material&gt;__&lt;variant&gt;.mat). False when the body has no such variant.</summary>
        internal static bool Outfit(GameObject go, string variant)
        {
            bool any = false;
            foreach (var r in go.GetComponentsInChildren<Renderer>(true))
            {
                var mats = r.sharedMaterials;
                for (int i = 0; i < mats.Length; i++)
                {
                    if (mats[i] == null || !mats[i].name.EndsWith("_body") && !mats[i].name.EndsWith("_head")) continue;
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
