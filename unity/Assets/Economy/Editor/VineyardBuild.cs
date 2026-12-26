using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace Economy.EditorTools
{
    /// <summary>
    /// Ridge Vineyard's grapes (B1685): ripe bunches to pick along the vine rows, one place on every second stretch of
    /// vines, on alternate sides, so there is always one in sight down a row. Ripe in summer and fall
    /// (GatherSpot.ripe); a picked vine bears again a game week later. The bunches hang at each stretch's own height, as
    /// the rows follow the slope. The vines themselves change with the seasons in World.VineSeasons.
    /// </summary>
    public static partial class EconomyBuild
    {
        const int FirstGrapeId = 5001;           // saved picked-day keys use these; the rows keep their order

        static void BuildVineyard(Transform root)
        {
            var bunch = World.EditorTools.WorldTown.PrefabFor("GrapeBunch");
            if (bunch == null) { Debug.LogWarning("[Economy] no grape bunch model"); return; }
            var rows = new List<Transform>();
            foreach (var t in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                if ((t.name == "VineRowA" || t.name == "VineRowB") && (t.parent == null || !t.parent.name.StartsWith("VineRow"))) rows.Add(t);
            rows = rows.OrderBy(t => Mathf.RoundToInt(t.position.x * 2f)).ThenBy(t => Mathf.RoundToInt(t.position.z)).ToList();
            var holder = new GameObject("VineyardGrapes").transform;
            holder.SetParent(root, false);
            int n = 0;
            for (int i = 0; i < rows.Count; i += 2)
            {
                var row = rows[i];
                var rng = new System.Random(FirstGrapeId + i);
                float side = (i / 2) % 2 == 0 ? 1f : -1f, along = (float)(rng.NextDouble() * 12.0 - 6.0);
                var go = new GameObject("Gather grapes " + (FirstGrapeId + i / 2));
                go.transform.SetParent(holder, false);
                go.transform.SetPositionAndRotation(new Vector3(row.position.x + side * 0.33f, row.position.y + 1.02f, row.position.z + along),
                                                    Quaternion.Euler(0f, side * 90f, 0f));
                // three heavy bunches side by side, out in front of the leaves
                foreach (var (x, y, s) in new[] { (-0.13f, 0f, 1.25f), (0.03f, 0.05f, 1.45f), (0.17f, -0.03f, 1.15f) })
                {
                    var b = (GameObject)PrefabUtility.InstantiatePrefab(bunch, go.transform);
                    b.transform.localPosition = new Vector3(x, y, 0f);
                    b.transform.localRotation = Quaternion.Euler(0f, (float)(rng.NextDouble() * 360.0), 0f);
                    b.transform.localScale = Vector3.one * s;
                }
                var lod = go.AddComponent<LODGroup>();                      // not drawn once they are specks
                lod.fadeMode = LODFadeMode.None;
                lod.SetLODs(new[] { new LOD(0.012f, go.GetComponentsInChildren<Renderer>()) });
                lod.RecalculateBounds();
                var spot = go.AddComponent<GatherSpot>();
                spot.item = "grapes";
                spot.id = FirstGrapeId + i / 2;
                spot.amount = 2;
                spot.ripe = (1 << (int)Rider.Seasons.Season.Summer) | (1 << (int)Rider.Seasons.Season.Fall);
                spot.regrow = 7;
                spot.glint = -0.1f;
                n++;
            }
            Debug.Log($"[Economy] grapes to pick at the vineyard: {n} on {rows.Count} stretches of vines");
            if (n == 0) Debug.LogWarning("[Economy] no vine rows found");
        }

        /// <summary>The same view down the rows in each season: economy-vines-spring.png and so on.</summary>
        static void VineyardShots(string dir, Action<Camera, string> render, Camera cam)
        {
            var vines = UnityEngine.Object.FindFirstObjectByType<World.VineSeasons>();
            var grapes = GameObject.Find("VineyardGrapes");
            if (vines == null || grapes == null) { Debug.LogWarning("[Economy] no vines for the stills"); return; }
            // Between two rows near the south end, from the height of the vines there (the world's tiles may be put away by now).
            float foot = grapes.transform.Cast<Transform>().OrderBy(t => (new Vector2(t.position.x, t.position.z) - new Vector2(3462.5f, 262f)).sqrMagnitude).First().position.y - 1.02f;
            cam.transform.position = new Vector3(3462.5f, foot + 2.1f, 262f);
            cam.transform.LookAt(new Vector3(3464.6f, foot + 1.0f, 276f));
            try
            {
                foreach (Rider.Seasons.Season s in Enum.GetValues(typeof(Rider.Seasons.Season)))
                {
                    vines.Show(s);
                    foreach (Transform t in grapes.transform) t.gameObject.SetActive(t.GetComponent<GatherSpot>().RipeIn(s));
                    render(cam, Path.Combine(dir, $"economy-vines-{s.ToString().ToLowerInvariant()}.png"));
                }
            }
            finally
            {
                vines.Restore();
                foreach (Transform t in grapes.transform) t.gameObject.SetActive(true);
            }
        }
    }
}
