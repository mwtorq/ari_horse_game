using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A piece of world land whose data (heights, ground maps, trees) lives in Resources and is loaded only while
    /// the player is near (B540). Set up by the build (Ranch.EditorTools.RanchTileStream); RanchMemory loads and
    /// lets go of it.
    /// </summary>
    public class RanchTileData : MonoBehaviour
    {
        /// <summary>Resources path of its TerrainData, such as "WorldTiles/T06_06".</summary>
        public string resource;
        /// <summary>The land's size, so its distance is known while it is not loaded.</summary>
        public Vector3 size = new Vector3(600f, 700f, 600f);

        [System.NonSerialized] public TerrainData data;
        [System.NonSerialized] public bool missing;
        public bool Loaded => data != null;
    }
}
