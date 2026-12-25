using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// The home pasture's outline for Ranch.RanchPasture (B1201): the board fence from the gate round to the barn
    /// front, in layout coordinates (x right, y back) taken from layout.json's fences, closed across the barn front.
    /// </summary>
    public static partial class RanchSceneBuilder
    {
        static readonly Vector2[] PastureCorners =
        {
            new Vector2(16.6f, -7f), new Vector2(4.75f, 2.98f), new Vector2(2f, 5.3f), new Vector2(-0.6f, 7.5f),
            new Vector2(1.2f, 13.5f), new Vector2(4.2f, 20.5f), new Vector2(7f, 27.5f), new Vector2(8.5f, 33f),
            new Vector2(36f, 31f), new Vector2(38f, 20f), new Vector2(30f, 4f),
        };
        static readonly Vector2 PastureGate = new Vector2(3.4f, 4.1f);

        static void BuildPasture(Transform world)
        {
            var go = new GameObject("HomePasture");
            go.transform.SetParent(world, false);
            var pasture = go.AddComponent<RanchPasture>();
            var corners = new Vector3[PastureCorners.Length];
            Vector2 mid = Vector2.zero;
            for (int i = 0; i < corners.Length; i++)
            {
                corners[i] = B2U(PastureCorners[i].x, PastureCorners[i].y, 0f);
                mid += PastureCorners[i] / corners.Length;
            }
            pasture.corners = corners;
            Vector2 inside = PastureGate + (mid - PastureGate).normalized * 3f;
            var gate = B2U(inside.x, inside.y, 0f);
            gate.y = GroundY(gate);
            pasture.gateInside = gate;
            go.transform.position = B2U(mid.x, mid.y, 0f);
            Debug.Log($"[Ranch] home pasture: {corners.Length} corners, gate inside at {gate}");
        }
    }
}
