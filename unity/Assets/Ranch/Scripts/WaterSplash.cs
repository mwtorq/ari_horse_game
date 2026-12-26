using UnityEngine;

namespace Ranch
{
    /// <summary>The splash where a diver goes in (B1677): drops thrown up and falling back, and foam spreading on the water.
    /// One small mesh, gone after a second and a half. Same on iOS and Android (no platform code).</summary>
    public class WaterSplash : MonoBehaviour
    {
        const int Drops = 34, Foam = 10, Count = Drops + Foam;
        const float Life = 1.5f, Gravity = 9.8f;

        readonly Vector3[] verts = new Vector3[Count * 4], from = new Vector3[Count], speed = new Vector3[Count];
        readonly Color[] cols = new Color[Count * 4];
        readonly float[] size = new float[Count];
        Mesh mesh;
        Material mat;
        float water, clock;

        /// <summary>At a spot on the water's top; `going` is the way the diver was going.</summary>
        public static void At(Vector3 spot, Vector3 going, float strength)
        {
            var shader = Resources.Load<Shader>("Style/SnowPrint");
            if (shader == null || !shader.isSupported) return;
            var go = new GameObject("Splash");
            go.AddComponent<WaterSplash>().Begin(shader, spot, going, strength);
        }

        void Begin(Shader shader, Vector3 spot, Vector3 going, float strength)
        {
            water = spot.y;
            for (int i = 0; i < Count; i++)
            {
                float a = Random.value * Mathf.PI * 2f;
                Vector3 round = new Vector3(Mathf.Cos(a), 0f, Mathf.Sin(a));
                bool foam = i >= Drops;
                from[i] = spot + round * Random.Range(0.05f, 0.28f);
                speed[i] = foam ? round * Random.Range(0.3f, 0.75f) * strength : (round * Random.Range(0.3f, 1.3f) + going * 0.15f + Vector3.up * Random.Range(1.4f, 3.9f)) * strength;
                size[i] = foam ? Random.Range(0.16f, 0.3f) : Random.Range(0.02f, 0.055f);
            }
            var uv = new Vector2[Count * 4];
            var tris = new int[Count * 6];
            for (int i = 0; i < Count; i++)
            {
                uv[i * 4 + 1] = new Vector2(1f, 0f); uv[i * 4 + 2] = Vector2.one; uv[i * 4 + 3] = new Vector2(0f, 1f);
                tris[i * 6] = i * 4; tris[i * 6 + 1] = i * 4 + 1; tris[i * 6 + 2] = i * 4 + 2;
                tris[i * 6 + 3] = i * 4; tris[i * 6 + 4] = i * 4 + 2; tris[i * 6 + 5] = i * 4 + 3;
            }
            mesh = new Mesh { name = "Splash" };
            mesh.MarkDynamic();
            mesh.vertices = verts; mesh.uv = uv; mesh.colors = cols; mesh.triangles = tris;
            mesh.bounds = new Bounds(spot, Vector3.one * 12f);
            gameObject.AddComponent<MeshFilter>().sharedMesh = mesh;
            mat = new Material(shader) { name = "Splash" };
            mat.SetColor("_Color", new Color(0.93f, 0.97f, 1f, 1f));
            mat.SetFloat("_Soft", 0.8f);
            var r = gameObject.AddComponent<MeshRenderer>();
            r.sharedMaterial = mat;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            r.receiveShadows = false;
        }

        void LateUpdate()
        {
            clock += Time.deltaTime;
            var cam = Camera.main;
            if (clock > Life || cam == null) { Destroy(gameObject); return; }
            Vector3 x = cam.transform.right, y = cam.transform.up;
            for (int i = 0; i < Count; i++)
            {
                bool foam = i >= Drops;
                Vector3 p; float s, a;
                if (foam)
                {
                    float out01 = 1f - Mathf.Exp(-3f * clock);
                    p = from[i] + speed[i] * out01; p.y = water + 0.03f;
                    s = size[i] * (0.5f + out01); a = 0.5f * Mathf.Clamp01(clock * 8f) * (1f - clock / Life);
                }
                else
                {
                    p = from[i] + speed[i] * clock + Vector3.down * (Gravity * clock * clock / 2f);
                    s = size[i]; a = p.y > water ? 0.8f : 0f;
                }
                Vector3 u = (foam ? Vector3.right : x) * s, v = (foam ? Vector3.forward : y) * (foam ? s : s * 1.5f);
                int k = i * 4;
                verts[k] = p - u - v; verts[k + 1] = p + u - v; verts[k + 2] = p + u + v; verts[k + 3] = p - u + v;
                var c = new Color(1f, 1f, 1f, a);
                for (int j = 0; j < 4; j++) cols[k + j] = c;
            }
            mesh.vertices = verts; mesh.colors = cols;
        }

        void OnDestroy() { if (mesh != null) Destroy(mesh); if (mat != null) Destroy(mat); }
    }
}
