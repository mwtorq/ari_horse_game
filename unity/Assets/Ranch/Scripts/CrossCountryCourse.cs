using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The fences, flags and number boards of the Cross Country Course as they stand in the scene (B1690). A round uses
    /// CrossCountryLayout.PerRound of the fences: those wear the red and white flags and the numbers, in riding order,
    /// and the others stand bare. The course switches off by distance with the other far places, so look it up with
    /// <see cref="Find"/>.
    /// </summary>
    public class CrossCountryCourse : MonoBehaviour
    {
        public RanchJump[] fences = new RanchJump[0];
        public Transform[] flags = new Transform[0], numbers = new Transform[0];

        /// <summary>The fences left out before any round is ridden.</summary>
        public static readonly int[] Usual = { 5, 11 };
        readonly int[] order = new int[CrossCountryLayout.PerRound];
        int lastA = -1, lastB = -1;

        static CrossCountryCourse found;
        public static CrossCountryCourse Find()
        {
            if (found == null) found = FindFirstObjectByType<CrossCountryCourse>(FindObjectsInactive.Include);
            return found;
        }

        void Awake() { Lay(Usual); }

        /// <summary>A new round's course: two other fences left out than last time.</summary>
        public void LayNew()
        {
            int a, b;
            do
            {
                a = Random.Range(1, CrossCountryLayout.Last);
                b = Random.Range(1, CrossCountryLayout.Last);
            }
            while (a >= b - 1 || Kept(a) || Kept(b) || (a == lastA && b == lastB));      // never two side by side: the gap would be long
            lastA = a; lastB = b;
            Lay(new[] { a, b });
        }

        static bool Kept(int i) => i == CrossCountryLayout.Water || i == CrossCountryLayout.Water + 1;

        /// <summary>Flags and numbers on every fence but the ones left out.</summary>
        public void Lay(int[] leftOut)
        {
            int n = 0;
            for (int i = 0; i < fences.Length; i++)
            {
                bool used = System.Array.IndexOf(leftOut, i) < 0 && n < order.Length;
                if (i < flags.Length && flags[i] != null) flags[i].gameObject.SetActive(used);
                if (!used) continue;
                var f = CrossCountryLayout.Fences[i];
                order[n] = i;
                if (n < numbers.Length && numbers[n] != null && fences[i] != null)
                {
                    // on the rider's right, a stride before the fence, outside the red flag
                    Vector3 way = new Vector3(f.Way.x, 0f, f.Way.y), right = new Vector3(way.z, 0f, -way.x);
                    numbers[n].SetPositionAndRotation(fences[i].transform.position + right * 2.95f - way * 0.35f, Quaternion.Euler(0f, f.heading + 180f, 0f));
                }
                n++;
            }
        }

        /// <summary>Which fence is number n (from 0) of this round, as an index into the layout.</summary>
        public int Nth(int n) => order[Mathf.Clamp(n, 0, order.Length - 1)];

        /// <summary>The number (from 0) a fence has in this round, or -1 when it is not on it.</summary>
        public int NumberOf(RanchJump jump)
        {
            if (jump == null) return -1;
            int i = System.Array.IndexOf(fences, jump);
            return i < 0 ? -1 : System.Array.IndexOf(order, i);
        }
    }
}
