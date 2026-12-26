namespace Ranch
{
    /// <summary>Written by unity/Tools/people/run_feet.py from the player's walk, jog and run clips; do not edit by hand.</summary>
    static class RunFeet
    {
        const int Steps = 24;

        /// <summary>Degrees the toes are tipped up (+) or down (-) from a level foot, at even steps through one cycle.</summary>
        static readonly sbyte[,] Tips =
        {
            { -38, -17, -5, 14, 26, 28, 22, 14, 6, 4, 2, 1, 1, -1, -2, -4, -5, -8, -17, -34, -42, -36, -36, -41 },      // MH_F_RunWalk, left
            { -1, -0, -0, -2, -4, -9, -20, -39, -46, -33, -31, -39, -42, -26, -2, 14, 28, 29, 21, 12, 4, 0, 1, 0 },      // MH_F_RunWalk, right
            { -19, -37, -49, -43, -26, -12, -2, 1, -2, -1, -3, -5, -9, -18, -31, -48, -51, -44, -34, -20, -9, -0, 4, -4 },      // MH_F_Run, left
            { -18, -28, -42, -52, -43, -36, -26, -14, -6, 0, 4, -3, -17, -30, -45, -51, -37, -20, -7, 0, -4, -6, -8, -12 },      // MH_F_Run, right
            { -32, -47, -49, -36, -21, -9, -1, 3, -0, -5, -4, -6, -12, -27, -45, -52, -56, -47, -38, -27, -18, -8, -5, -17 },      // MH_F_RunFast, left
            { -17, -30, -40, -48, -50, -47, -42, -33, -24, -18, -10, -20, -36, -58, -44, -26, -8, 8, 17, 16, 9, 2, -2, -7 },      // MH_F_RunFast, right
            { -0, -1, -1, -3, -9, -18, -29, -46, -48, -44, -53, -35, -18, -4, 10, 20, 22, 13, 6, 2, 1, 1, 1, 0 },      // MH_M_RunWalk, left
            { -22, -7, 7, 20, 26, 18, 7, 0, 0, 0, 0, 0, -0, -3, -5, -8, -14, -22, -32, -42, -49, -48, -51, -36 },      // MH_M_RunWalk, right
            { -22, -33, -40, -36, -32, -27, -18, -13, -14, -21, -30, -42, -51, -42, -28, -14, -4, 2, 1, 2, 2, -1, -5, -13 },      // MH_M_Run, left
            { -54, -43, -27, -11, 1, 6, 1, -1, -4, -6, -9, -13, -24, -38, -49, -46, -44, -37, -30, -25, -24, -28, -38, -47 },      // MH_M_Run, right
            { -24, -42, -52, -58, -51, -42, -31, -21, -11, -10, -21, -35, -49, -49, -35, -20, -8, 0, 4, -2, -2, -3, -6, -11 },      // MH_M_RunFast, left
            { -59, -46, -27, -8, 8, 17, 16, 8, 1, -2, -7, -16, -29, -40, -49, -52, -50, -44, -35, -27, -22, -15, -25, -39 },      // MH_M_RunFast, right
        };

        /// <summary>The tip of one foot at this point of the cycle, 0 to 1. Gait 0 is the walk, 1 the jog, 2 the run.</summary>
        public static float Tip(bool girl, int gait, bool left, float cycle)
        {
            int row = (girl ? 0 : 6) + gait * 2 + (left ? 0 : 1);
            float at = UnityEngine.Mathf.Repeat(cycle, 1f) * Steps;
            int i = (int)at;
            return UnityEngine.Mathf.Lerp(Tips[row, i % Steps], Tips[row, (i + 1) % Steps], at - i);
        }
    }
}
