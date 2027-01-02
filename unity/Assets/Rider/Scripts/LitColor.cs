using UnityEngine;

namespace Rider
{
    /// <summary>Colors for a mesh built in code. A material's color is turned into linear light by Unity; the colors of a mesh's
    /// points are not, and came out pale (B1984, build 3769, the first pictures in the color space phones use).</summary>
    public static class LitColor
    {
        /// <summary>This screen color as the light a shader works with. Its strength (alpha) stays as it is.</summary>
        public static Color32 Lit(this Color32 c) => ((Color)c).linear;
    }
}
