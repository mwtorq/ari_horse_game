using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A place of the wider world whose meshes live in Resources and are loaded only while the player is near
    /// (B801: "ensure ideal memory management overall but particularly for ipad", user, Dec 23, 2026). The build
    /// (Ranch.EditorTools.RanchMemoryBuild) moves the meshes out of the scene and leaves this list of which mesh
    /// goes back on which part; RanchMemory asks it to load or let go by distance, as it does for the land.
    /// Colliders stay in the scene, so the ground and walls stay solid while the meshes are away.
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

        /// <summary>How many places have their meshes loaded now (for the memory log).</summary>
        public static int LoadedCount { get; private set; }

        public bool Loaded => held != null;
        public bool Loading => request != null;

        /// <summary>Starts loading in the background; <see cref="Poll"/> puts the meshes on once they are in.</summary>
        public void Begin()
        {
            if (held != null || request != null || missing) return;
            request = Resources.LoadAsync<RanchPlaceMeshes>(resource);
        }

        /// <summary>True once the meshes are on.</summary>
        public bool Poll()
        {
            if (held != null) return true;
            if (request == null || !request.isDone) return false;
            var r = request;
            request = null;
            Attach(r.asset as RanchPlaceMeshes);
            return held != null;
        }

        /// <summary>Loads at once (start of play, fast travel): reading a request's asset finishes it now.</summary>
        public void LoadNow()
        {
            if (held != null || missing) return;
            var r = request;
            request = null;
            Attach(r != null ? r.asset as RanchPlaceMeshes : Resources.Load<RanchPlaceMeshes>(resource));
        }

        void Attach(RanchPlaceMeshes set)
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
                else if (i < nf + nw) { if (walls[i - nf] != null) walls[i - nf].sharedMesh = set.meshes[s]; }    // its collision shape is built now
                else if (skins[i - nf - nw] != null) skins[i - nf - nw].sharedMesh = set.meshes[s];
            }
            LoadedCount++;
        }

        /// <summary>Takes the meshes off again; RanchMemory's next tidy frees them (UnloadUnusedAssets).</summary>
        public void Release()
        {
            request = null;            // a load still running finishes with nothing holding it, and is freed with the rest
            if (held == null) return;
            if (filters != null) foreach (var f in filters) if (f != null) f.sharedMesh = null;
            if (walls != null) foreach (var w in walls) if (w != null) w.sharedMesh = null;
            if (skins != null) foreach (var k in skins) if (k != null) k.sharedMesh = null;
            held = null;
            LoadedCount--;
        }
    }
}
