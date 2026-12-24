using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Hoof prints in dry dirt (B1001): where a hoof plants on bare ground (the same dirt, sand, gravel and path test
    /// as the hoof dust, never in winter or in water) it leaves a faint pressed oval about 12 by 14 cm, turned to the
    /// horse's heading, that fades out over 60 to 90 seconds. Prints show at a walk too. One fixed pool of quads
    /// serves every horse and recycles the oldest print; it shares one mesh and one multiply material (it darkens
    /// the ground under it, so it reads the same in sun and in shade), allocates nothing per frame, refreshes its
    /// fade four times a second, and hides any print more than 40 m from the camera. RanchHoofIK calls Strike as
    /// each hoof comes down; the builder makes the material and puts this on a scene object.
    /// </summary>
    public class RanchHoofPrints : MonoBehaviour
    {
        public Material printMat;

        const int Max = 96;
        const float LifeMin = 60f, LifeMax = 90f, Tick = 0.25f, Far = 40f, Lift = 0.012f;
        const float HalfW = 0.06f, HalfL = 0.07f;      // 12 cm across, 14 cm long
        static RanchHoofPrints instance;
        Transform[] mark;
        MeshRenderer[] rend;
        float[] age, life;
        int next;
        float clock;
        MaterialPropertyBlock block;
        static readonly int BaseColor = Shader.PropertyToID("_BaseColor");

        void Awake() { instance = this; }

        /// <summary>A hoof came down at this point; forward is the horse's heading.</summary>
        public static void Strike(Vector3 at, Vector3 forward, float speed)
        {
            if (instance == null || instance.printMat == null || speed < 0.2f) return;
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - at).sqrMagnitude > Far * Far) return;
            if (!RanchHoofDust.Dry(at)) return;
            if (!Ground(at, out float y, out Vector3 n)) return;
            if (RanchWater.SurfaceDepth(new Vector3(at.x, y, at.z)) > 0.01f) return;
            instance.Place(new Vector3(at.x, y, at.z), n, forward, 0f);
        }

        /// <summary>Editor stills: prints at these points, each already this many seconds old.</summary>
        public static void PoseForStill(RanchHoofPrints prints, Vector3[] at, Vector3 forward, float[] ages, Camera cam)
        {
            if (prints == null || prints.printMat == null) return;
            instance = prints;
            for (int k = 0; k < at.Length; k++)
            {
                Vector3 p = at[k];
                Vector3 n = Vector3.up;
                if (Ground(p, out float y, out Vector3 gn)) { p.y = y; n = gn; }
                prints.Place(p, n, forward, ages != null && k < ages.Length ? ages[k] : 0f);
            }
            prints.Refresh(cam);
        }

        /// <summary>Editor stills: the nearest dry ground (a lane or path) within this radius, and the way it runs
        /// there (the heading with the most dry ground two meters either side).</summary>
        public static bool FindLane(Vector3 from, float radius, out Vector3 at, out Vector3 along)
        {
            at = from; along = Vector3.forward;
            float best = float.MaxValue;
            bool found = false;
            for (float x = -radius; x <= radius; x += 0.5f)
                for (float z = -radius; z <= radius; z += 0.5f)
                {
                    float d = x * x + z * z;
                    if (d >= best || d > radius * radius) continue;
                    Vector3 p = from + new Vector3(x, 0f, z);
                    if (!RanchHoofDust.Dry(p)) continue;
                    // The middle of the lane, not its edge: dry a little to both sides too.
                    if (!RanchHoofDust.Dry(p + Vector3.right * 0.6f) || !RanchHoofDust.Dry(p - Vector3.right * 0.6f) ||
                        !RanchHoofDust.Dry(p + Vector3.forward * 0.6f) || !RanchHoofDust.Dry(p - Vector3.forward * 0.6f)) continue;
                    best = d; at = p; found = true;
                }
            if (!found) return false;
            int most = -1;
            for (int a = 0; a < 12; a++)
            {
                Vector3 dir = Quaternion.Euler(0f, a * 15f, 0f) * Vector3.forward;
                int n = 0;
                for (int s = -4; s <= 4; s++) if (RanchHoofDust.Dry(at + dir * (s * 0.5f))) n++;
                if (n > most) { most = n; along = dir; }
            }
            if (Ground(at, out float y, out _)) at.y = y;
            return true;
        }

        /// <summary>Editor stills: removes the pool made for a still, so the saved scene holds none.</summary>
        public void ClearStill()
        {
            if (mark == null) return;
            for (int i = 0; i < Max; i++) if (mark[i] != null) DestroyImmediate(mark[i].gameObject);
            mark = null; rend = null;
            next = 0;
        }

        /// <summary>The terrain height and its up direction under a point.</summary>
        static bool Ground(Vector3 at, out float y, out Vector3 n)
        {
            y = 0f; n = Vector3.up;
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                var td = t.terrainData;
                Vector3 p = at - t.transform.position;
                if (p.x < 0f || p.z < 0f || p.x > td.size.x || p.z > td.size.z) continue;
                y = t.SampleHeight(at) + t.transform.position.y;
                n = td.GetInterpolatedNormal(p.x / td.size.x, p.z / td.size.z);
                return true;
            }
            return false;
        }

        void Make()
        {
            if (mark != null) return;
            block = new MaterialPropertyBlock();
            // One flat quad on the ground, shared by every print: u across the hoof, v from heel (0) to toe (1).
            var mesh = new Mesh { name = "HoofPrintQuad" };
            mesh.vertices = new[] { new Vector3(-HalfW, 0f, -HalfL), new Vector3(HalfW, 0f, -HalfL), new Vector3(-HalfW, 0f, HalfL), new Vector3(HalfW, 0f, HalfL) };
            mesh.uv = new[] { new Vector2(0f, 0f), new Vector2(1f, 0f), new Vector2(0f, 1f), new Vector2(1f, 1f) };
            mesh.triangles = new[] { 0, 2, 1, 2, 3, 1 };
            mesh.normals = new[] { Vector3.up, Vector3.up, Vector3.up, Vector3.up };
            mesh.bounds = new Bounds(Vector3.zero, new Vector3(0.4f, 0.1f, 0.4f));
            mark = new Transform[Max]; rend = new MeshRenderer[Max];
            age = new float[Max]; life = new float[Max];
            for (int i = 0; i < Max; i++)
            {
                var g = new GameObject("HoofPrint");
                g.transform.SetParent(transform, false);
                g.AddComponent<MeshFilter>().sharedMesh = mesh;
                var r = g.AddComponent<MeshRenderer>();
                r.sharedMaterial = printMat;
                r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                r.receiveShadows = false;
                r.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
                r.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
                g.SetActive(false);
                mark[i] = g.transform; rend[i] = r; life[i] = LifeMax; age[i] = LifeMax;
            }
        }

        void Place(Vector3 at, Vector3 up, Vector3 forward, float startAge)
        {
            Make();
            int i = next; next = (next + 1) % Max;   // the oldest print is the next one along
            Vector3 f = Vector3.ProjectOnPlane(forward, up);
            if (f.sqrMagnitude < 1e-4f) f = Vector3.ProjectOnPlane(Vector3.forward, up);
            mark[i].SetPositionAndRotation(at + up * Lift,
                Quaternion.LookRotation(f.normalized, up) * Quaternion.Euler(0f, Random.Range(-7f, 7f), 0f));
            mark[i].localScale = Vector3.one * Random.Range(0.93f, 1.07f);
            life[i] = Random.Range(LifeMin, LifeMax);
            age[i] = startAge;
            mark[i].gameObject.SetActive(true);
            Shade(i, Camera.main);
        }

        void Update()
        {
            if (mark == null) return;
            clock += Time.deltaTime;
            if (clock < Tick) return;
            float dt = clock;
            clock = 0f;
            for (int i = 0; i < Max; i++) if (mark[i].gameObject.activeSelf) age[i] += dt;
            Refresh(Camera.main);
        }

        void Refresh(Camera cam)
        {
            if (mark == null) return;
            for (int i = 0; i < Max; i++) if (mark[i].gameObject.activeSelf) Shade(i, cam);
        }

        // Fade and distance: a print is full strength when fresh and eases out to nothing at the end of its life.
        void Shade(int i, Camera cam)
        {
            if (age[i] >= life[i]) { mark[i].gameObject.SetActive(false); return; }
            bool near = cam == null || (cam.transform.position - mark[i].position).sqrMagnitude < Far * Far;
            rend[i].enabled = near;
            if (!near) return;
            float u = age[i] / life[i];
            float a = 1f - u * u * (3f - 2f * u);
            block.SetColor(BaseColor, new Color(1f, 1f, 1f, a));
            rend[i].SetPropertyBlock(block);
        }
    }
}
