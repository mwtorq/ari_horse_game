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
        static Mesh shutMesh, cardMesh, cityCardMesh;

        /// <summary>Adds the after-hours door and card for a "ShopDoor" marker under "under", switched off. The marker stands 1.5 m out from the
        /// front wall and faces the street (+z).</summary>
        static GameObject ShutDoor(Transform marker, Transform under, out GameObject leaves, bool city = false)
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
                // a city store's OPEN card is smaller and lies flat on the brick pier between the door post and the plate glass
                // (B1959, shop_goods.py: 26.4 by 18.4 cm with its frame, 1.045 m to one side, face 1.4 cm out from the wall), so
                // its CLOSED card is that size and in that place: the town card left a strip of OPEN showing beside it and hung
                // over the glass (B1963). A hair bigger than the OPEN card and 4 mm in front of it, so none of it shows.
                cityCardMesh = Join(new List<CombineInstance> { new CombineInstance { mesh = quad,
                    transform = Matrix4x4.TRS(new Vector3(-1.045f, 1.73f, -1.518f), Quaternion.Euler(0f, 180f, 0f), new Vector3(0.27f, 0.19f, 1f)) } });
                cityCardMesh.name = "City Store Closed Card";
                foreach (var part in new[] { wood, frame, iron }) sub.Add(new CombineInstance { mesh = Join(part), transform = Matrix4x4.identity });
                shutMesh = new Mesh { name = "Shop Shut" };
                shutMesh.CombineMeshes(sub.ToArray(), false, true);
                shutMesh.RecalculateBounds();
                foreach (var s in sub) Object.DestroyImmediate(s.mesh);
            }
            var go = new GameObject("Shut " + marker.name.Substring(9));
            go.transform.SetParent(under, false);
            go.transform.SetPositionAndRotation(marker.position, marker.rotation);
            go.AddComponent<MeshFilter>().sharedMesh = city ? cityCardMesh : cardMesh;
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

        static readonly Mesh[] swingMesh = new Mesh[2];

        /// <summary>The doors of opening hours (B1910; user, Dec 29, 2026: "Shop doors", walking through the one that stood open
        /// in Mark's): two leaves like the shut ones, hung on the jambs. They swing away from whoever comes, are solid all the way,
        /// and wait for anyone in their way (Ranch.RanchGate). Switched on by Economy.ClosedDoors near the player.</summary>
        static GameObject SwingDoor(Transform marker, Transform under)
        {
            const float half = 0.75f, high = 2.44f, floor = 0.185f, z = -1.62f, width = half - 0.012f;
            var go = new GameObject("Doors " + marker.name.Substring(9));
            go.transform.SetParent(under, false);
            go.transform.SetPositionAndRotation(marker.position, marker.rotation);
            for (int side = 0; side < 2; side++)
            {
                float e = side == 0 ? -1f : 1f;               // the jamb it hangs on; the leaf runs from there to the middle
                if (swingMesh[side] == null) swingMesh[side] = SwingLeaf(-e, width, high);
                var leaf = new GameObject(side == 0 ? "Leaf Left" : "Leaf Right");
                leaf.transform.SetParent(go.transform, false);
                leaf.transform.localPosition = new Vector3(e * (half - 0.004f), floor, z);
                leaf.AddComponent<MeshFilter>().sharedMesh = swingMesh[side];
                leaf.AddComponent<MeshRenderer>().sharedMaterials = new[] { Mat("t_wood"), Mat("t_wood_old"), Mat("t_iron") };
                var box = leaf.AddComponent<BoxCollider>();
                box.center = new Vector3(-e * width * 0.5f, high * 0.5f, 0f);
                box.size = new Vector3(width, high, 0.07f);
                var swing = leaf.AddComponent<Ranch.RanchGate>();
                swing.shopDoor = true;
                // Toward the shop (-z in the marker's own directions) for a positive way.
                swing.openAngle = e < 0f ? 88f : -88f;
                swing.openDistance = 2.3f;
                swing.swingsPerSecond = 1.7f;
                swing.midpoint = marker.TransformPoint(new Vector3(0f, floor, z));
                Vector3 street = marker.forward;
                street.y = 0f;
                swing.street = street.normalized;
            }
            go.SetActive(false);
            return go;
        }

        /// <summary>The clock tower's doors (B1912): the same two leaves in the middle of its front wall. They open for anyone on
        /// foot, at any hour, and stay shut for a rider, who is asked to get off first (user, Dec 29, 2026: "Cannot ride horse
        /// into clock tower").</summary>
        static void TowerDoors(Transform tower, Transform holder)
        {
            var under = holder.Find("Tower Doors");
            if (under == null)
            {
                under = new GameObject("Tower Doors").transform;
                under.SetParent(holder, false);           // not under Places: the memory stream switches those off by distance
            }
            var marker = new GameObject("ShopDoor Clock Tower").transform;
            marker.SetPositionAndRotation(tower.TransformPoint(new Vector3(0f, 0f, 2.85f + 1.62f)), tower.rotation);
            var doors = SwingDoor(marker, under);
            foreach (var leaf in doors.GetComponentsInChildren<Ranch.RanchGate>(true)) leaf.onFoot = true;
            var word = doors.AddComponent<FootDoor>();
            word.place = "the clock tower";
            word.midpoint = marker.TransformPoint(new Vector3(0f, 0f, -1.62f));
            word.street = marker.forward;
            doors.SetActive(true);
            Object.DestroyImmediate(marker.gameObject);
        }

        /// <summary>One leaf from its hinge (x = 0) along x by dir: boards, a frame of rails and stiles, and a pull on both faces.</summary>
        static Mesh SwingLeaf(float dir, float w, float high)
        {
            var parts = new[] { new List<CombineInstance>(), new List<CombineInstance>(), new List<CombineInstance>() };
            var cubeGo = GameObject.CreatePrimitive(PrimitiveType.Cube);
            Mesh cube = cubeGo.GetComponent<MeshFilter>().sharedMesh;
            Object.DestroyImmediate(cubeGo);
            void Add(int to, float x, float y, float dz, float sx, float sy, float sz) =>
                parts[to].Add(new CombineInstance { mesh = cube, transform = Matrix4x4.TRS(new Vector3(dir * x, y, dz), Quaternion.identity, new Vector3(sx, sy, sz)) });
            Add(0, w * 0.5f, high * 0.5f, 0f, w, high, 0.045f);
            foreach (float x in new[] { 0.055f, w - 0.055f }) Add(1, x, high * 0.5f, 0f, 0.1f, high - 0.01f, 0.07f);
            foreach (float y in new[] { 0.12f, 1.0f, high - 0.09f }) Add(1, w * 0.5f, y, 0f, w - 0.21f, 0.16f, 0.068f);
            foreach (float face in new[] { -1f, 1f }) Add(2, w - 0.06f, 1.08f, face * 0.05f, 0.035f, 0.2f, 0.03f);
            foreach (float y in new[] { 0.3f, high - 0.3f }) Add(2, 0.012f, y, 0f, 0.024f, 0.12f, 0.08f);
            var subs = new List<CombineInstance>();
            foreach (var list in parts)
            {
                var one = new Mesh();
                one.CombineMeshes(list.ToArray(), true, true);
                subs.Add(new CombineInstance { mesh = one, transform = Matrix4x4.identity });
            }
            var mesh = new Mesh { name = dir > 0f ? "Shop Door Left" : "Shop Door Right" };
            mesh.CombineMeshes(subs.ToArray(), false, true);
            mesh.RecalculateBounds();
            foreach (var s in subs) Object.DestroyImmediate(s.mesh);
            return mesh;
        }
    }
}
