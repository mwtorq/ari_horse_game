using System.Collections.Generic;
using Pets;
using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// Dogs out with some of the city's walkers (B2379): the adoption center's own corgi, Jack Russell and Dalmatian bodies, coats
    /// and movements, each with a collar and a leash to its owner's free right hand. The dog walks at the owner's right, a little
    /// ahead, or in front where the sidewalk is too narrow for two; it trots to keep up, sits when they stop, and goes with them
    /// over the crosswalks. An owner is a grown-up with nothing in the hand and no child along. One dog on a 3 GB device, two while
    /// the heat guard runs the lighter setting, three otherwise; they are made when you come to the city and let go when you leave.
    /// A dog appears or leaves only where you can't see it happen. They are strangers' dogs: no button, and you walk around them as
    /// you do around your own (PetActor.Out).
    /// </summary>
    [DefaultExecutionOrder(60)]           // after the walkers have stepped and their arms have moved
    public class CityDogs : MonoBehaviour
    {
        public CityLife life;
        [Tooltip("Webbing of the collars and leashes, one for each dog.")]
        public Material[] webbing = new Material[0];

        /// <summary>The neck of each body where a collar goes, in the model's own space: the middle, the way the neck runs there, and
        /// how far the coat is from the middle in 20 directions, from the dog's right over its nape (Tools/city/dog_collars.py).</summary>
        class Neck { public string kind; public Vector3 mid, along; public float[] r; }
        static readonly Neck[] Necks =
        {
            new Neck { kind = "corgi", mid = new Vector3(0f, 0.343f, 0.309f), along = new Vector3(0f, 0.944f, 0.331f),
                r = new[] { 0.076f, 0.061f, 0.053f, 0.047f, 0.042f, 0.042f, 0.042f, 0.047f, 0.053f, 0.061f, 0.076f, 0.095f, 0.097f, 0.099f, 0.105f, 0.115f, 0.105f, 0.099f, 0.097f, 0.095f } },
            new Neck { kind = "dalmatian", mid = new Vector3(0f, 0.574f, 0.447f), along = new Vector3(0f, 0.833f, 0.554f),
                r = new[] { 0.083f, 0.073f, 0.065f, 0.065f, 0.065f, 0.065f, 0.065f, 0.065f, 0.065f, 0.073f, 0.083f, 0.093f, 0.101f, 0.118f, 0.136f, 0.136f, 0.136f, 0.118f, 0.101f, 0.093f } },
            new Neck { kind = "jackrussell", mid = new Vector3(0f, 0.342f, 0.242f), along = new Vector3(0f, 0.916f, 0.401f),
                r = new[] { 0.048f, 0.045f, 0.045f, 0.045f, 0.045f, 0.045f, 0.045f, 0.045f, 0.045f, 0.045f, 0.048f, 0.053f, 0.058f, 0.066f, 0.074f, 0.075f, 0.074f, 0.066f, 0.058f, 0.053f } },
        };

        class Dog
        {
            public PetActor pet; public CityWalker owner; public Transform ring, hand; public LineRenderer leash; public Mesh band;
            public float speed, stood, clearAt; public bool inFront;
            public readonly Transform[] finger = new Transform[12]; public readonly Quaternion[] bend = new Quaternion[12]; public bool held;
        }
        readonly List<Dog> dogs = new List<Dog>();
        const float Gone = 75f, Near = 62f, Far = 42f;
        const int Joints = 9;
        float tickAt;
        bool lowMemory, made;

        void Awake() { lowMemory = SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200; }

        Dog Make(int k, int coat)
        {
            var neck = Necks[k % Necks.Length];
            int kind = PetKinds.Find(neck.kind);
            if (kind < 0) return null;
            var info = new PetInfo { kind = kind, male = k % 2 == 0 };
            info.coat = (coat & 0x7fffffff) % info.Kind.coats.Length;
            var pet = PetMaker.Make(info, transform);
            if (pet == null) return null;
            pet.name = "CityDog " + info.Title;
            foreach (var t in pet.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = 2;
            var d = new Dog { pet = pet };
            var cloth = webbing.Length > 0 ? webbing[k % webbing.Length] : null;
            // The collar turns with the neck bone. Where it sits on that bone comes from the model as it was built, since this copy stands already.
            var model = Resources.Load<GameObject>("Pets/Models/" + info.Body);
            Transform was = Named(model != null ? model.transform : null, "Neck2"), bone = Named(pet.transform, "Neck2");
            if (was != null && bone != null)
            {
                d.ring = new GameObject("Collar") { layer = 2 }.transform;
                d.ring.SetParent(bone, false);
                d.band = Collar(neck, was.worldToLocalMatrix * model.transform.localToWorldMatrix, out Vector3 clip);
                d.ring.gameObject.AddComponent<MeshFilter>().sharedMesh = d.band;
                d.ring.gameObject.AddComponent<MeshRenderer>().sharedMaterial = cloth;
                var at = new GameObject("Clip") { layer = 2 }.transform;
                at.SetParent(bone, false);
                at.localPosition = clip;
                d.ring = at;
            }
            d.leash = new GameObject("Leash") { layer = 2 }.AddComponent<LineRenderer>();
            d.leash.transform.SetParent(transform, false);
            d.leash.sharedMaterial = cloth;
            d.leash.positionCount = Joints;
            d.leash.widthMultiplier = 0.013f;
            d.leash.numCapVertices = 1;
            d.leash.generateLightingData = true;
            d.leash.textureMode = LineTextureMode.Tile;
            d.leash.useWorldSpace = true;
            Show(d, false);
            return d;
        }

        static Transform Named(Transform under, string name)
        {
            if (under == null) return null;
            foreach (var t in under.GetComponentsInChildren<Transform>(true)) if (t.name == name) return t;
            return null;
        }

        /// <summary>A band of webbing round the neck, 4 mm clear of the coat, in the neck bone's space. clip: the nape, where the leash hooks on.</summary>
        static Mesh Collar(Neck n, Matrix4x4 toBone, out Vector3 clip)
        {
            int count = n.r.Length;
            Vector3 up = n.along.normalized, right = Vector3.right, nape = Vector3.Cross(right, up).normalized;
            if (nape.y < 0f) nape = -nape;
            float wide = Mathf.Lerp(0.008f, 0.0125f, Mathf.InverseLerp(0.045f, 0.065f, n.r[5]));      // half the band's width
            var v = new List<Vector3>(); var nor = new List<Vector3>(); var uv = new List<Vector2>(); var tri = new List<int>();
            for (int k = 0; k <= count; k++)
            {
                float q = 2f * Mathf.PI * k / count, r = n.r[k % count];
                Vector3 way = right * Mathf.Cos(q) + nape * Mathf.Sin(q), mid = n.mid + way * (r + 0.004f);
                foreach (var (o, w, face) in new[] { (0f, -1f, way), (0f, 1f, way), (0f, 1f, up), (-0.0035f, 1f, up), (-0.0035f, -1f, -up), (0f, -1f, -up) })
                {
                    v.Add(toBone.MultiplyPoint3x4(mid + way * o + up * (w * wide)));
                    nor.Add(toBone.MultiplyVector(face).normalized);
                    uv.Add(new Vector2(k * 0.35f, w * 0.5f + 0.5f));
                }
                if (k == 0) continue;
                int b = v.Count - 12;
                for (int s = 0; s < 6; s += 2)
                {
                    int p0 = b + s, p1 = b + s + 1, p2 = b + s + 7, p3 = b + s + 6;
                    bool flip = Vector3.Dot(Vector3.Cross(v[p1] - v[p0], v[p3] - v[p0]), nor[p0]) < 0f;
                    tri.AddRange(flip ? new[] { p0, p3, p2, p0, p2, p1 } : new[] { p0, p1, p2, p0, p2, p3 });
                }
            }
            var mesh = new Mesh { name = "City_Dog_Collar" };
            mesh.SetVertices(v); mesh.SetNormals(nor); mesh.SetUVs(0, uv); mesh.SetTriangles(tri, 0);
            mesh.RecalculateBounds();
            clip = toBone.MultiplyPoint3x4(n.mid + nape * (n.r[count / 4] + 0.008f));
            return mesh;
        }

        static void Show(Dog d, bool on)
        {
            d.pet.gameObject.SetActive(on);
            d.leash.gameObject.SetActive(on);
            if (on) return;
            if (d.owner != null) d.owner.dog = false;
            d.owner = null; d.hand = null; d.speed = 0f; d.stood = 0f;
        }

        void LateUpdate()
        {
            long t0 = DeviceFit.ScriptClock.Start();
            try
            {
                if (Time.time >= tickAt) { tickAt = Time.time + 0.6f; Tend(); }
                float dt = Time.deltaTime;
                foreach (var d in dogs) if (d.owner != null) { if (dt > 0f) Step(d, dt); Hang(d); }
            }
            finally { DeviceFit.ScriptClock.Stop(DeviceFit.ScriptClock.Pets, t0); }
        }

        void Tend()
        {
            var cam = Camera.main;
            if (cam == null || life == null) return;
            Vector3 me = cam.transform.position;
            bool here = life.InCity(me);
            if (!here) { if (made && dogs.TrueForAll(d => d.owner == null || !CityLife.Seen(cam, d.pet.transform.position, Near))) Clear(); return; }
            if (!made)
            {
                made = true;
                int day = Ranch.RanchClock.Instance != null ? Ranch.RanchClock.Instance.day : 1;
                for (int k = 0; k < (lowMemory ? 1 : Necks.Length); k++) { var d = Make(k, day * 7 + k * 3); if (d != null) dogs.Add(d); }
            }
            float hour = Ranch.RanchClock.Instance != null ? Ranch.RanchClock.Instance.hour : 12f;
            bool open = hour >= 6f && hour < 22.5f;
            int cap = DeviceFit.HeatGuard.Lighter ? Mathf.Min(2, dogs.Count) : dogs.Count;
            for (int k = 0; k < dogs.Count; k++)
            {
                var d = dogs[k];
                if (d.owner != null)
                {
                    Vector3 at = d.pet.transform.position;
                    bool lost = !d.owner.gameObject.activeInHierarchy || d.owner.follower != null || CityLife.Flat(at - d.owner.transform.position).sqrMagnitude > 25f;
                    bool unseen = !CityLife.Seen(cam, at + Vector3.up * 0.3f, Near);
                    if (lost || (at - me).sqrMagnitude > Gone * Gone || (!open || k >= cap) && unseen) Show(d, false);
                    continue;
                }
                if (!open || k >= cap) continue;
                var who = Owner(me, cam);
                if (who != null) Take(d, who);
            }
        }

        /// <summary>The nearest grown-up with a free hand where nobody would see a dog appear.</summary>
        CityWalker Owner(Vector3 me, Camera cam)
        {
            CityWalker best = null; float most = Near * Near;
            foreach (var w in life.walkers)
            {
                if (!Fits(w)) continue;
                float d2 = (w.transform.position - me).sqrMagnitude;
                if (d2 >= most || d2 < 100f || (d2 < Far * Far && CityLife.Seen(cam, w.transform.position + Vector3.up, Near))) continue;
                best = w; most = d2;
            }
            return best;
        }

        static bool Fits(CityWalker w) => w != null && !w.child && w.push == null && w.gameObject.activeInHierarchy && !w.dog && w.leader == null && w.follower == null
            && !w.OnBusTrip && !w.Chatting && !w.WaitingForBus && w.GetComponent<CityCarry>() == null;

        void Take(Dog d, CityWalker who)
        {
            d.owner = who;
            who.dog = true;
            var a = who.GetComponent<Animator>();
            d.hand = a != null && a.isHuman ? a.GetBoneTransform(HumanBodyBones.RightMiddleProximal) ?? a.GetBoneTransform(HumanBodyBones.RightHand) : null;
            for (int k = 0; k < 12; k++) d.finger[k] = d.hand != null ? a.GetBoneTransform(HumanBodyBones.RightIndexProximal + k) : null;      // index to little, three joints each
            d.held = false;
            d.inFront = who.Narrow;
            Vector3 at = Want(d, 0f);
            at.y = who.GroundAt(at);
            d.pet.transform.SetPositionAndRotation(at, Quaternion.LookRotation(CityLife.Flat(who.transform.forward), Vector3.up));
            d.pet.gameObject.SetActive(true);
            d.leash.gameObject.SetActive(true);
        }

        /// <summary>The place beside the owner, or in front of them where there is no room for two.</summary>
        static Vector3 Want(Dog d, float ahead)
        {
            Transform o = d.owner.transform;
            Vector3 f = CityLife.Flat(o.forward).normalized, r = new Vector3(f.z, 0f, -f.x);
            return CityLife.Flat(o.position) + (d.inFront ? f * (0.75f + d.pet.Length * 0.5f) + r * 0.1f : f * 0.38f + r * 0.52f) + f * ahead;
        }

        void Step(Dog d, float dt)
        {
            Transform t = d.pet.transform;
            bool rest = d.owner.Stopped;
            if (Time.time >= d.clearAt)
            {
                // A post, a tree or a bench where it would walk: in front of the owner instead, who is steering around such things already.
                d.clearAt = Time.time + 0.3f;
                d.inFront = d.owner.Narrow;
                if (!d.inFront && !rest) d.inFront = Physics.CheckSphere(Want(d, 0.5f) + Vector3.up * (d.owner.transform.position.y + 0.45f), 0.2f, ~(1 << 2), QueryTriggerInteraction.Ignore);
            }
            Vector3 here = CityLife.Flat(t.position), to = Want(d, rest ? 0f : 0.55f) - here;          // it trails its place by about that much at a walk
            float far = to.magnitude;
            if (!d.pet.motion.OnFeet && !(rest && far < 1.1f)) { d.pet.motion.Take("Stand"); d.speed = 0f; if (far < 2f) return; }
            float goal = rest && far < (d.speed > 0.1f ? 0.25f : 0.9f) ? 0f : Mathf.Min(3.4f, far * 2.3f);
            d.speed = Mathf.MoveTowards(d.speed, goal, (goal < d.speed ? 5f : 3.5f) * dt);
            if ((d.speed > 0.12f || goal > 0.12f) && far > 0.02f)
            {
                here += to / far * Mathf.Min(far, d.speed * dt);
                Vector3 look = far > 0.3f ? to / far : CityLife.Flat(d.owner.transform.forward);
                t.rotation = Quaternion.RotateTowards(t.rotation, Quaternion.LookRotation(look, Vector3.up), 240f * dt);
                d.pet.motion.Walk(d.speed);
                d.stood = 0f;
            }
            else
            {
                d.speed = 0f;
                if (d.pet.motion.OnFeet) d.pet.motion.Halt();
                if ((d.stood += dt) > 2.2f && d.pet.motion.Pose == "Stand") d.pet.motion.Take("Sit");
            }
            here.y = Mathf.Lerp(t.position.y, d.owner.GroundAt(here), 1f - Mathf.Exp(-12f * dt));
            t.position = here;
            t.position -= d.pet.WayOut(d.owner.transform.position, 0.18f);                              // around the owner's legs when they turn back, not through them
        }

        static readonly Vector3[] line = new Vector3[Joints];

        /// <summary>The leash hangs from the hand to the collar, slack when the dog is close.</summary>
        void Hang(Dog d)
        {
            if (d.hand == null || d.ring == null) { d.leash.enabled = false; return; }
            // The fingers closed on it, worked out once and then set each frame after the walk has opened them.
            if (!d.held)
            {
                BusInside.Grip(d.owner.GetComponent<Animator>(), false, 40f, 72f, 50f);
                for (int k = 0; k < 12; k++) if (d.finger[k] != null) d.bend[k] = d.finger[k].localRotation;
                d.held = true;
            }
            else for (int k = 0; k < 12; k++) if (d.finger[k] != null) d.finger[k].localRotation = d.bend[k];
            Vector3 a = d.hand.position - Vector3.up * 0.015f, b = d.ring.position;
            float slack = Mathf.Clamp(1.25f - Vector3.Distance(a, b), 0f, 0.7f) * 0.42f;
            for (int k = 0; k < Joints; k++)
            {
                float u = k / (Joints - 1f);
                line[k] = Vector3.Lerp(a, b, u) - Vector3.up * (4f * u * (1f - u) * slack);
            }
            d.leash.SetPositions(line);
        }

        void OnDisable() { foreach (var d in dogs) if (d.pet != null) Show(d, false); }

        // ------------------------------------------------------------------ the build's stills (nothing runs in the editor)

        /// <summary>Dogs beside the walkers already posed near a point. Gives their bodies, for the caller to bake.</summary>
        public List<PetActor> Pose(Vector3 at, int most = 2)
        {
            Clear();
            var who = new List<CityWalker>();
            foreach (var w in life.walkers) if (Fits(w) && CityLife.Flat(w.transform.position - at).sqrMagnitude < 45f * 45f) who.Add(w);
            who.Sort((x, y) => CityLife.Flat(x.transform.position - at).sqrMagnitude.CompareTo(CityLife.Flat(y.transform.position - at).sqrMagnitude));
            var shown = new List<PetActor>();
            for (int k = 0; k < most && k < who.Count; k++)
            {
                var d = Make(k + 1, k);
                if (d == null) continue;
                dogs.Add(d);
                Take(d, who[k]);
                d.pet.motion.Set("Walk", 0.3f + 0.4f * k);
                Hang(d);
                shown.Add(d.pet);
            }
            return shown;
        }

        static void Drop(Object o) { if (Application.isPlaying) Destroy(o); else DestroyImmediate(o); }

        /// <summary>Lets the dogs go, with their pictures and movements (the iPad has 3 GB).</summary>
        public void Clear()
        {
            foreach (var d in dogs)
            {
                if (d.owner != null) d.owner.dog = false;
                if (d.pet != null) Drop(d.pet.gameObject);
                if (d.leash != null) Drop(d.leash.gameObject);
                if (d.band != null) Drop(d.band);
            }
            dogs.Clear();
            made = false;
        }
    }
}
