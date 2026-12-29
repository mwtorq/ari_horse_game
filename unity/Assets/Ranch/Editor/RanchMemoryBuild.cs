using System;
using System.Collections.Generic;
using System.Reflection;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Memory steps of the phone and tablet build (B800-B802; user, Dec 23, 2026: "ensure ideal memory management
    /// overall but particularly for ipad"). Runs after every still, before the land streaming step:
    /// <list type="bullet">
    /// <item>B802: writes what the scene's meshes cost, by part of the world, to the build log ("[Memory]" lines).</item>
    /// <item>B800: turns static batching off. It copied every building, fence and prop into 126 combined meshes
    /// (222 MB in run 51486785699) that are never freed, whatever is out of sight; without it each model is held once.</item>
    /// <item>B801: moves the meshes of the far places (shops, landmarks, caves, farms under World/Places) into
    /// Resources/WorldPlaces, so RanchMemory loads them only near the player (Ranch.RanchPlaceStream).</item>
    /// </list>
    /// </summary>
    public static class RanchMemoryBuild
    {
        const string Folder = "Assets/Resources/WorldPlaces";

        public static void Prepare(string scenePath, string shotDir, Action<Camera, string> render)
        {
            EditorSceneManager.OpenScene(scenePath, OpenSceneMode.Single);
            Report("scene as built");
            int unbatched = StopStaticBatching();
            Debug.Log($"[Memory] static batching off: {unbatched} objects no longer copied into combined meshes");
            try { StreamPlaces(shotDir, render); }
            catch (Exception e) { Debug.LogWarning("[Memory] place streaming skipped: " + e); }
            finally { EndBatch(); }
            try { StreamFar(); }
            catch (Exception e) { Debug.LogWarning("[Memory] far building streaming skipped: " + e); }
            finally { EndBatch(); }
            try { StreamPeople(); }
            catch (Exception e) { Debug.LogWarning("[Memory] people streaming skipped: " + e); }
            finally { EndBatch(); }
            try { StreamShown(); }
            catch (Exception e) { Debug.LogWarning("[Memory] shown-only streaming skipped: " + e); }
            finally { EndBatch(); }
            var scene = EditorSceneManager.GetActiveScene();
            EditorSceneManager.MarkSceneDirty(scene);
            EditorSceneManager.SaveScene(scene);
            Report("scene as shipped");
        }

        // B1121: without batching, every CreateAsset and AddObjectToAsset below re-imported the whole place asset
        // (9,967 asset refreshes, about 17 minutes of a CI export). Between BeginBatch and EndBatch the asset
        // database holds the imports and runs them once. EndBatch also runs from Prepare's finally, so an
        // exception can't leave the database held.
        static bool batching;

        static void BeginBatch()
        {
            if (batching) return;
            AssetDatabase.StartAssetEditing();
            batching = true;
        }

        static void EndBatch()
        {
            if (!batching) return;
            batching = false;
            AssetDatabase.StopAssetEditing();
        }

        // ------------------------------------------------------------------ B800

        static int StopStaticBatching()
        {
            // The player setting too, for every platform (public in newer editors; looked up so this builds either way).
            try
            {
                var m = typeof(PlayerSettings).GetMethod("SetStaticBatchingForPlatform", BindingFlags.Public | BindingFlags.Static);
                if (m != null)
                {
                    m.Invoke(null, new object[] { BuildTarget.iOS, false });
                    m.Invoke(null, new object[] { BuildTarget.Android, false });
                    m.Invoke(null, new object[] { BuildTarget.StandaloneWindows64, false });
                }
            }
            catch (Exception e) { Debug.LogWarning("[Memory] static batching setting not changed: " + e.Message); }
            int n = 0;
            foreach (var t in AllTransforms())
            {
                var flags = GameObjectUtility.GetStaticEditorFlags(t.gameObject);
                if ((flags & StaticEditorFlags.BatchingStatic) == 0) continue;
                GameObjectUtility.SetStaticEditorFlags(t.gameObject, flags & ~StaticEditorFlags.BatchingStatic);
                n++;
            }
            return n;
        }

        // ------------------------------------------------------------------ B801

        static void StreamPlaces(string shotDir, Action<Camera, string> render)
        {
            var world = GameObject.Find("World");
            var places = world != null ? world.transform.Find("Places") : null;
            if (places == null) { Debug.LogWarning("[Memory] no World/Places: nothing streamed"); return; }

            // Which places can stream: the same ones RanchMemory switches off by distance.
            var streamable = new HashSet<Transform>();
            foreach (Transform child in places) if (Streamable(child, out _)) streamable.Add(child);
            // A collider inside such a place streams with it (a place out of reach is switched off, colliders and
            // all, B410), when its mesh is readable, so the game can build its collision shape after loading (city
            // landmarks use their picture mesh for walls, B760). A mesh any other collider uses stays in the scene.
            var colliderMeshes = new HashSet<Mesh>();
            foreach (var mc in UnityEngine.Object.FindObjectsByType<MeshCollider>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (mc.sharedMesh == null) continue;
                bool inPlace = false;
                for (var p = mc.transform; p != null; p = p.parent) if (streamable.Contains(p)) { inPlace = true; break; }
                if (!inPlace || !mc.sharedMesh.isReadable) colliderMeshes.Add(mc.sharedMesh);
            }

            if (AssetDatabase.IsValidFolder(Folder)) AssetDatabase.DeleteAsset(Folder);
            if (!AssetDatabase.IsValidFolder("Assets/Resources")) AssetDatabase.CreateFolder("Assets", "Resources");
            AssetDatabase.CreateFolder("Assets/Resources", "WorldPlaces");

            var copies = new Dictionary<Mesh, Mesh>();
            var counted = new HashSet<Mesh>();
            // Places made of the same meshes (street trees, lamp posts, fence runs) share one mesh list, as people do:
            // 10,315 places wrote 10,315 files, which took over 6 minutes of every build (B1827).
            var sets = new Dictionary<string, string>();
            long moved = 0;
            int count = 0, parts = 0, kept = 0, wallCount = 0;
            // The check place is the one with the most geometry; it is shot as built before anything moves.
            Transform check = null;
            Bounds checkBox = default;
            long checkBytes = 0;
            foreach (var child in streamable)
            {
                Streamable(child, out Bounds box);
                long g = 0;
                foreach (var f in child.GetComponentsInChildren<MeshFilter>(true)) g += Geometry(f.sharedMesh);
                if (g > checkBytes) { checkBytes = g; check = child; checkBox = box; }
            }
            if (check != null)
            {
                // The check place alone, with every other place hidden, so the three stills compare only it.
                var hidden = Isolate(places, check);
                try { Aim(checkBox.center, checkBox.size, shotDir, "memory-place-built.png", render); }
                finally { foreach (var h in hidden) h.SetActive(true); }
            }
            BeginBatch();
            foreach (Transform child in places)
            {
                if (child.GetComponent<RanchPlaceStream>() != null || !streamable.Contains(child)) continue;
                Streamable(child, out Bounds box);

                var filters = new List<MeshFilter>();
                foreach (var f in child.GetComponentsInChildren<MeshFilter>(true))
                {
                    if (f.sharedMesh == null || f.GetComponent<MeshRenderer>() == null) continue;
                    if (colliderMeshes.Contains(f.sharedMesh)) { kept++; continue; }
                    filters.Add(f);
                }
                var walls = new List<MeshCollider>();
                foreach (var mc in child.GetComponentsInChildren<MeshCollider>(true))
                    if (mc.sharedMesh != null && !colliderMeshes.Contains(mc.sharedMesh)) walls.Add(mc);
                if (filters.Count == 0 && walls.Count == 0) continue;

                // Which meshes the place uses, in the order its parts first use them, and which one each part takes.
                var used = new List<Mesh>();
                var index = new Dictionary<Mesh, int>();
                var slots = new int[filters.Count + walls.Count];
                var key = new System.Text.StringBuilder();
                for (int i = 0; i < slots.Length; i++)
                {
                    Mesh m = i < filters.Count ? filters[i].sharedMesh : walls[i - filters.Count].sharedMesh;
                    if (!index.TryGetValue(m, out int slot))
                    {
                        slot = used.Count;
                        used.Add(m);
                        index[m] = slot;
                        key.Append(m.GetInstanceID()).Append(',');
                        if (counted.Add(m)) moved += Geometry(m);
                    }
                    slots[i] = slot;
                }
                if (!sets.TryGetValue(key.ToString(), out string res))
                {
                    string name = "P" + sets.Count.ToString("000");
                    var set = ScriptableObject.CreateInstance<RanchPlaceMeshes>();
                    AssetDatabase.CreateAsset(set, Folder + "/" + name + ".asset");
                    var meshes = new List<Mesh>();
                    foreach (var m in used)
                    {
                        Mesh keep = m;
                        if (string.IsNullOrEmpty(AssetDatabase.GetAssetPath(m)))
                        {
                            // Made by the scene builders and saved inside the scene: a copy goes with the place, and
                            // without a second, CPU-side copy on the device.
                            if (!copies.TryGetValue(m, out keep))
                            {
                                keep = UnityEngine.Object.Instantiate(m);
                                keep.name = m.name;
                                if (!UsedByWall(m, walls)) NotReadable(keep);
                                AssetDatabase.AddObjectToAsset(keep, set);
                                copies[m] = keep;
                            }
                        }
                        meshes.Add(keep);
                    }
                    set.meshes = meshes.ToArray();
                    EditorUtility.SetDirty(set);
                    res = "WorldPlaces/" + name;
                    sets[key.ToString()] = res;
                }

                var ps = child.gameObject.AddComponent<RanchPlaceStream>();
                ps.resource = res;
                ps.filters = filters.ToArray();
                ps.walls = walls.ToArray();
                ps.slots = slots;
                ps.center = box.center;
                ps.size = box.size;
                foreach (var f in filters) f.sharedMesh = null;
                foreach (var mc in walls) mc.sharedMesh = null;
                count++;
                parts += filters.Count;
                wallCount += walls.Count;
            }
            EndBatch();
            AssetDatabase.SaveAssets();
            Debug.Log($"[Memory] places streamed: {count} places sharing {sets.Count} mesh lists, {parts} parts and {wallCount} mesh colliders, {counted.Count} meshes, {moved / 1048576f:0.0} MB of geometry " +
                      $"load only near the player; {kept} parts share a mesh with a collider elsewhere and stay");

            var checkPs = check != null ? check.GetComponent<RanchPlaceStream>() : null;
            if (checkPs != null) CheckStills(checkPs, shotDir, render);
        }

        /// <summary>B808: buildings that other builders put outside World/Places but far from the home ranch (the Grand
        /// Theater hall, 30 MB, sat under the Ranch root and so was always in memory). Any child of a scene root other
        /// than World whose middle is over 900 m from where the player starts gets its meshes, and readable collider
        /// meshes, streamed like a place. The object stays switched on (keepActive): game code may look for it.</summary>
        static void StreamFar()
        {
            var start = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>(FindObjectsInactive.Include);
            Vector3 home = Vector3.zero;
            bool found = start != null;
            if (found) home = start.transform.position;
            else
                foreach (var t in UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                    if (!t.name.StartsWith("World Tile") && t.terrainData != null) { home = t.transform.position + t.terrainData.size * 0.5f; found = true; break; }
            if (!found) { Debug.LogWarning("[Memory] no player or home land: far buildings not streamed"); return; }
            string folder = Folder + "/Far";
            if (!AssetDatabase.IsValidFolder(folder)) AssetDatabase.CreateFolder(Folder, "Far");
            var used = new Dictionary<Mesh, int>();       // how many colliders use each mesh, scene-wide
            foreach (var mc in UnityEngine.Object.FindObjectsByType<MeshCollider>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                if (mc.sharedMesh != null) { used.TryGetValue(mc.sharedMesh, out int k); used[mc.sharedMesh] = k + 1; }
            var copies = new Dictionary<Mesh, Mesh>();
            int count = 0;
            long moved = 0;
            BeginBatch();
            var names = new System.Text.StringBuilder();
            foreach (var root in EditorSceneManager.GetActiveScene().GetRootGameObjects())
            {
                if (root.name == "World") continue;
                foreach (Transform child in root.transform)
                {
                    if (child.GetComponentInChildren<RanchPlaceStream>(true) != null) continue;
                    if (child.GetComponentInChildren<Terrain>(true) != null) continue;
                    var rs = child.GetComponentsInChildren<MeshRenderer>(true);
                    if (rs.Length == 0) continue;
                    Bounds box = rs[0].bounds;
                    for (int i = 1; i < rs.Length; i++) box.Encapsulate(rs[i].bounds);
                    if (box.size.x > 500f || box.size.z > 500f) continue;
                    float dx = box.center.x - home.x, dz = box.center.z - home.z;
                    if (dx * dx + dz * dz < 900f * 900f) continue;

                    var walls = new List<MeshCollider>();
                    var wallMeshes = new Dictionary<Mesh, int>();
                    foreach (var mc in child.GetComponentsInChildren<MeshCollider>(true))
                    {
                        if (mc.sharedMesh == null || !mc.sharedMesh.isReadable) continue;
                        walls.Add(mc);
                        wallMeshes.TryGetValue(mc.sharedMesh, out int k); wallMeshes[mc.sharedMesh] = k + 1;
                    }
                    // A collider mesh streams only when every collider using it is inside this building.
                    walls.RemoveAll(mc => used[mc.sharedMesh] != wallMeshes[mc.sharedMesh]);
                    var filters = new List<MeshFilter>();
                    foreach (var f in child.GetComponentsInChildren<MeshFilter>(true))
                    {
                        if (f.sharedMesh == null || f.GetComponent<MeshRenderer>() == null) continue;
                        if (used.ContainsKey(f.sharedMesh) && !walls.Exists(w => w.sharedMesh == f.sharedMesh)) continue;
                        filters.Add(f);
                    }
                    long bytes = 0;
                    var seen = new HashSet<Mesh>();
                    foreach (var f in filters) if (seen.Add(f.sharedMesh)) bytes += Geometry(f.sharedMesh);
                    if (bytes < 256 * 1024) continue;        // not worth a load

                    string name = "F" + count.ToString("000");
                    var set = ScriptableObject.CreateInstance<RanchPlaceMeshes>();
                    AssetDatabase.CreateAsset(set, folder + "/" + name + ".asset");
                    var meshes = new List<Mesh>();
                    var index = new Dictionary<Mesh, int>();
                    var slots = new int[filters.Count + walls.Count];
                    for (int i = 0; i < slots.Length; i++)
                    {
                        Mesh m = i < filters.Count ? filters[i].sharedMesh : walls[i - filters.Count].sharedMesh;
                        if (!index.TryGetValue(m, out int slot))
                        {
                            Mesh keep = m;
                            if (string.IsNullOrEmpty(AssetDatabase.GetAssetPath(m)) && !copies.TryGetValue(m, out keep))
                            {
                                keep = UnityEngine.Object.Instantiate(m);
                                keep.name = m.name;
                                if (!UsedByWall(m, walls)) NotReadable(keep);
                                AssetDatabase.AddObjectToAsset(keep, set);
                                copies[m] = keep;
                            }
                            slot = meshes.Count;
                            meshes.Add(keep);
                            index[m] = slot;
                        }
                        slots[i] = slot;
                    }
                    set.meshes = meshes.ToArray();
                    EditorUtility.SetDirty(set);
                    var ps = child.gameObject.AddComponent<RanchPlaceStream>();
                    ps.resource = "WorldPlaces/Far/" + name;
                    ps.filters = filters.ToArray();
                    ps.walls = walls.ToArray();
                    ps.slots = slots;
                    ps.center = box.center;
                    ps.size = box.size;
                    ps.keepActive = true;
                    foreach (var f in filters) f.sharedMesh = null;
                    foreach (var mc in walls) mc.sharedMesh = null;
                    count++;
                    moved += bytes;
                    names.Append($" {root.name}/{child.name} ({bytes / 1048576f:0.0} MB)");
                }
            }
            EndBatch();
            AssetDatabase.SaveAssets();
            Debug.Log($"[Memory] far buildings streamed: {count}, {moved / 1048576f:0.0} MB of geometry load only near the player:{names}");
        }

        /// <summary>B803: every wandering person's body meshes go to Resources too; RanchMemory loads them within
        /// 260 m (where it switches their drawing and animation back on) and lets them go beyond. People sharing a
        /// model share one entry, so a model is freed only once all who wear it are far away.</summary>
        static void StreamPeople()
        {
            string folder = Folder + "/People";
            if (!AssetDatabase.IsValidFolder(folder)) AssetDatabase.CreateFolder(Folder, "People");
            var sets = new Dictionary<string, string>();
            var counted = new HashSet<Mesh>();
            int people = 0, made = 0;
            long moved = 0;
            BeginBatch();
            foreach (var mb in UnityEngine.Object.FindObjectsByType<MonoBehaviour>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (mb == null || mb.GetType().FullName != "People.PersonWander") continue;
                if (mb.GetComponent<RanchPlaceStream>() != null) continue;
                var skins = new List<SkinnedMeshRenderer>();
                foreach (var s in mb.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                    if (s.sharedMesh != null && !string.IsNullOrEmpty(AssetDatabase.GetAssetPath(s.sharedMesh))) skins.Add(s);
                if (skins.Count == 0) continue;
                var meshes = new List<Mesh>();
                var slots = new int[skins.Count];
                for (int i = 0; i < skins.Count; i++)
                {
                    int at = meshes.IndexOf(skins[i].sharedMesh);
                    if (at < 0) { at = meshes.Count; meshes.Add(skins[i].sharedMesh); }
                    slots[i] = at;
                    if (counted.Add(skins[i].sharedMesh)) moved += Geometry(skins[i].sharedMesh);
                }
                var key = new System.Text.StringBuilder();
                foreach (var m in meshes) key.Append(m.GetInstanceID()).Append(',');
                if (!sets.TryGetValue(key.ToString(), out string res))
                {
                    string name = "B" + made.ToString("000");
                    var set = ScriptableObject.CreateInstance<RanchPlaceMeshes>();
                    set.meshes = meshes.ToArray();
                    AssetDatabase.CreateAsset(set, folder + "/" + name + ".asset");
                    res = "WorldPlaces/People/" + name;
                    sets[key.ToString()] = res;
                    made++;
                }
                var ps = mb.gameObject.AddComponent<RanchPlaceStream>();
                ps.resource = res;
                ps.filters = new MeshFilter[0];
                ps.walls = new MeshCollider[0];
                ps.skins = skins.ToArray();
                ps.slots = slots;
                ps.center = mb.transform.position;
                foreach (var s in skins) s.sharedMesh = null;
                people++;
            }
            EndBatch();
            AssetDatabase.SaveAssets();
            Debug.Log($"[Memory] people streamed: {people} people, {made} body sets, {counted.Count} meshes, {moved / 1048576f:0.0} MB load only within 260 m");
        }

        /// <summary>B804: things that are hidden until the game shows them (the inside of the bus, with its riders)
        /// keep no meshes in the scene. Their own script loads them when it shows them and lets them go when it
        /// hides them: see CityLife.BusInside.Show. Named by type, as StreamPeople does, so this folder needs no
        /// link to theirs.</summary>
        static readonly string[] ShownOnly = { "CityLife.BusInside" };

        static void StreamShown()
        {
            string folder = Folder + "/Shown";
            if (!AssetDatabase.IsValidFolder(folder)) AssetDatabase.CreateFolder(Folder, "Shown");
            int made = 0;
            long moved = 0;
            var names = new System.Text.StringBuilder();
            BeginBatch();
            foreach (var mb in UnityEngine.Object.FindObjectsByType<MonoBehaviour>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (mb == null || Array.IndexOf(ShownOnly, mb.GetType().FullName) < 0) continue;
                if (mb.GetComponent<RanchPlaceStream>() != null) continue;
                var filters = new List<MeshFilter>();
                foreach (var f in mb.GetComponentsInChildren<MeshFilter>(true))
                    if (f.sharedMesh != null && f.GetComponent<MeshRenderer>() != null && f.GetComponent<MeshCollider>() == null
                        && !string.IsNullOrEmpty(AssetDatabase.GetAssetPath(f.sharedMesh))) filters.Add(f);
                var skins = new List<SkinnedMeshRenderer>();
                foreach (var k in mb.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                    if (k.sharedMesh != null && !string.IsNullOrEmpty(AssetDatabase.GetAssetPath(k.sharedMesh))) skins.Add(k);
                if (filters.Count + skins.Count == 0) continue;
                var meshes = new List<Mesh>();
                var slots = new int[filters.Count + skins.Count];
                for (int i = 0; i < slots.Length; i++)
                {
                    Mesh m = i < filters.Count ? filters[i].sharedMesh : skins[i - filters.Count].sharedMesh;
                    int at = meshes.IndexOf(m);
                    if (at < 0) { at = meshes.Count; meshes.Add(m); moved += Geometry(m); }
                    slots[i] = at;
                }
                string name = "S" + made.ToString("000");
                var set = ScriptableObject.CreateInstance<RanchPlaceMeshes>();
                set.meshes = meshes.ToArray();
                AssetDatabase.CreateAsset(set, folder + "/" + name + ".asset");
                var ps = mb.gameObject.AddComponent<RanchPlaceStream>();
                ps.resource = "WorldPlaces/Shown/" + name;
                ps.filters = filters.ToArray();
                ps.walls = new MeshCollider[0];
                ps.skins = skins.ToArray();
                ps.slots = slots;
                ps.center = mb.transform.position;
                foreach (var f in filters) f.sharedMesh = null;
                foreach (var k in skins) k.sharedMesh = null;
                made++;
                names.Append(' ').Append(mb.GetType().Name);
            }
            EndBatch();
            AssetDatabase.SaveAssets();
            Debug.Log($"[Memory] shown-only things streamed: {made}, {moved / 1048576f:0.0} MB of geometry load only while shown:{names}");
        }

        /// <summary>memory-place-*.png: the place with the most geometry as built, with its meshes put back from
        /// Resources (must match), and its meshes let go again before the scene is saved.</summary>
        static List<GameObject> Isolate(Transform places, Transform keep)
        {
            var hidden = new List<GameObject>();
            foreach (Transform c in places)
                if (c != keep && c.gameObject.activeSelf) { c.gameObject.SetActive(false); hidden.Add(c.gameObject); }
            return hidden;
        }

        static void CheckStills(RanchPlaceStream ps, string shotDir, Action<Camera, string> render)
        {
            var hidden = Isolate(ps.transform.parent, ps.transform);
            try
            {
                Aim(ps.center, ps.size, shotDir, "memory-place-away.png", render);
                ps.LoadNow();
                Debug.Log($"[Memory] check place {ps.name} ({ps.resource}): loaded {ps.Loaded}");
                Aim(ps.center, ps.size, shotDir, "memory-place-loaded.png", render);
                float back = Differ(shotDir, "memory-place-built.png", "memory-place-loaded.png");
                float gone = Differ(shotDir, "memory-place-built.png", "memory-place-away.png");
                // Loaded must look as built (a few hundredths of noise from the sky and grass); away must differ.
                Debug.Log($"[Memory] check stills: loaded vs built differ {back:0.000}, away vs built {gone:0.000} " +
                          (back >= 0f && back < 0.02f && gone > back ? "(place comes back as built)" : "(CHECK: place may not come back as built)"));
            }
            finally
            {
                ps.Release();
                ps.missing = false;
                foreach (var h in hidden) h.SetActive(true);
            }
        }

        /// <summary>Mean difference of two stills, 0 (same) to 1; -1 when one is missing.</summary>
        static float Differ(string dir, string a, string b)
        {
            try
            {
                string pa = System.IO.Path.Combine(dir, a), pb = System.IO.Path.Combine(dir, b);
                if (!System.IO.File.Exists(pa) || !System.IO.File.Exists(pb)) return -1f;
                var ta = new Texture2D(2, 2);
                var tb = new Texture2D(2, 2);
                ta.LoadImage(System.IO.File.ReadAllBytes(pa));
                tb.LoadImage(System.IO.File.ReadAllBytes(pb));
                if (ta.width != tb.width || ta.height != tb.height) return 1f;
                var ca = ta.GetPixels32();
                var cb = tb.GetPixels32();
                double sum = 0;
                for (int i = 0; i < ca.Length; i++)
                    sum += Mathf.Abs(ca[i].r - cb[i].r) + Mathf.Abs(ca[i].g - cb[i].g) + Mathf.Abs(ca[i].b - cb[i].b);
                UnityEngine.Object.DestroyImmediate(ta);
                UnityEngine.Object.DestroyImmediate(tb);
                return (float)(sum / (ca.Length * 3.0 * 255.0));
            }
            catch (Exception) { return -1f; }
        }

        static void Aim(Vector3 center, Vector3 size, string shotDir, string file, Action<Camera, string> render)
        {
            var cam = Camera.main;
            if (cam == null || render == null || string.IsNullOrEmpty(shotDir)) return;
            Vector3 keepPos = cam.transform.position;
            Quaternion keepRot = cam.transform.rotation;
            float dist = Mathf.Clamp(size.magnitude * 0.9f, 25f, 260f);
            cam.transform.position = center + new Vector3(0.62f, 0.42f, 0.66f).normalized * dist;
            cam.transform.LookAt(center);
            try { render(cam, System.IO.Path.Combine(shotDir, file)); }
            finally { cam.transform.SetPositionAndRotation(keepPos, keepRot); }
        }

        /// <summary>The places RanchMemory switches off by distance: no people or animals, not spread out.</summary>
        static bool Streamable(Transform child, out Bounds box)
        {
            box = default;
            if (child.GetComponentInChildren<Animator>(true) != null) return false;
            var rs = child.GetComponentsInChildren<Renderer>(true);
            if (rs.Length == 0) return false;
            box = rs[0].bounds;
            for (int i = 1; i < rs.Length; i++) box.Encapsulate(rs[i].bounds);
            return box.size.x <= 500f && box.size.z <= 500f;
        }

        static bool UsedByWall(Mesh m, List<MeshCollider> walls)
        {
            foreach (var w in walls) if (w.sharedMesh == m) return true;
            return false;
        }

        static void NotReadable(Mesh m)
        {
            var so = new SerializedObject(m);
            var p = so.FindProperty("m_IsReadable");
            if (p == null) return;
            p.boolValue = false;
            so.ApplyModifiedPropertiesWithoutUndo();
        }

        // ------------------------------------------------------------------ B802

        /// <summary>One copy of a mesh's vertex and index data, as the graphics chip holds it.</summary>
        static long Geometry(Mesh m)
        {
            if (m == null) return 0;
            long b = 0;
            try
            {
                for (int s = 0; s < m.vertexBufferCount; s++) b += (long)m.vertexCount * m.GetVertexBufferStride(s);
                int idx = m.indexFormat == UnityEngine.Rendering.IndexFormat.UInt32 ? 4 : 2;
                for (int i = 0; i < m.subMeshCount; i++) b += (long)m.GetIndexCount(i) * idx;
                b += BlendShapeBytes(m);
            }
            catch (Exception) { }
            return b;
        }

        /// <summary>Blend shapes keep only the vertices a shape moves (40 bytes each: index, position, normal,
        /// tangent). Counted exactly; the editor can read any mesh.</summary>
        static long BlendShapeBytes(Mesh m)
        {
            if (m.blendShapeCount == 0) return 0;
            // The editor can read every mesh, readable or not; only the player can't.
            long b = 0;
            var dv = new Vector3[m.vertexCount];
            var dn = new Vector3[m.vertexCount];
            var dt = new Vector3[m.vertexCount];
            for (int s = 0; s < m.blendShapeCount; s++)
                for (int f = 0; f < m.GetBlendShapeFrameCount(s); f++)
                {
                    m.GetBlendShapeFrameVertices(s, f, dv, dn, dt);
                    for (int v = 0; v < dv.Length; v++)
                        if (dv[v].sqrMagnitude > 0f || dn[v].sqrMagnitude > 0f || dt[v].sqrMagnitude > 0f) b += 40;
                }
            return b;
        }

        static IEnumerable<Transform> AllTransforms()
        {
            var scene = EditorSceneManager.GetActiveScene();
            foreach (var root in scene.GetRootGameObjects())
                foreach (var t in root.GetComponentsInChildren<Transform>(true))
                    yield return t;
        }

        static string Part(Transform t)
        {
            var chain = new List<Transform>();
            for (var p = t; p != null; p = p.parent) chain.Add(p);
            chain.Reverse();
            string root = chain[0].name;
            if (chain.Count < 2) return root;
            if (root == "World" && chain[1].name == "Places" && chain.Count >= 3) return "World/Places/" + chain[2].name;
            return root + "/" + chain[1].name;
        }

        /// <summary>Meshes in the scene by part of the world: each mesh counted once, under the first part found
        /// using it, plus how much of it is readable (a readable mesh keeps a second copy in CPU memory on the device).</summary>
        static void Report(string label)
        {
            try
            {
                var seen = new HashSet<Mesh>();
                var byPart = new Dictionary<string, long>();
                long total = 0, readable = 0, colliders = 0, skinned = 0;
                int readableCount = 0;
                var biggest = new List<KeyValuePair<string, long>>();
                void Add(Mesh m, Transform t, ref long kind)
                {
                    if (m == null || !seen.Add(m)) return;
                    long g = Geometry(m);
                    total += g;
                    kind += g;
                    if (m.isReadable) { readable += g; readableCount++; }
                    biggest.Add(new KeyValuePair<string, long>($"{m.name} ({m.vertexCount} vertices, {m.blendShapeCount} shapes)", g));
                    string k = Part(t);
                    byPart.TryGetValue(k, out long v);
                    byPart[k] = v + g;
                }
                long none = 0;
                foreach (var t in AllTransforms())
                {
                    var f = t.GetComponent<MeshFilter>();
                    if (f != null) Add(f.sharedMesh, t, ref none);
                    var s = t.GetComponent<SkinnedMeshRenderer>();
                    if (s != null) Add(s.sharedMesh, t, ref skinned);
                    var c = t.GetComponent<MeshCollider>();
                    if (c != null) Add(c.sharedMesh, t, ref colliders);
                }
                // Places add up under "World/Places"; the 15 largest are listed by name.
                long placesTotal = 0;
                var places = new List<KeyValuePair<string, long>>();
                var rows = new List<KeyValuePair<string, long>>();
                foreach (var kv in byPart)
                {
                    if (kv.Key.StartsWith("World/Places/", StringComparison.Ordinal)) { placesTotal += kv.Value; places.Add(kv); }
                    else rows.Add(kv);
                }
                rows.Add(new KeyValuePair<string, long>("World/Places (all " + places.Count + ")", placesTotal));
                rows.Sort((x, y) => y.Value.CompareTo(x.Value));
                places.Sort((x, y) => y.Value.CompareTo(x.Value));
                var sb = new System.Text.StringBuilder();
                sb.Append($"[Memory] meshes, {label}: {seen.Count} meshes, {total / 1048576f:0} MB of geometry (skinned {skinned / 1048576f:0}, " +
                          $"collider-only {colliders / 1048576f:0}); readable {readableCount} meshes, {readable / 1048576f:0} MB kept twice on the device");
                for (int i = 0; i < Mathf.Min(24, rows.Count); i++) sb.Append($"\n[Memory]    {rows[i].Value / 1048576f:0.0} MB  {rows[i].Key}");
                for (int i = 0; i < Mathf.Min(15, places.Count); i++) sb.Append($"\n[Memory]      place {places[i].Value / 1048576f:0.0} MB  {places[i].Key}");
                biggest.Sort((x, y) => y.Value.CompareTo(x.Value));
                for (int i = 0; i < Mathf.Min(10, biggest.Count); i++) sb.Append($"\n[Memory]      mesh {biggest[i].Value / 1048576f:0.0} MB  {biggest[i].Key}");
                Debug.Log(sb.ToString());
            }
            catch (Exception e) { Debug.LogWarning("[Memory] mesh report failed: " + e.Message); }
        }
    }
}
