using UnityEngine;

namespace World
{
    /// <summary>
    /// The far world as seen from the top of the Observation Tower (B1520): a light copy of all the land, its woods
    /// and its buildings. Made by the scene build (WorldBuilder.BuildVista) into Resources/WorldVista, so it takes no
    /// memory until someone stands on the deck; WorldLookout loads it there and lets it go after.
    /// </summary>
    public class WorldVistaData : ScriptableObject
    {
        /// <summary>The land, one mesh per world tile, with the tile's name ("World Tile 07,03"; "" is the home ranch).</summary>
        public Mesh[] ground = new Mesh[0];
        public string[] groundTile = new string[0];
        /// <summary>The woods, one mesh per tile that has any.</summary>
        public Mesh[] trees = new Mesh[0];
        public string[] treeTile = new string[0];
        /// <summary>Land and woods past the edge of the map, so the view does not stop there.</summary>
        public Mesh[] beyond = new Mesh[0];
        public Mesh[] beyondTrees = new Mesh[0];
        /// <summary>Simple shapes of the buildings.</summary>
        public Mesh[] buildings = new Mesh[0];
        /// <summary>How much of each ground layer lies where: a = grass, meadow, path, field; b = forest, sand and
        /// beach, rock, snow. What is left over is red rock.</summary>
        public Texture2D layersA, layersB;
        /// <summary>The ten ground layers by name with their plain color, for the ones no land near the tower uses.</summary>
        public string[] layerNames = new string[0];
        public Color[] layerColors = new Color[0];
        public float half = 4500f;
    }
}
