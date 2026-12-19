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
        [Range(0f, 1f)] public float hunger = 0.55f;
        [Range(0f, 1f)] public float thirst = 0.5f;
        [Range(0f, 1f)] public float coat = 0.45f;
        /// <summary>Minutes of play for a full level to run out at rest.</summary>
        public float hungerMinutes = 14f, thirstMinutes = 10f, coatMinutes = 22f;

        float saveAt;
        string Key(string what) => "ranch_need_" + gameObject.name + "_" + what;

        void Awake()
        {
            hunger = PlayerPrefs.GetFloat(Key("hunger"), hunger);
            thirst = PlayerPrefs.GetFloat(Key("thirst"), thirst);
            coat = PlayerPrefs.GetFloat(Key("coat"), coat);
        }

        /// <summary>Work makes a horse hungrier, thirstier and dustier: effort is 0 at rest, 1 at a gallop.</summary>
        public void Tick(float dt, float effort)
        {
            float work = 1f + 2.5f * effort;
            hunger = Mathf.Clamp01(hunger - dt * work / (hungerMinutes * 60f));
            thirst = Mathf.Clamp01(thirst - dt * work / (thirstMinutes * 60f));
            coat = Mathf.Clamp01(coat - dt * (1f + 1.5f * effort) / (coatMinutes * 60f));
            if (Time.unscaledTime > saveAt) Save();
        }

        public bool Fit => hunger > 0.15f && thirst > 0.15f;

        public void Feed(float amount) { hunger = Mathf.Clamp01(hunger + amount); Save(); }
        public void Drink(float amount) { thirst = Mathf.Clamp01(thirst + amount); Save(); }
        public void Brush(float amount) { coat = Mathf.Clamp01(coat + amount); Save(); }

        void Save()
        {
            saveAt = Time.unscaledTime + 15f;
            PlayerPrefs.SetFloat(Key("hunger"), hunger);
            PlayerPrefs.SetFloat(Key("thirst"), thirst);
            PlayerPrefs.SetFloat(Key("coat"), coat);
        }

        void OnApplicationPause(bool paused) { if (paused) { Save(); PlayerPrefs.Save(); } }
    }
}
