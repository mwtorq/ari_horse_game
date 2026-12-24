using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The meshes of one far place (a shop, a landmark, a cave, a farm), kept in Resources instead of the scene so
    /// they take no memory until the player comes near (B801). Made by the build (Ranch.EditorTools.RanchMemoryBuild).
    /// </summary>
    public class RanchPlaceMeshes : ScriptableObject
    {
        public Mesh[] meshes;
    }
}
