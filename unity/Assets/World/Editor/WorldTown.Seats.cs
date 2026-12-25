using System;
using System.Collections.Generic;
using System.IO;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Every seat built into a bigger model can be sat on (user, Dec 25, 2026, B1444: "can't sit on couches in Grand
    /// Hotel", "can't sit on benches at City Horse Market", "need to be able to sit on all such things").
    /// The builders write one sit point per place on a sofa, chair, bench, pew, stool or theater row into
    /// World/Data/seats.json (seat_at in Tools/world/build_town_art.py), and each placed model gets a SeatSpot per point,
    /// which RanchPlayer offers a Sit button for. CheckSeats (RanchBuild) fails the build when a seat can't be sat on.
    /// </summary>
    public static partial class WorldTown
    {
        [Serializable] class SeatSet { public string m; public float[] s; }
        [Serializable] class SeatFile { public SeatSet[] models; }

        static readonly Dictionary<string, float[]> ModelSeats = new Dictionary<string, float[]>();
        /// <summary>Seat points per model name, as written by the builders.</summary>
        public static IReadOnlyDictionary<string, float[]> SeatPoints { get { LoadSeats(); return ModelSeats; } }
        static bool seatsLoaded;

        static void LoadSeats(bool again = false)
        {
            if (seatsLoaded && !again) return;
            seatsLoaded = true;
            ModelSeats.Clear();
            string path = Path.GetFullPath(Data + "/seats.json");
            if (!File.Exists(path)) { Debug.LogWarning("[World] no seats.json: built-in seats can't be sat on"); return; }
            foreach (var set in JsonUtility.FromJson<SeatFile>(File.ReadAllText(path)).models ?? new SeatSet[0])
                if (set.s != null && set.s.Length >= 9) ModelSeats[set.m] = set.s;
        }

        /// <summary>One SeatSpot per sit point of the model, under its placed copy. The points are in the model's own
        /// space, which is the frame of its first mesh, as for the collider boxes (a city store's mesh sits under an
        /// FBX root of its own); meshFrame false puts them in the copy's own frame instead. Returns how many were added.</summary>
        public static int AddSeats(GameObject inst, string model, bool meshFrame = true)
        {
            LoadSeats();
            if (inst == null || !ModelSeats.TryGetValue(model.Replace("ranch:", ""), out var s)) return 0;
            Transform frame = inst.transform;
            if (meshFrame)
            {
                foreach (var f in inst.GetComponentsInChildren<MeshFilter>(true))
                    if (f.sharedMesh != null && !f.name.EndsWith("_Goods")) { frame = f.transform; break; }
            }
            // the placed model: WorldTown's holder named after it, round the copy
            Transform placed = inst.transform.parent != null && inst.transform.parent.name == model.Replace("ranch:", "") ? inst.transform.parent : inst.transform;
            var group = new GameObject("Seats").transform;
            group.SetParent(frame, false);
            int n = 0;
            for (int i = 0; i + 8 < s.Length; i += 9, n++)
            {
                var go = new GameObject("SeatSpot");
                go.transform.SetParent(group, false);
                go.transform.localPosition = new Vector3(s[i], s[i + 1], s[i + 2]);
                var face = new Vector3(s[i + 3], 0f, s[i + 4]);
                go.transform.localRotation = face.sqrMagnitude > 1e-6f ? Quaternion.LookRotation(face.normalized, Vector3.up) : Quaternion.identity;
                var spot = go.AddComponent<SeatSpot>();
                spot.width = s[i + 5];
                spot.depth = s[i + 6];
                spot.height = s[i + 7];
                spot.back = s[i + 8] > 0.5f;
                spot.model = placed;
            }
            return n;
        }
    }
}
