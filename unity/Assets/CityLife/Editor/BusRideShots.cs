using System;
using System.IO;
using HorseChapter.UiLook.EditorTools;
using UnityEditor;
using UnityEngine;

namespace CityLife.EditorTools
{
    /// <summary>
    /// CI stills and checks for riding the city bus (B1547): city-life-ride-*.png (a shelter before and with the Take
    /// the bus button, the list of stops, the ride from outside and from a seat inside, and getting off, each with the
    /// on-screen buttons), and hud-bus-list-DEVICE.png and hud-bus-ride-DEVICE.png at every screen size.
    /// </summary>
    static class BusRideShots
    {
        static GameObject holder;
        static Ranch.RanchPlayer off;            // the player's own screen is off while riding, as in the game

        [InitializeOnLoadMethod]
        static void Register()
        {
            HudShots.Panels.RemoveAll(p => p.name.StartsWith("bus-"));
            HudShots.Panels.Add(("bus-stop", on => Show(on, 1)));
            HudShots.Panels.Add(("bus-list", on => Show(on, 2)));
            HudShots.Panels.Add(("bus-ride", on => Show(on, 3)));
            HudShots.Taps.RemoveAll(t => t.panel == "bus-list");
            HudShots.Taps.Add(("bus-list", "Cancel", () => BusRide.ListOpen));
        }

        static BusRide Put(int mode, int stop, CityCar bus)
        {
            var life = UnityEngine.Object.FindFirstObjectByType<CityLife>(FindObjectsInactive.Include);
            if (life == null || life.busStops.Length == 0) throw new Exception("no bus stops in the scene");
            if (mode >= 3 && off == null)
            {
                off = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchPlayer>();
                if (off != null) off.enabled = false;
            }
            if (holder == null) holder = new GameObject("BusRideStill");
            var ride = holder.GetComponent<BusRide>();
            if (ride == null) ride = holder.AddComponent<BusRide>();
            ride.ForStill(life, mode, Mathf.Clamp(stop, 0, life.busStops.Length - 1), bus);
            return ride;
        }

        static void Clear()
        {
            if (off != null) { off.enabled = true; off = null; }
            if (holder == null) return;
            var ride = holder.GetComponent<BusRide>();
            if (ride != null) ride.ForStill(ride.life, 0, -1, null);
            UnityEngine.Object.DestroyImmediate(holder);
            holder = null;
        }

        static void Show(bool on, int mode)
        {
            if (on) Put(mode, 0, null); else Clear();
        }

        /// <summary>Every stop can be driven to, and the list names the city's places: one line in the build log.</summary>
        public static void Check(CityLife life)
        {
            var go = new GameObject("BusRideCheck");
            try
            {
                string text = go.AddComponent<BusRide>().Check(life);
                if (text.StartsWith("FAIL")) Debug.LogError("[CityLife] bus rides " + text); else Debug.Log("[CityLife] bus rides: " + text);
            }
            catch (Exception e) { Debug.LogError("[CityLife] bus rides FAIL: " + e); }
            finally { UnityEngine.Object.DestroyImmediate(go); }
        }

        /// <summary>The bus stands at the shelter <paramref name="stop"/>, as CityLifeBuild.Shots left it.</summary>
        public static void Take(CityLife life, Camera cam, string dir, CityCar bus, int stop)
        {
            void Still(string name) { var street = CityLifeBuild.StreetLight(cam); try { Take(name); } finally { street(); } }      // B2132
            void Take(string name) { if (HudShots.Still(cam, Path.Combine(dir, "city-life-ride-" + name + ".png"))) Debug.Log("[CityLife] still ride " + name); }
            Vector3 busAt = bus.transform.position; Quaternion busRot = bus.transform.rotation;
            var pos = cam.transform.position; var rot = cam.transform.rotation; float fov = cam.fieldOfView;
            try
            {
                Vector3 d = new Vector3(life.busStopDir[stop].x, 0f, life.busStopDir[stop].y), r = new Vector3(d.z, 0f, -d.x);
                Vector3 curb = new Vector3(life.busStops[stop].x, life.walkY, life.busStops[stop].y);
                cam.fieldOfView = 60f;
                // On foot on the sidewalk, the bus drawn up at the shelter: before and with the button.
                cam.transform.position = curb + r * 1.0f - d * 9f + Vector3.up * 1.62f;
                cam.transform.LookAt(curb + d * 2f - r * 1.2f + Vector3.up * 1.5f);
                Still("before");
                Put(1, stop, bus); Still("button");
                Put(2, stop, bus); Still("list");
                // Riding, further up the street: from behind the bus, and from the window seat.
                bus.transform.position = busAt + d * 9f;
                Put(3, stop, bus);
                Vector3 b = bus.transform.position;
                cam.transform.position = b + Vector3.up * 3f - Quaternion.AngleAxis(16f, r) * d * 14f;
                cam.transform.LookAt(b + Vector3.up * 1.6f);
                Still("outside");
                if (life.busInside != null)
                {
                    // Sitting inside (B1672): as you sit down, out of the window, across the aisle, and the length of the bus; then at night.
                    float yaw = bus.transform.eulerAngles.y;
                    void Seat(string name, float turn, float pitch)
                    {
                        Put(5, stop, bus);
                        cam.transform.SetPositionAndRotation(BusRide.WindowSeat(bus.transform), Quaternion.Euler(pitch, yaw + turn, 0f));
                        Still(name);
                    }
                    var done = BusInsideBuild.Pose(life.busInside, bus, 12f);
                    try
                    {
                        Seat("inside", BusRide.SeatYaw, BusRide.SeatPitch);
                        Seat("window", 62f, 0f);
                        Seat("across", -58f, 8f);
                        Seat("behind", 200f, 6f);
                        cam.transform.SetPositionAndRotation(bus.transform.TransformPoint(new Vector3(0f, 2.45f, 3.9f)), Quaternion.Euler(12f, yaw + 180f, 0f));
                        Still("aisle");
                        cam.transform.SetPositionAndRotation(bus.transform.TransformPoint(new Vector3(0.25f, 2.4f, 2.7f)), Quaternion.Euler(12f, yaw - 24f, 0f));
                        Still("driver");
                        life.busInside.Light(22f);
                        Seat("inside-late", BusRide.SeatYaw, BusRide.SeatPitch);
                    }
                    finally { done(); }
                }
                Clear();
            }
            catch (Exception e) { Debug.LogWarning("[CityLife] bus ride stills failed: " + e); }
            finally
            {
                Clear();
                bus.transform.SetPositionAndRotation(busAt, busRot);
                cam.transform.SetPositionAndRotation(pos, rot);
                cam.fieldOfView = fov;
            }
        }
    }
}
