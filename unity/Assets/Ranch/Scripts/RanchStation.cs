using UnityEngine;

namespace Ranch
{
    /// <summary>A place where care work happens: the hay stack, the grain bin, the wash rack (Backlog), the hand pump or the water trough.</summary>
    public class RanchStation : MonoBehaviour
    {
        public enum Kind { Hay, Pump, Trough, Grain, Wash }

        public Kind kind;
        public float reach = 2.4f;
        /// <summary>Trough only: how full it is, 0 to 1, and the water surface that rises with it.</summary>
        public float level = 0.2f;
        public Transform water;
        public float waterLow = 0.08f, waterHigh = 0.54f;
        /// <summary>Trough only, set by the rundown repairs (RanchRepairSpot): a rusty pump fills at half the rate,
        /// and a leaking trough loses this much of its level each minute.</summary>
        [System.NonSerialized] public float fillScale = 1f;
        [System.NonSerialized] public float leakPerMinute;

        float shown = -1f, leakAt;

        void Awake()
        {
            if (kind == Kind.Trough) level = RanchStore.GetFloat("ranch_trough_" + gameObject.name, level);
        }

        void Update()
        {
            if (kind != Kind.Trough) return;
            if (leakPerMinute > 0f && level > 0f && Time.time > leakAt)
            {
                leakAt = Time.time + 5f;                                   // a step every few seconds, not a save every frame
                SetLevel(level - leakPerMinute * 5f / 60f);
            }
            if (water == null) return;
            shown = shown < 0f ? level : Mathf.MoveTowards(shown, level, Time.deltaTime * 0.25f);
            water.gameObject.SetActive(shown > 0.02f);
            Vector3 p = water.localPosition;
            p.y = Mathf.Lerp(waterLow, waterHigh, shown);
            water.localPosition = p;
        }

        public void Fill(float amount) { SetLevel(level + amount * fillScale); }
        public void Take(float amount) { SetLevel(level - amount); }

        void SetLevel(float value)
        {
            level = Mathf.Clamp01(value);
            RanchStore.SetFloat("ranch_trough_" + gameObject.name, level);
        }
    }
}
