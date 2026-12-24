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
        // two a cat gets up and walks along its side of the aisle to another of its places on the floor. Its home
        // spot is up on a ledge, so going up there or coming down still happens while you are not looking (no
        // climbing clip).
        //
        // How it moves (user, Dec 23: "cat walking/turning around/stopping very unnatural looking and then immediately
        // robotically sits"; B655). The walking model has one clip, a walk. Everything else is posed on its bones
        // after the clip each frame:
        //  - it rises from its sit, moves off gently and slows to a stop (no instant full speed, no dead stop);
        //  - it turns along a curve as it walks, head and neck leading into the turn, and when it has to turn right
        //    round it steps round slowly instead of spinning like a signpost;
        //  - its steps keep time with the ground it covers (and with how fast it turns), so the paws don't skate;
        //  - arrived, it stands (legs settle square under it), looks about for a moment, then lowers its
        //    hindquarters into a sit over about a second, tail curled round, and sits there looking about with the tail
        //    tip flicking. It is the same model throughout, so nothing pops. Washing (the other model) starts only
        //    while you are not looking.
        const float WalkPace = 1.45f;            // the clip's cycle is slow for a cat; this gives about 0.33 m/s
        enum Mode { Perched, Rising, Walking, Squaring, Pausing, SittingDown, Sat }
        Mode mode = Mode.Perched;
        float moveAt, modeAt, modeFor;
        int at = -1;
        Renderer[] shown, walkShown;
        Transform barn;
        Vector3 walkTo;
        float walkFace, speed, yawRate, standW = 1f, sitW, look, lookWant, lookAt, flick;
        Animator sitAnim, walkAnim;

        [Tooltip("The walking model's bones and their standing (bind) pose, set by the scene builder.")]
        public Transform[] restBones = new Transform[0];
        public Quaternion[] restRot = new Quaternion[0];
        public Vector3[] restPos = new Vector3[0];
        readonly System.Collections.Generic.Dictionary<int, Transform> bone = new System.Collections.Generic.Dictionary<int, Transform>();
        bool bonesFound;

        bool Seen()
        {
            foreach (var r in shown) if (r != null && r.isVisible) return true;
            if (walkShown != null) foreach (var r in walkShown) if (r != null && r.isVisible) return true;
            return false;
        }

        void Update()
        {
            if (perches == null || perches.Length == 0 || barn == null) return;
            float dt = Time.deltaTime;
            switch (mode)
            {
                case Mode.Perched: Perched(); break;
                case Mode.Sat:
                    if (Time.time > moveAt) { Go(Mode.Rising, 0.9f); break; }
                    // Now and then, unseen, it starts washing (the sitting model).
                    if (Time.time > modeAt + 20f && !Seen() && Random.value < dt * 0.05f) { ShowSitter(); Sat(); mode = Mode.Perched; }
                    break;
                case Mode.Rising:
                    sitW = 1f - Mathf.SmoothStep(0f, 1f, (Time.time - modeAt) / modeFor);
                    if (Time.time > modeAt + modeFor + 0.35f) { sitW = 0f; PickWalk(); Go(Mode.Walking, 40f); }
                    break;
                case Mode.Walking: Walk(dt); break;
                case Mode.Squaring: Square(dt); break;
                case Mode.Pausing:
                    standW = Mathf.MoveTowards(standW, 1f, dt * 2.5f);
                    if (Time.time > modeAt + modeFor) Go(Mode.SittingDown, 1.1f);
                    break;
                case Mode.SittingDown:
                    standW = 1f;
                    sitW = Mathf.SmoothStep(0f, 1f, (Time.time - modeAt) / modeFor);
                    if (Time.time > modeAt + modeFor) { sitW = 1f; Go(Mode.Sat, 0f); moveAt = Time.time + Random.Range(45f, 100f); }
                    break;
            }
            if (mode != Mode.Perched && mode != Mode.Walking && mode != Mode.Squaring) Glance(dt);
        }

        void Go(Mode m, float seconds)
        {
            mode = m;
            modeAt = Time.time;
            modeFor = seconds;
            if (m != Mode.Walking && m != Mode.Squaring) { speed = 0f; yawRate = 0f; SetPace(0f); }
        }

        void Perched()
        {
            if (Time.time < moveAt) return;
            moveAt = Time.time + 1f;
            // From a floor spot the cat usually walks to another floor spot; going home to the ledge (or down from
            // it) happens only out of sight.
            bool canWalk = walker != null && at >= 0 && perches.Length > 1;
            if (canWalk && (wantWalk || Random.value < 0.75f))
            {
                // The washing model gives way to the walking one (sitting the same way); out of sight if it can be,
                // and after 20 s of being watched it gets up anyway.
                wantWalk = true;
                if (waitedFrom <= 0f) waitedFrom = Time.time;
                if (Seen() && Time.time < waitedFrom + 20f) return;
                wantWalk = false; waitedFrom = 0f;
                ShowWalker();
                standW = 1f; sitW = 1f;
                Go(Mode.Rising, 0.9f);
                return;
            }
            moveAt = Time.time + 3f;
            if (Seen()) return;
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude < 36f) return;
            int to = at < 0 ? Random.Range(0, perches.Length) : -1;
            Vector3 local = to < 0 ? home : perches[to];
            transform.localPosition = local;
            transform.localRotation = Quaternion.Euler(0f, to < 0 ? homeYaw : Facing(to), 0f);
            at = to;
            Sat();
        }

        bool wantWalk;
        float waitedFrom;

        float Facing(int i) => perchFacing != null && i < perchFacing.Length ? perchFacing[i] : 0f;

        void ShowWalker()
        {
            if (sitter != null) sitter.SetActive(false);
            walker.SetActive(true);
            walker.transform.localPosition = Vector3.zero;
            walker.transform.localRotation = Quaternion.identity;
            ApplyWalker();
            if (walkShown == null) walkShown = walker.GetComponentsInChildren<Renderer>(true);
            if (walkAnim == null) walkAnim = walker.GetComponent<Animator>();
            if (walkAnim != null)
            {
                // Posed on top of the clip every frame, so the clip must write every frame (seen or not).
                walkAnim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                if (walkAnim.runtimeAnimatorController != null) { walkAnim.Play("Walk", 0, Random.value); walkAnim.SetFloat("Pace", 0f); }
            }
        }

        void ShowSitter()
        {
            walker.SetActive(false);
            if (sitter != null) sitter.SetActive(true);
        }

        void PickWalk()
        {
            int next = Random.Range(0, perches.Length);
            if (next == at) next = (next + 1) % perches.Length;
            walkTo = perches[next];
            walkFace = Facing(next);
            at = next;
        }

        float Size => Mathf.Max(0.01f, transform.localScale.x);
        float TopSpeed => walkSpeed * WalkPace * Size;

        /// <summary>The walk clip's pace for the ground the paws cover: forward speed plus what turning adds at the
        /// shoulders and hips (about 10 cm from the middle of the cat).</summary>
        void SetPace(float groundSpeed)
        {
            if (walkAnim == null || walkAnim.runtimeAnimatorController == null) return;
            walkAnim.SetFloat("Pace", groundSpeed / Mathf.Max(0.01f, walkSpeed * Size));
        }

        void Walk(float dt)
        {
            Vector3 gap = walkTo - transform.localPosition;
            gap.y = 0f;
            float dist = gap.magnitude;
            if (dist < 0.06f || Time.time > modeAt + modeFor)
            {
                Go(Mode.Squaring, 6f);
                return;
            }
            float yaw = transform.localEulerAngles.y;
            float err = Mathf.DeltaAngle(yaw, Mathf.Atan2(gap.x, gap.z) * Mathf.Rad2Deg);
            // The turn eases in and out with how far round the way lies; the pace drops for a tight turn.
            float wantRate = Mathf.Clamp(err * 3f, -120f, 120f);
            yawRate = Mathf.MoveTowards(yawRate, wantRate, 420f * dt);
            float top = TopSpeed;
            float want = top * Mathf.Lerp(0.22f, 1f, Mathf.InverseLerp(100f, 25f, Mathf.Abs(err)));
            want = Mathf.Min(want, Mathf.Sqrt(2f * 0.35f * Size * Mathf.Max(0f, dist - 0.03f)) + 0.03f * Size);   // slowing to a stop
            speed = Mathf.MoveTowards(speed, want, (want > speed ? 0.5f : 0.7f) * Size * dt);
            yaw += yawRate * dt;
            var rot = Quaternion.Euler(0f, yaw, 0f);
            transform.localRotation = rot;
            Vector3 p = transform.localPosition + rot * Vector3.forward * (speed * dt);
            transform.localPosition = new Vector3(p.x, walkTo.y, p.z);
            SetPace(speed + Mathf.Abs(yawRate) * Mathf.Deg2Rad * 0.1f * Size);
            // The legs fall back toward standing square as it slows to nothing, and step out fully at a walk.
            standW = Mathf.MoveTowards(standW, 1f - Mathf.Clamp01(speed / (0.45f * top)), dt * 3f);
            lookWant = Mathf.Clamp(err * 0.7f, -38f, 38f);          // head first into the turn
            look = Mathf.Lerp(look, lookWant, 1f - Mathf.Exp(-6f * dt));
        }

        /// <summary>Arrived: step round, slowly, to face the way it sits there (only if it is well off).</summary>
        void Square(float dt)
        {
            speed = Mathf.MoveTowards(speed, 0f, 0.7f * Size * dt);
            float yaw = transform.localEulerAngles.y;
            float err = Mathf.DeltaAngle(yaw, walkFace);
            bool done = Mathf.Abs(err) < 22f || Time.time > modeAt + modeFor;
            float wantRate = done ? 0f : Mathf.Clamp(err * 2.2f, -70f, 70f);
            yawRate = Mathf.MoveTowards(yawRate, wantRate, 260f * dt);
            transform.localRotation = Quaternion.Euler(0f, yaw + yawRate * dt, 0f);
            float paws = speed + Mathf.Abs(yawRate) * Mathf.Deg2Rad * 0.1f * Size;
            SetPace(paws);
            standW = Mathf.MoveTowards(standW, Mathf.Abs(yawRate) > 8f ? 0.25f : 1f, dt * 2.5f);
            lookWant = done ? 0f : Mathf.Clamp(err * 0.6f, -35f, 35f);
            look = Mathf.Lerp(look, lookWant, 1f - Mathf.Exp(-5f * dt));
            if (done && Mathf.Abs(yawRate) < 2f && speed < 0.005f)
            {
                Go(Mode.Pausing, Random.Range(1.3f, 2.8f));
                lookAt = Time.time + Random.Range(0.3f, 0.7f);
            }
        }

        /// <summary>Standing or sitting: the head turns to look at something now and then.</summary>
        void Glance(float dt)
        {
            if (Time.time > lookAt)
            {
                lookWant = Random.value < 0.3f ? 0f : Random.Range(-42f, 42f);
                lookAt = Time.time + (mode == Mode.Sat ? Random.Range(2.5f, 7f) : Random.Range(0.8f, 1.6f));
            }
            look = Mathf.Lerp(look, lookWant, 1f - Mathf.Exp(-2.6f * dt));
        }

        // ------------------------------------------------------------------ posing the walking model

        Transform B(int n) => bone.TryGetValue(n, out var t) ? t : null;

        void FindBones()
        {
            bonesFound = true;
            bone.Clear();
            if (walker == null) return;
            foreach (var t in walker.GetComponentsInChildren<Transform>(true))
            {
                // "Bone_Armature" is the body; "Bone.001_Armature" and on are numbered.
                string n = t.name;
                if (!n.StartsWith("Bone")) continue;
                int k = 0;
                if (n.Length > 7 && n[4] == '.' && !int.TryParse(n.Substring(5, 3), out k)) continue;
                if (n.Length > 4 && n[4] != '.' && n[4] != '_') continue;
                if (!bone.ContainsKey(k)) bone[k] = t;
            }
        }

        bool CanPose => walker != null && restBones != null && restBones.Length > 0 && restRot.Length == restBones.Length && restPos.Length == restBones.Length;

        void LateUpdate()
        {
            if (mode == Mode.Perched || walker == null || !walker.activeSelf) return;
            flick += Time.deltaTime;
            PoseWalker();
        }

        Quaternion neckWrote, headWrote, neckBase, headBase;

        void PoseWalker()
        {
            if (!CanPose) return;
            if (!bonesFound) FindBones();
            // 1. Toward standing square: the bind pose (legs straight under the body).
            if (standW > 0.001f)
                for (int i = 0; i < restBones.Length; i++)
                {
                    var t = restBones[i];
                    if (t == null) continue;
                    t.localRotation = Quaternion.Slerp(t.localRotation, restRot[i], standW);
                    t.localPosition = Vector3.Lerp(t.localPosition, restPos[i], standW);
                }
            // 2. Down into the sit.
            if (sitW > 0.001f) SitPose(sitW);
            // 3. The head and neck turn (into a curve while walking, to look about when still). A bone the clip
            // did not write again this frame still holds last frame's turn: start from what it was before that.
            Transform neck = B(8), head = B(9);
            Vector3 up = walker.transform.up;
            if (neck != null)
            {
                if (neck.localRotation == neckWrote) neck.localRotation = neckBase;
                neckBase = neck.localRotation;
                neck.Rotate(up, look * 0.5f, Space.World);
                neckWrote = neck.localRotation;
            }
            if (head != null)
            {
                if (head.localRotation == headWrote) head.localRotation = headBase;
                headBase = head.localRotation;
                head.Rotate(up, look * 0.5f, Space.World);
                headWrote = head.localRotation;
            }
        }

        /// <summary>The sit, w from 0 (standing) to 1 (sat): the trunk tips up about the hips as they sink to the
        /// floor and come in toward the front paws, which stay where they are with the front legs upright; the hind
        /// legs fold (thigh forward, knee tight, hock and foot flat on the floor); the head stays level; the tail
        /// lies down and curls round to one side. Angles are about the cat's side-to-side axis, positive tipping
        /// forward-pointing parts upward. Made and checked on the model in Blender first.</summary>
        void SitPose(float w)
        {
            Transform body = B(0), hipT = B(3), shoulderT = B(17);
            if (body == null || hipT == null || shoulderT == null) return;
            Transform m = walker.transform;
            Vector3 right = m.right, up = m.up, fwd = m.forward, ground = m.position;
            float tip = 38f * w;
            Vector3 shoulder0 = shoulderT.position;
            float hipHeight = Vector3.Dot(hipT.position - ground, up);
            body.RotateAround(hipT.position, right, -tip);
            body.position += fwd * Vector3.Dot(shoulder0 - shoulderT.position, fwd)
                           + up * (hipHeight * (1f - 0.68f * w) - Vector3.Dot(hipT.position - ground, up));
            Tip(21, -tip); Tip(23, -tip);                               // front legs stay upright
            Tip(8, -0.55f * tip); Tip(9, -0.35f * tip);                 // head level
            foreach (int side in new[] { 0, 2 })
            {
                Tip(22 + side, 25f * w); Tip(26 + side, -100f * w); Tip(30 + side, 97f * w); Tip(34 + side, -62f * w);
            }
            Tip(3, 20f * w);                                            // tail down on the floor
            float tipFlick = mode == Mode.Sat ? Mathf.Sin(flick * 2.3f) * Mathf.Clamp01(Mathf.Sin(flick * 0.37f) * 2f) * 9f : 0f;
            int k = 0;
            foreach (int n in new[] { 4, 6, 5, 7 })
            {
                var t = B(n);
                if (t != null) t.Rotate(up, 50f * w + (k >= 2 ? tipFlick : 0f), Space.World);
                k++;
            }
        }

        void Tip(int n, float degUp)
        {
            var t = B(n);
            if (t != null) t.Rotate(walker.transform.right, -degUp, Space.World);
        }

        /// <summary>For the build's stills: the walking model standing square (sit 0), partway down (0.5) or sat (1).</summary>
        public bool PoseForStill(float sit)
        {
            if (walker == null || !CanPose) return false;
            walker.SetActive(true);
            if (sitter != null) sitter.SetActive(false);
            ApplyWalker();
            foreach (var smr in walker.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
            bonesFound = false;
            standW = 1f; sitW = sit; look = 0f; mode = Mode.Pausing;
            neckWrote = headWrote = new Quaternion(0f, 0f, 0f, 0f);
            PoseWalker();
            Debug.Log($"[Ranch] cat pose for still: sit {sit:0.0}, {bone.Count} bones found, {restBones.Length} with a standing pose");
            return true;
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
            if (walker != null) walkShown = walker.GetComponentsInChildren<Renderer>(true);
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
