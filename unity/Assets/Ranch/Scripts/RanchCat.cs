using UnityEngine;

namespace Ranch
{
    /// <summary>A barn cat: sits in its spot washing a paw. Both cats share one model, so each sets its own coat
    /// and starts its washing at a different moment and pace.</summary>
    public class RanchCat : MonoBehaviour
    {
        [Tooltip("Coat texture for this cat; none keeps the model's own gray.")]
        public Texture2D coat;
        [Tooltip("Tufts and whiskers to match the coat.")]
        public Texture2D fur;
        public float pace = 1f;
        [Range(0f, 1f)] public float startAt;

        void Start()
        {
            Apply();
            var an = GetComponentInChildren<Animator>();
            if (an != null && an.runtimeAnimatorController != null)
            {
                an.SetFloat("Pace", pace);
                an.Play("Groom", 0, startAt);
            }
        }

        /// <summary>Also called by the build's screenshots, which never run Start.</summary>
        public void Apply()
        {
            if (coat == null && fur == null) return;
            var block = new MaterialPropertyBlock();
            foreach (var r in GetComponentsInChildren<Renderer>(true))
            {
                var mats = r.sharedMaterials;
                for (int i = 0; i < mats.Length; i++)
                {
                    if (mats[i] == null) continue;
                    string n = mats[i].name.ToLowerInvariant();
                    Texture2D tex = n.Contains("fur") ? fur : coat;
                    if (tex == null) continue;
                    r.GetPropertyBlock(block, i);
                    block.SetTexture("_BaseMap", tex);
                    r.SetPropertyBlock(block, i);
                }
            }
        }
    }
}
