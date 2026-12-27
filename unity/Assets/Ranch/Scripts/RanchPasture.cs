using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The home pasture beside the barn: the fenced grass the board fence closes in, from the pasture gate round to the
    /// barn front. A horse turned out in it stays out (user, Dec 25, 2026, B1211: "if in the pasture, they should not
    /// self-enter the barn", and again on Dec 27 for every horse let out): it neither takes itself to its stall in the evening nor walks into the barn to drink.
    /// A thirsty one drinks at the pasture's own trough (B1331), or without one waits by the gate for you to bring it in.
    /// Built by RanchSceneBuilder.
    /// </summary>
    public class RanchPasture : MonoBehaviour
    {
        public static RanchPasture Home { get; private set; }

        [Tooltip("Corners of the pasture on the ground, in order round it (world space).")]
        public Vector3[] corners = new Vector3[0];
        [Tooltip("Just inside the gate, where a thirsty horse waits when there is no pasture trough.")]
        public Vector3 gateInside;
        [Tooltip("The pasture's own water trough, kept full by a float valve (B1331).")]
        public Transform water;

        void Awake() { Home = this; }
        void OnDestroy() { if (Home == this) Home = null; }

        /// <summary>True when this ground point is inside the pasture fence.</summary>
        public bool Contains(Vector3 p)
        {
            bool inside = false;
            for (int i = 0, j = corners.Length - 1; i < corners.Length; j = i++)
            {
                Vector3 a = corners[i], b = corners[j];
                if ((a.z > p.z) != (b.z > p.z) && p.x < (b.x - a.x) * (p.z - a.z) / (b.z - a.z) + a.x) inside = !inside;
            }
            return inside;
        }

        /// <summary>True when a loose horse's turnout (the middle of the ground it grazes) is in the home pasture.</summary>
        public static bool TurnedOut(Vector3 home) => Home != null && Home.Contains(home);
    }
}
