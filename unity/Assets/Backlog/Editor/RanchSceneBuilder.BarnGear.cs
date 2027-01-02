using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;
using Ranch;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Barn gear for the backlog items B260-B266 (Backlog/Scripts/BarnChores*.cs): the walk-in tack room and food room
    /// in the barn's lean-to with their door and lamps, the hose reel, the wheelbarrow and manure heap, the stall
    /// auto-care machine with a feeder and bowl in every stall, muck for each stall, a grain and a hay station in the
    /// food room, and a running martingale fitted to every horse (shown when chosen in the tack room).
    /// Models come from Tools/blender/build_barnrooms.py; the lean-to's size from Data/barn_leanto.json.
    /// </summary>
    public static partial class RanchSceneBuilder
    {
        [Serializable] class LeanToData { public float[] door; public float doorHalf, doorHeight, partition, floor, wall; public float[] x, y; }

        /// <summary>Blender barn frame (x right, y back, z up) to the barn holder's local space.</summary>
        static Vector3 BL(float x, float y, float z) => new Vector3(-x, z, -y);

        static void BuildBarnGear(Transform barn)
        {
            string path = Path.GetFullPath(Data + "/barn_leanto.json");
            if (barn == null || !HasModel("BarnRooms") || !File.Exists(path)) { Debug.LogWarning("[Backlog] barn gear: models or lean-to data missing"); return; }
            var L = JsonUtility.FromJson<LeanToData>(File.ReadAllText(path));
            var root = new GameObject("BarnGear").transform;
            root.SetParent(barn, false);
            var refs = root.gameObject.AddComponent<Backlog.BarnGearRefs>();

            var rooms = AddModel("BarnRooms", root, Vector3.zero, Quaternion.identity, Vector3.one);
            WeatherBales(rooms, true);
            WeatherBales(barn.gameObject, false);     // the bales in the barn aisle too, so all the hay matches
            foreach (var mf in rooms.GetComponentsInChildren<MeshFilter>(true))
                if (mf.sharedMesh != null && (mf.gameObject.name.Contains("Solid") || mf.gameObject.name.StartsWith("HayBale")))   // bales: B571
                    mf.gameObject.AddComponent<MeshCollider>().sharedMesh = mf.sharedMesh;

            float x0 = L.x[0] + 0.027f, x1 = L.x[1] - L.wall - 0.025f, y0 = L.y[0] + L.wall + 0.025f, y1 = L.y[1] - L.wall - 0.025f;
            refs.tackRoom = Marker(root, "TackRoom", BL((x0 + x1) / 2f, (y0 + L.partition) / 2f, L.floor));
            refs.tackHalf = new Vector2((x1 - x0) / 2f - 0.05f, (L.partition - y0) / 2f - 0.05f);
            refs.foodRoom = Marker(root, "FoodRoom", BL((x0 + x1) / 2f, (L.partition + y1) / 2f, L.floor));
            refs.foodHalf = new Vector2((x1 - x0) / 2f - 0.05f, (y1 - L.partition) / 2f - 0.05f);
            LightRooms(refs.tackRoom, refs.foodRoom);
            StoolSeat(barn, root, L);

            HangLeanToDoor(root, L);
            WearLeanToDoor(root);

            BlockCans(root, L);
            CheckGoodsInWalls(rooms, barn, L, "the ranch barn's rooms");

            // Food room stations: grain from the blue drums, hay from the stacked bales (RanchPlayer handles them).
            Station(root, RanchStation.Kind.Grain, BL(x1 - 0.34f, 0.85f, L.floor), 1.7f);
            Station(root, RanchStation.Kind.Hay, BL(L.x[0] + 2.85f, y1 - 2.35f, L.floor), 2.0f);      // in front of the 32-bale stack (B571)      // the stack stands 0.8 m clear of the door into the barn (B480)

            refs.reel = Marker(root, "HoseReel", BL(2.32f, 7.55f, 1.12f));
            refs.heap = Marker(root, "ManureHeap", BL(L.x[0] + 2.6f, L.y[1] + 3.4f, 0f));

            // No terrain grass growing up through the lean-to's plank floor, or through the manure heap.
            var clear = new GameObject("GroundClear").transform;
            clear.SetParent(root, false);
            clear.localPosition = BL((L.x[0] + L.x[1]) / 2f, (L.y[0] + L.y[1]) / 2f, 0f);
            int cells = ClearGroundCover(clear, (L.x[1] - L.x[0]) / 2f, (L.y[1] - L.y[0]) / 2f, 0.3f);
            clear.localPosition = BL(L.x[0] + 2.6f, L.y[1] + 3.4f, 0f);
            cells += ClearGroundCover(clear, 1.5f, 1.25f, 0.2f);
            UnityEngine.Object.DestroyImmediate(clear.gameObject);
            Debug.Log("[Backlog] barn gear: ground cover cleared in " + cells + " cells");

            // The rundown yard's "Pull the weeds" patch by the barn reaches into the lean-to: move any tuft that
            // would grow through the plank floor out past the lean-to's outer wall.
            int moved = 0;
            foreach (var t in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (t.name != "Weeds") continue;
                Vector3 lp = barn.InverseTransformPoint(t.position);
                float bx = -lp.x, by = -lp.z;                                   // back to the barn model's Blender frame
                if (bx < L.x[0] - 0.3f || bx > L.x[1] + 0.3f || by < L.y[0] - 0.3f || by > L.y[1] + 0.3f) continue;
                float nx = L.x[1] + 0.45f + (bx - L.x[0]) * 0.25f;
                Vector3 w = barn.TransformPoint(BL(nx, by, 0f));
                w.y = GroundY(w);
                t.position = w;
                moved++;
            }
            if (moved > 0) Debug.Log("[Backlog] barn gear: moved " + moved + " weed tufts out of the lean-to");
            if (HasModel("Wheelbarrow"))
            {
                var holder = new GameObject("Wheelbarrow").transform;
                holder.SetParent(root, false);
                holder.localPosition = BL(L.x[0] + 0.9f, L.y[1] + 2.0f, 0f);
                holder.localRotation = Quaternion.Euler(0f, 160f, 0f);
                var p = holder.position;
                p.y = GroundY(p);
                holder.position = p;
                AddModel("Wheelbarrow", holder, Vector3.zero, Quaternion.identity, Vector3.one);
                if (HasModel("WheelbarrowMuck"))
                {
                    var pivot = new GameObject("Load").transform;
                    pivot.SetParent(holder, false);
                    pivot.localPosition = new Vector3(0f, 0.45f, 0f);
                    AddModel("WheelbarrowMuck", pivot, new Vector3(0f, -0.45f, 0f), Quaternion.identity, Vector3.one);
                    pivot.gameObject.SetActive(false);
                    refs.barrowLoad = pivot;
                }
                refs.barrow = holder;
            }

            if (HasModel("AutoCare"))
            {
                refs.machine = AddModel("AutoCare", root, Vector3.zero, Quaternion.identity, Vector3.one);
                foreach (var mf in refs.machine.GetComponentsInChildren<MeshFilter>(true))
                    if (mf.sharedMesh != null) mf.gameObject.AddComponent<MeshCollider>().sharedMesh = mf.sharedMesh;
                refs.machine.SetActive(false);
            }

            // Every stall: an auto-care feeder pan and bowl on its outer wall (hidden until bought), and muck.
            var stalls = barn.GetComponentsInChildren<RanchStall>(true).OrderBy(s => s.number).ToArray();
            refs.stalls = stalls;
            refs.stallUnits = new GameObject[stalls.Length];
            refs.stallMuck = new GameObject[stalls.Length];
            for (int i = 0; i < stalls.Length; i++)
            {
                // Against the wall behind the horse. What is in a wing's stall is part of the wing, and hidden with it (B1852).
                var st = stalls[i].transform;
                var holder = stalls[i].wing != null ? stalls[i].wing.built.transform : root;
                Vector3 floor = st.position;
                floor.y = barn.TransformPoint(new Vector3(0f, 0.2f, 0f)).y;
                if (HasModel("AutoCareStall"))
                {
                    refs.stallUnits[i] = AddModel("AutoCareStall", holder, holder.InverseTransformPoint(floor - st.forward * 1.57f),
                                                  Quaternion.Inverse(holder.rotation) * st.rotation * Quaternion.Euler(0f, -90f, 0f), Vector3.one);
                    refs.stallUnits[i].SetActive(false);
                }
                if (HasModel("StallMuck"))
                {
                    refs.stallMuck[i] = AddModel("StallMuck", holder, holder.InverseTransformPoint(floor + Vector3.up * 0.075f),
                                                 Quaternion.Inverse(holder.rotation) * barn.rotation, Vector3.one);
                    LayMuck(refs.stallMuck[i], barn, floor, stalls[i].number);
                    refs.stallMuck[i].SetActive(false);
                }
            }
            try { BuildMartingales(); }
            catch (Exception e) { Debug.LogWarning("[Backlog] martingales skipped: " + e); }
            try { BuildTackSets(); }
            catch (Exception e) { Debug.LogWarning("[Backlog] tack sets skipped: " + e); }
            Debug.Log($"[Backlog] barn gear: {stalls.Length} stalls, barrow {(refs.barrow != null)}, machine {(refs.machine != null)}");
        }

        /// <summary>The tack room and food room of a neighbor's barn (user, Dec 28, 2026, B1841: "Arianna's tack room is
        /// completely empty"; every farm barn's was). The same saddles, bridles, blankets, shelves, feed and hay as at the
        /// ranch, with lamps and the door, but no stations and no tack to change: this gear is the neighbor's. Your hose
        /// reel and manure heap stay out of it, and each farm has its own number of bales.</summary>
        static void FitFarmTackRoom(Transform barn)
        {
            string path = Path.GetFullPath(Data + "/barn_leanto.json");
            if (barn == null || !HasModel("BarnRooms") || !File.Exists(path)) { Debug.LogWarning("[Backlog] farm tack room: models or lean-to data missing"); return; }
            var L = JsonUtility.FromJson<LeanToData>(File.ReadAllText(path));
            var root = new GameObject("FarmBarnGear").transform;
            root.SetParent(barn, false);
            var rooms = AddModel("BarnRooms", root, Vector3.zero, Quaternion.identity, Vector3.one);
            PrefabUtility.UnpackPrefabInstance(rooms, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);   // so bales can be taken out
            int keep = 14 + farmTackRooms * 5 % 17;
            foreach (var mf in rooms.GetComponentsInChildren<MeshFilter>(true))
            {
                if (mf.sharedMesh == null) continue;
                var go = mf.gameObject;
                if (go.name.StartsWith("HayBale_"))
                {
                    if (!int.TryParse(go.name.Substring(8), out int bale) || bale >= keep) { UnityEngine.Object.DestroyImmediate(go); continue; }
                    go.name = "HayBaleFarm" + bale;          // not one of the ranch's own bales, which show how much hay you have
                    go.AddComponent<MeshCollider>().sharedMesh = mf.sharedMesh;
                    continue;
                }
                mf.sharedMesh = RoomsOnly(mf, barn, L);
                if (go.name.Contains("Solid")) go.AddComponent<MeshCollider>().sharedMesh = mf.sharedMesh;
            }
            WeatherBales(rooms, true);
            WeatherBales(barn.gameObject, false);
            float mx = (L.x[0] + L.x[1] - L.wall) / 2f;
            LightRooms(Marker(root, "FarmTackRoom", BL(mx, (L.y[0] + L.partition) / 2f, L.floor)),
                       Marker(root, "FarmFoodRoom", BL(mx, (L.partition + L.y[1]) / 2f, L.floor)));
            HangLeanToDoor(root, L);
            BlockCans(root, L);
            CheckGoodsInWalls(rooms, barn, L, $"farm tack room {farmTackRooms + 1}");
            StoolSeat(barn, root, L);
            farmTackRooms++;
            Debug.Log($"[Backlog] farm tack room {farmTackRooms} fitted at {barn.position}, {keep} bales");
        }

        static int farmTackRooms;
        static readonly Dictionary<string, Mesh> roomsOnly = new Dictionary<string, Mesh>();

        /// <summary>A copy of a BarnRooms mesh with only what stands inside the lean-to: the manure heap behind it and the
        /// hose reel in the barn aisle are left out. One copy serves every farm.</summary>
        /// <summary>Gives one stall's muck a mesh of its own that follows that stall's straw (B1984).</summary>
        static void LayMuck(GameObject muck, Transform barn, Vector3 floor, int stall)
        {
            var bed = Backlog.EditorTools.MuckOnStraw.Bed(barn, muck.transform, floor, 2.6f);
            foreach (var mf in muck.GetComponentsInChildren<MeshFilter>(true))
            {
                if (mf.sharedMesh == null) continue;
                var mesh = UnityEngine.Object.Instantiate(mf.sharedMesh);
                mesh.name = $"StallMuck{stall}";
                var points = mesh.vertices;
                for (int i = 0; i < points.Length; i++) points[i] = mf.transform.TransformPoint(points[i]);
                int found = Backlog.EditorTools.MuckOnStraw.Lay(points, bed, muck.transform.position.y);
                for (int i = 0; i < points.Length; i++) points[i] = mf.transform.InverseTransformPoint(points[i]);
                mesh.vertices = points;
                mesh.RecalculateBounds();
                AssetDatabase.DeleteAsset($"{Gen}/{mesh.name}.asset");
                AssetDatabase.CreateAsset(mesh, $"{Gen}/{mesh.name}.asset");
                mf.sharedMesh = mesh;
                Debug.Log($"[Backlog] stall muck {stall}: {found} of {points.Length} points laid on the straw ({bed.Count / 3} triangles of bed)");
                if (found < points.Length * 9 / 10) Debug.LogWarning($"[Backlog] stall muck {stall}: too little straw found under it");
            }
        }

        static Mesh RoomsOnly(MeshFilter mf, Transform barn, LeanToData L)
        {
            string key = mf.gameObject.name;
            if (roomsOnly.TryGetValue(key, out var made) && made != null) return made;
            var mesh = UnityEngine.Object.Instantiate(mf.sharedMesh);
            mesh.name = "Farm" + key;
            var verts = mesh.vertices;
            var toBarn = barn.worldToLocalMatrix * mf.transform.localToWorldMatrix;
            var used = new bool[verts.Length];
            int first = -1, dropped = 0;
            for (int sub = 0; sub < mesh.subMeshCount; sub++)
            {
                var tris = mesh.GetTriangles(sub);
                var kept = new List<int>(tris.Length);
                for (int i = 0; i + 2 < tris.Length; i += 3)
                {
                    Vector3 c = toBarn.MultiplyPoint3x4((verts[tris[i]] + verts[tris[i + 1]] + verts[tris[i + 2]]) / 3f);
                    if (-c.x < L.x[0] - 0.05f || -c.z > L.y[1]) { dropped++; continue; }      // BL: the model's x is -x here, its y is -z
                    for (int k = 0; k < 3; k++) { kept.Add(tris[i + k]); used[tris[i + k]] = true; }
                    if (first < 0) first = tris[i];
                }
                mesh.SetTriangles(kept, sub);
            }
            if (first >= 0)
                for (int i = 0; i < verts.Length; i++) if (!used[i]) verts[i] = verts[first];      // so the bounds end at the room
            mesh.vertices = verts;
            mesh.RecalculateBounds();
            AssetDatabase.CreateAsset(mesh, $"{Gen}/Farm{key}.asset");
            roomsOnly[key] = mesh;
            Debug.Log($"[Backlog] farm tack rooms: {key} without {dropped} triangles that stand outside the rooms");
            return mesh;
        }

        static readonly HashSet<string> WalkInBarns = new HashSet<string> { "Barn", "BarnRundown", "BarnOpen", "BarnRundownOpen" };

        /// <summary>Makes the barn's lean-to (the tack room and the food room) an object of its own, beside the barn. A phone
        /// lights each object with only the three or four nearest lamps in view, and the barn was one object: from the doorway
        /// the aisle's lamps took every place, so the tack room stayed dark until you were far enough in for them to drop out
        /// of view (user, Dec 28, 2026: the lights "should come on when you start to enter", B1872). Its windows get
        /// see-through glass; the solid pane hid the bars and looked blank from inside (B1871).</summary>
        static void PartLeanTo(GameObject inst, string model)
        {
            const float Wall = 5.46f;                 // the lean-to starts at the barn's side wall, 5.5 m out (build_env.py)
            var mf = inst.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.sharedMesh != null && f.sharedMesh.name == model);
            if (mf == null) { Debug.LogError("[Backlog] lean-to: no mesh named " + model); return; }
            var whole = mf.sharedMesh;
            var verts = whole.vertices;
            var toModel = inst.transform.worldToLocalMatrix * mf.transform.localToWorldMatrix;
            var beyond = new bool[verts.Length];
            for (int i = 0; i < verts.Length; i++) beyond[i] = -toModel.MultiplyPoint3x4(verts[i]).x >= Wall;      // BL: the model's x is -x here
            var barn = new List<int>[whole.subMeshCount];
            var rooms = new List<int>[whole.subMeshCount];
            int cut = 0;
            for (int sub = 0; sub < whole.subMeshCount; sub++)
            {
                barn[sub] = new List<int>();
                rooms[sub] = new List<int>();
                var tris = whole.GetTriangles(sub);
                for (int i = 0; i + 2 < tris.Length; i += 3)
                {
                    bool own = beyond[tris[i]] && beyond[tris[i + 1]] && beyond[tris[i + 2]];
                    if (own) cut++;
                    for (int k = 0; k < 3; k++) (own ? rooms : barn)[sub].Add(tris[i + k]);
                }
            }
            if (cut == 0) { Debug.LogError("[Backlog] lean-to: nothing to part from " + model); return; }
            var look = mf.GetComponent<MeshRenderer>().sharedMaterials;
            var go = new GameObject(model + "LeanTo");
            go.transform.SetParent(mf.transform, false);
            var part = go.AddComponent<MeshFilter>();
            var paint = go.AddComponent<MeshRenderer>();
            var keep = Enumerable.Range(0, whole.subMeshCount).Where(s => rooms[s].Count > 0).ToArray();
            part.sharedMesh = PartOf(whole, keep.Select(s => rooms[s]).ToArray(), model + "LeanTo");
            paint.sharedMaterials = keep.Select(s => look[s] != null && look[s].name.StartsWith("glass") && Materials.TryGetValue("window_glass", out var clear) ? clear : look[s]).ToArray();
            mf.sharedMesh = PartOf(whole, barn, model);      // the same parts in the same order: the back door swaps this mesh for another (B1854)
            Debug.Log($"[Backlog] lean-to: {cut} triangles of {model} are an object of their own");
        }

        /// <summary>A mesh with only these triangles of another one, and only the corners they use.</summary>
        static Mesh PartOf(Mesh whole, List<int>[] parts, string name)
        {
            var at = new Dictionary<int, int>();
            var from = new List<int>();
            foreach (var part in parts)
                for (int i = 0; i < part.Count; i++)
                {
                    if (!at.TryGetValue(part[i], out int n)) { at[part[i]] = n = from.Count; from.Add(part[i]); }
                    part[i] = n;
                }
            T[] Pick<T>(T[] all) => all == null || all.Length == 0 ? null : from.Select(i => all[i]).ToArray();
            var mesh = new Mesh { name = name, indexFormat = whole.indexFormat };
            mesh.vertices = Pick(whole.vertices);
            mesh.normals = Pick(whole.normals);
            mesh.tangents = Pick(whole.tangents);
            mesh.uv = Pick(whole.uv);
            mesh.subMeshCount = parts.Length;
            for (int s = 0; s < parts.Length; s++) mesh.SetTriangles(parts[s], s);
            mesh.RecalculateBounds();
            AssetDatabase.CreateAsset(mesh, $"{Gen}/{name}.asset");
            return mesh;
        }

        static void LightRooms(params Transform[] rooms)
        {
            foreach (var room in rooms)
            {
                var lamp = new GameObject("RoomLamp");
                lamp.transform.SetParent(room, false);
                lamp.transform.localPosition = new Vector3(0f, 2.55f, 0f);
                var light = lamp.AddComponent<Light>();
                light.type = LightType.Point;
                light.color = new Color(1f, 0.86f, 0.66f);
                light.intensity = 4.5f;
                light.range = 6.5f;
                light.shadows = LightShadows.None;
            }
        }

        /// <summary>The Sit button for the tack room's stool, which is part of the room's one mesh (B1444). Its place and
        /// height are in Tools/blender/build_barnrooms.py (wooden_stool_01).</summary>
        static void StoolSeat(Transform barn, Transform root, LeanToData L)
        {
            var spot = Marker(root, "SeatSpot", BL(L.x[0] + 0.027f + 1.1f, -1.5f, L.floor + 0.62f)).gameObject.AddComponent<global::World.SeatSpot>();
            spot.width = 0.36f;
            spot.depth = 0.36f;
            spot.height = 0.62f;
            spot.back = false;
            spot.model = barn;
        }

        /// <summary>The door: hinged on the left jamb, swings into the tack room as you walk up on foot.</summary>
        static void HangLeanToDoor(Transform root, LeanToData L)
        {
            if (HasModel("LeanToDoor"))
            {
                var hinge = new GameObject("LeanToDoor").transform;
                hinge.SetParent(root, false);
                hinge.localPosition = BL(L.door[0] - L.doorHalf, L.y[0] + L.wall / 2f, L.floor);
                AddModel("LeanToDoor", hinge, Vector3.zero, Quaternion.identity, Vector3.one);
                var box = hinge.gameObject.AddComponent<BoxCollider>();
                box.center = new Vector3(-L.doorHalf, L.doorHeight / 2f, 0f);
                box.size = new Vector3(L.doorHalf * 2f, L.doorHeight, 0.08f);
                var door = hinge.gameObject.AddComponent<RanchDoor>();
                door.openAngle = -90f;
                door.openDistance = 1.9f;
                door.closeDistance = 2.8f;
                door.midpoint = hinge.TransformPoint(new Vector3(-L.doorHalf, 0f, 0f));
            }
        }

        /// <summary>
        /// The ranch's own door is as old as the barn until the barn is repaired and painted: it was fresh red on the
        /// worn wall (B1984). The repair spots are already showing by now, so the worn look is put on here too.
        /// </summary>
        static void WearLeanToDoor(Transform root)
        {
            var spot = rundownSpots.FirstOrDefault(r => r != null && r.id == "barn_roof");
            var door = root.Find("LeanToDoor");
            if (spot == null || door == null) return;
            var renderers = door.GetComponentsInChildren<Renderer>(true);
            SetSwap(spot, renderers, ("barn_red", "barn_red_worn"), ("trim_white", "trim_worn"));
            int n = 0;
            foreach (var r in renderers)
            {
                var mats = r.sharedMaterials;
                for (int i = 0; i < mats.Length; i++)
                    for (int k = 0; k < spot.freshMaterials.Length; k++)
                        if (mats[i] == spot.freshMaterials[k]) { mats[i] = spot.wornMaterials[k]; n++; break; }
                r.sharedMaterials = mats;
            }
            Debug.Log($"[Backlog] tack room door: {n} materials worn until the barn is repaired");
        }

        /// <summary>Goods of the barn rooms that stand in a wall; the build fails on any (B1939).</summary>
        public static readonly List<string> GoodsInWalls = new List<string>();

        /// <summary>
        /// Nothing in the tack room or the food room may pass through a wall, whether it stands on the floor or hangs on
        /// a wall (B1939, the rule that nothing floats, sinks or clips, B1434). Every triangle of the room models is
        /// tested against the middle of the four walls and of the partition between the rooms (its doorway left out):
        /// one with corners on both sides stands in the wall. The saddles on the wall racks failed this at first.
        /// </summary>
        static void CheckGoodsInWalls(GameObject rooms, Transform barn, LeanToData L, string where)
        {
            if (rooms == null || barn == null) return;
            var planes = new (string wall, bool alongX, float at)[]
            {
                ("the barn wall", true, L.x[0]), ("the outer wall", true, L.x[1] - L.wall / 2f),
                ("the door wall", false, L.y[0] + L.wall / 2f), ("the far wall", false, L.y[1] - L.wall / 2f),
                ("the wall between the rooms", false, L.partition),
            };
            int tested = 0, before = GoodsInWalls.Count;
            foreach (var mf in rooms.GetComponentsInChildren<MeshFilter>(true))
            {
                var mesh = mf.sharedMesh;
                if (mesh == null) continue;
                var verts = mesh.vertices;
                var at = new Vector3[verts.Length];
                for (int i = 0; i < verts.Length; i++)
                {
                    Vector3 p = barn.InverseTransformPoint(mf.transform.TransformPoint(verts[i]));
                    at[i] = new Vector3(-p.x, -p.z, p.y);        // back to the barn frame of the data file: x across, y along, z up
                }
                var hits = new int[planes.Length];
                var first = new Vector3[planes.Length];
                var tris = mesh.triangles;
                for (int t = 0; t + 2 < tris.Length; t += 3)
                {
                    Vector3 a = at[tris[t]], b = at[tris[t + 1]], c = at[tris[t + 2]];
                    float xl = Mathf.Min(a.x, Mathf.Min(b.x, c.x)), xh = Mathf.Max(a.x, Mathf.Max(b.x, c.x));
                    float yl = Mathf.Min(a.y, Mathf.Min(b.y, c.y)), yh = Mathf.Max(a.y, Mathf.Max(b.y, c.y));
                    if (xh < L.x[0] - 0.3f || xl > L.x[1] || yh < L.y[0] || yl > L.y[1]) continue;
                    tested++;
                    for (int k = 0; k < planes.Length; k++)
                    {
                        float lo = planes[k].alongX ? xl : yl, hi = planes[k].alongX ? xh : yh;
                        if (lo > planes[k].at - 0.01f || hi < planes[k].at + 0.01f) continue;
                        // the doorway between the rooms and the outside door are open
                        if (k == 4 && xl > L.door[0] - L.doorHalf - 0.05f && xh < L.door[0] + L.doorHalf + 0.05f) continue;
                        if (k == 2 && xl > L.door[0] - L.doorHalf - 0.05f && xh < L.door[0] + L.doorHalf + 0.05f) continue;
                        if (hits[k]++ == 0) first[k] = (a + b + c) / 3f;
                    }
                }
                for (int k = 0; k < planes.Length; k++)
                    if (hits[k] >= 4)
                        GoodsInWalls.Add($"{where}: part of {mf.gameObject.name} stands in {planes[k].wall}, {hits[k]} faces, the first at " +
                                         $"{first[k].x:0.00}, {first[k].y:0.00}, {first[k].z - L.floor:0.00} m up");
            }
            foreach (string f in GoodsInWalls.Skip(before)) Debug.LogError("[Backlog] goods FAIL: " + f);
            if (tested == 0) Debug.LogWarning($"[Backlog] goods in walls: nothing to test at {where}");
            Debug.Log($"[Backlog] goods in walls (B1939): {where}, {tested} faces tested, {GoodsInWalls.Count - before} in a wall");
        }

        static void BlockCans(Transform root, LeanToData L)
        {
            float x0 = L.x[0] + 0.027f, x1 = L.x[1] - L.wall - 0.025f;
            // The galvanized cans and the feed drums are low enough to be walked up onto by accident, and standing on
            // a can by the doorway blocked the way through (user, Dec 23 and again Dec 24; B654). The cans now stand
            // in the far corner by the barn wall (CAN_SPOTS in Tools/blender/build_barnrooms.py, no mesh collider), and
            // each can and drum gets an unseen post as tall as the room, so you walk around it, never onto it.
            // The can model holds two cans side by side, so one copy is the pair; with two copies placed by their middles
            // one can stood half inside the barn wall (user, Dec 29, 2026: "Trash can in wall"; B1939).
            foreach (var (bx, by, r) in new[] { (x0 + 0.40f, L.partition + 0.35f, 0.27f), (x0 + 1.00f, L.partition + 0.35f, 0.27f),
                                                (x1 - 0.34f, 0.15f, 0.33f), (x1 - 0.34f, 0.85f, 0.33f), (x1 - 0.34f, 1.55f, 0.33f),
                                                (x1 - 0.85f, 1.45f, 0.19f) })      // the last is the wooden bucket (B1871)
            {
                var post = new GameObject("PropBlock");
                post.transform.SetParent(root, false);
                post.transform.localPosition = BL(bx, by, L.floor);
                var cap = post.AddComponent<CapsuleCollider>();
                cap.radius = r;
                cap.height = 2.2f;
                cap.center = new Vector3(0f, 1.1f, 0f);
            }
            // The grain sacks on their pallet, two layers, which you walked into up to the knee (B1871). Same places as in
            // build_barnrooms.py; you can jump up onto them.
            var sacks = new GameObject("SackBlock");
            sacks.transform.SetParent(root, false);
            sacks.transform.localPosition = BL(x1 - 0.65f, 2.7f, L.floor);
            void Layer(Vector3 center, Vector3 size) { var b = sacks.AddComponent<BoxCollider>(); b.center = center; b.size = size; }
            Layer(BL(0f, 0f, 0.21f), new Vector3(1.14f, 0.42f, 1.2f));
            Layer(BL(0.025f, 0.11f, 0.5f), new Vector3(0.5f, 0.23f, 1.04f));
        }

        static Transform Marker(Transform parent, string name, Vector3 local)
        {
            var t = new GameObject(name).transform;
            t.SetParent(parent, false);
            t.localPosition = local;
            return t;
        }

        static void Station(Transform parent, RanchStation.Kind kind, Vector3 local, float reach)
        {
            var go = new GameObject("Station " + kind);
            go.transform.SetParent(parent, false);
            go.transform.localPosition = local;
            var st = go.AddComponent<RanchStation>();
            st.kind = kind;
            st.reach = reach;
        }

        // ------------------------------------------------------------------ martingale

        static readonly Dictionary<string, Mesh> martingales = new Dictionary<string, Mesh>();

        static void BuildMartingales()
        {
            martingales.Clear();
            if (!Materials.TryGetValue("martingale_tack", out var leather)) { Debug.LogWarning("[Backlog] no martingale_tack material"); return; }
            if (!Materials.TryGetValue("martingale_tack_ring", out var ring)) ring = leather;
            int made = 0;
            foreach (var h in ShapedFirst())
            {
                try { if (FitMartingale(h, leather, ring)) made++; }
                catch (Exception e) { Debug.LogWarning("[Backlog] martingale for " + h.name + ": " + e.Message); }
            }
            Debug.Log($"[Backlog] martingales fitted on {made} horses ({martingales.Count} meshes)");
        }

        static bool Has(SkinnedMeshRenderer r, string word) =>
            r.sharedMaterials.Any(m => m != null && m.name.ToLowerInvariant().Contains(word));

        static bool AllTackMats(SkinnedMeshRenderer r) =>
            r.sharedMaterials.Length > 0 && r.sharedMaterials.All(m => m != null && m.name.ToLowerInvariant().Contains("tack") && !m.name.ToLowerInvariant().Contains("shoe"));

        static bool FitMartingale(RanchHorse h, Material leather, Material ring)
        {
            SkinnedMeshRenderer coat = null;
            var tack = new List<SkinnedMeshRenderer>();
            foreach (var r in h.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (r.sharedMesh == null || r.gameObject.name == "Martingale" || r.gameObject.name.StartsWith("Tack_")) continue;
                if (Has(r, "coat")) { if (coat == null || r.sharedMesh.vertexCount > coat.sharedMesh.vertexCount) coat = r; }
                else if (AllTackMats(r)) tack.Add(r);
            }
            if (coat == null || tack.Count == 0) return false;
            tack.Sort((a, b) => b.sharedMesh.vertexCount.CompareTo(a.sharedMesh.vertexCount));
            var saddle = tack[0];
            var bridle = tack.Count > 1 ? tack[1] : null;

            string key = coat.sharedMesh.vertexCount + "_" + coat.bones.Length;      // one for the Paint body: it carries the breeds' shapes
            if (!martingales.TryGetValue(key, out var mesh))
            {
                mesh = MakeMartingale(h, coat, saddle, bridle);
                if (mesh == null) return false;
                AssetDatabase.CreateAsset(mesh, $"{Gen}/Martingale_{martingales.Count}.asset");
                martingales[key] = mesh;
            }
            var go = new GameObject("Martingale");
            go.transform.SetParent(coat.transform.parent, false);
            go.transform.localPosition = coat.transform.localPosition;
            go.transform.localRotation = coat.transform.localRotation;
            go.transform.localScale = coat.transform.localScale;
            go.layer = coat.gameObject.layer;
            var smr = go.AddComponent<SkinnedMeshRenderer>();
            smr.sharedMesh = mesh;
            smr.bones = coat.bones;
            smr.rootBone = coat.rootBone;
            smr.sharedMaterials = new[] { leather, ring };
            CopyShapes(coat, smr);
            smr.localBounds = coat.localBounds;
            smr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            go.SetActive(false);
            return true;
        }

        /// <summary>World positions of a skinned mesh as it stands now (the builder's idle pose), without its breed's shape, each point moved by its
        /// bones as the GPU does. BakeMesh gave points 100 times off on the Paint body, whose meshes sit under a scaled
        /// node, so no martingale was ever fitted there (B1596).</summary>
        static Vector3[] Baked(SkinnedMeshRenderer r)
        {
            var v = r.sharedMesh.vertices;
            var skin = SkinMatrices(r);
            for (int i = 0; i < v.Length; i++) v[i] = skin[i].MultiplyPoint3x4(v[i]);
            return v;
        }

        /// <summary>For each point of a skinned mesh, the matrix from its rest place in the mesh to where it is in the world.</summary>
        static Matrix4x4[] SkinMatrices(SkinnedMeshRenderer r)
        {
            var bones = r.bones;
            var bind = r.sharedMesh.bindposes;
            var m = new Matrix4x4[bones.Length];
            for (int i = 0; i < m.Length; i++) m[i] = bones[i] != null ? bones[i].localToWorldMatrix * bind[i] : r.transform.localToWorldMatrix;
            var weights = r.sharedMesh.boneWeights;
            var skin = new Matrix4x4[weights.Length];
            for (int i = 0; i < skin.Length; i++)
            {
                var w = weights[i];
                var sum = Matrix4x4.zero;
                for (int k = 0; k < 16; k++)
                    sum[k] = m[w.boneIndex0][k] * w.weight0 + m[w.boneIndex1][k] * w.weight1 + m[w.boneIndex2][k] * w.weight2 + m[w.boneIndex3][k] * w.weight3;
                skin[i] = sum;
            }
            return skin;
        }

        static readonly string[] HeadBones = { "head", "jaw", "_lip", "nose", "eye", "_ear_", "hair", "neck_02", "neck_03" };

        // What a martingale's straps never lie on: the face, and the legs from the elbow and the stifle down.
        static readonly string[] FaceBones = { "head", "jaw", "_lip", "nose", "eye", "_ear_" };
        static readonly string[] LimbBones = { "forearm", "hand", "toe", "thing", "calf", "link", "foot" };

        /// <summary>How much of each point of a skinned mesh hangs on bones with one of these words in their names, 0 to 1.</summary>
        static float[] WeightOn(SkinnedMeshRenderer r, string[] words)
        {
            var on = r.bones.Select(b => b != null && words.Any(w => b.name.ToLowerInvariant().Contains(w))).ToArray();
            return r.sharedMesh.boneWeights.Select(w =>
                (on[w.boneIndex0] ? w.weight0 : 0f) + (on[w.boneIndex1] ? w.weight1 : 0f)
                + (on[w.boneIndex2] ? w.weight2 : 0f) + (on[w.boneIndex3] ? w.weight3 : 0f)).ToArray();
        }

        /// <summary>Where the mesh's triangles cross the middle line (x = 0): the body's true outline from the side.</summary>
        static List<Vector3> MiddleLine(Vector3[] c, int[] tris, bool[] use)
        {
            var mid = new List<Vector3>();
            for (int i = 0; i < tris.Length; i++)
            {
                int ia = tris[i], ib = tris[i % 3 == 2 ? i - 2 : i + 1];
                if (!use[ia] || !use[ib] || c[ia].x * c[ib].x >= 0f) continue;
                mid.Add(Vector3.Lerp(c[ia], c[ib], c[ia].x / (c[ia].x - c[ib].x)));
            }
            return mid;
        }

        /// <summary>
        /// A running martingale fitted to this horse's body: a neck strap around the base of the neck, a strap from it
        /// down the chest and between the forelegs to the girth, and two forks up to rings that ride on the reins.
        /// Built in a frame from the saddle (side, up, forward), skinned with the weights of the nearest coat vertex.
        /// It lies on the body's skin all the way round and bends with it (B1865, HorseHide). It is fitted to the body alone: head and leg points near the middle once pulled the neck strap to the chin and
        /// the chest strap down behind a foreleg, differently from build to build (B1775).
        /// </summary>
        static Mesh MakeMartingale(RanchHorse h, SkinnedMeshRenderer coat, SkinnedMeshRenderer saddle, SkinnedMeshRenderer bridle)
        {
            Vector3[] cw = Baked(coat), sw = Baked(saddle);
            Vector3 sc = Vector3.zero;
            foreach (var v in sw) sc += v;
            sc /= sw.Length;
            Vector3 up = h.transform.up;
            Vector3 fwd = h.transform.forward;
            if (bridle != null)
            {
                var bw = Baked(bridle);
                Vector3 bc = Vector3.zero;
                foreach (var v in bw) bc += v;
                bc /= bw.Length;
                Vector3 f = Vector3.ProjectOnPlane(bc - sc, up);
                if (f.sqrMagnitude > 0.01f) fwd = f.normalized;
            }
            Vector3 side = Vector3.Cross(up, fwd).normalized;
            // frame coordinates: x side, y up, z forward, origin at the saddle's middle
            Func<Vector3, Vector3> F = w => { var off = w - sc; return new Vector3(Vector3.Dot(off, side), Vector3.Dot(off, up), Vector3.Dot(off, fwd)); };
            Func<Vector3, Vector3> W = p => sc + side * p.x + up * p.y + fwd * p.z;
            var c = cw.Select(F).ToArray();
            var s = sw.Select(F).ToArray();
            var head = WeightOn(coat, HeadBones);
            var isBody = head.Select(w => w < 0.3f).ToArray();
            var body = c.Where((p, i) => isBody[i]).ToArray();
            var middle = MiddleLine(c, coat.sharedMesh.triangles, isBody);
            float sTop = s.Max(p => p.y);
            var flap = s.Where(p => p.y > sTop - 0.35f).ToArray();
            float fmin = flap.Min(p => p.z), fmax = flap.Max(p => p.z), len = fmax - fmin;
            float fg = fmax - 0.09f * len;       // under the Western front cinch and the English girth alike: no loose end behind them (B1788)
            var belly = middle.Where(p => Mathf.Abs(p.z - fg) < 0.05f).ToArray();
            if (belly.Length == 0) return null;
            var G = new Vector3(0f, belly.Min(p => p.y) - 0.008f, fg);
            var wither = body.Where(p => Mathf.Abs(p.x) < 0.08f && p.z > fmax - 0.05f && p.z < fmax + 0.35f).ToArray();
            if (wither.Length == 0) return null;
            var Wt = wither.OrderByDescending(p => p.y).First();
            float hh = Wt.y - G.y;
            var chest = middle.Where(p => p.y > G.y + 0.3f * hh && p.y < G.y + 0.6f * hh).ToArray();
            if (chest.Length == 0) return null;
            var C = chest.OrderByDescending(p => p.z).First();

            // The body's skin as triangles. The straps lie on it: fitted to its corner points alone, whole lengths of them were
            // up to 85 mm inside the neck, with a ring left showing on its own (B1865).
            var face = WeightOn(coat, FaceBones);
            var limb = WeightOn(coat, LimbBones);
            var hide = new HorseHide(c, coat.sharedMesh.triangles, face.Select((w, i) => w < 0.5f && limb[i] < 0.35f).ToArray());
            const float Lie = 0.010f;                // how far over the skin the middle of a strap lies

            // Neck strap: the skin's outline in a plane across the base of the neck, felt out from the middle of the neck.
            var A = new Vector3(0f, Wt.y - 0.03f, Wt.z + 0.05f);
            var B = new Vector3(0f, C.y + 0.04f * hh, C.z - 0.02f);
            Vector3 axis = (B - A).normalized;
            if (!hide.Reach(A + axis * 0.05f, axis, out float through)) return null;
            var center = A + axis * ((0.05f + through) * 0.5f);
            const int Around = 48;
            var dirs = new Vector3[Around];
            var rad = new float[Around];
            int missed = 0;
            for (int k = 0; k < Around; k++)
            {
                float th = (k + 0.5f) / Around * 2f * Mathf.PI - Mathf.PI;
                dirs[k] = new Vector3(Mathf.Cos(th), 0f, 0f) + axis * Mathf.Sin(th);
                if (!hide.Reach(center, dirs[k], out rad[k])) { rad[k] = 0f; missed++; }
            }
            if (missed > Around / 4) return null;
            // Pulled smooth over the hollows, never under the skin.
            var sm = (float[])rad.Clone();
            for (int pass = 0; pass < 3; pass++)
            {
                var was = (float[])sm.Clone();
                for (int k = 0; k < Around; k++) sm[k] = Mathf.Max(rad[k], (was[(k + Around - 1) % Around] + 2f * was[k] + was[(k + 1) % Around]) / 4f);
            }
            var ringPts = Enumerable.Range(0, Around).Select(k => center + dirs[k] * (sm[k] + Lie)).ToList();
            if (!hide.Reach(center, axis, out float front)) return null;
            var Rb = center + axis * (front + Lie);

            // Chest strap: from the bottom of the neck strap to the girth, over the breast and the brisket.
            var d = G - Rb;
            var o = new Vector3(0f, d.z, -d.y).normalized;
            const int Down = 20;
            const float Inside = 0.25f;
            var strapPts = new List<Vector3>();
            for (int i = 0; i <= Down; i++)
            {
                var P = Vector3.Lerp(Rb, G, i / (float)Down);
                if (i > 0 && i < Down)
                {
                    if (!hide.Reach(P - o * Inside, o, out float skinAt)) continue;
                    P += o * (skinAt - Inside + Lie);
                }
                strapPts.Add(P);
            }

            var verts = new List<Vector3>();
            var uvs = new List<Vector2>();
            var straps = new List<int>();
            var rings = new List<int>();
            var seats = new List<HorseHide.Spot>();       // the place on the skin that each point moves with
            const float Thick = 0.005f;
            // Seats the ribbon just added: each edge of it on the skin under that edge, so it bends as the skin bends.
            void SeatRibbon()
            {
                for (int i = seats.Count; i < verts.Count; i += 4)
                {
                    var both = new HorseHide.Spot[2];
                    for (int e = 0; e < 2; e++)
                    {
                        int outer = i + e, inner = i + 3 - e;
                        var m = (verts[outer] + verts[inner]) * 0.5f;
                        var at = both[e] = hide.Nearest(m);
                        float over = Vector3.Dot(m - at.point, at.normal);
                        if (over < Lie) m = at.point + at.normal * Lie;
                        verts[outer] = m + at.normal * (Thick * 0.5f);
                        verts[inner] = m - at.normal * (Thick * 0.5f);
                    }
                    seats.Add(both[0]); seats.Add(both[1]); seats.Add(both[1]); seats.Add(both[0]);
                }
            }
            Ribbon(verts, uvs, straps, ringPts, dirs.ToList(), 0.022f, Thick, true);
            SeatRibbon();
            Ribbon(verts, uvs, straps, strapPts, strapPts.Select(_ => o).ToList(), 0.026f, Thick, false);
            SeatRibbon();
            // The two forks: from the bottom of the neck strap up the sides of the neck, ahead of the neck strap, to the rings.
            var ahead = (new Vector3(0f, axis.z, -axis.y) * Mathf.Sin(0.42f) - axis * Mathf.Cos(0.42f)).normalized;
            foreach (float sgn in new[] { -1f, 1f })
            {
                var nn = new Vector3(sgn, 0f, 0f);
                var forkPts = new List<Vector3>();
                for (int i = 0; i <= 12; i++)
                {
                    var P = Rb + ahead * (0.27f * i / 12f);
                    P.x = 0f;
                    bool on = hide.Reach(P, nn, out float wide);
                    if (i > 6 && (!on || wide < 0.06f)) break;        // it would leave the neck at the throat
                    P.x = sgn * Mathf.Max(0.008f, on ? wide + Lie : 0f);
                    forkPts.Add(P);
                }
                Ribbon(verts, uvs, straps, forkPts, forkPts.Select(p => hide.Nearest(p).normal).ToList(), 0.018f, Thick, false);
                SeatRibbon();
                // The ring lies flat on the neck at the end of the fork and moves as one piece.
                var end = forkPts[forkPts.Count - 1];
                var lies = hide.Nearest(end);
                var on2 = Vector3.ProjectOnPlane(end - forkPts[forkPts.Count - 2], lies.normal).normalized;
                lies = hide.Nearest(lies.point + on2 * 0.022f);
                Torus(verts, uvs, rings, lies.point + lies.normal * Lie, lies.normal, axis, 0.024f, 0.004f);
                while (seats.Count < verts.Count) seats.Add(lies);
            }

            // Back to the coat's mesh space. Each point is skinned as the spot of skin under it, between the three corners of
            // its triangle, so the straps stay on the neck when it bends.
            var weights = coat.sharedMesh.boneWeights;
            var bind = coat.sharedMesh.bindposes;
            var boneNow = coat.bones.Select((t, i) => t != null ? t.localToWorldMatrix * bind[i] : coat.transform.localToWorldMatrix).ToArray();
            var outV = new Vector3[verts.Count];
            var outW = new BoneWeight[verts.Count];
            for (int i = 0; i < verts.Count; i++)
            {
                var w = outW[i] = seats[i].Mix(weights);
                var sum = Matrix4x4.zero;
                for (int k = 0; k < 16; k++)
                    sum[k] = boneNow[w.boneIndex0][k] * w.weight0 + boneNow[w.boneIndex1][k] * w.weight1 + boneNow[w.boneIndex2][k] * w.weight2 + boneNow[w.boneIndex3][k] * w.weight3;
                outV[i] = sum.inverse.MultiplyPoint3x4(W(verts[i]));
            }
            var mesh = new Mesh { name = "Martingale" };
            mesh.vertices = outV;
            mesh.uv = uvs.ToArray();
            mesh.subMeshCount = 2;
            mesh.SetTriangles(straps, 0);
            mesh.SetTriangles(rings, 1);
            mesh.boneWeights = outW;
            mesh.bindposes = coat.sharedMesh.bindposes;
            mesh.RecalculateNormals();
            mesh.RecalculateBounds();
            // The breeds' shapes, taken from the same spots of skin.
            var src = coat.sharedMesh;
            var move = new Vector3[src.vertexCount];
            for (int k = 0; k < src.blendShapeCount; k++)
            {
                src.GetBlendShapeFrameVertices(k, 0, move, null, null);
                mesh.AddBlendShapeFrame(src.GetBlendShapeName(k), src.GetBlendShapeFrameWeight(k, 0), seats.Select(p => p.Mix(move)).ToArray(), null, null);
            }
            return mesh;
        }

        /// <summary>A flat strap with a little thickness through the points, its face turned to each point's normal.</summary>
        static void Ribbon(List<Vector3> v, List<Vector2> uv, List<int> tris, List<Vector3> pts, List<Vector3> nrm, float width, float thick, bool closed)
        {
            int n = pts.Count, start = v.Count;
            float run = 0f;
            for (int i = 0; i < n; i++)
            {
                Vector3 t = closed ? pts[(i + 1) % n] - pts[(i + n - 1) % n]
                    : i == 0 ? pts[1] - pts[0] : i == n - 1 ? pts[n - 1] - pts[n - 2] : pts[i + 1] - pts[i - 1];
                t.Normalize();
                Vector3 nn = Vector3.ProjectOnPlane(nrm[i], t).normalized;
                Vector3 w = Vector3.Cross(t, nn).normalized * (width / 2f);
                Vector3 h = nn * (thick / 2f);
                if (i > 0) run += Vector3.Distance(pts[i], pts[i - 1]);
                float u = run / 0.25f;
                v.Add(pts[i] + h - w); uv.Add(new Vector2(u, 0f));
                v.Add(pts[i] + h + w); uv.Add(new Vector2(u, 1f));
                v.Add(pts[i] - h + w); uv.Add(new Vector2(u, 0f));
                v.Add(pts[i] - h - w); uv.Add(new Vector2(u, 1f));
            }
            int segs = closed ? n : n - 1;
            for (int i = 0; i < segs; i++)
            {
                int a = start + i * 4, b = start + ((i + 1) % n) * 4;
                for (int k = 0; k < 4; k++)
                {
                    int k1 = (k + 1) % 4;
                    tris.Add(a + k); tris.Add(b + k1); tris.Add(b + k);
                    tris.Add(a + k); tris.Add(a + k1); tris.Add(b + k1);
                }
            }
        }

        static void Torus(List<Vector3> v, List<Vector2> uv, List<int> tris, Vector3 c, Vector3 normal, Vector3 along, float R, float r)
        {
            const int M = 14, S = 6;
            Vector3 a = Vector3.ProjectOnPlane(along, normal).normalized, b = Vector3.Cross(normal, a).normalized;
            int start = v.Count;
            for (int i = 0; i < M; i++)
            {
                float t = i * 2f * Mathf.PI / M;
                Vector3 dir = a * Mathf.Cos(t) + b * Mathf.Sin(t);
                for (int j = 0; j < S; j++)
                {
                    float q = j * 2f * Mathf.PI / S;
                    v.Add(c + dir * (R + r * Mathf.Cos(q)) + normal * (r * Mathf.Sin(q)));
                    uv.Add(new Vector2(i / (float)M, j / (float)S));
                }
            }
            for (int i = 0; i < M; i++)
                for (int j = 0; j < S; j++)
                {
                    int p0 = start + i * S + j, p1 = start + ((i + 1) % M) * S + j, p2 = start + ((i + 1) % M) * S + (j + 1) % S, p3 = start + i * S + (j + 1) % S;
                    tris.Add(p0); tris.Add(p1); tris.Add(p2);
                    tris.Add(p0); tris.Add(p2); tris.Add(p3);
                }
        }
    
        // Weathered hay ("they look a bit clean and yellow", B571): each stacked bale gets one of four duller straw
        // tints, from sun-bleached to gray-brown, and the twine is a faded orange.
        static readonly Dictionary<string, Material> WeatheredHay = new Dictionary<string, Material>();

        static void WeatherBales(GameObject rooms, bool onlyBales)
        {
            // Strong enough to read in the dim food room: the hay texture itself is a bright yellow (first pass at
            // 0.6 to 0.86 hardly showed in the game stills).
            // and a tint alone cannot take the yellow out, so the bales use a desaturated, gray-brown straw texture
            // (hay_weathered_diff.jpg, made from hay_diff.jpg) with four light shades on top.
            // Sun-faded tan straw, from pale to gray-brown (the pink bales of Dec 23 were destroyed materials, below).
            var tints = new[] { new Color(0.97f, 0.91f, 0.83f), new Color(0.84f, 0.77f, 0.69f), new Color(1f, 0.95f, 0.86f), new Color(0.76f, 0.69f, 0.60f) };
            var worn = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Ranch/Art/Textures/hay_weathered_diff.jpg");
            // One set of materials for every call (the food room, then the aisle): a second call used to save new
            // materials over the first call's files, which destroyed the ones already on the bales and left those
            // bales bright pink (user, Dec 23: "hay is pink in tack room", in both styles).
            var made = WeatheredHay;
            int k = 0;
            foreach (var r in rooms.GetComponentsInChildren<MeshRenderer>(true))
            {
                if (onlyBales && !r.gameObject.name.StartsWith("HayBale")) continue;
                var mats = r.sharedMaterials;
                for (int i = 0; i < mats.Length; i++)
                {
                    var m = mats[i];
                    if (m == null || m.name.StartsWith("HayWeathered")) continue;
                    bool twine = m.name.Contains("twine");
                    if (!twine && !m.name.StartsWith("hay")) continue;
                    bool bale = m.name.StartsWith("hay_bale");        // real bales (B1984) carry their own straw picture: only the shade changes
                    string key = twine ? "twine" : (bale ? "bale" : "hay") + (k % tints.Length);
                    if (!made.TryGetValue(key, out var v) || v == null)
                    {
                        v = new Material(m) { name = "HayWeathered_" + key };
                        Color c = twine ? new Color(0.46f, 0.39f, 0.31f) : tints[k % tints.Length];
                        if (v.HasProperty("_BaseColor")) v.SetColor("_BaseColor", c);
                        if (!twine && !bale && worn != null && v.HasProperty("_BaseMap")) v.SetTexture("_BaseMap", worn);
                        if (v.HasProperty("_Smoothness")) v.SetFloat("_Smoothness", 0.02f);
                        AssetDatabase.CreateAsset(v, $"{Gen}/HayWeathered_{key}.mat");
                        made[key] = v;
                    }
                    mats[i] = v;
                }
                r.sharedMaterials = mats;
                k = (k * 7 + 3) % 97;          // a scattered order, not stripes
            }
        }
    }
}
