using System.Collections.Generic;
using Unity.Collections;
using Unity.Jobs;
using UnityEngine;

#pragma warning disable 618     // BakeMesh(int, bool) and GetInstanceID still work in Unity 6.3 (with a warning); later versions take only GetEntityId()

namespace Ranch
{
    /// <summary>
    /// Builds the collision shapes of streamed walls away from the main thread (B2042; user, Jan 1, 2027: "Android 3736 is
    /// unplayable because frames/sec is unstable and keeps going low", with 34 of 79 ms a picture in scripts' Update).
    /// A city landmark's walls are mesh colliders, and their meshes come in from Resources as the player nears
    /// (RanchPlaceStream). Unity builds a mesh collider's shape the moment it is given its mesh, on the main thread: for a
    /// landmark that is tens of thousands of triangles, so every building that streamed in held the game up. Here the shape
    /// is built first, on a worker thread (Physics.BakeMesh), and the place is given its meshes once it is ready, which then
    /// takes no time. Places that must be in at once (start of play, after a jump) build theirs on every core together.
    /// The same on iPhone, iPad, Android and Windows.
    /// </summary>
    public static class RanchWallBake
    {
        /// <summary>A wall smaller than this is built where it always was: that takes less time than handing it over.</summary>
        const int LeastPoints = 400;

        // Unity uses a shape built beforehand only when it was built with the wall's own settings. BakeMesh builds with the
        // standard ones, which every wall in the game has; a wall set up otherwise is left to be built where it stands.
        const MeshColliderCookingOptions Standard = MeshColliderCookingOptions.CookForFasterSimulation | MeshColliderCookingOptions.EnableMeshCleaning
            | MeshColliderCookingOptions.WeldColocatedVertices | MeshColliderCookingOptions.UseFastMidphase;

        struct One : IJob
        {
            public int mesh, convex;
            public void Execute() { Physics.BakeMesh(mesh, convex != 0); }
        }

        struct Many : IJobParallelFor
        {
            [ReadOnly] public NativeArray<int> mesh, convex;
            public void Execute(int i) { Physics.BakeMesh(mesh[i], convex[i] != 0); }
        }

        class Entry
        {
            public Mesh mesh;               // held, so the mesh is never let go of while a worker reads it
            public int id, convex;
            public JobHandle handle;
            public bool started;
        }

        // A mesh is never built on two threads at once (Unity's rule), and never while a wall made from it stands:
        // every mesh on a lane is listed here by its id, and a place waits for the ones it needs.
        static readonly Dictionary<int, Entry> inFlight = new Dictionary<int, Entry>();
        static readonly List<Entry> lane = new List<Entry>();              // waiting and running, oldest first
        static readonly Dictionary<int, int> users = new Dictionary<int, int>();   // walls in the world made from the mesh now
        static int running;

        /// <summary>How many walls are built at a time; the other cores stay free for the game's own work.</summary>
        static int Lanes => SystemInfo.processorCount >= 6 ? 2 : 1;

        /// <summary>How many wall shapes have been built off the main thread, and how many at once after a jump (for the Memory page).</summary>
        public static int Built { get; private set; }
        public static int BuiltAtOnce { get; private set; }

        static bool Worth(MeshCollider w, Mesh m) => m != null && m.vertexCount >= LeastPoints && m.isReadable && w.cookingOptions == Standard;

        /// <summary>Hands the walls of a place whose meshes have just come in to the lanes. Returns the meshes the place
        /// must wait for, or null when it can take its meshes now.</summary>
        public static int[] Begin(MeshCollider[] walls, Mesh[] meshes, int[] slots, int first)
        {
            if (walls == null || meshes == null || slots == null || !Application.isPlaying) return null;
            List<int> wait = null;
            for (int i = 0; i < walls.Length && first + i < slots.Length; i++)
            {
                var w = walls[i];
                int s = slots[first + i];
                if (w == null || s < 0 || s >= meshes.Length) continue;
                var m = meshes[s];
                if (m == null) continue;
                int id = m.GetInstanceID();
                if (!inFlight.ContainsKey(id))
                {
                    if (!Worth(w, m)) continue;
                    if (users.TryGetValue(id, out int n) && n > 0) continue;        // a wall made from it stands: its shape is there already
                    var e = new Entry { mesh = m, id = id, convex = w.convex ? 1 : 0 };
                    inFlight[id] = e;
                    lane.Add(e);
                }
                if (wait == null) wait = new List<int>();
                if (!wait.Contains(id)) wait.Add(id);
            }
            if (wait == null) return null;
            Pump();
            return wait.ToArray();
        }

        /// <summary>True once none of these meshes is on a lane any more.</summary>
        public static bool Ready(int[] ids)
        {
            Pump();
            if (ids != null) foreach (int id in ids) if (inFlight.ContainsKey(id)) return false;
            return true;
        }

        /// <summary>Takes finished walls off the lanes and starts the next ones. Cheap; called on every look at the places.</summary>
        public static void Pump()
        {
            for (int i = lane.Count - 1; i >= 0; i--)
            {
                var e = lane[i];
                if (!e.started || !e.handle.IsCompleted) continue;
                e.handle.Complete();
                lane.RemoveAt(i);
                inFlight.Remove(e.id);
                running--;
                Built++;
            }
            bool kicked = false;
            for (int i = 0; i < lane.Count && running < Lanes; i++)
            {
                var e = lane[i];
                if (e.started) continue;
                if (e.mesh == null) { lane.RemoveAt(i); inFlight.Remove(e.id); i--; continue; }     // gone meanwhile
                try
                {
                    e.handle = new One { mesh = e.id, convex = e.convex }.Schedule();
                    e.started = true;
                    running++;
                    kicked = true;
                }
                catch (System.Exception)
                {
                    // No worker to be had: the wall is built the old way, when the place takes its mesh.
                    lane.RemoveAt(i); inFlight.Remove(e.id); i--;
                }
            }
            if (kicked) JobHandle.ScheduleBatchedJobs();
        }

        static readonly List<int> nowIds = new List<int>(), nowConvex = new List<int>();
        static readonly HashSet<int> nowSeen = new HashSet<int>();

        /// <summary>For places that must be in at once (start of play, after a jump, a place walked up to before it was in):
        /// builds all their walls now, on every core together, so the wait is a fraction of one core's. The lists run in step:
        /// each wall and the mesh it is about to take.</summary>
        public static void Now(List<MeshCollider> walls, List<Mesh> meshes)
        {
            if (walls == null || meshes == null || !Application.isPlaying) return;      // the build's own checks keep to the plain way
            nowIds.Clear(); nowConvex.Clear(); nowSeen.Clear();
            for (int i = 0; i < walls.Count && i < meshes.Count; i++)
            {
                var w = walls[i];
                var m = meshes[i];
                if (w == null || m == null) continue;
                int id = m.GetInstanceID();
                if (!nowSeen.Add(id)) continue;
                if (inFlight.TryGetValue(id, out var e))
                {
                    // On a lane already: a running one is waited for, one not yet started joins this batch.
                    lane.Remove(e);
                    inFlight.Remove(id);
                    if (e.started) { e.handle.Complete(); running--; Built++; continue; }
                }
                if (!Worth(w, m)) continue;
                if (users.TryGetValue(id, out int n) && n > 0) continue;
                nowIds.Add(id); nowConvex.Add(w.convex ? 1 : 0);
            }
            if (nowIds.Count < 2) return;          // one wall alone is built just as fast where it stands
            NativeArray<int> a = default, b = default;
            try
            {
                a = new NativeArray<int>(nowIds.Count, Allocator.TempJob);
                b = new NativeArray<int>(nowIds.Count, Allocator.TempJob);
                for (int i = 0; i < nowIds.Count; i++) { a[i] = nowIds[i]; b[i] = nowConvex[i]; }
                new Many { mesh = a, convex = b }.Schedule(nowIds.Count, 1).Complete();
                BuiltAtOnce += nowIds.Count;
            }
            catch (System.Exception e) { Debug.LogWarning("[Ranch] walls built the old way: " + e.GetType().Name); }
            finally
            {
                if (a.IsCreated) a.Dispose();
                if (b.IsCreated) b.Dispose();
            }
        }

        /// <summary>A wall has taken this mesh (its shape stands in the world now).</summary>
        public static void Took(Mesh m)
        {
            if (m == null) return;
            int id = m.GetInstanceID();
            users.TryGetValue(id, out int n);
            users[id] = n + 1;
        }

        /// <summary>A wall has given this mesh back.</summary>
        public static void Gave(Mesh m)
        {
            if (m == null) return;
            int id = m.GetInstanceID();
            if (!users.TryGetValue(id, out int n)) return;
            if (n <= 1) users.Remove(id); else users[id] = n - 1;
        }

        /// <summary>A freshly loaded world: the walls of the old one went with it.</summary>
        public static void Fresh() { users.Clear(); }
    }
}
