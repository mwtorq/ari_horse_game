using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The soft shade where hooves and feet meet the ground (B1984, build 3765). First for stalls: under the barn's lamps,
    /// which cast no shadows, horses and foals looked set down on a picture of straw. Then for every horse and person near the
    /// camera, in and out of doors: the sun's shadow starts about 20 cm away from a hoof or a shoe (that gap keeps faces from
    /// shading themselves), so everybody in the open looked as if they hung a little over the grass. One small mesh of soft
    /// spots: one under each hoof or foot, which goes as it lifts, and a wide faint one under a horse's belly. Lying horses have
    /// theirs in StrawNest, and the people on the city's sidewalks bring their own (B2103).
    /// </summary>
    [DefaultExecutionOrder(111)]        // after RanchHoofIK (100), on the hooves as they are drawn
    public class StallShade : MonoBehaviour
    {
        const int Most = 112, MostBodies = 22;      // spots, and the horses and people who get them, nearest first
        const float Reach = 26f;
        /// <summary>The shade's strength right under a hoof on straw, under one in the open, under a shoe, and under a belly.</summary>
        const float Strength = 0.8f, Open = 0.62f, Shoe = 0.55f, Belly = 0.30f;
        /// <summary>A hoof on the move keeps the ground it last felt until it is this far from there (m).</summary>
        const float Feel = 0.3f;

        class Hoof { public Transform t; public float sole; public Vector3 from = Vector3.one * 1e6f, at, up; public bool floor; }
        class Stander
        {
            public Transform body;
            public RanchHorse horse;                // null for a person, or a horse that is not a RanchHorse
            public bool person, snow;               // snow: it stands on snow-covered ground
            public float far;
            public List<Hoof> hooves;
            public SkinnedMeshRenderer[] skins;

            /// <summary>Drawn now? A person gone home, or a far horse, may only have its pictures switched off.</summary>
            public bool Shown()
            {
                foreach (var r in skins) if (r != null && r.enabled && !r.forceRenderingOff && r.gameObject.activeInHierarchy) return true;
                return false;
            }
        }

        /// <summary>The same shade on snow is a pale blue, much fainter: snow throws the sky's light back into it.</summary>
        static readonly Color Earth = new Color(0.10f, 0.07f, 0.04f), OnSnow = new Color(0.44f, 0.54f, 0.72f);
        static Material paint;
        static readonly RaycastHit[] hits = new RaycastHit[16];

        readonly List<Stander> near = new List<Stander>();
        readonly Dictionary<Animator, Stander> known = new Dictionary<Animator, Stander>();
        readonly Vector3[] verts = new Vector3[Most * 4];
        readonly Color32[] cols = new Color32[Most * 4];
        Mesh mesh;
        MeshRenderer drawn;
        float nextLook;

        /// <summary>The dark brown of straw or earth in its own shade, for the soft spots and the shade under a lying horse.</summary>
        public static Material Paint()
        {
            if (paint != null) return paint;
            var shader = Resources.Load<Shader>("Style/SnowPrint");
            if (shader == null || !shader.isSupported) return null;
            paint = new Material(shader) { name = "Stall shade" };
            paint.SetColor("_Color", Earth);
            paint.SetFloat("_Soft", 1f);
            paint.SetFloat("_Shade", 1f);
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
            mat = new Material(mat) { name = "Shade under hooves" };       // its spots bring their own color
            mat.SetColor("_Color", Color.white);
            mat.renderQueue = 2995;                                         // under the snow heaped round the hooves (SnowTracks)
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

        /// <summary>The horses and people near the eye, nearest first.</summary>
        void Look(Vector3 eye)
        {
            near.Clear();
            if (known.Count > 300) known.Clear();                                   // a long ride past many people
            foreach (var a in FindObjectsByType<Animator>(FindObjectsSortMode.None))
            {
                float far = (a.transform.position - eye).sqrMagnitude;
                if (far > Reach * Reach) continue;
                if (!known.TryGetValue(a, out var s)) known[a] = s = Meet(a);
                if (s == null) continue;
                s.far = far;
                near.Add(s);
            }
            near.Sort((x, y) => x.far.CompareTo(y.far));
            if (near.Count > MostBodies) near.RemoveRange(MostBodies, near.Count - MostBodies);
            foreach (var s in near) s.snow = s.body != null && Style.SnowTracks.OnSnow(s.body.position);
        }

        /// <summary>The hooves of a horse or the feet of a person, or null for anyone else (a cat, a hen, a city walker).</summary>
        static Stander Meet(Animator a)
        {
            var s = new Stander { body = a.transform, hooves = new List<Hoof>(), skins = a.GetComponentsInChildren<SkinnedMeshRenderer>(true) };
            if (a.isHuman)
            {
                if (a.GetComponentInParent<CityLife.CityWalker>(true) != null) return null;
                s.person = true;
                foreach (var id in new[] { HumanBodyBones.LeftFoot, HumanBodyBones.RightFoot })
                {
                    var foot = a.GetBoneTransform(id);
                    if (foot != null) s.hooves.Add(new Hoof { t = foot, sole = 0.10f });       // the ankle's height in a shoe
                }
                return s.hooves.Count == 2 ? s : null;
            }
            s.horse = a.GetComponentInParent<RanchHorse>(true);
            if (s.horse != null) s.body = s.horse.transform;
            foreach (var t in a.GetComponentsInChildren<Transform>(true))
                if (t.parent != null && t.parent.parent != null && RanchHoofIK.IsHoof(t, out _, out float sole)) s.hooves.Add(new Hoof { t = t, sole = sole });
            return s.hooves.Count == 4 ? s : null;
        }

        int Lay()
        {
            int n = 0;
            foreach (var s in near)
            {
                if (s.body == null || n + 5 > Most || !s.Shown()) continue;
                float lying = s.horse != null ? s.horse.lying : 0f;
                if (lying >= 1f) continue;
                float size = s.body.lossyScale.y, up01 = Mathf.Clamp01((1f - lying) * 4f);
                float strength = s.person ? Shoe : s.horse != null && s.horse.InStall ? Strength : Open;
                // Build 3766: brown shade drawn over the snow round each hoof left only the bit in front of the hoof white, like a slipper.
                if (s.snow) strength = 0.42f;
                var tint = s.snow ? OnSnow : Earth;
                Vector3 middle = Vector3.zero, slope = Vector3.zero;
                float down = 0f;
                foreach (var f in s.hooves)
                {
                    if (f.t == null) continue;
                    Vector3 p = f.t.position, moved = p - f.from;
                    moved.y *= 0.5f;
                    if (moved.sqrMagnitude > Feel * Feel || !f.floor && moved.sqrMagnitude > 0.0004f)
                    {
                        f.from = p;
                        f.floor = Floor(p, out f.at, out f.up);
                    }
                    if (!f.floor) continue;
                    // The ground right under it now, on the slope last felt there.
                    Vector3 at = new Vector3(p.x, f.at.y - ((p.x - f.at.x) * f.up.x + (p.z - f.at.z) * f.up.z) / f.up.y, p.z);
                    float over = p.y - f.sole * size - at.y;
                    float on = Mathf.Clamp01(1f - (over - (s.person ? 0.03f : 0f)) / 0.12f);
                    middle += at; slope += f.up; down += on;
                    float seen = strength * on * up01;
                    if (seen <= 0.01f) continue;
                    Vector3 ahead = Vector3.ProjectOnPlane(s.body.forward, f.up).normalized;
                    if (s.person) Spot(n++, at + ahead * (0.06f * size), f.up, ahead, 0.12f * size, 0.22f * size, seen, tint);
                    else Spot(n++, at + ahead * (0.02f * size), f.up, ahead, 0.16f * size, 0.19f * size, seen, tint);      // as wide as two hooves
                }
                // The sky's light is half shut out under a horse, whichever way the sun stands.
                int legs = s.hooves.Count;
                if (s.person || down < 1.5f || slope.y < 0.5f * legs) continue;
                slope.Normalize();
                Spot(n++, middle / legs, slope, Vector3.ProjectOnPlane(s.body.forward, slope).normalized, 0.52f * size, 1.05f * size, Belly * up01 * Mathf.Clamp01(down / 2f), tint);
            }
            for (int i = n * 4; i < verts.Length; i++) verts[i] = Vector3.zero;
            mesh.vertices = verts;
            mesh.colors32 = cols;
            return n;
        }

        void Spot(int i, Vector3 at, Vector3 up, Vector3 ahead, float wide, float deep, float seen, Color tint)
        {
            Vector3 side = Vector3.Cross(up, ahead) * wide;
            at += up * 0.008f;
            ahead *= deep;
            verts[i * 4] = at - side - ahead; verts[i * 4 + 1] = at + side - ahead;
            verts[i * 4 + 2] = at + side + ahead; verts[i * 4 + 3] = at - side + ahead;
            tint = tint.linear;                                             // a mesh's colors are used as they are, a material's are not
            tint.a = Mathf.Clamp01(seen);
            Color32 col = tint;
            for (int q = 0; q < 4; q++) cols[i * 4 + q] = col;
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

        /// <summary>Editor stills, which run no frames: the shade under everyone near this camera. Destroy the result after the
        /// picture (ShotMemory does both for every still).</summary>
        public static GameObject PoseForStill(Vector3 eye)
        {
            var go = new GameObject("Shade under hooves (still)") { hideFlags = HideFlags.DontSave };
            var made = go.AddComponent<StallShade>();
            if (!made.Ready()) return go;
            made.Look(eye);
            int n = made.Lay();
            made.drawn.enabled = n > 0;
            return go;
        }
    }
}
