using UnityEngine;

namespace World
{
    /// <summary>The size of the room behind a "ShopDoor" marker, in meters (B1736), from shop_rooms.json: how wide the shop is
    /// and how deep from its front wall. Economy.ClosedDoors locks this whole room, so the big city stores are shut to their
    /// corners and nobody still inside at closing time is caught at an edge.</summary>
    public class ShopRoom : MonoBehaviour
    {
        public float width = 7.4f, depth = 11.5f;

        /// <summary>The CLOSED sign over the OPEN one (B1749), with the shut door under it: on while the shop is closed.</summary>
        public GameObject shut;

        /// <summary>The shut door itself, solid (B1770): it steps aside only for someone still inside, and the sign never does.</summary>
        public GameObject door;
    }
}
