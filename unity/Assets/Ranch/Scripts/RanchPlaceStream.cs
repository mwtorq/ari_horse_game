using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A place of the wider world whose meshes live in Resources and are loaded only while the player is near
    /// (B801: "ensure ideal memory management overall but particularly for ipad", user, Dec 23, 2026). The build
    /// (Ranch.EditorTools.RanchMemoryBuild) moves the meshes out of the scene and leaves this list of which mesh
    /// goes back on which part; RanchMemory asks it to load or let go by distance, as it does for the land.
    /// Colliders stay in the scene, so the ground and walls stay solid while the meshes are away.
    /// Walls that are meshes themselves come in with the place; their shapes are built off the main thread (RanchWallBake).
    /// </summary>
    public class RanchPlaceStream : MonoBehaviour
    {
        /// <summary>Resources path of its RanchPlaceMeshes, such as "WorldPlaces/P012".</summary>
        public string resource;
        /// <summary>The parts that get a mesh back, then the mesh colliders (walls and floors of city landmarks, B760),
        /// and which entry of the mesh list each one takes: slots holds the filters' entries, then the colliders'.</summary>
        public MeshFilter[] filters;
        public MeshCollider[] walls;
        /// <summary>A person's body parts (B803: people far away hold no mesh memory).</summary>
        public SkinnedMeshRenderer[] skins;
        public int[] slots;
        /// <summary>The place's middle and size, so its distance is known while nothing is loaded.</summary>
        public Vector3 center, size;
        /// <summary>A far building outside World/Places (the Grand Theater hall, B808): only its meshes come and go;
        /// the object itself stays switched on, because game code looks for it from anywhere.</summary>
        public bool keepActive;

        [System.NonSerialized] RanchPlaceMeshes held;
        [System.NonSerialized] ResourceRequest request;
        [System.NonSerialized] public bool missing;
        // Its pictures are on; its walls wait for their collision shapes, which are built on another thread (RanchWallBake, B2042).
        [System.NonSerialized] int[] waitFor;

        /// <summary>How many places have their meshes loaded now (for the memory log).</summary>
        public static int LoadedCount { get; private set; }

        /// <summary>Its pictures are on (its walls may still be on their way: see <see cref="Ready"/>).</summary>
        public bool Loaded => held != null;
        /// <summary>Everything is on, walls too.</summary>
        public bool Ready => held != null && waitFor == null;
        public bool Loading => request != null;

        /// <summary>Starts loading in the background; <see cref="Poll"/> puts the meshes on once they are in.</summary>
        public void Begin()
        {
            if (held != null || request != null || missing) return;
            request = Resources.LoadAsync<RanchPlaceMeshes>(resource);
        }

        /// <summary>True once everything is on. The pictures go on as soon as the file is in; walls that are meshes wait
        /// for their shapes, which are built away from the main thread, so giving the walls their meshes no longer holds
        /// the game up (B2042).</summary>
        public bool Poll()
        {
            if (held == null)
            {
                if (request == null || !request.isDone) return false;
                var set = request.asset as RanchPlaceMeshes;
                request = null;
                var wait = set != null && walls != null && walls.Length > 0
                    ? RanchWallBake.Begin(walls, set.meshes, slots, filters != null ? filters.Length : 0) : null;
                Attach(set, wait == null);
                if (held == null) return false;         // missing
                waitFor = wait;
            }
            if (waitFor != null)
            {
                if (!RanchWallBake.Ready(waitFor)) return false;
                waitFor = null;
                PutWalls(held);
            }
            return true;
        }

        /// <summary>Loads at once (start of play, fast travel): reading a request's asset finishes it now.</summary>
        public void LoadNow()
        {
            if (missing) return;
            if (held != null && waitFor == null) return;
            var set = held != null ? held : Take();
            if (set != null && walls != null && walls.Length > 0)
            {
                nowWalls.Clear(); nowMeshes.Clear();
                WallsOf(set, nowWalls, nowMeshes);
                RanchWallBake.Now(nowWalls, nowMeshes);
                nowWalls.Clear(); nowMeshes.Clear();
            }
            if (held != null) { waitFor = null; PutWalls(held); }
            else Attach(set, true);
        }

        static readonly System.Collections.Generic.List<MeshCollider> nowWalls = new System.Collections.Generic.List<MeshCollider>();
        static readonly System.Collections.Generic.List<Mesh> nowMeshes = new System.Collections.Generic.List<Mesh>();
        static readonly System.Collections.Generic.List<RanchPlaceMeshes> nowSets = new System.Collections.Generic.List<RanchPlaceMeshes>();

        /// <summary>Loads several places at once (start of play, after a jump; B2042): their files are read one after the
        /// other in the background while the first are taken, and all their walls' shapes are built together on every
        /// core, instead of one place after the other on the main thread.</summary>
        public static void LoadNow(System.Collections.Generic.List<RanchPlaceStream> places)
        {
            if (places == null || places.Count == 0) return;
            if (places.Count == 1) { if (places[0] != null) places[0].LoadNow(); return; }
            if (Application.isPlaying) foreach (var p in places) if (p != null) p.Begin();
            nowSets.Clear(); nowWalls.Clear(); nowMeshes.Clear();
            foreach (var p in places)
            {
                // Already showing and waiting for its walls: those join the batch. Else its list of meshes is taken now.
                var set = p == null || p.missing ? null : p.held != null ? (p.waitFor != null ? p.held : null) : p.Take();
                nowSets.Add(set);
                if (set != null) p.WallsOf(set, nowWalls, nowMeshes);
            }
            RanchWallBake.Now(nowWalls, nowMeshes);
            for (int i = 0; i < places.Count; i++)
            {
                var p = places[i];
                if (p == null || p.missing) continue;
                if (p.held != null) { if (p.waitFor != null) { p.waitFor = null; p.PutWalls(p.held); } continue; }
                p.Attach(nowSets[i], true);
            }
            nowSets.Clear(); nowWalls.Clear(); nowMeshes.Clear();
        }

        // Its list of meshes, for a place not yet showing: the one on its way in, finished now, or read at once.
        RanchPlaceMeshes Take()
        {
            var r = request;
            request = null;
            var set = r != null ? r.asset as RanchPlaceMeshes : null;
            return set != null ? set : Resources.Load<RanchPlaceMeshes>(resource);
        }

        // Each of its walls with the mesh it is about to take.
        void WallsOf(RanchPlaceMeshes set, System.Collections.Generic.List<MeshCollider> ws, System.Collections.Generic.List<Mesh> ms)
        {
            if (set == null || set.meshes == null || walls == null || slots == null) return;
            int nf = filters != null ? filters.Length : 0;
            for (int i = 0; i < walls.Length && nf + i < slots.Length; i++)
            {
                int s = slots[nf + i];
                if (walls[i] == null || s < 0 || s >= set.meshes.Length || set.meshes[s] == null) continue;
                ws.Add(walls[i]); ms.Add(set.meshes[s]);
            }
        }

        // Pictures and bodies go on; walls too when withWalls, else PutWalls follows once their shapes are built.
        void Attach(RanchPlaceMeshes set, bool withWalls)
        {
            if (set == null || set.meshes == null) { missing = true; Debug.LogWarning("[Ranch] place meshes missing: " + resource); return; }
            held = set;
            int nf = filters != null ? filters.Length : 0, nw = walls != null ? walls.Length : 0, ns = skins != null ? skins.Length : 0;
            int n = slots != null ? slots.Length : 0;
            for (int i = 0; i < n && i < nf + nw + ns; i++)
            {
                int s = slots[i];
                if (s < 0 || s >= set.meshes.Length) continue;
                if (i < nf) { if (filters[i] != null) filters[i].sharedMesh = set.meshes[s]; }
                else if (i < nf + nw) continue;         // walls: below
                else if (skins[i - nf - nw] != null) skins[i - nf - nw].sharedMesh = set.meshes[s];
            }
            LoadedCount++;
            if (withWalls) PutWalls(set);
        }

        // Each wall takes its mesh: its collision shape was built beforehand (RanchWallBake), or is built now.
        void PutWalls(RanchPlaceMeshes set)
        {
            if (set == null || set.meshes == null || walls == null || slots == null) return;
            int nf = filters != null ? filters.Length : 0;
            for (int i = 0; i < walls.Length && nf + i < slots.Length; i++)
            {
                int s = slots[nf + i];
                if (walls[i] == null || s < 0 || s >= set.meshes.Length) continue;
                walls[i].sharedMesh = set.meshes[s];
                RanchWallBake.Took(set.meshes[s]);
            }
        }

        /// <summary>Takes the meshes off again; RanchMemory's next tidy frees them (UnloadUnusedAssets).</summary>
        public void Release()
        {
            request = null;            // a load still running finishes with nothing holding it, and is freed with the rest
            waitFor = null;                     // walls still being built finish by themselves, and are freed with the rest
            if (held == null) return;
            if (filters != null) foreach (var f in filters) if (f != null) f.sharedMesh = null;
            if (walls != null) foreach (var w in walls) if (w != null) { RanchWallBake.Gave(w.sharedMesh); w.sharedMesh = null; }
            if (skins != null) foreach (var k in skins) if (k != null) k.sharedMesh = null;
            held = null;
            LoadedCount--;
        }
    }
}
