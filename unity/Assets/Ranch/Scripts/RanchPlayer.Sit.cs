using UnityEngine;

namespace Ranch
{
    /// <summary>Sitting down (user, Dec 25, 2026, B1439: "Person should be able to sit in chairs/on benches. Button to
    /// sit."). On foot, a Sit button shows while a chair, bench, stool, sofa, couch, settee, pew or seat is within reach
    /// in front of you, anywhere in the game: the ranch house and porch, the town, the city and its interiors, parks,
    /// the theater and the lodgings. You turn and sit down on it, facing out from it, and the camera comes down
    /// with you; you can still look around. Stand up, or push to walk, and you get up where you sat down from.
    /// Seats are found by name, so any new chair or bench that is named as one works without more code.
    /// Seats built into bigger models (a Grand Hotel sofa, a City Horse Market bench, a theater row; B1444) are found
    /// by the sit points the builders leave on them (World.SeatSpot); a theater seat with someone in it is taken.</summary>
    public partial class RanchPlayer
    {
        static readonly string[] SeatWords = { "chair", "bench", "stool", "sofa", "couch", "settee", "pew", "seat", "loveseat", "ottoman" };
        // Things with those words in their names that are not for sitting on, or not like this.
        static readonly string[] NotSeats = { "workbench", "seesaw", "swing", "saddle", "stirrup", "anchor", "clamp", "highchair", "wheelchair", "car", "truck" };
        const float SeatReach = 1.5f;

        bool sitting, seatReady;
        float seatCheckAt;
        Transform seatFound;
        Vector3 seatSpot, seatFace, sitFrom;
        float seatFloor, seatTop;
        readonly Collider[] seatHits = new Collider[24];

        /// <summary>True while seated (other HUD code can hide its buttons).</summary>
        public bool Sitting => sitting;

        static bool IsSeatName(string n)
        {
            if (string.IsNullOrEmpty(n)) return false;
            n = n.ToLowerInvariant();
            bool seat = false;
            foreach (var w in SeatWords) if (n.Contains(w)) { seat = true; break; }
            if (!seat) return false;
            foreach (var w in NotSeats) if (n.Contains(w)) return false;
            return true;
        }

        /// <summary>The seat a collider belongs to: the collider's own object or one of its four nearest parents,
        /// whichever is named as a seat. Nothing on a horse, a vehicle or a person.</summary>
        static Transform SeatOf(Collider c)
        {
            if (c == null || c is TerrainCollider || c.isTrigger) return null;
            if (c.GetComponentInParent<RanchHorse>() != null || c.GetComponentInParent<CharacterController>() != null) return null;
            if (c.GetComponentInParent<Vehicles.VehicleDrive>() != null) return null;
            Transform t = c.transform;
            for (int i = 0; i < 5 && t != null; i++, t = t.parent)
                if (IsSeatName(t.name)) return t;
            return null;
        }

        /// <summary>Bounds of what is drawn of the seat (its colliders when it draws nothing of its own).</summary>
        static bool SeatBounds(Transform seat, out Bounds b)
        {
            b = default;
            bool any = false;
            foreach (var r in seat.GetComponentsInChildren<Renderer>())
            {
                if (!r.enabled) continue;
                if (!any) { b = r.bounds; any = true; } else b.Encapsulate(r.bounds);
            }
            if (any) return true;
            foreach (var c in seat.GetComponentsInChildren<Collider>())
            {
                if (c.isTrigger) continue;
                if (!any) { b = c.bounds; any = true; } else b.Encapsulate(c.bounds);
            }
            return any;
        }

        /// <summary>A seat within reach in front of you, where you would sit on it and which way you would face.</summary>
        bool FindSeat()
        {
            Vector3 fwd = transform.forward;
            fwd.y = 0f;
            if (fwd.sqrMagnitude < 1e-4f) return false;
            fwd.Normalize();
            Vector3 feet = transform.position;
            int n = Physics.OverlapSphereNonAlloc(feet + Vector3.up * 0.5f + fwd * 0.7f, SeatReach * 0.75f, seatHits, ~0, QueryTriggerInteraction.Ignore);
            Transform best = null;
            float bestScore = float.MaxValue;
            Vector3 bestSpot = Vector3.zero;
            Bounds bestB = default;
            for (int i = 0; i < n; i++)
            {
                var seat = SeatOf(seatHits[i]);
                if (seat == null || seat == best) continue;
                if (seat.GetComponentInChildren<global::World.SeatSpot>(true) != null) continue;   // it has exact places to sit, below
                if (!SeatBounds(seat, out Bounds b)) continue;
                // Not something up on a shelf or down a step: its foot near your feet, and not taller than a high stool.
                if (Mathf.Abs(b.min.y - feet.y) > 0.45f || b.size.y < 0.3f || b.size.y > 2.2f) continue;
                if (b.size.x > 6f || b.size.z > 6f) continue;                        // a whole grandstand or room
                // Sit at the place on it nearest you, kept a little in from its ends.
                Vector3 c = b.center;
                Vector3 half = new Vector3(Mathf.Max(0f, b.extents.x - 0.3f), 0f, Mathf.Max(0f, b.extents.z - 0.3f));
                Vector3 spot = new Vector3(Mathf.Clamp(feet.x, c.x - half.x, c.x + half.x), 0f, Mathf.Clamp(feet.z, c.z - half.z, c.z + half.z));
                Vector3 to = spot - new Vector3(feet.x, 0f, feet.z);
                float d = to.magnitude;
                if (d > SeatReach) continue;
                float facing = d > 0.05f ? Vector3.Dot(to / d, fwd) : 1f;
                if (facing < 0.2f) continue;                                          // it must be in front of you
                float score = d + (1f - facing) * 0.8f;
                if (score < bestScore && RanchSight.Clear(feet, new Vector3(spot.x, feet.y, spot.z))) { bestScore = score; best = seat; bestSpot = spot; bestB = b; }   // not through a wall (B1907)
            }
            // Seats built into bigger models (B1444): the sit points the builders left on sofas, chairs, benches,
            // pews, stools, stands and theater rows (global::World.SeatSpot, from World/Data/seats.json).
            global::World.SeatSpot bestSpotSeat = null;
            var places = global::World.SeatSpot.All;
            for (int i = 0; i < places.Count; i++)
            {
                var place = places[i];
                if (place == null || !place.Free) continue;
                Vector3 p = place.transform.position;
                float dx = p.x - feet.x, dz = p.z - feet.z;
                if (dx * dx + dz * dz > SeatReach * SeatReach) continue;
                float scale = place.transform.lossyScale.y;
                float floor = p.y - place.height * scale;
                if (Mathf.Abs(floor - feet.y) > 0.45f) continue;                     // not up a tier or down a step
                Vector3 to = new Vector3(dx, 0f, dz);
                float d = to.magnitude;
                float facing = d > 0.05f ? Vector3.Dot(to / d, fwd) : 1f;
                if (facing < 0.2f) continue;
                float score = d + (1f - facing) * 0.8f;
                if (score < bestScore && RanchSight.Clear(feet, new Vector3(p.x, feet.y, p.z))) { bestScore = score; bestSpotSeat = place; }
            }
            if (bestSpotSeat != null)
            {
                Vector3 p = bestSpotSeat.transform.position;
                seatFound = bestSpotSeat.transform;
                seatTop = bestSpotSeat.height * bestSpotSeat.transform.lossyScale.y;
                seatFloor = p.y - seatTop;
                Vector3 front = bestSpotSeat.transform.forward;
                front.y = 0f;
                front = front.sqrMagnitude > 1e-4f ? front.normalized : -fwd;
                // A stool or a bench with no back: sit facing whichever way you came up to it.
                Vector3 toward = new Vector3(feet.x - p.x, 0f, feet.z - p.z);
                // A piano's bench (B2026): always facing the keys, whichever way you came up to it.
                seatPiano = IsPianoBench(bestSpotSeat);
                if (!bestSpotSeat.back && !seatPiano && Vector3.Dot(front, toward) < 0f) front = -front;
                seatFace = front;
                seatSpot = new Vector3(p.x, seatFloor, p.z) - front * 0.03f;
                return true;
            }
            seatFound = best;
            seatPiano = false;
            if (best == null) return false;
            seatFloor = bestB.min.y;
            // The seat itself: feel down onto it from above, on its own colliders; else the usual seat height.
            float top = -1f;
            Vector3 from = new Vector3(bestSpot.x, bestB.max.y + 0.2f, bestSpot.z);
            var downs = Physics.RaycastAll(from, Vector3.down, bestB.size.y + 0.4f, ~0, QueryTriggerInteraction.Ignore);
            foreach (var h in downs)
            {
                if (SeatOf(h.collider) != best) continue;
                float y = h.point.y - seatFloor;
                if (y >= 0.3f && y <= 0.8f && h.normal.y > 0.7f) top = Mathf.Max(top, y);
            }
            seatTop = top > 0f ? top : Mathf.Clamp(bestB.size.y * 0.5f, 0.42f, 0.5f);
            // Face out from it: toward where you stand, squared to the seat's own front, back or sides.
            Vector3 away = new Vector3(feet.x - bestSpot.x, 0f, feet.z - bestSpot.z);
            if (away.sqrMagnitude < 1e-4f) away = -fwd;
            away.Normalize();
            Vector3 f = best.forward, r = best.right;
            f.y = 0f; r.y = 0f;
            Vector3 face = away;
            float bestDot = 0.5f;                                                      // only snap when one is close
            foreach (var axis in new[] { f, -f, r, -r })
            {
                if (axis.sqrMagnitude < 1e-4f) continue;
                float dot = Vector3.Dot(axis.normalized, away);
                if (dot > bestDot) { bestDot = dot; face = axis.normalized; }
            }
            seatFace = face;
            // Sit back on it: the hips a little behind the front edge, toward the middle of the seat.
            seatSpot = new Vector3(bestSpot.x, seatFloor, bestSpot.z) - face * 0.08f;
            return true;
        }

        void SitDown()
        {
            if (seatFound == null) return;
            sitting = true;
            seatReady = false;
            jumping = false;
            sitFrom = transform.position;
            body.enabled = false;
            velocity = Vector3.zero;
            fallSpeed = 0f;
            transform.position = seatSpot;
            yaw = Mathf.Atan2(seatFace.x, seatFace.z) * Mathf.Rad2Deg;
            ApplyLook();
            // Most seats stand against a wall, with no room for the camera behind you: it goes round to the nearest side
            // that has room, unless you turn it yourself.
            swingTo = SeatView(seatSpot + Vector3.up * (seatTop + 0.68f), yaw);
            swingBehind = true;
            playing = seatPiano;
            if (playing && Application.isPlaying) GameSound.PianoMusic.Play(seatSpot + seatFace * 0.9f + Vector3.up * 0.8f);
        }

        bool seatPiano, playing;

        /// <summary>The bench of a grand piano, as Tools/world/build_landmarks.py grand_piano() lists it in seats.json:
        /// 78 cm wide, 36 cm deep, 50.5 cm high, with no back.</summary>
        public static bool IsPianoBench(global::World.SeatSpot s) =>
            !s.back && Mathf.Abs(s.width - 0.78f) < 0.02f && Mathf.Abs(s.depth - 0.36f) < 0.02f && Mathf.Abs(s.height - 0.505f) < 0.02f;

        /// <summary>At the piano, both hands on the keys, moving along them a little as the music goes.</summary>
        void HandsOnKeys()
        {
            if (!playing) return;
            KeyHands(seatSpot, seatFace, seatTop, Time.time, out Vector3 l, out Vector3 r);
            HoldAt(l, r);
        }

        /// <summary>Where the hands rest on a piano's keys from a bench at spot, facing face, its top seatTop over the floor.</summary>
        public static void KeyHands(Vector3 spot, Vector3 face, float seatTop, float t, out Vector3 left, out Vector3 right)
        {
            Vector3 side = Vector3.Cross(Vector3.up, face).normalized;
            Vector3 keys = spot + face * 0.4f + Vector3.up * (seatTop + 0.3f);
            left = keys - side * (0.2f + 0.06f * Mathf.Sin(t * 1.7f)) + Vector3.up * 0.02f * Mathf.Abs(Mathf.Sin(t * 6.1f));
            right = keys + side * (0.18f + 0.07f * Mathf.Sin(t * 1.3f + 1f)) + Vector3.up * 0.02f * Mathf.Abs(Mathf.Sin(t * 7.3f + 2f));
        }

        public void StandUp()
        {
            if (!sitting) return;
            sitting = false;
            if (playing) { playing = false; GameSound.PianoMusic.Stop(); }
            // Back where you stood, facing the way you sat, so you don't stand up inside the chair. If something else
            // moved you meanwhile (travel on the map, a bed, a cutscene), you stay where it put you.
            Vector3 gap = transform.position - seatSpot;
            if (gap.sqrMagnitude < 1f) transform.position = sitFrom;
            body.enabled = true;
            fallSpeed = -1f;
            seatCheckAt = Time.time + 0.6f;
            swingBehind = true; swingTo = 0f;      // seated, you may have been looking at your own face
        }

        /// <summary>Seated: two fingers swing the camera round you; a push on the stick stands you up.</summary>
        void SitStep(Vector2 move)
        {
            Vector3 gap = transform.position - seatSpot;
            if (gap.sqrMagnitude > 1f) { StandUp(); return; }
            HandsOnKeys();
            if (Mathf.Abs(move.y) > 0.6f) StandUp();
        }

        void UpdateSeatCheck()
        {
            if (sitting || Time.time < seatCheckAt) return;
            seatCheckAt = Time.time + 0.25f;
            seatReady = mount == null && leading == null && !hopping && !Swimming && body.enabled && body.isGrounded && !RanchMap.IsOpen
                        && nearHorse == null && FindSeat();
        }

        Rect SitRect() => RanchHud.ActionSlot(1, 1);

        void DrawSit()
        {
            if (mount != null || RanchMap.IsOpen) return;
            if (sitting) { if (Ranch.RanchHud.Button(SitRect(), "Stand up", buttonStyle)) StandUp(); return; }
            if (seatReady && nearStation == null && Ranch.RanchHud.Button(SitRect(), "Sit", buttonStyle))
            {
                if (FindSeat()) SitDown();
            }
        }

        bool OverSit(Vector2 gui) => mount == null && (sitting || (seatReady && nearStation == null)) && SitRect().Contains(gui);

        /// <summary>For the build's report: whether a name reads as a seat.</summary>
        public static bool SeatNamed(string n) => IsSeatName(n);

        /// <summary>For the build's stills: where the hips go, the floor and the way you face, while seated.</summary>
        public void SeatNow(out Vector3 hips, out float floor, out float faceYaw)
        {
            hips = new Vector3(seatSpot.x, seatFloor + seatTop, seatSpot.z);
            floor = seatFloor;
            faceYaw = yaw;
        }

        /// <summary>For the build's stills: stand up again.</summary>
        public void StandForStill() => StandUp();

        /// <summary>For the build's stills: sit on the seat in front, as the Sit button does. False when there is none.</summary>
        public bool SitForStill()
        {
            if (body == null) body = GetComponent<CharacterController>();
            if (!FindSeat()) return false;
            SitDown();
            if (view != null) view.localPosition = new Vector3(0f, seatTop + 0.8f, 0f);      // the stills look out from the sitter's eyes
            return true;
        }
    }
}
