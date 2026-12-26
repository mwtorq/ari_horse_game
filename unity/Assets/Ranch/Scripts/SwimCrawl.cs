using UnityEngine;

namespace Ranch
{
    /// <summary>A front crawl from a recording of a real swimmer (B1667). Written by unity/Tools/people/swim_stroke.py; do not edit by hand.</summary>
    static class SwimCrawl
    {
        const int Steps = 24;

        /// <summary>One stroke of the left arm at even steps, from the hand going in ahead. Upper arm and forearm as directions (out to the
        /// side, toward the head, to the chest side, in hundredths), then how far the right shoulder is up, degrees.</summary>
        static readonly sbyte[,] Stroke =
        {
            { 87, 48, 14, -59, 61, 53, -26 },
            { 69, 64, 35, -48, 68, 55, -17 },
            { 52, 69, 50, -30, 75, 59, -6 },
            { 45, 69, 56, -16, 77, 62, 5 },
            { 47, 68, 57, -7, 75, 66, 15 },
            { 52, 65, 55, 3, 72, 69, 23 },
            { 60, 62, 50, 14, 68, 71, 29 },
            { 69, 56, 45, 28, 63, 72, 36 },
            { 78, 48, 40, 41, 56, 72, 40 },
            { 85, 36, 37, 49, 45, 75, 42 },
            { 91, 21, 37, 49, 28, 83, 40 },
            { 92, 4, 39, 36, 6, 93, 34 },
            { 91, -10, 41, 12, -15, 98, 26 },
            { 90, -22, 39, -14, -30, 94, 17 },
            { 89, -31, 34, -37, -34, 86, 6 },
            { 90, -37, 21, -49, -28, 83, -5 },
            { 91, -42, -0, -48, -17, 86, -15 },
            { 86, -44, -24, -38, -8, 92, -23 },
            { 82, -42, -40, -27, 5, 96, -29 },
            { 82, -38, -43, -23, 23, 95, -36 },
            { 87, -34, -37, -30, 42, 85, -40 },
            { 94, -23, -27, -44, 56, 71, -42 },
            { 99, -3, -17, -57, 58, 59, -40 },
            { 97, 24, -5, -63, 57, 53, -34 },
        };

        static float At(float phase, int k)
        {
            float t = Mathf.Repeat(phase, 1f) * Steps;
            int i = (int)t % Steps;
            return Mathf.Lerp(Stroke[i, k], Stroke[(i + 1) % Steps, k], t - Mathf.Floor(t));
        }

        /// <summary>The upper arm (bone 0) or forearm (bone 1) at this point of its own stroke, 0 to 1.</summary>
        public static Vector3 Arm(int bone, float phase, Vector3 outward, Vector3 up, Vector3 front)
            => (outward * At(phase, bone * 3) + up * At(phase, bone * 3 + 1) + front * At(phase, bone * 3 + 2)).normalized;

        /// <summary>How far the body is rolled, the right shoulder up, degrees; the phase is the left arm's.</summary>
        public static float Roll(float phase) => At(phase, 6);
    }
}
