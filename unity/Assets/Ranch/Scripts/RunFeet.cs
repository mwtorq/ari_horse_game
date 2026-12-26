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
            { -24, -39, -51, -43, -27, -13, -2, 0, -4, -4, -6, -10, -17, -27, -42, -52, -45, -37, -27, -15, -5, 2, 3, -9 },      // MH_F_Run, left
            { -17, -27, -42, -52, -45, -37, -27, -15, -5, 2, 3, -9, -24, -39, -51, -43, -27, -13, -2, 0, -4, -4, -6, -10 },      // MH_F_Run, right
            { -37, -55, -45, -28, -11, 2, 9, 9, 1, -1, -4, -8, -16, -32, -44, -51, -52, -45, -36, -26, -18, -10, -10, -22 },      // MH_F_RunFast, left
            { -16, -31, -44, -51, -52, -46, -37, -27, -18, -10, -10, -22, -38, -55, -44, -27, -10, 3, 9, 9, 1, -1, -4, -8 },      // MH_F_RunFast, right
            { -0, -1, -1, -3, -9, -18, -29, -46, -48, -44, -53, -35, -18, -4, 10, 20, 22, 13, 6, 2, 1, 1, 1, 0 },      // MH_M_RunWalk, left
            { -22, -7, 7, 20, 26, 18, 7, 0, 0, 0, 0, 0, -0, -3, -5, -8, -14, -22, -32, -42, -49, -48, -51, -36 },      // MH_M_RunWalk, right
            { -16, -26, -40, -44, -40, -37, -29, -22, -19, -20, -27, -37, -47, -51, -39, -23, -9, 1, 4, 0, 0, -2, -4, -8 },      // MH_M_Run, left
            { -48, -51, -39, -23, -9, 1, 4, 0, 0, -2, -4, -8, -15, -26, -40, -44, -40, -37, -29, -22, -19, -20, -27, -37 },      // MH_M_Run, right
            { -24, -39, -50, -54, -51, -43, -33, -24, -16, -13, -22, -35, -51, -52, -34, -16, -1, 9, 10, 3, -1, -2, -6, -12 },      // MH_M_RunFast, left
            { -52, -51, -33, -16, -1, 9, 10, 3, -1, -2, -6, -12, -23, -39, -49, -54, -51, -43, -33, -24, -16, -13, -22, -35 },      // MH_M_RunFast, right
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
