using System.Collections.Generic;
using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// Finds the surface under a point. Order: a SurfaceTag on what was hit (including water and mud triggers),
    /// the strongest terrain texture layer at that spot, the material of the mesh face that was hit, the object's
    /// name, then the zone default (for example sand on a beach), then dirt.
    /// </summary>
    public static class SurfaceProbe
    {
        public static Surface Default = Surface.Dirt;
        static readonly RaycastHit[] hits = new RaycastHit[8];
        static readonly Dictionary<TerrainData, Surface[]> terrainLayers = new Dictionary<TerrainData, Surface[]>();
        static readonly Dictionary<Collider, Surface> colliderCache = new Dictionary<Collider, Surface>();

        /// <summary>Ground surface below <paramref name="point"/>, looking up to <paramref name="above"/> m above and 2 m below.</summary>
        /// <summary>Open water that has no collider (the world's sea, B515): set by World.WorldTown at build time.</summary>
        public static System.Func<Vector3, bool> InWater;

        public static Surface At(Vector3 point, float above = 0.6f)
        {
            if (InWater != null && InWater(point)) return Surface.Water;
            Vector3 from = point + Vector3.up * above;
            int n = Physics.RaycastNonAlloc(from, Vector3.down, hits, above + 2f, ~0, QueryTriggerInteraction.Collide);
            if (n == 0) return AmbientDirector.ZoneSurfaceOr(Default);

            // Nearest solid hit, plus any tagged trigger (water, mud) the ray passed through on the way down to it.
            int solid = -1;
            float best = float.MaxValue;
            for (int i = 0; i < n; i++)
                if (!hits[i].collider.isTrigger && hits[i].distance < best && !IsCharacter(hits[i].collider))
                { best = hits[i].distance; solid = i; }
            for (int i = 0; i < n; i++)
            {
                var c = hits[i].collider;
                if (!c.isTrigger || hits[i].distance > best + 0.05f) continue;
                var tag = c.GetComponentInParent<SurfaceTag>();
                if (tag != null) return tag.surface;
            }
            if (solid < 0) return AmbientDirector.ZoneSurfaceOr(Default);
            return FromHit(hits[solid]);
        }

        static bool IsCharacter(Collider c) => c is CharacterController;

        public static Surface FromHit(RaycastHit hit)
        {
            var col = hit.collider;
            var tag = col.GetComponentInParent<SurfaceTag>();
            if (tag != null) return tag.surface;

            if (col is TerrainCollider tc && tc.terrainData != null)
                return FromTerrain(col.GetComponent<Terrain>(), tc.terrainData, hit.point);

            if (col is MeshCollider mc && mc.sharedMesh != null && hit.triangleIndex >= 0)
            {
                var r = col.GetComponent<Renderer>();
                if (r != null && TryFromSubmesh(mc.sharedMesh, r.sharedMaterials, hit.triangleIndex, out var s)) return s;
            }

            if (colliderCache.TryGetValue(col, out var cached)) return cached;
            Surface result = AmbientDirector.ZoneSurfaceOr(Default);
            bool found = false;
            var rend = col.GetComponent<Renderer>();
            if (rend == null) rend = col.GetComponentInParent<Renderer>();
            if (rend != null)
                foreach (var m in rend.sharedMaterials)
                    if (m != null && (SurfaceRules.TryFromName(m.name, out result) ||
                                      (m.mainTexture != null && SurfaceRules.TryFromName(m.mainTexture.name, out result))))
                    { found = true; break; }
            for (var t = col.transform; !found && t != null; t = t.parent)
                found = SurfaceRules.TryFromName(t.name, out result);
            if (!found) result = AmbientDirector.ZoneSurfaceOr(Default);
            colliderCache[col] = result;
            return result;
        }

        static bool TryFromSubmesh(Mesh mesh, Material[] mats, int triangle, out Surface s)
        {
            s = Default;
            if (mats == null || mats.Length == 0) return false;
            int index = triangle * 3;
            for (int i = 0; i < mesh.subMeshCount && i < mats.Length; i++)
            {
                var d = mesh.GetSubMesh(i);
                if (index >= d.indexStart && index < d.indexStart + d.indexCount)
                {
                    var m = mats[i];
                    if (m == null) return false;
                    return SurfaceRules.TryFromName(m.name, out s) ||
                           (m.mainTexture != null && SurfaceRules.TryFromName(m.mainTexture.name, out s));
                }
            }
            return false;
        }

        static Surface FromTerrain(Terrain terrain, TerrainData td, Vector3 world)
        {
            if (!terrainLayers.TryGetValue(td, out var map))
            {
                var layers = td.terrainLayers;
                map = new Surface[layers?.Length ?? 0];
                for (int i = 0; i < map.Length; i++)
                {
                    var l = layers[i];
                    if (l == null) { map[i] = Default; continue; }
                    // Layer asset name first ("Layer_path"), then its texture ("terrain_path_diff").
                    if (!SurfaceRules.TryFromName(l.name, out map[i]) &&
                        !(l.diffuseTexture != null && SurfaceRules.TryFromName(l.diffuseTexture.name, out map[i])))
                        map[i] = Default;
                }
                terrainLayers[td] = map;
            }
            if (map.Length == 0) return Default;
            if (map.Length == 1 || terrain == null) return map[0];

            Vector3 local = world - terrain.transform.position;
            int x = Mathf.Clamp(Mathf.FloorToInt(local.x / td.size.x * td.alphamapWidth), 0, td.alphamapWidth - 1);
            int z = Mathf.Clamp(Mathf.FloorToInt(local.z / td.size.z * td.alphamapHeight), 0, td.alphamapHeight - 1);
            float[,,] a = td.GetAlphamaps(x, z, 1, 1);
            int bestLayer = 0;
            float bestWeight = -1f;
            for (int i = 0; i < map.Length && i < a.GetLength(2); i++)
                if (a[0, 0, i] > bestWeight) { bestWeight = a[0, 0, i]; bestLayer = i; }
            return map[bestLayer];
        }

        /// <summary>Forget cached lookups, for example after the world streams in a new tile.</summary>
        public static void ClearCache() { terrainLayers.Clear(); colliderCache.Clear(); }
    }
}
