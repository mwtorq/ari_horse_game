using UnityEngine;
using UnityEngine.Rendering;

namespace Ranch
{
    /// <summary>The swimmer's shadow on the bottom (B1673): faint and blurred, as light through moving water makes it, and lying
    /// along the swimmer's own trunk, arms and legs. The body is thrown down the way the sun's light bends into the water, and one flat
    /// piece draws its blurred outline (Style/SwimShadow); wider and fainter the higher the swimmer is. The sharp shadow is off meanwhile.
    /// Same on iOS and Android (no platform code).</summary>
    public class SwimShadow
    {
        const int Parts = 10;
        const float Deepest = 14f, Darkest = 0.4f;

        /// <summary>The build's "before" stills: the sharp shadow as it was.</summary>
        public static bool off;

        static readonly RaycastHit[] hits = new RaycastHit[16];
        static readonly int BarId = Shader.PropertyToID("_Bar"), BlurId = Shader.PropertyToID("_Blur");
        readonly Vector4[] bars = new Vector4[Parts], blurs = new Vector4[Parts];
        readonly Vector3[] verts = new Vector3[4];
        readonly Vector2[] uv = new Vector2[4];
        Material mat;
        Mesh mesh;
        GameObject holder;
        Transform body;
        Renderer[] own;
        ShadowCastingMode[] was;
        float looked;
        int used;
        Vector3 floor, normal, east, north, down;       // the bottom under the swimmer, two ways along it, and the way the light goes
        Vector2 low, top;
        float dark;

        bool Make()
        {
            if (holder != null) return true;
            var shader = Resources.Load<Shader>("Style/SwimShadow");
            if (shader == null || !shader.isSupported) return false;
            mesh = new Mesh { name = "Swimmer's shadow", hideFlags = HideFlags.DontSave };
            mesh.MarkDynamic();
            mesh.vertices = verts; mesh.uv = uv; mesh.triangles = new[] { 0, 2, 1, 0, 3, 2 };
            holder = new GameObject("Swimmer's shadow") { hideFlags = HideFlags.DontSaveInEditor | HideFlags.DontSaveInBuild };
            holder.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = holder.AddComponent<MeshRenderer>();
            mat = new Material(shader) { name = "Swimmer's shadow", hideFlags = HideFlags.DontSave, renderQueue = 2900 };       // before the water's top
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
            low = Vector2.one * float.MaxValue; top = -low;
            east = Vector3.ProjectOnPlane(Vector3.right, normal).normalized; north = Vector3.Cross(east, normal);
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
            Vector2 from = Drop(a), to = Drop(b);
            float soft = 0.06f + 0.08f * high;
            bars[used] = new Vector4(from.x, from.y, to.x, to.y);
            blurs[used] = new Vector4(thick, soft, dark * Mathf.Sqrt(thick * 1.6f / (thick + soft)) * Mathf.Clamp01(1.15f - high / Deepest * 1.5f), 0f);
            low = Vector2.Min(low, Vector2.Min(from, to) - Vector2.one * (thick + soft + 0.03f));
            top = Vector2.Max(top, Vector2.Max(from, to) + Vector2.one * (thick + soft + 0.03f));
            used++;
        }

        /// <summary>Where the light past this point meets the bottom, in meters along it from the point under the swimmer.</summary>
        Vector2 Drop(Vector3 p)
        {
            float to = Vector3.Dot(floor - p, normal) / Mathf.Min(-0.2f, Vector3.Dot(down, normal));
            p += down * Mathf.Max(0f, to) - floor;
            return new Vector2(Vector3.Dot(p, east), Vector3.Dot(p, north));
        }

        public void End()
        {
            for (int i = used; i < Parts; i++) { bars[i] = Vector4.zero; blurs[i] = new Vector4(0f, 0.01f, 0f, 0f); }
            uv[0] = low; uv[1] = new Vector2(top.x, low.y); uv[2] = top; uv[3] = new Vector2(low.x, top.y);
            for (int k = 0; k < 4; k++) verts[k] = floor + east * uv[k].x + north * uv[k].y + normal * 0.03f;
            mesh.vertices = verts; mesh.uv = uv;
            mesh.RecalculateBounds();
            mat.SetVectorArray(BarId, bars); mat.SetVectorArray(BlurId, blurs);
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
