using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The home pasture beside the barn: the fenced grass the board fence closes in, from the pasture gate round to the
    /// barn front. A horse turned out in it stays out (user, Dec 25, 2026, B1201: "if in the pasture, they should not
    /// self-enter the barn"): it neither takes itself to its stall in the evening nor walks into the barn to drink.
    /// A thirsty one waits by the gate instead, as horses do, for you to bring it in. Built by RanchSceneBuilder.
    /// </summary>
    public class RanchPasture : MonoBehaviour
    {
        public static RanchPasture Home { get; private set; }

        [Tooltip("Corners of the pasture on the ground, in order round it (world space).")]
        public Vector3[] corners = new Vector3[0];
        [Tooltip("Just inside the gate, where a thirsty horse waits.")]
        public Vector3 gateInside;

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
