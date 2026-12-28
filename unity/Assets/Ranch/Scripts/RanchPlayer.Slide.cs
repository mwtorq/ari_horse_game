using UnityEngine;

namespace Ranch
{
    /// <summary>Down a water slide (user, Dec 27, 2026, B1809: "city pool - can't go down slide properly"). At the top a Slide button
    /// shows, and walking into the flume starts it too. You sit, pick up speed as it drops, bank through its bends, shoot off the end
    /// and splash into the water. Slides are World.WorldSlide.</summary>
    public partial class RanchPlayer
    {
        const float SlideReach = 1.5f, SlideStart = 1.6f, SlideMost = 7.5f;

        bool sliding, slideSplash;
        World.WorldSlide slide, slideNear;
        float slideAlong, slideSpeed, slideClock, slideLook;
        Vector3 slideFrom, slideLast, slideWay;

        /// <summary>On the way down a water slide.</summary>
        public bool Sliding => sliding;

        /// <summary>The slide whose top you stand at, looked for a few times a second.</summary>
        void FindSlide(Vector2 move)
        {
            if (slideSplash && Swimming)
            {
                slideSplash = false;
                Vector3 at = transform.position;
                at.y = RanchWater.Surface(at);
                WaterSplash.At(at, velocity, 1f);
                GameSound.SoundOut.Play(GameSound.SoundBank.PickFirst("Hoof/Water/splash", "Foot/Water/walk"), at, GameSound.Bus.Footsteps, 1f, 0.05f, 0.1f, 1f, 40f);
            }
            else if (slideSplash && Time.time > slideClock + 3f) slideSplash = false;
            if (Time.time >= slideLook)
            {
                slideLook = Time.time + 0.2f;
                slideNear = null;
                if (!Swimming && leading == null && !RanchMap.IsOpen)
                    foreach (var s in World.WorldSlide.All)
                    {
                        if (s == null || s.path.Length < 2) continue;
                        Vector3 to = s.Top - transform.position;
                        if (Mathf.Abs(to.y) < 0.8f && to.x * to.x + to.z * to.z < SlideReach * SlideReach) slideNear = s;
                    }
            }
            if (slideNear == null || move.y < 0.3f) return;
            // Walking on into the flume: the same as the button.
            Vector3 mouth = slideNear.At(0f, out Vector3 way) - transform.position;
            way.y = mouth.y = 0f;
            if (mouth.magnitude < 0.45f && Vector3.Dot(transform.forward, way.normalized) > 0.5f) StartSlide(slideNear);
        }

        bool CanSlide => slideNear != null && !sliding && mount == null && !sitting && !Swimming && !RanchMap.IsOpen;

        void StartSlide(World.WorldSlide s)
        {
            slide = s; slideNear = null;
            sliding = true; slideSplash = false;
            jumping = false; hasMoved = true;
            slideAlong = 0f; slideSpeed = SlideStart; slideClock = 0f;
            slideFrom = slideLast = transform.position;
            s.At(0f, out slideWay);
            velocity = Vector3.zero;
            body.enabled = false;
            swingBehind = true; swingTo = 0f;
        }

        void SlideStep(float dt)
        {
            // Carried somewhere else in the middle of it (the map, a passage), or the pool is no longer there.
            if (slide == null || (transform.position - slideLast).sqrMagnitude > 1f) { EndSlide(Vector3.zero); return; }
            slideClock += dt;
            const float Sit = 0.45f;                                  // sitting down at the top
            if (slideClock > Sit)
            {
                // Water runs down the flume: little friction, a gentle push where it is nearly level.
                float pull = Mathf.Max(0.6f, -slideWay.y * 9.8f * 0.85f - slideSpeed * 0.25f);
                slideSpeed = Mathf.Min(slideSpeed + pull * dt, SlideMost);
                slideAlong += slideSpeed * dt;
            }
            Vector3 at = slide.At(slideAlong, out slideWay) + Vector3.up * 0.03f;
            if (slideClock <= Sit) at = Vector3.Lerp(slideFrom, at, Mathf.SmoothStep(0f, 1f, slideClock / Sit));
            float want = Mathf.Atan2(slideWay.x, slideWay.z) * Mathf.Rad2Deg;
            yaw = Mathf.MoveTowardsAngle(yaw, want, (slideClock <= Sit ? 420f : 300f) * dt);
            ApplyLook();
            transform.position = slideLast = at;
            if (slideAlong < slide.Length) return;
            Vector3 off = slideWay * slideSpeed;
            transform.position = at + new Vector3(slideWay.x, 0f, slideWay.z).normalized * 0.4f + Vector3.up * 0.1f;
            EndSlide(off);
            slideSplash = true;
            slideClock = Time.time;
        }

        void EndSlide(Vector3 off)
        {
            sliding = false; slide = null;
            body.enabled = true;
            velocity = new Vector3(off.x, 0f, off.z);
            fallSpeed = off.y;
            if (off != Vector3.zero) { jumping = true; jumpedAt = Time.time; }
        }

        void DrawSlide()
        {
            if (CanSlide && RanchHud.Button(ActionRect(0), "Slide", buttonStyle)) StartSlide(slideNear);
        }

        bool OverSlide(Vector2 gui) => CanSlide && ActionRect(0).Contains(gui);
    }
}
