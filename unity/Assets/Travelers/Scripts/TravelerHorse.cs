using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Travelers
{
    /// <summary>
    /// The horse of a traveler on the road (B790). It is not one of your horses, so it is not a RanchHorse: it walks
    /// or trots a path TravelerRoads gives it, follows the ground (and bridge decks), leans its body to the slope, and
    /// halts when someone stands in its way or talks to its rider. The rider figure (RanchRider) sits on it through
    /// IRiderMount, the same way it sits on your horse, with the same seat, stirrups, hands and reins.
    /// </summary>
    public class TravelerHorse : MonoBehaviour, IRiderMount
    {
        [Header("Built by RanchSceneBuilder.Travelers")]
        public Transform model, seatPoint, back;
        public float legSpread = 13f;
        public float[] gaits = { 0f, 1.4f, 3.2f, 5.6f, 9f };
        public string breed = "";
        public Texture2D[] coatTextures;
        public Color[] coatTints, hairTints;
        public string[] coatNames;
        public GameObject westernSaddle, westernBridle, englishSaddle, englishBridle, englishBands, halter, martingale, blanket, boots;
        public GameObject[] pads = new GameObject[0];
        /// <summary>What a traveler carries behind the saddle (built with the scene): a bedroll and a pair of saddlebags.</summary>
        public GameObject bedroll, bags;
        /// <summary>The blanket laid out flat at camp: the roll's wool without the rolled ends (TravelerCamp).</summary>
        public Material flatBlanket;
        /// <summary>The camp's things (B2111, Tools/travelers/build_camp_gear.py): a blanket, coffee pot, mug and firewood.</summary>
        public GameObject campGear;
        public Material campGearLook, campBlanket, campGround;
        public Transform riderGirl, riderBoy;

        // ---------------------------------------------------------------- IRiderMount
        Transform IRiderMount.seat => seatPoint;
        Transform IRiderMount.backBone => back;
        float IRiderMount.riderLegSpread => legSpread;
        float[] IRiderMount.gaitSpeeds => gaits;
        public float Speed { get; private set; }
        public int Gait { get; private set; }
        public bool Jumping => false;
        public bool Airborne => false;
        public bool Pivoting => false;
        public float Steering { get; private set; }

        /// <summary>The figure in the saddle now (one of riderGirl, riderBoy), or null.</summary>
        public Transform Rider { get; private set; }
        /// <summary>The coat shown now, by name ("bay", ...).</summary>
        public string CoatName { get; private set; } = "";
        public bool English { get; private set; }

        /// <summary>True while the horse is held at a halt (talking, waiting for an errand, blocked).</summary>
        [System.NonSerialized] public bool hold;
        /// <summary>Head down to graze while held (a traveler waiting by the road).</summary>
        [System.NonSerialized] public bool graze;
        /// <summary>The pace asked for: 1 walk, 2 trot.</summary>
        [System.NonSerialized] public int pace = 1;
        /// <summary>Kept to a walk while true (passing close by you).</summary>
        [System.NonSerialized] public bool easy;
        /// <summary>Riding with a companion (TravelerRoads pairs): the horse it keeps behind, or null to ride its own path.</summary>
        [System.NonSerialized] public TravelerHorse follow;
        /// <summary>How far behind the companion (m), and how far to its side (m, + right, - left).</summary>
        [System.NonSerialized] public float followBack = 4f, followSide = -1f;
        /// <summary>The rider's look toward you (added in Awake).</summary>
        public TravelerLook Look { get; private set; }

        /// <summary>Racing (RaceRivals): it rides at raceAim at racePace (m/s), at any gait up to a flat-out gallop.</summary>
        [System.NonSerialized] public bool racing;
        [System.NonSerialized] public Vector3 raceAim;
        [System.NonSerialized] public float racePace;

        readonly List<Vector3> path = new List<Vector3>();
        int next;
        float heading, pitch, roll, tempo = 1f, seatBase, groundAt;
        bool seatKnown;
        Animator animator;
        static readonly int SpeedId = Animator.StringToHash("Speed"), GrazeId = Animator.StringToHash("Graze"), TurnId = Animator.StringToHash("Turn");
        const float EnglishDrop = 0f;       // as the tack room lowers the seat (Backlog.BarnChores.Tack)

        /// <summary>True when the last point of the path has been reached.</summary>
        public bool Arrived => next >= path.Count;
        public Vector3 PathEnd => path.Count > 0 ? path[path.Count - 1] : transform.position;

        void Awake()
        {
            animator = GetComponentInChildren<Animator>();
            Look = GetComponent<TravelerLook>();
            if (Look == null) Look = gameObject.AddComponent<TravelerLook>();
            if (seatPoint != null && !seatKnown) { seatKnown = true; seatBase = seatPoint.localPosition.y; }
            // Hoof beats on the road, from the sound system's own hoof player (it reads Gait, Speed and model).
            if (GetComponent<GameSound.HoofSounds>() == null)
                gameObject.AddComponent<GameSound.HoofSounds>().Init(new GameSound.HorseLink(this));
            // Road dust at each hoof beat, tack creak in step, and a snort or blow when it stops or grazes.
            if (GetComponent<TravelerHoofFx>() == null) gameObject.AddComponent<TravelerHoofFx>();
        }

        /// <summary>Puts the horse at the start of a path (flat points), facing along it, with this coat and tack.
        /// Seat a rider (Seat) after this.</summary>
        public void Begin(List<Vector3> points, int coat, bool english)
        {
            Unseat();
            path.Clear();
            path.AddRange(points);
            next = Mathf.Min(1, path.Count);
            Vector3 at = path.Count > 0 ? path[0] : transform.position;
            Vector3 to = path.Count > 1 ? path[1] - path[0] : transform.forward;
            heading = Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg;
            at.y = Ground(at, at.y);
            transform.SetPositionAndRotation(at, Quaternion.Euler(0f, heading, 0f));
            Speed = 0f;
            Gait = 0;
            hold = false;
            racing = false;
            graze = false;
            easy = false;
            follow = null;
            if (Look != null) Look.target = null;
            pitch = roll = 0f;
            Coat(coat);
            Tack(english);
        }

        /// <summary>Stands the horse at a spot facing a way (the start of a race).</summary>
        public void Stand(Vector3 at, Vector3 facing)
        {
            heading = Mathf.Atan2(facing.x, facing.z) * Mathf.Rad2Deg;
            at.y = targetY = Ground(at, at.y);
            transform.SetPositionAndRotation(at, Quaternion.Euler(0f, heading, 0f));
            Speed = 0f;
        }

        /// <summary>Turns back the way it came (end of the road, or at a town's edge).</summary>
        public void TurnBack()
        {
            if (path.Count < 2) return;
            path.Reverse();
            // Start from the point now behind the horse, so it does not walk on to the old end first.
            int best = 0;
            float bestD = float.MaxValue;
            for (int i = 0; i < path.Count; i++)
            {
                float d = Flat(path[i] - transform.position).sqrMagnitude;
                if (d < bestD) { bestD = d; best = i; }
            }
            next = Mathf.Min(best + 1, path.Count - 1);
        }

        /// <summary>Leaves the road for one spot (a camp, TravelerCamp): rides there and stops (Arrived).</summary>
        public void RideTo(Vector3 to)
        {
            path.Clear();
            path.Add(new Vector3(to.x, 0f, to.z));
            next = 0;
            follow = null;
            hold = false;
        }

        /// <summary>The next point it will ride to, or its own spot.</summary>
        public Vector3 Heading => next < path.Count ? path[next] : transform.position;

        void Update()
        {
            float dt = Time.deltaTime;
            if (dt <= 0f) return;
            Vector3 pos = transform.position;
            // Ride to the next point; pass a point once within 4 m of it.
            while (next < path.Count && Flat(path[next] - pos).magnitude < 4f) next++;
            float want = 0f;
            float wantSteer = 0f;
            if (follow != null && !follow.gameObject.activeInHierarchy) follow = null;
            if (racing)
            {
                Vector3 to = Flat(raceAim - pos);
                want = Mathf.Max(0f, racePace);
                if (want > 0.05f && to.sqrMagnitude > 0.01f)
                    wantSteer = Mathf.Clamp(Mathf.DeltaAngle(heading, Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg) / 18f, -1f, 1f);
                Gait = want < 0.05f ? 0 : NearestGait(want);
            }
            else if (follow != null && !hold)
            {
                // Riding with a companion: keep a spot a few metres behind and a little to the side, at its pace.
                Vector3 lf = Flat(follow.transform.forward);
                if (lf.sqrMagnitude < 1e-4f) lf = Vector3.forward;
                lf.Normalize();
                Vector3 side = new Vector3(lf.z, 0f, -lf.x);
                Vector3 spot = follow.transform.position - lf * followBack + side * followSide;
                Vector3 to = Flat(spot - pos);
                float ahead = Vector3.Dot(to, lf);
                Vector3 aim = Flat(spot + lf * 3f - pos);
                float wantYaw = Mathf.Atan2(aim.x, aim.z) * Mathf.Rad2Deg;
                float off = Mathf.DeltaAngle(heading, wantYaw);
                wantSteer = Mathf.Clamp(off / 35f, -1f, 1f);
                float top = gaits[Mathf.Min(2, gaits.Length - 1)] * 1.15f;
                want = Mathf.Clamp(follow.Speed + Mathf.Clamp(ahead * 0.6f, -1.5f, 1.5f), 0f, top);
                if (Mathf.Abs(off) > 50f) want = Mathf.Min(want, gaits[1] * 0.7f);
                Gait = want < 0.05f ? 0 : want > gaits[1] * 1.25f ? 2 : 1;
            }
            else if (follow == null && next < path.Count && !hold)
            {
                Vector3 to = Flat(path[next] - pos);
                float wantYaw = Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg;
                float off = Mathf.DeltaAngle(heading, wantYaw);
                wantSteer = Mathf.Clamp(off / 35f, -1f, 1f);
                int g = Mathf.Clamp(easy ? 1 : pace, 1, Mathf.Min(2, gaits.Length - 1));
                want = gaits[g];
                // A sharp bend is taken at a walk.
                if (Mathf.Abs(off) > 50f) { want = Mathf.Min(want, gaits[1] * 0.7f); g = 1; }
                Gait = g;
            }
            else Gait = 0;
            Steering = Mathf.MoveTowards(Steering, wantSteer, (racing ? 5f : 3f) * dt);
            Speed = Mathf.MoveTowards(Speed, want, (racing ? (want > Speed ? 4.5f : 3f) : want > Speed ? 0.9f : 1.6f) * dt);
            float turnRate = racing ? 72f : Mathf.Lerp(60f, 38f, Mathf.InverseLerp(1.5f, 5f, Speed));
            if (Speed > 0.1f) heading += Steering * turnRate * dt;
            pos += Quaternion.Euler(0f, heading, 0f) * Vector3.forward * (Speed * dt);
            // Ground under the body, a few times a second, then eased so the horse never hops.
            if (Time.time >= groundAt)
            {
                groundAt = Time.time + 0.1f;
                Vector3 f = Quaternion.Euler(0f, heading, 0f) * Vector3.forward, r = Quaternion.Euler(0f, heading, 0f) * Vector3.right;
                float y = Ground(pos, pos.y), yf = Ground(pos + f * 1.1f, y), yb = Ground(pos - f * 1.1f, y);
                float yr = Ground(pos + r * 0.4f, y), yl = Ground(pos - r * 0.4f, y);
                targetY = y;
                wantPitch = Mathf.Clamp(Mathf.Atan2(yb - yf, 2.2f) * Mathf.Rad2Deg, -22f, 22f);
                wantRoll = Mathf.Clamp(Mathf.Atan2(yr - yl, 0.8f) * Mathf.Rad2Deg * 0.4f, -6f, 6f);
            }
            pos.y = Mathf.Lerp(pos.y, targetY, 1f - Mathf.Exp(-12f * dt));
            pitch = Mathf.Lerp(pitch, wantPitch, 1f - Mathf.Exp(-6f * dt));
            roll = Mathf.Lerp(roll, wantRoll, 1f - Mathf.Exp(-6f * dt));
            transform.SetPositionAndRotation(pos, Quaternion.Euler(0f, heading, 0f));
            if (model != null) model.localRotation = Quaternion.Euler(pitch, 0f, roll);

            if (animator != null)
            {
                // One gait at a time, its clip at the pace that covers the ground (as RanchHorse shows its gaits).
                int shown = racing ? Mathf.Max(1, NearestGait(Speed)) : Speed > Mathf.Sqrt(gaits[1] * gaits[2]) * 1.06f ? 2 : 1;
                float gp = Mathf.Max(0.1f, gaits[shown]);
                float show = shown == 1 ? gp * Mathf.SmoothStep(0f, 1f, Speed / (gp * 0.5f)) : gp;
                animator.SetFloat(SpeedId, show, 0.14f, dt);
                float t = Speed < gp * 0.5f ? 0.75f : Mathf.Clamp(Speed / gp, 0.68f, 1.5f);
                tempo = Mathf.MoveTowards(tempo, t, 2.5f * dt);
                animator.speed = tempo;
                animator.SetFloat(TurnId, Speed > 0.3f ? Steering : 0f, 0.2f, dt);
                animator.SetBool(GrazeId, graze && hold && Speed < 0.05f);
            }
        }

        /// <summary>The gait whose pace is nearest this speed, 1 (walk) to the gallop.</summary>
        int NearestGait(float speed)
        {
            int g = 1;
            while (g < gaits.Length - 1 && speed > Mathf.Sqrt(gaits[g] * gaits[g + 1]) * 1.03f) g++;
            return g;
        }

        float targetY, wantPitch, wantRoll;

        static Vector3 Flat(Vector3 v) { v.y = 0f; return v; }

        /// <summary>Ground height at a spot: the land, or a bridge deck or road surface a little above it.</summary>
        public static float Ground(Vector3 p, float fallback)
        {
            float y = fallback;
            bool land = false;
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 o = t.transform.position, s = t.terrainData.size;
                if (p.x < o.x || p.z < o.z || p.x > o.x + s.x || p.z > o.z + s.z) continue;
                y = t.SampleHeight(p) + o.y;
                land = true;
                break;
            }
            // Bridges and paved decks: a flat surface up to 2.5 m above the land.
            if (Physics.Raycast(new Vector3(p.x, y + 2.5f, p.z), Vector3.down, out RaycastHit hit, land ? 3.2f : 60f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore)
                && hit.normal.y > 0.8f && (!land || hit.point.y > y))
                y = hit.point.y;
            return y;
        }

        /// <summary>True when there is land under the spot (its piece of the world is loaded).</summary>
        public static bool OnLand(Vector3 p)
        {
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 o = t.transform.position, s = t.terrainData.size;
                if (p.x >= o.x && p.z >= o.z && p.x <= o.x + s.x && p.z <= o.z + s.z) return true;
            }
            return false;
        }

        /// <summary>Seats one of the two rider figures (girl or boy) and hides the other.</summary>
        public RanchRider Seat(bool girl)
        {
            Unseat();
            var want = girl ? riderGirl : riderBoy;
            if (want == null) want = girl ? riderBoy : riderGirl;
            Rider = want;
            if (want == null) return null;
            var rr = want.GetComponent<RanchRider>();
            if (rr == null) rr = want.gameObject.AddComponent<RanchRider>();
            rr.anchor = want.Find("SeatAnchor");
            rr.Sit(this);
            return rr;
        }

        /// <summary>Puts on the first of these coats (by name) the breed has; false, and no change, when it has none of them.</summary>
        public bool Wear(params string[] names)
        {
            if (coatNames == null) return false;
            foreach (var want in names)
                for (int i = 0; i < coatNames.Length; i++)
                    if (string.Equals(coatNames[i], want, System.StringComparison.OrdinalIgnoreCase)) { Coat(i); return true; }
            return false;
        }

        void Coat(int index)
        {
            CoatName = "";
            if (coatNames == null || coatNames.Length == 0) return;
            int pick = index;
            index = ((index % coatNames.Length) + coatNames.Length) % coatNames.Length;
            CoatName = coatNames[index];
            Texture2D tex = coatTextures != null && index < coatTextures.Length ? coatTextures[index] : null;
            Color tint = coatTints != null && index < coatTints.Length ? coatTints[index] : Color.white;
            Color hair = HairShade(hairTints != null && index < hairTints.Length ? RanchHorse.BlackHair(hairTints[index]) : Color.white, pick);
            var block = new MaterialPropertyBlock();
            foreach (var r in GetComponentsInChildren<Renderer>(true))
            {
                var mats = r.sharedMaterials;
                for (int i = 0; i < mats.Length; i++)
                {
                    if (mats[i] == null) continue;
                    string mn = mats[i].name.ToLowerInvariant();
                    bool isCoat = mn.Contains("coat"), isHair = mn.Contains("hair");
                    if (!isCoat && !isHair) continue;
                    if (OnRider(r.transform)) continue;          // the rider's own hair and show coat
                    r.GetPropertyBlock(block, i);
                    Color c = mats[i].HasProperty("_BaseColor") ? mats[i].GetColor("_BaseColor") : Color.white;
                    block.SetColor("_BaseColor", c * (isCoat ? tint : hair));
                    if (isCoat && tex != null) block.SetTexture("_BaseMap", tex);
                    r.SetPropertyBlock(block, i);
                }
            }
        }

        /// <summary>Mane and tail a little different on each traveler's horse, inside the coat's own range: a shade
        /// lighter or darker, and a touch redder or grayer (never toward blue or green). The same pick gives the same shade.</summary>
        static Color HairShade(Color hair, int pick)
        {
            uint h = unchecked((uint)pick * 2654435761u + 40503u);
            h ^= h >> 15;
            h = unchecked(h * 2246822519u);
            h ^= h >> 13;
            float u1 = (h & 255u) / 255f, u2 = ((h >> 8) & 255u) / 255f, u3 = ((h >> 16) & 255u) / 255f;
            float light = Mathf.Lerp(0.86f, 1.12f, u1);
            Color c = hair * light;
            if (u2 < 0.5f)
            {
                // redder: more red, less blue, as a sun-bleached or chestnut-tinged mane
                float warm = (0.5f - u2) * 0.14f;
                c.r *= 1f + warm;
                c.g *= 1f + warm * 0.3f;
                c.b *= 1f - warm;
            }
            else
            {
                // grayer: toward its own lightness, as a few pale or gray hairs through it
                float lum = c.r * 0.3f + c.g * 0.59f + c.b * 0.11f;
                c = Color.Lerp(c, new Color(lum, lum, lum), (u2 - 0.5f) * 0.4f);
            }
            if (u3 > 0.85f) c *= 0.92f;          // now and then a darker mane than its coat would suggest
            c.r = Mathf.Clamp01(c.r);
            c.g = Mathf.Clamp01(c.g);
            c.b = Mathf.Clamp01(c.b);
            c.a = hair.a;
            return c;
        }

        bool OnRider(Transform t) => (riderGirl != null && t.IsChildOf(riderGirl)) || (riderBoy != null && t.IsChildOf(riderBoy));

        /// <summary>Takes both figures out of the saddle (the seat goes back to its rest place).</summary>
        public void Unseat()
        {
            foreach (var f in new[] { riderGirl, riderBoy })
            {
                if (f == null) continue;
                var rr = f.GetComponent<RanchRider>();
                if (rr != null && f.gameObject.activeSelf) rr.Stand();
                f.SetParent(transform, false);
                f.gameObject.SetActive(false);
            }
            Rider = null;
        }

        void Tack(bool english)
        {
            English = english && englishSaddle != null;
            Show(westernSaddle, !English);
            Show(englishSaddle, English);
            Show(blanket, !English);
            Show(boots, English);
            // English saddles sit on a pad: any of the colors, white the most often.
            int pad = -1;
            if (English && pads.Length > 0)
            {
                pad = Random.Range(0, pads.Length);
                if (Random.value < 0.4f)
                    for (int i = 0; i < pads.Length; i++) if (pads[i] != null && pads[i].name.ToLowerInvariant().Contains("white")) pad = i;
            }
            for (int i = 0; i < pads.Length; i++) Show(pads[i], i == pad);
            bool engBridle = English && englishBridle != null;
            Show(westernBridle, !engBridle);
            Show(englishBridle, engBridle);
            Show(englishBands, engBridle);
            Show(halter, false);
            Show(martingale, false);
            if (seatPoint != null && seatKnown)
            {
                var p = seatPoint.localPosition;
                p.y = seatBase - (English ? EnglishDrop : 0f);
                seatPoint.localPosition = p;
            }
        }

        static readonly int BaseColorId = Shader.PropertyToID("_BaseColor");

        /// <summary>The traveler's load: saddlebags and a bedroll behind the saddle, each in its own color.</summary>
        public void Pack(bool withBags, bool withRoll, Color bagColor, Color rollColor)
        {
            Show(bags, withBags);
            Show(bedroll, withRoll);
            var block = new MaterialPropertyBlock();
            if (bags != null)
                foreach (var r in bags.GetComponentsInChildren<Renderer>(true))
                {
                    if (r.name == "Buckle") continue;       // brass keeps its own color
                    r.GetPropertyBlock(block);
                    // Straps and the gusset are the same leather, darker, so the bag's parts can be told apart.
                    block.SetColor(BaseColorId, r.name == "Strap" ? new Color(bagColor.r * 0.72f, bagColor.g * 0.72f, bagColor.b * 0.72f, 1f) : bagColor);
                    r.SetPropertyBlock(block);
                }
            if (bedroll != null)
                foreach (var r in bedroll.GetComponentsInChildren<Renderer>(true))
                {
                    r.GetPropertyBlock(block);
                    block.SetColor(BaseColorId, r.name == "Strap" ? new Color(0.2f, 0.13f, 0.08f) : rollColor);
                    r.SetPropertyBlock(block);
                }
        }

        static void Show(GameObject go, bool on) { if (go != null && go.activeSelf != on) go.SetActive(on); }
    }
}
