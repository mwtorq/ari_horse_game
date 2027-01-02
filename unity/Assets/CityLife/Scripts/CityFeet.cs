using System.Collections.Generic;
using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// Soft shade where the feet of the city's people and horses meet the ground (B2451). In the shade of a street nobody cast any
    /// shadow, so they looked pasted onto the paving. Every frame this finds the feet of the people and the hooves of the horses
    /// nearest you (you and your own horse too) and lays one small patch under each, darker the nearer the foot is to the ground,
    /// and a wide faint one under the body: one mesh, one draw, no physics but a look at the ground under each twice a second.
    /// Anyone not standing on ground (a rider, a driver, a child on a swing) gets none. It works in the city only, where the
    /// ground is level. Devices with 3 GB or less, and any device on the lighter setting, do the nearest ten instead of 24.
    /// </summary>
    [DefaultExecutionOrder(200)]                 // after everything that poses a body
    public class CityFeet : MonoBehaviour
    {
        public CityLife life;
        public Material shade;
        const int Most = 24;
        const float Reach = 26f, Look = 0.5f, Search = 3f, Lift = 0.012f;

        class Body
        {
            public Transform root;
            public Transform[] foot, toe;        // ankle and toe of a person; hooves of a horse (no toe)
            public float sole;                   // how high the ankle or hoof bone is with the foot flat on the ground
            public bool horse, patched;          // patched: the scene build gave it a shade under the body already
            public float ground, far;
            public bool stands;
        }

        readonly List<Body> all = new List<Body>(), near = new List<Body>();
        readonly Dictionary<Transform, Body> known = new Dictionary<Transform, Body>();
        readonly List<Vector3> v = new List<Vector3>();
        readonly List<Vector2> uv = new List<Vector2>();
        readonly List<Color32> dark = new List<Color32>();
        readonly List<int> tri = new List<int>();
        Mesh mesh;
        MeshRenderer drawn;
        float lookAt, searchAt;
        bool lowMemory;

        void Awake() { lowMemory = SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200; }

        void OnDisable() { Clear(); }

        void LateUpdate()
        {
            var cam = Camera.main;
            if (cam == null || life == null || !life.InCity(cam.transform.position)) { if (drawn != null && drawn.enabled) Clear(); return; }
            long t0 = DeviceFit.ScriptClock.Start();
            try
            {
                Vector3 eye = cam.transform.position;
                if (Time.time >= searchAt) { searchAt = Time.time + Search; Find(); }
                if (Time.time >= lookAt) { lookAt = Time.time + Look; Choose(eye, lowMemory || DeviceFit.HeatGuard.Lighter ? 10 : Most); }
                Lay();
            }
            finally { DeviceFit.ScriptClock.Stop(DeviceFit.ScriptClock.Walkers, t0); }
        }

        /// <summary>For the build's stills: the shade for everyone round this eye, as they stand now.</summary>
        public void Pose(Vector3 eye)
        {
            Physics.SyncTransforms();
            Find();
            Choose(eye, 60);
            Lay();
        }

        public void Clear()
        {
            near.Clear();
            if (drawn != null) drawn.enabled = false;
        }

        void Find()
        {
            all.Clear();
            foreach (var a in FindObjectsByType<Animator>(FindObjectsInactive.Exclude, FindObjectsSortMode.None))
            {
                if (!a.isHuman) continue;
                if (!known.TryGetValue(a.transform, out var b)) known[a.transform] = b = Person(a);
                if (b != null) all.Add(b);
            }
            foreach (var h in FindObjectsByType<Ranch.RanchHoofIK>(FindObjectsInactive.Exclude, FindObjectsSortMode.None))
            {
                if (!known.TryGetValue(h.transform, out var b)) known[h.transform] = b = Horse(h.transform);
                if (b != null) all.Add(b);
            }
            if (known.Count > all.Count * 2 + 200) known.Clear();          // places come and go as the world streams in
        }

        static Body Person(Animator a)
        {
            Transform l = a.GetBoneTransform(HumanBodyBones.LeftFoot), r = a.GetBoneTransform(HumanBodyBones.RightFoot);
            if (l == null || r == null) return null;
            return new Body
            {
                root = a.transform, foot = new[] { l, r },
                toe = new[] { a.GetBoneTransform(HumanBodyBones.LeftToes), a.GetBoneTransform(HumanBodyBones.RightToes) },
                sole = 0.10f, patched = a.transform.Find("UnderShade") != null
            };
        }

        static Body Horse(Transform t)
        {
            var hooves = new List<Transform>();
            float sole = 0.08f;
            foreach (var c in t.GetComponentsInChildren<Transform>(true))
                if (Ranch.RanchHoofIK.IsHoof(c, out _, out float s)) { hooves.Add(c); sole = Mathf.Max(sole, s); }
            return hooves.Count < 4 ? null : new Body { root = t, foot = hooves.ToArray(), sole = sole, horse = true };
        }

        void Choose(Vector3 eye, int most)
        {
            near.Clear();
            foreach (var b in all)
            {
                if (b.root == null || !b.root.gameObject.activeInHierarchy) continue;
                b.far = CityLife.Flat(b.root.position - eye).sqrMagnitude;
                if (b.far < Reach * Reach) near.Add(b);
            }
            near.Sort((a, b) => a.far.CompareTo(b.far));
            if (near.Count > most) near.RemoveRange(most, near.Count - most);
            foreach (var b in near)
            {
                // What it stands on: level, and at its own feet. A ray that starts inside a body's own solid does not meet it.
                b.stands = Physics.Raycast(b.root.position + Vector3.up * 0.4f, Vector3.down, out var hit, 0.6f, ~(1 << 2), QueryTriggerInteraction.Ignore)
                           && hit.normal.y > 0.985f && Mathf.Abs(hit.point.y - b.root.position.y) < 0.09f;
                if (b.stands) b.ground = hit.point.y;
            }
        }

        void Lay()
        {
            v.Clear(); uv.Clear(); dark.Clear(); tri.Clear();
            foreach (var b in near)
            {
                if (!b.stands || b.root == null || !b.root.gameObject.activeInHierarchy) continue;
                float size = b.root.lossyScale.y, off = Mathf.Clamp01((Reach - Mathf.Sqrt(b.far)) / 6f);      // fades in toward you
                Vector3 ahead = CityLife.Flat(b.root.forward).normalized;
                if (!b.patched) Patch(b.root.position, b.ground, ahead, b.horse ? new Vector2(0.62f, 1.35f) * size : new Vector2(0.42f, 0.42f), (b.horse ? 0.40f : 0.30f) * off);
                for (int i = 0; i < b.foot.Length; i++)
                {
                    var f = b.foot[i];
                    if (f == null) continue;
                    float up = f.position.y - b.ground - b.sole * size, down = 1f - Mathf.Clamp01(up / 0.13f);
                    if (down <= 0f || up < -0.3f) continue;
                    Vector3 way = ahead, mid = f.position;
                    if (!b.horse)
                    {
                        // From the heel to the tip of the toes.
                        var toe = b.toe[i];
                        Vector3 d = toe != null ? CityLife.Flat(toe.position - f.position) : Vector3.zero;
                        if (d.sqrMagnitude > 1e-4f) way = d.normalized;
                        mid += way * 0.065f * size;
                    }
                    // A foot off the ground shades a wider patch, and fainter.
                    float wide = 1f + 0.5f * (1f - down);
                    Patch(mid, b.ground, way, (b.horse ? new Vector2(0.15f, 0.16f) : new Vector2(0.105f, 0.20f)) * (size * wide), 0.72f * down * down * off);
                }
            }
            if (mesh == null)
            {
                mesh = new Mesh { name = "City_FootShade", hideFlags = HideFlags.DontSave };
                mesh.MarkDynamic();
                var go = new GameObject("FootShade") { layer = 2, hideFlags = HideFlags.DontSave };
                go.transform.SetParent(transform, false);
                go.transform.SetPositionAndRotation(Vector3.zero, Quaternion.identity);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                drawn = go.AddComponent<MeshRenderer>();
                drawn.sharedMaterial = shade;
                drawn.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                drawn.receiveShadows = false;
                drawn.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
            }
            mesh.Clear();
            mesh.SetVertices(v); mesh.SetUVs(0, uv); mesh.SetColors(dark); mesh.SetTriangles(tri, 0);
            mesh.RecalculateBounds();
            drawn.enabled = v.Count > 0 && shade != null;
        }

        void Patch(Vector3 at, float ground, Vector3 way, Vector2 half, float strength)
        {
            if (strength < 0.01f) return;
            at.y = ground + Lift;
            Vector3 f = way * half.y, r = new Vector3(way.z, 0f, -way.x) * half.x;
            int k = v.Count;
            v.Add(at - r - f); v.Add(at - r + f); v.Add(at + r + f); v.Add(at + r - f);
            uv.Add(new Vector2(-1f, -1f)); uv.Add(new Vector2(-1f, 1f)); uv.Add(new Vector2(1f, 1f)); uv.Add(new Vector2(1f, -1f));
            var c = new Color32(0, 0, 0, (byte)(Mathf.Clamp01(strength) * 255f));
            for (int i = 0; i < 4; i++) dark.Add(c);
            tri.Add(k); tri.Add(k + 1); tri.Add(k + 2); tri.Add(k); tri.Add(k + 2); tri.Add(k + 3);
        }
    }
}
