using System.Collections;
using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Pets
{
    /// <summary>Pictures of pets for the adoption book and your list of pets, taken the way Economy.Portraits takes the
    /// horses': the pet stands far out of sight on its own layer and a camera that sees only that layer photographs it.</summary>
    public class PetPictures : MonoBehaviour
    {
        const int Size = 384, Keep = 12, Layer = 31;
        const float Lens = 14f;
        static readonly Vector3 Studio = new Vector3(6000f, 2400f, 6040f);

        static PetPictures instance;
        readonly Dictionary<string, RenderTexture> done = new Dictionary<string, RenderTexture>();
        readonly List<string> order = new List<string>();
        readonly List<(string key, PetInfo pet)> queue = new List<(string, PetInfo)>();
        bool busy;

        static string KeyOf(PetInfo p) => p.Body + "|" + p.Coat.picture;

        /// <summary>The pet's picture, or null while it is being taken.</summary>
        public static Texture For(PetInfo pet)
        {
            if (!Application.isPlaying) return Still(pet);
            if (instance == null)
            {
                var p = FindFirstObjectByType<RanchPlayer>();
                if (p == null) return null;
                instance = p.gameObject.AddComponent<PetPictures>();
            }
            string key = KeyOf(pet);
            if (instance.done.TryGetValue(key, out var t) && t != null) return t;
            foreach (var q in instance.queue) if (q.key == key) return null;
            instance.queue.Add((key, pet.Copy()));
            if (instance.queue.Count > 6) instance.queue.RemoveAt(0);         // flicking through the book: the newest first
            return null;
        }

        void Update()
        {
            if (busy || queue.Count == 0) return;
            var job = queue[queue.Count - 1];
            queue.RemoveAt(queue.Count - 1);
            StartCoroutine(Shoot(job.key, job.pet));
        }

        static GameObject Set(PetInfo pet, out Camera cam)
        {
            cam = null;
            var stand = new GameObject("PetPictureStand");
            stand.transform.position = Studio;
            var actor = PetMaker.Make(pet, stand.transform);
            if (actor == null) return stand;
            actor.enabled = false;
            // Standing square: caught in the middle of a wag, a puppy looked twisted (B1792).
            actor.motion.Set(pet.Cat ? "Sit" : "Stand", pet.Cat ? 0.4f : 0f);
            foreach (var t in stand.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = Layer;
            foreach (var r in stand.GetComponentsInChildren<SkinnedMeshRenderer>()) { r.updateWhenOffscreen = true; r.quality = SkinQuality.Bone4; }
            var camGo = new GameObject("PetPictureCamera");
            camGo.transform.SetParent(stand.transform, false);
            cam = camGo.AddComponent<Camera>();
            cam.clearFlags = CameraClearFlags.SolidColor;
            cam.backgroundColor = new Color(0.42f, 0.44f, 0.40f);
            cam.cullingMask = 1 << Layer;
            cam.fieldOfView = Lens;
            cam.nearClipPlane = 0.05f;
            cam.farClipPlane = 20f;
            cam.allowHDR = false;
            cam.depth = -50f;
            // Framed on the pet as it stands: the middle of its bones as the camera sees them, with room for ears and coat.
            // Almost level and from well back (B1792; user, Dec 27, 2026: "puppy images are skewed"): from above and close by, the
            // near paws hung lower than the far ones and the whole puppy seemed to tip over.
            var view = new Vector3(0.74f, 0.09f, 0.67f).normalized;
            camGo.transform.rotation = Quaternion.LookRotation(-view);
            Vector3 low = Vector3.positiveInfinity, high = Vector3.negativeInfinity;
            var bone = new Dictionary<string, Vector3>();
            var held = new List<Vector3>();
            void Hold(Vector3 p)
            {
                var at = Quaternion.Inverse(camGo.transform.rotation) * (p - Studio);
                low = Vector3.Min(low, at); high = Vector3.Max(high, at);
                held.Add(at);
            }
            foreach (var r in stand.GetComponentsInChildren<SkinnedMeshRenderer>())
                foreach (var b in r.bones) if (b != null) { bone[b.name] = b.position; Hold(b.position); }
            // Nose and ear tips reach past their last bone (checked on all 22 bodies: none is cut off).
            if (bone.TryGetValue("Head", out var head))
            {
                if (bone.TryGetValue("Muzzle", out var nose)) Hold(nose + (nose - head) * 0.9f);
                foreach (var ear in new[] { "EarL", "EarR" }) if (bone.TryGetValue(ear, out var tip)) Hold(tip + (tip - head));
            }
            if (low.x > high.x) { low = new Vector3(-0.3f, 0f, 0f); high = new Vector3(0.3f, actor.Height, 0f); }
            var mid = (low + high) * 0.5f;
            float room = actor.Length * 0.11f, slope = Mathf.Tan(Lens * 0.5f * Mathf.Deg2Rad);
            float away = (Mathf.Max(high.x - low.x, high.y - low.y) * 0.5f + room) / slope;
            // What is nearer the camera looks bigger: step back until a nose pointing at it fits too.
            foreach (var at in held)
                away = Mathf.Max(away, (Mathf.Max(Mathf.Abs(at.x - mid.x), Mathf.Abs(at.y - mid.y)) + room) / slope + (mid.z - at.z));
            camGo.transform.position = Studio + camGo.transform.rotation * mid + view * away;
            var lamp = new GameObject("PetPictureLight").AddComponent<Light>();
            lamp.transform.SetParent(stand.transform, false);
            lamp.transform.rotation = Quaternion.LookRotation(new Vector3(-0.35f, -0.6f, -0.75f));
            lamp.type = LightType.Directional;
            // The sun reaches the stand too: by day the lamp only fills in, after dark it does the lighting.
            float sun = RenderSettings.sun != null && RenderSettings.sun.isActiveAndEnabled ? RenderSettings.sun.intensity : 0f;
            lamp.intensity = Mathf.Clamp(0.85f - sun * 0.6f, 0.15f, 0.85f);
            lamp.cullingMask = 1 << Layer;
            lamp.shadows = LightShadows.None;
            return stand;
        }

        IEnumerator Shoot(string key, PetInfo pet)
        {
            busy = true;
            var stand = Set(pet, out var cam);
            if (cam != null)
            {
                var rt = new RenderTexture(Size, Size, 16) { name = "Pet " + key, antiAliasing = 2 };
                cam.targetTexture = rt;
                yield return null;
                yield return new WaitForEndOfFrame();
                cam.targetTexture = null;
                done[key] = rt;
                order.Add(key);
                while (order.Count > Keep)
                {
                    if (done.TryGetValue(order[0], out var old) && old != null) { old.Release(); Destroy(old); }
                    done.Remove(order[0]);
                    order.RemoveAt(0);
                }
            }
            Destroy(stand);
            busy = false;
        }

        void OnDestroy()
        {
            foreach (var t in done.Values) if (t != null) { t.Release(); Destroy(t); }
            done.Clear();
            if (instance == this) instance = null;
        }

        // The editor's stills have no frames to wait for: the picture is taken on the spot, once.
        static readonly Dictionary<string, Texture> stills = new Dictionary<string, Texture>();
        static Texture Still(PetInfo pet)
        {
            string key = KeyOf(pet);
            if (stills.TryGetValue(key, out var t) && t != null) return t;
            var stand = Set(pet, out var cam);
            if (cam != null)
            {
                var rt = new RenderTexture(Size, Size, 16) { name = "Pet " + key };
                cam.targetTexture = rt;
                var was = RenderTexture.active;
                cam.Render();
                cam.targetTexture = null;
                RenderTexture.active = was;
                stills[key] = t = rt;
            }
            DestroyImmediate(stand);
            return t;
        }
    }
}
