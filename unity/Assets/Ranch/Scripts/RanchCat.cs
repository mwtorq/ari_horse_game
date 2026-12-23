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
        [Tooltip("Other places in the barn (local to the barn) this cat sits at now and then.")]
        public Vector3[] perches = new Vector3[0];
        public float[] perchFacing = new float[0];

        // "Barn cats should walk around a bit - currently they do nothing" (user, Dec 23, 2026; B572). The model has
        // only its sitting wash, no walk, so a cat does not glide across the floor: every minute or two, while you
        // are not looking at it and are not close, it has moved on to another of its places in the barn, and its
        // washing pace changes. A real walk needs a cat model with a walk cycle (asked for separately).
        float moveAt;
        int at = -1;
        Renderer[] shown;
        Transform barn;

        void Update()
        {
            if (perches == null || perches.Length == 0 || barn == null) return;
            if (Time.time < moveAt) return;
            moveAt = Time.time + 3f;
            foreach (var r in shown) if (r != null && r.isVisible) return;
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude < 36f) return;
            int next = Random.Range(-1, perches.Length);
            if (next == at) next = (next + 2) % (perches.Length + 1) - 1;
            Vector3 local = next < 0 ? home : perches[next];
            float face = next < 0 ? homeYaw : (perchFacing != null && next < perchFacing.Length ? perchFacing[next] : 0f);
            transform.localPosition = local;
            transform.localRotation = Quaternion.Euler(0f, face, 0f);
            at = next;
            moveAt = Time.time + Random.Range(55f, 110f);
            var an = GetComponentInChildren<Animator>();
            if (an != null && an.runtimeAnimatorController != null) an.SetFloat("Pace", pace * Random.Range(0.8f, 1.2f));
        }

        Vector3 home;
        float homeYaw;

        void Start()
        {
            barn = transform.parent;
            home = transform.localPosition;
            homeYaw = transform.localEulerAngles.y;
            shown = GetComponentsInChildren<Renderer>(true);
            moveAt = Time.time + Random.Range(40f, 90f);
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
