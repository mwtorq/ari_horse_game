using UnityEngine;

namespace Ranch
{
    /// <summary>A barn cat: sits in its spot washing a paw, and now and then walks to another spot. Both cats share
    /// one sitting and one walking model, so each sets its own coat and starts at a different moment and pace.</summary>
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

        [Tooltip("The walking model (B572), shown while the cat walks from one place to another; null keeps the old hop.")]
        public GameObject walker;
        [Tooltip("The sitting model, hidden while the cat walks.")]
        public GameObject sitter;
        public Texture2D walkerCoat;
        [Tooltip("Ground speed of the walk clip at Pace 1, in meters a second (measured by build_cat_walk.py).")]
        public float walkSpeed = 0.22f;

        // "Barn cats should walk around a bit - currently they do nothing" (user, Dec 23, 2026; B572). Every minute or
        // two a cat gets up and walks along its side of the aisle to another of its places on the floor, then sits and
        // washes again. Its home spot is up on a ledge, so going up there or coming down still happens while you are
        // not looking (no climbing clip).
        const float WalkPace = 1.45f;            // the clip's cycle is slow for a cat; this gives about 0.33 m/s
        float moveAt;
        int at = -1;
        Renderer[] shown;
        Transform barn;
        bool walking;
        Vector3 walkTo;
        float walkFace;
        Animator sitAnim, walkAnim;

        void Update()
        {
            if (perches == null || perches.Length == 0 || barn == null) return;
            if (walking) { Walk(); return; }
            if (Time.time < moveAt) return;
            moveAt = Time.time + 3f;
            // From a floor spot the cat usually walks to another floor spot; going home to the ledge (or down from
            // it) happens only out of sight.
            bool canWalk = walker != null && at >= 0 && perches.Length > 1 && Random.value < 0.75f;
            if (canWalk)
            {
                int next = Random.Range(0, perches.Length);
                if (next == at) next = (next + 1) % perches.Length;
                StartWalk(next);
                return;
            }
            foreach (var r in shown) if (r != null && r.isVisible) return;
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude < 36f) return;
            int to = at < 0 ? Random.Range(0, perches.Length) : -1;
            Vector3 local = to < 0 ? home : perches[to];
            transform.localPosition = local;
            transform.localRotation = Quaternion.Euler(0f, to < 0 ? homeYaw : Facing(to), 0f);
            at = to;
            Sat();
        }

        float Facing(int i) => perchFacing != null && i < perchFacing.Length ? perchFacing[i] : 0f;

        void StartWalk(int next)
        {
            walkTo = perches[next];
            walkFace = Facing(next);
            at = next;
            walking = true;
            if (sitter != null) sitter.SetActive(false);
            walker.SetActive(true);
            walker.transform.localPosition = Vector3.zero;
            walker.transform.localRotation = Quaternion.identity;
            ApplyWalker();
            if (walkAnim == null) walkAnim = walker.GetComponent<Animator>();
            if (walkAnim != null && walkAnim.runtimeAnimatorController != null)
            {
                walkAnim.SetFloat("Pace", WalkPace);
                walkAnim.Play("Walk", 0, Random.value);
            }
        }

        void Walk()
        {
            Vector3 gap = walkTo - transform.localPosition;
            gap.y = 0f;
            float scale = Mathf.Max(0.01f, transform.localScale.x);
            float step = walkSpeed * WalkPace * scale * Time.deltaTime;
            if (gap.magnitude > 0.05f)
            {
                var want = Quaternion.LookRotation(gap.normalized, Vector3.up);
                transform.localRotation = Quaternion.RotateTowards(transform.localRotation, want, 200f * Time.deltaTime);
                // Walk on once roughly facing the way (a cat turns on the spot first).
                if (Quaternion.Angle(transform.localRotation, want) < 35f)
                    transform.localPosition += gap.normalized * Mathf.Min(step, gap.magnitude);
                return;
            }
            var face = Quaternion.Euler(0f, walkFace, 0f);
            transform.localRotation = Quaternion.RotateTowards(transform.localRotation, face, 160f * Time.deltaTime);
            if (Quaternion.Angle(transform.localRotation, face) > 4f) return;
            transform.localPosition = new Vector3(walkTo.x, walkTo.y, walkTo.z);
            walking = false;
            walker.SetActive(false);
            if (sitter != null) sitter.SetActive(true);
            Sat();
        }

        void Sat()
        {
            moveAt = Time.time + Random.Range(45f, 100f);
            if (sitAnim == null) sitAnim = sitter != null ? sitter.GetComponent<Animator>() : GetComponentInChildren<Animator>();
            if (sitAnim != null && sitAnim.runtimeAnimatorController != null)
            {
                sitAnim.SetFloat("Pace", pace * Random.Range(0.8f, 1.2f));
                sitAnim.Play("Groom", 0, Random.value);
            }
        }

        void ApplyWalker()
        {
            if (walker == null || walkerCoat == null) return;
            var block = new MaterialPropertyBlock();
            foreach (var r in walker.GetComponentsInChildren<Renderer>(true))
                for (int i = 0; i < r.sharedMaterials.Length; i++)
                {
                    r.GetPropertyBlock(block, i);
                    block.SetTexture("_BaseMap", walkerCoat);
                    r.SetPropertyBlock(block, i);
                }
        }

        Vector3 home;
        float homeYaw;

        void Start()
        {
            barn = transform.parent;
            home = transform.localPosition;
            homeYaw = transform.localEulerAngles.y;
            shown = sitter != null ? sitter.GetComponentsInChildren<Renderer>(true) : GetComponentsInChildren<Renderer>(true);
            moveAt = Time.time + Random.Range(40f, 90f);
            Apply();
            var an = sitter != null ? sitter.GetComponent<Animator>() : GetComponentInChildren<Animator>();
            if (an != null && an.runtimeAnimatorController != null)
            {
                an.SetFloat("Pace", pace);
                an.Play("Groom", 0, startAt);
            }
        }

        /// <summary>For the build's stills: shows the walking model posed partway through its stride (true), or puts
        /// the sitting cat back (false). Returns false when this cat has no walking model.</summary>
        public bool ShowWalking(bool on)
        {
            if (walker == null) return false;
            walker.SetActive(on);
            if (sitter != null) sitter.SetActive(!on);
            if (!on) return true;
            ApplyWalker();
            var an = walker.GetComponent<Animator>();
            var clips = an != null && an.runtimeAnimatorController != null ? an.runtimeAnimatorController.animationClips : null;
            if (clips != null && clips.Length > 0) clips[0].SampleAnimation(walker, clips[0].length * 0.25f);
            return true;
        }

        /// <summary>Also called by the build's screenshots, which never run Start.</summary>
        public void Apply()
        {
            if (coat == null && fur == null) return;
            var block = new MaterialPropertyBlock();
            foreach (var r in GetComponentsInChildren<Renderer>(true))
            {
                if (walker != null && r.transform.IsChildOf(walker.transform)) continue;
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
