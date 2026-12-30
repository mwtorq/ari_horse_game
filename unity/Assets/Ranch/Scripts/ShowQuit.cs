using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The Quit round button of every competition: jumping, barrels, the race lap, dressage and cross-country (user, Dec 27,
    /// 2026: "need to be able to quit a competition before finishing - in case you messed up"; B1805). It asks once more
    /// before it ends the round. A round that is quit has no score, no ribbon and no pay, and is not counted as one of the
    /// day's rounds or as a championship entry. The horse goes back to the start, where Start is ready again.
    /// </summary>
    public static class ShowQuit
    {
        const float AskSeconds = 4f;
        static float askedAt = -100f;
        static bool Asked => Time.time >= askedAt && Time.time - askedAt < AskSeconds;

        /// <summary>In the left column, a row under the start and Tight turn buttons, so a tap meant for them can't quit.</summary>
        public static Rect At()
        {
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.12f);
            return Ranch.RanchHud.Side(new Rect(h * 0.5f, GameScreen.height * 0.42f + h * 1.3f, h * 2.6f, h));
        }

        /// <summary>A round has begun: no question is open.</summary>
        public static void Reset() { askedAt = -100f; }

        /// <summary>Draws the button. True when the second tap has ended the round.</summary>
        public static bool Pressed(GUIStyle style)
        {
            var keep = GUI.color;
            GUI.color = new Color(1f, 1f, 1f, 0.9f);
            bool sure = Asked, quit = false;
            if (sure ? RanchHud.Button(At(), "Yes, quit", style) : RanchHud.Button(At(), "Quit round", style))
            {
                quit = sure;
                askedAt = sure ? -100f : Time.time;
            }
            GUI.color = keep;
            return quit;
        }

        /// <summary>What the show says after it.</summary>
        public const string Line = "You quit the round. It does not count. Press Start to try again.";
    }
}
