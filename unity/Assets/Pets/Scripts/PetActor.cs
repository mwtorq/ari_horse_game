using System;
using System.Collections.Generic;
using UnityEngine;

namespace Pets
{
    /// <summary>Makes a pet's body from Resources: its model, its coat and its movements, all loaded only when a pet
    /// like it is near, and let go again by Tidy.</summary>
    public static class PetMaker
    {
        static readonly int BaseMap = Shader.PropertyToID("_BaseMap");
        static Material look;
        static readonly Dictionary<string, Material> coats = new Dictionary<string, Material>();
        static int alive;

        /// <summary>The one material every coat is a copy of (made by PetsBuild, double-sided and matt).</summary>
        static Material Look()
        {
            if (look != null) return look;
            look = Resources.Load<Material>("Pets/PetLook");
            if (look == null)
            {
                Debug.LogWarning("[Pets] no PetLook material");
                look = new Material(Shader.Find("Universal Render Pipeline/Lit"));
            }
            return look;
        }

        public static Material Coat(string picture)
        {
            if (coats.TryGetValue(picture, out var m) && m != null) return m;
            coats[picture] = m = Paint(picture);
            return m;
        }

        /// <summary>A new material with this picture, for the one who asks to keep.</summary>
        internal static Material Paint(string picture)
        {
            var t = Resources.Load<Texture2D>(picture);
            if (t == null) Debug.LogWarning("[Pets] no picture " + picture);
            // By name, not through mainTexture (B1769): the graphics style puts its own shader on PetLook, and that one has
            // no main texture, so every coat made after the first look round had no picture and the pet was one flat color.
            var m = new Material(Look()) { name = picture };
            m.SetTexture(BaseMap, t);
            return m;
        }

        /// <summary>A pet standing at the parent's origin, facing its forward, or null when its model is missing.</summary>
        public static PetActor Make(PetInfo info, Transform parent)
        {
            var prefab = Resources.Load<GameObject>("Pets/Models/" + info.Body);
            if (prefab == null) { Debug.LogWarning("[Pets] no model " + info.Body); return null; }
            var go = new GameObject("Pet " + (string.IsNullOrEmpty(info.name) ? info.Title : info.name));
            go.transform.SetParent(parent, false);
            var body = UnityEngine.Object.Instantiate(prefab, go.transform);
            body.name = "Body";
            body.transform.localPosition = Vector3.zero;
            var coat = Coat(info.Coat.Picture(info.young));
            foreach (var r in body.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                r.sharedMaterial = coat;
                r.updateWhenOffscreen = false;
                // Room for every pose: the rest pose's box is too low for a jump of joy and too thin for lying down.
                var b = r.localBounds;
                b.Expand(b.size.magnitude * 0.35f);
                r.localBounds = b;
            }
            var motion = body.AddComponent<PetMotion>();
            if (!motion.Begin(PetMoves.Load(info.Body)))
            {
                if (Application.isPlaying) UnityEngine.Object.Destroy(go); else UnityEngine.Object.DestroyImmediate(go);
                return null;
            }
            var pet = go.AddComponent<PetActor>();
            pet.info = info;
            pet.motion = motion;
            return pet;
        }

        internal static void Born() { alive++; }

        internal static void Gone()
        {
            alive = Mathf.Max(0, alive - 1);
            if (alive == 0) Tidy();
        }

        /// <summary>With no pet left anywhere, lets go of the coats, bodies and movements (the iPad has 3 GB).</summary>
        static void Tidy()
        {
            foreach (var m in coats.Values)
            {
                if (m == null) continue;
                var t = m.GetTexture(BaseMap);
                if (Application.isPlaying) UnityEngine.Object.Destroy(m); else UnityEngine.Object.DestroyImmediate(m);
                if (t != null && Application.isPlaying) Resources.UnloadAsset(t);
            }
            coats.Clear();
            PetMoves.Forget();
        }
    }

    /// <summary>A dog or cat that can walk along a path, turn, and take a pose. What it does next is decided by the place
    /// it lives in: PetCenter at the center, PetHome at the ranch house.</summary>
    public class PetActor : MonoBehaviour
    {
        public PetInfo info;
        public PetMotion motion;

        readonly List<Vector3> path = new List<Vector3>();
        int next;
        bool trot;
        float speed;
        Action there;
        float? face;
        float voiceAt;

        /// <summary>When its place next decides something for it (Time.time).</summary>
        public float thinkAt;
        /// <summary>Which bed, pen or plan its place has it on.</summary>
        public int plan;
        /// <summary>Playing with you, eating or doing a trick (PetPlay): its place leaves it alone.</summary>
        public bool busy;

        public bool Walking => next < path.Count;
        public bool Turning => face.HasValue;
        public float Length => motion != null && motion.Moves != null ? motion.Moves.length : 0.5f;
        public float Height => motion != null && motion.Moves != null ? motion.Moves.height : 0.4f;

        void Awake() { PetMaker.Born(); }

        /// <summary>Every pet that is out: they have no colliders, so what moves near them looks here (a gate, B1868).</summary>
        public static readonly List<PetActor> Out = new List<PetActor>();
        void OnEnable() { Out.Add(this); }
        void OnDisable() { Out.Remove(this); }

        /// <summary>Whether this spot, seen from above, is in its body.</summary>
        public bool Covers(Vector3 spot, float spare)
        {
            Vector3 d = spot - transform.position, ahead = transform.forward;
            if (Mathf.Abs(d.y) > 1.5f) return false;
            d.y = ahead.y = 0f;
            float half = Length * 0.5f, thick = half * 0.35f + spare;
            float along = Mathf.Clamp(Vector3.Dot(d, ahead.normalized), -half, half);
            return (d - ahead.normalized * along).sqrMagnitude < thick * thick;
        }

        /// <summary>The way out of its body for something this thick standing at this spot, seen from above; zero when clear.
        /// You go round your dogs and cats, never over them (B1903).</summary>
        public Vector3 WayOut(Vector3 spot, float thick)
        {
            Vector3 d = spot - transform.position, ahead = transform.forward;
            if (Mathf.Abs(d.y) > 0.6f) return Vector3.zero;                 // up on a bed, or in the saddle pouch
            d.y = ahead.y = 0f;
            ahead.Normalize();
            float half = Length * 0.5f, room = half * 0.35f + thick;
            Vector3 off = d - ahead * Mathf.Clamp(Vector3.Dot(d, ahead), -half, half);
            float far = off.magnitude;
            if (far >= room) return Vector3.zero;
            return (far > 0.01f ? off / far : new Vector3(ahead.z, 0f, -ahead.x)) * (room - far);
        }

        void OnDestroy() { PetMaker.Gone(); }

        /// <summary>Walks these points in order, then calls back. A pet that is lying down gets up first.</summary>
        public void Go(List<Vector3> points, bool atTrot, Action arrived = null)
        {
            path.Clear();
            path.AddRange(points);
            next = 0;
            trot = atTrot;
            there = arrived;
            face = null;
            if (!motion.OnFeet) motion.Take("Stand");
        }

        /// <summary>Stops where it is.</summary>
        public void Stay()
        {
            path.Clear();
            next = 0;
            there = null;
            speed = 0f;
            face = null;
            motion.Halt();
        }

        /// <summary>Turns on the spot to look at a point.</summary>
        public void Face(Vector3 at)
        {
            var d = at - transform.position;
            if (d.x * d.x + d.z * d.z > 0.0004f) face = Mathf.Atan2(d.x, d.z) * Mathf.Rad2Deg;
        }

        public void FaceYaw(float yaw) { face = yaw; }

        public void Take(string pose) { if (!Walking) motion.Take(pose); }

        Transform muzzle, head;

        /// <summary>The tip of its mouth, where it holds a toy.</summary>
        public Vector3 Mouth
        {
            get
            {
                if (muzzle == null)
                    foreach (var t in motion.GetComponentsInChildren<Transform>(true)) { if (t.name == "Muzzle") muzzle = t; else if (t.name == "Head") head = t; }
                if (muzzle == null || head == null) return transform.position + transform.forward * Length * 0.5f + Vector3.up * Height * 0.7f;
                return muzzle.position + (muzzle.position - head.position) * 0.72f;
            }
        }

        void Update() { long t0 = DeviceFit.ScriptClock.Start(); try { TimedUpdate(); } finally { DeviceFit.ScriptClock.Stop(DeviceFit.ScriptClock.Pets, t0); } }      // B2042
        float bendCheckAt, bend;

        void TimedUpdate()
        {
            if (motion == null || motion.Moves == null) return;
            float dt = Time.deltaTime;
            if (next < path.Count)
            {
                if (!motion.OnFeet) return;                 // getting up
                var to = path[next] - transform.position;
                float flat = new Vector2(to.x, to.z).magnitude;
                if (flat < 0.04f)
                {
                    transform.position = new Vector3(transform.position.x, path[next].y, transform.position.z);
                    next++;
                    if (next >= path.Count)
                    {
                        path.Clear(); next = 0; speed = 0f;
                        motion.Halt();
                        var call = there; there = null;
                        call?.Invoke();
                    }
                    return;
                }
                float want = Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg;
                float off = Mathf.Abs(Mathf.DeltaAngle(transform.eulerAngles.y, want));
                float turn = Mathf.MoveTowardsAngle(transform.eulerAngles.y, want, 260f * dt);
                transform.rotation = Quaternion.Euler(0f, turn, 0f);
                float left = flat;
                for (int i = next; i + 1 < path.Count && left < 2f; i++) left += Vector3.Distance(path[i], path[i + 1]);
                float cruise = trot && left > 1f ? motion.Moves.TrotPace : motion.Moves.WalkPace;
                float goal = off > 70f ? 0.05f : off > 25f ? Mathf.Min(cruise, motion.Moves.WalkPace * 0.7f) : cruise;
                speed = Mathf.MoveTowards(speed, goal, (goal < speed ? 5f : 2.2f) * dt);
                // Straight for the point, so a sharp corner is turned on the spot and never cut through a table.
                float step = Mathf.Min(flat, speed * dt);
                Vector3 way = new Vector3(to.x, 0f, to.z) / flat;
                // Something solid right in front (a wall corner, a table leg): bend round it to the free side rather
                // than press into it, still heading on toward the point (B2015; user: "Fix it all in new pr").
                Vector3 body = transform.position + Vector3.up * Height * 0.55f;
                float r = Mathf.Clamp(Height * 0.3f, 0.08f, 0.2f);
                // Looked at five times a second, not every picture (B2042); the bend chosen holds in between.
                if (Time.time >= bendCheckAt)
                {
                    bendCheckAt = Time.time + 0.2f;
                    bend = 0f;
                    if (flat > 0.3f && People.BodyAhead.Touching(body, way, r, transform, r + 0.05f))
                    {
                        Vector3 rightWay = Quaternion.Euler(0f, 55f, 0f) * way, leftWay = Quaternion.Euler(0f, -55f, 0f) * way;
                        if (!People.BodyAhead.Touching(body, rightWay, r, transform, r + 0.05f)) bend = 55f;
                        else if (!People.BodyAhead.Touching(body, leftWay, r, transform, r + 0.05f)) bend = -55f;
                    }
                }
                if (bend != 0f && flat > 0.3f) way = Quaternion.Euler(0f, bend, 0f) * way;
                var p = transform.position + way * step;
                p.y = Mathf.Lerp(transform.position.y, path[next].y, step / flat);
                transform.position = p;
                motion.Walk(Mathf.Max(speed, motion.Moves.walkSpeed * 0.5f));
                return;
            }
            if (face.HasValue)
            {
                float off = Mathf.DeltaAngle(transform.eulerAngles.y, face.Value);
                if (Mathf.Abs(off) < 2f) { face = null; motion.Halt(); return; }
                if (!motion.OnFeet) { if (motion.Settled) face = null; return; }        // it looks round when it is up, not lying down
                transform.rotation = Quaternion.Euler(0f, Mathf.MoveTowardsAngle(transform.eulerAngles.y, face.Value, 200f * dt), 0f);
                motion.Walk(motion.Moves.walkSpeed * 0.6f);
            }
        }

        /// <summary>A bark or a meow, no more than one every few seconds.</summary>
        public void Speak(float volume = 0.6f, bool again = false)
        {
            if (Time.time < voiceAt && !again) return;
            voiceAt = Time.time + 4f;
            string key = info.Cat ? (info.young ? "kitten" : "cat") : info.young || Height < 0.4f ? "dog_small" : "dog_big";
            GameSound.GameSounds.Play("Pets/" + key, transform.position + Vector3.up * Height, volume, 18f);
        }
    }
}
