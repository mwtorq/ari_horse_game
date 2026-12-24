using UnityEngine;

namespace Theater
{
    /// <summary>
    /// The seated audience of the Grand Theater claps in its seats: while applause plays, each of the four audience
    /// groups (<see cref="TheaterStage.audience"/>) bobs a few centimeters with its own rhythm, and for a standing
    /// ovation the groups rise one after another, stay up while the house cheers, then sit back down.
    /// Only the four group transforms move (no per-person objects, no skinned animation); a hidden group (house not
    /// full) stays hidden, and every group goes back to where it was when the cheer ends or this is disabled.
    /// Same code on iOS and Android.
    /// </summary>
    public class TheaterCrowd : MonoBehaviour
    {
        const float Ovation = 0.95f, RiseMeters = 0.4f, RiseTime = 0.6f, Stagger = 0.3f, SitTime = 0.8f;

        Transform[] groups = new Transform[0];
        Vector3[] home = new Vector3[0];
        Vector3[] up = new Vector3[0];
        float startAt, clapFor, holdFor, amp, endAt;
        bool cheering, standing;

        /// <summary>Make the audience of this hall cheer. Strength as for the applause sound (about 0.5 for a good
        /// cue, 1 or more for a top finish); 0.95 or more is a standing ovation.</summary>
        public static void Cheer(TheaterStage stage, float strength)
        {
            if (stage == null || stage.audience == null || stage.audience.Length == 0) return;
            var crowd = stage.GetComponent<TheaterCrowd>();
            if (crowd == null) crowd = stage.gameObject.AddComponent<TheaterCrowd>();
            crowd.Begin(stage, strength);
        }

        void Begin(TheaterStage stage, float strength)
        {
            strength = Mathf.Clamp(strength, 0f, 1.5f);
            if (!cheering) Capture(stage);
            float now = Time.unscaledTime;
            bool stand = strength >= Ovation;
            float k = Mathf.Clamp01(strength);
            float clap = Mathf.Lerp(1.5f, 4f, k);
            if (stand)
            {
                float hold = Mathf.Lerp(4f, 6f, Mathf.Clamp01(strength - Ovation));
                if (standing && cheering)
                    holdFor = Mathf.Max(holdFor, now - startAt - RiseTime - Stagger * 3f + hold); // already up: stay longer
                else { startAt = now; holdFor = hold; }
                standing = true;
                clap = RiseTime + Stagger * 3f + holdFor + SitTime;
                endAt = startAt + clap;
            }
            else
            {
                if (!cheering) { startAt = now; standing = false; }
                endAt = Mathf.Max(endAt, now + clap);
            }
            clapFor = endAt - startAt;
            amp = Mathf.Max(amp * (cheering ? 1f : 0f), Mathf.Lerp(0.02f, 0.04f, k));
            cheering = true;
            enabled = true;
        }

        void Capture(TheaterStage stage)
        {
            int n = stage.audience.Length;
            if (groups.Length != n) { groups = new Transform[n]; home = new Vector3[n]; up = new Vector3[n]; }
            for (int i = 0; i < n; i++)
            {
                var g = stage.audience[i];
                var tr = g != null ? g.transform : null;
                groups[i] = tr;
                if (tr == null) continue;
                home[i] = tr.localPosition;
                // One world meter straight up, in the group's parent space (the hall model may be scaled or turned).
                up[i] = tr.parent != null ? tr.parent.InverseTransformVector(Vector3.up) : Vector3.up;
            }
        }

        void Update()
        {
            if (!cheering) { enabled = false; return; }
            float t = Time.unscaledTime - startAt;
            if (t >= clapFor) { Restore(); return; }
            // Clapping fades in quickly and out over the last moment.
            float env = Mathf.Clamp01(t / 0.2f) * Mathf.Clamp01((clapFor - t) / 0.6f);
            for (int i = 0; i < groups.Length; i++)
            {
                var tr = groups[i];
                if (tr == null || !tr.gameObject.activeInHierarchy) continue;
                float hz = 3.2f + 0.27f * i, phase = 1.9f * i;
                float bob = amp * env * (0.5f - 0.5f * Mathf.Cos(2f * Mathf.PI * hz * t + phase));
                float rise = 0f;
                if (standing)
                {
                    float delay = Stagger * i;
                    float upAt = Mathf.Clamp01((t - delay) / RiseTime);
                    float sitAt = Mathf.Clamp01((t - (delay + RiseTime + holdFor)) / SitTime);
                    rise = RiseMeters * Mathf.SmoothStep(0f, 1f, upAt) * (1f - Mathf.SmoothStep(0f, 1f, sitAt));
                }
                tr.localPosition = home[i] + up[i] * (bob + rise);
            }
        }

        void Restore()
        {
            for (int i = 0; i < groups.Length; i++)
                if (groups[i] != null) groups[i].localPosition = home[i];
            cheering = standing = false;
            amp = 0f;
            enabled = false;
        }

        void OnDisable() { if (cheering) Restore(); }
    }
}
