using UnityEngine;

namespace Ranch
{
    // Swimming under water on foot: a low body that fits where a swimmer fits, a height that is kept, ways round what is
    // in front, and the Dive, Down and Up buttons (B1666, B1670).
    public partial class RanchPlayer
    {
        const float StandHeight = 1.75f, StandCenter = 0.9f, StandStep = 0.35f;
        const float LowHeight = 1.0f, LowCenter = 1.15f;     // a swimmer lies flat about the chest: 0.65 to 1.65 m over the feet
        const float FloorGap = 0.4f;                         // the feet float this far over the bed
        /// <summary>How deep you can go off a beach without the scuba set, on one breath.</summary>
        const float FreeDive = 6f;

        float keepY;                      // under the sea: the height you swim at; the floor can lift you over it, never pull you down
        float swimStall, wedged, gearNoteAt;
        bool canDown, canUp, atSurface, lowBody;
        static readonly Collider[] swimNear = new Collider[16];

        /// <summary>Some way down is open, or some way up: the swimming buttons show.</summary>
        bool SwimButtons => mount == null && Swimming && (canDown || canUp);

        /// <summary>Under water the body is low and flat, so it fits under a deck or a fallen mast; else it stands.</summary>
        void SwimBody(bool low)
        {
            if (low == lowBody) return;
            lowBody = low;
            if (low) body.stepOffset = 0.1f;                 // first, so it is never taller than the body
            body.height = low ? LowHeight : StandHeight;
            body.center = new Vector3(0f, low ? LowCenter : StandCenter, 0f);
            if (!low) body.stepOffset = StandStep;
        }

        /// <summary>Height of the floor under a swimmer: the bed, a deck, a crate.</summary>
        float FloorUnder() =>
            Physics.SphereCast(transform.position + Vector3.up * LowCenter, 0.2f, Vector3.down, out RaycastHit hit, 40f, ~0, QueryTriggerInteraction.Ignore)
                ? hit.point.y : -1000f;

        /// <summary>Under the sea city's water: the height to swim at. You keep your height over holes and past edges, so a
        /// low spot never draws you in; close over a gentle floor you follow it down.</summary>
        float SeaLevelAt(float dt)
        {
            float low = FloorUnder() + FloorGap, top = Mathf.Max(low, -SwimChest - 0.6f);
            if (!wasUnderSea) keepY = transform.position.y;
            bool along = Mathf.Max(keepY, low) - low < 0.6f;
            if (diveDir != 0) keepY = Mathf.Max(keepY, low) - diveDir * RanchWater.DiveSpeed * dt;
            else if (along && keepY > low) keepY = Mathf.MoveTowards(keepY, low, 2f * dt);
            keepY = Mathf.Min(keepY, top);
            if (diveDir > 0) keepY = Mathf.Max(keepY, low);
            float level = Mathf.Max(keepY, low);
            canDown = level > low + 0.25f;
            canUp = level < top - 0.25f;
            return level;
        }

        /// <summary>After each move under water. Held down by a ceiling, the height you asked for comes back to where you
        /// are, so Down answers at once. Stopped by something you could swim over or under, you do. And wedged with no way
        /// out at all, you are set in the nearest open water (B1670).</summary>
        void SwimFree(Vector3 wish, Vector3 before, CollisionFlags hit, float dt)
        {
            if (!lowBody || dt <= 0f) { swimStall = wedged = 0f; return; }
            Vector3 at = transform.position;
            if ((hit & CollisionFlags.Above) != 0 && diveDir <= 0) SwimTo(Mathf.Min(SwimAt(), at.y));
            Vector3 went = at - before;
            float along = wish.sqrMagnitude > 0.04f ? Vector3.Dot(went, wish.normalized) / dt : 0f;
            bool pushing = wish.sqrMagnitude > 0.25f, rising = diveDir < 0;
            bool held = pushing ? along < wish.magnitude * 0.3f && Mathf.Abs(went.y) < 0.5f * dt : rising && went.y < 0.3f * dt;
            swimStall = held ? swimStall + dt : 0f;
            if (swimStall < 0.25f) { wedged = 0f; return; }
            if (pushing && WayRound(wish.normalized, out float y)) { SwimTo(y); swimStall = 0f; return; }
            wedged = Ways() == 0 ? wedged + dt : 0f;
            if (wedged < 0.6f || !OpenWater(out Vector3 spot)) return;
            body.enabled = false;
            transform.position = spot;
            body.enabled = true;
            SwimTo(spot.y);
            velocity = Vector3.zero;
            fallSpeed = 0f;
            swimStall = wedged = 0f;
        }

        float SwimAt() => wasUnderSea ? keepY : waterTop - SwimChest - diveDepth;
        void SwimTo(float y)
        {
            if (wasUnderSea) keepY = y;
            else diveDepth = Mathf.Max(0f, waterTop - SwimChest - y);
        }

        /// <summary>The least climb, or else the least drop, that lets you go on the way you push.</summary>
        bool WayRound(Vector3 dir, out float y)
        {
            Vector3 at = transform.position;
            for (int up = 1; up >= -1; up -= 2)
                for (float h = 0.3f; h <= 2.4f; h += 0.3f)
                {
                    Vector3 way = Vector3.up * (up * h);
                    if (!Clear(at, way)) break;
                    if (!Clear(at + way, dir * 0.9f)) continue;
                    y = at.y + way.y;
                    return true;
                }
            y = at.y;
            return false;
        }

        /// <summary>How many ways out there are: eight sides and straight up.</summary>
        int Ways()
        {
            int n = Clear(transform.position, Vector3.up * 0.6f) ? 1 : 0;
            for (int i = 0; i < 8; i++) if (Clear(transform.position, Quaternion.Euler(0f, i * 45f, 0f) * Vector3.forward * 0.5f)) n++;
            return n;
        }

        /// <summary>The nearest spot with open water round it and over it.</summary>
        bool OpenWater(out Vector3 spot)
        {
            Vector3 at = transform.position;
            float best = float.MaxValue;
            spot = at;
            for (float r = 0f; r <= 6f; r += 0.75f)
                for (int i = 0; i < (r > 0f ? 12 : 1); i++)
                    for (float h = 0f; h <= 8f; h += 0.5f)
                    {
                        Vector3 p = at + Quaternion.Euler(0f, i * 30f, 0f) * Vector3.forward * r + Vector3.up * h;
                        float d = r * r + h * h;
                        if (d >= best || p.y > -SwimChest || !Clear(p, Vector3.up * 2f)) continue;
                        int open = 0;
                        for (int k = 0; k < 4; k++) if (Clear(p, Quaternion.Euler(0f, k * 90f, 0f) * Vector3.forward)) open++;
                        if (open < 3) continue;
                        best = d;
                        spot = p;
                    }
            return best < float.MaxValue;
        }

        /// <summary>A swimmer at `from` (feet) can go by `way` and fits where it ends.</summary>
        bool Clear(Vector3 from, Vector3 way) => SwimClear(from, way, LowCenter, LowHeight, transform);

        /// <summary>The same test for a body of any height; the build counts the tight spots of the Sunken Ship with it.</summary>
        public static bool SwimClear(Vector3 from, Vector3 way, float center, float height, Transform self)
        {
            const float r = 0.27f;
            Vector3 half = Vector3.up * (height * 0.5f - r), mid = from + Vector3.up * center;
            float far = way.magnitude;
            if (far > 0.01f && Physics.CapsuleCast(mid - half, mid + half, r, way / far, out RaycastHit hit, far, ~0, QueryTriggerInteraction.Ignore)
                && (self == null || !hit.transform.IsChildOf(self))) return false;
            int n = Physics.OverlapCapsuleNonAlloc(mid + way - half, mid + way + half, r, swimNear, ~0, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++) if (self == null || !swimNear[i].transform.IsChildOf(self)) return false;
            return true;
        }

        /// <summary>The swimming buttons, the same in the open sea and in the sea city (user, Dec 26: "should have same
        /// buttons as when you're in the sea city - "dive" and "down"/"up""; B1666). Hold to go down or come up.</summary>
        void SwimButtonsGUI()
        {
            if (!SwimButtons) return;
            GUI.color = new Color(1f, 1f, 1f, 0.9f);
            if (canDown && RanchHud.RepeatButton(ActionRect(1), atSurface ? "Dive" : "Down", buttonStyle)) diveDir = 1;
            if (canUp && RanchHud.RepeatButton(ActionRect(2), "Up", buttonStyle)) diveDir = -1;
        }
    }
}
