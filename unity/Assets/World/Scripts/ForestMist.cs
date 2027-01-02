using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;

namespace World
{
    /// <summary>Damp air under a thick pine wood (B2228). In the Dark Forest every trunk and bough stood equally clear, so
    /// near and far lay on each other like one curtain (build 3765, 72%). Under thick pines the haze now starts a few steps
    /// away, in the gray-green of light that came down through needles, and each row of trunks fades behind the one before.
    /// It is the game's own haze, nearer and darker: nothing more to draw. It is set as a camera starts to draw and put back
    /// when it is done, so the clock, the seasons, the bright look and the sea never see it changed. The scene build writes
    /// how thick the pines stand (WorldBuilder.BuildMist).</summary>
    [ExecuteAlways]                                     // in the build's stills too
    public class ForestMist : MonoBehaviour
    {
        /// <summary>Half the world's width, and how many squares of the map lie side by side.</summary>
        public float half = 4500f;
        public int across;
        /// <summary>How thick the pines stand in each square, 0 to 255, by z and then x.</summary>
        [HideInInspector] public byte[] thick;

        const float From = 7f, To = 175f;                       // the haze under thick pines, in meters
        const float RoofLow = 11f, RoofHigh = 20f;              // over the ground: under the boughs, and out on top of them
        static readonly Color UnderHue = new Color(0.50f, 0.53f, 0.43f);        // of the open air's haze

        readonly List<Terrain> lands = new List<Terrain>();
        Camera last;
        float lastAmount, nextLook;
        bool set;
        Color color;
        float start, end;

        void OnEnable()
        {
            RenderPipelineManager.beginCameraRendering += Begin;
            RenderPipelineManager.endCameraRendering += End;
        }

        void OnDisable()
        {
            RenderPipelineManager.beginCameraRendering -= Begin;
            RenderPipelineManager.endCameraRendering -= End;
            PutBack();
        }

        void Begin(ScriptableRenderContext context, Camera cam)
        {
            PutBack();
            if (cam.cameraType != CameraType.Game || !RenderSettings.fog || RenderSettings.fogMode != FogMode.Linear) return;
            float a = Amount(cam);
            if (a < 0.01f) return;
            color = RenderSettings.fogColor;
            start = RenderSettings.fogStartDistance;
            end = RenderSettings.fogEndDistance;
            set = true;
            RenderSettings.fogColor = Color.Lerp(color, new Color(color.r * UnderHue.r, color.g * UnderHue.g, color.b * UnderHue.b, color.a), a);
            // by parts, not by meters: halfway in, the haze is well on its way and the change is even as you ride in
            RenderSettings.fogStartDistance = Mathf.Min(start, Mathf.Exp(Mathf.Lerp(Mathf.Log(Mathf.Max(1f, start)), Mathf.Log(From), a)));
            RenderSettings.fogEndDistance = Mathf.Min(end, Mathf.Exp(Mathf.Lerp(Mathf.Log(Mathf.Max(2f, end)), Mathf.Log(To), a)));
        }

        void End(ScriptableRenderContext context, Camera cam) => PutBack();

        void PutBack()
        {
            if (!set) return;
            set = false;
            RenderSettings.fogColor = color;
            RenderSettings.fogStartDistance = start;
            RenderSettings.fogEndDistance = end;
        }

        /// <summary>How deep under thick pines a spot is, 0 to 1. The day clock lifts the shade there by it (RanchClock.WoodDay).</summary>
        public float Under(Vector3 p)
        {
            float pines = Thick(p.x, p.z);
            return pines <= 0f ? 0f : pines * UnderRoof(p);
        }

        float Amount(Camera cam)
        {
            Vector3 p = cam.transform.position;
            float pines = Thick(p.x, p.z);
            if (pines <= 0f) { last = null; return 0f; }
            if (!Application.isPlaying) return pines * UnderRoof(p);
            if (cam != last || Time.unscaledTime >= nextLook)           // the ground is looked up five times a second, not every frame
            {
                float want = pines * UnderRoof(p);
                lastAmount = cam == last ? Mathf.MoveTowards(lastAmount, want, 0.12f) : want;      // no step when a slope lifts you
                last = cam;
                nextLook = Time.unscaledTime + 0.2f;
            }
            return lastAmount;
        }

        float Thick(float x, float z)
        {
            if (thick == null || across < 2 || thick.Length != across * across) return 0f;
            float fx = (x + half) / (2f * half) * across - 0.5f, fz = (z + half) / (2f * half) * across - 0.5f;
            int c = Mathf.FloorToInt(fx), r = Mathf.FloorToInt(fz);
            if (c < 0 || r < 0 || c >= across - 1 || r >= across - 1) return 0f;
            int k = r * across + c;
            float a = Mathf.Lerp(thick[k], thick[k + 1], fx - c), b = Mathf.Lerp(thick[k + across], thick[k + across + 1], fx - c);
            return Mathf.Lerp(a, b, fz - r) / 255f;
        }

        float UnderRoof(Vector3 p)
        {
            Terrain.GetActiveTerrains(lands);
            foreach (var t in lands)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 o = t.transform.position, s = t.terrainData.size;
                if (p.x < o.x || p.z < o.z || p.x > o.x + s.x || p.z > o.z + s.z) continue;
                float up = p.y - o.y - t.SampleHeight(p);
                return up < -4f ? 0f : 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(RoofLow, RoofHigh, up));      // not in a cave
            }
            return 0f;
        }
    }
}
