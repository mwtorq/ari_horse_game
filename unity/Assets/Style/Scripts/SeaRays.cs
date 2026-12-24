using UnityEngine;

namespace Style
{
    /// <summary>Drawn style under the sea (B449): soft shafts of sunlight slant down through the water around the
    /// camera and drift slowly, fading in and out, the way drawn underwater scenes show the sun from above. One
    /// small mesh of a few quads, rebuilt in place each frame; nothing is kept when the camera is out of the sea or
    /// the classic look is on. Same on iOS and Android (no platform code).</summary>
    public class SeaRays : MonoBehaviour
    {
        const int Count = 12;
        const float Near = 9f, Far = 38f, Height = 34f;

        static SeaRays live;
        Mesh mesh, glowMesh;
        GameObject holder, glow;
        readonly Vector3[] glowVerts = new Vector3[4];
        readonly Vector3[] verts = new Vector3[Count * 4];
        readonly Color32[] cols = new Color32[Count * 4];
        readonly Vector3[] at = new Vector3[Count];
        readonly float[] width = new float[Count], born = new float[Count], life = new float[Count];
        bool shown;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Boot()
        {
            var go = new GameObject("SeaRays");
            DontDestroyOnLoad(go);
            go.AddComponent<SeaRays>();
        }

        void Awake() => Init();

        void Init()
        {
            live = this;
            if (mesh != null) return;
            var shader = Resources.Load<Shader>("Style/SeaRay");
            if (shader == null || !shader.isSupported) { enabled = false; live = null; return; }
            mesh = new Mesh { name = "Sea rays" };
            mesh.MarkDynamic();
            var uv = new Vector2[Count * 4];
            var tris = new int[Count * 6];
            for (int i = 0; i < Count; i++)
            {
                uv[i * 4] = new Vector2(0, 0); uv[i * 4 + 1] = new Vector2(1, 0);
                uv[i * 4 + 2] = new Vector2(1, 1); uv[i * 4 + 3] = new Vector2(0, 1);
                tris[i * 6] = i * 4; tris[i * 6 + 1] = i * 4 + 2; tris[i * 6 + 2] = i * 4 + 1;
                tris[i * 6 + 3] = i * 4; tris[i * 6 + 4] = i * 4 + 3; tris[i * 6 + 5] = i * 4 + 2;
            }
            mesh.vertices = verts;
            mesh.uv = uv;
            mesh.colors32 = cols;
            mesh.triangles = tris;
            holder = new GameObject("Sea ray mesh");
            holder.transform.SetParent(transform, false);
            holder.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = holder.AddComponent<MeshRenderer>();
            r.sharedMaterial = new Material(shader) { name = "Style sea rays" };
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            r.receiveShadows = false;
            holder.SetActive(false);
            for (int i = 0; i < Count; i++) born[i] = -100f;

            // The open water behind everything: brighter toward the surface, deeper below (Style/SeaGlow).
            var glowShader = Resources.Load<Shader>("Style/SeaGlow");
            if (glowShader != null && glowShader.isSupported)
            {
                glowMesh = new Mesh { name = "Sea glow" };
                glowMesh.MarkDynamic();
                glowMesh.vertices = glowVerts;
                glowMesh.triangles = new[] { 0, 2, 1, 0, 3, 2 };
                glow = new GameObject("Sea glow mesh");
                glow.transform.SetParent(transform, false);
                glow.AddComponent<MeshFilter>().sharedMesh = glowMesh;
                var g = glow.AddComponent<MeshRenderer>();
                g.sharedMaterial = new Material(glowShader) { name = "Style sea glow" };
                g.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                g.receiveShadows = false;
                glow.SetActive(false);
            }
        }

        /// <summary>True while the camera is in the sea's murk (the sea sets exponential fog; the open air uses linear).</summary>
        static bool Under => RenderSettings.fog && RenderSettings.fogMode != FogMode.Linear;

        void LateUpdate()
        {
            var cam = Camera.main;
            bool on = StyleLook.On && cam != null && Under;
            if (on) Draw(cam, Time.time);
            else if (shown) { holder.SetActive(false); if (glow != null) glow.SetActive(false); shown = false; }
        }

        /// <summary>Places and draws the shafts for a camera at a given time (StyleShots calls this for its stills).</summary>
        public static void Show(Camera cam, float time, bool on)
        {
            if (live == null && on) new GameObject("SeaRays (stills)").AddComponent<SeaRays>().Init();
            if (live == null || live.mesh == null) return;
            if (on)
            {
                live.Draw(cam, time);
                Debug.Log($"[Style] sea rays shown for the stills: {Count}, first at {live.at[0]}, camera at {cam.transform.position}, far {cam.farClipPlane}, backdrop {(live.glow != null && live.glow.activeSelf)}");
            }
            else { live.holder.SetActive(false); if (live.glow != null) live.glow.SetActive(false); live.shown = false; }
        }

        /// <summary>Removes the stills' copy so it is never saved into the scene.</summary>
        public static void Drop()
        {
            if (live == null || Application.isPlaying) return;
            Object.DestroyImmediate(live.mesh);
            if (live.glowMesh != null) Object.DestroyImmediate(live.glowMesh);
            var gr = live.glow != null ? live.glow.GetComponent<MeshRenderer>() : null;
            if (gr != null) Object.DestroyImmediate(gr.sharedMaterial);
            var r = live.holder != null ? live.holder.GetComponent<MeshRenderer>() : null;
            if (r != null) Object.DestroyImmediate(r.sharedMaterial);
            Object.DestroyImmediate(live.gameObject);
            live = null;
        }

        void OnDestroy() { if (live == this) live = null; }

        void Draw(Camera cam, float t)
        {
            var c = cam.transform.position;
            var fwd = cam.transform.forward; fwd.y = 0;
            if (fwd.sqrMagnitude < 0.01f) fwd = Vector3.forward;
            fwd.Normalize();
            var slant = new Vector3(0.22f, 0f, 0.12f);                 // the sun's slope through the water
            for (int i = 0; i < Count; i++)
            {
                var flat = new Vector3(at[i].x - c.x, 0, at[i].z - c.z);
                float age = t - born[i];
                if (age > life[i] || age < 0f || flat.magnitude > Far + 6f || Vector3.Dot(flat.normalized, fwd) < -0.3f)
                {
                    // New shaft somewhere ahead of the camera, so it is seen fading in rather than popping.
                    var rnd = new System.Random(unchecked(i * 7919 + (int)(t * 13f)));
                    float ang = ((float)rnd.NextDouble() - 0.5f) * 2.2f;
                    var dir = Quaternion.Euler(0, ang * Mathf.Rad2Deg, 0) * fwd;
                    float d = Mathf.Lerp(Near, Far, (float)rnd.NextDouble());
                    at[i] = new Vector3(c.x, 0, c.z) + dir * d;
                    width[i] = Mathf.Lerp(2.4f, 6.5f, (float)rnd.NextDouble());
                    life[i] = Mathf.Lerp(8f, 15f, (float)rnd.NextDouble());
                    born[i] = t - (float)rnd.NextDouble() * (life[i] * 0.5f);
                    if (t < 1f || age < 0f) born[i] = t - life[i] * (float)rnd.NextDouble();   // first frame: some already up
                    age = t - born[i];
                }
                float k = age / life[i];
                float fade = Mathf.Sin(Mathf.PI * Mathf.Clamp01(k));                   // in and out over its life
                float sway = Mathf.Sin(t * 0.35f + i * 1.7f) * 0.6f;
                var baseAt = new Vector3(at[i].x + sway, c.y - 10f, at[i].z);
                var topAt = baseAt + Vector3.up * Height + slant * Height;
                var side = Vector3.Cross(Vector3.up, (baseAt - c)).normalized * (width[i] * 0.5f);
                verts[i * 4] = baseAt - side * 1.35f; verts[i * 4 + 1] = baseAt + side * 1.35f;    // wider low down
                verts[i * 4 + 2] = topAt + side; verts[i * 4 + 3] = topAt - side;
                byte a = (byte)(Mathf.Clamp01(fade) * 255f);
                for (int v = 0; v < 4; v++) cols[i * 4 + v] = new Color32(255, 255, 255, a);
            }
            mesh.vertices = verts;
            mesh.colors32 = cols;
            mesh.RecalculateBounds();
            if (glowMesh != null)
            {
                // One quad just inside the far plane that fills the view.
                var tr = cam.transform;
                float d = Mathf.Min(cam.farClipPlane * 0.9f, 240f);              // nearer than any sea-sized shell around the city
                float hh = d * Mathf.Tan(cam.fieldOfView * 0.5f * Mathf.Deg2Rad) * 1.25f, hw = hh * Mathf.Max(cam.aspect, 0.3f);
                var mid = c + tr.forward * d;
                glowVerts[0] = mid - tr.right * hw - tr.up * hh; glowVerts[1] = mid + tr.right * hw - tr.up * hh;
                glowVerts[2] = mid + tr.right * hw + tr.up * hh; glowVerts[3] = mid - tr.right * hw + tr.up * hh;
                glowMesh.vertices = glowVerts;
                glowMesh.RecalculateBounds();
                if (!glow.activeSelf) glow.SetActive(true);
            }
            if (!shown) { holder.SetActive(true); shown = true; }
        }
    }
}
