using UnityEngine;

namespace World
{
    /// <summary>
    /// Ambient life in the hidden mer-city (B670): small schools of silvery fish that circle slowly over the city,
    /// and a few low schools over the sea-floor places. One shared mesh, no shadows; nothing runs unless the camera
    /// is near the city.
    /// </summary>
    public class WorldFish : MonoBehaviour
    {
        public Material material;
        public Vector3 center;          // mer-city middle, on its floor
        public float radius = 100f;
        public Vector3[] lowSpots;      // places on the floor that get a low school of their own
        public int highSchools = 7;     // schools circling over the whole place, from highY to 5 m above that
        public float highY = 10.5f;

        class School { public Vector3 c; public float orbit, speed, phase, y; public Transform[] fish; public Vector3[] offs; public float[] wag; }
        School[] schools;
        Mesh mesh;
        bool shown = true;

        void Start()
        {
            mesh = FishMesh();
            var rnd = new System.Random(23);
            int n = highSchools + (lowSpots?.Length ?? 0);
            schools = new School[n];
            for (int s = 0; s < n; s++)
            {
                var sc = new School();
                bool low = s >= highSchools;
                if (low) { sc.c = lowSpots[s - highSchools]; sc.y = 2.2f + (float)rnd.NextDouble() * 1.5f; sc.orbit = 4f + (float)rnd.NextDouble() * 3f; }
                else
                {
                    float a = (float)(rnd.NextDouble() * Mathf.PI * 2f), r = 15f + (float)rnd.NextDouble() * (radius - 30f);
                    sc.c = center + new Vector3(Mathf.Cos(a) * r, 0f, Mathf.Sin(a) * r);
                    sc.y = highY + (float)rnd.NextDouble() * 5f;
                    sc.orbit = 6f + (float)rnd.NextDouble() * 9f;
                }
                sc.speed = (0.12f + (float)rnd.NextDouble() * 0.12f) * (rnd.NextDouble() < 0.5 ? -1f : 1f);
                sc.phase = (float)(rnd.NextDouble() * Mathf.PI * 2f);
                int count = low ? 8 : 10 + rnd.Next(8);
                sc.fish = new Transform[count]; sc.offs = new Vector3[count]; sc.wag = new float[count];
                for (int i = 0; i < count; i++)
                {
                    var go = new GameObject("Fish");
                    go.transform.SetParent(transform, false);
                    go.AddComponent<MeshFilter>().sharedMesh = mesh;
                    var mr = go.AddComponent<MeshRenderer>();
                    mr.sharedMaterial = material;
                    mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                    mr.receiveShadows = false;
                    float k = 0.8f + (float)rnd.NextDouble() * 0.5f;
                    go.transform.localScale = new Vector3(k, k, k);
                    sc.fish[i] = go.transform;
                    sc.offs[i] = new Vector3((float)rnd.NextDouble() - 0.5f, (float)rnd.NextDouble() - 0.5f, (float)rnd.NextDouble() - 0.5f) * 2.6f;
                    sc.wag[i] = (float)rnd.NextDouble() * 6f;
                }
                schools[s] = sc;
            }
        }

        void Update()
        {
            var cam = Camera.main;
            bool near = cam != null && (cam.transform.position - center).sqrMagnitude < (radius + 60f) * (radius + 60f)
                        && cam.transform.position.y < center.y + 40f;
            if (near != shown)
            {
                shown = near;
                foreach (var sc in schools) foreach (var f in sc.fish) f.gameObject.SetActive(near);
            }
            if (!near) return;
            float t = Time.time;
            foreach (var sc in schools)
            {
                float a = sc.phase + t * sc.speed;
                Vector3 mid = sc.c + new Vector3(Mathf.Cos(a) * sc.orbit, sc.y + Mathf.Sin(a * 2.3f) * 0.8f, Mathf.Sin(a) * sc.orbit);
                Vector3 dir = new Vector3(-Mathf.Sin(a), 0f, Mathf.Cos(a)) * Mathf.Sign(sc.speed);
                var look = Quaternion.LookRotation(dir);
                for (int i = 0; i < sc.fish.Length; i++)
                {
                    float w = sc.wag[i] + t * 7f;
                    Vector3 drift = new Vector3(Mathf.Sin(w * 0.13f), Mathf.Sin(w * 0.17f) * 0.5f, Mathf.Cos(w * 0.11f)) * 0.35f;
                    sc.fish[i].SetPositionAndRotation(mid + look * (sc.offs[i] + drift), look * Quaternion.Euler(0f, Mathf.Sin(w) * 9f, 0f));
                }
            }
        }

        /// <summary>A small fish, 26 cm nose to tail: a spindle body flattened sideways and a forked tail fin.</summary>
        static Mesh FishMesh()
        {
            const int sides = 6;
            float[] zs = { 0.13f, 0.08f, 0.0f, -0.07f, -0.11f };
            float[] rs = { 0.0f, 0.03f, 0.038f, 0.025f, 0.008f };
            var v = new System.Collections.Generic.List<Vector3>();
            var tri = new System.Collections.Generic.List<int>();
            for (int j = 0; j < zs.Length; j++)
                for (int i = 0; i < sides; i++)
                {
                    float a = Mathf.PI * 2f * i / sides;
                    v.Add(new Vector3(Mathf.Cos(a) * rs[j] * 0.45f, Mathf.Sin(a) * rs[j], zs[j]));
                }
            for (int j = 0; j + 1 < zs.Length; j++)
                for (int i = 0; i < sides; i++)
                {
                    int a0 = j * sides + i, a1 = j * sides + (i + 1) % sides, b0 = a0 + sides, b1 = a1 + sides;
                    tri.AddRange(new[] { a0, b0, a1, a1, b0, b1 });
                }
            int t0 = v.Count;                                    // tail fin, both faces
            v.Add(new Vector3(0f, 0f, -0.1f)); v.Add(new Vector3(0f, 0.05f, -0.15f)); v.Add(new Vector3(0f, 0f, -0.125f)); v.Add(new Vector3(0f, -0.05f, -0.15f));
            tri.AddRange(new[] { t0, t0 + 1, t0 + 2, t0, t0 + 2, t0 + 3, t0, t0 + 2, t0 + 1, t0, t0 + 3, t0 + 2 });
            var m = new Mesh { name = "Fish" };
            m.SetVertices(v);
            m.SetTriangles(tri, 0);
            m.RecalculateNormals();
            m.RecalculateBounds();
            return m;
        }
    }
}
