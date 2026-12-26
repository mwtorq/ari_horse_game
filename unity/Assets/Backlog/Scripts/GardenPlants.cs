using System.Collections.Generic;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The plants standing in the kitchen garden's beds (B1508). The scene builder puts this on the garden with the one
    /// material every plant shares; the models are Resources/Crops/ID.fbx (Tools/blender/build_crops.py), loaded only
    /// when a bed grows that plant. Each model has a "_plant" part and, for most, a "_fruit" part that shows at harvest.
    /// </summary>
    public class GardenPlants : MonoBehaviour
    {
        public Material look;

        static readonly float[] Scale = { 0.16f, 0.42f, 0.72f, 1f };

        /// <summary>Puts a plant in a bed at a share of its growth (0 just sown, 1 ready), replacing what stood there.
        /// An empty id clears the bed.</summary>
        public void Set(Transform bed, string id, float growth, bool big)
        {
            if (bed == null) return;
            Transform now = null;
            var gone = new List<GameObject>();
            foreach (Transform c in bed)
            {
                if (!c.name.StartsWith("Crop ")) continue;
                if (now == null && !string.IsNullOrEmpty(id) && c.name == "Crop " + id) now = c;
                else gone.Add(c.gameObject);
            }
            foreach (var g in gone) { g.SetActive(false); if (Application.isPlaying) Destroy(g); else DestroyImmediate(g); }
            if (string.IsNullOrEmpty(id)) return;
            if (now == null)
            {
                var prefab = Resources.Load<GameObject>("Crops/" + id);
                if (prefab == null) { Debug.LogWarning("[Garden] no model for " + id); return; }
                now = Instantiate(prefab, bed).transform;
                now.name = "Crop " + id;
                now.localPosition = Vector3.zero;
                now.localRotation = Quaternion.identity;
                foreach (var r in now.GetComponentsInChildren<Renderer>(true)) if (look != null) r.sharedMaterial = look;
            }
            growth = Mathf.Clamp01(growth);
            foreach (var r in now.GetComponentsInChildren<Renderer>(true)) if (r.name.EndsWith("_fruit")) r.enabled = growth >= 1f;
            float at = growth * 3f;
            int k = Mathf.Min(2, (int)at);
            float s = Mathf.Lerp(Scale[k], Scale[k + 1], at - k) * (big ? 1.25f : 1f);
            now.localScale = new Vector3(s, s * (growth <= 0f ? 0.7f : 1f), s);
        }
    }
}
