using Ranch;
using UnityEngine;

namespace Rider
{
    /// <summary>
    /// Winter tracks (B436): while it is winter, the rider on foot and the horse being ridden leave prints in
    /// snowy ground (the grass layers that Seasons covers with snow, and the tundra's snow). A fixed pool of
    /// small flat prints, reused oldest first, each fading out in a few seconds, so it costs the same on the
    /// 3 GB iPad as anywhere. Seasons adds this to the player.
    /// </summary>
    public class SnowTracks : MonoBehaviour
    {
        public const string MaterialResource = "SnowPrint";
        const int Pool = 40;
        const float Life = 7f;                  // seconds until a print has faded away
        const float FootStep = 0.7f, HoofStep = 1.0f;
        static readonly int BaseColor = Shader.PropertyToID("_BaseColor");
        static readonly Color Print = new Color(0.56f, 0.6f, 0.7f, 0.6f);

        RanchPlayer player;
        Transform[] prints;
        Renderer[] rends;
        float[] born;
        int next;
        Vector3 last;
        bool left, have;
        float checkAt;
        bool snowy;
        MaterialPropertyBlock block;

        void Start() { player = GetComponent<RanchPlayer>(); }

        void Build()
        {
            var mat = Resources.Load<Material>(MaterialResource);
            if (mat == null) mat = MakeMaterial();
            if (mat == null) { enabled = false; return; }
            var mesh = Quad();
            prints = new Transform[Pool]; rends = new Renderer[Pool]; born = new float[Pool];
            var root = new GameObject("Snow tracks").transform;
            for (int i = 0; i < Pool; i++)
            {
                var go = new GameObject("Print");
                go.transform.SetParent(root, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var r = go.AddComponent<MeshRenderer>();
                r.sharedMaterial = mat;
                r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                r.receiveShadows = false;
                go.SetActive(false);
                prints[i] = go.transform; rends[i] = r; born[i] = -99f;
            }
            block = new MaterialPropertyBlock();
        }

        /// <summary>A soft oval print, transparent URP Unlit. HeadwearBake saves one into Resources before a
        /// build, so the device keeps its shader variant; this is the editor fallback.</summary>
        public static Material MakeMaterial()
        {
            var sh = Shader.Find("Universal Render Pipeline/Unlit");
            if (sh == null) return null;
            var m = new Material(sh) { name = MaterialResource };
            const int n = 32;
            var tex = new Texture2D(n, n, TextureFormat.RGBA32, true) { name = "SnowPrintMask", wrapMode = TextureWrapMode.Clamp };
            for (int y = 0; y < n; y++)
                for (int x = 0; x < n; x++)
                {
                    float u = (x + 0.5f) / n * 2 - 1, v = (y + 0.5f) / n * 2 - 1;
                    float d = Mathf.Sqrt(u * u + v * v);
                    tex.SetPixel(x, y, new Color(1, 1, 1, Mathf.Clamp01((1f - d) * 2.5f)));
                }
            tex.Apply();
            m.SetTexture("_BaseMap", tex);
            m.SetColor(BaseColor, Print);
            m.SetFloat("_Surface", 1f);
            m.SetFloat("_Blend", 0f);
            m.SetFloat("_SrcBlend", (float)UnityEngine.Rendering.BlendMode.SrcAlpha);
            m.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
            m.SetFloat("_ZWrite", 0f);
            m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
            m.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent;
            return m;
        }

        static Mesh Quad()
        {
            var m = new Mesh { name = "SnowPrint" };
            m.vertices = new[] { new Vector3(-0.5f, 0, -0.5f), new Vector3(0.5f, 0, -0.5f), new Vector3(0.5f, 0, 0.5f), new Vector3(-0.5f, 0, 0.5f) };
            m.uv = new[] { new Vector2(0, 0), new Vector2(1, 0), new Vector2(1, 1), new Vector2(0, 1) };
            m.triangles = new[] { 0, 2, 1, 0, 3, 2 };
            m.RecalculateNormals();
            m.RecalculateBounds();
            return m;
        }

        /// <summary>True where the ground under p is mostly a snowy layer: in winter the grass layers, and snow
        /// layers in any season.</summary>
        static bool SnowyAt(Vector3 p, bool winter)
        {
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null || !t.enabled) continue;
                var td = t.terrainData; var o = t.transform.position; var s = td.size;
                float u = (p.x - o.x) / s.x, v = (p.z - o.z) / s.z;
                if (u < 0 || u > 1 || v < 0 || v > 1) continue;
                int x = Mathf.Clamp((int)(u * td.alphamapWidth), 0, td.alphamapWidth - 1);
                int y = Mathf.Clamp((int)(v * td.alphamapHeight), 0, td.alphamapHeight - 1);
                var a = td.GetAlphamaps(x, y, 1, 1);
                var layers = td.terrainLayers;
                float snow = 0;
                for (int i = 0; i < a.GetLength(2) && i < layers.Length; i++)
                {
                    if (layers[i] == null) continue;
                    string n = layers[i].name.ToLowerInvariant();
                    if (n.Contains("snow") || (winter && (n == "layer_grass" || n == "layer_dry" || n == "grass" || n == "meadow" || n == "forest")))
                        snow += a[0, 0, i];
                }
                return snow > 0.5f;
            }
            return false;
        }

        void Update()
        {
            if (player == null) return;
            bool winter = Seasons.Now == Seasons.Season.Winter;
            var mount = player.Mount;
            Transform who = mount != null ? mount.transform : transform;
            Vector3 at = who.position;
            if (Time.time >= checkAt)
            {
                checkAt = Time.time + 0.4f;
                snowy = SnowyAt(at, winter);
            }
            if (prints != null) Fade();
            if (!snowy) { have = false; return; }
            if (!have) { last = at; have = true; return; }
            float step = mount != null ? HoofStep : FootStep;
            Vector3 d = at - last; d.y = 0;
            if (d.sqrMagnitude < step * step) return;
            if (prints == null) { Build(); if (prints == null) return; }
            last = at;
            Vector3 fwd = d.normalized, side = Vector3.Cross(Vector3.up, fwd);
            left = !left;
            if (mount != null)
            {
                // a horse leaves its prints in pairs, front and hind on one side, then the other
                float sx = left ? -0.16f : 0.16f;
                Place(at + side * sx + fwd * 0.75f, fwd, 0.17f, 0.2f);
                Place(at + side * sx - fwd * 0.7f, fwd, 0.17f, 0.2f);
            }
            else Place(at + side * (left ? -0.11f : 0.11f), fwd, 0.11f, 0.28f);
        }

        void Place(Vector3 p, Vector3 fwd, float w, float l)
        {
            if (!Physics.Raycast(p + Vector3.up * 1.5f, Vector3.down, out var hit, 4f, ~0, QueryTriggerInteraction.Ignore)) return;
            if (hit.collider.GetComponent<TerrainCollider>() == null) return;     // only on the ground itself
            var t = prints[next];
            born[next] = Time.time;
            next = (next + 1) % Pool;
            t.position = hit.point + hit.normal * 0.02f;
            t.rotation = Quaternion.LookRotation(Vector3.ProjectOnPlane(fwd, hit.normal), hit.normal);
            t.localScale = new Vector3(w, 1, l);
            t.gameObject.SetActive(true);
        }

        void Fade()
        {
            for (int i = 0; i < Pool; i++)
            {
                if (!prints[i].gameObject.activeSelf) continue;
                float age = (Time.time - born[i]) / Life;
                if (age >= 1f) { prints[i].gameObject.SetActive(false); continue; }
                var c = Print; c.a *= 1f - age * age;
                block.SetColor(BaseColor, c);
                rends[i].SetPropertyBlock(block);
            }
        }
    }
}
