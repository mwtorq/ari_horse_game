using System.Collections.Generic;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// What a shop shows after hours (B1749; user, Dec 26, 2026: "Also city horse market shop sign says "open" when it is
    /// closed", "Make sure this sign changes for any business when open or closed"): shut double doors in its doorway and a
    /// CLOSED card over the OPEN one beside it. Every shop model has the same doorway and card (DOOR_W, DOOR_H and FLOOR in
    /// Tools/world/build_town_art.py, the "open" panel in shop_goods.py), so all of them share one mesh. Economy.ClosedDoors turns
    /// it on and off with the shop's hours. It is solid, as thick as the wall (B1770; user, Dec 27, 2026: "Able to try to sneak
    /// around a closed door"): nobody sinks into it, and the camera stays out with them.
    /// </summary>
    public static partial class WorldTown
    {
        static Mesh shutMesh, cardMesh;

        /// <summary>Adds the after-hours door and card for a "ShopDoor" marker under "under", switched off. The marker stands 1.5 m out from the
        /// front wall and faces the street (+z).</summary>
        static GameObject ShutDoor(Transform marker, Transform under, out GameObject leaves)
        {
            const float wide = 1.5f, high = 2.45f, floor = 0.18f, z = -1.62f;      // 12 cm back from the front of the wall
            if (shutMesh == null)
            {
                var wood = new List<CombineInstance>();
                var frame = new List<CombineInstance>();
                var iron = new List<CombineInstance>();
                var cubeGo = GameObject.CreatePrimitive(PrimitiveType.Cube);
                var quadGo = GameObject.CreatePrimitive(PrimitiveType.Quad);
                Mesh cube = cubeGo.GetComponent<MeshFilter>().sharedMesh, quad = quadGo.GetComponent<MeshFilter>().sharedMesh;
                Object.DestroyImmediate(cubeGo);
                Object.DestroyImmediate(quadGo);
                void Add(List<CombineInstance> to, float x, float y, float dz, float w, float h, float d) =>
                    to.Add(new CombineInstance { mesh = cube, transform = Matrix4x4.TRS(new Vector3(x, floor + y, z + dz), Quaternion.identity, new Vector3(w, h, d)) });
                foreach (int e in new[] { -1, 1 })
                {
                    float mid = e * wide * 0.25f;
                    Add(wood, mid, high * 0.5f, 0f, wide * 0.5f - 0.006f, high, 0.05f);
                    foreach (float x in new[] { mid - wide * 0.25f + 0.06f, mid + wide * 0.25f - 0.06f }) Add(frame, x, high * 0.5f, 0f, 0.1f, high - 0.01f, 0.08f);
                    foreach (float y in new[] { 0.12f, 1.0f, high - 0.09f }) Add(frame, mid, y, 0f, wide * 0.5f - 0.2f, 0.16f, 0.078f);
                    Add(iron, e * 0.06f, 1.08f, 0.05f, 0.035f, 0.2f, 0.03f);
                    Add(frame, e * (wide * 0.5f + 0.005f), high * 0.5f, -0.03f, 0.05f, high, 0.04f);     // stops: no slit at the jambs
                }
                Add(frame, 0f, high * 0.5f, -0.035f, 0.08f, high, 0.03f);                                // nor between the leaves
                Add(frame, 0f, high - 0.01f, -0.03f, wide, 0.06f, 0.04f);                                // nor over them
                Mesh Join(List<CombineInstance> parts) { var m = new Mesh(); m.CombineMeshes(parts.ToArray(), true, true); return m; }
                // the card: over the OPEN one, whose face is 4.7 cm out from the wall, 1.18 m to one side and 1.73 m up
                var card = new List<CombineInstance> { new CombineInstance { mesh = quad,
                    transform = Matrix4x4.TRS(new Vector3(-1.18f, 1.73f, -1.44f), Quaternion.Euler(0f, 180f, 0f), new Vector3(0.38f, 0.26f, 1f)) } };
                var sub = new List<CombineInstance>();
                cardMesh = Join(card);
                cardMesh.name = "Shop Closed Card";
                foreach (var part in new[] { wood, frame, iron }) sub.Add(new CombineInstance { mesh = Join(part), transform = Matrix4x4.identity });
                shutMesh = new Mesh { name = "Shop Shut" };
                shutMesh.CombineMeshes(sub.ToArray(), false, true);
                shutMesh.RecalculateBounds();
                foreach (var s in sub) Object.DestroyImmediate(s.mesh);
            }
            var go = new GameObject("Shut " + marker.name.Substring(9));
            go.transform.SetParent(under, false);
            go.transform.SetPositionAndRotation(marker.position, marker.rotation);
            go.AddComponent<MeshFilter>().sharedMesh = cardMesh;
            go.AddComponent<MeshRenderer>().sharedMaterial = Mat("t_closed");
            leaves = new GameObject("Leaves");
            leaves.transform.SetParent(go.transform, false);
            leaves.AddComponent<MeshFilter>().sharedMesh = shutMesh;
            leaves.AddComponent<MeshRenderer>().sharedMaterials = new[] { Mat("t_wood"), Mat("t_wood_old"), Mat("t_iron") };
            // the whole doorway and its frame, from the front of the frame to the back of the wall, so nobody slips in beside a leaf
            var solid = leaves.AddComponent<BoxCollider>();
            solid.center = new Vector3(0f, 1.375f, -1.58f);
            solid.size = new Vector3(1.8f, 2.75f, 0.46f);
            go.SetActive(false);
            return go;
        }
    }
}
