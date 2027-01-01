using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// Parked cars along the city's curbs (B2065; the street stills showed curbs almost bare, with 15 parked cars in
    /// the whole city). The scene build (CityLifeBuild.ParkedCars) lists every place at a curb where a car may stand,
    /// clear of crosswalks, bus stops, fire hydrants, hitch rails and anything solid, and builds a small pool of parked
    /// cars and pickups, each a full model up close and a light copy farther off (one LOD group), with a soft dark patch
    /// under it and one box collider, so nobody walks or rides through one (B1434).
    /// This one script (none on the cars) moves the pool to the places round you, twice a second, and only where you
    /// cannot see it happen: a place gets its car while it is still past the distance the cars are drawn to, or outside
    /// the camera's view, and gives it up when you are well away. A car never appears on top of you, your horse or
    /// your truck: the place is tested first and stays empty if anything is there.
    /// Devices with 3 GB or less, and any device while the heat guard runs the lighter setting, use half the pool and
    /// every other place.
    /// The small gardens on the empty building lots (B2155, CityLifeBuild.LotGardens) are moved by a second copy of this
    /// script, with a longer reach, and the displays in the city's shop windows (B2175, CityLifeBuild.WindowDisplays) by a third.
    /// </summary>
    public class CityParking : MonoBehaviour
    {
        public CityLife life;
        [Tooltip("Where a car may stand: its middle on the asphalt, and the way it faces (degrees).")]
        public Vector3[] spots = new Vector3[0];
        public float[] yaws = new float[0];
        [Tooltip("The pool: parked cars and pickups, switched off until a place near you takes one.")]
        public GameObject[] cars = new GameObject[0];
        [Tooltip("Half the size of each pool car's box (x across, y up, z along), for the test of a place.")]
        public Vector3[] halves = new Vector3[0];
        [Tooltip("The LOD groups' size and the screen height where they stop drawing: gives how far a car shows.")]
        public float lodSize = 5.2f, lodEnd = 0.08f;
        [Tooltip("Something big (a garden): how far its edge is from its middle. It arrives only where none of it is in view.")]
        public float radius;
        [Tooltip("The places are inside a building (shop window displays, B2175): nothing can stand in them, so they are not tested.")]
        public bool indoors;
        [Tooltip("The sort of each place and of each of the pool, when a place may take only its own sort (a shop window's display, B2193). Empty: any.")]
        public int[] placeSorts = new int[0], poolSorts = new int[0];
        [Tooltip("A place whose own sort is all out takes another (a parked car): better than an empty place.")]
        public bool anySort;

        /// <summary>A place keeps its car until you are this much past the distance it was given at.</summary>
        const float Keep = 14f;
        const float Tick = 0.5f;

        int[] carAt;            // for each place: the pool car standing there, or -1
        int[] placeOf;          // for each pool car: its place, or -1
        int cap, step = 1;
        bool lowMemory;
        float tickAt;
        Vector3 lastMe;
        bool any, first = true;

        void Awake()
        {
            Ready();
            bool low = SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200;
            lowMemory = low;
            foreach (var c in cars) if (c != null) c.SetActive(false);
        }

        void Ready()
        {
            if (carAt != null && carAt.Length == spots.Length && placeOf != null && placeOf.Length == cars.Length) return;
            carAt = new int[spots.Length];
            for (int i = 0; i < carAt.Length; i++) carAt[i] = -1;
            placeOf = new int[cars.Length];
            for (int i = 0; i < placeOf.Length; i++) placeOf[i] = -1;
            cap = cars.Length;
        }

        void Update()
        {
            if (Time.time < tickAt) return;
            tickAt = Time.time + Tick;
            long t0 = DeviceFit.ScriptClock.Start();
            try { Tend(); } finally { DeviceFit.ScriptClock.Stop(DeviceFit.ScriptClock.CityTraffic, t0); }
        }

        /// <summary>How far a parked car is drawn: where its LOD group stops, for this camera and the device's LOD bias
        /// (the heat and memory guards pull that in; the PC's quality setting pushes it out).</summary>
        float ShownTo(Camera cam)
        {
            float fov = cam != null ? cam.fieldOfView : 60f;
            float d = lodSize / (lodEnd * 2f * Mathf.Tan(fov * 0.5f * Mathf.Deg2Rad)) * Mathf.Max(0.1f, QualitySettings.lodBias);
            return Mathf.Clamp(d, 20f, 95f);
        }

        void Tend()
        {
            if (life == null || spots.Length == 0 || cars.Length == 0) return;
            var cam = Camera.main;
            // Measured from the camera: it is what sees the cars, and it goes along when you ride the bus.
            Vector3 me = cam != null ? cam.transform.position : life.PlayerPos;
            float shown = ShownTo(cam), reach = shown + 8f, gone = reach + Keep;
            // You arrived from somewhere else (map travel, a passage, a loaded game): fill the street at once, while
            // the screen is still dark, instead of only out of view.
            bool fresh = first || CityLife.Flat(me - lastMe).sqrMagnitude > 30f * 30f;
            first = false;
            lastMe = me;
            any = false;
            // Half the pool and every other place on a 3 GB device, and while the heat guard has the game on its lighter
            // setting (a warm or slow phone; performance thread, Jan 1). Cars already out stay until you leave them behind.
            bool light = lowMemory || DeviceFit.HeatGuard.Lighter;
            cap = light ? (cars.Length + 1) / 2 : cars.Length;
            step = light ? 2 : 1;
            TellFar();
            for (int k = 0; k < cars.Length; k++)
            {
                int at = placeOf[k];
                if (at < 0) continue;
                if (CityLife.Flat(spots[at] - me).sqrMagnitude > gone * gone) Free(k);
                else any = true;
            }
            // The city is a small part of the world: nothing to do when no place can be near.
            if (!life.InCity(me) && !any) { if (!NearAny(me, reach)) return; }
            int free = 0;
            for (int k = 0; k < cap; k++) if (placeOf[k] < 0) free++;
            if (free == 0) return;
            for (int i = 0; i < spots.Length && free > 0; i += step)
            {
                if (carAt[i] >= 0) continue;
                Vector3 p = spots[i];
                float dx = p.x - me.x, dz = p.z - me.z;
                if (dx > reach || dx < -reach || dz > reach || dz < -reach) continue;
                float d2 = dx * dx + dz * dz;
                if (d2 > reach * reach) continue;
                // Only where you can't see it arrive: past where cars are drawn, or out of the camera's view.
                bool hidden = d2 > shown * shown || cam == null
                              || (radius > 0f ? Vector3.Dot(cam.transform.forward, p - me) < -radius : !CityLife.Seen(cam, p + Vector3.up * 0.8f, shown + 10f));
                if (!fresh && !hidden) continue;
                if (!fresh && d2 < (12f + radius) * (12f + radius)) continue;                  // never right beside you, even behind your back
                int k = Pick(i);
                if (k < 0) { if (placeSorts.Length > 0) continue; break; }
                var rot = Quaternion.Euler(0f, yaws[i], 0f);
                // Nothing standing there now: you, a horse, a cart, a truck you left at the curb.
                if (!indoors && Physics.CheckBox(p + Vector3.up * (halves[k].y + 0.15f), halves[k], rot, ~(1 << 2), QueryTriggerInteraction.Ignore)) continue;
                Put(k, i, rot);
                free--;
                any = true;
            }
        }

        [Tooltip("The places are also drawn from far off (gardens B2194, parked cars B2195), from where the real ones stop.")]
        public bool farCopies;
        static readonly int LodBiasId = Shader.PropertyToID("_CityLodBias"), EveryOtherId = Shader.PropertyToID("_CityEveryOther");

        /// <summary>Tells the far copies (CityLife/FarGreen, CityLife/FarCars) how far the real ones are drawn just now, and
        /// whether only every other place gets one.</summary>
        void TellFar()
        {
            if (!farCopies) return;
            Shader.SetGlobalFloat(LodBiasId, Mathf.Max(0.1f, QualitySettings.lodBias));
            Shader.SetGlobalFloat(EveryOtherId, step > 1 ? 1f : 0f);
        }

        bool NearAny(Vector3 me, float reach)
        {
            for (int i = 0; i < spots.Length; i += 8)
                if (CityLife.Flat(spots[i] - me).sqrMagnitude < (reach + 60f) * (reach + 60f)) return true;
            return false;
        }

        /// <summary>The pool car for a place: the same one each time while it is free (so a street looks the same when
        /// you turn round), else the next free one.</summary>
        int Pick(int place)
        {
            int k = Pick(place, true);
            return k < 0 && anySort ? Pick(place, false) : k;
        }

        int Pick(int place, bool own)
        {
            int first = (int)(((uint)place * 2654435761u) % (uint)cap);
            for (int n = 0; n < cap; n++)
            {
                int k = (first + n) % cap;
                if (placeOf[k] >= 0 || cars[k] == null) continue;
                if (own && place < placeSorts.Length && k < poolSorts.Length && placeSorts[place] != poolSorts[k]) continue;
                return k;
            }
            return -1;
        }

        void Put(int k, int place, Quaternion rot)
        {
            var car = cars[k];
            car.transform.SetPositionAndRotation(spots[place], rot);
            if (!car.activeSelf) car.SetActive(true);
            placeOf[k] = place;
            carAt[place] = k;
        }

        void Free(int k)
        {
            int at = placeOf[k];
            if (at >= 0 && at < carAt.Length) carAt[at] = -1;
            placeOf[k] = -1;
            if (cars[k] != null && cars[k].activeSelf) cars[k].SetActive(false);
        }

        /// <summary>For the build's stills (nothing runs in the editor): the places nearest a point take the pool.</summary>
        public void FillAround(Vector3 me, float reach)
        {
            Ready();
            ClearAll();
            TellFar();
            var order = new int[spots.Length];
            var far = new float[spots.Length];
            for (int i = 0; i < spots.Length; i++) { order[i] = i; far[i] = CityLife.Flat(spots[i] - me).sqrMagnitude; }
            System.Array.Sort(far, order);
            foreach (int i in order)
            {
                if (CityLife.Flat(spots[i] - me).sqrMagnitude > reach * reach) break;
                int k = Pick(i);
                if (k < 0) { if (placeSorts.Length > 0) continue; break; }
                var rot = Quaternion.Euler(0f, yaws[i], 0f);
                if (!indoors && Physics.CheckBox(spots[i] + Vector3.up * (halves[k].y + 0.15f), halves[k], rot, ~(1 << 2), QueryTriggerInteraction.Ignore)) continue;
                Put(k, i, rot);
            }
        }

        public void ClearAll()
        {
            Ready();
            for (int k = 0; k < cars.Length; k++) Free(k);
            any = false;
        }

        void OnDisable() { if (carAt != null) ClearAll(); }
    }
}
