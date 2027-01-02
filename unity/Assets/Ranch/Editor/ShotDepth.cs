using System;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Keeps near things in front of far things in the build's stills (B2261). The build machine draws with OpenGL, whose
    /// depth runs the other way from Metal's, Vulkan's and Direct3D's: with the camera's near plane at 5 to 10 cm and the city
    /// 3.4 km from the middle of the world, two surfaces 30 m away had to stand 15 to 30 cm apart to be drawn in the right
    /// order (under 1 mm on an iPhone). So in build 3766 walls covered the shop windows, doors and ledges set into them, and
    /// the letters on the buses were eaten away. The error shrinks as the near plane moves out, so for each still it is moved
    /// out as far as nothing visible stands in the way, which a small trial picture of only the nearest part tells. The
    /// game's own cameras are not touched, and other graphics systems are left as they are.
    /// </summary>
    public static class ShotDepth
    {
        static readonly float[] Steps = { 4f, 2.5f, 1.5f, 0.8f, 0.4f, 0.2f };
        static RenderTexture small;
        static Texture2D read;
        static Camera held;
        static float was, raised;

        /// <summary>Moves the camera's near plane out for the still about to be drawn. Release puts it back.</summary>
        public static void Steady(Camera cam)
        {
            Release();
            if (cam == null || cam.orthographic || SystemInfo.graphicsDeviceType != GraphicsDeviceType.OpenGLCore) return;
            float near = cam.nearClipPlane, far = cam.farClipPlane;
            int mask = cam.cullingMask;
            var flags = cam.clearFlags;
            var back = cam.backgroundColor;
            var data = cam.GetUniversalAdditionalCameraData();
            bool post = data.renderPostProcessing, shadows = data.renderShadows;
            float to = near;
            try
            {
                cam.clearFlags = CameraClearFlags.SolidColor;
                cam.backgroundColor = Color.magenta;
                data.renderPostProcessing = false;
                data.renderShadows = false;
                cam.cullingMask = 0;
                var empty = Trial(cam);
                cam.cullingMask = mask;
                foreach (float step in Steps)
                {
                    if (step < near * 1.3f) break;
                    cam.farClipPlane = step;
                    if (!Same(empty, Trial(cam))) continue;
                    to = step * 0.97f;
                    break;
                }
            }
            catch (Exception e) { Debug.LogWarning("[Ranch] still depth: near plane left as it was: " + e.Message); to = near; }
            finally
            {
                cam.farClipPlane = far;
                cam.cullingMask = mask;
                cam.clearFlags = flags;
                cam.backgroundColor = back;
                data.renderPostProcessing = post;
                data.renderShadows = shadows;
                // Never write cam.aspect back: that fixes it at the build machine's 4 to 3 window, and every 16 to 9 still
                // was drawn from that and came out a third too wide (B2478).
            }
            if (to <= near) return;
            held = cam; was = near; raised = to;
            cam.nearClipPlane = to;
        }

        /// <summary>Puts the near plane back, unless someone has set it since.</summary>
        public static void Release()
        {
            if (held != null && Mathf.Approximately(held.nearClipPlane, raised)) held.nearClipPlane = was;
            held = null;
        }

        static Color32[] Trial(Camera cam)
        {
            if (small == null) small = new RenderTexture(320, 180, 24, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB) { name = "Still trial", hideFlags = HideFlags.HideAndDontSave };
            if (read == null) read = new Texture2D(320, 180, TextureFormat.RGB24, false) { name = "Still trial readback", hideFlags = HideFlags.HideAndDontSave };
            if (!small.IsCreated()) small.Create();
            var request = new RenderPipeline.StandardRequest { destination = small };
            if (RenderPipeline.SupportsRenderRequest(cam, request)) RenderPipeline.SubmitRenderRequest(cam, request);
            else { var kept = cam.targetTexture; cam.targetTexture = small; cam.Render(); cam.targetTexture = kept; }
            var prev = RenderTexture.active;
            RenderTexture.active = small;
            read.ReadPixels(new Rect(0, 0, 320, 180), 0, 0);
            RenderTexture.active = prev;
            return read.GetPixels32();
        }

        static bool Same(Color32[] a, Color32[] b)
        {
            for (int i = 0; i < a.Length; i++)
                if (Mathf.Abs(a[i].r - b[i].r) > 3 || Mathf.Abs(a[i].g - b[i].g) > 3 || Mathf.Abs(a[i].b - b[i].b) > 3) return false;
            return true;
        }
    }
}
