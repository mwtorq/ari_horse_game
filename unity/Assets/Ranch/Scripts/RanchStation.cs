using UnityEngine;

namespace Ranch
{
    /// <summary>A place where care work happens: the hay stack, the hand pump or the water trough.</summary>
    public class RanchStation : MonoBehaviour
    {
        public enum Kind { Hay, Pump, Trough }

        public Kind kind;
        public float reach = 2.4f;
        /// <summary>Trough only: how full it is, 0 to 1, and the water surface that rises with it.</summary>
        public float level = 0.2f;
        public Transform water;
        public float waterLow = 0.08f, waterHigh = 0.54f;

        float shown = -1f;

        void Awake()
        {
            if (kind == Kind.Trough) level = PlayerPrefs.GetFloat("ranch_trough_" + gameObject.name, level);
        }

        void Update()
        {
            if (kind != Kind.Trough || water == null) return;
            shown = shown < 0f ? level : Mathf.MoveTowards(shown, level, Time.deltaTime * 0.25f);
            water.gameObject.SetActive(shown > 0.02f);
            Vector3 p = water.localPosition;
            p.y = Mathf.Lerp(waterLow, waterHigh, shown);
            water.localPosition = p;
        }

        public void Fill(float amount) { SetLevel(level + amount); }
        public void Take(float amount) { SetLevel(level - amount); }

        void SetLevel(float value)
        {
            level = Mathf.Clamp01(value);
            PlayerPrefs.SetFloat("ranch_trough_" + gameObject.name, level);
        }
    }
}
