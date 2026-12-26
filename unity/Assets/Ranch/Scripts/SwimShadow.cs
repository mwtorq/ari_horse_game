using UnityEngine;
using UnityEngine.Rendering;

namespace Ranch
{
    /// <summary>The swimmer's shadow on the bottom (B1673): faint and blurred, as light through moving water makes it, and lying
    /// along the swimmer's own trunk, arms and legs. One soft spot for each part of the body, thrown down the way the sun's
    /// light bends into the water; wider and fainter the higher the swimmer is. The sharp shadow is off meanwhile.
    /// Same on iOS and Android (no platform code).</summary>
    public class SwimShadow
    {
        const int Parts = 10;
        const float Deepest = 14f, Darkest = 0.4f;

        /// <summary>The build's "before" stills: the sharp shadow as it was.</summary>
        public static bool off;

        static readonly RaycastHit[] hits = new RaycastHit[16];
        readonly Vector3[] verts = new Vector3[Parts * 4];
        readonly Color[] cols = new Color[Parts * 4];
        Mesh mesh;
        GameObject holder;
        Transform body;
        Renderer[] own;
        ShadowCastingMode[] was;
        float looked;
        int used;
        Vector3 floor, normal, down;       // the bottom under the swimmer, and the way the light goes
        float dark;

        bool Make()
        {
            if (holder != null) return true;
            var shader = Resources.Load<Shader>("Style/SnowPrint");
            if (shader == null || !shader.isSupported) return false;
            var uv = new Vector2[Parts * 4];
            var tris = new int[Parts * 6];
            for (int i = 0; i < Parts; i++)
            {
                uv[i * 4] = new Vector2(0f, 0f); uv[i * 4 + 1] = new Vector2(1f, 0f); uv[i * 4 + 2] = new Vector2(1f, 1f); uv[i * 4 + 3] = new Vector2(0f, 1f);
                tris[i * 6] = i * 4; tris[i * 6 + 1] = i * 4 + 2; tris[i * 6 + 2] = i * 4 + 1;
                tris[i * 6 + 3] = i * 4; tris[i * 6 + 4] = i * 4 + 3; tris[i * 6 + 5] = i * 4 + 2;
            }
            mesh = new Mesh { name = "Swimmer's shadow", hideFlags = HideFlags.DontSave };
            mesh.MarkDynamic();
            mesh.vertices = verts; mesh.uv = uv; mesh.colors = cols; mesh.triangles = tris;
            holder = new GameObject("Swimmer's shadow") { hideFlags = HideFlags.DontSaveInEditor | HideFlags.DontSaveInBuild };
            holder.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = holder.AddComponent<MeshRenderer>();
            var mat = new Material(shader) { name = "Swimmer's shadow", hideFlags = HideFlags.DontSave, renderQueue = 2900 };    // before the water's top
            mat.SetColor("_Color", new Color(0.01f, 0.05f, 0.07f, 1f));
            mat.SetFloat("_Soft", 1f);
            r.sharedMaterial = mat;
            r.shadowCastingMode = ShadowCastingMode.Off;
            r.receiveShadows = false;
            return true;
        }

        /// <summary>Starts a frame: finds the bottom under the swimmer. False when there is none near enough to show a shadow.</summary>
        public bool Begin(Transform figure, Vector3 chest, float weight)
        {
            if (off || weight < 0.5f || !Make()) { Stop(); return false; }
            Soften(figure);
            int n = Physics.RaycastNonAlloc(chest, Vector3.down, hits, Deepest, ~0, QueryTriggerInteraction.Ignore);
            float near = float.MaxValue;
            for (int i = 0; i < n; i++)
            {
                var h = hits[i];
                if (h.distance >= near || h.collider is CharacterController || h.normal.y < 0.5f) continue;
                if (h.transform.IsChildOf(figure)) continue;
                near = h.distance; floor = h.point; normal = h.normal;
            }
            used = 0;
            var sun = RenderSettings.sun;
            Vector3 light = sun != null ? sun.transform.forward : Vector3.down;
            // Light bends down steeply as it goes into water: never more than 49 degrees from straight down.
            Vector3 flat = new Vector3(light.x, 0f, light.z) / 1.33f;
            down = light.y < 0f ? new Vector3(flat.x, -Mathf.Sqrt(Mathf.Max(0.1f, 1f - flat.sqrMagnitude)), flat.z).normalized : Vector3.down;
            dark = near > Deepest ? 0f : Darkest * Mathf.Clamp01((weight - 0.5f) * 2f) * (sun != null ? Mathf.Clamp01(sun.intensity) : 1f);
            if (dark < 0.01f) { holder.SetActive(false); return false; }
            return true;
        }

        /// <summary>One part of the body, from a to b and `thick` to each side.</summary>
        public void Part(Vector3 a, Vector3 b, float thick)
        {
            if (used >= Parts) return;
            float high = Mathf.Max(0f, Vector3.Dot((a + b) / 2f - floor, normal));
            a = Drop(a); b = Drop(b);
            float soft = 0.05f + 0.07f * high;
            Vector3 along = b - a; float len = along.magnitude;
            along = len > 0.01f ? along / len : Vector3.ProjectOnPlane(Vector3.forward, normal).normalized;
            Vector3 across = Vector3.Cross(normal, along) * (thick + soft);
            // The spot fades out toward its rim, so it reaches past the ends of the part.
            Vector3 end = along * (len * 0.12f + soft + thick * 0.5f);
            int v = used * 4;
            verts[v] = a - end - across; verts[v + 1] = b + end - across; verts[v + 2] = b + end + across; verts[v + 3] = a - end + across;
            var c = new Color(1f, 1f, 1f, dark * Mathf.Sqrt(thick / (thick + soft)) * Mathf.Clamp01(1.15f - high / Deepest * 1.5f));
            for (int k = 0; k < 4; k++) cols[v + k] = c;
            used++;
        }

        Vector3 Drop(Vector3 p)
        {
            float to = Vector3.Dot(floor - p, normal) / Mathf.Min(-0.2f, Vector3.Dot(down, normal));
            return p + down * Mathf.Max(0f, to) + normal * 0.03f;
        }

        public void End()
        {
            for (int v = used * 4; v < verts.Length; v++) { verts[v] = floor; cols[v] = Color.clear; }
            mesh.vertices = verts; mesh.colors = cols;
            mesh.RecalculateBounds();
            holder.SetActive(true);
        }

        /// <summary>The body's sharp shadow off; looked over again now and then, since hats and dive gear come and go.</summary>
        void Soften(Transform figure)
        {
            if (body == figure && Time.unscaledTime - looked < 1f) return;
            Sharpen();
            body = figure; looked = Time.unscaledTime;
            own = figure.GetComponentsInChildren<Renderer>(true);
            was = new ShadowCastingMode[own.Length];
            for (int i = 0; i < own.Length; i++) { was[i] = own[i].shadowCastingMode; own[i].shadowCastingMode = ShadowCastingMode.Off; }
        }

        void Sharpen()
        {
            if (own != null) for (int i = 0; i < own.Length; i++) if (own[i] != null) own[i].shadowCastingMode = was[i];
            own = null; body = null;
        }

        /// <summary>Out of the water: the shadow is an ordinary one again.</summary>
        public void Stop()
        {
            if (body != null) Sharpen();
            if (holder != null && holder.activeSelf) holder.SetActive(false);
        }
    }
}
