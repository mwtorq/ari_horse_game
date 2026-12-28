using System.Collections.Generic;
using GameSound;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Summon
{
    /// <summary>
    /// Call your horse (backlog B280, "Need to be able to summon horses"). On foot, Call beside a
    /// horse in the Horses list (Market.HorseList) whistles for it; there is no button of its own any more (user,
    /// Dec 27, 2026: "combine Call Horse button into the Horses button and functionality there", B1804). A horse
    /// within earshot answers with a whinny and comes to you at whatever pace the distance needs. A horse that is
    /// far off, in its stall or in another part of the world is brought round out of sight behind you, so it
    /// still gallops in rather than popping up in view. It then stands beside you, ready to ride.
    ///
    /// Not indoors, in the water, on horseback, or during a show or race. Wild horses not yet tamed and
    /// mer-horses (they live in the sea city) do not come. Needs no scene-build step: it adds itself to the
    /// player when the ranch scene loads, like the other self-installing parts.
    /// </summary>
    public class HorseCall : MonoBehaviour
    {
        /// <summary>A horse this close (meters) and on open ground runs to you from where it is.</summary>
        public float hearing = 110f;
        /// <summary>How far behind you a horse brought from far away first appears.</summary>
        public float fetchMin = 26f, fetchMax = 42f;

        RanchPlayer player;
        RanchHorse[] horses;
        int roster = -1;
        RanchHorse coming;
        float comingSince, bestGap, bestAt, answerAt;
        int fetches;
        string note = "";
        float noteUntil;
        GUIStyle label;
        static HorseCall instance;
        RanchShow show;
        RanchRace race;
        static AudioClip whistle;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<HorseCall>() != null) return;
            p.gameObject.AddComponent<HorseCall>().player = p;
        }

        void Awake() { instance = this; }
        void OnDestroy() { if (instance == this) instance = null; }

        void Start()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            show = FindFirstObjectByType<RanchShow>();
            race = FindFirstObjectByType<RanchRace>();
        }

        // ------------------------------------------------------------------ which horses
        /// <summary>Your horses: tamed, not mer-horses, not the one you are on, and not already on your lead.</summary>
        List<RanchHorse> cached;
        float cachedAt;

        List<RanchHorse> Yours()
        {
            if (cached != null && Time.unscaledTime < cachedAt) return cached;      // OnGUI runs several times a frame
            cachedAt = Time.unscaledTime + 0.3f;
            if (roster != RanchHorse.Roster || horses == null)
            {
                roster = RanchHorse.Roster;
                horses = FindObjectsByType<RanchHorse>(FindObjectsSortMode.None);
            }
            var list = new List<RanchHorse>();
            foreach (var h in horses)
            {
                if (h == null || !h.gameObject.activeInHierarchy || !h.Tamed || h.Ridden || h.keepIn) continue;
                if (Backlog.MerHorses.IsMerHorse(h)) continue;
                if (h.Leader == transform && !h.called) continue;
                list.Add(h);
            }
            list.Sort((a, b) => Gap(a).CompareTo(Gap(b)));
            cached = list;
            return list;
        }

        float Gap(RanchHorse h)
        {
            Vector3 d = h.transform.position - transform.position;
            d.y = 0f;
            return d.magnitude;
        }

        static string Name(RanchHorse h) => h.Needs != null && !string.IsNullOrEmpty(h.Needs.displayName) ? h.Needs.displayName : "Your horse";

        /// <summary>Why you cannot whistle right now, or null when you can.</summary>
        string Blocked()
        {
            if (player.Swimming || RanchWater.SurfaceDepth(transform.position) > RanchWater.WadeDepth) return "Get out of the water first, then call.";
            if (RanchHouse.CameraInside) return "Step outside to call your horse.";
            var barn = RanchBarn.Home;
            if (barn != null && barn.Contains(transform.position)) return "Step out of the barn to call your horse.";
            if (Indoors()) return "Step outside to call your horse.";
            return null;
        }

        /// <summary>A roof close overhead (a shop or a farm building) means you are inside.</summary>
        bool Indoors()
        {
            Vector3 from = transform.position + Vector3.up * 1.7f;
            if (!Physics.Raycast(from, Vector3.up, out RaycastHit hit, 9f, ~0, QueryTriggerInteraction.Ignore)) return false;
            if (hit.collider is TerrainCollider) return false;          // under a cliff or in the cave mouth: still outdoors enough
            return !hit.collider.transform.IsChildOf(transform);
        }

        bool Hidden =>
            player == null || player.Riding || RanchMap.IsOpen || Backlog.HorseDealer.IsOpen ||
            (show != null && show.Running) || (race != null && race.Running) || Ranch.CrossCountry.Running;

        // ------------------------------------------------------------------ calling
        void Whistle(RanchHorse h)
        {
            string no = Blocked();
            if (no != null) { Say(no); return; }
            if (coming != null && coming != h) coming.Call(null);
            if (whistle == null) whistle = MakeWhistle();
            SoundOut.Play2D(whistle, 0.8f);

            coming = h;
            fetches = 0;
            comingSince = Time.time;
            bestGap = Gap(h);
            bestAt = Time.time;
            answerAt = Time.time + 0.7f;
            h.SetDetail(true, true);                     // a far herd's sleep must not hold it

            bool sameSide = RanchBarn.Home == null || !RanchBarn.Home.Contains(h.transform.position);
            float climb = Mathf.Abs(h.transform.position.y - transform.position.y);
            bool inStall = h.StallNumber > 0 && RanchStall.Near(h.transform.position, 1.9f) != null;
            if (Gap(h) > hearing || !sameSide || inStall || climb > 12f || !ClearRun(h.transform.position))
            {
                if (!Fetch(h, fetchMin, fetchMax)) { coming = null; Say("There's no open ground here for " + Name(h) + " to reach you. Try somewhere more open."); return; }
                Say(Name(h) + " heard you and is on the way.");
            }
            else Say(Name(h) + " heard you and is coming.");
            h.Call(transform);
        }

        void Update()
        {
            if (coming == null) return;
            if (Time.time >= answerAt && answerAt > 0f)
            {
                answerAt = 0f;
                SoundOut.Play(SoundBank.PickFirst("Horse/Voice/whinny"), coming.transform.position + Vector3.up * 1.8f, Bus.Horse, 0.9f, 0.04f, 0.1f, 2f, 160f);
            }
            if (player.Riding || coming.Ridden) { if (!coming.Ridden) coming.Call(null); coming = null; return; }
            if (!coming.called)
            {
                // It stopped answering: either it is here, or it was taken on a lead or ridden off.
                if (Gap(coming) < 5f) Say(Name(coming) + " is here.");
                coming = null;
                return;
            }
            float gap = Gap(coming);
            // Through a portal or across the map in a moment: bring it round again on the new side.
            if (gap > 400f) { Refetch(fetchMin, fetchMax); return; }
            if (gap < bestGap - 1f) { bestGap = gap; bestAt = Time.time; }
            // Not getting closer (a fence, a building, a cliff in the way): bring it round nearer, out of sight.
            if (Time.time - bestAt > 6f)
            {
                if (fetches >= 3) { Say(Name(coming) + " can't find a way to you here. Try somewhere more open."); coming.Call(null); coming = null; return; }
                Refetch(Mathf.Max(8f, fetchMin - 10f * fetches), Mathf.Max(14f, fetchMax - 14f * fetches));
            }
        }

        void Refetch(float near, float far)
        {
            fetches++;
            bestAt = Time.time;
            if (Fetch(coming, near, far)) bestGap = Gap(coming);
        }

        /// <summary>Puts the horse on open ground out of sight behind you, facing you, with a clear run in.</summary>
        bool Fetch(RanchHorse h, float near, float far)
        {
            var cam = Camera.main;
            Vector3 back = cam != null ? -cam.transform.forward : -transform.forward;
            back.y = 0f;
            if (back.sqrMagnitude < 0.01f) back = -transform.forward;
            back.Normalize();
            float[] turns = { 0f, 30f, -30f, 60f, -60f, 95f, -95f, 140f, -140f };
            for (int ring = 0; ring < 3; ring++)
            {
                float r = Mathf.Lerp(far, near, ring / 2f);
                foreach (float t in turns)
                {
                    Vector3 dir = Quaternion.Euler(0f, t, 0f) * back;
                    if (!Ground(transform.position + dir * r, out Vector3 spot)) continue;
                    if (!ClearRun(spot)) continue;
                    if (Seen(cam, spot) && r > 12f) continue;
                    Vector3 face = transform.position - spot;
                    h.PlaceAt(spot + Vector3.up * 0.1f, Mathf.Atan2(face.x, face.z) * Mathf.Rad2Deg);
                    h.SetDetail(true, true);
                    return true;
                }
            }
            return false;
        }

        /// <summary>Open, dry, level enough ground at this spot, near your own height, with room for a horse.</summary>
        bool Ground(Vector3 at, out Vector3 spot)
        {
            spot = at;
            Vector3 top = new Vector3(at.x, transform.position.y + 40f, at.z);
            if (!Physics.Raycast(top, Vector3.down, out RaycastHit hit, 90f, ~0, QueryTriggerInteraction.Ignore)) return false;
            if (hit.normal.y < 0.82f) return false;
            // Land, or a flat paving slab or road laid on it; not a roof, a fence or a rock.
            if (!(hit.collider is TerrainCollider) && hit.collider.bounds.size.y > 0.8f) return false;
            if (Mathf.Abs(hit.point.y - transform.position.y) > 8f) return false;
            if (RanchWater.SurfaceDepth(hit.point) > 0.1f || World.CanalGuard.Inside(hit.point)) return false;
            var barn = RanchBarn.Home;
            if (barn != null && barn.Contains(hit.point)) return false;
            // Room for the body: a capsule from chest to rump, clear of everything but the ground.
            Vector3 a = hit.point + Vector3.up * 0.9f, b = hit.point + Vector3.up * 1.6f;
            foreach (var c in Physics.OverlapCapsule(a, b, 1.1f, ~0, QueryTriggerInteraction.Ignore))
                if (!(c is TerrainCollider) && c != hit.collider) return false;
            spot = hit.point;
            return true;
        }

        /// <summary>Nothing but ground between that spot and you, at the height of a horse's chest.</summary>
        bool ClearRun(Vector3 from)
        {
            Vector3 start = from + Vector3.up * 1.1f, end = transform.position + Vector3.up * 1.1f;
            Vector3 d = end - start;
            float len = d.magnitude - 2.5f;
            if (len <= 0f) return true;
            foreach (var hit in Physics.SphereCastAll(start, 0.5f, d.normalized, len, ~0, QueryTriggerInteraction.Ignore))
            {
                if (hit.collider is TerrainCollider) continue;
                var t = hit.collider.transform;
                if (t.IsChildOf(transform) || (coming != null && t.IsChildOf(coming.transform))) continue;
                if (hit.collider.GetComponentInParent<RanchHorse>() != null) continue;        // another horse moves aside
                return false;
            }
            return true;
        }

        static bool Seen(Camera cam, Vector3 spot)
        {
            if (cam == null) return false;
            Vector3 v = cam.WorldToViewportPoint(spot + Vector3.up * 1.2f);
            return v.z > 0f && v.x > -0.15f && v.x < 1.15f && v.y > -0.15f && v.y < 1.15f;
        }

        // ------------------------------------------------------------------ whistle sound
        /// <summary>A two-note rider's whistle, made in code (no recording needed): up, then a long fall.</summary>
        internal static AudioClip MakeWhistle()
        {
            const int rate = 44100;
            float length = 1.15f;
            int n = (int)(rate * length);
            var data = new float[n];
            float phase = 0f;
            var rng = new System.Random(7);
            for (int i = 0; i < n; i++)
            {
                float t = i / (float)rate;
                float f, env;
                if (t < 0.32f)
                {
                    float k = t / 0.32f;
                    f = Mathf.Lerp(1750f, 2550f, Mathf.SmoothStep(0f, 1f, k));
                    env = Mathf.Clamp01(t / 0.04f) * Mathf.Clamp01((0.32f - t) / 0.05f);
                }
                else if (t > 0.42f)
                {
                    float k = (t - 0.42f) / (length - 0.42f);
                    f = Mathf.Lerp(2600f, 1600f, k * k) * (1f + 0.006f * Mathf.Sin(t * 2f * Mathf.PI * 6f));
                    env = Mathf.Clamp01((t - 0.42f) / 0.04f) * Mathf.Clamp01((length - t) / 0.25f);
                }
                else { f = 2550f; env = 0f; }
                phase += 2f * Mathf.PI * f / rate;
                float breath = ((float)rng.NextDouble() * 2f - 1f) * 0.05f;
                data[i] = (Mathf.Sin(phase) * 0.9f + 0.08f * Mathf.Sin(phase * 2f) + breath) * env * 0.55f;
            }
            var clip = AudioClip.Create("horse_call_whistle", n, 1, rate, false);
            clip.SetData(data, 0);
            return clip;
        }

        // ------------------------------------------------------------------ screen
        void Say(string text) { note = text; noteUntil = Time.time + 3.5f; }

        /// <summary>The horses you can call from here; none on horseback or during a show or race.</summary>
        public static List<RanchHorse> Callable() => instance == null || instance.Hidden ? new List<RanchHorse>() : instance.Yours();

        /// <summary>Whistles for this horse: Call in the Horses list.</summary>
        public static void CallNow(RanchHorse h) { if (instance != null && h != null && !instance.Hidden) instance.Whistle(h); }

        /// <summary>Where a horse is now, in a few words, for the Horses list: "In stall 3", "240 yd away".</summary>
        public static string Where(RanchHorse h)
        {
            if (instance == null || h == null) return "";
            if (h.Ridden) return "You are riding it";
            if (h == instance.coming) return "On its way to you";
            if (h.StallNumber > 0 && RanchStall.Near(h.transform.position, 1.9f) != null) return "In stall " + h.StallNumber;
            float gap = instance.Gap(h);
            return gap < 6f ? "Beside you" : gap < 160f ? Mathf.RoundToInt(gap * 1.0936f / 5f) * 5 + " yd away" : (gap / 1609.34f).ToString("0.0") + " mi away";   // miles (user, Dec 23)
        }

        void OnGUI()
        {
            if (Hidden) return;
            if (label == null) label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            DrawNote();
        }

        void DrawNote()
        {
            if (Time.time >= noteUntil || note.Length == 0) return;
            label.fontSize = Mathf.Max(14, Ranch.RanchHud.FontBase / 28);
            var r = new Rect(GameScreen.width * 0.1f, GameScreen.height * 0.64f, GameScreen.width * 0.8f, GameScreen.height * 0.09f);
            GUI.color = Color.white;
            Ranch.RanchHud.Notice(r, note, label);
        }
    }
}
