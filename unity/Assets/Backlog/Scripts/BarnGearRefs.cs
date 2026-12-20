using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The barn's new fittings, wired up by the scene builder (Backlog/Editor/RanchSceneBuilder.BarnGear.cs) so the
    /// game finds them without searching: the tack room and food room in the lean-to, the wheelbarrow and manure heap,
    /// the hose reel, the auto-care machine and each stall's feeder and muck.
    /// </summary>
    public class BarnGearRefs : MonoBehaviour
    {
        public Transform tackRoom, foodRoom;
        /// <summary>Half the size of each room on the floor, in the marker's own axes (x across, z along).</summary>
        public Vector2 tackHalf = new Vector2(2.1f, 3.2f), foodHalf = new Vector2(2.1f, 2.7f);
        public Transform barrow, barrowLoad, heap, reel;
        public GameObject machine;
        /// <summary>Indexed by stall number - 1.</summary>
        public RanchStall[] stalls;
        public GameObject[] stallUnits, stallMuck;

        public static bool Inside(Transform room, Vector2 half, Vector3 world)
        {
            if (room == null) return false;
            Vector3 p = room.InverseTransformPoint(world);
            return Mathf.Abs(p.x) < half.x && Mathf.Abs(p.z) < half.y && p.y > -1f && p.y < 3f;
        }
    }
}
