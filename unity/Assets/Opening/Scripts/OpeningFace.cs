using System.Collections.Generic;
using UnityEngine;

namespace Opening
{
    /// <summary>
    /// The couch rider's face through the call (B333): moods blended from the rider's face shapes (Face_Sad,
    /// Face_Smile, Face_Surprise, Face_BrowsUp, Face_EyesClosed, Face_MouthOpen, Face_Cry, made by the people
    /// thread on Rider_F/M: skin, eyebrows and eyelashes). Eases between moods, blinks now and then, and moves the
    /// mouth while she talks. Does nothing on a rider without the shapes.
    /// </summary>
    public class OpeningFace
    {
        public enum Mood { Calm, Nostalgic, Curious, Worried, Shock, Sad, Cry, Moved, Amazed, Smile, Resolve }

        static readonly string[] Names = { "Face_Sad", "Face_Smile", "Face_Surprise", "Face_BrowsUp", "Face_EyesClosed", "Face_MouthOpen", "Face_Cry" };
        const int Sad = 0, Smile = 1, Surprise = 2, Brows = 3, Closed = 4, Mouth = 5, Cry = 6;

        readonly List<(SkinnedMeshRenderer r, int[] idx)> parts = new List<(SkinnedMeshRenderer, int[])>();
        readonly float[] now = new float[Names.Length], want = new float[Names.Length];
        float nextBlink = 2f, blinkAt = -1f, ease = 2.5f;
        public bool talking;
        public bool Has => parts.Count > 0;

        public OpeningFace(GameObject rider)
        {
            if (rider == null) return;
            foreach (var r in rider.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                var m = r.sharedMesh;
                if (m == null || m.blendShapeCount == 0) continue;
                var idx = new int[Names.Length];
                bool any = false;
                for (int i = 0; i < Names.Length; i++) { idx[i] = m.GetBlendShapeIndex(Names[i]); any |= idx[i] >= 0; }
                if (any) parts.Add((r, idx));
            }
            if (parts.Count == 0) Debug.Log("[Opening] rider has no face shapes; the face stays still");
            else Debug.Log($"[Opening] face shapes on {parts.Count} meshes: " + string.Join(", ", parts.ConvertAll(p => p.r.name)));
            Set(Mood.Calm, 0f);
        }

        /// <summary>Moves toward a mood over about `secs` seconds (0: at once).</summary>
        public void Set(Mood m, float secs = 1.2f)
        {
            for (int i = 0; i < want.Length; i++) want[i] = 0f;
            switch (m)
            {
                case Mood.Calm: want[Smile] = 12f; break;
                case Mood.Nostalgic: want[Smile] = 50f; want[Brows] = 18f; break;
                case Mood.Curious: want[Brows] = 28f; want[Smile] = 10f; break;
                case Mood.Worried: want[Brows] = 55f; want[Sad] = 18f; break;
                case Mood.Shock: want[Surprise] = 62f; want[Brows] = 40f; break;
                case Mood.Sad: want[Sad] = 62f; want[Brows] = 38f; break;
                case Mood.Cry: want[Cry] = 55f; want[Sad] = 40f; want[Closed] = 38f; break;
                case Mood.Moved: want[Sad] = 28f; want[Smile] = 30f; want[Brows] = 32f; break;
                case Mood.Amazed: want[Surprise] = 65f; want[Smile] = 45f; want[Brows] = 30f; want[Mouth] = 12f; break;   // full again: the rider's inner lip is muted now (people PR 352)
                case Mood.Smile: want[Smile] = 85f; want[Brows] = 10f; break;
                case Mood.Resolve: want[Smile] = 55f; want[Brows] = 8f; break;
            }
            ease = Mathf.Max(0.01f, secs);
            if (secs <= 0f) System.Array.Copy(want, now, now.Length);
        }

        public void Update(float t, float dt)
        {
            if (parts.Count == 0) return;
            float k = 1f - Mathf.Exp(-dt * 3f / ease);
            for (int i = 0; i < now.Length; i++) now[i] = Mathf.Lerp(now[i], want[i], k);
            // A blink every few seconds (quick down, a little slower up), on top of the mood.
            if (t > nextBlink) { blinkAt = t; nextBlink = t + Random.Range(2.4f, 5.2f); }
            float b = blinkAt < 0f ? 0f : t - blinkAt;
            float blink = b < 0.07f ? b / 0.07f : b < 0.2f ? 1f - (b - 0.07f) / 0.13f : 0f;
            // Talking: the mouth opens and closes with the syllables.
            float mouth = talking ? 18f + 26f * Mathf.Abs(Mathf.Sin(t * 10.5f)) * (0.6f + 0.4f * Mathf.Sin(t * 3.1f + 1f)) : 0f;
            foreach (var (r, idx) in parts)
            {
                if (r == null) continue;
                for (int i = 0; i < Names.Length; i++)
                {
                    if (idx[i] < 0) continue;
                    float w = now[i];
                    if (i == Closed) w = Mathf.Max(w, blink * 100f);
                    if (i == Mouth) w = Mathf.Max(w, mouth);
                    r.SetBlendShapeWeight(idx[i], Mathf.Clamp(w, 0f, 100f));
                }
            }
        }
    }
}
