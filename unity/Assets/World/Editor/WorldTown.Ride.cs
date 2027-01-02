using System;
using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace World.EditorTools
{
    public static partial class WorldTown
    {
        // B1816: the City Wheel and the Carousel (landmarks.json "rideFlat", written by Tools/world/build_landmarks.py)
        static readonly Dictionary<string, float[]> ModelRides = new Dictionary<string, float[]>();

        /// <summary>The turning part, the cars or the horses are models of their own in the landmark's file, each made round its own
        /// middle: they are set where they belong here, and World.WorldRide moves them. None of them stops anyone; the cars are
        /// fenced off, and the horses get a box each that goes round with them.</summary>
        static void AddRide(GameObject inst, string model)
        {
            if (!ModelRides.TryGetValue(model, out var f)) return;
            if (PrefabUtility.IsAnyPrefabInstanceRoot(inst)) PrefabUtility.UnpackPrefabInstance(inst, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
            var models = new Dictionary<string, Transform>();
            foreach (var t in inst.GetComponentsInChildren<Transform>(true))
                if (t.name.StartsWith("RideTurn", StringComparison.Ordinal) || t.name.StartsWith("RidePart", StringComparison.Ordinal)) models[t.name] = t;
            const int First = 15;                                            // kind, middle, radius, counter, board, sit, floor; then five numbers a seat
            var ride = new GameObject("Ride").AddComponent<WorldRide>();
            ride.transform.SetParent(inst.transform, false);
            ride.model = model;
            ride.wheel = f[0] < 0.5f;
            ride.title = ride.wheel ? "City Wheel" : "Carousel";
            ride.middle = new Vector3(f[1], f[2], f[3]);
            ride.radius = f[4];
            ride.counter = new Vector3(f[5], f[6], f[7]);
            ride.board = new Vector3(f[8], f[9], f[10]);
            ride.sit = new Vector3(f[11], f[12], f[13]);
            ride.floor = f[14];
            int n = (f.Length - First) / 5;
            ride.seats = new Vector4[n];
            ride.gang = new int[n];
            for (int i = 0; i < n; i++)
            {
                int o = First + i * 5;
                ride.seats[i] = new Vector4(f[o], f[o + 1], f[o + 2], f[o + 3]);
                ride.gang[i] = Mathf.RoundToInt(f[o + 4]);
            }
            if (!models.TryGetValue("RideTurn", out var turning) || models.Count != (ride.wheel ? 5 : 4))
            {
                Debug.LogError($"[World] ride FAIL {model}: its moving parts are missing ({string.Join(", ", models.Keys)})");
                return;
            }
            Transform Holder(string name, Transform under)
            {
                var t = new GameObject(name).transform;
                t.SetParent(under, false);
                return t;
            }
            ride.turn = Holder("Turning", ride.transform);
            ride.turn.localPosition = ride.middle;
            turning.SetParent(ride.turn, false);
            if (ride.wheel)
            {
                ride.parts = new Transform[n];
                for (int i = 0; i < n; i++)
                {
                    ride.parts[i] = Holder("Car " + (i + 1), ride.transform);
                    var look = models["RidePart" + ride.gang[i]];
                    var car = i < 4 ? null : UnityEngine.Object.Instantiate(look.gameObject, ride.parts[i]);
                    if (car != null) car.name = look.name;
                }
                // The first of each color is the model's own part.
                for (int i = 0; i < 4; i++) models["RidePart" + ride.gang[i]].SetParent(ride.parts[i], false);
            }
            else
            {
                ride.parts = new Transform[3];
                for (int g = 0; g < 3; g++)
                {
                    ride.parts[g] = Holder("Horses " + (g + 1), ride.turn);
                    models["RidePart" + g].SetParent(ride.parts[g], false);
                }
                var body = ride.turn.gameObject.AddComponent<Rigidbody>();
                body.isKinematic = true;
                body.useGravity = false;
                for (int i = 0; i < n; i++)
                {
                    var solid = Holder("Horse " + (i + 1), ride.turn);
                    solid.localPosition = new Vector3(ride.seats[i].x, 0f, ride.seats[i].z);
                    solid.localRotation = Quaternion.Euler(0f, ride.seats[i].w, 0f);
                    var box = solid.gameObject.AddComponent<BoxCollider>();
                    box.center = new Vector3(0f, 1.6f, 0.12f);
                    box.size = new Vector3(0.36f, 1.3f, 1.5f);
                }
            }
            ride.Pose();
            Debug.Log($"[World] ride: {model} turns, with {n} seats");
        }

        /// <summary>The moving parts of a ride have no colliders made from their shapes and are never drawn as still scenery.</summary>
        static bool Moves(Transform t) => t.name.StartsWith("RideTurn", StringComparison.Ordinal) || t.name.StartsWith("RidePart", StringComparison.Ordinal)
            || t.name.StartsWith("StallGate", StringComparison.Ordinal)       // B2018: swinging stall doors
            || t.name.StartsWith("StallKit", StringComparison.Ordinal)        // B1984: what hangs in the stalls has plain box colliders
            || t.name.StartsWith("LmShut", StringComparison.Ordinal);          // B2022: shut doors of closed landmarks
    }
}
