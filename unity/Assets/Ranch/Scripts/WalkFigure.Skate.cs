using UnityEngine;

namespace Ranch
{
    // On ice skates (B1808) and down a water slide (B1809): the skates on the feet, and the two poses.
    public sealed partial class WalkFigure
    {
        /// <summary>From the sole of a rented boot down to the ice, at Rider_M's size.</summary>
        const float BladeUp = 0.074f;

        GameObject skateFrom, skateL, skateR;
        float skate, skatePhase, effort, bank, slideBy;
        Vector3 slideTo = Vector3.forward;

        float SkateSize => Girl ? 0.84f : 1f;

        /// <summary>How far the skates lift the soles off the floor.</summary>
        float SkateLift => skateL != null ? BladeUp * SkateSize : 0f;

        /// <summary>Puts the rented skates on the feet, or takes them off.</summary>
        void Lace(GameObject boot)
        {
            if (boot == skateFrom && (boot == null || skateL != null)) return;
            Unlace();
            if (boot == null || !ready || ankleUp <= 0f) return;
            skateFrom = boot;
            skateL = Fit(boot, footL, levelL);
            skateR = Fit(boot, footR, levelR);
        }

        GameObject Fit(GameObject boot, Transform foot, Quaternion level)
        {
            // The boot's origin lies under the ankle at the sole, its toe along +Z, when the foot is flat on the floor.
            Quaternion flat = foot.rotation * Quaternion.Inverse(level);
            var on = Object.Instantiate(boot);
            on.name = "Skate";
            foreach (var c in on.GetComponentsInChildren<Collider>(true)) Object.Destroy(c);
            var t = on.transform;
            t.SetPositionAndRotation(foot.position - flat * Vector3.up * (ankleUp * fig.lossyScale.y), flat * SkateTurn(boot));
            t.localScale = boot.transform.lossyScale * SkateSize;
            t.SetParent(foot, true);
            on.SetActive(true);
            return on;
        }

        // The model's own part keeps the turn the importer gave it, if any.
        static Quaternion SkateTurn(GameObject boot) => boot.transform.localRotation;

        void Unlace()
        {
            if (skateL != null) Drop(skateL);
            if (skateR != null) Drop(skateR);
            skateL = skateR = skateFrom = null;
        }

        static void Drop(GameObject o) { if (Application.isPlaying) Object.Destroy(o); else Object.DestroyImmediate(o); }

        /// <summary>Skating: knees bent and the chest low, one leg after the other pushing out to the side and back while the other
        /// glides, the arms swinging against them; leaning into a turn; and feet side by side when you only glide.</summary>
        void Skate(in Doing d, float dt)
        {
            float w = Mathf.SmoothStep(0f, 1f, skate), pace = Mathf.Abs(d.speed), go = Mathf.Clamp01(pace / 3f);
            effort = Mathf.MoveTowards(effort, d.skateEffort, dt * 2f);
            float was = skatePhase;
            skatePhase += dt * Mathf.Lerp(0.45f, 0.95f, Mathf.Clamp01(pace / 8f)) * Mathf.Clamp01(effort * 3f);
            // The blade bites at each push.
            if (dt > 0f && effort > 0.35f && Mathf.Floor(was * 2f + 0.5f) != Mathf.Floor(skatePhase * 2f + 0.5f))
                GameSound.SoundOut.Play(GameSound.SoundBank.PickFirst("Foot/Ice/skate"), fig.position, GameSound.Bus.Footsteps, 0.5f * effort + 0.1f, 0.08f, 0.15f, 1f, 25f);
            // Into the turn, as a rider on a bicycle leans: by the speed and how fast you come round.
            float lean = Mathf.Clamp(Mathf.Atan(d.speed * d.turn * Mathf.Deg2Rad / 9.8f) * Mathf.Rad2Deg, -24f, 24f);
            bank = dt > 0f ? Mathf.Lerp(bank, lean, 1f - Mathf.Exp(-6f * dt)) : lean;
            Vector3 fwd = baseRot * Vector3.forward;
            fig.rotation = Quaternion.AngleAxis(-bank * w, fwd) * baseRot;
            fig.position = baseAt;
            Vector3 right = fig.right, up = fig.up;
            float size = fig.lossyScale.y, amp = Mathf.Lerp(0.15f, 1f, go) * effort;
            float sway = Mathf.Sin((skatePhase + 0.02f) * Mathf.PI * 2f) * 0.07f * amp;       // over the leg that glides
            hips.position += (-up * (0.05f + 0.07f * go) + right * (-sway) - fwd * 0.05f * go) * (w * size);
            float stoop = (7f + 15f * go) * w;
            if (spine != null) Bend(spine, stoop, right);
            if (neck != null) Bend(neck, -stoop * 0.6f, right);
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                float s = Mathf.Repeat(skatePhase + (left ? 0f : 0.5f), 1f), out_, back, lift, turned;
                if (s < 0.5f)
                {
                    float t = s * 2f, p = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.4f, 1f, t));      // glides, then pushes
                    out_ = Mathf.Lerp(0.02f, 0.36f, p); back = Mathf.Lerp(-0.06f, 0.26f, p); lift = 0f; turned = 32f * p;
                }
                else
                {
                    float t = Mathf.SmoothStep(0f, 1f, s * 2f - 1f);                                       // and comes back in over the ice
                    out_ = Mathf.Lerp(0.36f, 0.02f, t); back = Mathf.Lerp(0.26f, -0.06f, t); lift = Mathf.Sin((s * 2f - 1f) * Mathf.PI) * 0.09f; turned = Mathf.Lerp(32f, 0f, t);
                }
                float side = left ? -1f : 1f, still = left ? 0.05f : -0.05f;                               // gliding, one foot a little ahead
                Vector3 sole = baseAt + (right * (side * (0.1f + out_ * amp)) + fwd * (-back * amp + still * (1f - amp)) + up * (ankleUp + lift * amp)) * size;
                Transform thigh = left ? thighL : thighR, calf = left ? calfL : calfR, foot = left ? footL : footR;
                Limb(thigh, calf, foot, Vector3.Lerp(foot.position, sole, w), fwd + right * (side * 0.25f));
                Quaternion flat = Quaternion.AngleAxis(side * (4f + turned * amp), up) * Quaternion.AngleAxis(lift * amp * 160f, right) * fig.rotation * (left ? levelL : levelR);
                foot.rotation = Quaternion.Slerp(foot.rotation, flat, w);
                // Arms: against the legs while pushing, out a little for balance while gliding.
                float swing = Mathf.Sin((skatePhase + (left ? 0.27f : 0.77f)) * Mathf.PI * 2f) * amp;
                Transform arm = left ? armL : armR, fore = left ? foreL : foreR, hand = left ? handL : handR;
                Vector3 outward = right * side;
                Vector3 upper = (-up + outward * Mathf.Lerp(0.55f, 0.3f, amp) + fwd * (0.1f + swing * 0.6f)).normalized;
                Vector3 lower = (-up * 0.55f + outward * Mathf.Lerp(0.5f, 0.05f, amp) + fwd * (0.55f + swing * 0.55f)).normalized;
                Aim(arm, fore.position, upper, w * 0.9f);
                Aim(fore, hand.position, lower, w * 0.9f);
                Paddle(left, (-outward - up * 0.5f).normalized, w * 0.7f);
            }
        }

        /// <summary>Sitting in the flume: leaning back, the legs out ahead along it, the arms up for the fun of it.</summary>
        void SlideDown(in Doing d)
        {
            float w = Mathf.SmoothStep(0f, 1f, slideBy);
            if (d.sliding) slideTo = d.slideWay;
            Vector3 right = baseRot * Vector3.right, up = Vector3.Cross(slideTo, right).normalized;
            if (up.y < 0f) up = -up;
            // The body leans back from upright, halfway to square on to the flume.
            fig.SetPositionAndRotation(baseAt, Quaternion.AngleAxis(-16f * w, right) * baseRot);
            fig.position += (baseAt + up * (0.12f * fig.lossyScale.y) - hips.position) * w;
            if (spine != null) Bend(spine, 8f * w, right);
            if (neck != null) Bend(neck, 10f * w, right);
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                Vector3 outward = left ? -right : right;
                Transform thigh = left ? thighL : thighR, calf = left ? calfL : calfR, foot = left ? footL : footR;
                Aim(thigh, calf.position, slideTo + up * 0.22f + outward * 0.05f, w);
                Aim(calf, foot.position, slideTo - up * 0.12f, w);
                if (ankleUp > 0f) foot.rotation = Quaternion.Slerp(foot.rotation, Quaternion.LookRotation(Vector3.Slerp(up, slideTo, 0.25f), -slideTo) * (left ? levelL : levelR), w);
                Transform arm = left ? armL : armR, fore = left ? foreL : foreR, hand = left ? handL : handR;
                Aim(arm, fore.position, Vector3.up + outward * 0.35f + slideTo * 0.25f, w);
                Aim(fore, hand.position, Vector3.up + outward * 0.2f + slideTo * 0.1f, w);
                Paddle(left, slideTo, w * 0.8f);
            }
        }
    }
}
