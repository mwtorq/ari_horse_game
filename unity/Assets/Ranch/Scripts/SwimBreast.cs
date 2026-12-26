using UnityEngine;

namespace Ranch
{
    /// <summary>A breaststroke from a recording of a real swimmer (B1667). Written by unity/Tools/people/swim_stroke.py; do not edit by hand.</summary>
    static class SwimBreast
    {
        const int Steps = 24;
        public const int UpperArm = 0, Forearm = 1, Thigh = 2, Shin = 3, Foot = 4;

        /// <summary>One stroke at even steps, from the arms reaching furthest ahead. Upper arm, forearm, thigh, shin and foot as
        /// directions (out to the side, toward the head, to the chest side, in hundredths); both sides move alike.</summary>
        static readonly sbyte[,] Stroke =
        {
            { 14, 75, 64, -11, 88, 46, 50, -85, 15, 54, -68, -49, 65, -43, 63 },
            { 19, 74, 65, -0, 86, 50, 42, -90, 13, 53, -79, -32, 45, -38, 81 },
            { 28, 68, 68, 11, 82, 56, 32, -93, 18, 46, -85, -27, 35, -35, 87 },
            { 39, 60, 70, 18, 77, 62, 21, -95, 24, 38, -89, -25, 30, -37, 88 },
            { 53, 47, 71, 16, 71, 68, 12, -95, 30, 30, -93, -22, 24, -45, 86 },
            { 66, 30, 69, 4, 65, 76, 4, -92, 38, 21, -96, -19, 14, -52, 84 },
            { 76, 11, 64, -13, 54, 83, -3, -89, 46, 14, -98, -16, 3, -54, 84 },
            { 80, -3, 60, -34, 41, 85, -8, -86, 51, 10, -99, -14, -4, -56, 83 },
            { 81, -11, 58, -55, 26, 79, -9, -84, 54, 8, -99, -15, -7, -59, 80 },
            { 80, -15, 58, -72, 14, 68, -10, -82, 57, 6, -98, -18, -10, -63, 77 },
            { 78, -16, 61, -84, 5, 54, -11, -78, 61, 4, -98, -21, -12, -66, 74 },
            { 75, -17, 63, -92, -1, 39, -11, -74, 66, 2, -97, -26, -10, -70, 70 },
            { 73, -18, 66, -96, -4, 28, -10, -69, 72, 0, -94, -33, -11, -75, 65 },
            { 70, -17, 70, -98, -4, 19, -8, -63, 77, -2, -91, -41, -12, -80, 58 },
            { 66, -16, 74, -99, -1, 12, -5, -57, 82, -5, -87, -49, -14, -84, 53 },
            { 61, -14, 78, -100, 5, 8, -2, -53, 85, -9, -81, -58, -16, -87, 46 },
            { 57, -10, 82, -99, 13, 5, 3, -49, 87, -11, -73, -67, -20, -89, 40 },
            { 52, -1, 85, -97, 24, 3, 10, -48, 87, -14, -62, -77, -24, -91, 33 },
            { 47, 10, 87, -93, 37, 3, 22, -48, 85, -19, -48, -86, -28, -94, 21 },
            { 42, 25, 87, -86, 51, 4, 43, -45, 78, -26, -31, -91, -24, -97, 8 },
            { 37, 42, 83, -77, 63, 7, 58, -41, 71, -24, -25, -94, 6, -100, 1 },
            { 31, 57, 76, -65, 74, 16, 58, -50, 65, -5, -23, -97, 43, -90, -5 },
            { 23, 68, 70, -47, 83, 30, 56, -65, 52, 17, -32, -93, 67, -74, 5 },
            { 13, 74, 66, -24, 87, 42, 53, -79, 30, 44, -56, -71, 75, -55, 37 },
        };

        static float At(float phase, int k)
        {
            float t = Mathf.Repeat(phase, 1f) * Steps;
            int i = (int)t % Steps;
            return Mathf.Lerp(Stroke[i, k], Stroke[(i + 1) % Steps, k], t - Mathf.Floor(t));
        }

        public static Vector3 Limb(int bone, float phase, Vector3 outward, Vector3 up, Vector3 front)
            => (outward * At(phase, bone * 3) + up * At(phase, bone * 3 + 1) + front * At(phase, bone * 3 + 2)).normalized;
    }
}
