using UnityEngine;

namespace World
{
    /// <summary>
    /// The far world as seen from the top of the Observation Tower (B1520, in fine detail since B1731): a copy of all the
    /// land, its woods and its buildings. Made by the scene build (WorldBuilder.BuildVista) into Resources/WorldVista, so
    /// it takes no memory until someone stands on the deck; WorldLookout loads it there and lets it go after.
    /// </summary>
    public class WorldVistaData : ScriptableObject
    {
        /// <summary>The land, one mesh per world tile, with the tile's name ("World Tile 07,03"; "" is the home ranch).</summary>
        public Mesh[] ground = new Mesh[0];
        public string[] groundTile = new string[0];
        /// <summary>Every tree, one mesh or more per tile that has any, each placed at its spot; and each tree kind's far
        /// card: half its width, its bottom, its crown's radius and its top.</summary>
        public Mesh[] trees = new Mesh[0];
        public string[] treeTile = new string[0];
        public Vector3[] treeAt = new Vector3[0];
        public Vector4[] cards = new Vector4[0];
        /// <summary>Land and woods past the edge of the map, so the view does not stop there.</summary>
        public Mesh[] beyond = new Mesh[0];
        public Mesh[] beyondTrees = new Mesh[0];
        public Vector3[] beyondTreeAt = new Vector3[0];
        /// <summary>Streets, fences and vineyard rows.</summary>
        public Mesh[] buildings = new Mesh[0];
        /// <summary>The buildings' real shapes, one mesh per model, and where each copy stands.</summary>
        public Mesh[] copies = new Mesh[0];
        public int[] placedModel = new int[0];
        public Vector3[] placedAt = new Vector3[0];
        public Quaternion[] placedTurn = new Quaternion[0];
        public Vector3[] placedSize = new Vector3[0];
        /// <summary>The ten ground layers by name with their plain color, for the ones no land near the tower uses.</summary>
        public string[] layerNames = new string[0];
        public Color[] layerColors = new Color[0];
        public float half = 4500f;
    }
}
