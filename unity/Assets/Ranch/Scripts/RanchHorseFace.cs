using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A live face (B656): the horse blinks, and its ears move the way a horse's do. Each ear turns on its own now and
    /// then (toward a sound, back to the rider, forward again), both prick forward when the player comes near on foot,
    /// and both lie back at a flat gallop. Nothing here has a clip in the model, so the eyelid and ear bones are
    /// turned a little after the animation each frame. Works on the Paint body's bones (BN_L_Ear_00, BN_L_UP_Eyelid
    /// and so on); a rig without them is left alone. Added by RanchHorse.
    /// Breathing too (B658): the flanks rise and fall and the nostrils open with each breath, slowly at rest (about 12
    /// a minute) and hard and fast after a gallop (up to about 80 a minute), easing back over half a minute.
    /// </summary>
    [DefaultExecutionOrder(90)]
    public class RanchHorseFace : MonoBehaviour
    {
        class Part
        {
            public Transform t, end;
            public Quaternion wrote, start;
            public bool has;
            /// <summary>The bone as the animation left it this frame. A bone no clip moved still holds last frame's
            /// turn, so that is taken off first (edits must never stack).</summary>
            public void Begin()
            {
                if (has && t.localRotation == wrote) t.localRotation = start;
                start = t.localRotation;
            }
            public void End() { wrote = t.localRotation; has = true; }
        }

        RanchHorse horse;
        Part[] ears;            // left, right (the base bone of each)
        Part[] upLids, lowLids; // left, right
        readonly float[] earTurn = new float[2], earWant = new float[2], earUntil = new float[2];
        float back, prick, blink = 1f, blinkAt, nextLook;
        Transform belly, noseL, noseR;
        Vector3 bellyScale, noseScaleL, noseScaleR;
        float effort, breath;
        /// <summary>For the breathing sound (B1003): x is the work (0 rested, 1 blowing hard), y the breath phase in
        /// radians (belly fullest at π/2, emptiest at 3π/2).</summary>
        [UnityEngine.Scripting.Preserve] public Vector2 BreathState => new Vector2(effort, breath);
        // Sweat (B784): the coat darkens and shines after hard work, as a washed horse's does but less.
        struct Slot { public Renderer r; public int index; public Color color; public float smooth; public bool hair; }
        readonly System.Collections.Generic.List<Slot> sweatSlots = new System.Collections.Generic.List<Slot>();
        MaterialPropertyBlock sweatBlock;
        float sweat, sweatAt;
        const float SweatDarken = 0.84f, SweatSmooth = 0.5f;
        // A wet coat (B1004): after a swim, belly-deep wading or a wash the coat, mane and tail go darker and glossier
        // than sweat does, and dry over three to five minutes. Sweat and wet never stack: the darker of the two shows.
        float wet, waterAt;
        // Shaking off (B1007): out of the water and standing, a soaked horse shakes once, the twist starting at the
        // head and running down the neck (about four turns a second, dying away over a second and a half).
        Transform[] shakeNeck;          // withers to head
        float shakeAt = -1f, shakeDue;
        bool shakeOwed;
        const float ShakeLength = 1.5f, ShakeHz = 4.2f;
        const float WetDarken = 0.72f, WetSmooth = 0.55f, BellyDeep = 0.85f;
        static readonly int BaseColorId = Shader.PropertyToID("_BaseColor"), SmoothnessId = Shader.PropertyToID("_Smoothness");
        /// <summary>How wet the coat is: 1 just out of the water, 0 dry.</summary>
        public float Wetness => wet;
        float WetLook => Mathf.SmoothStep(0f, 1f, wet);
        Part[] tail;            // root to tip
        float swishAt, swishSide = 1f;
        Part[][] mane;          // mane chains and the forelock, each root to tip
        Transform maneRoot;
        Vector3 maneLast, maneVel;
        float maneBob, maneBobV, maneSway, maneSwayV, lastYaw;
        bool maneSeen;
        Animator anim;
        bool canLook;
        float lookAt;
        bool found;

        void Start()
        {
            horse = GetComponent<RanchHorse>();
            Find();
            blinkAt = Time.time + Random.Range(1f, 5f);
            swishAt = Time.time + Random.Range(2f, 9f);
            lookAt = Time.time + Random.Range(15f, 50f);
            anim = horse != null && horse.model != null ? horse.model.GetComponent<Animator>() : GetComponentInChildren<Animator>();
            if (anim != null && anim.runtimeAnimatorController != null)
                foreach (var p in anim.parameters) if (p.name == "Look" && p.type == AnimatorControllerParameterType.Trigger) canLook = true;
        }

        Part Bone(Transform root, string starts)
        {
            foreach (var t in root.GetComponentsInChildren<Transform>(true))
                if (t.name.StartsWith(starts) && t.name.IndexOf("end", System.StringComparison.OrdinalIgnoreCase) < 0)
                    return new Part { t = t, end = t.childCount > 0 ? t.GetChild(0) : null };
            return null;
        }

        static int Depth(Transform t) { int d = 0; for (var p = t.parent; p != null; p = p.parent) d++; return d; }

        void Find()
        {
            found = true;
            var root = horse != null && horse.model != null ? horse.model : transform;
            var e = new[] { Bone(root, "BN_L_Ear_00"), Bone(root, "BN_R_Ear_00") };
            if (e[0] != null && e[1] != null && e[0].end != null && e[1].end != null) ears = e;
            var u = new[] { Bone(root, "BN_L_UP_Eyelid"), Bone(root, "BN_R_UP_Eyelid") };
            var l = new[] { Bone(root, "BN_L_BT_Eyelid"), Bone(root, "BN_R_BT_Eyelid") };
            if (u[0] != null && u[1] != null && l[0] != null && l[1] != null && u[0].end != null && u[1].end != null && l[0].end != null && l[1].end != null)
            { upLids = u; lowLids = l; }
            var bp = Bone(root, "BN_Stomach");
            if (bp != null) { belly = bp.t; bellyScale = belly.localScale; }
            var nl = Bone(root, "BN_L_Nose"); var nr = Bone(root, "BN_R_Nose");
            var tb = new Part[5];
            for (int i = 0; i < 5; i++) tb[i] = Bone(root, "BN_Tail_0" + i);
            if (System.Array.TrueForAll(tb, b => b != null)) tail = tb;
            var chains = new[] { new[] { "BN_Hair_00", "BN_Hair_01", "BN_Hair_02" }, new[] { "BN_Hair_03", "BN_Hair_04", "BN_Hair_05" },
                                 new[] { "BN_Hair_06", "BN_Hair_07" }, new[] { "BN_Hair_09", "BN_Hair_10" } };
            var m = new System.Collections.Generic.List<Part[]>();
            foreach (var c in chains)
            {
                var ps = System.Array.ConvertAll(c, n => Bone(root, n));
                if (System.Array.TrueForAll(ps, b => b != null)) m.Add(ps);
            }
            if (m.Count > 0) { mane = m.ToArray(); maneRoot = mane[0][0].t.parent; }
            // The neck chain, withers to head: bones named neck, ordered by depth, and the head on the end.
            var nk = new System.Collections.Generic.List<Transform>();
            foreach (var t in root.GetComponentsInChildren<Transform>(true))
                if (t.name.IndexOf("neck", System.StringComparison.OrdinalIgnoreCase) >= 0 && t.name.IndexOf("end", System.StringComparison.OrdinalIgnoreCase) < 0) nk.Add(t);
            nk.Sort((a, b) => Depth(a).CompareTo(Depth(b)));
            if (nk.Count > 0)
            {
                var last = nk[nk.Count - 1];
                foreach (Transform c in last)
                    if (c.name.IndexOf("head", System.StringComparison.OrdinalIgnoreCase) >= 0) { nk.Add(c); break; }
                shakeNeck = nk.ToArray();
            }
            if (nl != null && nr != null) { noseL = nl.t; noseR = nr.t; noseScaleL = noseL.localScale; noseScaleR = noseR.localScale; }
        }

        /// <summary>Effort builds over about 12 s of galloping and wears off over about 35 s; the breath follows it.</summary>
        void Breathe(float dt)
        {
            float top = horse.gaitSpeeds[horse.gaitSpeeds.Length - 1];
            float work = Mathf.InverseLerp(horse.gaitSpeeds[2], top, horse.Speed);
            effort = Mathf.MoveTowards(effort, work, dt / (work > effort ? 12f : 35f));
            float perMinute = Mathf.Lerp(12f, 80f, effort);
            breath += dt * perMinute / 60f * Mathf.PI * 2f;
            if (breath > Mathf.PI * 2f) breath -= Mathf.PI * 2f;
            float inOut = Mathf.Sin(breath) * 0.5f + 0.5f;          // 0 breathed out, 1 breathed in
            if (belly != null) belly.localScale = bellyScale * (1f + Mathf.Lerp(0.012f, 0.05f, effort) * inOut);
            if (noseL != null)
            {
                float flare = 1f + Mathf.Lerp(0.03f, 0.3f, effort) * inOut;
                noseL.localScale = noseScaleL * flare;
                noseR.localScale = noseScaleR * flare;
            }
        }

        void LateUpdate()
        {
            if (horse == null || (ears == null && upLids == null && belly == null && tail == null && mane == null)) return;
            float dt = Time.deltaTime;
            if (dt <= 0f) return;
            Dry(dt);                                                      // a far horse still dries
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude > 45f * 45f) return;
            Think(dt);
            LookUp();
            Breathe(dt);
            Sweat(dt);
            Pose(1f - blink);
            Swish();
            Shake();
            Mane(dt);
        }

        /// <summary>Starts the shake once the soaked horse is out of the water and has stood still for a moment.</summary>
        void Shake()
        {
            if (shakeNeck == null || shakeNeck.Length == 0) return;
            if (shakeOwed && shakeAt < 0f)
            {
                var washer = GetComponent<Backlog.HorseWash>();
                bool still = (washer == null || !washer.enabled) && !horse.Swimming && !horse.AtWater && horse.Speed < 0.4f && !horse.Jumping;
                if (!still) shakeDue = 0f;
                else if (shakeDue <= 0f) shakeDue = Time.time + Random.Range(0.6f, 1.6f);
                else if (Time.time >= shakeDue) { shakeAt = Time.time; shakeOwed = false; }
            }
            if (shakeAt < 0f) return;
            float since = Time.time - shakeAt;
            if (since >= ShakeLength + 0.3f) { shakeAt = -1f; return; }
            ShakePose(since);
        }

        /// <summary>The shake at a time into it: each neck bone twists about its own length, the head first and most,
        /// the twist reaching the withers a little later and weaker.</summary>
        void ShakePose(float since)
        {
            int n = shakeNeck.Length;
            for (int i = n - 1; i >= 0; i--)
            {
                var b = shakeNeck[i];
                if (b == null) continue;
                float lag = (n - 1 - i) * 0.05f;                         // head (last) leads
                float u = (since - lag) / ShakeLength;
                if (u <= 0f || u >= 1f) continue;
                float swell = Mathf.Sin(Mathf.Min(u * 8f, 1f) * Mathf.PI * 0.5f) * (1f - u) * (1f - u);
                float share = Mathf.Lerp(0.35f, 1f, n > 1 ? i / (float)(n - 1) : 1f);
                float twist = Mathf.Sin((since - lag) * ShakeHz * Mathf.PI * 2f) * 48f * swell * share;
                Vector3 along = b.childCount > 0 ? (b.GetChild(0).position - b.position) : b.up;
                if (along.sqrMagnitude < 1e-6f) continue;
                b.Rotate(along.normalized, twist, Space.World);
            }
            if (ears != null)
                foreach (var e in ears) e.t.Rotate(transform.right, -18f * Mathf.Clamp01(1f - since / ShakeLength), Space.World);
            // The mane springs get a kick sideways with each twist.
            maneSwayV += Mathf.Cos(since * ShakeHz * Mathf.PI * 2f) * 6f * Mathf.Clamp01(1f - since / ShakeLength) * Time.deltaTime * 60f;
        }

        /// <summary>Editor stills: the head and neck a given time into the shake.</summary>
        public void ShakeForStill(float since)
        {
            if (horse == null) horse = GetComponent<RanchHorse>();
            if (!found) Find();
            if (shakeNeck != null) ShakePose(since);
        }

        /// <summary>A standing or walking horse swishes its tail at flies every few seconds (B780):
        /// one side and back in about a second, sometimes twice, the swing travelling down the tail.</summary>
        void Swish()
        {
            if (tail == null) return;
            foreach (var b in tail) b.Begin();
            float since = Time.time - swishAt;
            const float Length = 1.1f;
            if (since > Length)
            {
                bool again = Random.value < 0.3f;
                swishAt = Time.time + (again ? 0.15f : Random.Range(3f, 11f));
                swishSide = again ? -swishSide : (Random.value < 0.5f ? -1f : 1f);
            }
            else if (since > 0f && horse.Speed < 1.8f && !horse.Swimming)
            {
                Vector3 up = transform.up;
                float heavy = 1f - 0.35f * WetLook;                      // a wet tail swings less far
                for (int i = 0; i < tail.Length; i++)
                {
                    float u = (since - i * 0.06f) / Length;         // the tip follows the root a moment later
                    if (u <= 0f || u >= 1f) continue;
                    float swing = Mathf.Sin(u * Mathf.PI * 2f) * Mathf.Sin(u * Mathf.PI);
                    tail[i].t.Rotate(up, swishSide * swing * (6f + 5f * i) * heavy, Space.World);
                }
            }
            foreach (var b in tail) b.End();
        }

        /// <summary>The mane and forelock bounce with each step and swing out in a turn (B781). The clips move the mane
        /// at the canter and gallop but leave it almost still at the walk and trot, where a real mane flops with every
        /// beat. A spring driven by the neck's up-and-down jolts and by the horse's turning does that, lightly where
        /// the clip already moves it.</summary>
        void Mane(float dt)
        {
            if (mane == null || maneRoot == null) return;
            foreach (var c in mane) foreach (var b in c) b.Begin();
            Vector3 at = maneRoot.position;
            float yaw = transform.eulerAngles.y;
            if (!maneSeen || dt > 0.1f) { maneLast = at; maneVel = Vector3.zero; lastYaw = yaw; maneSeen = true; }
            Vector3 vel = (at - maneLast) / dt;
            float jolt = Mathf.Clamp((vel.y - maneVel.y) / dt, -60f, 60f);     // up-and-down acceleration, m/s²
            float yawRate = Mathf.DeltaAngle(lastYaw, yaw) / dt;                // degrees a second
            maneLast = at; maneVel = vel; lastYaw = yaw;
            // Springs: about 3 bounces a second, settling over a few of them. A wet mane is heavier: it swings
            // slower and less far (B1004).
            float soak = WetLook;
            float K = 360f * (1f - 0.35f * soak), D = 9f;
            maneBobV += (-K * maneBob - D * maneBobV - jolt) * dt;
            maneBob += maneBobV * dt;
            maneSwayV += (-K * 0.6f * maneSway - D * maneSwayV - yawRate * 0.6f) * dt;
            maneSway += maneSwayV * dt;
            maneBob = Mathf.Clamp(maneBob, -0.25f, 0.25f);
            maneSway = Mathf.Clamp(maneSway, -0.25f, 0.25f);
            float top = horse.gaitSpeeds[horse.gaitSpeeds.Length - 1];
            float own = 1f - 0.65f * Mathf.InverseLerp(horse.gaitSpeeds[2] * 0.9f, top * 0.6f, horse.Speed);   // the clip's own swing at speed
            Vector3 right = transform.right, up = transform.up;
            foreach (var c in mane)
                for (int i = 0; i < c.Length; i++)
                {
                    float w = own * (0.6f + 0.5f * i) * (1f - 0.4f * soak);
                    c[i].t.Rotate(right, Mathf.Clamp(maneBob * 90f * w, -14f, 14f), Space.World);
                    c[i].t.Rotate(up, Mathf.Clamp(maneSway * 60f * w, -12f, 12f), Space.World);
                }
            foreach (var c in mane) foreach (var b in c) b.End();
        }

        /// <summary>Every half minute to a minute or so, a horse standing loose looks up and paws (B782).</summary>
        void LookUp()
        {
            if (!canLook || Time.time < lookAt) return;
            lookAt = Time.time + Random.Range(30f, 80f);
            if (horse.Ridden || horse.Speed > 0.05f || horse.Jumping || horse.Backing || horse.Pivoting || horse.Swimming ||
                horse.Stabling || anim.GetBool("Graze") || anim.IsInTransition(0)) return;
            anim.SetTrigger("Look");
        }

        /// <summary>Sweat builds after a minute or so of cantering and galloping and dries over about two minutes.
        /// Skipped while the horse is wet from a wash (HorseWash), which already darkens the coat.</summary>
        void Sweat(float dt)
        {
            float top = horse.gaitSpeeds[horse.gaitSpeeds.Length - 1];
            float work = Mathf.InverseLerp(horse.gaitSpeeds[2], top, horse.Speed);
            sweat = Mathf.MoveTowards(sweat, work, dt / (work > sweat ? 70f : 120f));
            if (Time.time < sweatAt) return;
            sweatAt = Time.time + 0.25f;
            var wash = GetComponent<Backlog.HorseWash>();
            bool washing = wash != null && wash.enabled;
            float show = washing ? 0f : Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.15f, 1f, sweat));
            float soaked = washing ? 0f : WetLook;
            if (show <= 0.001f && soaked <= 0.001f)
            {
                if (sweatSlots.Count > 0)
                {
                    // Dry: the coat goes back as it was (unless a wash has taken over, which keeps its own values).
                    if (!washing) foreach (var sl in sweatSlots) Apply(sl, 1f, sl.smooth);
                    sweatSlots.Clear();
                }
                return;
            }
            if (sweatSlots.Count == 0) GatherSweat();
            float wetDark = Mathf.Lerp(1f, WetDarken, soaked);
            foreach (var sl in sweatSlots)
            {
                // Sweat shows on the coat only; water on the mane and tail too. The darker and shinier of the two wins.
                float wetSmooth = Mathf.Lerp(sl.smooth, Mathf.Max(sl.smooth, WetSmooth), soaked);
                if (sl.hair) { Apply(sl, wetDark, wetSmooth); continue; }
                Apply(sl, Mathf.Min(Mathf.Lerp(1f, SweatDarken, show), wetDark),
                      Mathf.Max(Mathf.Lerp(sl.smooth, Mathf.Max(sl.smooth, SweatSmooth), show), wetSmooth));
            }
        }

        /// <summary>Soaks the coat in the sea (swimming or wading belly-deep; legs-deep wets it a little) and dries it
        /// over about four minutes: three in the summer sun, five in winter. One value for the whole horse.</summary>
        void Dry(float dt)
        {
            if (Time.time >= waterAt)
            {
                waterAt = Time.time + 0.25f;
                float soak = 0f;
                if (horse.Swimming) soak = 1f;
                else if (horse.AtWater)
                {
                    float depth = RanchWater.SurfaceDepth(transform.position);
                    if (depth >= BellyDeep) soak = 1f;
                    else if (depth > RanchWater.WadeDepth) soak = 0.45f * Mathf.InverseLerp(RanchWater.WadeDepth, BellyDeep, depth);
                }
                if (soak > wet) { wet = soak; sweat = 0f; }               // the water rinses the sweat off too
                if (soak >= 0.9f) { shakeOwed = true; shakeDue = 0f; }   // soaked: it will shake once out and stood
                if (soak > 0f) return;
            }
            var season = global::Rider.Seasons.Now;
            float seconds = season == global::Rider.Seasons.Season.Summer ? 180f
                          : season == global::Rider.Seasons.Season.Winter ? 300f : 240f;
            if (wet > 0f) wet = Mathf.Max(0f, wet - dt / seconds);
        }

        void Apply(Slot sl, float darken, float smooth)
        {
            if (sl.r == null) return;
            sl.r.GetPropertyBlock(sweatBlock, sl.index);
            Color c = sl.color * darken;
            c.a = sl.color.a;
            sweatBlock.SetColor(BaseColorId, c);
            sweatBlock.SetFloat(SmoothnessId, smooth);
            sl.r.SetPropertyBlock(sweatBlock, sl.index);
        }

        void GatherSweat()
        {
            if (sweatBlock == null) sweatBlock = new MaterialPropertyBlock();
            var root = horse.model != null ? horse.model : transform;
            foreach (var r in root.GetComponentsInChildren<Renderer>(false))
            {
                if (!(r is SkinnedMeshRenderer) && !(r is MeshRenderer)) continue;
                if (horse.seat != null && r.transform.IsChildOf(horse.seat)) continue;     // not a rider's hair
                var mats = r.sharedMaterials;
                for (int i = 0; i < mats.Length; i++)
                {
                    var m = mats[i];
                    if (m == null) continue;
                    string n = m.name.ToLowerInvariant();
                    bool coat = n.Contains("coat"), hair = !coat && n.Contains("hair");     // the mane and tail
                    if (!coat && !hair) continue;
                    r.GetPropertyBlock(sweatBlock, i);
                    Color c = sweatBlock.isEmpty || !sweatBlock.HasColor("_BaseColor")
                        ? (m.HasProperty("_BaseColor") ? m.GetColor("_BaseColor") : Color.white)
                        : sweatBlock.GetColor("_BaseColor");
                    float sm = !sweatBlock.isEmpty && sweatBlock.HasFloat("_Smoothness") ? sweatBlock.GetFloat("_Smoothness")
                             : m.HasProperty("_Smoothness") ? m.GetFloat("_Smoothness") : 0.3f;
                    sweatSlots.Add(new Slot { r = r, index = i, color = c, smooth = sm, hair = hair });
                }
            }
        }

        /// <summary>The coat put back to its dry, clean values at once: no sweat and no water.</summary>
        public void RinseSweat()
        {
            foreach (var sl in sweatSlots) Apply(sl, 1f, sl.smooth);
            sweatSlots.Clear();
            sweat = 0f;
            wet = 0f;
        }

        /// <summary>A wash at the wash rack (HorseWash, B1004): the sweat is rinsed off and the coat, mane and tail are
        /// left soaking wet, to dry over the next few minutes.</summary>
        public void Soak()
        {
            sweat = 0f;
            wet = 1f;
            sweatAt = 0f;
            shakeOwed = true;                                             // and it shakes the water off (B1007)
            shakeDue = 0f;
        }

        /// <summary>Editor stills: the coat just out of the water (1) or dry (0).</summary>
        public void WetForStill(float amount)
        {
            if (horse == null) horse = GetComponent<RanchHorse>();
            RinseSweat();
            wet = amount;
            sweatAt = 0f;
            Sweat(0f);
        }

        /// <summary>Editor stills: the coat as it looks after a hard gallop (1) or dry (0).</summary>
        public void SweatForStill(float amount)
        {
            if (horse == null) horse = GetComponent<RanchHorse>();
            sweatSlots.Clear();
            sweat = amount;
            sweatAt = 0f;
            Sweat(0f);
        }

        void Think(float dt)
        {
            // Ears back at a flat gallop, a little at a canter.
            float top = horse.gaitSpeeds[horse.gaitSpeeds.Length - 1];
            float wantBack = Mathf.InverseLerp(top * 0.55f, top * 0.95f, horse.Speed);
            back = Mathf.MoveTowards(back, wantBack, dt * 1.5f);
            // Pricked toward a person walking up (not while ridden: then one ear keeps turning back to the rider).
            float wantPrick = 0f;
            var cam = Camera.main;
            if (!horse.Ridden && cam != null && horse.Speed < 0.5f)
            {
                Vector3 to = RanchPlayer.HeadOr(cam.transform.position) - transform.position;
                to.y = 0f;
                if (to.sqrMagnitude < 8f * 8f && Vector3.Dot(to.normalized, transform.forward) > 0.2f) wantPrick = 1f;
            }
            prick = Mathf.MoveTowards(prick, wantPrick, dt * 2f);
            // Each ear on its own: a turn out to the side or back, held a moment, then forward again.
            if (Time.time > nextLook)
            {
                int k = Random.value < 0.5f ? 0 : 1;
                bool both = Random.value < 0.25f;
                float turn = horse.Ridden && Random.value < 0.6f ? Random.Range(45f, 75f) : Random.Range(-15f, 60f);
                float hold = Random.Range(0.5f, 2.2f);
                earWant[k] = turn; earUntil[k] = Time.time + hold;
                if (both) { earWant[1 - k] = turn * Random.Range(0.5f, 1f); earUntil[1 - k] = Time.time + hold * Random.Range(0.7f, 1.2f); }
                nextLook = Time.time + Random.Range(1.2f, 5.5f);
            }
            for (int k = 0; k < 2; k++)
            {
                if (Time.time > earUntil[k]) earWant[k] = 0f;
                float want = earWant[k] * (1f - prick) * (1f - back * 0.7f);
                earTurn[k] = Mathf.Lerp(earTurn[k], want, 1f - Mathf.Exp(-9f * dt));    // ears move quickly
            }
            // Blinks: shut in about 70 ms, open in about 130 ms, every few seconds; sometimes twice.
            if (Time.time > blinkAt)
            {
                float since = Time.time - blinkAt;
                blink = since < 0.07f ? 1f - since / 0.07f : Mathf.Clamp01((since - 0.07f) / 0.13f);
                if (since > 0.2f) { blink = 1f; blinkAt = Time.time + (Random.value < 0.15f ? 0.12f : Random.Range(2.5f, 8f)); }
            }
        }

        /// <summary>Turns the bones: shut is 0 (eyes open) to 1 (closed).</summary>
        void Pose(float shut)
        {
            Transform h = transform;
            if (ears != null)
                for (int k = 0; k < 2; k++)
                {
                    var p = ears[k];
                    p.Begin();
                    Vector3 along = p.end.position - p.t.position;
                    if (along.sqrMagnitude > 1e-8f)
                    {
                        // Turning the ear's opening outward and back is a turn about the ear's own length; the two
                        // ears turn opposite ways.
                        p.t.Rotate(along.normalized, earTurn[k] * (k == 0 ? -1f : 1f), Space.World);
                        // Laid back: the tip goes back and down toward the neck.
                        if (back > 0.01f) p.t.Rotate(h.right, -45f * back, Space.World);
                    }
                    p.End();
                }
            if (upLids != null)
                for (int k = 0; k < 2; k++)
                {
                    var up = upLids[k]; var low = lowLids[k];
                    up.Begin(); low.Begin();
                    if (shut > 0.01f)
                    {
                        // The lid's hinge, from the two lid bones (measured on the model in Blender): the upper lid
                        // comes down to the lower one with a 30 degree turn about it.
                        Vector3 u = (up.end.position - up.t.position).normalized, b = (low.end.position - low.t.position).normalized;
                        Vector3 n = Vector3.Cross(u, b);
                        if (n.sqrMagnitude > 1e-6f)
                        {
                            n.Normalize();
                            Vector3 hinge = (0.5f * u - b + n * (k == 0 ? 1f : -1f)).normalized;
                            up.t.Rotate(hinge, -30f * shut * (k == 0 ? 1f : -1f), Space.World);
                        }
                    }
                    up.End(); low.End();
                }
        }

        /// <summary>For the build's stills: eyes shut (1) or open (0), ears laid back (1) or as the clip has them (0).</summary>
        public bool PoseForStill(float shut, float earsBack, float turn)
        {
            if (horse == null) horse = GetComponent<RanchHorse>();
            if (!found) Find();
            if (ears == null && upLids == null) return false;
            back = earsBack; earTurn[0] = turn; earTurn[1] = turn * 0.4f;
            foreach (var set in new[] { ears, upLids, lowLids })
                if (set != null) foreach (var p in set) p.has = false;
            Pose(shut);
            return true;
        }
    }
}
