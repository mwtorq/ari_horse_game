using UnityEngine;

namespace World
{
    /// <summary>
    /// The ground of the far world seen from the Observation Tower (B1731), in the game's own detail: what lies where,
    /// and how the land folds. Kept apart from WorldVistaData so that a 3 GB device can load the half-size set.
    /// </summary>
    public class WorldVistaPaint : ScriptableObject
    {
        /// <summary>How much of each ground layer lies where: a = grass, meadow, path, field; b = forest, sand and
        /// beach, rock, snow. What is left over is red rock.</summary>
        public Texture2D layersA, layersB;
        /// <summary>r, g = the slope east and north (signed square root), b = tree crowns overhead, a = open sky.</summary>
        public Texture2D relief;
        /// <summary>The ten ground textures, for the ones no land near the tower uses.</summary>
        public Texture2D[] art = new Texture2D[0];
    }
}
