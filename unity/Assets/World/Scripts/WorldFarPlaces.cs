using UnityEngine;

namespace World
{
    /// <summary>
    /// Simple shapes of the world's buildings, drawn for the ones far from the player in place of the real thing with all
    /// its rooms (B1728). They are the shapes the Observation Tower already shows (WorldVistaData), each one mesh with
    /// painted corners and one material. Made by the scene build (WorldBuilder.BuildVista) into
    /// Resources/WorldVista/FarPlaces; Ranch.RanchMemory puts them up.
    /// </summary>
    public class WorldFarPlaces : ScriptableObject
    {
        public const string Asset = "WorldVista/FarPlaces", Paint = "Vista/VistaSolid";

        /// <summary>One mesh per model, then which model stands at each spot.</summary>
        public Mesh[] models = new Mesh[0];
        public int[] placed = new int[0];
        public Vector3[] at = new Vector3[0];

        /// <summary>A spot as a key: places are matched by where they stand.</summary>
        public static Vector3Int Key(Vector3 p) => Vector3Int.RoundToInt(p * 20f);
    }
}
