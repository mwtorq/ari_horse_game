using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Backlog
{
    /// <summary>
    /// More of what a horse is good at (design point 16; backlog B312), beside speed and jumping (HorseNeeds):
    ///   Turn: how quickly it turns under you (RanchHorse.turnFactor), for barrels and tight courses. Trained by
    ///         turning at a trot or faster.
    ///   Obedience: how well it answers the aids. Counts in the dressage test (DressageShow). Trained by dressage
    ///         moves and tests.
    ///   Calmness: a calm horse wastes less energy, so a sprint lasts longer (RanchHorse.staminaFactor). Trained by
    ///         quiet rides at a walk and by a calm stablehand's care (Stablehands).
    ///   Dressage: how well it does in a dressage test (DressageShow), beside obedience. Every horse has it (user,
    ///         Dec 24: "all horses have dressage stats"); Saddlebreds start well ahead ("all saddlebreds have boosted
    ///         dressage stats", B1311). Trained by dressage moves and tests.
    /// Each is 0 to 1, starts somewhere different for every horse (from its name, with a lean by breed) and is kept
    /// per horse like the needs. Shown as three more blue bars in the care panel (RanchPlayer.ExtraStats).
    /// </summary>
    public class HorseStats : MonoBehaviour
    {
        public static readonly string[] Names = { "Turn", "Obedience", "Calm", "Dressage" };
        static readonly string[] Keys = { "turn", "obedience", "calm", "dressage" };

        /// <summary>Head start in dressage by breed (B1311): the Saddlebred's is boosted.</summary>
        public static float DressageLean(string breed) => breed == "Saddlebred" ? 0.3f : 0f;

        /// <summary>Lean by breed: turn, obedience, calmness.</summary>
        static readonly Dictionary<string, Vector3> BreedLean = new Dictionary<string, Vector3>
        {
            { "Quarter Horse", new Vector3(0.14f, 0.04f, 0.08f) }, { "Mustang", new Vector3(0.06f, -0.06f, -0.04f) },
            { "Arabian", new Vector3(0.05f, 0f, -0.1f) }, { "Thoroughbred", new Vector3(-0.04f, 0f, -0.12f) },
            { "Morgan", new Vector3(0.04f, 0.08f, 0.06f) }, { "Friesian", new Vector3(-0.06f, 0.1f, 0.06f) },
            { "Clydesdale", new Vector3(-0.12f, 0.06f, 0.16f) }, { "Appaloosa", new Vector3(0.06f, 0.02f, 0.04f) },
            { "Saddlebred", new Vector3(0f, 0.06f, -0.04f) }, { "Shetland pony", new Vector3(0.08f, -0.12f, 0f) },
        };

        static string Key(RanchHorse h, int i) => "ranch_need_" + h.gameObject.name + "_" + Keys[i];

        static float StartValue(RanchHorse h, int i)
        {
            int n = 41 + i * 977;
            foreach (char c in h.gameObject.name) n = n * 31 + c;
            float v = 0.25f + 0.35f * (((uint)n % 1000u) / 1000f);
            string b = Breeding.BreedOf(h);
            if (i == 3) v += DressageLean(b);
            else if (b != null && BreedLean.TryGetValue(b, out var lean)) v += lean[i];
            return Mathf.Clamp01(v);
        }

        public static float Get(RanchHorse h, int i) => h == null ? 0.5f : RanchStore.GetFloat(Key(h, i), StartValue(h, i));
        public static void Set(RanchHorse h, int i, float v) { if (h != null) RanchStore.SetFloat(Key(h, i), Mathf.Clamp01(v)); }
        public static void Train(RanchHorse h, int i, float amount) { if (h != null) Set(h, i, Get(h, i) + amount); }

        public static float Turn(RanchHorse h) => Get(h, 0);
        public static float Obedience(RanchHorse h) => Get(h, 1);
        public static float Calm(RanchHorse h) => Get(h, 2);
        public static float DressageSkill(RanchHorse h) => Get(h, 3);
        public static void TrainObedience(RanchHorse h, float a) => Train(h, 1, a);
        public static void TrainCalm(RanchHorse h, float a) => Train(h, 2, a);
        public static void TrainDressage(RanchHorse h, float a) => Train(h, 3, a);

        /// <summary>Sets a new horse's stats outright (Breeding: a foal from its parents).</summary>
        public static void SetFor(string objectName, float turn, float obedience, float calm, float dressage = -1f)
        {
            if (dressage >= 0f) RanchStore.SetFloat("ranch_need_" + objectName + "_dressage", Mathf.Clamp01(dressage));
            RanchStore.SetFloat("ranch_need_" + objectName + "_turn", Mathf.Clamp01(turn));
            RanchStore.SetFloat("ranch_need_" + objectName + "_obedience", Mathf.Clamp01(obedience));
            RanchStore.SetFloat("ranch_need_" + objectName + "_calm", Mathf.Clamp01(calm));
        }

        static void Apply(RanchHorse h)
        {
            h.turnFactor = 0.88f + 0.3f * Turn(h);          // 12 percent slower for a stiff horse, 18 faster for a handy one
            h.staminaFactor = (0.85f + 0.35f * Calm(h)) * HorseBoosts.Stamina(h);   // sweet feed lifts it for a while (B314)
        }

        // ------------------------------------------------------------------ on the player

        RanchPlayer player;
        int roster = -1;
        float applyAt, lastYaw;
        RanchHorse lastMount;
        readonly float[] gained = new float[4];

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
            RanchPlayer.ExtraStats -= Bars;
            RanchPlayer.ExtraStats += Bars;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<HorseStats>() != null) return;
            p.gameObject.AddComponent<HorseStats>().player = p;
        }

        static void Bars(RanchHorse h, List<string> names, List<float> values)
        {
            if (h == null || !h.Tamed) return;
            for (int i = 0; i < Names.Length; i++) { names.Add(Names[i]); values.Add(Get(h, i)); }
        }

        void Update()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            if (roster != RanchHorse.Roster || Time.unscaledTime > applyAt)
            {
                roster = RanchHorse.Roster;
                applyAt = Time.unscaledTime + 20f;
                foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                    if (h != null && h.Tamed) Apply(h);
            }
            var m = player != null && player.Riding ? player.Mount : null;
            if (m != lastMount) { Save(lastMount); lastMount = m; if (m != null) { lastYaw = m.transform.eulerAngles.y; Apply(m); } }
            if (m == null || m.Needs == null) return;
            float dt = Time.deltaTime, yaw = m.transform.eulerAngles.y;
            float rate = Mathf.Abs(Mathf.DeltaAngle(lastYaw, yaw)) / Mathf.Max(dt, 0.0001f);
            lastYaw = yaw;
            // About ten minutes of the right work for two points, like speed (HorseNeeds).
            if (m.Gait >= 2 && rate > 30f && !m.Jumping) gained[0] += dt * 0.0003f;
            var d = Dressage.Instance;
            if (d != null && d.On && (d.MoveName != "None" || d.Collected) && m.Gait >= 1) { gained[1] += dt * 0.0003f; gained[3] += dt * 0.0003f; }
            if (m.Gait == 1 && (d == null || !d.On)) gained[2] += dt * 0.0002f;
            if (gained[0] + gained[1] + gained[2] + gained[3] > 0.01f) Save(m);
        }

        void Save(RanchHorse h)
        {
            if (h != null)
            {
                for (int i = 0; i < gained.Length; i++) if (gained[i] > 0f) Train(h, i, gained[i]);
                Apply(h);
            }
            gained[0] = gained[1] = gained[2] = gained[3] = 0f;
        }

        void OnApplicationPause(bool paused) { if (paused) Save(lastMount); }
    }
}
