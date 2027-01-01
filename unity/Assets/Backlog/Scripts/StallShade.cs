using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The soft shade where a horse's hooves meet the straw of a stall (B1984, build 3765: under the barn's lamps, which cast no
    /// shadows, horses and foals looked set down on a picture of straw). One small mesh of soft spots for the
    /// horses in stalls near the camera; a hoof in the air loses its spot. Lying horses have theirs in StrawNest.
    /// </summary>
    [DefaultExecutionOrder(111)]        // after RanchHoofIK (100), on the hooves as they are drawn
    public class StallShade : MonoBehaviour
    {
        const int Most = 64;            // hooves: 16 horses
        const float Reach = 16f;
        /// <summary>The shade's strength right under a hoof.</summary>
        const float Strength = 0.8f;

        class Hoof { public Transform t; public float sole; public Vector3 from = Vector3.one * 1e6f, at, up; public bool floor; }
        class Stander { public RanchHorse horse; public List<Hoof> hooves; }

        static Material paint;
        static readonly RaycastHit[] hits = new RaycastHit[16];

        readonly List<Stander> near = new List<Stander>();
        readonly Dictionary<RanchHorse, List<Hoof>> known = new Dictionary<RanchHorse, List<Hoof>>();
        readonly Vector3[] verts = new Vector3[Most * 4];
        readonly Color32[] cols = new Color32[Most * 4];
        Mesh mesh;
        MeshRenderer drawn;
        float nextLook;

        /// <summary>The dark brown of straw in its own shade, for the soft spots and the shade under a lying horse.</summary>
        public static Material Paint()
        {
            if (paint != null) return paint;
            var shader = Resources.Load<Shader>("Style/SnowPrint");
            if (shader == null || !shader.isSupported) return null;
            paint = new Material(shader) { name = "Stall shade" };
            paint.SetColor("_Color", new Color(0.10f, 0.07f, 0.04f, 1f));
            paint.SetFloat("_Soft", 1f);
            return paint;
        }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Boot()
        {
            var go = new GameObject("StallShade");
            DontDestroyOnLoad(go);
            go.AddComponent<StallShade>();
        }

        bool Ready()
        {
            if (mesh != null) return true;
            var mat = Paint();
            if (mat == null) return false;
            mesh = new Mesh { name = "Shade under hooves" };
            mesh.MarkDynamic();
            var uv = new Vector2[Most * 4];
            var tris = new int[Most * 6];
            for (int i = 0; i < Most; i++)
            {
                uv[i * 4] = new Vector2(0f, 0f); uv[i * 4 + 1] = new Vector2(1f, 0f);
                uv[i * 4 + 2] = new Vector2(1f, 1f); uv[i * 4 + 3] = new Vector2(0f, 1f);
                tris[i * 6] = i * 4; tris[i * 6 + 1] = i * 4 + 1; tris[i * 6 + 2] = i * 4 + 2;
                tris[i * 6 + 3] = i * 4; tris[i * 6 + 4] = i * 4 + 2; tris[i * 6 + 5] = i * 4 + 3;
            }
            mesh.vertices = verts;
            mesh.uv = uv;
            mesh.colors32 = cols;
            mesh.triangles = tris;
            mesh.bounds = new Bounds(Vector3.zero, Vector3.one * 20000f);     // spots anywhere on the map
            gameObject.AddComponent<MeshFilter>().sharedMesh = mesh;
            drawn = gameObject.AddComponent<MeshRenderer>();
            drawn.sharedMaterial = mat;
            drawn.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            drawn.enabled = false;
            return true;
        }

        void LateUpdate()
        {
            var cam = Camera.main;
            if (cam == null || !Ready()) return;
            if (Time.unscaledTime >= nextLook)
            {
                nextLook = Time.unscaledTime + 1f;
                Look(cam.transform.position);
            }
            int n = near.Count > 0 ? Lay() : 0;
            if (drawn.enabled != n > 0) drawn.enabled = n > 0;
        }

        /// <summary>The horses standing in stalls near the eye.</summary>
        void Look(Vector3 eye)
        {
            near.Clear();
            var barn = RanchBarn.Home;
            if (barn == null || (barn.transform.position - eye).sqrMagnitude > 80f * 80f) { known.Clear(); return; }
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                if ((h.transform.position - eye).sqrMagnitude < Reach * Reach && h.InStall) Add(h);
        }

        void Add(RanchHorse h)
        {
            if (!known.TryGetValue(h, out var hooves))
            {
                hooves = new List<Hoof>();
                foreach (var t in h.GetComponentsInChildren<Transform>(true))
                    if (t.parent != null && t.parent.parent != null && RanchHoofIK.IsHoof(t, out _, out float sole)) hooves.Add(new Hoof { t = t, sole = sole });
                known[h] = hooves;
            }
            if (hooves.Count == 4) near.Add(new Stander { horse = h, hooves = hooves });
        }

        int Lay()
        {
            int n = 0;
            foreach (var s in near)
            {
                if (s.horse == null || s.horse.lying >= 1f) continue;
                float size = s.horse.transform.lossyScale.y;
                foreach (var f in s.hooves)
                {
                    if (n >= Most || f.t == null) break;
                    Vector3 p = f.t.position;
                    if ((p - f.from).sqrMagnitude > 0.0004f)
                    {
                        f.from = p;
                        f.floor = Floor(p, out f.at, out f.up);
                    }
                    if (!f.floor) continue;
                    float over = p.y - f.sole * size - f.at.y;
                    float seen = Strength * Mathf.Clamp01(1f - over / 0.12f) * Mathf.Clamp01((1f - s.horse.lying) * 4f);
                    if (seen <= 0.01f) continue;
                    // As wide as two hooves, a little longer the way the horse stands.
                    Vector3 ahead = Vector3.ProjectOnPlane(s.horse.transform.forward, f.up).normalized, side = Vector3.Cross(f.up, ahead);
                    Vector3 c = f.at + f.up * 0.008f + ahead * (0.02f * size);
                    ahead *= 0.19f * size;
                    side *= 0.16f * size;
                    verts[n * 4] = c - side - ahead; verts[n * 4 + 1] = c + side - ahead;
                    verts[n * 4 + 2] = c + side + ahead; verts[n * 4 + 3] = c - side + ahead;
                    var col = new Color32(255, 255, 255, (byte)(255f * seen));
                    for (int q = 0; q < 4; q++) cols[n * 4 + q] = col;
                    n++;
                }
            }
            for (int i = n * 4; i < verts.Length; i++) verts[i] = Vector3.zero;
            mesh.vertices = verts;
            mesh.colors32 = cols;
            return n;
        }

        /// <summary>The floor under a hoof, past the horses and people on it.</summary>
        static bool Floor(Vector3 p, out Vector3 at, out Vector3 up)
        {
            at = p;
            up = Vector3.up;
            int n = Physics.RaycastNonAlloc(p + Vector3.up * 0.35f, Vector3.down, hits, 1f, ~0, QueryTriggerInteraction.Ignore), best = -1;
            for (int i = 0; i < n; i++)
                if ((best < 0 || hits[i].distance < hits[best].distance) && !RanchHorse.Alive(hits[i].collider)) best = i;
            if (best < 0) return false;
            at = hits[best].point;
            up = hits[best].normal.y > 0.5f ? hits[best].normal : Vector3.up;
            return true;
        }

        /// <summary>Editor stills, which run no frames: the shade under these horses' hooves. Destroy the result after the
        /// picture.</summary>
        public static GameObject PoseForStill(params RanchHorse[] horses)
        {
            var go = new GameObject("Shade under hooves (still)");
            var made = go.AddComponent<StallShade>();
            if (!made.Ready()) return go;
            foreach (var h in horses) if (h != null) made.Add(h);
            int n = made.Lay();
            made.drawn.enabled = n > 0;
            Debug.Log($"[Backlog] shade under {n} hooves of {horses.Length} horses");
            return go;
        }
    }
}
