using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A wing of four more stalls you can add to the home barn (B1852; user, Dec 28, 2026: "how do you expand your barn (# of
    /// stalls)?", "yes", "1500/2000"). Mark sells both. Until it is yours the wing's building, stalls and gates are switched off.
    /// Set up by RanchSceneBuilder.Wings.cs under the barn; the model is Tools/blender/build_barn_wing.py.
    /// </summary>
    [DefaultExecutionOrder(-150)]                 // the stalls are there before the horses look for theirs
    public class RanchWing : MonoBehaviour
    {
        public const string First = "barn_wing1", Second = "barn_wing2";

        public int number = 1;
        [Tooltip("The building with its stalls, shown once the wing is yours.")]
        public GameObject built;
        [Tooltip("Half the row's length, and how far the stalls and then the walk reach out from the back wall.")]
        public float half = 7.94f, depth = 3.3f, walk = 2.5f;
        [Tooltip("The way horses walk here from the pasture, to the end of the covered walk. In the barn's own space.")]
        public Vector3[] way = new Vector3[0];
        [Tooltip("The way in from behind the barn.")]
        public Vector3[] behind = new Vector3[0];

        [Tooltip("The way from the barn's aisle out of the back door to this wing (B1854), or none. In the barn's own space.")]
        public Vector3[] backWay = new Vector3[0];
        [Tooltip("The paved walk from the back door, in the wing's own space (x, z).")]
        public Rect path;
        [Tooltip("The barn with and without its back door, the same number of each: the mesh shown, and the one you bump into.")]
        public MeshFilter[] barns = new MeshFilter[0];
        public Mesh[] shut = new Mesh[0], open = new Mesh[0];
        public Collider[] shutBody = new Collider[0], openBody = new Collider[0];

        [Tooltip("The sections of the old field fence in front of these stalls: they come down when the wing goes up (B1857).")]
        public GameObject[] fence = new GameObject[0];
        [Tooltip("That fence's end post, and where it stands with and without those sections. In its parent's space.")]
        public Transform fenceEnd;
        public Vector3 endWhole, endCut;
        [Tooltip("The repair of that fence, and where you can work on it with and without those sections.")]
        public RanchRepairSpot fenceRepair;
        public Vector3[] repairWhole = new Vector3[0], repairCut = new Vector3[0];

        static readonly List<RanchWing> wings = new List<RanchWing>();
        float lookAt, grassAt;

        /// <summary>The wing you could still buy, or null when you have both.</summary>
        public static string Next => RanchWallet.Count(First) == 0 ? First : RanchWallet.Count(Second) == 0 ? Second : null;

        public string Item => number == 1 ? First : Second;
        public bool Owned => RanchWallet.Count(Item) > 0;
        public bool Up => built != null && built.activeSelf;

        void Awake() { wings.Add(this); Look(); }
        void OnDestroy() { wings.Remove(this); }

        void Update()
        {
            if (Time.unscaledTime < lookAt) return;
            lookAt = Time.unscaledTime + 0.5f;
            Look();
            if (Up && Time.unscaledTime > grassAt) { grassAt = Time.unscaledTime + 60f; ClearGrass(); }
        }

        void Look()
        {
            BackDoor();
            if (built == null || built.activeSelf == Owned) return;
            built.SetActive(Owned);
            BackDoor();
            OpenFront(Up);
            RanchStall.Forget();
            if (Up) MakeRoom();
        }

        /// <summary>No grass through the floor. The lawn is only cut out once the wing stands there, and again if a mowed
        /// patch has grown back.</summary>
        void ClearGrass()
        {
            foreach (var t in Terrain.activeTerrains)
            {
                var td = t.terrainData;
                Vector3 at = transform.position - t.transform.position;
                if (td == null || td.detailPrototypes.Length == 0 || at.x < 0f || at.z < 0f || at.x > td.size.x || at.z > td.size.z) continue;
                int n = td.detailResolution;
                float cx = td.size.x / n, cz = td.size.z / n, reach = half + depth + walk;
                int x0 = Mathf.Clamp((int)((at.x - reach) / cx), 0, n - 1), x1 = Mathf.Clamp((int)((at.x + reach) / cx), 0, n - 1);
                int z0 = Mathf.Clamp((int)((at.z - reach) / cz), 0, n - 1), z1 = Mathf.Clamp((int)((at.z + reach) / cz), 0, n - 1);
                for (int l = 0; l < td.detailPrototypes.Length; l++)
                {
                    var d = td.GetDetailLayer(x0, z0, x1 - x0 + 1, z1 - z0 + 1, l);
                    bool cut = false;
                    for (int r = 0; r <= z1 - z0; r++)
                        for (int c = 0; c <= x1 - x0; c++)
                            if (d[r, c] != 0 && Covers(new Vector3(t.transform.position.x + (x0 + c + 0.5f) * cx, transform.position.y, t.transform.position.z + (z0 + r + 0.5f) * cz), 0.35f)) { d[r, c] = 0; cut = true; }
                    if (cut) td.SetDetailLayer(x0, z0, l, d);
                }
            }
        }

        /// <summary>The barn has its back door while this wing stands (B1854; user, Dec 28, 2026: "back door out of barn to access the
        /// second wing?").</summary>
        void BackDoor()
        {
            bool on = Up;
            for (int i = 0; i < barns.Length; i++)
            {
                if (barns[i] == null) continue;
                if (barns[i].sharedMesh == (on ? shut[i] : open[i])) barns[i].sharedMesh = on ? open[i] : shut[i];
                if (shutBody[i].enabled == on) shutBody[i].enabled = !on;
                if (openBody[i].enabled != on) openBody[i].enabled = on;
            }
        }

        /// <summary>Takes down the stretch of field fence in front of the stalls, or puts it back (B1857; user, Dec 28, 2026: "fence
        /// in front of stalls?"). The end post moves to where the fence stops now.</summary>
        public void OpenFront(bool open)
        {
            foreach (var g in fence) if (g != null) g.SetActive(!open);
            if (fenceEnd != null) fenceEnd.localPosition = open ? endCut : endWhole;
            if (fenceRepair != null) fenceRepair.points = open ? repairCut : repairWhole;
        }

        /// <summary>A loose horse standing where the wing goes up steps out in front of it.</summary>
        void MakeRoom()
        {
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                if (h != null && h.StallNumber == 0 && !h.Ridden && Covers(h.transform.position))
                    h.PlaceAt(transform.TransformPoint(new Vector3(0f, 0.2f, depth + walk + 2.5f)));
        }

        /// <summary>True for a point in the wing, its covered walk and the walk from the barn included.</summary>
        public bool Covers(Vector3 p, float margin = 0f)
        {
            Vector3 l = transform.InverseTransformPoint(p);
            if (Mathf.Abs(l.y) > 3f) return false;
            if (path.width > 0f && l.x > path.xMin - margin && l.x < path.xMax + margin && l.z > path.yMin && l.z < path.yMax) return true;
            return Mathf.Abs(l.x) < half + margin && l.z > -margin && l.z < depth + walk + margin;
        }

        /// <summary>True for a point in the row of stalls.</summary>
        public bool InRow(Vector3 p) { Vector3 l = transform.InverseTransformPoint(p); return Mathf.Abs(l.x) < half && l.z > 0f && l.z < depth + 0.1f; }

        /// <summary>The wing that stands over this point, or null.</summary>
        public static RanchWing At(Vector3 p, float margin = 0f)
        {
            foreach (var w in wings) if (w != null && w.Up && w.Covers(p, margin)) return w;
            return null;
        }

        /// <summary>Where the way from the pasture ends: the near end of the covered walk.</summary>
        public Vector3 Mouth => way.Length > 0 ? World(way[way.Length - 1]) : transform.position;

        Vector3 World(Vector3 inBarn) => transform.parent != null ? transform.parent.TransformPoint(inBarn) : inBarn;

        /// <summary>The points to walk from there to the covered walk.</summary>
        public void WayIn(Vector3 from, List<Vector3> points)
        {
            Vector3 l = transform.parent != null ? transform.parent.InverseTransformPoint(from) : from;
            if (l.z < -3f && l.x > 0f && behind.Length > 0) { foreach (var p in behind) points.Add(World(p)); return; }
            if (number == 1 && l.x < -5f && l.z < 8f) points.Add(World(new Vector3(-10.5f, 0f, 11.5f)));      // round the front corner of the barn
            if (points.Count > 0 && number == 1) l = transform.parent.InverseTransformPoint(points[points.Count - 1]);
            int first = 0;
            float near = float.MaxValue;
            for (int i = 0; i < way.Length; i++)
            {
                float d = (way[i].x - l.x) * (way[i].x - l.x) + (way[i].z - l.z) * (way[i].z - l.z);
                if (d < near) { near = d; first = i; }
            }
            for (int i = first; i < way.Length; i++) points.Add(World(way[i]));
        }

        /// <summary>The points through the barn's back door, from the aisle to the wing, or the other way.</summary>
        public void WayThrough(bool toWing, List<Vector3> points)
        {
            for (int i = 0; i < backWay.Length; i++) points.Add(World(backWay[toWing ? i : backWay.Length - 1 - i]));
        }

        /// <summary>The points from the covered walk back to the pasture side.</summary>
        public void WayOut(List<Vector3> points) { for (int i = way.Length - 1; i >= 0; i--) points.Add(World(way[i])); }
    }
}
