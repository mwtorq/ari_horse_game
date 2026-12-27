using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace Economy.EditorTools
{
    /// <summary>
    /// Walks up to every shop and every landmark with opening hours in the finished scene, at 3 AM and at 1 PM, with the game's own
    /// start-up and its own step at the door (ClosedDoors), and fails the build when one lets a walker in at night, still says
    /// OPEN, or keeps a walker out by day (B1736, B1749; user, Dec 26, 2026, on a build that was said to be fixed: "still shows
    /// "open" and can be entered", "same for any other business/shop, too").
    /// </summary>
    public static class ClosedCheck
    {
        public static readonly List<string> Failures = new List<string>();
        const float NightHour = 3f, DayHour = 13f;

        public static void Run(string scene, string dir, Action<Camera, string> render)
        {
            Failures.Clear();
            GameObject who = null;
            ClosedDoors doors = null;
            int shops = 0, places = 0;
            try
            {
                EditorSceneManager.OpenScene(scene, OpenSceneMode.Single);
                Physics.SyncTransforms();
                doors = ClosedDoors.BeginCheck();
                if (doors == null) { Fail("nothing shuts the shops when the world has loaded"); return; }
                who = new GameObject("Closed Check") { hideFlags = HideFlags.HideAndDontSave };
                var walker = who.transform;

                World.ShopRoom market = null;
                foreach (var room in UnityEngine.Object.FindObjectsByType<World.ShopRoom>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                {
                    shops++;
                    Shop(doors, walker, room);
                    if (room.name == "ShopDoor City Horse Market") market = room;
                }
                if (market == null) Fail("no City Horse Market shop in the world");
                if (shops < 40) Fail($"only {shops} shops found");

                var all = GameObject.Find("World/Places");
                if (all != null)
                    foreach (Transform place in all.transform)
                    {
                        if (!ShopHours.PlaceHours(place.name, out string title, out _, out _)) continue;
                        places++;
                        ShopHours.CheckHour = NightHour;
                        if (place.name == "LmLanternGate")
                        {
                            foreach (float x in new[] { -11f, 11f })
                                foreach (float z in new[] { -20f, -10f, 10f, 20f })
                                    if (!Turned(doors, walker, place, new Vector3(0f, 0.2f, z), new Vector3(x, 0.2f, z), title)) Fail($"the Lantern District shop at {x:F0}, {z:F0} can be entered at night");
                        }
                        else if (ClosedDoors.HallsOf(place.name) is Rect[] halls)
                        {
                            foreach (var hall in halls)
                                if (!Turned(doors, walker, place, new Vector3(hall.center.x, 0.2f, hall.yMax + 1.5f), new Vector3(hall.center.x, 0.2f, hall.center.y), title)
                                    && !Turned(doors, walker, place, new Vector3(hall.xMax + 1.5f, 0.2f, hall.center.y), new Vector3(hall.center.x, 0.2f, hall.center.y), title))
                                    Fail($"{title}: its building at {hall.center} can be entered at night");
                        }
                        else if (!Shuts(doors, walker, place, title)) Fail($"{title} ({place.name}) can be entered at night");
                        ShopHours.CheckHour = DayHour;
                        if (Turned(doors, walker, place, new Vector3(0f, 0.2f, Reach(place)), new Vector3(0f, 0.2f, 0f), title)) Fail($"{title} ({place.name}) can't be entered at 1 PM");
                    }
                if (places < 40) Fail($"only {places} landmarks with opening hours found");

                if (market != null && render != null) Stills(doors, market.transform, dir, render);
            }
            catch (Exception e) { Fail("the check stopped: " + e.Message); Debug.LogException(e); }
            finally
            {
                ShopHours.CheckHour = -1f;
                if (who != null) UnityEngine.Object.DestroyImmediate(who);
                if (doors != null) UnityEngine.Object.DestroyImmediate(doors.gameObject);
                Debug.Log($"[Economy] closing check: {shops} shops and {places} landmarks visited at 3 AM and 1 PM, {Failures.Count} wrong");
            }
        }

        static void Fail(string why)
        {
            Failures.Add(why);
            Debug.LogWarning("[Economy] closing FAIL: " + why);
        }

        static void Shop(ClosedDoors doors, Transform walker, World.ShopRoom room)
        {
            string name = room.name.Substring(9);
            var door = room.transform;
            // The marker stands 1.5 m out from the front wall, facing the street.
            Vector3 from = new Vector3(0f, 0.2f, 1f), to = new Vector3(0f, 0.2f, -5f);

            ShopHours.CheckHour = NightHour;
            if (!Turned(doors, walker, door, from, to, name)) Fail($"{name} can be entered at night");
            else if (door.InverseTransformPoint(walker.position).z < -1.65f) Fail($"{name} turns a walker away but leaves them inside");
            doors.ShowDoors(door.position);
            // Rosa's and Juan's are open barns with neither a door nor an OPEN sign (EconomyBuild): only their walk is shut.
            bool barn = name.StartsWith("Rosa", StringComparison.Ordinal) || name.StartsWith("Juan", StringComparison.Ordinal);
            if (!barn)
            {
                var look = room.shut != null ? room.shut.GetComponent<MeshRenderer>() : null;
                if (look == null) Fail($"{name} has no CLOSED sign");
                else
                {
                    if (!room.shut.activeInHierarchy || !look.enabled) Fail($"{name} still says OPEN at night");
                    if ((room.shut.transform.position - door.position).sqrMagnitude > 0.01f) Fail($"{name}'s CLOSED sign is not at its door");
                    for (var t = room.shut.transform; t != null; t = t.parent)
                        if (t.name == "Places") Fail($"{name}'s CLOSED sign is among the places, which are switched off by distance");
                    bool card = false;
                    foreach (var m in look.sharedMaterials) if (m != null && m.name.Contains("t_closed") && m.mainTexture != null) card = true;
                    if (!card) Fail($"{name}'s CLOSED sign has no picture");
                }
            }

            ShopHours.CheckHour = DayHour;
            if (Turned(doors, walker, door, from, to, name)) Fail($"{name} can't be entered at 1 PM");
            doors.ShowDoors(door.position);
            if (room.shut != null && room.shut.activeSelf) Fail($"{name} still says CLOSED at 1 PM");
        }

        /// <summary>Walks in a straight line, in the place's own directions, half a meter at a time; true when set back outside by
        /// this place's own hours.</summary>
        static bool Turned(ClosedDoors doors, Transform walker, Transform place, Vector3 from, Vector3 to, string title)
        {
            doors.Forget();
            int steps = Mathf.CeilToInt((to - from).magnitude / 0.5f);
            for (int i = 0; i <= steps; i++)
            {
                walker.position = place.TransformPoint(Vector3.Lerp(from, to, i / (float)steps));
                if (!doors.Step(walker, null, Vector3.zero)) continue;
                if (doors.LastLine != null && doors.LastLine.StartsWith(title + " is closed now", StringComparison.Ordinal)) return true;
                doors.Forget();                 // another building on the way: go on
            }
            return false;
        }

        /// <summary>True when a walker crossing the place from the front is set back outside on some line across it: the middle
        /// first, then farther and farther to the sides (a campus or a show ground is open in the middle).</summary>
        static bool Shuts(ClosedDoors doors, Transform walker, Transform place, string title)
        {
            float r = Reach(place);
            for (float x = 0f; x <= r; x += 4f)
                foreach (float s in new[] { 1f, -1f })
                    if (Turned(doors, walker, place, new Vector3(x * s, 0.2f, r), new Vector3(x * s, 0.2f, -r), title)) return true;
            return false;
        }

        static float Reach(Transform place)
        {
            float r = 10f;
            foreach (var m in place.GetComponentsInChildren<MeshRenderer>(true))
                r = Mathf.Max(r, Mathf.Abs(m.bounds.center.x - place.position.x) + m.bounds.extents.x, Mathf.Abs(m.bounds.center.z - place.position.z) + m.bounds.extents.z);
            return Mathf.Min(r, 90f) + 2f;
        }

        /// <summary>shop-hours-closed.png and shop-hours-open.png: the City Horse Market's door as the game sets it at 3 AM and at
        /// 1 PM (both in daylight, so the sign can be read).</summary>
        static void Stills(ClosedDoors doors, Transform door, string dir, Action<Camera, string> render)
        {
            var go = new GameObject("Closed Check Camera") { hideFlags = HideFlags.HideAndDontSave };
            try
            {
                var cam = go.AddComponent<Camera>();
                cam.fieldOfView = 60f;
                cam.nearClipPlane = 0.05f;
                cam.farClipPlane = 400f;
                go.transform.position = door.position + door.forward * 3.6f - door.right * 1.6f + Vector3.up * 1.75f;
                go.transform.rotation = Quaternion.LookRotation(door.position - door.forward * 1.5f - door.right * 0.4f + Vector3.up * 2.3f - go.transform.position);
                foreach (var (hour, name) in new[] { (NightHour, "closed"), (DayHour, "open") })
                {
                    ShopHours.CheckHour = hour;
                    doors.ShowDoors(door.position);
                    render(cam, Path.Combine(dir, "shop-hours-" + name + ".png"));
                }
            }
            finally { UnityEngine.Object.DestroyImmediate(go); }
        }
    }
}
