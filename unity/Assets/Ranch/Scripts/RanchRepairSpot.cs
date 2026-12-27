using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// One thing on the run-down ranch that can be fixed: a fence run, a gate, the barn roof, a stall gate, the
    /// house paint, a junk pile... The scene builder fills it in (Editor/RanchSceneBuilder.Rundown.cs). While it is
    /// broken it shows the broken objects and the worn materials; once fixed it shows the fresh ones. The fixed state
    /// is kept through RanchStore (key "ranch_fix_" + id), so it is saved with the player's profile.
    /// </summary>
    public class RanchRepairSpot : MonoBehaviour
    {
        public enum Effect { None, Pump, Trough }

        public string id = "";
        /// <summary>Shown on the button: "Repair the paddock fence", "Clear the junk pile".</summary>
        public string title = "";
        public string verb = "Repair";
        public int coins, boards, nails, paint;
        /// <summary>Paid out when done: XP, and boards salvaged from junk.</summary>
        public int xp = 10, salvageBoards;
        public float seconds = 3f;
        public float reach = 3.2f;
        /// <summary>World points the player can stand near to work on it (a fence run has one per section).</summary>
        public Vector3[] points = new Vector3[0];

        public GameObject[] showBroken = new GameObject[0];
        public GameObject[] showFixed = new GameObject[0];
        /// <summary>Behaviours that only run once fixed (a gate that swings).</summary>
        public Behaviour[] enableFixed = new Behaviour[0];
        public Collider[] collidersFixed = new Collider[0];
        public Renderer[] swapRenderers = new Renderer[0];
        /// <summary>Parallel lists: each fresh material is replaced by the worn one at the same index while broken.</summary>
        public Material[] freshMaterials = new Material[0], wornMaterials = new Material[0];
        public Effect effect;

        bool shownFixed;
        bool hasShown;

        string Key => "ranch_fix_" + id;
        public bool Fixed => RanchStore.GetInt(Key, 0) != 0;

        void OnEnable() { RanchRepairs.Register(this); }
        void OnDisable() { RanchRepairs.Unregister(this); }

        void Start()
        {
            if (RanchRepairs.Forced.HasValue) Show(RanchRepairs.Forced.Value);
            else Show(Fixed);
        }

        public void MarkFixed()
        {
            RanchStore.SetInt(Key, 1);
            RanchStore.Flush();
            Show(true);
        }

        public float DistanceTo(Vector3 p)
        {
            float best = (transform.position - p).sqrMagnitude;
            foreach (var q in points)
            {
                float d = (q - p).sqrMagnitude;
                if (d < best) best = d;
            }
            return Mathf.Sqrt(best);
        }

        /// <summary>Shows the broken or the fixed look and applies its effect. Safe to call any number of times.</summary>
        public void Show(bool isFixed)
        {
            if (hasShown && shownFixed == isFixed) return;
            hasShown = true;
            shownFixed = isFixed;
            foreach (var go in showBroken) if (go != null) go.SetActive(!isFixed);
            foreach (var go in showFixed) if (go != null) go.SetActive(isFixed);
            foreach (var b in enableFixed) if (b != null) b.enabled = isFixed;
            foreach (var c in collidersFixed) if (c != null) c.enabled = isFixed;
            int n = Mathf.Min(freshMaterials.Length, wornMaterials.Length);
            foreach (var r in swapRenderers)
            {
                if (r == null) continue;
                var mats = r.sharedMaterials;
                bool changed = false;
                for (int i = 0; i < mats.Length; i++)
                    for (int k = 0; k < n; k++)
                    {
                        var from = isFixed ? wornMaterials[k] : freshMaterials[k];
                        var to = isFixed ? freshMaterials[k] : wornMaterials[k];
                        if (mats[i] == from && to != null) { mats[i] = to; changed = true; break; }
                    }
                if (changed) r.sharedMaterials = mats;
            }
            ApplyEffect(isFixed);
        }

        void ApplyEffect(bool isFixed)
        {
            if (effect == Effect.None) return;
            foreach (var st in FindObjectsByType<RanchStation>(FindObjectsSortMode.None))
            {
                if (st.kind != RanchStation.Kind.Trough) continue;
                // A rusty, stiff pump brings up half a bucket per stroke; a leaking trough slowly drains.
                if (effect == Effect.Pump) st.fillScale = isFixed ? 1f : 0.5f;
                else st.leakPerMinute = isFixed ? 0f : 0.72f / RanchClock.RealMinutesPerDay;
            }
        }

        /// <summary>What is still missing for this repair, or "" when everything is on hand.</summary>
        public string Missing()
        {
            var parts = new List<string>();
            if (RanchWallet.Coins < coins) parts.Add($"{coins - RanchWallet.Coins} coins");
            if (RanchRepairs.Boards < boards) parts.Add($"{boards - RanchRepairs.Boards} boards");
            if (RanchRepairs.Nails < nails) parts.Add($"{nails - RanchRepairs.Nails} nails");
            if (RanchRepairs.Paint < paint) parts.Add($"{paint - RanchRepairs.Paint} paint");
            return string.Join(", ", parts);
        }

        public string Cost()
        {
            var parts = new List<string>();
            if (coins > 0) parts.Add($"{coins} coins");
            if (boards > 0) parts.Add($"{boards} boards");
            if (nails > 0) parts.Add(nails == 1 ? "1 box of nails" : $"{nails} boxes of nails");
            if (paint > 0) parts.Add(paint == 1 ? "1 can of paint" : $"{paint} cans of paint");
            return parts.Count == 0 ? "free" : string.Join(", ", parts);
        }
    }
}
