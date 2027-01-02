using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// A horse-drawn carriage waiting at the curb of Central Park with its horse and driver (B2430, Tools/city/build_carriage.py),
    /// from 9 AM to 9 PM in dry weather, its two lamps lit after dark. A <see cref="CityParking"/> moves the whole place to the curb near you; the carriage and its
    /// horse come and go with the hour only where you don't look, and never while you are beside it or on its seats.
    /// The horse is a copy of one of the travelers' horses in the driving harness, made the first time it is needed: the travelers
    /// are built after the city, and a copy shares all its meshes and pictures. It stands where its harness's loops meet the shafts,
    /// which rise or fall to them, so any breed fits.
    /// </summary>
    public class CityCarriage : MonoBehaviour
    {
        [Tooltip("Everything that comes and goes with the hour: the carriage, its solid boxes and seats, the horse and the driver.")]
        public GameObject rig;
        public Transform shafts;
        public Animator driver;
        [Tooltip("The lit glass and glow of its two lamps, on after dark.")]
        public GameObject lamps;
        [Tooltip("The reins and the traces: left rein, right rein, left trace, right trace.")]
        public LineRenderer[] straps = new LineRenderer[0];
        [Tooltip("Which coat this one's horse wears.")]
        public int number;

        /// <summary>build_carriage.py: the shafts' hinge (height, along) and the harness's loops from it (up, forward).</summary>
        public static readonly Vector2 Hinge = new Vector2(0.50f, 1.14f), Tug = new Vector2(0.445f, 2.21f);
        const float From = 9f, Until = 21f, Near = 55f;
        static readonly string[] Kinds = { "Haflinger", "Morgan", "Quarter Horse", "Fjord" };
        static readonly string[][] Coats = { new[] { "bay", "dark bay", "chestnut" }, new[] { "gray", "dapple gray", "palomino", "black" } };

        static readonly int NightId = Shader.PropertyToID("_CityNight");      // set by World.WorldLamps
        Transform horse;
        Animator horseMoves;
        SkinnedMeshRenderer harness;
        float lookAt, blowAt;
        bool fresh;
        int met;
        // The reins: the bit's two rings in the head bone's space, and the rings on the back pad and the top of the rump in the horse's.
        Transform head;
        Vector3 bitL, bitR, terretL, terretR, rump;
        bool reins;
        SkinnedMeshRenderer bridle;
        const int ReinPoints = 15;
        static readonly Vector3[] line = new Vector3[ReinPoints];

        void OnEnable() { fresh = true; lookAt = 0f; met = 0; }
        void OnDisable() => Show(false);

        public void Show(bool on)
        {
            if (rig != null && rig.activeSelf != on) rig.SetActive(on);
        }

        void Update()
        {
            if (Time.time < lookAt) return;
            lookAt = Time.time + 0.5f;
            var cam = Camera.main;
            if (cam == null || rig == null) return;
            float hour = Ranch.RanchClock.Instance != null ? Ranch.RanchClock.Instance.hour : 12f;
            bool on = rig.activeSelf;
            float d2 = (cam.transform.position - transform.position).sqrMagnitude;
            bool want = hour >= From && hour < Until && Ranch.RanchClock.Overcast < 0.6f;
            if (want != on && (fresh || d2 > 90f * 90f || d2 > 12f * 12f && !CityLife.Seen(cam, transform.position + Vector3.up, 110f)))
            {
                if (!want) Show(false);
                else if (Hitch(Object.FindFirstObjectByType<Travelers.TravelerRoads>(FindObjectsInactive.Include))) Show(true);
            }
            fresh = false;
            Light();
            // Farther off they stand still: nobody can see them breathe.
            bool moves = d2 < Near * Near;
            if (driver != null && driver.enabled != moves) driver.enabled = moves;
            if (horseMoves != null && horseMoves.enabled != moves) horseMoves.enabled = moves;
            // Now and then a soft blow through the nose while you stand near.
            if (horse != null && rig.activeSelf && Time.time >= blowAt)
            {
                if (blowAt > 0f && d2 < 18f * 18f && head != null)
                {
                    GameSound.SoundOut.Play(GameSound.SoundBank.PickFirst(Random.value < 0.6f ? "Horse/Voice/blow" : "Horse/Voice/snort"), head.position, GameSound.Bus.Horse, 0.45f, 0.05f, 0.12f, 2f, 20f, 1f, 0f);
                }
                blowAt = Time.time + Random.Range(18f, 50f);
            }
            // Once more after some frames: its breed's shape and its standing pose are only on it once it has moved.
            if (horse != null && rig.activeSelf && moves && met < 2) { met++; Meet(); }
        }

        public void Light()
        {
            bool lit = Shader.GetGlobalFloat(NightId) > 0.3f;
            if (lamps != null && lamps.activeSelf != lit) lamps.SetActive(lit);
        }

        void LateUpdate()
        {
            if (reins && horseMoves != null && horseMoves.enabled && rig.activeSelf) Reins();
        }

        /// <summary>For the build's stills, which run no frames: the horse out of the scene again.</summary>
        public void Unhitch()
        {
            if (horse != null) DestroyImmediate(horse.gameObject);
            horse = null; harness = null; bridle = null; head = null; horseMoves = null; met = 0; reins = false;
            Show(false);
        }

        /// <summary>The horse in its harness between the shafts. False while every traveler's horse is out on the road.</summary>
        public bool Hitch(Travelers.TravelerRoads roads)
        {
            if (horse != null) return true;
            if (roads == null) return false;
            Travelers.TravelerHorse from = null;
            foreach (string breed in Kinds)
            {
                foreach (var h in roads.pool) if (h != null && !h.gameObject.activeSelf && h.breed == breed) { from = h; break; }
                if (from != null) break;
            }
            if (from == null) foreach (var h in roads.pool) if (h != null && !h.gameObject.activeSelf) { from = h; break; }
            if (from == null) return false;

            var copy = Instantiate(from, rig.transform);                    // still switched off, as the one it is a copy of
            copy.name = "CarriageHorse";
            copy.Unseat();
            copy.Wear(Coats[number % Coats.Length]);
            void Set(GameObject g, bool on) { if (g != null) g.SetActive(on); }
            foreach (var g in new[] { copy.westernSaddle, copy.englishSaddle, copy.blanket, copy.boots, copy.halter, copy.martingale, copy.bedroll, copy.bags }) Set(g, false);
            foreach (var g in copy.pads) Set(g, false);
            bool english = copy.englishBridle != null;
            Set(copy.westernBridle, !english); Set(copy.englishBridle, english); Set(copy.englishBands, english);
            harness = null;
            foreach (var r in copy.GetComponentsInChildren<SkinnedMeshRenderer>(true)) if (r.name == "Tack_Harness") harness = r;
            if (harness != null) { harness.gameObject.SetActive(true); harness.enabled = true; }
            else Debug.LogWarning("[CityLife] carriage horse: no harness on " + from.name);
            var worn = english ? copy.englishBridle : copy.westernBridle;
            bridle = worn != null ? worn.GetComponentInChildren<SkinnedMeshRenderer>(true) : null;
            // Nothing of the traveler is left: no rider, no gear for a camp, no path to ride.
            if (copy.riderGirl != null) DestroyImmediate(copy.riderGirl.gameObject);
            if (copy.riderBoy != null) DestroyImmediate(copy.riderBoy.gameObject);
            if (copy.campGear != null && copy.campGear.transform.IsChildOf(copy.transform)) DestroyImmediate(copy.campGear);
            horse = copy.transform;
            DestroyImmediate(copy);
            foreach (var mb in horse.GetComponents<MonoBehaviour>()) if (mb != null && !(mb is global::Breeds.HorseBreed)) DestroyImmediate(mb);      // its breed's shape stays
            foreach (var t in horse.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = 2;

            rig.SetActive(true);
            horse.gameObject.SetActive(true);
            horse.localRotation = Quaternion.identity;
            horse.localPosition = new Vector3(0f, 0f, Hinge.y + Tug.y);
            horseMoves = horse.GetComponentInChildren<Animator>();
            if (horseMoves != null)
            {
                horseMoves.Rebind();
                horseMoves.SetFloat("Speed", 0f);
                horseMoves.Update(0f);
                horseMoves.Update(0.2f + 0.9f * number);
            }
            Meet();
            return true;
        }

        /// <summary>Moves the horse so that its loops hang on the shafts, and tips the shafts to their height.</summary>
        void Meet()
        {
            float size = Mathf.Max(0.3f, horse.lossyScale.y);
            Vector3 loops = new Vector3(0f, 0.945f, 0.09f);                // the plain body's, if they can't be read
            if (harness != null && Jobs.HorseCart.Loops(harness, horse, out Vector3 l, out Vector3 r)) loops = (l + r) * 0.5f;
            float rise = loops.y * size - Hinge.x, reach = Tug.magnitude;
            float lift = Mathf.Asin(Mathf.Clamp(rise / reach, -0.2f, 0.5f));
            if (shafts != null) shafts.localRotation = Quaternion.Euler(-(lift - Mathf.Atan2(Tug.x, Tug.y)) * Mathf.Rad2Deg, 0f, 0f);
            horse.localPosition = new Vector3(-loops.x * size, 0f, Hinge.y + reach * Mathf.Cos(lift) - loops.z * size);
            Tie(loops, size);
        }

        /// <summary>The traces from the harness's loops to the bar behind the horse, and where the reins run: from the bit's rings
        /// through the two rings on top of the back pad to the front board, where the driver has hung them.</summary>
        void Tie(Vector3 loops, float size)
        {
            reins = false;
            foreach (var s in straps) if (s != null) s.positionCount = 0;
            if (straps.Length < 4 || harness == null || shafts == null) return;
            for (int k = 0; k < 2; k++)
            {
                float side = k == 0 ? -1f : 1f;
                Vector3 from = horse.TransformPoint(new Vector3(loops.x + side * 0.40f, loops.y - 0.03f, loops.z + 0.04f)), to = shafts.TransformPoint(new Vector3(side * 0.34f, 0.13f, 0.50f));
                straps[2 + k].positionCount = 6;
                for (int i = 0; i < 6; i++) { float t = i / 5f; straps[2 + k].SetPosition(i, rig.transform.InverseTransformPoint(Vector3.Lerp(from, to, t) + Vector3.down * (0.03f * 4f * t * (1f - t)))); }
            }

            var pad = Ranch.RanchRider.DrawnPoints(harness, horse.name);
            var bit = bridle != null ? Ranch.RanchRider.DrawnPoints(bridle, horse.name) : null;
            if (pad == null || bit == null || pad.Length == 0 || bit.Length == 0) return;
            // The rings on the back pad: the harness's highest points, a hand to each side of the middle.
            float top = float.MinValue, front = float.MinValue;
            for (int i = 0; i < pad.Length; i++) { pad[i] = horse.InverseTransformPoint(pad[i]); top = Mathf.Max(top, pad[i].y); }
            for (int i = 0; i < bit.Length; i++) { bit[i] = horse.InverseTransformPoint(bit[i]); front = Mathf.Max(front, bit[i].z); }
            int nl = 0, nr = 0;
            terretL = terretR = Vector3.zero;
            rump = new Vector3(0f, float.MinValue, 0f);
            foreach (var p in pad)
            {
                // The hip straps a hand's width off the spine: the reins lie over them.
                float off = Mathf.Abs(p.x - loops.x);
                if (p.z < loops.z - 0.35f && off > 0.08f && off < 0.17f && p.y > rump.y) rump = p;
                if (p.y < top - 0.05f || off < 0.03f) continue;
                if (p.x < loops.x) { terretL += p; nl++; } else { terretR += p; nr++; }
            }
            // The bit's: the lowest part of the front of the bridle on each side, as RanchRider.FindBit has it.
            float lo = float.MaxValue, hi = float.MinValue;
            foreach (var p in bit) if (p.z >= front - 0.14f) { lo = Mathf.Min(lo, p.x); hi = Mathf.Max(hi, p.x); }
            float mid = (lo + hi) * 0.5f;
            int li = -1, ri = -1;
            for (int i = 0; i < bit.Length; i++)
            {
                if (bit[i].z < front - 0.14f || Mathf.Abs(bit[i].x - mid) < 0.035f) continue;
                if (bit[i].x < mid) { if (li < 0 || bit[i].y < bit[li].y) li = i; }
                else if (ri < 0 || bit[i].y < bit[ri].y) ri = i;
            }
            if (nl == 0 || nr == 0 || li < 0 || ri < 0 || rump.y < 0f) return;
            rump.x = loops.x;
            terretL /= nl; terretR /= nr;
            Vector3 mouth = horse.TransformPoint((bit[li] + bit[ri]) * 0.5f);
            float best = float.MaxValue;
            head = null;
            foreach (var b in bridle.bones)
            {
                if (b == null || !b.IsChildOf(horse) || b.name.IndexOf("head", System.StringComparison.OrdinalIgnoreCase) < 0) continue;
                float d = (b.position - mouth).sqrMagnitude;
                if (d < best) { best = d; head = b; }
            }
            if (head == null) return;
            bitL = head.InverseTransformPoint(horse.TransformPoint(bit[li])); bitR = head.InverseTransformPoint(horse.TransformPoint(bit[ri]));
            reins = true;
            Reins();
        }

        /// <summary>Each rein follows the head: a soft droop to the back pad, over the rump to the board, and its end over the board's edge.</summary>
        void Reins()
        {
            for (int k = 0; k < 2; k++)
            {
                float side = k == 0 ? -1f : 1f;
                Vector3 bit = head.TransformPoint(k == 0 ? bitL : bitR), pad = horse.TransformPoint(k == 0 ? terretL : terretR), board = rig.transform.TransformPoint(new Vector3(side * 0.10f, 1.368f, 1.725f));
                Vector3 neck = (bit + pad) * 0.5f + horse.right * (side * 0.34f);            // round the outside of the neck
                for (int i = 0; i < 7; i++)
                {
                    float t = i / 6f;
                    line[i] = Vector3.Lerp(Vector3.Lerp(bit, neck, t), Vector3.Lerp(neck, pad, t), t) + Vector3.down * (0.07f * 4f * t * (1f - t));
                }
                Vector3 over = horse.TransformPoint(rump + new Vector3(side * 0.12f, 0.02f, 0f));
                for (int i = 1; i < 4; i++) { float t = i / 3f; line[6 + i] = Vector3.Lerp(pad, over, t); line[9 + i] = Vector3.Lerp(over, board, t) + Vector3.down * (0.03f * 4f * t * (1f - t)); }
                line[13] = board + rig.transform.TransformVector(new Vector3(0f, -0.05f, -0.035f));
                line[14] = board + rig.transform.TransformVector(new Vector3(side * 0.02f, -0.26f, -0.09f));
                for (int i = 0; i < ReinPoints; i++) line[i] = rig.transform.InverseTransformPoint(line[i]);      // they move with the place
                if (straps[k].positionCount != ReinPoints) straps[k].positionCount = ReinPoints;
                straps[k].SetPositions(line);
            }
        }
    }
}
