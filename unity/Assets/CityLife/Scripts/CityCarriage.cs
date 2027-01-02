using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// A horse-drawn carriage waiting at the curb of Central Park with its horse and driver (B2430, Tools/city/build_carriage.py),
    /// from 9 AM to 7 PM in dry weather. A <see cref="CityParking"/> moves the whole place to the curb near you; the carriage and its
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
        [Tooltip("Which coat this one's horse wears.")]
        public int number;

        /// <summary>build_carriage.py: the shafts' hinge (height, along) and the harness's loops from it (up, forward).</summary>
        public static readonly Vector2 Hinge = new Vector2(0.50f, 1.14f), Tug = new Vector2(0.445f, 2.21f);
        const float From = 9f, Until = 19f, Near = 55f;
        static readonly string[] Kinds = { "Haflinger", "Morgan", "Quarter Horse", "Fjord" };
        static readonly string[][] Coats = { new[] { "bay", "dark bay", "chestnut" }, new[] { "gray", "dapple gray", "palomino", "black" } };

        Transform horse;
        Animator horseMoves;
        SkinnedMeshRenderer harness;
        float lookAt;
        bool fresh;
        int met;

        void OnEnable() { fresh = true; lookAt = 0f; }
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
            // Farther off they stand still: nobody can see them breathe.
            bool moves = d2 < Near * Near;
            if (driver != null && driver.enabled != moves) driver.enabled = moves;
            if (horseMoves != null && horseMoves.enabled != moves) horseMoves.enabled = moves;
            // Once more after some frames: its breed's shape and its standing pose are only on it once it has moved.
            if (horse != null && rig.activeSelf && moves && met < 2) { met++; Meet(); }
        }

        /// <summary>For the build's stills, which run no frames: the horse out of the scene again.</summary>
        public void Unhitch()
        {
            if (horse != null) DestroyImmediate(horse.gameObject);
            horse = null; harness = null; horseMoves = null; met = 0;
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
        }
    }
}
