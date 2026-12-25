using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// The home pasture's outline for Ranch.RanchPasture (B1211): the board fence from the gate round to the barn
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

        /// <summary>A water trough on a float valve inside the pasture fence, along its first run (B1331): turned-out
        /// horses drink in the pasture as on a real ranch, instead of waiting at the gate. Always full, so nothing
        /// else (the pump, the hose, the stablehands) has to look after it.</summary>
        static Transform BuildPastureTrough(Transform world, Vector2 mid)
        {
            Vector2 a = PastureCorners[0], b = PastureCorners[1];
            Vector2 along = (b - a).normalized, at = Vector2.Lerp(a, b, 0.55f);
            Vector2 inward = new Vector2(-along.y, along.x);
            if (Vector2.Dot(inward, mid - at) < 0f) inward = -inward;
            at += inward * 1.4f;
            var holder = Spawn("WaterTrough", at.x, at.y, 0f, 1f, world);
            holder.name = "PastureTrough";
            Vector3 dir = B2U(b.x, b.y, 0f) - B2U(a.x, a.y, 0f);
            dir.y = 0f;
            holder.rotation = Quaternion.LookRotation(Vector3.Cross(dir.normalized, Vector3.up));
            var box = holder.gameObject.AddComponent<BoxCollider>();
            box.center = new Vector3(0f, 0.31f, 0f);
            box.size = new Vector3(1.9f, 0.62f, 0.78f);
            var water = (GameObject)UnityEditor.PrefabUtility.InstantiatePrefab(Prefab("TroughWater"), holder);
            water.transform.localPosition = new Vector3(0f, 0.5f, 0f);
            return holder;
        }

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
            pasture.water = BuildPastureTrough(world, mid);
            Debug.Log($"[Ranch] home pasture: {corners.Length} corners, gate inside at {gate}, water trough {(pasture.water != null ? pasture.water.position.ToString() : "none")}");
        }
    }
}
