using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Pets
{
    /// <summary>
    /// Pets out with you (B1744, B1745, B1746; user, Dec 26, 2026: "they can ride in the car/trailer with you", "cat can sit
    /// in a pouch on the horse's saddle (or small dogs)", "dogs can run beside your horse while you're riding - hit a button
    /// to summon them"). On foot they walk with you. In the saddle a cat, or else your smallest dog, sits in the leather pouch
    /// behind the saddle, a second small one in the backpack you wear (PetPack.Bag.cs), and the other dogs run beside the horse. When you drive they sit in the car, the truck, its bed
    /// or the trailer. "Call dogs" beside the riding buttons whistles for them wherever you are; the "Pets" row of the
    /// three-dot list opens your pets' page, where any one can come along or go home.
    /// Added to the player by PetHome.
    /// </summary>
    public partial class PetPack : MonoBehaviour, IPetGround
    {
        public const int MenuRow = 8;
        const float Lost = 32f;

        enum At { Ground, Pouch, Pack, Vehicle, Away }

        class Mate
        {
            public PetInfo info;
            public PetActor pet;
            public At at = At.Away;
            public float yaw, speed, y, up, pitch, still, stuck, lookAt, sideUntil, waitTo;
            public bool air, leaving, arrive;
            public int tries;
            public Vector3? start;
            public Vector3 goal;
            public Vector3? spot;                            // where it settles while you stand still
            public Vector3 spotFor;                          // where you stood when it picked that
            public bool spotHere;                            // nowhere better: it sits where it is
            public float seek, best;                         // how long it has come no nearer to that spot
            public int side;
        }

        internal RanchPlayer player;
        internal PetPages pages;
        readonly List<Mate> mates = new List<Mate>();
        readonly List<Vector3> trail = new List<Vector3>();
        static readonly RaycastHit[] hits = new RaycastHit[16];
        static readonly Collider[] near = new Collider[24];
        Transform root;
        Vector3 was, flow;
        float calmSince, nextSeats;
        Vehicles.VehicleDrive inside;
        Transform pouch;
        RanchHorse pouchOn;
        Mate rider;
        GUIStyle button;
        AudioClip whistle;
        readonly List<(Renderer r, Material[] was)> cleared = new List<(Renderer, Material[])>();

        void OnEnable() { PetBook.Changed += Match; PetBook.Grown += Regrow; RanchPlayer.ExtraOver += Over; }

        /// <summary>The ones that were out with you when the game was saved are beside you again (B1786).</summary>
        void Start()
        {
            if (player == null || !PetBook.Mine.Exists(p => p.along)) return;
            was = Leader.position;
            Match();
            foreach (var m in mates) m.arrive = true;
        }
        void OnDisable()
        { RanchHud.ActionLift = 0;
            PetBook.Changed -= Match;
            PetBook.Grown -= Regrow;
            RanchPlayer.ExtraOver -= Over;
            foreach (var m in mates) if (m.pet != null) Destroy(m.pet.gameObject);
            mates.Clear();
            DropPouch();
            DropPack();
            ClearGlass(null);
        }

        // ------------------------------------------------------------------ who comes along

        /// <summary>Brings the pets marked "along" and sends the others off.</summary>
        void Match()
        {
            foreach (var p in PetBook.Mine)
                if (p.along)
                {
                    var had = mates.Find(m => m.info == p);
                    if (had == null)
                    {
                        had = new Mate { info = p };
                        if (from.info == p) { had.start = from.at; had.yaw = from.yaw; }
                        mates.Add(had);
                    }
                    else had.leaving = false;
                }
            foreach (var m in mates) if (!m.info.along || !PetBook.Mine.Contains(m.info)) m.leaving = true;
            Seats();
        }

        /// <summary>One that grew up while out with you gets its new body where it is (B1793). A dog that has outgrown the pouch runs.</summary>
        void Regrow(List<PetInfo> up)
        {
            bool any = false;
            foreach (var m in mates)
            {
                if (m.pet == null || !up.Contains(m.info)) continue;
                any = true;
                if (m == rider) { rider = null; DropPouch(); }
                if (m == packer) packer = null;
                if (m.at == At.Ground) m.start = m.pet.transform.position;
                Destroy(m.pet.gameObject);
                m.pet = null; m.at = At.Away; m.arrive = true; m.waitTo = 0f;
            }
            if (any) Seats();
        }

        static (PetInfo info, Vector3 at, float yaw) from;

        /// <summary>The same, from where it stands now (at home or in the kennel).</summary>
        public static string Bring(PetInfo pet, Transform at)
        {
            from = (pet, at.position, at.eulerAngles.y);
            string line = Bring(pet);
            from = default;
            return line;
        }

        /// <summary>One pet comes along. One cat goes out at a time, for the saddlebag, or two when you wear a pet backpack.</summary>
        public static string Bring(PetInfo pet)
        {
            string line = $"{pet.name} comes along.";
            if (pet.Cat)
            {
                var out1 = PetBook.Mine.FindAll(p => p != pet && p.Cat && p.along);
                if (out1.Count >= CatsOut)
                {
                    out1[0].along = false;
                    line = $"{pet.name} comes along, and {out1[0].name} goes home. " + (CatsOut > 1 ? "Two cats can come: one in the saddlebag, one in your backpack." : "One cat fits the saddlebag. A pet backpack from a clothing shop takes a second one.");
                }
            }
            PetBook.Along(pet, true);
            return line;
        }

        static bool Dogs(System.Predicate<PetInfo> want)
        {
            foreach (var p in PetBook.Mine) if (!p.Cat && want(p)) return true;
            return false;
        }

        float sureFrom, sureTo;

        /// <summary>Beside you, in the pouch or in the car: not still on its way or left behind.</summary>
        bool With(PetInfo p)
        {
            var m = mates.Find(q => q.info == p);
            if (m == null || m.leaving || m.pet == null || m.at == At.Away) return false;
            return m.at != At.Ground || Vector3.Distance(m.pet.transform.position, Leader.position) < Lost;
        }

        /// <summary>The button sends home only when everyone it is about is with you. One that has not caught up is called.</summary>
        bool Sends => Dogs(p => true) ? !Dogs(p => !p.along || !With(p)) : PetBook.Mine.Exists(p => p.along);

        internal static string Names(List<string> names) => names.Count == 1 ? names[0] : string.Join(", ", names.GetRange(0, names.Count - 1)) + " and " + names[names.Count - 1];

        /// <summary>The button beside the riding buttons. Sending home takes a second tap (B1786; user, Dec 27, 2026: "they
        /// headed home and I had to call them with me again"): the button is where Jump is on foot, so one stray tap did it.</summary>
        void Call()
        {
            bool any = Dogs(p => true), send = Sends;
            var names = new List<string>();
            if (send)
            {
                foreach (var p in PetBook.Mine) if (p.along && !(any && p.Cat)) names.Add(p.name);
                if (Time.time > sureTo)
                {
                    sureFrom = Time.time + 0.5f; sureTo = Time.time + 4f;
                    pages.Say($"Tap again to send {Names(names)} home.", 4f);
                    return;
                }
                if (Time.time < sureFrom) return;               // the same tap twice, not a yes
            }
            sureTo = 0f;
            if (!send)                                          // the whistle calls them; going home needs none (B1878)
            {
                if (whistle == null) whistle = Summon.HorseCall.MakeWhistle();
                GameSound.SoundOut.Play2D(whistle, 0.6f);
            }
            int cats = PetBook.Mine.FindAll(p => p.Cat && p.along).Count;
            foreach (var p in new List<PetInfo>(PetBook.Mine))
            {
                if (any && p.Cat) continue;
                if (send) { if (p.along) PetBook.Along(p, false); continue; }
                if (!p.along) { if (p.Cat && cats++ >= CatsOut) break; names.Add(p.name); Bring(p); }
                else if (!With(p)) { names.Add(p.name); Hurry(p); }
            }
            if (names.Count == 0) return;
            string who = Names(names);
            pages.Say(send ? $"{who} {(names.Count == 1 ? "heads" : "head")} home." : any ? $"Here {(names.Count == 1 ? "comes" : "come")} {who}!" : $"{who} {(names.Count == 1 ? "hops into the saddlebag" : "hop into your bags")}.", 3.5f);
        }

        /// <summary>One that fell behind comes now, from behind you or else right beside you.</summary>
        void Hurry(PetInfo p)
        {
            var m = mates.Find(q => q.info == p);
            if (m == null) { Match(); return; }
            if (m.pet != null && m.at == At.Ground) { m.at = At.Away; m.pet.gameObject.SetActive(false); }
            m.waitTo = 0f;
            m.tries = 5;
        }

        string CallWords => Sends ? (Time.time < sureTo ? "Tap again" : "Send home") : Dogs(p => true) ? "Call dogs" : "Call cat";

        // ------------------------------------------------------------------ how each one sits

        /// <summary>How far a sitting pet reaches behind and ahead of its middle, its width and its height, in meters, without the
        /// tail (measured from the models).</summary>
        static readonly Dictionary<string, Vector4> Sits = new Dictionary<string, Vector4>
        {
            { "yorkie_adult", new Vector4(.16f, .38f, .30f, .37f) }, { "jackrussell_adult", new Vector4(.09f, .36f, .21f, .42f) },
            { "slimcat_adult", new Vector4(.05f, .26f, .17f, .30f) }, { "siamese_adult", new Vector4(.04f, .26f, .15f, .30f) },
            { "british_adult", new Vector4(.10f, .32f, .23f, .31f) }, { "corgi_adult", new Vector4(.22f, .48f, .27f, .51f) },
            { "corgi_young", new Vector4(.14f, .29f, .19f, .32f) }, { "dalmatian_young", new Vector4(.05f, .28f, .16f, .34f) },
            { "shepherd_young", new Vector4(.10f, .41f, .29f, .44f) }, { "bordercollie_young", new Vector4(.08f, .25f, .16f, .31f) },
            { "bernese_young", new Vector4(.11f, .34f, .29f, .40f) }, { "greatdane_young", new Vector4(.04f, .35f, .21f, .45f) },
            { "shepherd_adult", new Vector4(.19f, .84f, .47f, .85f) }, { "greatdane_adult", new Vector4(.11f, .81f, .43f, 1.01f) },
            { "bernese_adult", new Vector4(.17f, .72f, .51f, .80f) }, { "dalmatian_adult", new Vector4(.12f, .68f, .39f, .67f) },
            { "bordercollie_adult", new Vector4(.11f, .50f, .30f, .58f) },
        };

        static Vector4 Sit(PetInfo p)
        {
            if (Sits.TryGetValue(p.Body, out var s)) return s;
            var m = PetMoves.Load(p.Body);
            return m == null ? new Vector4(.1f, .25f, .2f, .3f) : new Vector4(m.length * 0.2f, m.length * 0.5f, m.width, m.height);
        }

        /// <summary>Small enough for the saddle pouch: cats, small dogs and puppies.</summary>
        public static bool FitsPouch(PetInfo p) { var s = Sit(p); return p.Cat || s.x + s.y <= 0.55f && s.w <= 0.46f; }

        /// <summary>Gives everyone a place: in the car or truck, in the pouch, or on their own feet.</summary>
        void Seats()
        {
            foreach (var m in mates) if (m.pet == null && !m.leaving) Make(m);
            rider = packer = null;
            if (inside == null && player != null && player.Riding)
            {
                var small = Small();
                if (small.Count > 0) rider = small[0];
                if (small.Count > 1 && pack != null) packer = small[1];
            }
            if (inside != null) { Load(inside); return; }
            ClearGlass(null);
            foreach (var m in mates)
            {
                if (m.pet == null) continue;
                if (m == rider && Pouch(player.Mount, m.info)) { Hold(m, At.Pouch, pouch, PouchSeat(m.info), "Sit", true); continue; }
                if (m == packer) { InPack(m); continue; }
                if (m.at == At.Pouch || m.at == At.Pack || m.at == At.Vehicle) Down(m);
            }
            if (rider == null) DropPouch();
            int n = 0;
            foreach (var m in mates) if (m != rider && m != packer) m.side = n++;
        }

        /// <summary>The ones that ride in a bag, first the one for the saddlebag: cats, then the smallest dogs.</summary>
        List<Mate> Small()
        {
            var l = mates.FindAll(m => !m.leaving && m.pet != null && FitsPouch(m.info));
            l.Sort((a, b) => a.info.Cat != b.info.Cat ? (a.info.Cat ? -1 : 1) : Sit(a.info).w.CompareTo(Sit(b.info).w));
            return l;
        }

        /// <summary>Someone belongs in a bag and is not, or the other way round.</summary>
        bool Misplaced()
        {
            if (!player.Riding) return rider != null || packer != null;
            if (rider != null && pouchOn != player.Mount) return true;
            int bagged = 0;
            foreach (var m in mates) if (m.pet != null && !m.leaving && (m.at == At.Pouch || m.at == At.Pack)) bagged++;
            return bagged != Mathf.Min(Small().Count, pack != null ? 2 : 1);
        }

        void Make(Mate m)
        {
            if (root == null) root = new GameObject("PetsAlong").transform;
            m.pet = PetMaker.Make(m.info, root);
            if (m.pet == null) return;
            m.pet.enabled = false;                     // the pack moves it
            m.at = At.Away;
            m.pet.gameObject.SetActive(false);
        }

        static void Hold(Mate m, At at, Transform parent, Vector3 local, string pose, bool tuck)
        {
            m.at = at;
            m.air = false; m.speed = 0f;
            var t = m.pet.transform;
            t.SetParent(parent, false);
            t.localPosition = local;
            t.localRotation = Quaternion.identity;
            m.pet.gameObject.SetActive(true);
            m.pet.motion.Set(pose, Random.value * 2f);
            Tuck(m, tuck);
        }

        /// <summary>In a bag the tail is inside with the rest of it.</summary>
        static void Tuck(Mate m, bool on)
        {
            foreach (var t in m.pet.motion.GetComponentsInChildren<Transform>(true))
                if (t.name == "Tail1") t.localScale = on ? Vector3.one * 0.02f : Vector3.one;
        }

        /// <summary>Out of the pouch or the car, onto the ground beside you.</summary>
        void Down(Mate m)
        {
            m.pet.transform.SetParent(root, false);
            Tuck(m, false);
            m.pet.motion.Set("Stand", 0f);
            m.at = At.Away;
            m.arrive = true;
            if (!Beside(m)) m.pet.gameObject.SetActive(false);
        }

        bool Beside(Mate m)
        {
            var body = Leader;
            for (int k = 0; k < 6; k++)
            {
                int i = m.side + k;
                var p = body.position + body.right * ((i % 2 == 0 ? 1f : -1f) * (player.Riding ? 1.7f : 1.0f)) - body.forward * (0.5f + i / 2 * 1.1f);
                if (Clear(body.position + Vector3.up * 0.7f, p + Vector3.up * 0.7f) && Stand(m, p, body.position.y)) return true;
            }
            return false;
        }

        /// <summary>Puts a pet on its feet at a spot, if there is dry ground there.</summary>
        bool Stand(Mate m, Vector3 p, float near, float? yaw = null)
        {
            p.y = near;
            if (!Ground(p, 2.2f, 4f, out var g, out _)) return false;
            p.y = g;
            if (RanchWater.SurfaceDepth(p) > m.pet.Height * 0.4f) return false;
            if (World.WorldSlide.On(p)) return false;                       // never on a water slide (B2021)
            m.at = At.Ground;
            m.y = g; m.up = 0f; m.air = false; m.speed = 0f; m.stuck = 0f; m.still = 0f; m.goal = p; m.spot = null; m.seek = 0f;
            m.yaw = yaw ?? Leader.eulerAngles.y;
            m.pet.transform.SetPositionAndRotation(p, Quaternion.Euler(0f, m.yaw, 0f));
            m.pet.gameObject.SetActive(true);
            return true;
        }

        // ------------------------------------------------------------------ the ground and what is in the way

        Transform Leader => player.Riding ? player.Mount.transform : player.transform;

        bool Mine(Collider c)
        {
            var t = c.transform;
            return t.IsChildOf(player.transform) || player.Riding && t.IsChildOf(player.Mount.transform) || root != null && t.IsChildOf(root);
        }

        bool Ground(Vector3 p, float over, float under, out float y, out Vector3 normal)
        {
            int n = Physics.RaycastNonAlloc(p + Vector3.up * over, Vector3.down, hits, over + under, ~0, QueryTriggerInteraction.Ignore);
            y = float.MinValue; normal = Vector3.up;
            for (int i = 0; i < n; i++)
                if (hits[i].point.y > y && !Mine(hits[i].collider)) { y = hits[i].point.y; normal = hits[i].normal; }
            return y > float.MinValue;
        }

        /// <summary>A step from here with this much body in front, kept out of what is solid: along its side when it can go on.</summary>
        Vector3 Along(Vector3 from, Vector3 step, float body)
        {
            for (int pass = 0; pass < 2; pass++)
            {
                float far = step.magnitude;
                if (far < 1e-4f) return Vector3.zero;
                int n = Physics.RaycastNonAlloc(from, step / far, hits, far + body, ~0, QueryTriggerInteraction.Ignore), first = -1;
                for (int i = 0; i < n; i++)
                    if (!Mine(hits[i].collider) && hits[i].normal.y < 0.6f && (first < 0 || hits[i].distance < hits[first].distance)) first = i;
                if (first < 0) return step;
                var away = hits[first].normal; away.y = 0f;
                if (away.sqrMagnitude < 0.04f) return step;            // a slope or a step, not a side
                away.Normalize();
                step -= away * Mathf.Min(0f, Vector3.Dot(step, away));
            }
            return Clear(from, from + step.normalized * (step.magnitude + body)) ? step : Vector3.zero;
        }

        bool Clear(Vector3 a, Vector3 b)
        {
            var d = b - a;
            float far = d.magnitude;
            if (far < 0.05f) return true;
            int n = Physics.RaycastNonAlloc(a, d / far, hits, far, ~0, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++) if (!Mine(hits[i].collider) && hits[i].normal.y < 0.6f) return false;
            return true;
        }

        /// <summary>The newest point of the way you went that it can see and isn't at yet.</summary>
        bool Trail(Vector3 p, Vector3 eye, float knee, out Vector3 way)
        {
            for (int i = trail.Count - 1; i >= 0 && i > trail.Count - 26; i--)
            {
                way = trail[i];
                if ((way - p).sqrMagnitude > 0.2f && Clear(eye, way + Vector3.up * knee)) return true;
            }
            way = p;
            return false;
        }

        /// <summary>You stand still: it picks one free spot by you and keeps it. With its own place taken (your horse, a wall, another pet)
        /// it takes the nearest free one, and with none it sits where it is, so it never turns around and around (B1863).</summary>
        void Settle(Mate m, Transform body, Vector3 place, Vector3 eye, float knee)
        {
            var p = m.pet.transform.position;
            if (m.spot.HasValue && Flat(body.position - m.spotFor) < 0.6f && (m.spotHere || Free(m, body, m.spot.Value))) { m.goal = m.spot.Value; return; }
            bool resting = m.still > 0f;
            m.spot = null; m.spotHere = false; m.seek = 0f;
            if (resting && Flat(body.position - p) < 2.4f && Free(m, body, p)) { Take(m, body, p); return; }
            m.still = 0f;
            if (Open(m, body, place, eye, knee)) { Take(m, body, place); return; }
            float best = float.MaxValue;
            var pick = p;
            float half = m.pet.Length * 0.5f;
            for (int k = 0; k < 16; k++)
            {
                float hand = k % 2 == 0 ? 1f : -1f;
                int row = k / 2 % 4, ring = k / 8;
                Vector3 local;
                if (player.Riding) local = new Vector3(hand * (1.55f + ring * 0.7f), 0f, 0.5f - row * 1.1f);
                else local = Quaternion.Euler(0f, hand * (65f + row * 32f), 0f) * Vector3.forward * (0.95f + half * 0.5f + ring * 0.7f);
                var at = body.TransformPoint(local);
                float d = Flat(at - p);
                if (d < best && Open(m, body, at, eye, knee)) { best = d; pick = at; }
            }
            if (best < float.MaxValue) { Take(m, body, pick); return; }
            // None it can see from here: along the way you went, as long as that brings it nearer.
            if (Trail(p, eye, knee, out var way) && Flat(body.position - way) < Flat(body.position - p) - 0.3f) { m.goal = way; return; }
            StayHere(m, body);
        }

        static float Flat(Vector3 v) { v.y = 0f; return v.magnitude; }

        void Take(Mate m, Transform body, Vector3 at) { m.spot = m.goal = at; m.spotFor = body.position; m.best = float.MaxValue; }

        void StayHere(Mate m, Transform body)
        {
            Take(m, body, m.pet.transform.position);
            m.spotHere = true; m.seek = 0f;
        }

        bool Open(Mate m, Transform body, Vector3 at, Vector3 eye, float knee) =>
            Clear(body.position + Vector3.up * 0.9f, at + Vector3.up * 0.9f) && Clear(eye, at + Vector3.up * knee) && Free(m, body, at);

        /// <summary>Room for it to stand there: level enough, dry, and not in you, your horse, another pet or anything solid.</summary>
        bool Free(Mate m, Transform body, Vector3 at)
        {
            float half = m.pet.Length * 0.5f;
            var side = body.InverseTransformPoint(at);
            if (Mathf.Abs(side.x) < (player.Riding ? 0.95f : 0.45f) && Mathf.Abs(side.z) < (player.Riding ? 1.7f + half : 0.45f)) return false;
            foreach (var o in mates)
            {
                if (o == m || o.at != At.Ground || o.pet == null || o.leaving) continue;
                if (Flat(at - (o.spot ?? o.pet.transform.position)) < 0.35f + (half + o.pet.Length * 0.5f) * 0.55f) return false;
            }
            at.y = body.position.y;
            if (!Ground(at, 1f, 1.8f, out float g, out _) || g - body.position.y > 0.6f) return false;
            at.y = g;
            if (RanchWater.SurfaceDepth(at) > m.pet.Height * 0.4f || World.WorldSlide.On(at)) return false;
            float r = Mathf.Max(0.18f, half * 0.7f);
            if (player.InHorse(at, r)) return false;        // its physics body is only a post at its middle
            int n = Physics.OverlapCapsuleNonAlloc(at + Vector3.up * (r + 0.15f), at + Vector3.up * Mathf.Max(r + 0.15f, 0.95f), r, near, ~0, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++) if (!(near[i] is TerrainCollider) && !Mine(near[i])) return false;
            return true;
        }

        bool Seen(Vector3 p)
        {
            var cam = Camera.main;
            if (cam == null) return false;
            var v = cam.WorldToViewportPoint(p + Vector3.up * 0.3f);
            return v.z > 0f && v.x > -0.08f && v.x < 1.08f && v.y > -0.1f && v.y < 1.1f;
        }

        /// <summary>Comes up from behind, out of your sight: along the way you came, or from the ground behind the camera.</summary>
        bool FromBehind(Mate m)
        {
            var body = Leader;
            var cam = Camera.main;
            for (int i = trail.Count - 1; i >= 0; i--)
            {
                float d = Vector3.Distance(trail[i], body.position);
                if (d < 7f) continue;
                if (d > 26f) break;
                if (!Seen(trail[i]) && Stand(m, trail[i], trail[i].y)) return true;
            }
            var back = cam != null ? cam.transform.position - body.position : -body.forward;
            back.y = 0f;
            if (back.sqrMagnitude < 0.1f) back = -body.forward;
            back.Normalize();
            for (int k = 0; k < 7; k++)
            {
                var p = body.position + Quaternion.Euler(0f, (k + 1) / 2 * (k % 2 == 0 ? 22f : -22f), 0f) * back * (player.Riding ? 13f : 9f);
                if (!Seen(p) && Clear(body.position + Vector3.up * 1.2f, p + Vector3.up * 1.2f) && Stand(m, p, body.position.y)) return true;
            }
            return false;
        }

        // ------------------------------------------------------------------ each moment

        void Update()
        {
            RanchHud.ActionLift = Calls ? 1 : 0;      // the riding buttons make room under Get off for the pets' button (B1965)
            if (player == null) return;
            float dt = Mathf.Min(Time.deltaTime, 0.05f);
            if (dt <= 0f) return;
            var ride = Trailer.HorseRig.OnTrip != null ? Trailer.HorseRig.OnTrip : Vehicles.VehicleDrive.Current;
            Wear();
            if (ride != inside || Time.time >= nextSeats && inside == null && ride == null && Misplaced()) { nextSeats = Time.time + 1f; inside = ride; Seats(); }
            bool hide = CityLife.BusRide.Riding || !player.enabled && inside == null;
            var body = Leader;
            var here = body.position;
            var moved = here - was; was = here;
            if (moved.magnitude > 12f)                       // the map, a passage, a stable: everyone arrives with you
            {
                trail.Clear(); flow = Vector3.zero;
                if (inside == null) foreach (var m in mates) if (m.at == At.Ground) { m.at = At.Away; m.pet.gameObject.SetActive(false); m.waitTo = Time.time + 0.6f; m.arrive = true; }
                moved = Vector3.zero;
            }
            moved.y = 0f;
            flow = Vector3.Lerp(flow, moved / dt, 1f - Mathf.Exp(-7f * dt));
            if (flow.magnitude > 0.25f) calmSince = Time.time;
            if (trail.Count == 0 || Vector3.Distance(trail[trail.Count - 1], here) > 0.8f)
            {
                trail.Add(here);
                if (trail.Count > 48) trail.RemoveAt(0);
            }
            for (int i = mates.Count - 1; i >= 0; i--)
            {
                var m = mates[i];
                if (m.pet == null)
                {
                    if (m.leaving) { mates.RemoveAt(i); continue; }
                    if (Time.time < m.waitTo) continue;
                    m.waitTo = Time.time + 2f;                // its horse or car was put away with it: made again
                    Make(m);
                    continue;
                }
                if (m.leaving && (m.at != At.Ground || !Seen(m.pet.transform.position) || Vector3.Distance(m.pet.transform.position, here) > 45f))
                {
                    Destroy(m.pet.gameObject);
                    mates.RemoveAt(i);
                    if (rider == m) { rider = null; DropPouch(); }
                    if (packer == m) packer = null;
                    continue;
                }
                if (m.at == At.Pouch || m.at == At.Pack || m.at == At.Vehicle) continue;
                if (hide) { if (m.at == At.Ground) { m.at = At.Away; m.pet.gameObject.SetActive(false); } continue; }
                if (m.at == At.Away)
                {
                    if (Time.time < m.waitTo || player.Swimming || player.Riding && player.Mount.Swimming) continue;
                    m.waitTo = Time.time + 0.7f;
                    // Called while you ride or walk they run up from behind; after a jump across the map they are just there.
                    bool stands = m.start.HasValue && Stand(m, m.start.Value, m.start.Value.y, m.yaw) || (m.arrive ? Beside(m) || FromBehind(m) : FromBehind(m) || ++m.tries > 5 && Beside(m));
                    if (stands) { m.start = null; m.arrive = false; m.tries = 0; }
                    continue;
                }
                if (!m.pet.busy) Move(m, body, dt);
            }
        }

        void Move(Mate m, Transform body, float dt)
        {
            var t = m.pet.transform;
            var p = t.position;
            var motion = m.pet.motion;
            float half = m.pet.Length * 0.5f;
            var gap = body.position - p; gap.y = 0f;
            if (gap.magnitude > Lost || m.stuck > 4f && !Seen(p))
            {
                if (gap.magnitude > Lost * 2f || !Seen(p)) { if (!m.leaving) { m.at = At.Away; m.pet.gameObject.SetActive(false); m.waitTo = 0f; return; } }
            }
            // Its place: beside the horse, left and right by turns, or beside and a little behind you on foot.
            int row = m.side / 2;
            float across = (m.side % 2 == 0 ? 1f : -1f) * (player.Riding ? 1.55f + row * 0.25f : 0.85f + half * 0.4f);
            float ahead = player.Riding ? 0.5f - row * 1.7f : -0.35f - half * 0.5f - row * 1.15f;
            if (m.leaving) m.goal = p - gap.normalized * 8f;
            else if (Time.time >= m.lookAt)
            {
                m.lookAt = Time.time + 0.15f + m.side * 0.013f;
                float knee = Mathf.Max(0.25f, m.pet.Height * 0.55f);
                var eye = new Vector3(p.x, m.y + knee, p.z);
                var place = body.TransformPoint(new Vector3(across, 0f, ahead));
                if (flow.magnitude < 0.3f) Settle(m, body, place, eye, knee);
                else
                {
                    m.spot = null; m.seek = 0f;
                    m.goal = place;
                    bool open = Clear(body.position + Vector3.up * 0.9f, place + Vector3.up * 0.9f) && Clear(eye, place + Vector3.up * knee);
                    // Something is between: it takes the way you went, from the newest point it can see.
                    if (!open && Trail(p, eye, knee, out var way)) m.goal = way;
                }
            }
            var to = m.goal - p; to.y = 0f;
            float dist = to.magnitude;
            // Under your feet, or about to be, it gets up and steps aside, also out of a rest (B1903).
            float spare = player.Riding ? 0.55f : 0.38f;
            bool underfoot = !m.leaving && !m.air && (m.pet.Covers(body.position, spare) || flow.magnitude > 0.3f && (m.pet.Covers(body.position + flow * 0.3f, spare) || m.pet.Covers(body.position + flow * 0.6f, spare)));
            if (underfoot) { m.spot = null; m.seek = 0f; }
            bool rest = !m.leaving && !underfoot && !player.InHorse(p, 0.05f) && flow.magnitude < 0.3f && dist < (m.still > 0f ? 1.1f : 0.3f);
            if (rest)
            {
                m.speed = Mathf.MoveTowards(m.speed, 0f, 8f * dt);
                m.still += dt; m.stuck = 0f; m.seek = 0f;
                if (motion.OnFeet) motion.Halt();
                float calm = Time.time - calmSince;
                if (calm > 2.5f + m.side * 0.7f && motion.Settled) motion.Take(calm > 25f ? "Lie" : "Sit");
                return;
            }
            m.still = 0f;
            if (m.spot.HasValue && !m.leaving && !m.air)
            {
                if (dist < m.best - 0.1f) { m.best = dist; m.seek = 0f; }
                else if ((m.seek += dt) > 2.5f) { StayHere(m, body); return; }       // it can't get there: no circling
            }
            if (!motion.OnFeet && !m.air) { if (motion.Pose != "Stand") motion.Take("Stand"); return; }       // getting up first
            var want = (m.leaving ? Vector3.zero : flow) + to * (dist < 3f ? 1.5f : 1.1f);
            // Not into the horse, you or each other.
            var side = body.InverseTransformPoint(p);
            float wide = player.Riding ? 0.95f : 0.5f, longish = player.Riding ? 1.7f : 0.5f;
            if (Mathf.Abs(side.x) < wide && Mathf.Abs(side.z) < longish + half) want += body.right * ((side.x >= 0f ? 1f : -1f) * (wide - Mathf.Abs(side.x)) * 6f);
            if (underfoot)
            {
                // Straight aside from the way you walk, to the side it is on; from someone standing still, straight away.
                Vector3 from = p - body.position; from.y = 0f;
                if (flow.magnitude > 0.3f) from -= flow.normalized * Vector3.Dot(from, flow.normalized);
                if (from.sqrMagnitude < 0.0004f) from = body.right * (m.side % 2 == 0 ? 1f : -1f);
                want = (flow.magnitude > 0.3f ? flow * 0.5f : Vector3.zero) + from.normalized * 2.6f;
            }
            foreach (var o in mates)
            {
                if (o == m || o.at != At.Ground || o.pet == null) continue;
                var off = p - o.pet.transform.position; off.y = 0f;
                float room = 0.35f + (half + o.pet.Length * 0.5f) * 0.55f, d = off.magnitude;
                if (d < room) want += (d > 0.01f ? off / d : body.right) * (room - d) * 4f;
            }
            float top = Mathf.Max(6.5f, (motion.Moves.runSpeed > 0f ? motion.Moves.runSpeed : motion.Moves.trotSpeed) * 2.4f);
            float fast = Mathf.Min(want.magnitude, top);
            if (want.sqrMagnitude > 0.01f && !m.air)
            {
                float aim = Mathf.Atan2(want.x, want.z) * Mathf.Rad2Deg;
                // A wall or a tree ahead: the first way round that is open. A low fence is jumped.
                float look = 0.45f + half + m.speed * 0.3f;
                if (m.spot.HasValue && !m.leaving) look = Mathf.Min(look, dist + 0.1f);        // what stands behind its spot is not in its way
                var low = new Vector3(p.x, m.y + Mathf.Max(0.22f, m.pet.Height * 0.4f), p.z);
                if (Time.time >= m.sideUntil && !Clear(low, low + Quaternion.Euler(0f, aim, 0f) * Vector3.forward * look))
                {
                    var high = new Vector3(p.x, m.y + 1.05f, p.z);
                    if (player.Riding && m.pet.Height > 0.3f && m.speed > 1.5f && Clear(high, high + Quaternion.Euler(0f, aim, 0f) * Vector3.forward * (look + 1f)))
                    {
                        m.air = true; m.up = 4.4f;
                    }
                    else
                    {
                        for (int k = 1; k <= 8; k++)
                        {
                            float turn = aim + (k + 1) / 2 * 28f * ((k % 2 == 0) == (m.side % 2 == 0) ? 1f : -1f);
                            if (!Clear(low, low + Quaternion.Euler(0f, turn, 0f) * Vector3.forward * look)) continue;
                            aim = turn; break;
                        }
                        fast = Mathf.Min(fast, 3.5f);
                    }
                }
                float off = Mathf.Abs(Mathf.DeltaAngle(m.yaw, aim));
                m.yaw = Mathf.MoveTowardsAngle(m.yaw, aim, (m.speed > 4f ? 200f : 330f) * dt);
                if (off > 60f) fast = Mathf.Min(fast, Mathf.Max(0.3f, motion.Moves.walkSpeed));
            }
            m.speed = Mathf.MoveTowards(m.speed, fast, (fast > m.speed ? 7f : 10f) * dt);
            var step = Quaternion.Euler(0f, m.yaw, 0f) * Vector3.forward * (m.speed * dt);
            // Never into furniture, a wall or a fence, also when no way round it is open: along it, or not at all (B1909).
            bool held = false;
            if (!m.air && step.sqrMagnitude > 1e-8f)
            {
                var chest = new Vector3(p.x, m.y + Mathf.Max(0.22f, m.pet.Height * 0.4f), p.z);
                var free = Along(chest, step, 0.08f + half * 0.7f);
                held = free.magnitude < step.magnitude * 0.3f;
                step = free;
            }
            // Nor through you: you are part of the pack, so the casts above leave you out (B2022; user: "Other person too",
            // after people walked through you). On foot it stops short of your body rather than step into it; a horse you
            // ride is kept clear below with the other horses.
            if (!m.air && !player.Riding && step.sqrMagnitude > 1e-8f)
            {
                Vector3 you = player.transform.position, now = p - you, then = p + step - you;
                now.y = then.y = 0f;
                float room = 0.32f + half * 0.6f;
                if (then.magnitude < room && then.sqrMagnitude < now.sqrMagnitude) { step = Vector3.zero; held = true; }
            }
            var next = p + step;
            next.y = m.y;
            // Nor through a horse, whose physics body is only a post at its middle (B1911): out from its trunk, legs and neck, head
            // and tail end alike, at a trot at most so that it steps aside instead of jumping there.
            if (!m.air)
            {
                var along = Quaternion.Euler(0f, m.yaw, 0f) * Vector3.forward * (half * 0.75f);
                Vector3 fore = player.OutOfHorses(next + along, 0.1f), aft = player.OutOfHorses(next - along, 0.1f);
                var outOf = fore.sqrMagnitude > aft.sqrMagnitude ? fore : aft;
                if (outOf.sqrMagnitude > 1e-6f)
                {
                    next += Vector3.ClampMagnitude(outOf, Mathf.Max(m.speed, 2.2f) * dt * 1.2f);
                    if (Flat(next - p) < m.speed * dt * 0.3f) held = true;
                }
            }
            bool ok = Ground(next, m.air ? 0.1f : 0.75f, 2.5f, out float g, out var normal);
            if (ok && !m.air && g - m.y > 0.45f) ok = false;                                   // too high to step up on
            if (ok && RanchWater.SurfaceDepth(new Vector3(next.x, g, next.z)) > m.pet.Height * 0.55f) ok = false;        // it waits on the bank
            // Nor onto a water slide's flume, rim or platform (B2021; user: "Dogs randomly on edge of slide"): it waits at the foot.
            if (ok && World.WorldSlide.On(new Vector3(next.x, g, next.z))) ok = false;
            if (!ok && !m.air)
            {
                m.stuck += dt; m.speed = Mathf.MoveTowards(m.speed, 0f, 20f * dt);
                motion.Halt();
                t.rotation = Quaternion.Euler(m.pitch, m.yaw, 0f);
                return;
            }
            m.stuck = m.speed < 0.2f || held ? m.stuck + dt : 0f;
            if (m.air || m.y - g > 0.5f)
            {
                m.air = true;
                m.up -= 9.8f * dt;
                m.y += m.up * dt;
                if (ok && m.y <= g && m.up < 0f) { m.y = g; m.air = false; m.up = 0f; }
                if (!ok && m.up < -12f) { m.at = At.Away; m.pet.gameObject.SetActive(false); m.air = false; return; }
            }
            else m.y = Mathf.MoveTowards(Mathf.Lerp(m.y, g, 1f - Mathf.Exp(-16f * dt)), g, 0.05f * dt);
            var face = Quaternion.Euler(0f, m.yaw, 0f) * Vector3.forward;
            float slope = m.air ? Mathf.Clamp(-m.up * 7f, -28f, 28f) : Mathf.Clamp(Mathf.Atan2(Vector3.Dot(normal, face), normal.y) * Mathf.Rad2Deg, -35f, 35f);
            m.pitch = Mathf.Lerp(m.pitch, slope, 1f - Mathf.Exp(-9f * dt));
            t.SetPositionAndRotation(new Vector3(next.x, m.y, next.z), Quaternion.Euler(m.pitch, m.yaw, 0f));
            if (m.speed > 0.06f) motion.Walk(m.speed); else motion.Halt();
        }

        // ------------------------------------------------------------------ the saddle pouch (B1745)

        void DropPouch()
        {
            foreach (var m in mates)
                if (m.at == At.Pouch && m.pet != null) { m.pet.transform.SetParent(root, false); Tuck(m, false); m.at = At.Away; m.pet.gameObject.SetActive(false); }
            if (pouch != null) Kill(pouch.gameObject);
            pouch = null; pouchOn = null;
        }

        static void Kill(Object o) { if (Application.isPlaying) Destroy(o); else DestroyImmediate(o); }

        const float PouchWide = 0.36f, PouchLong = 0.40f, PouchDeep = 0.21f;

        static Vector2 PouchScale(PetInfo p)
        {
            var s = Sit(p);
            return new Vector2(Mathf.Clamp((s.z + 0.09f) / PouchWide, 0.78f, 1.1f), Mathf.Clamp((s.x + s.y + 0.06f) / PouchLong, 0.8f, 1.35f));
        }

        /// <summary>Head and shoulders over the rim, the rest of it inside.</summary>
        static Vector3 PouchSeat(PetInfo p)
        {
            var s = Sit(p);
            return new Vector3(0f, Mathf.Max(0.05f, PouchDeep - 0.42f * s.w), (s.x - s.y) * 0.5f);
        }

        /// <summary>Straps the pouch to the horse's back behind the saddle: on top of the skin there, tilted the way the back runs.</summary>
        bool Pouch(RanchHorse horse, PetInfo p)
        {
            if (horse == null || horse.seat == null) return false;
            if (pouch != null && pouchOn == horse) { Fit(p); return true; }
            DropPouch();
            var prefab = Resources.Load<GameObject>("Pets/Things/PetPouch");
            if (prefab == null) { Debug.LogWarning("[Pets] no saddle pouch"); return false; }
            var h = horse.transform;
            var size = PouchScale(p);
            // Behind the cantle, which stands a hand and a half behind the rider's seat.
            float front = h.InverseTransformPoint(horse.seat.position).z - 0.29f, mid = front - PouchLong * size.y * 0.5f;
            float seat = h.InverseTransformPoint(horse.seat.position).y;
            float fore = float.MinValue, aft = float.MinValue;
            foreach (var smr in horse.GetComponentsInChildren<SkinnedMeshRenderer>(false))
            {
                if (!smr.enabled || smr.sharedMesh == null || smr.sharedMesh.vertexCount < 1200) continue;
                string n = smr.name.ToLowerInvariant();
                if (n.Contains("tail") || n.Contains("mane") || n.Contains("hair")) continue;
                var pts = RanchRider.DrawnPoints(smr, horse.name);
                if (pts == null) continue;
                foreach (var w in pts)
                {
                    var l = h.InverseTransformPoint(w);
                    if (Mathf.Abs(l.x) > 0.09f || l.y > seat + 0.25f || l.y < seat - 0.6f) continue;
                    if (Mathf.Abs(l.z - (mid + 0.12f)) < 0.07f) fore = Mathf.Max(fore, l.y);
                    if (Mathf.Abs(l.z - (mid - 0.12f)) < 0.07f) aft = Mathf.Max(aft, l.y);
                }
            }
            if (fore == float.MinValue) fore = aft;
            if (aft == float.MinValue) aft = fore;
            if (fore == float.MinValue) { fore = aft = seat - 0.12f; Debug.LogWarning($"[Pets] no back found on {horse.name} for the pouch"); }
            if (!Application.isPlaying) Debug.Log($"[Pets] pouch on {horse.name}: middle {mid:0.00} m, back {fore:0.00} to {aft:0.00} m high, seat {seat:0.00}");
            pouch = new GameObject("PetPouch").transform;
            pouch.SetParent(h, false);
            pouch.localPosition = new Vector3(0f, (fore + aft) * 0.5f - 0.004f, mid);
            pouch.localRotation = Quaternion.Euler(Mathf.Clamp(Mathf.Atan2(aft - fore, 0.24f) * Mathf.Rad2Deg, -14f, 14f), 0f, 0f);
            var model = Instantiate(prefab, pouch);
            model.name = "Leather";
            model.transform.localPosition = Vector3.zero;
            foreach (var r in model.GetComponentsInChildren<Renderer>()) r.sharedMaterial = PetGoods.Stuff(PetGoods.Saddlebag);
            pouchOn = horse;
            // It moves with the horse's back.
            Transform bone = horse.backBone;
            float best = float.MaxValue;
            foreach (var smr in horse.GetComponentsInChildren<SkinnedMeshRenderer>(false))
                foreach (var b in smr.bones)
                {
                    if (b == null || b.name.IndexOf("spine", System.StringComparison.OrdinalIgnoreCase) < 0) continue;
                    float d = (b.position - pouch.position).sqrMagnitude;
                    if (d < best) { best = d; bone = b; }
                }
            if (bone != null) pouch.SetParent(bone, true);
            Fit(p);
            return true;
        }

        void Fit(PetInfo p)
        {
            var leather = pouch.Find("Leather");
            var s = PouchScale(p);
            if (leather != null) leather.localScale = new Vector3(s.x, 1f, s.y);
        }

        // ------------------------------------------------------------------ in the car, the truck and the trailer (B1744)

        /// <summary>A stretch of floor or seat in a vehicle, from its front to its back in the vehicle's own space. The seat backs lie
        /// between the stretches, so nobody sits in one; a big dog's head may lean over the seat in front.</summary>
        class Lane
        {
            public readonly Transform on;
            public readonly float x, from, floor, roof;
            public readonly bool lean;
            public float to;
            public Lane(Transform on, float x, float from, float to, float floor, float roof, bool lean) { this.on = on; this.x = x; this.from = from; this.to = to; this.floor = floor; this.roof = roof; this.lean = lean; }
            /// <summary>The room a pet takes up here, from its rump forward.</summary>
            public float Need(Vector4 s) => s.x + (lean && s.w > 0.55f ? s.y * 0.58f : s.y) + 0.03f;
        }

        void Load(Vehicles.VehicleDrive v)
        {
            DropPouch();
            packer = null;
            var lanes = new List<Lane>();
            var on = v.transform;
            // Beside you, behind you and in the back. In the cabs the seats are at the window sills, 1.16 m up; a big dog
            // sits lower so its head stays under the roof.
            if (v.trailer != null || v.displayName == "truck")
            {
                // The heavy-duty pickup that hauls the trailer is the same body made 7% wider, 12% longer and 10% taller
                // on bigger tires (Tools/blender/build_truck_hd.py, B1979), so its seats and bed are where these give.
                bool hd = v.trailer != null && Trailer.HorseRig.HeavyDuty;
                float X(float x) => hd ? x * 1.07f : x;
                float Z(float z) => hd ? z * 1.12f : z;
                float H(float h) => hd && h < 8f ? (h - 0.376f) * 1.10f + 0.494f : h;
                lanes.Add(new Lane(on, X(0.40f), Z(0.75f), Z(0.16f), H(1.16f), H(1.57f), false));
                for (int e = 1; e >= -1; e -= 2) lanes.Add(new Lane(on, X(0.40f) * e, Z(-0.04f), Z(-0.56f), H(1.165f), H(1.57f), true));
                for (int e = 1; e >= -1; e -= 2) lanes.Add(new Lane(on, X(0.28f) * e, Z(-1.12f) - (hd ? 0.12f : 0f), Z(-2.36f), H(0.655f), 9f, false));
                if (v.trailer != null && !Trailer.HorseRig.HorsesIn)
                    for (int e = 1; e >= -1; e -= 2) lanes.Add(new Lane(v.trailer.transform, 0.45f * e, -2.1f, -5.2f, 0.845f, 9f, false));
            }
            else
            {
                lanes.Add(new Lane(on, 0.42f, 0.62f, -0.17f, 1.155f, 1.56f, false));
                for (int e = 1; e >= -1; e -= 2) lanes.Add(new Lane(on, 0.42f * e, -0.34f, -1.03f, 1.17f, 1.56f, true));
                for (int e = 1; e >= -1; e -= 2) lanes.Add(new Lane(on, 0.34f * e, -1.20f, -2.03f, 1.19f, 1.56f, true));
            }
            var order = new List<Mate>();
            foreach (var m in mates) if (m.pet != null && !m.leaving) order.Add(m);
            order.Sort((a, b) => Sit(a.info).w.CompareTo(Sit(b.info).w));             // the little ones in front, by you
            foreach (var m in order)
            {
                var s = Sit(m.info);
                Lane l = null;
                foreach (var q in lanes) if (q.from - q.to >= q.Need(s)) { l = q; break; }
                if (l == null) { m.at = At.Vehicle; m.pet.gameObject.SetActive(false); continue; }
                Hold(m, At.Vehicle, l.on, new Vector3(l.x, Mathf.Min(l.floor, l.roof - s.w), l.to + s.x + 0.02f), "Sit", false);
                l.to += l.Need(s);
            }
            ClearGlass(order.Count > 0 ? v.transform : null);
        }

        /// <summary>With pets in the seats the windows are clearer, so you can see who is looking out.</summary>
        void ClearGlass(Transform v)
        {
            foreach (var (r, old) in cleared)
            {
                if (r == null) continue;
                foreach (var m in r.sharedMaterials) if (System.Array.IndexOf(old, m) < 0) Kill(m);
                r.sharedMaterials = old;
            }
            cleared.Clear();
            if (v == null) return;
            foreach (var r in v.GetComponentsInChildren<Renderer>())
            {
                if (r.name.IndexOf("Glass", System.StringComparison.OrdinalIgnoreCase) < 0) continue;
                var old = r.sharedMaterials;
                var now = (Material[])old.Clone();
                for (int i = 0; i < now.Length; i++)
                {
                    if (now[i] == null) continue;
                    now[i] = new Material(now[i]);
                    if (now[i].HasProperty("_BaseColor")) { var c = now[i].GetColor("_BaseColor"); c.a = Mathf.Min(c.a, 0.34f); now[i].SetColor("_BaseColor", c); }
                }
                r.sharedMaterials = now;
                cleared.Add((r, old));
            }
        }

        // ------------------------------------------------------------------ on screen

        // Under Get off, in the same column as the other riding buttons, which stand one row higher while it shows (B1965).
        static Rect CallRect() => RanchHud.ActionUnder;
        bool Calls => player != null && player.enabled && player.Riding && PetBook.Mine.Count > 0 && inside == null && !Backlog.DressageShow.Running
                      && (Backlog.Dressage.Instance == null || !Backlog.Dressage.Instance.On) && !World.WorldPanels.AnyOpen;
        bool Rows => player != null && player.enabled && RanchHud.MenuOpen && PetBook.Mine.Count > 0;

        bool Over(Vector2 gui) => Calls && CallRect().Contains(gui) || Rows && RanchHud.MenuSlot(MenuRow).Contains(gui);

        void OnGUI()
        {
            if (RanchHud.Covered) return;
            bool calls = Calls, rows = Rows;
            if (!calls && !rows) return;
            if (button == null) button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            button.fontSize = RanchHud.ButtonFont;
            if (calls && RanchHud.Button(CallRect(), CallWords, button)) Call();
            if (rows && RanchHud.Button(RanchHud.MenuSlot(MenuRow), "Pets", button)) { OpenMenus.FromList(); pages.OpenMine(); }
        }

#if UNITY_EDITOR
        /// <summary>The editor's stills: these pets with a rider's horse or in a vehicle. Destroy the object to put all back.</summary>
        public static PetPack ForStill(RanchPlayer p, Vehicles.VehicleDrive v, RanchHorse horse, string bag, params PetInfo[] who)
        {
            var go = new GameObject("PetPackStill");
            go.SetActive(false);
            var pack = go.AddComponent<PetPack>();
            pack.player = p;
            pack.root = new GameObject("PetsAlong").transform;
            foreach (var w in who) { var m = new Mate { info = w, side = pack.mates.Count }; pack.mates.Add(m); pack.Make(m); }
            if (bag != null && p.riderFigure != null) pack.Strap(p.riderFigure, false, bag);
            if (v != null) pack.Load(v);
            if (horse == null) return pack;
            var h = horse.transform;
            foreach (var m in pack.mates)
            {
                if (m.pet == null) continue;
                if (pack.rider == null && FitsPouch(m.info) && pack.Pouch(horse, m.info)) { pack.rider = m; Hold(m, At.Pouch, pack.pouch, PouchSeat(m.info), "Sit", true); m.side = -1; continue; }
                if (pack.packer == null && pack.pack != null && FitsPouch(m.info)) { pack.packer = m; pack.InPack(m); }
            }
            int n = 0;
            foreach (var m in pack.mates)
            {
                if (m.pet == null || m == pack.rider || m == pack.packer) continue;
                int row = n / 2;
                var at = h.TransformPoint(new Vector3((n % 2 == 0 ? 1f : -1f) * (1.55f + row * 0.25f), 0f, 0.5f - row * 1.7f));
                if (Physics.Raycast(at + Vector3.up * 3f, Vector3.down, out var hit, 9f, ~0, QueryTriggerInteraction.Ignore)) at.y = hit.point.y;
                m.pet.transform.SetPositionAndRotation(at, h.rotation);
                m.pet.gameObject.SetActive(true);
                m.pet.motion.Set("Run", 0.1f + n * 0.17f);
                n++;
            }
            return pack;
        }

        public void EndStill()
        {
            foreach (var m in mates) if (m.pet != null) DestroyImmediate(m.pet.gameObject);
            if (root != null) DestroyImmediate(root.gameObject);
            packer = null;
            DropPouch();
            DropPack();
            ClearGlass(null);
            DestroyImmediate(gameObject);
        }
#endif
    }
}
