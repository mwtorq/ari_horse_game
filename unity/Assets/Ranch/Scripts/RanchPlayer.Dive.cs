using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>In and out of the water at a dock (user, Dec 26, 2026, B1677: "you can just fall in the water from the dock",
    /// "or let you dive into the water properly from the dock if you move to the water"). Walking, running or jumping off an
    /// edge over deep water is a real dive: up off the edge, over, hands first, a curve under the water and up into the
    /// stroke. Over shallow water it stays a plain step or jump. At a ladder (an object named PierLadder: its origin on the
    /// deck's edge, +Z out over the water) a swimmer gets a Climb out button.</summary>
    public partial class RanchPlayer
    {
        const float ChestUp = 1.2f;                  // the point the body turns about, over the feet
        const float DiveDrop = 0.5f, DiveHigh = 4f;  // the edge stands this far over the water, at least and at most
        const float DiveWater = 1.6f;                // clear water under the surface, or nobody dives head first
        const float UnderTime = 1.25f;               // seconds from going in to coming up
        const float LadderReach = 2.4f;

        bool plunging, plungeIn, plungeSplashed, climbing;
        Vector3 plungeAt, plungeGo, plungeLast;      // the chest, the way ahead, where the last step left the player
        float plungeSpeed, plungeRise, plungeTop, plungeDeep, plungeClock, plungePitch, plungeTurn;

        /// <summary>In the air or under the water of a dive.</summary>
        public bool Plunging => plunging;

        /// <summary>For the build's check: whether walking on from here, facing as now, would be a dive.</summary>
        public bool WouldDive(float reach) => FindDive(reach, 2f, out _, out _);

        static bool Open(Vector3 from, float down) => !Physics.Raycast(from, Vector3.down, down, ~0, QueryTriggerInteraction.Ignore);

        /// <summary>An edge within `reach` ahead with deep, open water below: how fast to go out, and the height of the water.</summary>
        bool FindDive(float reach, float pace, out float outward, out float top)
        {
            outward = top = 0f;
            Vector3 feet = transform.position, fwd = transform.forward;
            fwd.y = 0f; fwd.Normalize();
            // The floor goes on: no edge here. This is asked on every step, so it comes first.
            if (!Open(feet + fwd * reach + Vector3.up * 0.5f, 0.5f + DiveDrop - 0.05f)) return false;
            Vector3 over = feet + fwd * (reach + 1.2f);
            top = Mathf.Max(0f, RanchWater.Surface(over));
            float drop = feet.y - top;
            if (drop < DiveDrop || drop > DiveHigh) return false;
            if (RanchWater.SurfaceDepth(new Vector3(over.x, top - 0.1f, over.z)) < DiveWater) return false;
            // Nothing in the way through the air (a rail, a boat, a wall).
            if (Physics.SphereCast(feet + Vector3.up * ChestUp, 0.3f, fwd, out _, reach + 2f, ~0, QueryTriggerInteraction.Ignore)) return false;
            if (Physics.SphereCast(feet + Vector3.up * 0.45f, 0.12f, fwd, out _, reach + 0.6f, ~0, QueryTriggerInteraction.Ignore)) return false;
            // And deep, open water all the way: a long dive if there is room, else a short one.
            foreach (float go in new[] { Mathf.Clamp(pace * 0.45f + 1f, 2.2f, 3.6f), 2.2f })
            {
                float fall = (2.4f + Mathf.Sqrt(2.4f * 2.4f + 24f * (drop + ChestUp))) / 12f;
                float far = go * fall + 2.4f * UnderTime + 0.8f;
                bool clear = true;
                for (float s = reach + 0.6f; s <= far && clear; s += 0.6f)
                {
                    Vector3 p = feet + fwd * s; p.y = top + 0.3f;
                    clear = Open(p, DiveWater + 0.3f) && RanchWater.SurfaceDepth(new Vector3(p.x, top - 0.1f, p.z)) >= DiveWater;
                }
                Vector3 low = feet + fwd * (reach + 0.5f); low.y = top - 0.6f;
                if (clear && !Physics.SphereCast(low, 0.3f, fwd, out _, far - reach - 0.5f, ~0, QueryTriggerInteraction.Ignore)) { outward = go; return true; }
            }
            return false;
        }

        void StartPlunge(float outward, float top)
        {
            plunging = true; plungeIn = plungeSplashed = false;
            jumping = false; hasMoved = true;
            SwimBody(false); canDown = canUp = false;
            plungeGo = transform.forward; plungeGo.y = 0f; plungeGo.Normalize();
            plungeAt = transform.position + Vector3.up * ChestUp;
            plungeLast = transform.position;
            plungeSpeed = outward; plungeRise = 2.4f; plungeTop = top; plungePitch = 0f; plungeTurn = 0f; plungeClock = 0f;
            body.enabled = false;
        }

        void PlungeStep(float dt)
        {
            // Carried somewhere else in the middle of it (the map, a passage).
            if ((transform.position - plungeLast).sqrMagnitude > 1f) { EndPlunge(false); return; }
            float was = plungeAt.y;
            if (!plungeIn)
            {
                plungeRise -= 12f * dt;
                plungeAt += (plungeGo * plungeSpeed + Vector3.up * plungeRise) * dt;
                if (!plungeSplashed && plungeAt.y < plungeTop + 0.6f)
                {
                    plungeSplashed = true;                                        // the hands go in first
                    Vector3 hands = plungeAt + plungeGo * 0.35f; hands.y = plungeTop;
                    WaterSplash.At(hands, plungeGo * plungeSpeed, 1f);
                    GameSound.SoundOut.Play(GameSound.SoundBank.PickFirst("Hoof/Water/splash", "Foot/Water/walk"), hands, GameSound.Bus.Footsteps, 1f, 0.05f, 0.1f, 1f, 40f);
                }
                if (plungeAt.y < plungeTop + 0.1f)
                {
                    plungeIn = true; plungeClock = 0f;
                    float room = 4f;
                    for (float s = 0f; s < 3.6f; s += 0.6f)
                    {
                        Vector3 p = plungeAt + plungeGo * s; p.y = plungeTop;
                        if (Physics.Raycast(p, Vector3.down, out RaycastHit bed, 4f, ~0, QueryTriggerInteraction.Ignore)) room = Mathf.Min(room, bed.distance);
                        room = Mathf.Min(room, RanchWater.SurfaceDepth(new Vector3(p.x, plungeTop - 0.1f, p.z)) + 0.1f);
                    }
                    plungeDeep = Mathf.Clamp(room - 0.7f, 0.5f, 1.2f);
                }
            }
            else
            {
                // Down in a curve and up again, slowing to the swimming pace.
                plungeClock += dt;
                float u = Mathf.Clamp01(plungeClock / UnderTime);
                plungeSpeed = Mathf.MoveTowards(plungeSpeed, RanchWater.SwimSpeed, 2.5f * dt);
                plungeAt += plungeGo * plungeSpeed * dt;
                plungeAt.y = plungeTop + Mathf.Lerp(0.1f, ChestUp - SwimChest, u) - plungeDeep * Mathf.Sin(Mathf.PI * Mathf.Pow(u, 0.8f));
            }
            // The body follows the way it is going, never steeper than a shallow dive.
            float climb = dt > 0f ? Mathf.Atan2((plungeAt.y - was) / dt, plungeSpeed) * Mathf.Rad2Deg : 0f;
            plungePitch = Mathf.SmoothDamp(plungePitch, Mathf.Clamp(90f - climb, plungeIn ? 62f : 50f, 130f), ref plungeTurn, 0.13f, Mathf.Infinity, Mathf.Max(dt, 1e-4f));
            transform.position = plungeLast = plungeAt - Vector3.up * ChestUp;
            Swimming = plungeIn;
            waterTop = plungeIn ? plungeTop : float.MaxValue;
            velocity = plungeGo * plungeSpeed;
            if (plungeIn && plungeClock >= UnderTime) EndPlunge(true);
        }

        void EndPlunge(bool swimming)
        {
            plunging = false;
            body.enabled = true;
            fallSpeed = 0f; diveDepth = 0f;
            Swimming = swimming;
            if (!swimming) velocity = Vector3.zero;
        }

        // ------------------------------------------------------------------ the ladder
        List<Transform> ladders;
        Transform ladder;
        float ladderAt, climbClock;
        int climbPart;                       // 0 to the ladder, 1 up it, 2 onto the deck
        Vector3 climbFrom;
        float climbYaw;

        static Vector3 Out(Transform rungs) => Vector3.ProjectOnPlane(rungs.forward, Vector3.up).normalized;

        /// <summary>Looks for a ladder within reach a few times a second while swimming at the top of the water.</summary>
        void FindLadder()
        {
            if (Time.time < ladderAt) return;
            ladderAt = Time.time + 0.25f;
            ladder = null;
            if (!Swimming || plunging || mount != null || diveDepth > 1f || transform.position.y < -3f) return;
            if (ladders == null)             // once: the docks don't move
            {
                ladders = new List<Transform>();
                foreach (var t in FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                    if (t.name.StartsWith("PierLadder") && (t.parent == null || !t.parent.name.StartsWith("PierLadder"))) ladders.Add(t);
            }
            float best = LadderReach;
            foreach (var t in ladders)
            {
                if (t == null) continue;
                Vector3 to = t.position + Out(t) * 0.4f - transform.position;
                float up = to.y; to.y = 0f;
                if (up < 0f || up > 5f || to.magnitude > best) continue;
                best = to.magnitude; ladder = t;
            }
        }

        bool CanClimb => ladder != null && Swimming && !plunging && !climbing && mount == null && !RanchMap.IsOpen;

        void DrawClimb()
        {
            if (CanClimb && RanchHud.Button(ActionRect(3), "Climb out", buttonStyle)) StartClimb(ladder);
        }

        bool OverClimb(Vector2 gui) => CanClimb && ActionRect(3).Contains(gui);

        void StartClimb(Transform rungs)
        {
            ladder = rungs; climbing = true; climbPart = 0; climbClock = 0f;
            climbFrom = plungeLast = transform.position;
            Vector3 face = -Out(rungs);
            climbYaw = Mathf.Atan2(face.x, face.z) * Mathf.Rad2Deg;
            velocity = Vector3.zero; fallSpeed = 0f;
            SwimBody(false); canDown = canUp = false;
            body.enabled = false;
        }

        void ClimbStep(float dt)
        {
            if (ladder == null || (transform.position - plungeLast).sqrMagnitude > 1f) { EndClimb(); return; }
            climbClock += dt;
            yaw = Mathf.MoveTowardsAngle(yaw, climbYaw, 240f * dt);
            ApplyLook();
            Vector3 rungs = ladder.position + Out(ladder) * WalkFigure.LadderStand, at = transform.position;
            if (climbPart == 0)
            {
                float t = Mathf.Clamp01(climbClock / 0.7f), ease = Mathf.SmoothStep(0f, 1f, t);
                at = Vector3.Lerp(climbFrom, new Vector3(rungs.x, climbFrom.y, rungs.z), ease);
                if (t >= 1f) { climbPart = 1; climbClock = 0f; Swimming = false; waterTop = float.MaxValue; }
            }
            else if (climbPart == 1)
            {
                at = new Vector3(rungs.x, Mathf.MoveTowards(at.y, ladder.position.y - 0.12f, 0.85f * dt), rungs.z);
                if (at.y >= ladder.position.y - 0.121f) { climbPart = 2; climbClock = 0f; climbFrom = at; }
            }
            else
            {
                float t = Mathf.Clamp01(climbClock / 0.75f);
                Vector3 deck = ladder.position - Out(ladder) * 0.7f;
                at = Vector3.Lerp(climbFrom, deck, Mathf.SmoothStep(0f, 1f, t));
                at.y = Mathf.Lerp(climbFrom.y, deck.y + 0.03f, Mathf.Clamp01(t * 2.5f));
                if (t >= 1f) { transform.position = plungeLast = at; EndClimb(); return; }
            }
            transform.position = plungeLast = at;
        }

        void EndClimb()
        {
            climbing = false; ladder = null;
            Swimming = false; waterTop = float.MaxValue;
            body.enabled = true;
            fallSpeed = -2f; velocity = Vector3.zero;
        }
    }
}
