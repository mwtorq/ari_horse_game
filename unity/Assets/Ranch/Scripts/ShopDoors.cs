using System;
using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Every shop door ("ShopDoor name") and landmark shop ("LandmarkShop name") of the loaded world, found once and shared
    /// (B2042; user, Jan 1, 2027: "Android 3736 is unplayable because frames/sec is unstable and keeps going low").
    /// The bag, the shop counter and the horse-market button each walked every object in the world by name to find them, and
    /// looked only at objects switched on: away from the shops they found none, so each walked the whole world again every
    /// 10 to 15 seconds for as long as you stayed away, a stall each time. Now there is one walk per loaded world, which
    /// takes the doors of far places too (they are switched off, not gone); whoever uses a door checks that it is switched on.
    /// </summary>
    public static class ShopDoors
    {
        static readonly List<Transform> doors = new List<Transform>(), rooms = new List<Transform>();
        static float lookAt = -1f;
        static bool found;

        /// <summary>The "ShopDoor name" markers, switched-off ones too.</summary>
        public static List<Transform> Doors { get { Look(); return doors; } }
        /// <summary>The "LandmarkShop name" floors (shops inside a landmark, B1568), switched-off ones too.</summary>
        public static List<Transform> LandmarkShops { get { Look(); return rooms; } }
        /// <summary>Goes up each time the lists are made again (a freshly loaded world): whoever built something from them builds it again.</summary>
        public static int Version { get; private set; }

        /// <summary>The shop's name after "ShopDoor ".</summary>
        public static string NameOf(Transform door) => door.name.Substring(9);

        // A freshly loaded world is looked over at the next ask, not up to ten seconds later.
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Hook()
        {
            UnityEngine.SceneManagement.SceneManager.sceneLoaded -= Loaded;
            UnityEngine.SceneManagement.SceneManager.sceneLoaded += Loaded;
        }

        static void Loaded(UnityEngine.SceneManagement.Scene s, UnityEngine.SceneManagement.LoadSceneMode m) { found = false; lookAt = -1f; }

        static void Look()
        {
            if (found)
            {
                var first = doors.Count > 0 ? doors[0] : rooms[0];
                if (first != null) return;             // still the same world
                found = false;
                lookAt = -1f;
            }
            if (Time.unscaledTime < lookAt) return;
            lookAt = Time.unscaledTime + 10f;          // no world loaded yet (the menu, the opening): look again later
            doors.Clear();
            rooms.Clear();
            foreach (var t in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                string n = t.name;
                if (n.Length < 10) continue;
                if (n[0] == 'S' && n.StartsWith("ShopDoor ", StringComparison.Ordinal)) doors.Add(t);
                else if (n[0] == 'L' && n.StartsWith("LandmarkShop ", StringComparison.Ordinal)) rooms.Add(t);
            }
            found = doors.Count + rooms.Count > 0;
            Version++;
        }
    }
}
