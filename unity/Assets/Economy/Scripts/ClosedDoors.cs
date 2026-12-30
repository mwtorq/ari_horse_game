using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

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
        class ShopDoor { public string name; public Vector3 at, inward, side; public float half, end; public GameObject shut, door, swing; }

        readonly List<ShopDoor> doors = new List<ShopDoor>();
        readonly Dictionary<int, string> modelOf = new Dictionary<int, string>();   // collider id -> landmark model (or "")
        RanchPlayer player;
        float findAt, noteAt;
        string lastLine;
        bool wasInside, letIn;
        Vector3 lastOutside;
        bool haveOutside, haveLast;
        Vector3 lastPos;
        float doorsAt;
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

        // Places with a street through them and a bed for the night (B1736; user, Dec 26, 2026: "Can still enter closed businesses
        // (like the city horse market shop)"): only these buildings shut. Middle x and z, half width and half depth in the model's
        // own directions (build_horse_market.py): the sale hall, the two barns, the hay barn and the farrier's shed.
        // Ridge Vineyard's farm shop and winery are here too (B1779; user, Dec 27, 2026: "Was able to get in and now I can't get
        // out"): their collider boxes have no ceiling, so a ray up found a roof only under the door's lintel. A quick step
        // passed it, the room counted as outdoors, and the same lintel then held the player in.
        static readonly Dictionary<string, Rect[]> Halls = new Dictionary<string, Rect[]>
        {
            { "LM_HorseMarket", new[] { Box(38f, 12f, 18f, 24f), Box(-14f, 12f, 6.3f, 24f), Box(-35f, 12f, 6.3f, 24f), Box(-54.5f, 22f, 7.5f, 12f), Box(6f, -26f, 4.5f, 3f) } },
            { "RidgeTasting", new[] { Box(0f, 0f, 5.5f, 4f) } }, { "RidgeWinery", new[] { Box(0f, 0f, 5.5f, 8.5f) } },
        };
        static Rect Box(float x, float z, float halfX, float halfZ) => new Rect(x - halfX, z - halfZ, halfX * 2f, halfZ * 2f);
        readonly List<Transform> halls = new List<Transform>();

        // Made anew with every scene that has the player in it. The game starts in a small loading scene (RanchBootLoader): made
        // once at the start, this went away with that scene, and no shop ever shut on a device (B1736; user, Dec 26, 2026:
        // "still shows "open" and can be entered").
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            if (FindFirstObjectByType<RanchPlayer>() == null || FindFirstObjectByType<ClosedDoors>() != null) return;
            new GameObject("Closed Doors").AddComponent<ClosedDoors>();
        }

        /// <summary>For the build's night check (Economy/Editor/ClosedCheck.cs): the same start as a loaded scene gets.</summary>
        public static ClosedDoors BeginCheck()
        {
            OnSceneLoaded(default, LoadSceneMode.Single);
            var c = FindFirstObjectByType<ClosedDoors>();
            if (c != null) c.Find();
            return c;
        }

        /// <summary>For the check: forgets where the walker was.</summary>
        public void Forget() { haveLast = haveOutside = wasInside = letIn = false; lastLine = null; }

        /// <summary>What the player was last told at a shut door.</summary>
        public string LastLine => lastLine;

        /// <summary>The buildings that shut in a place with a street through it (for the check).</summary>
        public static Rect[] HallsOf(string model) => Halls.TryGetValue(model, out var h) ? h : null;

        void Find()
        {
            doors.Clear();
            grounds.Clear();
            halls.Clear();
            foreach (var t in FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (Walled.ContainsKey(t.name)) { grounds.Add(t); continue; }
                if (Halls.ContainsKey(t.name)) { halls.Add(t); continue; }
                if (!t.name.StartsWith("ShopDoor ")) continue;
                string n = t.name.Substring(9);
                var outDir = t.forward; outDir.y = 0f;
                if (outDir.sqrMagnitude < 0.01f) continue;
                outDir.Normalize();
                var room = t.GetComponent<World.ShopRoom>();
                doors.Add(new ShopDoor { name = n, at = t.position, inward = -outDir, side = new Vector3(outDir.z, 0f, -outDir.x),
                    half = (room != null ? room.width : 7.4f) * 0.5f, end = 1.5f + (room != null ? room.depth : 11.5f),
                    shut = room != null ? room.shut : null, door = room != null ? room.door : null, swing = room != null ? room.swing : null });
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

            if (Time.time >= doorsAt) { doorsAt = Time.time + 0.5f; ShowDoors(pos); }
            Step(mover, body, vel);
        }

        /// <summary>Keeps this walker out of whatever is shut where it stands now; true when it was set back outside. The build's
        /// night check walks into every shop and landmark with this same step.</summary>
        public bool Step(Transform mover, CharacterController body, Vector3 vel)
        {
            Vector3 pos = mover.position;
            string line = ClosedAt(pos, body, out bool inside);
            // Set down in a place that is shut, by the map or a loaded game: out onto the nearest open ground.
            // Someone already inside at closing time may still take its elevator or finish a show there.
            float moved = haveLast ? (pos - lastPos).magnitude : float.MaxValue;
            bool jumped = moved > (wasInside ? 200f : 5f);
            // A shop's walls hold by rule as well (B1937; user, Dec 29, 2026: "Walls not solid", standing in the front wall of
            // Ray's Clothing): a step that takes you through a wall or a window, in or out, at any hour, is taken back. Only the
            // doorway leads in. This holds even where the wall's own solid shape fails on a device.
            // Homes, hotels and every other walk-in building too, by the lines of their walls (World.SolidWalls).
            if (haveLast && (moved < 1.5f && ThroughWall(lastPos, pos, out string wall) || moved < 0.75f && World.SolidWalls.Crossed(lastPos, pos, out wall)))
            {
                MoveTo(mover, body, lastPos);
                if (Time.time > wallNoteAt)
                {
                    wallNoteAt = Time.time + 5f;
                    bool solid = Physics.Linecast(lastPos + Vector3.up * 1.2f, pos + Vector3.up * 1.2f, ~0, QueryTriggerInteraction.Ignore);
                    Debug.Log($"[Shops] a step through the wall of {wall} was taken back at {pos.x:F1}, {pos.y:F1}, {pos.z:F1} (something solid there: {(solid ? "yes" : "NO")})");
                }
                return true;
            }
            haveLast = true;
            lastPos = pos;
            if (line != null && inside && jumped && OpenGround(pos, out Vector3 street))
            {
                MoveTo(mover, body, street);
                lastPos = lastOutside = street;
                haveOutside = true;
                wasInside = false;
                Say(line);
                return true;
            }
            // Someone who is in is never held in (B1779): from the moment they are inside until they stand in the open again, no
            // step is set back, even where a gap in the roof looks like outdoors.
            if (letIn ? !inside && !World.WorldCamp.WalledIn(pos) : jumped && !inside && World.WorldCamp.WalledIn(pos)) letIn = !letIn;
            // Coming toward a shut door: the hours show before the step (a point 2.5 m ahead along the way you move).
            string ahead = null;
            if (line == null && vel.sqrMagnitude > 0.25f)
                ahead = ClosedAt(pos + vel.normalized * 2.5f, body, out _);

            if (line != null && inside && !wasInside && !letIn && haveOutside && (pos - lastOutside).sqrMagnitude < 25f)
            {
                // Stepped in from outside while it is shut: back onto the step.
                MoveTo(mover, body, lastOutside);
                lastPos = lastOutside;
                Say(line);
                return true;
            }
            if (!inside) { lastOutside = pos; haveOutside = true; }
            wasInside = inside;
            if (inside) letIn = true;
            if (ahead != null) Say(ahead);
            else if (line != null && !inside) Say(line);
            return false;
        }

        float wallNoteAt;
        const float DoorHalf = 0.9f, WallMid = 0.125f;      // the doorway is 1.5 m wide; the walls are 0.25 m thick

        /// <summary>True when the way from a to b crosses the middle of a wall of a shop with a door, anywhere but in its doorway.</summary>
        bool ThroughWall(Vector3 a, Vector3 b, out string shop)
        {
            shop = null;
            foreach (var d in doors)
            {
                if (d.door == null) continue;                               // an open barn (Rosa's, Juan's)
                Vector3 ra = a - d.at, rb = b - d.at;
                if (rb.sqrMagnitude > 30f * 30f) continue;
                if (ra.y < -1.5f || ra.y > 4f || rb.y < -1.5f || rb.y > 4f) continue;
                float ia = Vector3.Dot(ra, d.inward), ib = Vector3.Dot(rb, d.inward);
                float ca = Mathf.Abs(Vector3.Dot(ra, d.side)), cb = Mathf.Abs(Vector3.Dot(rb, d.side));
                bool wa = ia > 1.5f + WallMid && ia < d.end - WallMid && ca < d.half - WallMid;
                bool wb = ib > 1.5f + WallMid && ib < d.end - WallMid && cb < d.half - WallMid;
                if (wa == wb) continue;
                if (ca < DoorHalf && cb < DoorHalf && Mathf.Max(ia, ib) < 3.2f) continue;      // through the doorway
                shop = d.name;
                return true;
            }
            return false;
        }

        static void MoveTo(Transform mover, CharacterController body, Vector3 at)
        {
            bool was = body != null && body.enabled;
            if (body != null) body.enabled = false;
            mover.position = at;
            if (body != null) body.enabled = was;
            Physics.SyncTransforms();
        }

        /// <summary>Shuts the door and turns the OPEN sign to CLOSED at every shop near the player that is shut now (B1749; user,
        /// Dec 26, 2026: "Make sure this sign changes for any business when open or closed"). From inside, the door still lets you out.</summary>
        public void ShowDoors(Vector3 p)
        {
            foreach (var d in doors)
            {
                if (d.shut == null) continue;
                Vector3 r = p - d.at;
                bool shut = r.sqrMagnitude < 150f * 150f && ShopHours.ClosedLine(d.name) != null;
                // The sign goes by the hours alone. The door never shuts on someone in the doorway or still inside, and one that is
                // shut opens only for a person well past it (B1770; user, Dec 27, 2026: "It flipped the open sign too": both used to
                // go when someone leaned in).
                if (d.shut.activeSelf != shut) d.shut.SetActive(shut);
                if (d.door == null) continue;
                float into = Vector3.Dot(r, d.inward), across = Mathf.Abs(Vector3.Dot(r, d.side));
                bool stand = into < d.end && (into > 2.2f ? across < d.half : into > 1.05f && !d.door.activeSelf && across < 1.4f);
                if (d.door.activeSelf == stand) d.door.SetActive(!stand);
                // While it is open, and for the last one out, the doors swing for you (B1910).
                bool swings = r.sqrMagnitude < 90f * 90f && !(shut && d.door.activeSelf);
                if (d.swing != null && d.swing.activeSelf != swings) d.swing.SetActive(swings);
            }
        }

        /// <summary>The nearest clear, level spot that is not inside any shop or landmark, up to 60 m away.</summary>
        bool OpenGround(Vector3 p, out Vector3 spot)
        {
            spot = p;
            for (float r = 2f; r < 60f; r += 1.5f)
                for (int k = 0; k < 16; k++)
                {
                    float a = k * Mathf.PI / 8f;
                    Vector3 q = p + new Vector3(Mathf.Sin(a) * r, 0f, Mathf.Cos(a) * r);
                    if (!Physics.Raycast(q + Vector3.up * 1.5f, Vector3.down, out var hit, 6f, ~0, QueryTriggerInteraction.Ignore) || hit.normal.y < 0.85f) continue;
                    q.y = hit.point.y + 0.08f;
                    ClosedAt(q, null, out bool inside);
                    if (inside || Physics.CheckCapsule(q + Vector3.up * 0.7f, q + Vector3.up * 1.7f, 0.5f, ~0, QueryTriggerInteraction.Ignore)) continue;
                    spot = q;
                    return true;
                }
            return false;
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
            foreach (var t in halls)
            {
                if (t == null) continue;
                Vector3 l = t.InverseTransformPoint(p);
                if (l.y < -1.5f || l.y > 15f) continue;
                foreach (var hall in Halls[t.name])
                    if (hall.Contains(new Vector2(l.x, l.z))) { inside = true; return ShopHours.PlaceClosedLine(t.name); }
            }
            // Up to the ceiling, then down onto the roof: glass domes and the concert hall's shell have no underside to hit.
            float top = body != null ? body.bounds.max.y + 0.15f : p.y + 2f;
            for (int way = 0; way < 2; way++)
            {
                int n = Physics.RaycastNonAlloc(new Vector3(p.x, way == 0 ? top : top + 45f, p.z), way == 0 ? Vector3.up : Vector3.down, Ups, 45f, ~0, QueryTriggerInteraction.Ignore);
                for (int i = 0; i < n; i++)
                {
                    string model = ModelOf(Ups[i].collider);
                    if (model.Length == 0 || Halls.ContainsKey(model)) continue;
                    if (model == "LmLanternGate" && !InLanternShop(Ups[i].collider, p)) continue;     // its lane and gates are a street
                    inside = true;
                    return ShopHours.PlaceClosedLine(model);
                }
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
