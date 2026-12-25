using UnityEngine;

/// <summary>
/// The screen as the game's layout code sees it (B706): width, height, safe area and dots per inch. On a device
/// these are Unity's own Screen values, unchanged. The CI stills set a stand-in screen (an iPhone, an iPad, an
/// Android phone), which is the only way to lay the HUD out at a device's size in a batch-mode editor, where
/// Unity's Screen.width and height stay 640 x 480 whatever is asked of them.
/// Rule: game code reads GameScreen, never Screen.width / height / safeArea / dpi (the UI style check enforces it).
/// It sits in no namespace so every file can use it without a using line.
/// </summary>
public static class GameScreen
{
    // Android: the system's Back, Home and Recents bar stays on screen, and the game lays out above it through
    // safeArea (B1449, user Dec 25 2026: "Android bottom 3 buttons ... not accessible from app without dropping down
    // from top"). iOS has no such bar: its home indicator and notch stay as they are.
    [UnityEngine.RuntimeInitializeOnLoadMethod(UnityEngine.RuntimeInitializeLoadType.BeforeSceneLoad)]
    static void KeepSystemBar()
    {
#if UNITY_ANDROID && !UNITY_EDITOR
        UnityEngine.Screen.fullScreen = false;
#endif
    }

    static bool simulated;
    static int simW, simH;
    static float simDpi;
    static Rect simSafe;

    public static int width => simulated ? simW : Screen.width;
    public static int height => simulated ? simH : Screen.height;
    public static float dpi => simulated ? simDpi : Screen.dpi;
    /// <summary>The area clear of notches and the home bar, in pixels from the bottom left, like Screen.safeArea.</summary>
    public static Rect safeArea => simulated ? simSafe : Screen.safeArea;

    /// <summary>True while a stand-in screen is set (editor stills only).</summary>
    public static bool Simulated => simulated;

#if UNITY_EDITOR
    /// <summary>Editor stills: report this screen until <see cref="StopSimulating"/>.</summary>
    public static void Simulate(int w, int h, float dotsPerInch, Rect safe)
    {
        simulated = true;
        simW = w; simH = h; simDpi = dotsPerInch; simSafe = safe;
    }

    public static void StopSimulating() { simulated = false; }
#endif
}
