using UnityEngine;

namespace CameraView
{
    /// <summary>
    /// Places a follow camera (riding, the truck) so it never looks through a wall, a building, a hill or a tree
    /// crown (B560, B561). Each frame it tries the wanted spot and a few spots around it (higher, lower, swung to
    /// either side), scores how much of each sight line is clear, and eases toward the best one. Behind a fence it
    /// rises to look over it, at a corner it swings round, under trees it drops below the branches, and in a tight
    /// room it comes in close and the view widens a little (B562). It never lags into a wall: when something comes
    /// between, the camera comes in that same frame, and it only eases back out once the way is clear.
    /// </summary>
    public class ViewSolver
    {
        /// <summary>Size of the camera ball: wider than the near plane, so walls are never cut open.</summary>
        public float radius = 0.3f;
        /// <summary>Nearest the camera comes to the focus unless a wall is even nearer: far enough back that the
        /// rider on the horse stays in view ("want to be able to see character riding the horse", user, Dec 23).
        /// Branches never pull it nearer than this; it drops under them or swings past them instead.</summary>
        public float shortest = 2.6f;
        public float lowestPitch = -14f, highestPitch = 72f;

        float yawOff, pitchOff, targetYaw, targetPitch, dist = -1f, fovAdd;
        /// <summary>Hold the player's angle (B1507; user, Dec 25: "camera still moving where I don't want it to move",
        /// "while entering a building", "needs to adjust perspective when something is in the way"): only something
        /// that really hides the rider moves the camera. false = the camera before that, which also dodged posts,
        /// rails, roofs and leaves (kept so the CI rides can compare).</summary>
        public bool hold = true;
        float yawVel, pitchVel, distVel, waitBetter, pendingYaw, pendingPitch;
        /// <summary>How many times the chosen view changed (for the CI ride logs).</summary>
        public int Switches { get; private set; }

        /// <summary>Degrees to add to the camera's field of view: more in tight spaces, none in the open.</summary>
        public float FovAdd => fovAdd;

        /// <summary>Riding under trees (B1407), the camera stops trying to get out of the leaves, which it can't
        /// in a wood: it stays behind the rider at head height, a little closer, so the way ahead shows over
        /// the horse, and leaves close to the lens are cut away (NearClip). Off only for side-by-side CI tests.</summary>
        public bool woodsView = true;
        /// <summary>How near the lens things are drawn from: raised under trees so the twigs and leaves right
        /// at the camera (which filled the screen) are not drawn. The rider is always farther away than this.</summary>
        public float NearClip => nearClip;
        /// <summary>How far above the rider the camera aims: under trees a little higher, so more of the way
        /// ahead is on screen.</summary>
        public float LookLift => lookLift;
        /// <summary>How far past the rider the camera aims, along the way it looks (under trees, so the path ahead
        /// is in the middle of the screen rather than the canopy above the rider).</summary>
        public float LookAhead => lookAhead;
        /// <summary>The point the camera should look at, for a camera at cam following focus.</summary>
        public Vector3 LookPoint(Vector3 focus, Vector3 cam)
        {
            Vector3 flat = focus - cam; flat.y = 0f;
            return focus + Vector3.up * lookLift + (flat.sqrMagnitude > 0.01f ? flat.normalized * lookAhead : Vector3.zero);
        }
        /// <summary>True while the rider is under trees (for the CI log).</summary>
        public bool InWoods => woods;
        float nearClip = 0.1f, lookLift, lookAhead, outOfWoods;
        bool woods;

        /// <summary>Forget the last pose (after a jump cut, mounting, a map trip).</summary>
        public void Reset() { yawOff = pitchOff = targetYaw = targetPitch = 0f; dist = -1f; yawVel = pitchVel = distVel = waitBetter = 0f; hasLastFocus = false; plainFor = 0f; nearClip = 0.1f; lookLift = lookAhead = outOfWoods = turnRate = 0f; woods = false; blockedFor = freeFor = narrowFor = nextPick = 0f; closeNarrow = false; }

        // Room for every hit: when a cast hits more than the buffer holds, the physics engine keeps an arbitrary
        // subset, so the nearest wall could be dropped and the same ride came out differently from build to build.
        static readonly RaycastHit[] hits = new RaycastHit[128];
        /// <summary>Casts that filled a hit buffer (the result may then miss something); CI rides log it.</summary>
        public static int Overflows;

        /// <summary>The clock the camera's once-every-so-often checks use. Normally real time; CI test rides set
        /// TestClock and step it by their fixed frame time, so a ride no longer depends on how fast the build
        /// machine is (the same ride scored differently from one build to the next).</summary>
        public static float TestClock = -1f;
        public static float Now => TestClock >= 0f ? TestClock : Time.realtimeSinceStartup;

        /// <summary>Starts the test clock at zero and makes the timed checks due at once.</summary>
        public static void StartTestClock() { TestClock = 0f; Canopy.LookNow(); ViewComfort.MeasureNow(); }
        // Swings to either side and steps up or down from the wanted spot. Rising costs least, swinging more.
        static readonly float[] Yaws = { 0f, -25f, 25f, -50f, 50f, -80f, 80f };
        static readonly float[] Pitches = { 0f, 15f, 30f, -12f, -24f };   // -24: down under the branches (they start about 1.6 m up)

        /// <summary>
        /// The camera position for a camera that wants to sit `want` meters from `focus`, at `yaw` (degrees round
        /// the up axis) and `pitch` (degrees down from level). Colliders under `ignoreA` and `ignoreB` (the horse,
        /// the rider, the truck) never block it. Look at `focus` from the result.
        /// </summary>
        public Vector3 Solve(Vector3 focus, float yaw, float pitch, float want, Transform ignoreA, Transform ignoreB, float dt)
        {
            want = Mathf.Max(want, shortest + 0.1f);
            if (hold) return SolveHold(focus, yaw, pitch, want, ignoreA, ignoreB, dt);
            float best = float.MaxValue, bestYaw = 0f, bestPitch = 0f;
            // Out in the open, the camera must not slip in under a roof (through a shop's open door, under an
            // awning): the town still had it inside a shop looking out (run 51364621409).
            bool openSky = !RayHits(focus, Vector3.up, 8f, ignoreA, ignoreB);
            // Under trees: leaves over the rider's head and on the plain view back. There is no leaf-free spot
            // there (the camera went to the rider's back, or down by the hooves looking up, and the rider could
            // not see where they were going), so leaves count for less and the view stays behind and level.
            bool underTrees = woodsView && Canopy.Depth(focus + Vector3.up * 1.2f) > 0f
                    && Canopy.Blocked(focus, Quaternion.Euler(Mathf.Clamp(pitch, lowestPitch, highestPitch), yaw, 0f) * Vector3.back, want) > 0.5f;
            // Held for a second after the last tree, so a gap between crowns doesn't send the camera up and back.
            if (underTrees) { woods = true; outOfWoods = 0f; }
            else if (woods && (outOfWoods += dt) > 1f) woods = false;
            float near = woods ? 1.8f : shortest;          // in a wood, closer is fine: there is nowhere better
            for (int i = 0; i < Yaws.Length; i++)
            {
                for (int j = 0; j < Pitches.Length; j++)
                {
                    float dy = Yaws[i], dp = Pitches[j];
                    float p = Mathf.Clamp(pitch + dp, lowestPitch, highestPitch);
                    if (j > 0 && Mathf.Abs(p - pitch) < 1f) continue;          // clamped onto the plain one
                    Vector3 dir = Quaternion.Euler(p, yaw + dy, 0f) * Vector3.back;
                    float clear = Clear(focus, dir, want, ignoreA, ignoreB);
                    float leaves = Canopy.Blocked(focus, dir, clear);
                    float edges = NearSolid(focus + dir * clear, -dir, ignoreA, ignoreB);
                    float body = BodyHidden(focus + dir * clear, focus, ignoreA, ignoreB);
                    float roofed = openSky && RayHits(focus + dir * clear, Vector3.up, 6f, ignoreA, ignoreB) ? 1f : 0f;
                    float score = (1f - clear / want) * 4f        // a short view: the camera would be pushed in
                                  + (clear < near ? 3f : 0f)          // so close the rider would fill the screen
                                  + leaves * (woods ? 0.7f : 2.6f)    // branches in the way (all round, in a wood)
                                  // In a wood: low, under the leaves, anywhere from hoof-high-looking-up to level (the
                                  // leaf cut-away keeps the rider in view at head height too); higher is all leaves.
                                  // A band rather than one pitch: with a trunk or a rise behind, the one low spot was
                                  // blocked and the camera went up into the crown (CI run 51720467343).
                                  + (woods ? Mathf.Max(0f, Mathf.Max(WoodsPitch - 2f - p, p - WoodsTop)) / 15f * 2.0f
                                             + Mathf.Abs(Mathf.Abs(dy) - WoodsYaw) / 90f * 1.6f : 0f)   // and just off behind, looking past the horse
                                  + edges * 1.6f                      // a post or wall edge right by the lens
                                  + body * 2.5f                       // a rail or beam across the horse below the sight line
                                  + roofed * 3.5f                     // inside a building while the rider is outside
                                  + Mathf.Abs(dy) / 90f * 1.3f        // keep behind the rider where possible
                                  + Mathf.Abs(p - pitch) / 40f * 0.7f
                                  + (Mathf.Abs(dy - targetYaw) + Mathf.Abs(p - pitch - targetPitch)) / 120f * 0.5f // stay put
                                  // and, smoothed, prefer a spot near where the camera is now: a swing right across
                                  // the rider's back read as a jump (barn aisle, CI run 51625813967: 156 deg).
                                  + (Mathf.Abs(dy - yawOff) + Mathf.Abs(p - pitch - pitchOff)) / 120f * 0.9f;
                    if (score < best) { best = score; bestYaw = dy; bestPitch = p - pitch; }
                    if (Mathf.Abs(dy - targetYaw) < 0.5f && Mathf.Abs(p - pitch - targetPitch) < 0.5f) { heldScore = score; heldClear = clear; heldLeaves = leaves; }
                    if (i == 0 && j == 0) plainFree = clear >= want * 0.95f && leaves < 0.05f && edges <= 0f && body <= 0f && roofed <= 0f;
                }
            }
            // Hold the view: change only when another is better by a clear margin for a fifth of a second, or at
            // once when the held one is pressed against something (a thin branch flicking in and out of a
            // sight line no longer swings the camera back and forth).
            bool changed = Mathf.Abs(bestYaw - targetYaw) > 0.5f || Mathf.Abs(bestPitch - targetPitch) > 0.5f;
            // Leave a view as soon as it starts closing in (not once it is already pressed to the rider, which
            // the first try waited for: CI run 51606711577 had the camera at 1.4-1.7 m and then cutting).
            bool heldBad = heldScore == float.MaxValue || heldClear < want * 0.85f || (!woods && heldLeaves > 0.3f);
            // Look a third of a second ahead along the rider's path: a wall corner the horse is about to pass
            // would block the held view next, so start swinging now, smoothly, instead of cutting when it does.
            Vector3 ahead = focus;
            if (hasLastFocus && dt > 0f) ahead += Vector3.ClampMagnitude((focus - lastFocus) / dt, 20f) * 0.35f;
            lastFocus = focus; hasLastFocus = true;
            if (!heldBad && (ahead - focus).sqrMagnitude > 0.04f)
            {
                Vector3 heldDir = Quaternion.Euler(Mathf.Clamp(pitch + targetPitch, lowestPitch, highestPitch), yaw + targetYaw, 0f) * Vector3.back;
                if (Clear(ahead, heldDir, want, ignoreA, ignoreB) < want * 0.7f) heldBad = true;
            }
            if (changed && (heldBad || best < heldScore - 0.6f))
            {
                if (heldBad || (Mathf.Abs(bestYaw - pendingYaw) < 0.5f && Mathf.Abs(bestPitch - pendingPitch) < 0.5f && (waitBetter += dt) >= 0.2f))
                {
                    targetYaw = bestYaw; targetPitch = bestPitch; waitBetter = 0f; Switches++;
                }
                else if (Mathf.Abs(bestYaw - pendingYaw) >= 0.5f || Mathf.Abs(bestPitch - pendingPitch) >= 0.5f)
                {
                    pendingYaw = bestYaw; pendingPitch = bestPitch; waitBetter = 0f;
                }
            }
            else waitBetter = 0f;
            // Back to the player's own angle (B1408): once the view they chose is free again for half a second,
            // return to it, rather than staying wherever the last obstacle pushed the camera (which read as the
            // camera drifting off the angle they set, even out in the open).
            if ((Mathf.Abs(targetYaw) > 0.5f || Mathf.Abs(targetPitch) > 0.5f) && plainFree)
            {
                if ((plainFor += dt) >= 0.5f) { targetYaw = 0f; targetPitch = 0f; plainFor = 0f; waitBetter = 0f; Switches++; }
            }
            else plainFor = 0f;
            return SolveSmooth(focus, yaw, pitch, want, ignoreA, ignoreB, dt);
        }

        // ------------------------------------------------------------------ holding the player's angle (B1507)
        /// <summary>Riding 2 m; on foot, a smaller figure, less.</summary>
        public float swingAt = 2.0f;      // nearer than this to the rider, coming straight in no longer helps: go round
        float blockedFor, freeFor, narrowFor, nextPick;
        // Smallest moves first: a little lower (under a door's lintel) or higher, then round to the side.
        const float Touching = 0.9f;
        bool closeNarrow;
        static readonly float[] HoldYaws = { 0f, -20f, 20f, -40f, 40f, -65f, 65f, -95f, 95f };
        static readonly float[] HoldPitches = { 0f, -12f, 12f, -22f, 24f };
        /// <summary>On foot in a room (B1665): where there is no space behind you, such as the landing at the top of the house stairs,
        /// the camera rises and looks down over your head, still from behind, instead of going round to the side.</summary>
        public bool over;
        static readonly float[] OverPitches = { 0f, 12f, 24f, 36f, 48f, 56f, 64f };
        const float OverRoom = 1.25f;      // the room to keep between you and the camera there
        float lastYaw, turnRate;

        /// <summary>How far to rise for that: the least that keeps the room now, half a second on, and between, at the
        /// speed you walk and turn (turning on the landing brings a wall behind you quicker than walking does).</summary>
        void RiseOver(Vector3 focus, Vector3 ahead, float yaw, float pitch, float want, Transform ignoreA, Transform ignoreB, float dt)
        {
            if (dt > 0f) turnRate = Mathf.Lerp(turnRate, Mathf.DeltaAngle(lastYaw, yaw) / dt, 1f - Mathf.Exp(-8f * dt));
            lastYaw = yaw;
            float lead = Mathf.Clamp(turnRate * 0.45f, -60f, 60f), best = float.MaxValue, rise = targetPitch;
            targetYaw = 0f;
            foreach (float up in OverPitches)
            {
                float real = Mathf.Clamp(pitch + up, lowestPitch, highestPitch) - pitch, room = want;
                if (up > 0f && real < 4f) break;
                for (int i = 0; i < 3 && room >= 0.4f; i++)
                {
                    Vector3 at = Vector3.Lerp(focus, ahead, i * 0.5f), dir = Quaternion.Euler(pitch + real, yaw + lead * i * 0.5f, 0f) * Vector3.back;
                    room = Mathf.Min(room, LensFree(at, dir, WallFree(at, dir, want, ignoreA, ignoreB, out _), ignoreA, ignoreB));
                }
                // Coming back down asks for a little more room than staying up, so it doesn't bob at the edge.
                float need = real < targetPitch - 1f ? OverRoom + 0.15f : OverRoom;
                float cost = real * 0.8f + Mathf.Max(0f, need - room) * 150f + Mathf.Abs(real - pitchOff) * 0.15f;
                if (cost < best) { best = cost; rise = real; }
                if (room >= need) break;               // the first that fits is the lowest
            }
            if (Mathf.Abs(rise - targetPitch) > 0.5f) { targetPitch = rise; Switches++; }
        }

        /// <summary>The player's own angle, always, unless a wall hides the rider. Then, in this order: come in
        /// along the same line; and only when that would put the camera on the rider's back, the smallest turn that
        /// shows the rider, eased, and back again once their own angle is free. Leaves, posts, rails, awnings and
        /// anything passing by never move it (leaves in the way are not drawn, see ViewCut).</summary>
        Vector3 SolveHold(Vector3 focus, float yaw, float pitch, float want, Transform ignoreA, Transform ignoreB, float dt)
        {
            Vector3 Dir(float dy, float dp) => Quaternion.Euler(Mathf.Clamp(pitch + dp, lowestPitch, highestPitch), yaw + dy, 0f) * Vector3.back;

            // Where the rider will be in 0.6 s, so a doorway is met with one slow move begun before it.
            Vector3 ahead = focus;
            if (hasLastFocus && dt > 0f)
            {
                Vector3 step = Vector3.ClampMagnitude((focus - lastFocus) / dt * 0.6f, 5f);
                float len = step.magnitude;
                if (len > 0.3f && !RayHits(focus, step / len, len + 0.3f, ignoreA, ignoreB)) ahead = focus + step;
            }
            if (!hasLastFocus) lastYaw = yaw;
            lastFocus = focus; hasLastFocus = true;
            float Free(Vector3 dir)
            {
                float c = WallFree(focus, dir, want, ignoreA, ignoreB, out float a);
                if (closeNarrow) c = Mathf.Min(c, a);
                c = LensFree(focus, dir, c, ignoreA, ignoreB);
                if (ahead == focus) return c;
                // All along the next 0.6 s, not only at its end: a shop's door frame is beside you for a tenth of a second,
                // too short to be noticed at one point, and the camera then came in on your neck in one frame (walk in
                // with the view set to one side, CI run 51883492570).
                for (int i = 1; i <= 3; i++)
                {
                    Vector3 there = Vector3.Lerp(focus, ahead, i / 3f);
                    c = Mathf.Min(c, WallFree(there, dir, want, ignoreA, ignoreB, out a));
                    if (closeNarrow) c = Mathf.Min(c, a);
                    c = LensFree(there, dir, c, ignoreA, ignoreB);
                }
                return c;
            }

            bool moved = Mathf.Abs(targetYaw) > 0.5f || Mathf.Abs(targetPitch) > 0.5f;
            float plain = over ? 0f : Free(Dir(0f, 0f));
            if (over) { RiseOver(focus, ahead, yaw, pitch, want, ignoreA, ignoreB, dt); closeNarrow = false; blockedFor = freeFor = 0f; }
            else if (moved && plain > swingAt + 0.5f)
            {
                if ((freeFor += dt) >= 0.4f) { targetYaw = targetPitch = 0f; closeNarrow = false; blockedFor = freeFor = 0f; Switches++; }
            }
            else
            {
                freeFor = 0f;
                float held = moved ? Free(Dir(targetYaw, targetPitch)) : plain;
                blockedFor = held < swingAt ? blockedFor + dt : 0f;
                nextPick -= dt;
                if (blockedFor > 0.1f && nextPick <= 0f)
                {
                    nextPick = 0.25f;
                    float best = float.MaxValue, by = targetYaw, bp = targetPitch;
                    foreach (float dy in HoldYaws)
                        foreach (float dp in HoldPitches)
                        {
                            float real = Mathf.Clamp(pitch + dp, lowestPitch, highestPitch) - pitch;
                            if (dp != 0f && Mathf.Abs(real) < 4f) continue;
                            float c = Free(Dir(dy, real));
                            float cost = Mathf.Abs(dy) + Mathf.Abs(real) * 0.8f               // the smallest turn
                                         + (Mathf.Abs(dy - yawOff) + Mathf.Abs(real - pitchOff)) * 0.3f  // from where it is
                                         + Mathf.Max(0f, swingAt + 0.4f - c) * 120f                   // that shows the rider
                                         - Mathf.Min(c, want) * 2f;
                            if (cost < best) { best = cost; by = dy; bp = real; }
                        }
                    if (Mathf.Abs(by - targetYaw) > 0.5f || Mathf.Abs(bp - targetPitch) > 0.5f)
                    {
                        // Only for a view that is really better; in a tight box it stays put, close in.
                        if (Free(Dir(by, bp)) > held + 0.5f) { targetYaw = by; targetPitch = bp; blockedFor = 0f; Switches++; }
                    }
                }
            }

            yawOff = Mathf.SmoothDamp(yawOff, targetYaw, ref yawVel, Mathf.Abs(targetYaw) > Mathf.Abs(yawOff) ? 0.22f : 0.5f, 240f, dt);
            pitchOff = Mathf.SmoothDamp(pitchOff, targetPitch, ref pitchVel, Mathf.Abs(targetPitch) > Mathf.Abs(pitchOff) ? (over ? 0.16f : 0.22f) : over ? 0.35f : 0.5f, over ? 220f : 120f, dt);

            Vector3 d = Dir(yawOff, pitchOff);
            float wall = WallFree(focus, d, want, ignoreA, ignoreB, out float any);
            // A trunk, post or sign between is let go by; only one that stays there brings the camera in.
            narrowFor = any < wall - 0.05f ? narrowFor + dt : Mathf.Max(0f, narrowFor - dt * 2f);
            narrowFor = Mathf.Min(narrowFor, 1.2f);
            float target = wall;
            if (any < Touching)
            {
                // An open door or a post right at your back, close enough to hide you whole: coming in would put the camera
                // on your neck (walking in at a shop door with the view to one side, CI run 51880035211), so it is
                // turned away from like a wall.
                if (narrowFor > 0.15f) closeNarrow = true;
            }
            else
            {
                if (narrowFor > 0.8f) target = any;
                if (Mathf.Abs(targetYaw) < 0.5f && Mathf.Abs(targetPitch) < 0.5f) closeNarrow = false;
            }
            // A wall about to come between: start coming in now, gently, but not onto the rider for it (at the barn's
            // corner the camera came in 2.6 m in one frame, CI run 51865081572).
            bool early = false;
            if (ahead != focus)
            {
                float next = Mathf.Max(WallFree(ahead, d, want, ignoreA, ignoreB, out _), shortest);
                if (next < target) { target = next; early = true; }
            }
            // The lens itself must not sit inside anything (or cut a wall open).
            bool big = false;
            for (int i = 0; i < 12 && target > 0.5f && LensInside(focus + d * target, ignoreA, ignoreB, out bool b); i++) { big |= b; if (b && TestClock >= 0f && lens[0] != null) lensBy = lens[0].name; target -= 0.2f; }
            if (big) wall = Mathf.Min(wall, target);
            if (dist < 0f) { dist = target; distVel = 0f; }
            else dist = Mathf.SmoothDamp(dist, target, ref distVel, target >= dist ? (over ? 0.25f : 0.6f) : early ? 0.22f : 0.12f, 14f, dt);
            if (dist > wall) { dist = wall; distVel = Mathf.Min(distVel, 0f); }        // never through a wall
            dist = Mathf.Max(dist, 0.3f);
            fovAdd = Mathf.Lerp(fovAdd, Mathf.InverseLerp(shortest, shortest * 0.46f, dist) * 8f, 1f - Mathf.Exp(-3f * dt));
            nearClip = 0.1f; lookLift = lookAhead = 0f;
            // Looking down from above, the view tips up toward where you are going, not onto the top of your head.
            if (over && pitchOff > 1f)
            {
                float down = Mathf.Clamp(pitch + pitchOff, lowestPitch, highestPitch) * Mathf.Deg2Rad, look = down - Mathf.Min(pitchOff, 64f) * 0.5f * Mathf.Deg2Rad;
                lookLift = dist * (Mathf.Sin(down) - Mathf.Cos(down) * Mathf.Tan(look));
            }
            return focus + d * dist;
        }

        static readonly Vector2[] Sight = { Vector2.zero, new Vector2(0.3f, 0.3f), new Vector2(-0.3f, 0.3f), new Vector2(0.3f, -0.3f), new Vector2(-0.3f, -0.3f) };
        static readonly float[] sightWall = new float[5], sightAny = new float[5];
        static readonly Collider[] lens = new Collider[32];

        /// <summary>How far back along dir the rider can still be seen from: five sight lines round the rider, and
        /// it counts as blocked only where most of them are, so a rail, a rope or a post never does. `any` also
        /// counts trunks, posts and other things less than 1.6 m wide.</summary>
        public float WallFree(Vector3 focus, Vector3 dir, float length, Transform ignoreA, Transform ignoreB, out float any)
        {
            Vector3 side = Vector3.Cross(Vector3.up, dir).normalized, up = Vector3.Cross(dir, side);
            for (int k = 0; k < Sight.Length; k++)
            {
                float w = length, a = length;
                int n = Physics.RaycastNonAlloc(focus + side * Sight[k].x + up * Sight[k].y, dir, hits, length, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore);
                if (n == hits.Length) Overflows++;
                for (int i = 0; i < n; i++)
                {
                    var c = hits[i].collider;
                    if (c == null || hits[i].distance >= a && hits[i].distance >= w || Mine(c, ignoreA, ignoreB)) continue;
                    a = Mathf.Min(a, hits[i].distance);
                    if (hits[i].distance < w && (!Narrow(c) || Joined(hits[i].point, dir, side, ignoreA, ignoreB))) w = hits[i].distance;
                }
                sightWall[k] = w; sightAny[k] = a;
            }
            System.Array.Sort(sightWall); System.Array.Sort(sightAny);
            any = Back(sightAny[2], length);
            return Back(sightWall[2], length);
        }

        static float Back(float hit, float length) => hit >= length ? length : Mathf.Max(0.3f, hit - 0.25f);

        static bool Mine(Collider c, Transform ignoreA, Transform ignoreB)
        {
            Transform t = c.transform;
            return (ignoreA != null && t.IsChildOf(ignoreA)) || (ignoreB != null && t.IsChildOf(ignoreB)) || Passing(c);
        }

        static bool Narrow(Collider c)
        {
            Vector3 e = c.bounds.size;
            return e.x < 1.6f && e.z < 1.6f;
        }

        /// <summary>A narrow piece that is part of something wide: a shop front or a barn wall built of short lengths
        /// beside each other hides you as a whole wall does, a post or a trunk on its own doesn't. (Walking in at a
        /// shop door with the view set to one side, the camera noticed the front only once it was at your back,
        /// CI run 51876568280.)</summary>
        static bool Joined(Vector3 at, Vector3 dir, Vector3 side, Transform ignoreA, Transform ignoreB)
        {
            bool Solid(float off)
            {
                Vector3 from = at + side * off - dir * 0.6f;
                return Physics.Raycast(from, dir, out RaycastHit h, 1.4f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore) && !Mine(h.collider, ignoreA, ignoreB);
            }
            bool l = Solid(-0.7f), r = Solid(0.7f);
            return (l && r) || (l && Solid(-1.3f)) || (r && Solid(1.3f));
        }

        /// <summary>How far out the lens itself fits, up to c: you can be seen past the edge of a wall that the camera would
        /// still be half inside. Counted when picking the angle too, not only once the camera is there: at a shop's door
        /// with the view to one side the angle passed as free, and the camera came in on your neck (CI run 51887185762).</summary>
        float LensFree(Vector3 focus, Vector3 dir, float c, Transform ignoreA, Transform ignoreB)
        {
            float t = c;
            for (int i = 0; i < 12 && t > 0.5f; i++, t -= 0.2f)
                if (!LensInside(focus + dir * t, ignoreA, ignoreB, out bool big) || !big) return t;
            return t;
        }

        /// <summary>For the build's checks: what the lens last had to come in for.</summary>
        public string lensBy = "-";

        static bool LensInside(Vector3 at, Transform ignoreA, Transform ignoreB, out bool big)
        {
            big = false;
            bool inside = false;
            int n = Physics.OverlapSphereNonAlloc(at, 0.18f, lens, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++)
            {
                if (Mine(lens[i], ignoreA, ignoreB)) continue;
                inside = true;
                if (!Narrow(lens[i])) big = true;
            }
            return inside;
        }

        // In a wood the camera goes low, under the leaves (about 1.2 m up), a little to one side of the horse so
        // the way ahead shows past its shoulder (CI run 51706203274: at head height, 2.1 m up, the whole screen
        // was leaves; down low but swung out to the side, as before, you saw the horse side-on).
        const float WoodsPitch = -10f, WoodsTop = 4f, WoodsYaw = 22f, WoodsDistance = 4.4f;
        float heldScore = float.MaxValue, heldClear, heldLeaves, plainFor;
        bool plainFree;

        /// <summary>The player is turning the camera by hand (B1408): hands over the offset the camera has moved
        /// itself, so the caller can add it to the player's own angle and the view doesn't jump, and from then on
        /// the camera keeps exactly the angle the player picks (until something blocks it).</summary>
        public void TakeOffsets(out float yawBy, out float pitchBy)
        {
            yawBy = yawOff; pitchBy = pitchOff;
            yawOff = pitchOff = targetYaw = targetPitch = 0f;
            yawVel = pitchVel = waitBetter = plainFor = blockedFor = freeFor = 0f;
        }
        Vector3 lastFocus; bool hasLastFocus;

        /// <summary>Damped moves: swings away from a blocked view take about a third of a second, coming back
        /// behind the rider about a second; the distance eases in and out, and starts in early, before the
        /// a swing across the rider's back is fast rather than a cut.</summary>
        Vector3 SolveSmooth(Vector3 focus, float yaw, float pitch, float want, Transform ignoreA, Transform ignoreB, float dt)
        {
            heldScore = float.MaxValue;
            float pitchNow0 = Mathf.Clamp(pitch + pitchOff, lowestPitch, highestPitch);
            float clearHere = Clear(focus, Quaternion.Euler(pitchNow0, yaw + yawOff, 0f) * Vector3.back, want, ignoreA, ignoreB);
            // Swing faster when pressed against something or sitting in leaves; otherwise unhurried.
            bool pressed = clearHere < shortest || (dist > 0f && Canopy.Depth(focus + Quaternion.Euler(pitchNow0, yaw + yawOff, 0f) * Vector3.back * dist) > 0f);
            // Right at the rider's head: swing out fast (a fast swing, never a cut across the rider's back).
            bool rush = clearHere < 0.9f;
            float outTime = rush ? 0.05f : pressed ? 0.12f : 0.25f, backTime = 0.9f;
            float yTime = Mathf.Abs(targetYaw) > Mathf.Abs(yawOff) ? outTime : backTime;
            float pTime = Mathf.Abs(targetPitch) > Mathf.Abs(pitchOff) ? outTime : backTime;
            if (rush) yTime = pTime = outTime;
            yawOff = Mathf.SmoothDamp(yawOff, targetYaw, ref yawVel, yTime, rush ? 720f : 240f, dt);
            pitchOff = Mathf.SmoothDamp(pitchOff, targetPitch, ref pitchVel, pTime, rush ? 480f : 160f, dt);

            float pitchNow = Mathf.Clamp(pitch + pitchOff, lowestPitch, highestPitch);
            Vector3 d = Quaternion.Euler(pitchNow, yaw + yawOff, 0f) * Vector3.back;
            float clearNow = Clear(focus, d, want, ignoreA, ignoreB);
            // (A fatter look-ahead ball was tried first: riding along a wall it grazed the wall all the way and
            // pulled the camera in to 1.7 m for nothing, CI run 51606711577.)
            // In a wood, out of the leaves is nowhere: a fixed, slightly closer distance (pulling in to get out of
            // them put the camera on the rider's back).
            float target = woods ? Mathf.Min(clearNow, WoodsDistance) : Canopy.FreeDistance(focus, d, clearNow, Mathf.Min(shortest, clearNow));
            // (Coming in early for a wall the horse is about to pass was tried in CI run 51631271729: in curving
            // cave passages and along the barn it pulled the camera in to 1-2 m again and again for nothing.)
            if (dist < 0f) { dist = target; distVel = 0f; }
            else dist = Mathf.SmoothDamp(dist, target, ref distVel, target < dist ? 0.12f : 0.7f, 12f, dt);
            if (dist > clearNow) { dist = clearNow; distVel = Mathf.Min(distVel, 0f); }   // never through a wall
            // Only when something is right at the rider's head is there a cut (above that it comes in close for a
            // moment and swings out quickly, which reads as one smooth move instead of a jump).
            if (clearNow < 0.7f)
            {
                Vector3 to = Quaternion.Euler(Mathf.Clamp(pitch + targetPitch, lowestPitch, highestPitch), yaw + targetYaw, 0f) * Vector3.back;
                float c = Clear(focus, to, want, ignoreA, ignoreB);
                // Cut only for a small turn; a big one is the fast swing above, unless the camera is almost
                // in the rider (a fast swing then passed through the rider, cave 2 in run 51631271729).
                if (c > shortest + 0.5f && (clearNow < 0.4f || (Mathf.Abs(targetYaw - yawOff) < 40f && Mathf.Abs(targetPitch - pitchOff) < 25f)))
                {
                    yawOff = targetYaw; pitchOff = targetPitch; yawVel = pitchVel = 0f;
                    d = to; clearNow = c;
                    dist = Mathf.Min(Canopy.FreeDistance(focus, d, c, Mathf.Min(shortest, c)), c); distVel = 0f;
                }
            }
            float tight = Mathf.InverseLerp(want * 0.75f, shortest, dist);
            float ease = 1f - Mathf.Exp(-3f * dt);
            fovAdd = Mathf.Lerp(fovAdd, Mathf.Max(tight * 12f, woods ? 8f : 0f), ease);
            // Leaves between the lens and the horse's tail are not drawn (the horse reaches about 1.4 m back from
            // the saddle): hanging branches hid the rider in a wood (CI run 51709494024).
            nearClip = Mathf.Lerp(nearClip, woods ? Mathf.Clamp(dist - 1.9f, 0.1f, 2.6f) : 0.1f, 1f - Mathf.Exp(-6f * dt));
            if (nearClip > dist - 1.7f) nearClip = Mathf.Max(0.1f, dist - 1.7f);       // never clip the horse or rider
            if (nearClip > 0.15f)
            {
                // Nor the ground at the bottom of the screen (run 51712914132 showed sky through the clipped ground
                // under a camera 1 m up): the nearest ground in view is about 1.4 x the camera's height away.
                Vector3 at = focus + d * dist;
                float up = Physics.Raycast(at, Vector3.down, out RaycastHit g, 6f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore) ? g.distance : 6f;
                nearClip = Mathf.Min(nearClip, Mathf.Max(0.1f, up * 1.3f));
            }
            lookLift = Mathf.Lerp(lookLift, woods ? -0.35f : 0f, ease);
            lookAhead = Mathf.Lerp(lookAhead, woods ? 6f : 0f, ease);
            return focus + d * dist;
        }

        static readonly RaycastHit[] edgeHits = new RaycastHit[64];

        /// <summary>How much of five short rays from the camera into its view (two each side, one up, about
        /// 2 m) hit something solid: a post or a wall corner there fills a side of the
        /// frame even when the rider is in clear view (the barn-wall still, run 51287357111).</summary>
        public static float NearSolid(Vector3 cam, Vector3 ahead, Transform ignoreA, Transform ignoreB)
        {
            Vector3 side = Vector3.Cross(Vector3.up, ahead);
            side = side.sqrMagnitude > 0.001f ? side.normalized : Vector3.right;
            float n = 0f;
            // Inside the frame: about 17 and 31 degrees to each side, and up. The rays used to point at 37 and
            // 56 degrees, outside a 40 degree view, so the barn's corner post at the frame's edge was never seen.
            // Reach 3 m: the barn corner in the barn-wall still stood 2.5 m from the lens and filled a fifth of
            // the frame, just past the old 2.0-2.4 m rays (run 51361561593).
            n += RayHits(cam, (ahead + side * 0.3f).normalized, 3.2f, ignoreA, ignoreB) ? 1f : 0f;
            n += RayHits(cam, (ahead - side * 0.3f).normalized, 3.2f, ignoreA, ignoreB) ? 1f : 0f;
            n += RayHits(cam, (ahead + side * 0.6f).normalized, 3.0f, ignoreA, ignoreB) ? 0.8f : 0f;
            n += RayHits(cam, (ahead - side * 0.6f).normalized, 3.0f, ignoreA, ignoreB) ? 0.8f : 0f;
            n += RayHits(cam, (ahead + Vector3.up * 0.3f).normalized, 2.6f, ignoreA, ignoreB) ? 0.8f : 0f;
            return n;
        }

        /// <summary>How much of the horse (or the truck's body) below the focus is cut off from the camera at
        /// cam: two sight lines, to the back and the chest, 1 m under the focus. The focus line itself can
        /// be clear while a porch beam crosses the horse (the homestead still, run 51374696806).</summary>
        public static float BodyHidden(Vector3 cam, Vector3 focus, Transform ignoreA, Transform ignoreB)
        {
            Vector3 low = focus + Vector3.down * 1.0f;   // the horse's back and barrel; 1.3 m read bumps in the grass by its knees as cover
            Vector3 flat = focus - cam; flat.y = 0f;
            Vector3 ahead = flat.sqrMagnitude > 0.01f ? flat.normalized : Vector3.forward;
            float n = 0f;
            foreach (Vector3 t in new[] { low, low + ahead * 0.7f })
            {
                Vector3 d = t - cam;
                float len = d.magnitude - 0.4f;       // stop short of the horse itself
                if (len > 0.1f && RayHits(cam, d / d.magnitude, len, ignoreA, ignoreB)) n += 0.5f;
            }
            return n;
        }

        static bool RayHits(Vector3 from, Vector3 dir, float reach, Transform ignoreA, Transform ignoreB)
        {
            int n = Physics.RaycastNonAlloc(from, dir, edgeHits, reach, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore);
            if (n == edgeHits.Length) Overflows++;
            for (int i = 0; i < n; i++)
            {
                var h = edgeHits[i];
                if (h.collider == null || Passing(h.collider)) continue;
                Transform t = h.collider.transform;
                if (ignoreA != null && t.IsChildOf(ignoreA)) continue;
                if (ignoreB != null && t.IsChildOf(ignoreB)) continue;
                return true;
            }
            return false;
        }

        /// <summary>How far the camera ball can travel from focus along dir (up to length) before it touches
        /// something solid that is not the rider, the horse or the vehicle.</summary>
        static readonly System.Collections.Generic.Dictionary<int, bool> passing = new System.Collections.Generic.Dictionary<int, bool>();

        /// <summary>People and other horses walking past: the camera does not dodge them. A wild horse grazing by
        /// the cave mouth pulled the camera in to 3 cm from the rider (CI run 51742749344); a moment where one
        /// walks between is better than the view jumping onto the rider's back.</summary>
        internal static bool Passing(Collider c)
        {
            if (c is CharacterController) return true;
            int id = c.GetInstanceID();
            if (!passing.TryGetValue(id, out bool p))
            {
                p = c.GetComponentInParent<Ranch.RanchHorse>() != null;
                if (passing.Count > 4096) passing.Clear();
                passing[id] = p;
            }
            return p;
        }

        public float Clear(Vector3 focus, Vector3 dir, float length, Transform ignoreA, Transform ignoreB)
            => Mathf.Min(ClearWith(focus, dir, length, radius, ignoreA, ignoreB), Mathf.Max(0.2f, Canopy.TrunkFree(focus, dir, length, radius) - 0.05f));

        float ClearWith(Vector3 focus, Vector3 dir, float length, float ball, Transform ignoreA, Transform ignoreB)
        {
            int n = Physics.SphereCastNonAlloc(focus, ball, dir, hits, length, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore);
            if (n == hits.Length) Overflows++;
            float nearest = length;
            for (int i = 0; i < n; i++)
            {
                var h = hits[i];
                if (h.collider == null || h.distance <= 0f) continue;          // already touching at the start
                Transform t = h.collider.transform;
                if (ignoreA != null && t.IsChildOf(ignoreA)) continue;
                if (ignoreB != null && t.IsChildOf(ignoreB)) continue;
                if (Passing(h.collider)) continue;                            // people and horses walking past
                if (h.distance < nearest) nearest = h.distance;
            }
            return Mathf.Max(0.2f, nearest - 0.05f);
        }
    }

    /// <summary>
    /// Widens the main camera's view in tight spaces (B562). Other scripts (the opening, the creator) set the field
    /// of view outright: a value that is not the one written here last becomes the new base, so this only ever adds.
    /// Also keeps at least a 62 degree wide view across the screen, so a 4:3 iPad does not feel like a tunnel.
    /// </summary>
    public static class ViewComfort
    {
        static Camera lastCam;
        static float baseFov = -1f, written = -1f, add;
        /// <summary>The near clip the riding camera wants this frame (raised under trees, B1407), for scripts that
        /// also set the near clip each frame (RanchHouse): they keep at least this outdoors. 0 when on foot.</summary>
        public static float NearWanted;

        /// <summary>The near clip for a camera at a spot (B1729): with a wall or a counter within reach of the lens the
        /// view starts 3 cm out, not 10. Looking along a wall from right beside it, the corners of a 10 cm near clip
        /// reached through the wall and showed the street behind it. A larger clip (leaves in a wood) stays as asked.</summary>
        public static float NearBy(Vector3 at, float wanted)
            => wanted <= 0.11f && Physics.CheckSphere(at, 0.35f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore) ? 0.03f : wanted;

        public static void Apply(Camera cam, float extra, float dt)
        {
            if (cam == null) return;
            if (cam != lastCam) { lastCam = cam; baseFov = cam.fieldOfView; written = -1f; add = 0f; }
            if (written >= 0f && Mathf.Abs(cam.fieldOfView - written) > 0.01f) baseFov = cam.fieldOfView;
            float aspect = cam.aspect > 0.1f ? cam.aspect : 16f / 9f;
            float minVertical = 2f * Mathf.Atan(Mathf.Tan(31f * Mathf.Deg2Rad) / aspect) * Mathf.Rad2Deg;
            float floor = Mathf.Max(baseFov, Mathf.Min(minVertical, 60f));
            add = Mathf.Lerp(add, extra, 1f - Mathf.Exp(-3f * dt));
            float maxVertical = 2f * Mathf.Atan(Mathf.Tan(47.5f * Mathf.Deg2Rad) / aspect) * Mathf.Rad2Deg;   // never wider than 95 degrees across
            written = Mathf.Min(floor + add, Mathf.Max(floor, Mathf.Min(maxVertical, 75f)));
            cam.fieldOfView = written;
        }

        static float nextRoom, room;
        static readonly Vector3[] Around =
        {
            new Vector3(1f, 0f, 0f), new Vector3(-1f, 0f, 0f), new Vector3(0f, 0f, 1f), new Vector3(0f, 0f, -1f),
            new Vector3(0.71f, 0f, 0.71f), new Vector3(-0.71f, 0f, 0.71f), new Vector3(0.71f, 0f, -0.71f), new Vector3(-0.71f, 0f, -0.71f),
        };

        /// <summary>How closed-in a spot is, 0 (open ground) to 1 (a stall or a narrow aisle), from eight level
        /// rays and one up; measured four times a second.</summary>
        public static float Closeness(Vector3 eye, Transform ignore)
        {
            // Measured again at once after a jump (a teleport, the next CI still): CI stills taken within a quarter
            // second of each other all read the first spot's value.
            if (ViewSolver.Now < nextRoom && (eye - roomAt).sqrMagnitude < 0.25f) return room;
            nextRoom = ViewSolver.Now + 0.25f;
            roomAt = eye;
            const float reach = 7f;
            float sum = 0f;
            // At the eye and at chest height: a stall's walls stop below the eye, with only bars above them, so
            // rays at the eye alone saw the stall as open (closeness 0.25 looking at its back wall).
            Vector3 chest = eye + Vector3.down * 0.7f;
            for (int i = 0; i < Around.Length; i++)
            {
                free[i] = Mathf.Min(RayFree(eye, Around[i], reach, ignore), RayFree(chest, Around[i], reach, ignore));
                sum += free[i];
            }
            float avg = sum / Around.Length;
            // Half from the four nearest sides: a stall's open front onto the aisle used to dilute it to 0.35.
            System.Array.Sort(free);
            float near4 = (free[0] + free[1] + free[2] + free[3]) / 4f;
            float d = 0.5f * avg + 0.5f * near4;
            float roof = RayFree(eye, Vector3.up, 12f, ignore) < 12f ? 1f : 0f;     // a barn's roof is 8-10 m up
            room = Mathf.Clamp01(Mathf.InverseLerp(6.5f, 2.5f, d) * (0.6f + 0.4f * roof));   // was 5.5 to 1.8: a stall read only 0.2
            return room;
        }

        static float zoomHeld, zoom;

        /// <summary>How much to widen the view on foot, 0 to 1: as Closeness, but steady (B1507). It only changes
        /// when you have really gone into or out of a tight place, and then slowly, so the view no longer zooms in
        /// and out while you walk through a door or along a wall.</summary>
        public static float SteadyRoom(Vector3 eye, Transform ignore, bool indoors, float dt)
        {
            float now = indoors ? 1f : Closeness(eye, ignore);
            if (Mathf.Abs(now - zoomHeld) > 0.35f || now <= 0f || now >= 1f) zoomHeld = now;
            zoom = Mathf.MoveTowards(zoom, zoomHeld, 0.5f * dt);
            return zoom;
        }

        static Vector3 roomAt = new Vector3(1e6f, 0f, 0f);
        internal static void MeasureNow() { nextRoom = -1f; roomAt = new Vector3(1e6f, 0f, 0f); }
        static readonly float[] free = new float[8];

        static readonly RaycastHit[] rayHits = new RaycastHit[64];

        static float RayFree(Vector3 from, Vector3 dir, float reach, Transform ignore)
        {
            int n = Physics.RaycastNonAlloc(from, dir, rayHits, reach, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore);
            if (n == rayHits.Length) ViewSolver.Overflows++;
            float nearest = reach;
            for (int i = 0; i < n; i++)
            {
                var h = rayHits[i];
                if (h.collider == null || ViewSolver.Passing(h.collider)) continue;
                if (ignore != null && h.collider.transform.IsChildOf(ignore)) continue;
                if (h.distance < nearest) nearest = h.distance;
            }
            return nearest;
        }
    }

    /// <summary>
    /// The riding camera's leaf cut-away (B1407): leaves inside a cone from the camera to the rider are not drawn
    /// (Resources/Style/Leaf.shader reads these), so low branches in a wood don't hide the rider. Two global
    /// vectors a frame; the shader's test is a few math operations a pixel, cheap on an iPad.
    /// </summary>
    public static class ViewCut
    {
        static readonly int A = Shader.PropertyToID("_ViewCutA"), B = Shader.PropertyToID("_ViewCutB");
        static bool on;

        /// <summary>Cut leaves between cam and rider; radius is the cone's width at the rider (meters).</summary>
        public static void Set(Vector3 cam, Vector3 rider, float radius)
        {
            Shader.SetGlobalVector(A, new Vector4(cam.x, cam.y, cam.z, 1f));
            Shader.SetGlobalVector(B, new Vector4(rider.x, rider.y, rider.z, radius));
            on = true;
        }

        public static void Off()
        {
            if (!on) return;
            Shader.SetGlobalVector(A, Vector4.zero);
            on = false;
        }
    }
}
