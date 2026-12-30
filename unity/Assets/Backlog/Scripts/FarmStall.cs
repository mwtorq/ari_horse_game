using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>A stall in one of the world's farm barns (B1917): where its horse stands, and the name plate on its front.
    /// Put there when the scene is built (RanchSceneBuilder.BuildBarnInside).</summary>
    public class FarmStall : MonoBehaviour
    {
        public RanchStallPlate plate;
        /// <summary>Back from the front as in your own barn (RanchStall.Stand), so the head stays behind the boards (B1877).</summary>
        public Vector3 Stand => transform.position - transform.forward * 0.43f;
    }
}
