using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Jobs
{
    /// <summary>
    /// The horse cart of the cart driver job (B1812; user, Dec 27, 2026: "horse cart driver, you buy a cart to do it at Mark's
    /// ... you can then take people to different places"): a two-wheeled dog cart, built hidden with the scene
    /// (Jobs/Editor/CartBuild, from Tools/blender/build_cart.py). While hitched the horse wears the harness in place of its
    /// saddle, you sit on the front bench with the reins (Ranch.RanchRider), and passengers sit on the back bench facing
    /// the road behind (JobActor.Board). The cart hangs from the horse's harness at the shafts and rolls after it on its two
    /// wheels: the axle follows the track of a towed axle, held within a few degrees of the horse by the shafts, and the
    /// body tips and leans with the ground under each wheel. A hitched horse walks, trots and canters; it does not gallop,
    /// jump, or step back, and turns no tighter than the cart can (Ranch.RanchHorse).
    /// Unhitched, the cart is left standing until you are out of sight of it.
    /// </summary>
    [DefaultExecutionOrder(-40)]        // after the horse has moved, before the driver (RanchRider) and the passengers (JobActor) are seated
    public class HorseCart : MonoBehaviour
    {
        /// <summary>The item sold at Mark's Equipment.</summary>
        public const string Item = "cart";
        public static bool Owned => RanchWallet.Count(Item) > 0;

        /// <summary>Shafts to axle, meters at the cart's own size (build_cart.py "tug").</summary>
        public const float Reach = 2.42f;
        const float TugHeight = 0.945f, TugApart = 0.425f, ShaftPlay = 6f;

        public Transform wheelL, wheelR;
        public float wheelRadius = 0.64f, halfTrack = 0.70f;
        [Tooltip("In the cart's own space: where the driver's hips and feet go, and the passengers'.")]
        public Vector3 seat, foot, passenger, rest;

        public RanchHorse Horse { get; private set; }
        public bool Hitched => Horse != null;

        readonly List<Renderer> hidden = new List<Renderer>();
        readonly List<JobActor> aboard = new List<JobActor>();
        GameObject harness;
        BoxCollider box;
        Vector3 tug;            // the middle of the two tug loops, in the horse's space
        float yaw, height, lean, tip, parkedAt;
        Vector3 axle, lastL, lastR;
        bool fresh;
        static readonly RaycastHit[] hits = new RaycastHit[12];
        static readonly Collider[] near = new Collider[8];

        static HorseCart found;
        static float lookAt = -10f;
        public static HorseCart Find()
        {
            if (found != null || Time.unscaledTime < lookAt) return found;
            lookAt = Time.unscaledTime + 3f;
            found = FindFirstObjectByType<HorseCart>(FindObjectsInactive.Include);
            return found;
        }

        void Awake()
        {
            // Solid for someone on foot, but never in the way of the horse's own feelers or the camera.
            box = gameObject.AddComponent<BoxCollider>();
            box.center = new Vector3(0f, 1.0f, -0.05f);
            box.size = new Vector3(1.3f, 1.0f, 1.7f);
            box.enabled = false;
            gameObject.layer = 2;
        }

        // ------------------------------------------------------------------ hitching

        /// <summary>Puts the horse between the shafts, in harness.</summary>
        public void Hitch(RanchHorse h)
        {
            if (h == null) return;
            if (Horse != null) Unhitch(false);
            gameObject.SetActive(true);
            Horse = h;
            h.cart = this;
            h.held = true;                    // it stands while you are off it
            if (h.Gait > MostGait) h.StepGait(MostGait - h.Gait);
            Harness(true);
            // The loops the shafts run through, where they are now on this breed's body.
            float s = Mathf.Max(0.3f, h.transform.lossyScale.y), size = 1f;
            Vector3 saddle = h.seat != null ? h.transform.InverseTransformPoint(h.seat.position) : new Vector3(0f, 1.5f, 0f);
            tug = new Vector3(saddle.x, saddle.y * 0.6f, saddle.z + 0.09f);
            var smr = harness != null ? harness.GetComponent<SkinnedMeshRenderer>() : null;
            if (smr != null && Loops(smr, h.transform, out Vector3 l, out Vector3 r))
            {
                tug = (l + r) * 0.5f;
                size = Mathf.Abs(r.x - l.x) * s / (2f * TugApart);
            }
            // A pony pulls a slightly smaller cart and a draft horse a bigger one, but people have to fit on it.
            transform.localScale = Vector3.one * Mathf.Clamp(size, 0.88f, 1.15f);
            fresh = true;
            aboard.Clear();
            LateUpdate();
            Debug.Log($"[Jobs] cart hitched to {h.name}: tugs at {tug}, cart size {transform.localScale.x:0.00}");
        }

        /// <summary>For the build's stills, which run no frames: the cart where it hangs from the horse as it stands now.</summary>
        public void PoseForStill() { fresh = true; LateUpdate(); }

        /// <summary>The horse is taken out, in its own saddle again. stay: the cart stands where it is until you leave it.</summary>
        public void Unhitch(bool stay)
        {
            var h = Horse;
            Horse = null;
            foreach (var a in aboard) if (a != null) a.Hide();
            aboard.Clear();
            if (h != null)
            {
                h.cart = null;
                h.held = false;
                Harness(false, h);
            }
            parkedAt = Time.time;
            if (!stay) gameObject.SetActive(false);
        }

        /// <summary>The harness on and the saddle, pad, boots and martingale off, or back as they were.</summary>
        void Harness(bool on, RanchHorse h = null)
        {
            if (h == null) h = Horse;
            if (!on)
            {
                if (harness != null) harness.SetActive(false);
                foreach (var r in hidden) if (r != null) r.enabled = true;
                hidden.Clear();
                harness = null;
                return;
            }
            Renderer saddle = null;
            int most = 0;
            foreach (var r in h.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                string n = r.gameObject.name;
                if (n == "Tack_Harness") { harness = r.gameObject; continue; }
                if (n == "Martingale" || n == "Tack_SaddleEnglish" || n == "Tack_Blanket" || n.StartsWith("Tack_Pad_")) { Hide(r); continue; }
                if (n.StartsWith("Tack_") || r.sharedMesh == null) continue;
                // The model's own Western saddle: the biggest mesh that is all tack.
                bool tack = r.sharedMaterials.Length > 0;
                foreach (var m in r.sharedMaterials)
                {
                    string mn = m != null ? m.name.ToLowerInvariant() : "";
                    if (!mn.Contains("tack") || mn.Contains("shoe") || mn.Contains("martingale")) tack = false;
                }
                if (tack && r.sharedMesh.vertexCount > most) { most = r.sharedMesh.vertexCount; saddle = r; }
            }
            if (saddle != null) Hide(saddle);
            if (harness != null) harness.SetActive(true);
            else Debug.LogWarning("[Jobs] no harness on " + h.name);
        }

        void Hide(Renderer r)
        {
            if (!r.enabled) return;
            r.enabled = false;
            hidden.Add(r);
        }

        /// <summary>The middle of the left and right tug loops in the horse's space: the harness's metal far out to the side.</summary>
        internal static bool Loops(SkinnedMeshRenderer smr, Transform horse, out Vector3 l, out Vector3 r)
        {
            l = r = Vector3.zero;
            var world = RanchRider.DrawnPoints(smr, horse.name);
            if (world == null) return false;
            float far = 0f;
            var at = new Vector3[world.Length];
            for (int i = 0; i < world.Length; i++) { at[i] = horse.InverseTransformPoint(world[i]); }
            float mid = 0f, lo = float.MaxValue, hi = float.MinValue;
            foreach (var p in at) { lo = Mathf.Min(lo, p.x); hi = Mathf.Max(hi, p.x); }
            mid = (lo + hi) * 0.5f;
            far = (hi - lo) * 0.5f;
            if (far < 0.1f) return false;
            // The loops are the harness's widest part (build_tack.py: 0.472 m out, the straps 0.43 at most).
            int nl = 0, nr = 0;
            foreach (var p in at)
            {
                if (Mathf.Abs(p.x - mid) < far * 0.94f) continue;
                if (p.x < mid) { l += p; nl++; } else { r += p; nr++; }
            }
            if (nl == 0 || nr == 0) return false;
            l /= nl; r /= nr;
            // Their middles are 0.047 m in from their outer edge.
            float inward = far * (1f - TugApart / 0.468f);
            l.x += inward; r.x -= inward;
            return true;
        }

        // ------------------------------------------------------------------ what the horse can do in the shafts

        /// <summary>The fastest gait with the cart: a canter.</summary>
        public const int MostGait = 3;

        /// <summary>The tightest the horse can turn with the cart, degrees a second: on a circle of 3.6 m, wider at a trot or a canter.</summary>
        public static float TurnRate(float speed) => speed / Mathf.Lerp(3.6f, 9.5f, Mathf.InverseLerp(1.7f, 7f, speed)) * Mathf.Rad2Deg;

        /// <summary>Turning on the spot, the horse steps around the cart's wheels: this far behind its middle, meters.</summary>
        public float AxleBehind => Horse == null ? Reach : Reach * transform.localScale.x - tug.z * Horse.transform.lossyScale.z;

        // ------------------------------------------------------------------ rolling

        /// <summary>The driver's place for the camera: straight behind the horse, so it does not shake with the cart.</summary>
        public Vector3 View => Horse.transform.position - Horse.transform.forward * (AxleBehind - 0.2f) + Vector3.up * (1.85f * transform.localScale.y);

        bool Floor(Vector3 at, out float y)
        {
            y = 0f;
            int n = Physics.RaycastNonAlloc(new Vector3(at.x, Horse.transform.position.y + 1.6f, at.z), Vector3.down, hits, 4.5f, ~(1 << 2), QueryTriggerInteraction.Ignore);
            float best = float.MinValue;
            for (int i = 0; i < n; i++)
            {
                var h = hits[i];
                if (h.normal.y < 0.6f || h.point.y > Horse.transform.position.y + 0.7f || h.point.y <= best) continue;
                var t = h.collider.transform;
                if (t.IsChildOf(Horse.transform) || h.collider is CharacterController || h.collider.attachedRigidbody != null) continue;
                best = h.point.y;
            }
            y = best;
            return best > float.MinValue;
        }

        /// <summary>Something solid beside a wheel: a wall, a post, a lamp.</summary>
        bool Solid(Vector3 at)
        {
            int n = Physics.OverlapSphereNonAlloc(at, 0.2f, near, ~(1 << 2), QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++)
            {
                var c = near[i];
                if (c == null || c is TerrainCollider || c is CharacterController || c.transform.IsChildOf(Horse.transform) || c.attachedRigidbody != null) continue;
                return true;
            }
            return false;
        }

        void LateUpdate()
        {
            if (Horse != null && !Horse.gameObject.activeInHierarchy) Unhitch(true);     // sent away while you were off it
            if (Horse == null)
            {
                // Left standing: put away once you are well off or have looked away for a while.
                var cam = Camera.main;
                if (cam == null) return;
                Vector3 to = transform.position - cam.transform.position;
                var player = CityJobs.Instance;
                if (box != null) box.enabled = player != null && Time.time > parkedAt + 1f && Flat(player.transform.position - transform.position).magnitude > 2.5f;
                bool seen = Vector3.Dot(to.normalized, cam.transform.forward) > 0.3f;
                if (to.magnitude > 90f || (!seen && Time.time > parkedAt + 15f && to.magnitude > 12f)) gameObject.SetActive(false);
                return;
            }
            if (box != null) box.enabled = !Horse.Ridden;
            float s = transform.localScale.x, reach = Reach * s, dt = Time.deltaTime;
            Vector3 hang = Horse.transform.TransformPoint(tug);
            float hy = Horse.transform.eulerAngles.y;
            if ((Flat(hang) - Flat(axle)).magnitude > reach + 3f) fresh = true;       // carried somewhere (map travel)
            Vector3 dir = Flat(hang - axle);
            float want = fresh || dir.sqrMagnitude < 0.01f ? hy : Mathf.Atan2(dir.x, dir.z) * Mathf.Rad2Deg;
            float off = Mathf.Clamp(Mathf.DeltaAngle(hy, want), -ShaftPlay, ShaftPlay);
            // A wheel about to rub along a wall or a post: the shafts give a little more, and the cart keeps off it.
            if (!fresh)
            {
                Vector3 f0 = Quaternion.Euler(0f, hy + off, 0f) * Vector3.forward, r0 = new Vector3(f0.z, 0f, -f0.x);
                Vector3 mid = hang - f0 * reach;
                mid.y = height;
                Vector3 up = Vector3.up * wheelRadius * s;
                bool onL = Solid(mid + up - r0 * (halfTrack * s + 0.12f)), onR = Solid(mid + up + r0 * (halfTrack * s + 0.12f));
                if (onL != onR) shy = Mathf.MoveTowards(shy, onL ? -12f : 12f, 30f * dt); else shy = Mathf.MoveTowards(shy, 0f, 10f * dt);
            }
            else shy = 0f;
            yaw = hy + off + shy;
            Vector3 fwd = Quaternion.Euler(0f, yaw, 0f) * Vector3.forward, right = new Vector3(fwd.z, 0f, -fwd.x);
            axle = hang - fwd * reach;

            // The ground under each wheel sets the axle's height and lean; the harness holds up the shafts.
            Vector3 wl = axle - right * halfTrack * s, wr = axle + right * halfTrack * s;
            float hl = Floor(wl, out float gl) ? gl : Horse.transform.position.y, hr = Floor(wr, out float gr) ? gr : Horse.transform.position.y;
            float ease = fresh ? 1f : 1f - Mathf.Exp(-14f * dt);
            height = Mathf.Lerp(height, (hl + hr) * 0.5f, ease);
            lean = Mathf.Lerp(lean, Mathf.Clamp(Mathf.Atan2(hr - hl, 2f * halfTrack * s) * Mathf.Rad2Deg, -14f, 14f), ease);
            float rise = Mathf.Asin(Mathf.Clamp((hang.y - height) / reach, -0.9f, 0.9f)) - Mathf.Asin(TugHeight / Reach);
            tip = Mathf.Lerp(tip, Mathf.Clamp(-rise * Mathf.Rad2Deg, -22f, 22f), ease);
            axle.y = height;
            // It rocks a little on its springs at a trot, from the road and the horse's pull.
            float rock = Horse.Speed > 0.4f ? (Mathf.PerlinNoise(Time.time * 3.1f, 0.3f) - 0.5f) * Mathf.InverseLerp(0.4f, 5f, Horse.Speed) : 0f;
            transform.SetPositionAndRotation(axle, Quaternion.Euler(tip + rock * 1.1f, yaw, lean + rock * 0.8f));

            // Each wheel turns by the ground it covers, so the outer one is quicker in a turn.
            Vector3 nl = axle - right * halfTrack * s, nr = axle + right * halfTrack * s;
            if (!fresh)
            {
                float round = 1f / (wheelRadius * s) * Mathf.Rad2Deg;
                if (wheelL != null) wheelL.Rotate(Vector3.right, Vector3.Dot(nl - lastL, fwd) * round * -1f, Space.Self);      // it faces the other way
                if (wheelR != null) wheelR.Rotate(Vector3.right, Vector3.Dot(nr - lastR, fwd) * round, Space.Self);
            }
            lastL = nl; lastR = nr;
            fresh = false;
        }

        float shy;

        static Vector3 Flat(Vector3 v) { v.y = 0f; return v; }

        // ------------------------------------------------------------------ passengers

        /// <summary>A passenger walks up and gets on the back bench; a second one sits beside the first. Seconds it takes.</summary>
        public float Board(JobActor who, int place, int of)
        {
            if (who == null) return 0f;
            aboard.Add(who);
            float side = of < 2 ? 0f : place == 0 ? -0.24f : 0.24f;
            // Up from the side they come from, behind the wheel.
            float from = transform.InverseTransformPoint(who.transform.position).x >= 0f ? 1f : -1f;
            return who.Board(transform, passenger + Vector3.right * side, rest + Vector3.right * side, new Vector3(from * (0.95f + 0.45f * place), 0f, -1.05f - 0.25f * place));
        }

        /// <summary>Everyone gets down beside the cart and walks off to a door.</summary>
        public void LetDown(Vector3 door)
        {
            Vector3 to = door - transform.position;
            float side = Vector3.Dot(to, transform.right) >= 0f ? 1f : -1f;
            for (int i = 0; i < aboard.Count; i++)
                if (aboard[i] != null) aboard[i].GetDown(transform.TransformPoint(new Vector3(side * (1.05f + 0.1f * i), 0f, -1.05f - 0.6f * i)), door + transform.forward * (0.7f * i));
            aboard.Clear();
        }
    }
}
