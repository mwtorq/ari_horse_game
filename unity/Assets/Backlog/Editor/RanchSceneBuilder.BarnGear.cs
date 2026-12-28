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

            BlockCans(root, L);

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
                    refs.stallMuck[i] = AddModel("StallMuck", holder, holder.InverseTransformPoint(floor + Vector3.up * 0.062f),
                                                 Quaternion.Inverse(holder.rotation) * barn.rotation, Vector3.one);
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
            StoolSeat(barn, root, L);
            farmTackRooms++;
            Debug.Log($"[Backlog] farm tack room {farmTackRooms} fitted at {barn.position}, {keep} bales");
        }

        static int farmTackRooms;
        static readonly Dictionary<string, Mesh> roomsOnly = new Dictionary<string, Mesh>();

        /// <summary>A copy of a BarnRooms mesh with only what stands inside the lean-to: the manure heap behind it and the
        /// hose reel in the barn aisle are left out. One copy serves every farm.</summary>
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

        static void BlockCans(Transform root, LeanToData L)
        {
            float x0 = L.x[0] + 0.027f, x1 = L.x[1] - L.wall - 0.025f;
            // The galvanized cans and the feed drums are low enough to be walked up onto by accident, and standing on
            // a can by the doorway blocked the way through (user, Dec 23 and again Dec 24; B654). The cans now stand
            // in the far corner by the barn wall (CAN_SPOTS in Tools/blender/build_barnrooms.py, no mesh collider), and
            // each can and drum gets an unseen post as tall as the room, so you walk round it, never onto it.
            foreach (var (bx, by, r) in new[] { (x0 + 0.32f, L.partition + 0.35f, 0.3f), (x0 + 0.92f, L.partition + 0.35f, 0.3f),
                                                (x1 - 0.34f, 0.15f, 0.33f), (x1 - 0.34f, 0.85f, 0.33f), (x1 - 0.34f, 1.55f, 0.33f) })
            {
                var post = new GameObject("PropBlock");
                post.transform.SetParent(root, false);
                post.transform.localPosition = BL(bx, by, L.floor);
                var cap = post.AddComponent<CapsuleCollider>();
                cap.radius = r;
                cap.height = 2.2f;
                cap.center = new Vector3(0f, 1.1f, 0f);
            }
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
        static readonly string[] LegBones = { "clavicle", "upperarm", "forearm", "hand", "toe", "thing", "calf", "link", "foot" };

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
        /// It is fitted to the body alone: head and leg points near the middle once pulled the neck strap to the chin and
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
            var legs = WeightOn(coat, LegBones);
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

            // Neck strap: the body's outline in a plane across the base of the neck.
            var A = new Vector3(0f, Wt.y - 0.03f, Wt.z + 0.1f);
            var B = new Vector3(0f, C.y + 0.1f * hh, C.z - 0.02f);
            Vector3 axis = (B - A).normalized;
            var n = new Vector3(0f, -axis.z, axis.y);
            var slice = body.Where(p => Mathf.Abs(Vector3.Dot(p - A, n)) < 0.03f).ToArray();
            if (slice.Length < 12) return null;
            float ca = slice.Average(p => p.x), cb = slice.Average(p => Vector3.Dot(p - A, axis));
            const int Bins = 28;
            var rad = new float[Bins];
            foreach (var p in slice)
            {
                float a = p.x - ca, b = Vector3.Dot(p - A, axis) - cb;
                int k = ((int)Mathf.Floor((Mathf.Atan2(b, a) + Mathf.PI) / (2f * Mathf.PI) * Bins)) % Bins;
                rad[k] = Mathf.Max(rad[k], Mathf.Sqrt(a * a + b * b));
            }
            for (int pass = 0; pass < 3; pass++)
                for (int k = 0; k < Bins; k++)
                    if (rad[k] <= 0f) rad[k] = Mathf.Max(rad[(k + 1) % Bins], rad[(k + Bins - 1) % Bins]);
            var sm = new float[Bins];
            for (int k = 0; k < Bins; k++) sm[k] = (rad[(k + Bins - 1) % Bins] + 2f * rad[k] + rad[(k + 1) % Bins]) / 4f;
            var ringPts = new List<Vector3>();
            var ringNrm = new List<Vector3>();
            int bottom = 0;
            float best = float.NegativeInfinity;
            for (int k = 0; k < Bins; k++)
            {
                float th = (k + 0.5f) / Bins * 2f * Mathf.PI - Mathf.PI;
                var dir = new Vector3(Mathf.Cos(th), 0f, 0f) + axis * Mathf.Sin(th);
                float r = Mathf.Max(rad[k], sm[k]) + 0.012f;
                var p = A + new Vector3(ca, 0f, 0f) + axis * cb + dir * r;
                ringPts.Add(p);
                ringNrm.Add(dir.normalized);
                float along = Vector3.Dot(p - A, axis);
                if (along > best) { best = along; bottom = k; }
            }
            float neckHalf = ringPts.Max(p => Mathf.Abs(p.x));

            // Chest strap: from the bottom of the neck strap to the girth, lying on the body's outline.
            var Rb = ringPts[bottom];
            Rb.x = 0f;
            var d = G - Rb;
            var dn = d.normalized;
            var o = new Vector3(0f, d.z, -d.y).normalized;
            var strapPts = new List<Vector3>();
            var strapNrm = new List<Vector3>();
            for (int i = 0; i <= 10; i++)
            {
                var P = Vector3.Lerp(Rb, G, i / 10f);
                if (i > 0 && i < 10)
                {
                    var near = middle.Where(q => Mathf.Abs(Vector3.Dot(q - P, dn)) < 0.04f).ToArray();
                    if (near.Length == 0) continue;
                    P += o * (near.Max(q => Vector3.Dot(q - P, o)) + 0.01f);
                }
                strapPts.Add(P);
                strapNrm.Add(o);
            }

            var verts = new List<Vector3>();
            var uvs = new List<Vector2>();
            var straps = new List<int>();
            var rings = new List<int>();
            Ribbon(verts, uvs, straps, ringPts, ringNrm, 0.022f, 0.005f, true);
            Ribbon(verts, uvs, straps, strapPts, strapNrm, 0.026f, 0.005f, false);
            foreach (float sgn in new[] { -1f, 1f })
            {
                var E = Rb - axis * 0.3f + new Vector3(0f, 0f, 0.08f) + new Vector3(sgn * neckHalf * 0.92f, 0f, 0f);
                var from = Rb + new Vector3(sgn * 0.01f, 0f, 0f);
                var nn = new Vector3(sgn, 0f, 0f);
                var forkPts = new List<Vector3>();
                for (int i = 0; i <= 5; i++)
                {
                    var P = Vector3.Lerp(from, E, i / 5f);      // out over the side of the neck, never through it
                    var by = body.Where(q => q.x * sgn > 0f && new Vector2(q.y - P.y, q.z - P.z).magnitude < 0.06f).ToArray();
                    if (i > 0 && by.Length > 0) P.x = sgn * Mathf.Max(Mathf.Abs(P.x), by.Max(q => Mathf.Abs(q.x)) + 0.014f);
                    forkPts.Add(P);
                }
                E = forkPts[5];
                Ribbon(verts, uvs, straps, forkPts, forkPts.Select(_ => nn).ToList(), 0.018f, 0.005f, false);
                Torus(verts, uvs, rings, E + new Vector3(0f, -0.025f, 0f), nn, axis, 0.024f, 0.004f);
            }

            // Back to the coat's mesh space, with the bone weights of the nearest coat vertex on the body (never a leg's: the strap would swing with it).
            var skin = SkinMatrices(coat);
            var weights = coat.sharedMesh.boneWeights;
            var outV = new Vector3[verts.Count];
            var outW = new BoneWeight[verts.Count];
            for (int i = 0; i < verts.Count; i++)
            {
                var p = verts[i];
                int bestK = 0;
                float bestD = float.MaxValue;
                for (int k = 0; k < c.Length; k++)
                {
                    if (!isBody[k] || legs[k] >= 0.35f) continue;
                    float dd = (c[k] - p).sqrMagnitude;
                    if (dd < bestD) { bestD = dd; bestK = k; }
                }
                outV[i] = skin[bestK].inverse.MultiplyPoint3x4(W(p));
                outW[i] = weights.Length > bestK ? weights[bestK] : new BoneWeight { boneIndex0 = 0, weight0 = 1f };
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
            ShapeLikeCoat(mesh, outV, coat, null);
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
                    string key = twine ? "twine" : "hay" + (k % tints.Length);
                    if (!made.TryGetValue(key, out var v) || v == null)
                    {
                        v = new Material(m) { name = "HayWeathered_" + key };
                        Color c = twine ? new Color(0.46f, 0.39f, 0.31f) : tints[k % tints.Length];
                        if (v.HasProperty("_BaseColor")) v.SetColor("_BaseColor", c);
                        if (!twine && worn != null && v.HasProperty("_BaseMap")) v.SetTexture("_BaseMap", worn);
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
