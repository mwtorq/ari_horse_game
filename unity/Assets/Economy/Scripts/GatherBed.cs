using UnityEngine;

namespace Economy
{
    /// <summary>
    /// The places in one mine yard, quarry or cave where a crystal, a vein or a stone can come up (user, Dec 28, 2026,
    /// B1890: "all should be randomly placed each time they are generated"). The build finds them (EconomyBuild.FindPlaces):
    /// open ground, or a cave's floor beside its wall, never in the way. Gathering picks one at random for each spot.
    /// </summary>
    public class GatherBed : MonoBehaviour
    {
        public Vector3[] places = new Vector3[0];
    }
}
