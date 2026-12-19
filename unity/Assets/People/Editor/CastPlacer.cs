using System;
using System.IO;
using UnityEditor;
using UnityEngine;

namespace People.EditorTools
{
    /// <summary>
    /// Places the people who live away from the ranch and town (farm owners, show hosts) at their spots on the
    /// world map, from Data/cast_spots.json. Spots are world coordinates (same frame as the world's props.json);
    /// each person is dropped onto whatever collider is below (terrain or floor) and given a PersonWander radius.
    /// Entries whose place is "ranch" (the stablehands) are skipped here: the ranch scene places those.
    /// Call after the world and ranch geometry exist:  People.EditorTools.CastPlacer.PlaceWorldCast(parent)
    /// </summary>
    public static class CastPlacer
    {
        const string SpotsFile = PeopleBuilder.Root + "/Data/cast_spots.json";

        [Serializable] public class Spot { public string prefab, place; public float x, z, yaw, wander; }
        [Serializable] class SpotFile { public Spot[] spots; }

        /// <summary>All spots, including the ranch ones (x/z unused for those), for callers that place people themselves.</summary>
        public static Spot[] Spots()
        {
            var path = Path.GetFullPath(SpotsFile);
            if (!File.Exists(path)) { Debug.LogWarning("[People] no cast_spots.json"); return new Spot[0]; }
            return JsonUtility.FromJson<SpotFile>(File.ReadAllText(path)).spots ?? new Spot[0];
        }

        public static int PlaceWorldCast(Transform parent)
        {
            PeopleBuilder.EnsureBuilt();
            Physics.SyncTransforms();   // edit-mode scene: make the just-built terrain and props visible to raycasts
            var group = new GameObject("Cast").transform;
            group.SetParent(parent, false);
            int placed = 0, total = 0;
            foreach (var s in Spots())
            {
                if (s.place == "ranch") continue;
                total++;
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{s.prefab}.prefab");
                if (prefab == null) { Debug.LogWarning("[People] cast prefab missing: " + s.prefab); continue; }
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, group);
                var pos = new Vector3(s.x, 0f, s.z);
                pos.y = GroundY(pos);
                go.transform.SetPositionAndRotation(pos, Quaternion.Euler(0f, s.yaw, 0f));
                var cap = go.AddComponent<CapsuleCollider>();
                cap.center = new Vector3(0f, 0.88f, 0f);
                cap.height = 1.76f;
                cap.radius = 0.26f;
                var w = go.GetComponent<PersonWander>();
                if (w != null) w.radius = s.wander;
                placed++;
            }
            Debug.Log($"[People] world cast placed: {placed} of {total}");
            return placed;
        }

        static float GroundY(Vector3 p)
        {
            float best = float.NegativeInfinity;
            foreach (var h in Physics.RaycastAll(new Vector3(p.x, 2000f, p.z), Vector3.down, 4000f, ~0, QueryTriggerInteraction.Ignore))
                if (h.point.y > best) best = h.point.y;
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
