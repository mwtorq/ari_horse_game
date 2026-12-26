using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// Closed shops and landmarks can't be entered (B1070; user, Dec 24, 2026: "shops that are closed cannot be
    /// entered. When approaching door, says it is closed and says hours", "that is in TOWN and CITY"). Hours come
    /// from ShopHours, the same hours the Shop button and the shopkeepers keep (PersonWander uses ShopHours for
    /// anyone with the shopkeeper role), so the door, the counter and the keeper agree.
    ///
    /// Shops: the room behind each "ShopDoor &lt;name&gt;" marker (the marker stands 6.5 m out from the shop's middle,
    /// the front wall 1.5 m behind it). Landmarks: anywhere under a closed landmark's roof (a ray straight up from
    /// the player hits that landmark's collider), so every door of a building is covered and open-air plazas never
    /// lock. Walking (or riding) in from outside while it is shut puts you back on the step with the hours on screen;
    /// coming near the door shows the hours too. Someone already inside when it closes can still walk out.
    /// </summary>
    public class ClosedDoors : MonoBehaviour
    {
        class ShopDoor { public string name; public Vector3 at, inward, side; public float half, end; }

        readonly List<ShopDoor> doors = new List<ShopDoor>();
        readonly Dictionary<int, string> modelOf = new Dictionary<int, string>();   // collider id -> landmark model (or "")
        RanchPlayer player;
        float findAt, noteAt;
        string lastLine;
        bool wasInside;
        Vector3 lastOutside;
        bool haveOutside;
        static readonly RaycastHit[] Ups = new RaycastHit[6];

        // The city's walk-in landmarks lie in this box (world PR 427: about x 2500-4300, z 2800-4100).
        static readonly Rect City = new Rect(2400f, 2700f, 2000f, 1500f);
        // Ridge Vineyard, on the east ridge: its farm shop, winery and cellar (B1736: outside the city's box, so they never locked).
        static readonly Rect Vineyard = new Rect(3340f, 240f, 160f, 200f);

        // Landmarks with a wall, railing or deck round open ground (B1736): the whole grounds are shut, not only what has a roof.
        // Half width and half depth in meters in the model's own directions (build_landmarks.py); round = a circle of that radius.
        static readonly Dictionary<string, (float x, float z, bool round)> Walled = new Dictionary<string, (float, float, bool)>
        {
            { "LM_Zoo", (61.4f, 61.4f, false) }, { "LM_CityPool", (27.4f, 24.4f, false) },
            { "LmStadium", (60f, 60f, true) }, { "LM_FerrisWheel", (19.8f, 14.8f, false) },
        };
        readonly List<Transform> grounds = new List<Transform>();

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Boot()
        {
            if (FindFirstObjectByType<ClosedDoors>() != null) return;
            var go = new GameObject("Closed Doors");
            go.AddComponent<ClosedDoors>();
        }

        void Find()
        {
            doors.Clear();
            grounds.Clear();
            foreach (var t in FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (Walled.ContainsKey(t.name)) { grounds.Add(t); continue; }
                if (!t.name.StartsWith("ShopDoor ")) continue;
                string n = t.name.Substring(9);
                if (ShopHours.DoorAlwaysOpen(n)) continue;
                var outDir = t.forward; outDir.y = 0f;
                if (outDir.sqrMagnitude < 0.01f) continue;
                outDir.Normalize();
                var room = t.GetComponent<World.ShopRoom>();
                doors.Add(new ShopDoor { name = n, at = t.position, inward = -outDir, side = new Vector3(outDir.z, 0f, -outDir.x),
                    half = (room != null ? room.width : 7.4f) * 0.5f, end = 1.5f + (room != null ? room.depth : 11.5f) });
            }
        }

        void Update()
        {
            if (player == null)
            {
                if (Time.time < findAt) return;
                findAt = Time.time + 2f;
                player = FindFirstObjectByType<RanchPlayer>();
                if (player == null) return;
                Find();
            }
            if (RanchClock.Instance == null) return;

            CharacterController body = player.Riding && player.Mount != null ? player.Mount.GetComponent<CharacterController>() : player.GetComponent<CharacterController>();
            Transform mover = body != null ? body.transform : player.transform;
            Vector3 pos = mover.position;
            Vector3 vel = body != null ? body.velocity : Vector3.zero;
            vel.y = 0f;

            string line = ClosedAt(pos, body, out bool inside);
            // Coming toward a shut door: the hours show before the step (a point 2.5 m ahead along the way you move).
            string ahead = null;
            if (line == null && vel.sqrMagnitude > 0.25f)
                ahead = ClosedAt(pos + vel.normalized * 2.5f, body, out _);

            if (line != null && inside && !wasInside && haveOutside && (pos - lastOutside).sqrMagnitude < 25f)
            {
                // Stepped in from outside while it is shut: back onto the step. (A jump from far away, such as a
                // fast-travel arrival, is left alone: there is no step to put the player back on.)
                bool was = body != null && body.enabled;
                if (body != null) body.enabled = false;
                mover.position = lastOutside;
                if (body != null) body.enabled = was;
                Physics.SyncTransforms();
                Say(line);
                return;
            }
            if (!inside) { lastOutside = pos; haveOutside = true; }
            wasInside = inside;
            if (ahead != null) Say(ahead);
            else if (line != null && !inside) Say(line);
        }

        void Say(string line)
        {
            if (line == lastLine && Time.time < noteAt) return;
            lastLine = line;
            noteAt = Time.time + 3.5f;
            Gathering.Note(line);
        }

        /// <summary>The "closed" line for the shut shop or landmark at this point, or null. inside is true when the
        /// point is in any shop room or under any landmark with hours, open or not.</summary>
        string ClosedAt(Vector3 p, CharacterController body, out bool inside)
        {
            inside = false;
            foreach (var d in doors)
            {
                Vector3 r = p - d.at;
                if (r.sqrMagnitude > 30f * 30f) continue;
                float into = Vector3.Dot(r, d.inward), across = Vector3.Dot(r, d.side);
                if (r.y < -1.5f || r.y > 4f || Mathf.Abs(across) > d.half) continue;
                if (into > 1.65f && into < d.end)
                {
                    inside = true;
                    return ShopHours.ClosedLine(d.name);
                }
                // On the step in front of a shut door: show the hours (no push).
                if (into > -1.5f && into <= 1.65f && Mathf.Abs(across) < 1.6f && ShopHours.ClosedLine(d.name) is string l)
                    return l;
            }
            var ground = new Vector2(p.x, p.z);
            if (!City.Contains(ground) && !Vineyard.Contains(ground)) return null;
            foreach (var t in grounds)
            {
                if (t == null) continue;
                Vector3 l = t.InverseTransformPoint(p);
                if (l.y < -1.5f || l.y > 15f) continue;
                var size = Walled[t.name];
                if (size.round ? l.x * l.x + l.z * l.z > size.x * size.x : Mathf.Abs(l.x) > size.x || Mathf.Abs(l.z) > size.z) continue;
                inside = true;
                return ShopHours.PlaceClosedLine(t.name);
            }
            float top = body != null ? body.bounds.max.y + 0.15f : p.y + 2f;
            int n = Physics.RaycastNonAlloc(new Vector3(p.x, top, p.z), Vector3.up, Ups, 45f, ~0, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++)
            {
                string model = ModelOf(Ups[i].collider);
                if (model.Length == 0) continue;
                if (model == "LmLanternGate" && !InLanternShop(Ups[i].collider, p)) continue;     // its lane and gates are a street
                inside = true;
                return ShopHours.PlaceClosedLine(model);
            }
            return null;
        }

        /// <summary>True in one of the Lantern District's eight shops (B1736): four down each side of the lane, two on each side
        /// of the crossing, every room 7 to 16 m out from the middle of the lane (lantern_district() in build_landmarks.py).</summary>
        static bool InLanternShop(Collider c, Vector3 p)
        {
            var t = c.transform;
            while (t != null && t.name != "LmLanternGate") t = t.parent;
            if (t == null) return false;
            Vector3 l = t.InverseTransformPoint(p);
            float x = Mathf.Abs(l.x), z = Mathf.Abs(l.z);
            return x > 7.15f && x < 16.2f && z > 5f && z < 25f;
        }

        /// <summary>The landmark model (World/Places child name, such as "LmMuseum") a collider belongs to, or "".</summary>
        string ModelOf(Collider c)
        {
            if (c == null) return "";
            int id = c.GetInstanceID();
            if (modelOf.TryGetValue(id, out string m)) return m;
            m = "";
            for (var t = c.transform; t != null; t = t.parent)
                if (ShopHours.PlaceHours(t.name, out _, out _, out _)) { m = t.name; break; }
            modelOf[id] = m;
            return m;
        }
    }
}
