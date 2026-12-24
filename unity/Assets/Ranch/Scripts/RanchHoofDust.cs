using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Dust kicked up where a hoof lands on dry dirt, sand or a path at a trot or faster (B785): a few soft puffs
    /// that drift back, grow and fade over about a second and a half. Grass, snow and wet ground give none. One shared
    /// pool of puffs serves every horse (RanchHoofIK calls Strike as each hoof comes down); the builder makes the
    /// material and puts this on a scene object.
    /// </summary>
    public class RanchHoofDust : MonoBehaviour
    {
        public Material dustMat;

        const int Max = 48;
        const float Life = 1.5f;
        static RanchHoofDust instance;
        Transform[] puff;
        MeshRenderer[] rend;
        float[] age, grow, spin;
        Vector3[] vel;
        int next;
        MaterialPropertyBlock block;
        Color tint = new Color(0.82f, 0.75f, 0.64f, 1f);

        void Awake() { instance = this; }

        /// <summary>A hoof came down at this point; speed is the horse's ground speed in m/s.</summary>
        public static void Strike(Vector3 at, Vector3 forward, float speed)
        {
            if (instance == null || instance.dustMat == null || speed < 2.2f) return;
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - at).sqrMagnitude > 40f * 40f) return;
            if (!Dry(at)) return;
            instance.Emit(at, forward, Mathf.InverseLerp(2.2f, 9f, speed));
        }

        /// <summary>True on bare ground that throws dust: a terrain layer of dirt, sand, gravel or a path under the
        /// hoof, outside winter (snow).</summary>
        internal static bool Dry(Vector3 at)
        {
            if (global::Rider.Seasons.Now == global::Rider.Seasons.Season.Winter) return false;
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                var td = t.terrainData;
                Vector3 p = at - t.transform.position;
                if (p.x < 0f || p.z < 0f || p.x > td.size.x || p.z > td.size.z) continue;
                var layers = td.terrainLayers;
                if (layers == null || layers.Length == 0 || td.alphamapLayers != layers.Length) return false;
                int x = Mathf.Clamp((int)(p.x / td.size.x * td.alphamapWidth), 0, td.alphamapWidth - 1);
                int z = Mathf.Clamp((int)(p.z / td.size.z * td.alphamapHeight), 0, td.alphamapHeight - 1);
                float[,,] w = td.GetAlphamaps(x, z, 1, 1);
                float bare = 0f;
                for (int i = 0; i < layers.Length; i++)
                {
                    string n = layers[i] != null ? layers[i].name.ToLowerInvariant() : "";
                    if (n.Contains("path") || n.Contains("dirt") || n.Contains("sand") || n.Contains("gravel") || n.Contains("track") ||
                        n.Contains("arena") || n.Contains("road") || n.Contains("lane"))
                        bare += w[0, 0, i];
                }
                return bare > 0.45f;
            }
            return false;
        }

        /// <summary>Editor stills: puffs from a few hoof strikes at these points, aged as a second after the first.</summary>
        public static void PoseForStill(RanchHoofDust dust, Vector3[] at, Vector3 forward, Camera cam)
        {
            if (dust == null || dust.dustMat == null) return;
            instance = dust;
            for (int k = 0; k < at.Length; k++)
            {
                dust.Emit(at[k], forward, 1f);
                for (int s = 0; s < 4; s++) dust.Step(0.06f, cam);
            }
        }

        void Make()
        {
            if (puff != null) return;
            block = new MaterialPropertyBlock();
            var mesh = new Mesh { name = "HoofDustQuad" };
            mesh.vertices = new[] { new Vector3(-0.5f, -0.5f, 0f), new Vector3(0.5f, -0.5f, 0f), new Vector3(-0.5f, 0.5f, 0f), new Vector3(0.5f, 0.5f, 0f) };
            mesh.uv = new[] { new Vector2(0f, 0f), new Vector2(1f, 0f), new Vector2(0f, 1f), new Vector2(1f, 1f) };
            mesh.triangles = new[] { 0, 2, 1, 2, 3, 1 };
            mesh.RecalculateNormals();
            mesh.bounds = new Bounds(Vector3.zero, Vector3.one * 2f);
            puff = new Transform[Max]; rend = new MeshRenderer[Max];
            age = new float[Max]; grow = new float[Max]; spin = new float[Max]; vel = new Vector3[Max];
            for (int i = 0; i < Max; i++)
            {
                var g = new GameObject("HoofPuff");
                g.transform.SetParent(transform, false);
                g.AddComponent<MeshFilter>().sharedMesh = mesh;
                var r = g.AddComponent<MeshRenderer>();
                r.sharedMaterial = dustMat;
                r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                r.receiveShadows = false;
                g.SetActive(false);
                puff[i] = g.transform; rend[i] = r; age[i] = Life;
            }
        }

        void Emit(Vector3 at, Vector3 forward, float pace)
        {
            Make();
            int n = pace > 0.5f ? 3 : 2;
            for (int k = 0; k < n; k++)
            {
                int i = next; next = (next + 1) % Max;
                puff[i].position = at + new Vector3(Random.Range(-0.12f, 0.12f), Random.Range(0.02f, 0.1f), Random.Range(-0.12f, 0.12f));
                age[i] = 0f;
                grow[i] = Random.Range(0.6f, 1.1f) * Mathf.Lerp(0.7f, 1.2f, pace);
                spin[i] = Random.Range(0f, 360f);
                // Thrown back and a little up and out by the hoof, faster at a gallop.
                vel[i] = -forward * Random.Range(0.4f, 1.2f) * Mathf.Lerp(0.6f, 1.4f, pace) + Vector3.up * Random.Range(0.15f, 0.45f)
                         + Vector3.Cross(Vector3.up, forward) * Random.Range(-0.3f, 0.3f);
                puff[i].gameObject.SetActive(true);
            }
        }

        void Update() { Step(Time.deltaTime, Camera.main); }

        void Step(float dt, Camera cam)
        {
            if (puff == null) return;
            if (cam == null) cam = Camera.main;
            for (int i = 0; i < Max; i++)
            {
                if (!puff[i].gameObject.activeSelf) continue;
                age[i] += dt;
                if (age[i] >= Life) { puff[i].gameObject.SetActive(false); continue; }
                float u = age[i] / Life;
                puff[i].position += vel[i] * dt;
                vel[i] *= Mathf.Exp(-dt * 2.2f);
                vel[i].y -= 0.05f * dt;
                puff[i].localScale = Vector3.one * Mathf.Lerp(0.25f, 1.1f, Mathf.Sqrt(u)) * grow[i];
                if (cam != null) puff[i].rotation = Quaternion.LookRotation(puff[i].position - cam.transform.position) * Quaternion.Euler(0f, 0f, spin[i]);
                Color c = tint;
                c.a = (u < 0.1f ? u / 0.1f : 1f - (u - 0.1f) / 0.9f) * 0.5f;
                block.SetColor("_BaseColor", c);
                rend[i].SetPropertyBlock(block);
            }
        }
    }
}
