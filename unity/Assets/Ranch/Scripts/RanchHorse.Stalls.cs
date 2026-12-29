using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The paths a horse walks into and out of the stalls of the home barn and its wings (B450, B453, B1847, B1852).
    /// They go through the gate. Until Dec 28, 2026 they went at the middle of the stall's front, 1.45 m beside the gate, so every horse
    /// walked up to solid boards, stood there for seven seconds and was then set down on the other side; let out all together,
    /// they were set down on top of each other in the aisle by the door (user: "“Turn out all” and horses stay at entrance to barn").
    /// The curves were tried in a model of the stall with the horse's own size, pace and steering.
    /// </summary>
    public partial class RanchHorse
    {
        bool routeTurnFirst;             // stepping round in its stall before it walks out

        /// <summary>The stall the horse stands in, or null.</summary>
        RanchStall StallHere()
        {
            foreach (var st in RanchStall.All()) if (st != null && st.Holds(transform.position)) return st;
            return null;
        }

        RanchStall roomStall;
        float roomLook, roomTurn;

        /// <summary>A horse too long for its stall turns its head to the side when it faces the front, as a real one does, so its
        /// nose stays behind the boards (B1877). Returns the turn of the neck, degrees to the right.</summary>
        float StallRoom(float dt)
        {
            if (Time.time > roomLook) { roomLook = Time.time + 0.5f; roomStall = route == null ? StallHere() : null; }
            float want = 0f;
            if (roomStall != null && route == null && Vector3.Dot(transform.forward, roomStall.transform.forward) > 0.6f && neck.Length > 1 && neck[0].childCount > 0)
            {
                Vector3 nose = neck[0].position;
                float far = 0f;
                foreach (Transform c in neck[0])
                {
                    float d = (c.position - neck[0].position).sqrMagnitude;
                    if (d > far) { far = d; nose = c.position; }
                }
                float over = RanchStall.Front + 0.22f - roomStall.Out(nose), reach = Vector3.Dot(nose - neck[neck.Length - 1].position, transform.forward);
                if (over > 0f && reach > 0.2f)
                {
                    // Each joint takes its share of the turn, so the nose gets about two thirds of it.
                    float turn = Mathf.Acos(Mathf.Clamp(1f - over / reach, 0.5f, 1f)) * Mathf.Rad2Deg * 1.5f;
                    Vector3 open = roomStall.transform.right * (roomStall.runs * (roomStall.Along(transform.position) > 2f ? -1f : 1f));
                    want = Mathf.Min(turn, 70f) * (Vector3.Dot(open, transform.right) < 0f ? -1f : 1f);
                }
            }
            roomTurn = Mathf.MoveTowards(roomTurn, want, 45f * dt);
            return roomTurn;
        }

        void SetRoute(List<Vector3> points, RanchStall stall, bool outward, bool field)
        {
            // Points close together along the way, so the horse always has one a stride ahead to walk at.
            var dense = new List<Vector3>();
            Vector3 last = transform.position;
            foreach (var p in points)
            {
                Vector3 gap = p - last;
                gap.y = 0f;
                int steps = Mathf.Max(1, Mathf.CeilToInt(gap.magnitude / 0.3f));
                for (int k = 1; k <= steps; k++) dense.Add(Vector3.Lerp(last, p, k / (float)steps));
                last = p;
            }
            route = dense.ToArray();
            routeAt = 0;
            routeStall = stall;
            routeOut = outward;
            routeField = field;
            routeTurnFirst = outward && StallHere() != null;
            routeStuck = 0f;
            routePhase = 0;
            routeTurn = 0f;
            routePace = -1f;
            routeWas = transform.position;
            wandering = false;
            grazing = false;
            toTrough = false;
            balked = false;
            fleeUntil = 0f;
            Sprinting = false;
            Backing = false;
        }

        /// <summary>Whether the walk it is on goes past this spot within the next so many meters.</summary>
        public bool WayGoesBy(Vector3 spot, float within)
        {
            if (route == null || routePhase != 0) return false;
            Vector3 last = transform.position;
            float gone = 0f;
            for (int i = routeAt; i < route.Length && gone <= within; i++)
            {
                Vector3 step = route[i] - last, off = route[i] - spot;
                step.y = off.y = 0f;
                gone += step.magnitude;
                last = route[i];
                if (off.sqrMagnitude < 0.2f) return true;
            }
            return false;
        }

        // The middle of the way in front of a stall, in the stall's measures: the barn's aisle, or a wing's narrower walk.
        static float Lane(RanchStall st) => st.wing != null ? 0.95f : 0f;

        /// <summary>From where it stands in this stall through the gate and round onto the aisle; toward is 1 or -1 along the row.</summary>
        void AddOut(RanchStall st, float toward, List<Vector3> points)
        {
            float along = st.Along(transform.position);
            foreach (var p in new[] { new Vector2(3.95f, 1.75f), new Vector2(3.6f, 1.3f), new Vector2(3.2f, 0.92f), new Vector2(2.6f, 0.77f), new Vector2(RanchStall.Front, RanchStall.GateAlong) })
                if (p.x <= 2.7f || p.y < along - 0.15f) points.Add(st.Place(p.x, p.y));
            float lane = st.wing != null ? 0.95f : 0.2f, round = st.wing != null ? 1.25f : 1.3f;
            for (int k = 0; k <= 6; k++)
            {
                float a = k * 15f * Mathf.Deg2Rad;
                points.Add(st.Place(lane + round * (1f - Mathf.Sin(a)), RanchStall.GateAlong + toward * round * (1f - Mathf.Cos(a))));
            }
            points.Add(st.Place(Lane(st), RanchStall.GateAlong + toward * (round + 0.5f)));
        }

        /// <summary>From a point on the aisle into this stall.</summary>
        static void AddIn(RanchStall st, Vector3 from, List<Vector3> points)
        {
            // A horse does not turn a square corner. It swings into the gate on a wide curve, as wide as the aisle and the
            // distance left allow.
            float gap = st.Along(from) - RanchStall.GateAlong, side = gap >= 0f ? 1f : -1f, length = Mathf.Abs(gap);
            float radius = Mathf.Clamp(length - 0.3f, 0f, st.wing != null ? 1.3f : 2f);
            if (radius >= 0.9f)
            {
                float far = st.wing != null ? 1.9f - Mathf.Max(radius, 0.95f) : -Mathf.Min(1.1f, Mathf.Max(0f, radius - 0.8f));     // start of the curve, across the aisle
                if (length > radius + 1.4f) points.Add(st.Place(far, RanchStall.GateAlong + side * (radius + 1f)));
                for (int k = 0; k <= 6; k++)
                {
                    float a = k * 15f * Mathf.Deg2Rad;
                    points.Add(st.Place(far + radius * (1f - Mathf.Cos(a)), RanchStall.GateAlong + side * radius * (1f - Mathf.Sin(a))));
                }
            }
            points.Add(st.Place(RanchStall.Front, RanchStall.GateAlong));
            points.Add(st.Place(2.9f, 0.8f));
            points.Add(st.Place(3.6f, 1.05f));
            points.Add(st.Place(4.25f, 1.6f));
        }

        static float Toward(RanchStall st, Vector3 to) => st.Along(to) >= RanchStall.GateAlong ? 1f : -1f;

        /// <summary>Walk to this stall of the home barn or a wing and stand in it. False when it can't start now.</summary>
        public bool GoToStall(RanchStall stall)
        {
            var barn = RanchBarn.Home;
            if (stall == null || barn == null || Jumping || Swimming || body == null) return false;
            if (Leader != null) Lead(null);
            called = false;
            staying = null;
            Transform b = barn.transform;
            var points = new List<Vector3>();
            var here = StallHere();
            if (here != stall)
            {
                bool inBarn = barn.Contains(transform.position);
                var wing = here != null ? here.wing : RanchWing.At(transform.position);
                bool same = stall.wing == wing && (wing != null || inBarn);
                // Between the barn and a wing with its own way out of the barn's back door (B1854).
                var next = same || wing != null && stall.wing != null ? null : wing != null ? wing : inBarn ? stall.wing : null;
                bool through = next != null && next.backWay.Length > 0;
                if (here != null) AddOut(here, through ? Toward(here, b.TransformPoint(next.backWay[wing != null ? next.backWay.Length - 1 : 0])) : Toward(here, same ? stall.Place(0f, RanchStall.GateAlong) : wing != null ? wing.Mouth : barn.DoorOutside), points);
                float door = Mathf.Sign(barn.doorOutside.z);
                if (through) next.WayThrough(wing == null, points);
                else if (!same)
                {
                    if (wing != null) wing.WayOut(points);
                    else if (inBarn) { points.Add(b.TransformPoint(new Vector3(0f, 0f, barn.half.y * door))); points.Add(barn.DoorOutside); }
                    if (stall.wing != null) stall.wing.WayIn(points.Count > 0 ? points[points.Count - 1] : transform.position, points);
                    else
                    {
                        // In through the doorway, down the middle.
                        points.Add(barn.DoorOutside);
                        points.Add(b.TransformPoint(new Vector3(0f, 0f, (barn.half.y + 1.2f) * door)));
                    }
                }
                AddIn(stall, points.Count > 0 ? points[points.Count - 1] : transform.position, points);
            }
            points.Add(stall.Place(4.45f, 2.1f));         // it comes forward a little as it turns round to face the aisle
            SetRoute(points, stall, false, false);
            return true;
        }

        /// <summary>Walk out of the stall the horse stands in, through the gate and onto the aisle toward the barn
        /// door, and stand there (B454). Ridden or loose. False when it is not in a stall.</summary>
        public bool LeaveStall()
        {
            var barn = RanchBarn.Home;
            if (barn == null || body == null || Jumping || Swimming || !InStall) return false;
            var here = StallHere();
            if (here == null) return false;
            if (Leader != null) Lead(null);
            called = false;
            var points = new List<Vector3>();
            float toward = Toward(here, here.wing != null ? here.wing.Mouth : barn.DoorOutside);
            AddOut(here, toward, points);
            points.Add(here.Place(Lane(here), RanchStall.GateAlong + toward * 2.6f));
            SetRoute(points, here, true, false);
            return true;
        }

        // How soon a horse goes: the barn, then the first wing, then the second; the aisle before the stalls; nearer the way
        // out before farther from it.
        float OutRank(RanchBarn barn)
        {
            var wing = RanchWing.At(transform.position);
            Vector3 gap = (wing != null ? wing.Mouth : barn.DoorOutside) - transform.position;
            gap.y = 0f;
            return (wing == null ? 400f : wing.number == 1 ? 200f : 0f) + (InStall ? 0f : 100f) - gap.magnitude;
        }

        bool MyTurnOut(RanchBarn barn)
        {
            if (outTurnSince < 0f) outTurnSince = Time.time;
            if (Time.time - outTurnSince > OutWaitMost) return true;
            float mine = OutRank(barn);
            bool wing = RanchWing.At(transform.position) != null;
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                if (h == null || h == this) continue;
                Vector3 gap = h.transform.position - transform.position;
                gap.y = 0f;
                // One on its way out is not yet clear of this one's way, or, from a wing, still has the barn door to come out of.
                if (h.routeField) { if (gap.magnitude < 5f || (wing && barn.Contains(h.transform.position))) return false; continue; }
                if (!h.WaitingOut(barn)) continue;
                float its = h.OutRank(barn);
                if (its > mine + 0.3f || (Mathf.Abs(its - mine) <= 0.3f && h.GetInstanceID() < GetInstanceID())) return false;
            }
            return true;
        }

        /// <summary>Walk from here, in a stall or on the aisle, out of the barn or the wing and some way into the pasture.</summary>
        void WalkOut(RanchBarn barn)
        {
            Transform b = barn.transform;
            float door = Mathf.Sign(barn.doorOutside.z);
            var points = new List<Vector3>();
            var here = StallHere();
            var wing = here != null ? here.wing : RanchWing.At(transform.position);
            if (here != null) AddOut(here, Toward(here, wing != null ? wing.Mouth : barn.DoorOutside), points);
            Vector3 start, bend;
            if (wing != null)
            {
                wing.WayOut(points);
                start = points[points.Count - 1];
                Vector3 way = points.Count > 1 ? start - points[points.Count - 2] : b.forward;
                way.y = 0f;
                bend = start + way.normalized * 2.5f;
            }
            else
            {
                // Down the middle of the aisle, straight through the doorway, and round onto the grass on a wide curve.
                float z = b.InverseTransformPoint(points.Count > 0 ? points[points.Count - 1] : transform.position).z;
                if ((barn.half.y * door - z) * door > 2.4f) points.Add(b.TransformPoint(new Vector3(0f, 0f, z + door * 1.8f)));
                start = b.TransformPoint(new Vector3(0f, 0f, (barn.half.y + 2f) * door));
                points.Add(start);
                bend = start + b.forward * (door * 3.5f);
            }
            Vector3 mid = RanchPasture.Home.transform.position - start;
            mid.y = 0f;
            Vector3 to = mid.normalized, across = new Vector3(to.z, 0f, -to.x);
            Vector3 end = start + to * Random.Range(8f, 12f) + across * Random.Range(-2f, 2f);
            for (int k = 1; k <= 8; k++)
            {
                float t = k / 8f;
                points.Add(Vector3.Lerp(Vector3.Lerp(start, bend, t), Vector3.Lerp(bend, end, t), t));
            }
            SetRoute(points, null, true, true);
        }
    }
}
