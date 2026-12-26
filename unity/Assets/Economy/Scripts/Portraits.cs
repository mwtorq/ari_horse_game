using System.Collections;
using System.Collections.Generic;
using Backlog;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// Small pictures of horses for the shop screens (backlog B424, B425, B426): Rosa's horses for sale, Juan's
    /// studs and your own mares and stallions on the breeding screen. A picture is made once, when first asked
    /// for: a bare copy of the horse (RosaPen.MakeDisplay) is stood far out of sight on its own layer, a camera
    /// that sees only that layer photographs it into a 256-pixel texture over two frames, and the copy and the
    /// camera are removed again. Pictures are kept for the session (at most 24; the oldest are dropped).
    /// Ask with For(...); it returns null until the picture is ready, so screens just draw it when it is there.
    /// </summary>
    public class Portraits : MonoBehaviour
    {
        const int Size = 256, Keep = 24, Layer = 31;
        static readonly Vector3 Studio = new Vector3(6000f, 2500f, 6000f);       // beyond every camera's far plane

        static Portraits instance;
        readonly Dictionary<string, RenderTexture> done = new Dictionary<string, RenderTexture>();
        readonly List<string> order = new List<string>();
        readonly Queue<(string key, RanchHorse src, int coat)> queue = new Queue<(string, RanchHorse, int)>();
        readonly HashSet<string> asked = new HashSet<string>();
        bool busy;

        static Portraits Get()
        {
            if (instance != null) return instance;
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null) return null;
            instance = p.GetComponent<Portraits>();
            if (instance == null) instance = p.gameObject.AddComponent<Portraits>();
            return instance;
        }

        /// <summary>A horse of this breed in this coat (a herd horse stands in for it).</summary>
        public static Texture For(string breed, int coat)
        {
            var me = Get();
            if (me == null || string.IsNullOrEmpty(breed)) return null;
            string key = breed + "|" + coat;
            if (me.done.TryGetValue(key, out var t) && t != null) return t;
            if (me.asked.Add(key))
            {
                var src = HorseDealer.Template(breed);
                if (src != null) me.queue.Enqueue((key, src, coat));
            }
            return null;
        }

        /// <summary>One of your own horses, as it looks now.</summary>
        public static Texture For(RanchHorse horse)
        {
            var me = Get();
            if (me == null || horse == null) return null;
            string key = "own|" + horse.gameObject.name + "|" + horse.coatIndex;
            if (me.done.TryGetValue(key, out var t) && t != null) return t;
            if (me.asked.Add(key)) me.queue.Enqueue((key, horse, horse.coatIndex));
            return null;
        }

        /// <summary>Draws the picture in a square, or a dim square while it is still being made.</summary>
        public static void Draw(Rect r, Texture t)
        {
            GUI.color = new Color(1f, 1f, 1f, 0.12f);
            Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
            GUI.color = Color.white;
            if (t != null) Ranch.RanchHud.Shape(r, t, ScaleMode.ScaleToFit);
        }

        void Update()
        {
            if (!busy && queue.Count > 0) StartCoroutine(Shoot(queue.Dequeue()));
        }

        IEnumerator Shoot((string key, RanchHorse src, int coat) job)
        {
            busy = true;
            GameObject stand = null, horse = null, camGo = null, lightGo = null;
            RenderTexture rt = null;
            if (job.src != null)
            {
                stand = new GameObject("PortraitStand");
                var slot = new GameObject("Slot").transform;
                slot.SetParent(stand.transform, false);
                stand.transform.position = Studio;
                horse = RosaPen.MakeDisplay(job.src, job.coat, slot, "PortraitHorse");
            }
            if (horse != null)
            {
                foreach (var t in horse.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = Layer;
                foreach (var a in horse.GetComponentsInChildren<Animator>(true)) a.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                foreach (var s in horse.GetComponentsInChildren<SkinnedMeshRenderer>(true)) s.updateWhenOffscreen = true;      // true bounds to frame the picture by
                // Three-quarter view from the front left, the whole horse in the square.
                camGo = new GameObject("PortraitCamera");
                camGo.transform.position = Studio + new Vector3(3.9f, 1.55f, 3.3f);
                camGo.transform.LookAt(Studio + new Vector3(0f, 1.02f, 0.1f));
                var cam = camGo.AddComponent<Camera>();
                cam.clearFlags = CameraClearFlags.SolidColor;
                cam.backgroundColor = new Color(0.30f, 0.34f, 0.30f);
                cam.cullingMask = 1 << Layer;
                cam.fieldOfView = 30f;
                cam.nearClipPlane = 0.3f;
                cam.farClipPlane = 30f;
                cam.allowHDR = false;
                cam.depth = -50f;
                rt = new RenderTexture(Size, Size, 16) { name = "Portrait " + job.key, antiAliasing = 2 };
                cam.targetTexture = rt;
                // Its own lamp, so a picture taken at night is not black.
                lightGo = new GameObject("PortraitLight");
                lightGo.transform.rotation = Quaternion.LookRotation(new Vector3(-0.6f, -0.55f, -0.6f));
                var l = lightGo.AddComponent<Light>();
                l.type = LightType.Directional;
                l.intensity = 0.8f;
                l.cullingMask = 1 << Layer;
                l.shadows = LightShadows.None;
                yield return null;
                // Frame the horse by its size, so a big breed (the Dutch Warmblood, user Dec 24: "too big - doesn't
                // fit in picture") or a small pony fills the square the same way; same three-quarter view as before.
                bool any = false;
                var bb = new Bounds();
                foreach (var r in horse.GetComponentsInChildren<Renderer>())
                {
                    if (!r.enabled || !r.gameObject.activeInHierarchy) continue;      // hidden tack
                    if (!any) { bb = r.bounds; any = true; } else bb.Encapsulate(r.bounds);
                }
                if (any)
                {
                    float rad = Mathf.Max(0.3f, bb.extents.magnitude);
                    Vector3 view = new Vector3(3.9f, 0.53f, 3.2f).normalized;
                    float dist = rad / Mathf.Sin(cam.fieldOfView * 0.5f * Mathf.Deg2Rad) * 0.92f;
                    camGo.transform.position = bb.center + view * dist;
                    camGo.transform.LookAt(bb.center);
                    cam.farClipPlane = dist + rad * 2f + 5f;
                }
                yield return null;
                yield return new WaitForEndOfFrame();
                cam.targetTexture = null;
                done[job.key] = rt;
                order.Add(job.key);
                while (order.Count > Keep)
                {
                    string old = order[0];
                    order.RemoveAt(0);
                    if (done.TryGetValue(old, out var gone) && gone != null) { gone.Release(); Destroy(gone); }
                    done.Remove(old);
                    asked.Remove(old);
                }
            }
            if (camGo != null) Destroy(camGo);
            if (lightGo != null) Destroy(lightGo);
            if (horse != null) Destroy(horse);
            if (stand != null) Destroy(stand);
            busy = false;
        }

        void OnDestroy()
        {
            foreach (var t in done.Values) if (t != null) { t.Release(); Destroy(t); }
            done.Clear();
            if (instance == this) instance = null;
        }
    }
}
