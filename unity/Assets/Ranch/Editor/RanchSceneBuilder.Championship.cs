using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;
using Ranch;

namespace Ranch.EditorTools
{
    /// <summary>
    /// The town championship notice board (B235): a small roofed board of weathered planks with one printed
    /// championship poster and two older notices (hay for sale, a lost halter), on the town plaza just inside the west entrance, facing riders who come in
    /// from the ranch road. About 20 boxes and one 512 px texture, so it costs almost nothing on the 3 GB iPad.
    /// Only built when the world (and so the town) is present.
    /// </summary>
    public static partial class RanchSceneBuilder
    {
        // On the plaza between the lamp ring and the fountain, west side (town center is 440, 30).
        static readonly Vector2 NoticeBoardAt = new Vector2(430.4f, 30f);

        static Material noticePaper, noticeHay, noticeLost;

        static float GroundAt(Vector2 xz, float fallback)
        {
            foreach (var t in Terrain.activeTerrains)
            {
                var p = t.transform.position; var size = t.terrainData.size;
                if (xz.x < p.x || xz.y < p.z || xz.x > p.x + size.x || xz.y > p.z + size.z) continue;
                return t.SampleHeight(new Vector3(xz.x, 0f, xz.y)) + p.y;
            }
            return fallback;
        }

        static Material NoticeMaterial(string name, string tex, Color color)
        {
            var spec = new MaterialSpec { name = name, @base = tex, normal = "", metallicGloss = "", occlusion = "", cull = "back", color = new[] { color.r, color.g, color.b }, smoothness = 0.06f };
            return CreateMaterial(spec);
        }

        static Transform NoticeBox(Transform parent, string name, Vector3 center, Vector3 size, Material mat, Vector3 euler = default)
        {
            var go = GameObject.CreatePrimitive(PrimitiveType.Cube);
            go.name = name;
            UnityEngine.Object.DestroyImmediate(go.GetComponent<Collider>());
            go.transform.SetParent(parent, false);
            go.transform.localPosition = center;
            go.transform.localRotation = Quaternion.Euler(euler);
            go.transform.localScale = size;
            if (mat != null) go.GetComponent<MeshRenderer>().sharedMaterial = mat;
            go.isStatic = true;
            return go.transform;
        }

        static Transform NoticeSheet(Transform parent, string name, Vector3 center, Vector2 size, Material mat, float tilt)
        {
            // A quad facing the viewer (+Z of the board).
            var go = GameObject.CreatePrimitive(PrimitiveType.Quad);
            go.name = name;
            UnityEngine.Object.DestroyImmediate(go.GetComponent<Collider>());
            go.transform.SetParent(parent, false);
            go.transform.localPosition = center;
            go.transform.localRotation = Quaternion.Euler(0f, 180f, tilt);
            go.transform.localScale = new Vector3(size.x, size.y, 1f);
            go.GetComponent<MeshRenderer>().sharedMaterial = mat;
            go.GetComponent<MeshRenderer>().shadowCastingMode = ShadowCastingMode.Off;
            go.isStatic = true;
            return go.transform;
        }

        static void BuildNoticeBoard(Transform world)
        {
            var wood = Mat("porch_wood") ?? Mat("boards_grey");
            var roof = Mat("roof_slate") ?? wood;
            var iron = Mat("metal_dark");
            noticePaper = NoticeMaterial("notice_poster", "Textures/notice_poster_diff.png", Color.white);
            noticeHay = NoticeMaterial("notice_hay", "Textures/notice_hay_diff.png", new Color(0.92f, 0.9f, 0.86f));
            noticeLost = NoticeMaterial("notice_lost", "Textures/notice_lost_diff.png", new Color(0.95f, 0.93f, 0.9f));

            float y = GroundAt(NoticeBoardAt, 20.62f);
            var root = new GameObject("Championship Notice Board").transform;
            root.SetParent(world, true);
            root.position = new Vector3(NoticeBoardAt.x, y, NoticeBoardAt.y);
            root.rotation = Quaternion.Euler(0f, -90f, 0f);      // front (+Z) faces west, toward the road in
            root.gameObject.isStatic = true;

            // Posts sunk 0.25 m, the backing board, a frame and a little gable roof.
            NoticeBox(root, "Post L", new Vector3(-0.86f, 1.05f, 0f), new Vector3(0.11f, 2.6f, 0.11f), wood);
            NoticeBox(root, "Post R", new Vector3(0.86f, 1.05f, 0f), new Vector3(0.11f, 2.6f, 0.11f), wood);
            NoticeBox(root, "Backing", new Vector3(0f, 1.55f, 0f), new Vector3(1.62f, 1.1f, 0.04f), wood);
            NoticeBox(root, "Frame top", new Vector3(0f, 2.13f, 0.02f), new Vector3(1.74f, 0.07f, 0.07f), wood);
            NoticeBox(root, "Frame bottom", new Vector3(0f, 0.97f, 0.02f), new Vector3(1.74f, 0.07f, 0.07f), wood);
            NoticeBox(root, "Ledge", new Vector3(0f, 0.95f, 0.09f), new Vector3(1.7f, 0.03f, 0.16f), wood);
            NoticeBox(root, "Ridge", new Vector3(0f, 2.43f, 0f), new Vector3(1.96f, 0.06f, 0.06f), wood);
            NoticeBox(root, "Roof front", new Vector3(0f, 2.33f, 0.19f), new Vector3(2.0f, 0.03f, 0.44f), roof, new Vector3(28f, 0f, 0f));
            NoticeBox(root, "Roof back", new Vector3(0f, 2.33f, -0.19f), new Vector3(2.0f, 0.03f, 0.44f), roof, new Vector3(-28f, 0f, 0f));
            NoticeBox(root, "Gable L", new Vector3(-0.86f, 2.28f, 0f), new Vector3(0.04f, 0.2f, 0.34f), wood);
            NoticeBox(root, "Gable R", new Vector3(0.86f, 2.28f, 0f), new Vector3(0.04f, 0.2f, 0.34f), wood);

            // The poster for the championship, left of center, and two older notices beside it.
            var poster = NoticeSheet(root, "Poster", new Vector3(-0.28f, 1.56f, 0.024f), new Vector2(0.66f, 0.876f), noticePaper, 0f);
            NoticeSheet(root, "Old notice 1", new Vector3(0.44f, 1.75f, 0.022f), new Vector2(0.34f, 0.45f), noticeHay, -4f);
            NoticeSheet(root, "Old notice 2", new Vector3(0.5f, 1.27f, 0.023f), new Vector2(0.3f, 0.4f), noticeLost, 6f);
            if (iron != null)
                foreach (var pin in new[] { new Vector3(-0.58f, 1.97f, 0.03f), new Vector3(0.02f, 1.97f, 0.03f), new Vector3(0.44f, 1.95f, 0.03f), new Vector3(0.5f, 1.45f, 0.03f) })
                    NoticeBox(root, "Pin", pin, new Vector3(0.018f, 0.018f, 0.012f), iron);

            // The live lines under the poster's printed header.
            var textGo = new GameObject("Poster lines");
            textGo.transform.SetParent(root, false);
            // Poster center y 1.56, height 0.876: the blank part of the print is 58% to 90% down.
            textGo.transform.localPosition = new Vector3(-0.28f, 1.56f + 0.438f - 0.876f * 0.595f, 0.028f);
            textGo.transform.localRotation = Quaternion.Euler(0f, 180f, 0f);
            var tm = textGo.AddComponent<TextMesh>();
            tm.font = HorseChapter.Fonts.GameFont.Regular;
            tm.fontSize = 64;
            tm.characterSize = 0.0062f;
            tm.lineSpacing = 1.05f;
            tm.anchor = TextAnchor.UpperCenter;
            tm.alignment = TextAlignment.Center;
            tm.color = new Color(0.16f, 0.12f, 0.1f);
            var tr = textGo.GetComponent<MeshRenderer>();
            if (tm.font != null) tr.sharedMaterial = tm.font.material;
            tr.shadowCastingMode = ShadowCastingMode.Off;
            tr.receiveShadows = false;
            try { tm.text = RanchNoticeBoard.Compose(); }
            catch (Exception e) { tm.text = "SEE THE NOTICE"; Debug.LogWarning("[Ranch] notice text: " + e.Message); }

            // One solid box so riders go around it.
            var col = root.gameObject.AddComponent<BoxCollider>();
            col.center = new Vector3(0f, 1.2f, 0f);
            col.size = new Vector3(1.9f, 2.4f, 0.3f);
            var board = root.gameObject.AddComponent<RanchNoticeBoard>();
            board.lines = tm;
        }

        /// <summary>CI stills of the notice board: close up, and from the plaza entrance.</summary>
        public static void NoticeBoardShots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var board = UnityEngine.Object.FindFirstObjectByType<RanchNoticeBoard>();
            if (cam == null || board == null) return;
            SignLetters.Dress(board.lines);
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            var t = board.transform;
            var views = new[]
            {
                ("close", t.TransformPoint(new Vector3(-0.15f, 1.65f, 1.35f)), t.TransformPoint(new Vector3(-0.15f, 1.55f, 0f))),
                ("near", t.TransformPoint(new Vector3(1.2f, 1.75f, 4.2f)), t.TransformPoint(new Vector3(0f, 1.5f, 0f))),
                ("plaza", t.TransformPoint(new Vector3(-3f, 2.2f, 14f)), t.TransformPoint(new Vector3(0f, 1.4f, -8f))),
            };
            foreach (var v in views)
            {
                cam.transform.position = v.Item2;
                cam.transform.LookAt(v.Item3);
                render(cam, Path.Combine(dir, $"ranch-notice-board-{v.Item1}.png"));
            }
            cam.transform.SetPositionAndRotation(keepPos, keepRot);
        }
    }
}
