using System;
using System.Linq;
using Ranch;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// The ground of the Cross Country Course (B1690), shaped as the scene is built from Ranch.CrossCountryLayout, so the
    /// world data needs no rebuild: a level stand for every fence, the two ditches, the pond the course runs through,
    /// and a galloping lane, mown short with a worn line down the middle. Runs on the height and ground-cover rasters
    /// before the terrain tiles are cut from them.
    /// </summary>
    public static partial class WorldBuilder
    {
        /// <summary>The ground beside the pond (the water lies CrossCountryLayout.WaterBelow under it), and at each fence.</summary>
        public static float CoursePondLevel { get; private set; }
        public static readonly float[] CourseFenceLevel = new float[CrossCountryLayout.Fences.Length];

        const float DitchDeep = 0.75f, DitchHalfLength = 3.0f;

        static void ShapeCourse(byte[] splat)
        {
            float d = meta.tile / (meta.heightRes - 1);
            float Get(float x, float z)
            {
                float fc = (x + meta.half) / d, fr = (z + meta.half) / d;
                int c = Mathf.FloorToInt(fc), r = Mathf.FloorToInt(fr);
                return Mathf.Lerp(Mathf.Lerp(H(r, c), H(r, c + 1), fc - c), Mathf.Lerp(H(r + 1, c), H(r + 1, c + 1), fc - c), fr - r);
            }
            void Shape(Vector2 mid, float reach, Func<Vector2, float, float> to)
            {
                int c0 = Mathf.CeilToInt((mid.x - reach + meta.half) / d), c1 = Mathf.FloorToInt((mid.x + reach + meta.half) / d);
                int r0 = Mathf.CeilToInt((mid.y - reach + meta.half) / d), r1 = Mathf.FloorToInt((mid.y + reach + meta.half) / d);
                var made = new float[r1 - r0 + 1, c1 - c0 + 1];           // all read before any is written
                for (int r = r0; r <= r1; r++)
                    for (int c = c0; c <= c1; c++)
                        made[r - r0, c - c0] = to(new Vector2(c * d - meta.half, r * d - meta.half), H(r, c));
                for (int r = r0; r <= r1; r++)
                    for (int c = c0; c <= c1; c++)
                        hq[r * N + c] = (ushort)Mathf.Clamp(Mathf.RoundToInt((made[r - r0, c - c0] - meta.floor) / meta.heightScale * 65535f), 0, 65535);
            }

            // Fences stand level from side to side; the ground still rises and falls along the way you ride.
            var fences = CrossCountryLayout.Fences;
            foreach (var f in fences)
            {
                bool ditch = f.model == "XcTrakehner" || f.model == "XcDitchRails";
                float at = Get(f.at.x, f.at.y);
                Shape(f.at, 9f, (p, old) =>
                {
                    float along = ditch ? 0f : Vector2.Dot(p - f.at, f.Way);
                    Vector2 q = f.at + f.Way * along;
                    float w = 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(4.5f, 9f, (p - f.at).magnitude));
                    return Mathf.Lerp(old, ditch ? at : Get(q.x, q.y), w);
                });
            }

            // The pond: level banks, then a smooth bowl.
            Vector2 mid = CrossCountryLayout.Pond, half = CrossCountryLayout.PondHalf;
            float bank = CoursePondLevel = Mathf.Min(Get(mid.x, mid.y - half.y - 1f), Get(mid.x, mid.y + half.y + 1f));
            Shape(mid, 24f, (p, old) =>
            {
                float e = Mathf.Sqrt(Mathf.Pow((p.x - mid.x) / half.x, 2f) + Mathf.Pow((p.y - mid.y) / half.y, 2f));
                if (e >= 1f) return Mathf.Lerp(bank, old, Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(1.3f, 2.0f, e)));
                return bank - CrossCountryLayout.PondDepth * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(1f, 0.6f, e));
            });

            for (int i = 0; i < fences.Length; i++) CourseFenceLevel[i] = Get(fences[i].at.x, fences[i].at.y);

            // The ditches: one line of the ground's own grid, dug down.
            foreach (var f in fences)
            {
                if (f.model != "XcTrakehner" && f.model != "XcDitchRails") continue;
                Shape(f.at, 6f, (p, old) => Mathf.Abs(p.y - f.at.y) < d * 0.5f && Mathf.Abs(p.x - f.at.x) < DitchHalfLength ? old - DitchDeep : old);
            }

            // Ground cover along the track.
            int S = meta.tiles * meta.splatRes, L = meta.layers.Length;
            int path = Array.IndexOf(meta.layers, "path"), grass = Array.IndexOf(meta.layers, "grass");
            float cell = 2f * meta.half / S;
            void Blend(int r, int c, int layer, float w)
            {
                int g = (r * S + c) * L;
                for (int k = 0; k < L; k++) splat[g + k] = (byte)Mathf.RoundToInt(splat[g + k] * (1f - w) + (k == layer ? 255f * w : 0f));
            }
            var track = CrossCountryLayout.Track;
            float x0 = track.Min(p => p.x) - 14f, x1 = track.Max(p => p.x) + 14f, z0 = track.Min(p => p.y) - 14f, z1 = track.Max(p => p.y) + 14f;
            for (int r = Mathf.FloorToInt((z0 + meta.half) / cell); r <= (z1 + meta.half) / cell; r++)
                for (int c = Mathf.FloorToInt((x0 + meta.half) / cell); c <= (x1 + meta.half) / cell; c++)
                {
                    var p = new Vector2((c + 0.5f) * cell - meta.half, (r + 0.5f) * cell - meta.half);
                    float off = Mathf.Sqrt(track.Min(q => (q - p).sqrMagnitude));
                    if (off < 12f) Blend(r, c, grass, 0.92f * (1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(6f, 10f, off))));
                    float fence = Mathf.Sqrt(fences.Min(f => Mathf.Min((f.at - f.Way * 3f - p).sqrMagnitude, (f.at + f.Way * 3.5f - p).sqrMagnitude)));
                    float patchy = 0.7f + 0.3f * Mathf.PerlinNoise(p.x * 0.11f, p.y * 0.11f);
                    float worn = Mathf.Max(0.62f * (1f - Mathf.InverseLerp(1.2f, 3.6f, off)), 0.8f * (1f - Mathf.InverseLerp(1.5f, 4.5f, fence))) * patchy;
                    float e = Mathf.Sqrt(Mathf.Pow((p.x - mid.x) / half.x, 2f) + Mathf.Pow((p.y - mid.y) / half.y, 2f));
                    worn = Mathf.Max(worn, 0.95f * (1f - Mathf.InverseLerp(1.0f, 1.35f, e)));       // a firm sandy bed and shore
                    if (worn > 0f) Blend(r, c, path, worn);
                }
            Debug.Log($"[World] Cross Country Course: {fences.Length} fences on {CrossCountryLayout.TrackLength:F0} m of track, pond bank at {bank:F2} m");
        }
    }
}
