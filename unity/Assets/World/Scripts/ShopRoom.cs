using UnityEngine;

namespace World
{
    /// <summary>The size of the room behind a "ShopDoor" marker, in meters (B1736), from shop_rooms.json: how wide the shop is
    /// and how deep from its front wall. Economy.ClosedDoors locks this whole room, so the big city stores are shut to their
    /// corners and nobody still inside at closing time is caught at an edge.</summary>
    public class ShopRoom : MonoBehaviour
    {
        public float width = 7.4f, depth = 11.5f;

        /// <summary>How far from the shop someone counts as being at it, for its Shop button and for selling. A shop with walls
        /// answers only at its door (below); this reach is for a door marker with no room of its own.</summary>
        public const float AtDoor = 8.5f;

        /// <summary>The step in front of the door: this far to each side of its middle, and out from the front wall to just past
        /// the marker. Shop used to show from 8.5 m off, out in the street (user, Dec 28, 2026, B1833).</summary>
        const float StepSide = 1.8f, StepOut = 0.4f;

        /// <summary>How far this spot is from the shop, squared: 0 anywhere inside its walls, the way to the door marker on the step
        /// at the door, and out of reach anywhere else. Going by the marker alone lost every shop's button at its own counter,
        /// 9 to 20 m in (B1830).</summary>
        public static float Away(Transform door, ShopRoom room, Vector3 p)
        {
            Vector3 d = p - door.position;
            if (room == null) return d.sqrMagnitude;
            if (Mathf.Abs(d.y) >= 4f) return float.MaxValue;
            float into = -Vector3.Dot(d, door.forward), across = Mathf.Abs(Vector3.Dot(d, door.right));
            if (into > 1.5f && into < 1.5f + room.depth && across < room.width * 0.5f) return 0f;     // the front wall is 1.5 m in from the marker
            return into > -StepOut && into <= 1.5f && across < StepSide ? d.sqrMagnitude : float.MaxValue;
        }

        /// <summary>The CLOSED sign over the OPEN one (B1749), with the shut door under it: on while the shop is closed.</summary>
        public GameObject shut;

        /// <summary>The shut door itself, solid (B1770): it steps aside only for someone still inside, and the sign never does.</summary>
        public GameObject door;

        /// <summary>The doors of opening hours, two leaves that swing (B1910): there whenever the shut one is not.</summary>
        public GameObject swing;
    }
}
