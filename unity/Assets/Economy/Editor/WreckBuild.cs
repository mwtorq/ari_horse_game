using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEngine;

namespace Economy.EditorTools
{
    /// <summary>
    /// The Sunken Ship by the sea city (B1536, user: "Make it much more interesting", "you can collect currency gems and
    /// coins from it, and other materials"). The wreck itself is the world's MerWreck model; this puts the chests, coins,
    /// gems and salvage in it, the lantern light, coral, kelp and rocks on and round it, and its fish. Places come from
    /// Economy/Art/wreck_finds.json, written with the model by Tools/world/build_wreck.py.
    /// </summary>
    public static partial class EconomyBuild
    {
        const int WreckIds = 21000;         // apart from the dive sites' numbers (20000 to 20599)

        [Serializable] class WreckFind { public string item, model, after, needs; public float[] at, forward, up; public int amount, coins, gems; }
        [Serializable] class WreckDress { public string model; public float[] at; public float scale, yaw; }
        [Serializable] class WreckLight { public float[] at; public float range; }
        [Serializable] class WreckFile { public WreckFind[] finds; public WreckDress[] dress; public WreckLight[] lights; }

        static Vector3 V(float[] a) => new Vector3(a[0], a[1], a[2]);

        static void BuildWreck(Transform world)
        {
            var places = world.Find("Places") ?? GameObject.Find("World")?.transform.Find("Places");
            var ship = places != null ? places.Find("MerWreck") : null;
            if (ship == null) { Debug.LogWarning("[Economy] no Sunken Ship to fill"); return; }
            var file = JsonUtility.FromJson<WreckFile>(File.ReadAllText(Path.GetFullPath(Art + "/wreck_finds.json")));
            var root = new GameObject("Sunken Ship Finds").transform;
            root.SetParent(places, false);
            root.SetPositionAndRotation(ship.position, ship.rotation);
            Physics.SyncTransforms();

            GameObject Set(WreckFind f, string model, string name)
            {
                var go = Place(model, root.TransformPoint(V(f.at)), 0f, root, name);
                go.transform.rotation = root.rotation * Quaternion.LookRotation(V(f.forward), V(f.up));
                NoShadow(go);
                if (model.StartsWith("WreckChest"))
                {
                    var box = go.AddComponent<BoxCollider>();
                    box.center = new Vector3(0f, 0.26f, 0f);
                    box.size = new Vector3(0.88f, 0.52f, 0.54f);
                }
                return go;
            }

            int id = WreckIds, off = 0;
            foreach (var f in file.finds)
            {
                // Everything lies on the deck, a table or the sand: never in the air or under the boards.
                Vector3 at = root.TransformPoint(V(f.at));
                if (!Physics.Raycast(at + Vector3.up * 0.3f, Vector3.down, out RaycastHit floor, 2f, ~0, QueryTriggerInteraction.Ignore) || Mathf.Abs(floor.point.y - at.y) > 0.08f)
                {
                    off++;
                    Debug.LogWarning($"[Economy] ship find {f.item} is off its floor at {f.at[0]:F1}, {f.at[1]:F1}, {f.at[2]:F1} ({(floor.collider != null ? floor.collider.name + " " + (floor.point.y - at.y).ToString("F2") : "nothing")} under it)");
                }
                var go = Set(f, f.model, $"Gather {f.item} {id}");
                var spot = go.AddComponent<GatherSpot>();
                spot.item = f.item;
                spot.id = id++;
                spot.amount = f.amount;
                spot.coins = f.coins;
                spot.seaGems = f.gems;
                spot.needs = f.needs ?? "";
                spot.once = f.item == "shipkey" || f.item == "shiplog";
                if (!string.IsNullOrEmpty(f.after))
                {
                    spot.after = Set(f, f.after, "Empty chest");
                    spot.after.SetActive(false);
                }
            }
            foreach (var d in file.dress)
            {
                Vector3 at = root.TransformPoint(V(d.at));
                DiveProp(d.model, at, d.yaw, d.scale, root, d.model.StartsWith("MerBoulder") && d.scale > 0.8f);
            }
            foreach (var l in file.lights)
            {
                var go = new GameObject("Lantern Glow");
                go.transform.SetParent(root, false);
                go.transform.localPosition = V(l.at);
                var lamp = go.AddComponent<Light>();
                lamp.type = LightType.Point;
                lamp.color = new Color(0.72f, 0.98f, 0.90f);
                lamp.intensity = 3.0f;
                lamp.range = l.range * 1.4f;
                lamp.shadows = LightShadows.None;
                lamp.renderMode = LightRenderMode.ForcePixel;
            }
            TightSpots(root);
            var cityFish = GameObject.Find("MerCity Fish");
            var school = cityFish != null ? cityFish.GetComponent<World.WorldFish>() : null;
            var skin = school != null ? school.material : null;
            if (skin != null)
            {
                var go = new GameObject("Ship Fish");
                go.transform.SetParent(root, false);
                var fish = go.AddComponent<World.WorldFish>();
                fish.material = skin;
                fish.kinds = school.kinds;
                fish.skin = school.skin;
                fish.center = root.position;
                fish.radius = 24f;
                fish.highSchools = 2;
                fish.highY = 9f;
                fish.lowSpots = new[] { root.TransformPoint(new Vector3(-2.8f, 1.2f, 3.4f)), root.TransformPoint(new Vector3(8f, 1.5f, 7.5f)) };
            }
            Debug.Log($"[Economy] Sunken Ship: {file.finds.Length} finds ({off} off their floor), {file.dress.Length} corals, kelp and rocks, {file.lights.Length} lanterns");
        }

        /// <summary>Counts the low spots of the wreck where a swimmer floating off the floor can go neither to any side nor
        /// up, for a body standing upright (as it was) and for the low swimming body (B1670). Only spots the body fits in
        /// count: a wedged swimmer is one who got in and can't get out.</summary>
        static void TightSpots(Transform root)
        {
            Physics.SyncTransforms();
            string line = "";
            foreach (var (name, center, height) in new[] { ("upright", 0.9f, 1.75f), ("low", 1.15f, 1.0f) })
            {
                int fits = 0, shut = 0, oneWay = 0;
                string where = "";
                for (float x = -15f; x <= 17f; x += 0.4f)
                    for (float z = -8f; z <= 10f; z += 0.4f)
                    {
                        // Every floor in this column: the quarterdeck, the deck, the hold, the sand.
                        foreach (var floor in Physics.RaycastAll(root.TransformPoint(new Vector3(x, 9f, z)), Vector3.down, 12f, ~0, QueryTriggerInteraction.Ignore))
                        {
                            if (floor.normal.y < 0.5f) continue;
                            Vector3 at = floor.point + Vector3.up * 0.4f;
                            if (!Ranch.RanchPlayer.SwimClear(at, Vector3.zero, center, height, null)) continue;
                            fits++;
                            int ways = Ranch.RanchPlayer.SwimClear(at, Vector3.up * 0.6f, center, height, null) ? 1 : 0;
                            for (int k = 0; k < 8; k++) if (Ranch.RanchPlayer.SwimClear(at, Quaternion.Euler(0f, k * 45f, 0f) * Vector3.forward * 0.5f, center, height, null)) ways++;
                            if (ways == 0) { shut++; if (shut <= 4) where += $" ({x:F1}, {floor.point.y - root.position.y:F1}, {z:F1})"; }
                            else if (ways == 1) oneWay++;
                        }
                    }
                line += $"  {name}: {fits} spots, {shut} with no way out{where}, {oneWay} with one;";
            }
            Debug.Log("[Economy] Sunken Ship tight spots:" + line);
        }

        /// <summary>dive-ship-*.png: the wreck from outside, on her deck, in the hold, the cabin and the bow store, and each
        /// kind of find close up.</summary>
        static void WreckShots(Action<string, Vector3, Vector3> under)
        {
            var root = GameObject.Find("Sunken Ship Finds");
            if (root == null) return;
            var t = root.transform;
            void Shot(string name, float x, float y, float z, float tx, float ty, float tz) =>
                under("dive-ship-" + name, t.TransformPoint(new Vector3(x, y, z)), t.TransformPoint(new Vector3(tx, ty, tz)));
            // the model's own axes: the bow is toward -x, port toward +z
            Shot("port", -5f, 5f, 19f, 0f, 2.6f, 0f);
            Shot("bow", -23f, 3.6f, 8f, -9f, 3.4f, 0f);
            Shot("stern", 21f, 4.6f, 7f, 9f, 3.2f, 0f);
            Shot("break", -3.4f, 1.7f, 9f, -2f, 1.4f, 0f);
            Shot("deck", 0.2f, 4.9f, 1.4f, 8f, 3.9f, -0.2f);
            Shot("hold", -0.2f, 1.8f, 1.3f, 9f, 0.8f, -0.6f);
            Shot("cabin", 8.0f, 4.4f, 0.1f, 12.4f, 3.2f, 0.3f);
            Shot("bowstore", -11.45f, 3.8f, -1.9f, -13.6f, 2.45f, -2.35f);
            var done = new HashSet<string>();
            foreach (var s in root.GetComponentsInChildren<GatherSpot>(true))
            {
                if (!done.Add(s.item)) continue;
                float k = s.item.Contains("chest") || s.item == "salvage" ? 1.6f : 0.8f;
                Vector3 at = s.transform.position, eye = at;
                // from the front if nothing is in the way, else the first side with a clear view
                for (int side = 0; side < 8; side++)
                {
                    int turn = side % 2 == 0 ? side / 2 : -(side + 1) / 2;
                    Vector3 way = Quaternion.AngleAxis(turn * 45f, s.transform.up) * (s.transform.forward + s.transform.right * 0.4f);
                    Vector3 from = at + Vector3.up * 0.2f, to = at + way * k + Vector3.up * k * 0.75f;
                    if (side == 0) eye = to;
                    if (Physics.Linecast(to, from + (to - from) * 0.4f) || Physics.Linecast(from + (to - from) * 0.4f, to) || Physics.CheckSphere(to, 0.15f)) continue;
                    eye = to;
                    break;
                }
                under("dive-loot-" + s.item, eye, at + Vector3.up * 0.12f * k);
            }
        }
    }
}
