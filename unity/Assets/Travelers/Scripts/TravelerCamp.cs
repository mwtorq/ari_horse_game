using Ranch;
using UnityEngine;

namespace Travelers
{
    /// <summary>
    /// A traveler's camp by the road in the evening (B790). Between 6 PM and 7:30 PM about one in four travelers still
    /// out (riding alone) makes camp instead of riding off: they ride to a flat spot 8-15 m off the road (never near a
    /// town, farm, venue or your ranch, by TravelerRoads' own rules), stop, get off, leave the horse standing to graze
    /// and sit on the bedroll by a small campfire (the Campfire prop of your own camp, WorldCamp, with a warm light).
    /// You can ride up and talk as usual. The camp packs up and the traveler leaves once you are far away and it is
    /// out of view, or by 10 PM at the latest, also unseen. One camp at a time: one shared set of objects, reused,
    /// switched off while no one camps, so it costs nothing by day.
    /// The sitting pose is the rider's own RideSit clip with the legs bent up, feet on the ground and the hands on the
    /// knees (the two-bone IK of the opening's couch rider).
    /// </summary>
    [DefaultExecutionOrder(300)]       // after the rider's Animator and RanchRider; before TravelerLook (500)
    public class TravelerCamp : MonoBehaviour
    {
        public const float From = 18f, Until = 19.5f, Latest = 22f;
        /// <summary>Chance (percent) that a traveler out in the evening makes camp.</summary>
        public const int Chance = 25;
        /// <summary>Farther than this from you, and out of view, the camp packs up.</summary>
        public const float Keep = 320f;
        const float OffMin = 8f, OffMax = 15f;

        enum Stage { None, Riding, Waiting, Off, Up }

        public static TravelerCamp Instance { get; private set; }
        public Traveler Owner { get; private set; }
        Stage stage;
        float stageAt;
        Vector3 fireAt, away, along, seatAt, faceDir;
        float groundY, lightBase = 1.1f;   // a soft glow: brighter washed the grass yellow in daylight
        GameObject root, fire, pad, pillow;
        Light glow;
        bool rollWasOn, sitting;
        Transform fig, thighL, calfL, footL, thighR, calfR, footR, armL, foreL, handL, armR, foreR, handR;
        Animator anim;
        RanchRider rr;
        bool helmetOff;
        static readonly int RidingId = Animator.StringToHash("Riding"), SpeedId = Animator.StringToHash("Speed"), RideSitId = Animator.StringToHash("RideSit");

        /// <summary>The traveler's camp object (one per scene), made by TravelerRoads.</summary>
        public static TravelerCamp Make()
        {
            var go = new GameObject("Traveler camp");
            return go.AddComponent<TravelerCamp>();
        }

        void Awake() { if (Application.isPlaying) Instance = this; }
        void OnDestroy() { if (Instance == this) Instance = null; }

        /// <summary>True while this traveler is making camp or camping.</summary>
        public static bool Has(Traveler t) => t != null && Instance != null && Instance.Owner == t;
        /// <summary>True once the horse has stopped at the camp spot (held there).</summary>
        public static bool Holds(Traveler t) => Has(t) && Instance.stage >= Stage.Waiting;
        /// <summary>True while the camp is up (the horse grazes, the traveler sits by the fire).</summary>
        public static bool IsUp(Traveler t) => Has(t) && Instance.stage == Stage.Up;
        /// <summary>Where to talk to the traveler: by the fire once the camp is up, otherwise the horse.</summary>
        public static Vector3 Where(Traveler t)
        {
            if (t == null || t.horse == null) return Vector3.zero;
            if (IsUp(t) && Instance.fig != null) return Instance.fig.position;
            return t.horse.transform.position;
        }

        /// <summary>Where a speech bubble goes over the camped traveler's head (sitting or standing by the fire).</summary>
        public static bool BubbleAt(Traveler t, out Vector3 at)
        {
            at = Vector3.zero;
            if (!IsUp(t)) return false;
            var c = Instance;
            at = new Vector3(c.seatAt.x, c.groundY + (c.sitting ? 1.45f : 2.05f), c.seatAt.z);
            return true;
        }

        // ------------------------------------------------------------------ choosing a spot
        /// <summary>Looks for a flat spot 8-15 m off the road beside this traveler; on one, they ride to it.</summary>
        public bool TryStart(Traveler t, System.Random rng, TravelerRoads roads)
        {
            if (Owner != null || t == null || t.horse == null || roads == null || rng == null) return false;
            var h = t.horse;
            Vector3 f = h.transform.forward;
            f.y = 0f;
            if (f.sqrMagnitude < 1e-4f) return false;
            f.Normalize();
            Vector3 right = new Vector3(f.z, 0f, -f.x);
            Vector3 pos = h.transform.position;
            for (int k = 0; k < 6; k++)
            {
                float side = rng.Next(2) == 0 ? 1f : -1f;
                float off = OffMin + (float)rng.NextDouble() * (OffMax - OffMin);
                // The rider keeps 1.6 m right of the road's middle: measure the 8-15 m from the middle.
                float fromRider = off + (side > 0f ? -1.6f : 1.6f);
                Vector3 a = right * side;
                Vector3 p = pos + f * (4f + (float)rng.NextDouble() * 8f) + a * fromRider;
                if (!Fits(p, a, f, roads)) continue;
                Owner = t;
                fireAt = p;
                away = a;
                along = f;
                stage = Stage.Riding;
                stageAt = Time.time;
                // The horse walks off the road and stops a few meters short of the fire, on the road side of it.
                h.pace = 1;
                t.restUntil = 0f;
                t.trotUntil = 0f;
                h.RideTo(p - a * 1.5f - f * 1.2f);
                Debug.Log($"[Travelers] {t.name} makes camp at {p.x:0},{p.z:0}, {off:0} m off the road");
                return true;
            }
            return false;
        }

        /// <summary>Flat, dry land, off the road and clear of trees, fences and buildings, out of any town or farm.</summary>
        bool Fits(Vector3 p, Vector3 a, Vector3 f, TravelerRoads roads)
        {
            if (roads.NearPlace(p, 35f) || World.WorldCamp.InCity(p)) return false;
            if (roads.RoadDistance(p) < OffMin - 0.5f) return false;
            Vector3 bed = p + f * 1.75f, horse = p - a * 3.5f - f * 1.2f;
            if (roads.RoadDistance(bed) < 5f || roads.RoadDistance(horse) < 3f) return false;
            Vector3[] probe = { p, bed, horse, p + a * 2f, p - f * 1.5f, bed + a * 1f, bed - a * 1f };
            float lo = float.MaxValue, hi = float.MinValue;
            foreach (var q in probe)
            {
                if (!TravelerHorse.OnLand(q)) return false;
                float y = TravelerHorse.Ground(q, 0f);
                if (y < 0.6f) return false;                                  // not on the beach or in the water
                if (World.WorldSea.DepthAt(new Vector3(q.x, y, q.z)) > 0.05f) return false;
                lo = Mathf.Min(lo, y);
                hi = Mathf.Max(hi, y);
            }
            if (hi - lo > 0.5f) return false;                                // flat enough to sit and sleep
            foreach (var q in new[] { p, bed, horse })
            {
                var c = new Vector3(q.x, TravelerHorse.Ground(q, 0f) + 1.4f, q.z);
                foreach (var col in Physics.OverlapSphere(c, 1.2f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore))
                    if (col != null && !(col is TerrainCollider)) return false;
            }
            return true;
        }

        // ------------------------------------------------------------------ each tick (TravelerRoads, twice a second)
        /// <summary>Moves the camp on: riding there, waiting until out of view to get off, getting off, then the camp
        /// goes up. False if it was given up (the horse could not get there).</summary>
        public bool Tick(Traveler t, bool seen)
        {
            if (!Has(t)) return false;
            var h = t.horse;
            if (h == null) { Strike(); return false; }
            float now = Time.time;
            switch (stage)
            {
                case Stage.Riding:
                    if (h.Arrived) { stage = Stage.Waiting; stageAt = now; }
                    else if (now > stageAt + 45f) { Debug.Log($"[Travelers] {t.name} gave up on the camp"); Strike(); return false; }
                    break;
                case Stage.Waiting:
                    // Get off and set up out of view if possible (the fire does not appear before your eyes).
                    if (!seen || now > stageAt + 45f)
                    {
                        rr = h.Rider != null ? h.Rider.GetComponent<RanchRider>() : null;
                        if (rr == null || rr.ClimbOff()) { stage = Stage.Off; stageAt = now; }
                        else if (now > stageAt + 50f) SetUp();
                    }
                    break;
                case Stage.Off:
                    if (rr == null || rr.OffDone || now > stageAt + 4f) SetUp();
                    break;
            }
            return true;
        }

        /// <summary>True when the camp may pack up: far from you, or 10 PM (or past midnight).</summary>
        public bool Done(float hour, float distance) => distance > Keep || hour >= Latest || hour < TravelerRoads.OutFrom;

        /// <summary>The fire seen from the camera (the horse may be out of view while the fire is not).</summary>
        public bool FireSeen(Camera cam, Vector3 me)
        {
            if (stage != Stage.Up) return false;
            Vector3 d = fireAt - me;
            d.y = 0f;
            return TravelerRoads.Seen(cam, fireAt, d.magnitude);
        }

        // ------------------------------------------------------------------ the camp
        void Build()
        {
            if (root != null) return;
            root = new GameObject("Camp");
            root.transform.SetParent(transform, false);
            root.SetActive(false);
            // The fire: the Campfire prop of your own camp (stones, crossed logs, embers).
            var wc = FindFirstObjectByType<World.WorldCamp>();
            if (wc != null && wc.firePrefab != null)
            {
                fire = Instantiate(wc.firePrefab, root.transform);
                fire.name = "Campfire";
                foreach (var c in fire.GetComponentsInChildren<Collider>(true)) Kill(c);
            }
            else Debug.LogWarning("[Travelers] no Campfire prop for the camp");
            // A warm, flickering light over the embers, without shadows (cheap on phones and tablets).
            var lg = new GameObject("Firelight");
            lg.transform.SetParent(root.transform, false);
            glow = lg.AddComponent<Light>();
            glow.type = LightType.Point;
            glow.color = new Color(1f, 0.58f, 0.28f);
            glow.range = 4.5f;
            glow.intensity = lightBase;
            glow.shadows = LightShadows.None;
            // The bedroll laid out: a flat rounded pad and a rolled end, in the traveler's blanket color.
            pad = Part(PrimitiveType.Capsule, "Bedroll");
            SoftShapes.Soften(pad, 0.22f);          // a blanket laid flat with soft, rounded edges, not a cushion
            pillow = Part(PrimitiveType.Capsule, "Bedroll_Roll");
            SoftShapes.Rolled(pillow);
            var h = Owner != null ? Owner.horse : null;
            if (h == null) return;
            // Ash and trodden earth under the fire (B2111), a mesh that follows the ground (LayGround).
            if (h.campGround != null)
            {
                ground = new GameObject("Camp_Ground") { layer = 2 };
                ground.transform.SetParent(root.transform, false);
                ground.AddComponent<MeshFilter>();
                var gr = ground.AddComponent<MeshRenderer>();
                gr.sharedMaterial = h.campGround;
                gr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            }
            // A coffee pot, a tin mug and split firewood, and a blanket that lies like cloth in place of the flat pad.
            if (h.campGear == null) return;
            var all = Instantiate(h.campGear, root.transform);
            all.name = "Camp_Gear";
            foreach (var mr in all.GetComponentsInChildren<MeshRenderer>(true))
            {
                mr.gameObject.layer = 2;
                if (h.campGearLook != null) mr.sharedMaterial = h.campGearLook;
                if (mr.name == "Camp_Blanket") { blanket = mr; pad.SetActive(false); }
                else if (mr.name == "Camp_Pot") pot = mr.transform;
                else if (mr.name == "Camp_Mug") mug = mr.transform;
                else if (mr.name == "Camp_Wood") wood = mr.transform;
            }
        }

        GameObject ground;
        MeshRenderer blanket;
        Transform pot, mug, wood;
        Mesh groundMesh;

        /// <summary>The ash and trodden earth round the fire, 2.6 m across, a finger's width over the turf and following it.</summary>
        void LayGround(float turn)
        {
            if (ground == null) return;
            const int n = 10;
            const float size = 2.6f;
            if (groundMesh == null) groundMesh = new Mesh { name = "Camp_Ground" };
            var verts = new Vector3[(n + 1) * (n + 1)];
            var uvs = new Vector2[verts.Length];
            var tris = new int[n * n * 6];
            Quaternion q = Quaternion.Euler(0f, turn, 0f);
            for (int j = 0, k = 0, t = 0; j <= n; j++)
                for (int i = 0; i <= n; i++, k++)
                {
                    Vector3 p = fireAt + q * new Vector3(((float)i / n - 0.5f) * size, 0f, ((float)j / n - 0.5f) * size);
                    p.y = TravelerHorse.Ground(p, fireAt.y) + 0.014f;
                    verts[k] = p - fireAt;
                    uvs[k] = new Vector2((float)i / n, (float)j / n);
                    if (i == n || j == n) continue;
                    tris[t++] = k; tris[t++] = k + n + 1; tris[t++] = k + 1;
                    tris[t++] = k + 1; tris[t++] = k + n + 1; tris[t++] = k + n + 2;
                }
            groundMesh.Clear();
            groundMesh.vertices = verts;
            groundMesh.uv = uvs;
            groundMesh.triangles = tris;
            groundMesh.RecalculateNormals();
            groundMesh.RecalculateBounds();
            ground.transform.SetPositionAndRotation(fireAt, Quaternion.identity);
            ground.GetComponent<MeshFilter>().sharedMesh = groundMesh;
        }

        /// <summary>Stands a thing on the ground, leaning with the slope under it (reach = how far its foot goes).</summary>
        static void Stand(Transform tr, Vector3 at, Vector3 forward, float reach, float fallback)
        {
            if (tr == null) return;
            Vector3 f = new Vector3(forward.x, 0f, forward.z).normalized, r = Vector3.Cross(Vector3.up, f);
            Vector3 On(Vector3 p) { p.y = TravelerHorse.Ground(p, fallback); return p; }
            Vector3 a = On(at + f * reach), b = On(at - f * reach), c = On(at + r * reach * 0.5f), d = On(at - r * reach * 0.5f);
            Vector3 up = Vector3.Cross(a - b, c - d).normalized;
            if (up.y < 0.8f) up = Vector3.up;
            Vector3 mid = On(at);
            mid.y = Mathf.Max(mid.y, (a.y + b.y + c.y + d.y) * 0.25f);
            tr.SetPositionAndRotation(mid, Quaternion.LookRotation(Vector3.ProjectOnPlane(f, up), up));
        }

        GameObject Part(PrimitiveType type, string name)
        {
            var g = GameObject.CreatePrimitive(type);
            g.name = name;
            var col = g.GetComponent<Collider>();
            if (col != null) Kill(col);
            g.transform.SetParent(root.transform, false);
            g.layer = 2;
            return g;
        }

        static void Kill(UnityEngine.Object o) { if (Application.isPlaying) Destroy(o); else DestroyImmediate(o); }

        void SetUp()
        {
            var t = Owner;
            var h = t != null ? t.horse : null;
            if (h == null) { Strike(); return; }
            Build();
            fig = h.Rider;
            rr = fig != null ? fig.GetComponent<RanchRider>() : null;
            if (rr != null && fig.gameObject.activeSelf) rr.Stand();
            // Lay it out on the ground.
            fireAt.y = TravelerHorse.Ground(fireAt, h.transform.position.y);
            if (fire != null) fire.transform.SetPositionAndRotation(fireAt, Quaternion.Euler(0f, Random.Range(0f, 360f), 0f));
            LayGround(Random.Range(0f, 360f));
            glow.transform.position = fireAt + Vector3.up * 0.45f;
            Vector3 bed = fireAt + along * 1.75f;
            bed.y = TravelerHorse.Ground(bed, fireAt.y);
            groundY = bed.y;
            Quaternion lie = Quaternion.LookRotation(away, Vector3.up) * Quaternion.Euler(90f, 0f, 0f);   // capsule's length along `away`
            pad.transform.SetPositionAndRotation(bed + Vector3.up * 0.022f, lie);
            pad.transform.localScale = new Vector3(0.72f, 0.95f, 0.035f);
            pillow.transform.SetPositionAndRotation(bed + away * 0.82f + Vector3.up * 0.08f, Quaternion.LookRotation(away, Vector3.up) * Quaternion.Euler(0f, 0f, 90f));
            pillow.transform.localScale = new Vector3(0.17f, 0.34f, 0.17f);
            if (blanket != null)
            {
                Stand(blanket.transform, bed, away, 0.8f, groundY);
                // the rolled end lies on the blanket, on its slope
                pillow.transform.position = blanket.transform.position + blanket.transform.rotation * new Vector3(0f, 0.105f, 0.8f);
                pillow.transform.rotation = blanket.transform.rotation * Quaternion.Euler(0f, 0f, 90f);
            }
            // The pot by the stones, the mug within the sitter's reach, the firewood across the fire.
            Stand(pot, fireAt + along * 0.80f + away * 0.42f, along * 0.9f + away * 0.5f, 0.06f, fireAt.y);
            Stand(mug, bed - along * 0.56f + away * 0.50f, away * 0.6f - along, 0.04f, groundY);
            Stand(wood, fireAt - along * 1.25f + away * 0.35f, away * 0.8f + along * 0.5f, 0.2f, fireAt.y);
            // In the blanket's own material and color, from the roll behind the saddle; that roll is unpacked.
            Renderer roll = null;
            if (h.bedroll != null)
                foreach (var r in h.bedroll.GetComponentsInChildren<Renderer>(true)) if (r.name == "Roll") { roll = r; break; }
            if (roll != null)
            {
                var block = new MaterialPropertyBlock();
                roll.GetPropertyBlock(block);
                foreach (var g in new[] { pad, pillow, blanket != null ? blanket.gameObject : pad })
                {
                    var rend = g.GetComponent<Renderer>();
                    if (rend == null) continue;
                    Material m = blanket != null && g == blanket.gameObject ? h.campBlanket : g == pad && h.flatBlanket != null ? h.flatBlanket : roll.sharedMaterial;
                    if (m != null) rend.sharedMaterial = m;
                    rend.SetPropertyBlock(block);
                }
            }
            rollWasOn = h.bedroll != null && h.bedroll.activeSelf;
            if (h.bedroll != null) h.bedroll.SetActive(false);
            glow.intensity = lightBase * Daylight();
            root.SetActive(true);
            // The traveler sits on the bedroll, facing the fire.
            seatAt = bed - away * 0.15f;
            faceDir = fireAt - seatAt;
            faceDir.y = 0f;
            faceDir = faceDir.sqrMagnitude > 1e-4f ? faceDir.normalized : -along;
            if (fig != null)
            {
                fig.SetParent(root.transform, true);
                fig.localScale = Vector3.one;
                fig.gameObject.SetActive(true);
                anim = fig.GetComponent<Animator>();
                FindBones();
                sitting = anim != null && thighL != null && calfL != null && footL != null && thighR != null && calfR != null && footR != null &&
                          (anim.runtimeAnimatorController == null || anim.HasState(0, RideSitId));
                fig.rotation = Quaternion.LookRotation(faceDir, Vector3.up);
                var anchor = fig.Find("SeatAnchor");
                if (sitting && anchor != null) fig.position += new Vector3(seatAt.x, groundY + 0.06f, seatAt.z) - anchor.position;
                else
                {
                    // No sitting pose: stand by the fire instead.
                    sitting = false;
                    fig.position = new Vector3(seatAt.x, groundY, seatAt.z) - faceDir * 0.3f;
                }
                Animate();
                if (sitting && anim != null && anim.isActiveAndEnabled && anim.runtimeAnimatorController != null) anim.Play(RideSitId, 0, 0f);
            }
            // A riding helmet comes off by the fire (a felt hat stays on).
            helmetOff = t != null && t.hat == "helmet" && fig != null;
            if (helmetOff)
            {
                try { Rider.Headwear.Put(fig.gameObject, "", t.hatShell, t.hatTrim, 0.16f); }
                catch (System.Exception e) { Debug.LogWarning("[Travelers] camp helmet: " + e.Message); helmetOff = false; }
            }
            stage = Stage.Up;
            Debug.Log($"[Travelers] {t.name}'s camp is up ({(sitting ? "sitting" : "standing")} by the fire)");
        }

        void FindBones()
        {
            thighL = calfL = footL = thighR = calfR = footR = armL = foreL = handL = armR = foreR = handR = null;
            if (anim == null || !anim.isHuman) return;
            thighL = anim.GetBoneTransform(HumanBodyBones.LeftUpperLeg);
            calfL = anim.GetBoneTransform(HumanBodyBones.LeftLowerLeg);
            footL = anim.GetBoneTransform(HumanBodyBones.LeftFoot);
            thighR = anim.GetBoneTransform(HumanBodyBones.RightUpperLeg);
            calfR = anim.GetBoneTransform(HumanBodyBones.RightLowerLeg);
            footR = anim.GetBoneTransform(HumanBodyBones.RightFoot);
            armL = anim.GetBoneTransform(HumanBodyBones.LeftUpperArm);
            foreL = anim.GetBoneTransform(HumanBodyBones.LeftLowerArm);
            handL = anim.GetBoneTransform(HumanBodyBones.LeftHand);
            armR = anim.GetBoneTransform(HumanBodyBones.RightUpperArm);
            foreR = anim.GetBoneTransform(HumanBodyBones.RightLowerArm);
            handR = anim.GetBoneTransform(HumanBodyBones.RightHand);
        }

        /// <summary>The Animator forgets its parameters each time its object is switched on: set them every frame.</summary>
        void Animate()
        {
            if (anim == null || !anim.isActiveAndEnabled) return;
            anim.SetBool(RidingId, sitting);
            anim.SetFloat(SpeedId, 0f);
        }

        /// <summary>Packs up: the fire and bedroll go, the roll goes back behind the saddle, the traveler goes back to
        /// the horse (TravelerRoads then sends them on out of the game, unseen).</summary>
        public void Strike()
        {
            var t = Owner;
            var h = t != null ? t.horse : null;
            if (root != null) root.SetActive(false);
            if (helmetOff && t != null && fig != null)
            {
                try { Rider.Headwear.Put(fig.gameObject, t.hat, t.hatShell, t.hatTrim, 0.16f); }
                catch (System.Exception e) { Debug.LogWarning("[Travelers] camp helmet back: " + e.Message); }
            }
            helmetOff = false;
            if (h != null)
            {
                if (h.bedroll != null && stage == Stage.Up) h.bedroll.SetActive(rollWasOn);
                if (fig != null && root != null && fig.IsChildOf(root.transform)) h.Unseat();
            }
            Owner = null;
            stage = Stage.None;
            fig = null;
            anim = null;
            rr = null;
            sitting = false;
        }

        void Update()
        {
            if (stage != Stage.Up) return;
            Animate();
            if (glow != null)
            {
                float t = Time.time;
                glow.intensity = lightBase * Daylight() * (0.82f + 0.12f * Mathf.PerlinNoise(t * 5.3f, 0.3f) + 0.08f * Mathf.Sin(t * 17f));
            }
        }

        /// <summary>How much the fire lights the ground: little in full sun, where it washed the grass yellow, more at dusk.</summary>
        static float Daylight()
        {
            var sun = RenderSettings.sun;
            float day = sun != null && sun.isActiveAndEnabled ? Mathf.Clamp01(sun.intensity * Mathf.Clamp01(-sun.transform.forward.y * 3f)) : 0f;
            return Mathf.Lerp(1.6f, 0.3f, day);
        }

        void LateUpdate() { if (stage == Stage.Up) Pose(); }

        /// <summary>Seated on the bedroll: knees up, feet on the ground toward the fire, hands resting on the knees.</summary>
        void Pose()
        {
            if (!sitting || fig == null) return;
            Vector3 f = faceDir, up = Vector3.up, right = Vector3.Cross(up, f);
            Vector3 hipC = (thighL.position + thighR.position) * 0.5f;
            float thigh = Mathf.Max(0.3f, (calfL.position - thighL.position).magnitude);
            Vector3 foot = hipC + f * (thigh * 1.05f + 0.06f);
            foot.y = groundY + 0.08f;
            Leg(thighL, calfL, footL, foot - right * 0.13f, hipC + f * 0.8f + up * 0.9f - right * 0.25f);
            Leg(thighR, calfR, footR, foot + right * 0.13f, hipC + f * 0.8f + up * 0.9f + right * 0.25f);
            // Hands on the knees, elbows out and down.
            if (armL != null && foreL != null && handL != null)
                Opening.CouchRider.TwoBone(armL, foreL, handL, calfL.position + up * 0.08f - f * 0.04f, armL.position - right * 0.3f - up * 0.35f + f * 0.1f);
            if (armR != null && foreR != null && handR != null)
                Opening.CouchRider.TwoBone(armR, foreR, handR, calfR.position + up * 0.08f - f * 0.04f, armR.position + right * 0.3f - up * 0.35f + f * 0.1f);
        }

        static void Leg(Transform a, Transform b, Transform c, Vector3 target, Vector3 pole)
        {
            Quaternion footRot = c.rotation;
            Opening.CouchRider.TwoBone(a, b, c, target, pole);
            c.rotation = footRot;   // the foot keeps the clip's angle
        }

        // ------------------------------------------------------------------ CI still
        /// <summary>Editor stills: the camp up at a spot, the traveler (seated on its horse) taken off and sat by the
        /// fire, the Animator stepped so the pose is in place. Call Strike, then Unseat the horse, afterwards.</summary>
        public bool PoseForStill(Traveler t, Vector3 fire, Vector3 awayFromRoad)
        {
            if (t == null || t.horse == null) return false;
            awayFromRoad.y = 0f;
            if (awayFromRoad.sqrMagnitude < 1e-4f) return false;
            Owner = t;
            away = awayFromRoad.normalized;
            along = new Vector3(-away.z, 0f, away.x);
            fireAt = fire;
            SetUp();
            if (anim != null)
            {
                anim.Rebind();
                Animate();
                anim.Update(0f);
                anim.Update(0.4f);
                anim.Update(0.4f);
            }
            Pose();
            return stage == Stage.Up;
        }
    }
}
