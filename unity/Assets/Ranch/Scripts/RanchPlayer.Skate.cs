using UnityEngine;

namespace Ranch
{
    /// <summary>Ice skating at the City Ice Rink (user, Dec 27, 2026, B1808: "at ice rink, you can't rent skates"). At the counter in the
    /// hut a Rent skates button shows; it costs a few coins, and the skates go on your feet. On the ice you push off and glide: fast,
    /// with long easy stops, and you carve round when you turn. Hand the skates back at the counter, or just leave: they stay at the
    /// rink. In shoes the ice is slippery, as on any frozen pond. The rink itself is World.WorldRink.</summary>
    public partial class RanchPlayer
    {
        public const int SkateRent = 5;
        const float SkateFast = 8.5f, SkateBackward = 2.4f, SkatePush = 3.4f, SkateCoast = 0.65f, SkateBrake = 6.5f, SkateCarve = 170f;
        const float SkateWalk = 1.7f;                // on the rubber mats, on the blades

        World.WorldRink skatesFrom, rinkNear;
        float rinkLook, skateEffort;
        bool skating, atCounter;

        /// <summary>Rented skates are on your feet.</summary>
        public bool OnSkates => skatesFrom != null;

        /// <summary>Gliding on the ice on skates, now: no footsteps then (FootstepSounds).</summary>
        public static bool Gliding => onFoot != null && onFoot.isActiveAndEnabled && onFoot.mount == null && onFoot.skating;

        void UpdateSkates()
        {
            if (Time.time >= rinkLook)
            {
                rinkLook = Time.time + 0.2f;
                rinkNear = World.WorldRink.Near(transform.position);
                atCounter = rinkNear != null && rinkNear.AtCounter(transform.position);
                if (OnSkates && rinkNear != skatesFrom)
                {
                    skatesFrom = null;
                    Say("You leave the rented skates at the rink.");
                }
            }
            skating = OnSkates && !Swimming && !sitting && skatesFrom.OnIce(transform.position);
            if (!skating) skateEffort = 0f;
        }

        /// <summary>One moment on the ice: the new way and speed over it. Up pushes off, letting go glides, down stops and then goes
        /// slowly backward; the blades hold, so you go where you face and lose nothing in a turn.</summary>
        Vector3 SkateMove(float stick, float push, float dt)
        {
            Vector3 fwd = transform.forward;
            fwd.y = 0f;
            fwd.Normalize();
            bool down = body.isGrounded || Time.time - groundedAt < 0.15f;
            float pace = velocity.magnitude, along = Vector3.Dot(velocity, fwd);
            if (!down) return velocity;                              // in the air you keep going
            Vector3 way = pace > 0.05f ? velocity / pace : fwd;
            if (along < 0f && pace > 0.05f) { way = -way; pace = -pace; }
            way = Vector3.RotateTowards(way, fwd, SkateCarve * Mathf.Deg2Rad * dt, 0f);
            bool go = push > 0.05f && stick > 0f, stop = push > 0.05f && stick < 0f;
            if (go)
            {
                float most = SkateFast * Mathf.Lerp(0.3f, 1f, push);
                pace = pace < most ? Mathf.MoveTowards(pace, most, SkatePush * Mathf.Lerp(1.2f, 0.55f, Mathf.Clamp01(pace / SkateFast)) * dt) : Mathf.MoveTowards(pace, most, SkateCoast * dt);
            }
            else if (stop) pace = pace > 0f ? Mathf.MoveTowards(pace, 0f, SkateBrake * push * dt) : Mathf.MoveTowards(pace, -SkateBackward * push, 1.6f * dt);
            else pace = Mathf.MoveTowards(pace, 0f, SkateCoast * dt);
            skateEffort = Mathf.MoveTowards(skateEffort, go && pace < SkateFast * 0.97f || stop && pace <= 0f ? 1f : go ? 0.6f : 0f, dt * 2.5f);
            return way * pace;
        }

        bool SkateButton => atCounter && mount == null && !sitting && !Swimming && !sliding && nearHorse == null && nearStation == null && !RanchMap.IsOpen;

        void DrawSkates()
        {
            if (!SkateButton) return;
            if (!RanchHud.Button(ActionRect(0), OnSkates ? "Return skates" : "Rent skates", buttonStyle)) return;
            if (OnSkates)
            {
                skatesFrom = null;
                Say("Skates handed back. Come again!");
                return;
            }
            if (!RanchWallet.Spend(SkateRent)) { Say("Skates cost " + SkateRent + " coins to rent. You have " + RanchWallet.Coins + "."); return; }
            skatesFrom = rinkNear;
            Say("Skates on, for " + SkateRent + " coins. The ice is out the back door: push off, glide, and pull back to stop.");
        }

        bool OverSkates(Vector2 gui) => SkateButton && ActionRect(0).Contains(gui);

        /// <summary>For the build's stills: skates on, or off again.</summary>
        public void SkatesForStill(World.WorldRink rink) => skatesFrom = rink;
    }
}
