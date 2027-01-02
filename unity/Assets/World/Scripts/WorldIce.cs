using UnityEngine;

namespace World
{
    /// <summary>
    /// A pond or lake that freezes over in winter (B759): WorldTown puts this on each pond's water surface and gives
    /// it the water and ice materials. Running rivers and brooks keep flowing, and the desert oasis and the canyon
    /// pools never freeze. Horses can still drink here (they break the ice): WorldSea's depth is not changed.
    /// </summary>
    public class WorldIce : MonoBehaviour
    {
        public Material water;
        public Material ice;
        /// <summary>The water lilies on this pond, gone while it is frozen (B1984).</summary>
        public Renderer[] lilies;
        float nextCheck;
        bool frozen;
        MeshCollider sheet;

        /// <summary>True while the pond is iced over (winter).</summary>
        public bool Frozen => frozen;

        void Update()
        {
            if (Time.unscaledTime < nextCheck) return;
            nextCheck = Time.unscaledTime + 2f;
            Set(global::Rider.Seasons.Now == global::Rider.Seasons.Season.Winter);
        }

        /// <summary>Shows the ice (true) or the open water (false).</summary>
        public void Set(bool freeze)
        {
            if (freeze == frozen && nextCheck > 0f) return;
            frozen = freeze;
            var mr = GetComponent<MeshRenderer>();
            var m = freeze ? ice : water;
            if (mr != null && m != null && mr.sharedMaterial != m) mr.sharedMaterial = m;
            if (lilies != null)
                foreach (var l in lilies) if (l != null) l.enabled = !freeze;
            // Frozen, the pond bears weight: people and horses walk out on the ice (and slide on it, Rider.Footing),
            // where open water has them wade or swim (B1221, B1222). The sheet is the pond's own surface, both faces.
            if (freeze && sheet == null) sheet = MakeSheet();
            if (sheet != null) sheet.enabled = freeze;
        }

        MeshCollider MakeSheet()
        {
            var mf = GetComponent<MeshFilter>();
            if (mf == null || mf.sharedMesh == null || !mf.sharedMesh.isReadable) return null;
            var src = mf.sharedMesh;
            var tris = src.triangles;
            var both = new int[tris.Length * 2];
            for (int i = 0; i < tris.Length; i += 3)
            {
                both[i] = tris[i]; both[i + 1] = tris[i + 1]; both[i + 2] = tris[i + 2];
                both[tris.Length + i] = tris[i]; both[tris.Length + i + 1] = tris[i + 2]; both[tris.Length + i + 2] = tris[i + 1];
            }
            var mesh = new Mesh { name = src.name + "_Ice" };
            mesh.indexFormat = src.indexFormat;
            mesh.vertices = src.vertices;
            mesh.triangles = both;
            var mc = gameObject.AddComponent<MeshCollider>();
            mc.sharedMesh = mesh;
            return mc;
        }

        /// <summary>Freezes or thaws every pond at once (the editor's winter stills).</summary>
        public static void SetAll(bool freeze)
        {
            foreach (var w in FindObjectsByType<WorldIce>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                w.nextCheck = 0f;
                w.frozen = !freeze;
                w.Set(freeze);
            }
        }
    }
}
