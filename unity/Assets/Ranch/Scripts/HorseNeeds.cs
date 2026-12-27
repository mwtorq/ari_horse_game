using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// What a horse needs from its keeper. Each level runs from 1 (full, clean) down to 0, drops slowly while
    /// the game runs, and is remembered on the device between sessions.
    /// </summary>
    public class HorseNeeds : MonoBehaviour
    {
        public string displayName = "Horse";
        [Range(0f, 1f)] public float hunger = 0.8f;
        [Range(0f, 1f)] public float thirst = 0.8f;
        [Range(0f, 1f)] public float coat = 0.75f;
        /// <summary>Minutes of play for a full level to run out at rest. Tied to the game day's length: feed is a
        /// daily routine with slack (a full horse lasts a day and a half), water lasts two and a half days
        /// (it ran out in 30 minutes, 19 at a gallop, and the user found that too fast: B415), and the coat
        /// is the slowest, about four days.</summary>
        public float hungerMinutes = HungerDays * RanchClock.RealMinutesPerDay, thirstMinutes = 2.5f * RanchClock.RealMinutesPerDay,
            coatMinutes = CoatDays * RanchClock.RealMinutesPerDay;
        /// <summary>Game days a grown horse's feed and clean coat last at rest.</summary>
        public const float HungerDays = 1.5f, CoatDays = 4f;

        /// <summary>What the horse is good at (design point 16), each 0 to 1 and shown as a bar. Every horse
        /// starts somewhere different (set from its name) and gets better with work: galloping builds speed,
        /// clean jumps build jumping. Kept per horse like the needs.</summary>
        [Range(0f, 1f)] public float speed = -1f;
        [Range(0f, 1f)] public float jumping = -1f;
        /// <summary>Top pace at canter and gallop: 6 percent under the breed's figure for a green horse, 6 over for a trained one.</summary>
        public float SpeedFactor => 0.94f + 0.12f * Mathf.Clamp01(speed);
        /// <summary>Width of the clean-takeoff window: a trained jumper forgives more.</summary>
        public float JumpFactor => 0.85f + 0.4f * Mathf.Clamp01(jumping);
        public void TrainSpeed(float amount) { speed = Mathf.Clamp01(speed + amount); }
        public void TrainJumping(float amount) { jumping = Mathf.Clamp01(jumping + amount); Save(); }

        float saveAt;
        string Key(string what) => "ranch_need_" + gameObject.name + "_" + what;

        /// <summary>True once the player has given this horse a name of their own.</summary>
        public bool Named { get; private set; }

        /// <summary>The player's own name for this horse, kept with the profile.</summary>
        public void Rename(string name)
        {
            name = (name ?? "").Trim();
            if (name.Length == 0) return;
            if (name.Length > 18) name = name.Substring(0, 18);
            displayName = name;
            Named = true;
            RanchStore.SetText("ranch_name_" + gameObject.name, name);
            RanchStore.Flush();
        }

        void Awake()
        {
            string own = RanchStore.GetText("ranch_name_" + gameObject.name, "");
            if (own.Length > 0) { displayName = own; Named = true; }
            hunger = RanchStore.GetFloat(Key("hunger"), hunger);
            thirst = RanchStore.GetFloat(Key("thirst"), thirst);
            coat = RanchStore.GetFloat(Key("coat"), coat);
            // Starting talents differ by horse and stay the same every game: taken from the name.
            int h = 23;
            foreach (char c in gameObject.name) h = h * 31 + c;
            float a = ((uint)h % 1000u) / 1000f, b = ((uint)(h * 7 + 13) % 1000u) / 1000f;
            speed = RanchStore.GetFloat(Key("speed"), 0.25f + 0.35f * a);
            jumping = RanchStore.GetFloat(Key("jumping"), 0.25f + 0.35f * b);
        }

        /// <summary>Work makes a horse hungrier, thirstier and dustier: effort is 0 at rest, 1 at a gallop.</summary>
        public void Tick(float dt, float effort)
        {
            // A gallop costs about half again as much as standing, so a long ride does not empty the horse.
            float work = 1f + 0.6f * effort;
            hunger = Mathf.Clamp01(hunger - dt * work / (hungerMinutes * 60f));
            thirst = Mathf.Clamp01(thirst - dt * (1f + 0.3f * effort) / (thirstMinutes * 60f));
            coat = Mathf.Clamp01(coat - dt * (1f + 0.4f * effort) / (coatMinutes * 60f));
            if (Time.unscaledTime > saveAt) Save();
        }

        public bool Fit => hunger > 0.15f && thirst > 0.15f;

        public void Feed(float amount) { hunger = Mathf.Clamp01(hunger + amount); Save(); }
        public void Drink(float amount) { thirst = Mathf.Clamp01(thirst + amount); Save(); }
        public void Brush(float amount) { coat = Mathf.Clamp01(coat + amount); Save(); }

        void Save()
        {
            saveAt = Time.unscaledTime + 15f;
            RanchStore.SetFloat(Key("hunger"), hunger);
            RanchStore.SetFloat(Key("thirst"), thirst);
            RanchStore.SetFloat(Key("coat"), coat);
            RanchStore.SetFloat(Key("speed"), speed);
            RanchStore.SetFloat(Key("jumping"), jumping);
        }

        void OnApplicationPause(bool paused) { if (paused) { Save(); RanchStore.Flush(); } }
    }
}
