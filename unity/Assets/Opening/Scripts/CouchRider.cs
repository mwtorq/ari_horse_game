using System.Collections.Generic;
using UnityEngine;

namespace Opening
{
    /// <summary>
    /// The player's rider sitting back on the couch with the pink phone in both hands. Starts from the rider's
    /// own RideSit clip (seated, hands forward), then each frame after the Animator: closes the legs and puts the
    /// feet on the floor, leans the back into the cushions, brings both hands to the phone and tips the head to
    /// look at it (two-bone IK, no extra animation clips needed). Works in edit mode for the CI screenshot.
    /// </summary>
    [DefaultExecutionOrder(200)]
    public class CouchRider : MonoBehaviour
    {
        public Transform phone;            // the pink phone: forward is out of the screen, up along its length
        public Vector3 seat;               // world point the seat anchor sits on
        public Vector3 forward = Vector3.back;
        public float floorY;
        [Range(0f, 1f)] public float lookAtPhone = 1f;
        public float recline = 16f;
        public bool animate = true;        // a slow breath and small shifts while playing

        Animator anim;
        Transform anchor, hips, spine, chest, neck, head;
        Transform thighL, calfL, footL, thighR, calfR, footR;
        Transform armL, foreL, handL, armR, foreR, handR;
        Transform midL, midR;
        Transform[][] fingersL, fingersR;  // index, middle, ring, little: proximal, intermediate, distal
        Transform[] thumbChainL, thumbChainR;
        Vector3 faceLocal;
        bool ready;

        public void Setup(Transform anchorChild)
        {
            anim = GetComponent<Animator>();
            anchor = anchorChild;
            if (anim == null || !anim.isHuman) { Debug.LogWarning("[Opening] rider has no humanoid Animator"); return; }
            hips = anim.GetBoneTransform(HumanBodyBones.Hips);
            spine = anim.GetBoneTransform(HumanBodyBones.Spine);
            chest = anim.GetBoneTransform(HumanBodyBones.Chest) ?? spine;
            neck = anim.GetBoneTransform(HumanBodyBones.Neck);
            head = anim.GetBoneTransform(HumanBodyBones.Head);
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
            ready = hips != null && head != null && thighL != null && calfL != null && footL != null && thighR != null &&
                    calfR != null && footR != null && armL != null && foreL != null && handL != null && armR != null &&
                    foreR != null && handR != null;
            if (!ready) Debug.LogWarning("[Opening] rider is missing humanoid bones; couch pose skipped");
            midL = anim.GetBoneTransform(HumanBodyBones.LeftMiddleProximal);
            midR = anim.GetBoneTransform(HumanBodyBones.RightMiddleProximal);
            fingersL = Fingers(HumanBodyBones.LeftIndexProximal);
            fingersR = Fingers(HumanBodyBones.RightIndexProximal);
            thumbChainL = Chain(HumanBodyBones.LeftThumbProximal);
            thumbChainR = Chain(HumanBodyBones.RightThumbProximal);
            if (fingersL == null || fingersR == null) Debug.LogWarning("[Opening] rider has no finger bones; hands stay as the clip has them");
            else SlimFingers();
            WarmSkin();
        }

        readonly List<Material> skinCopies = new List<Material>();

        /// <summary>Under the warm lamp the rider's skin read pale and plastic (too smooth, too bright). This clone
        /// gets its own copy of each skin material: a little warmer and darker, and matte like skin.</summary>
        void WarmSkin()
        {
            var made = new Dictionary<Material, Material>();
            foreach (var r in GetComponentsInChildren<Renderer>(true))
            {
                var mats = r.sharedMaterials;
                bool changed = false;
                for (int i = 0; i < mats.Length; i++)
                {
                    var m = mats[i];
                    if (m == null || m.name.IndexOf("skin", System.StringComparison.OrdinalIgnoreCase) < 0) continue;
                    if (!made.TryGetValue(m, out var copy))
                    {
                        copy = new Material(m) { name = m.name + " (opening)" };
                        if (copy.HasProperty("_BaseColor")) copy.SetColor("_BaseColor", copy.GetColor("_BaseColor") * new Color(0.9f, 0.82f, 0.76f, 1f));
                        if (copy.HasProperty("_Smoothness")) copy.SetFloat("_Smoothness", Mathf.Min(copy.GetFloat("_Smoothness"), 0.28f));
                        made[m] = copy; skinCopies.Add(copy);
                    }
                    mats[i] = copy; changed = true;
                }
                if (changed) r.sharedMaterials = mats;
            }
            Debug.Log($"[Opening] warmer matte skin on {made.Count} materials");
        }

        Mesh slimMesh;
        public const string SlimTag = " (slim fingers)";

        /// <summary>The rider model's fingers are thick and round-ended; this clone (only the opening's) gets a
        /// copy of the body mesh with each finger drawn in toward its bone, about 18% slimmer, the end
        /// segments tapered to the tip and the palm 14% thinner, so the nails and pads read as a real hand's. Weights and blend shapes stay.</summary>
        void SlimFingers()
        {
            foreach (var smr in GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                var src = smr.sharedMesh;
                if (src == null || smr.bones == null) continue;
                // The rider's meshes aren't readable in a player build: the editor bakes the slim copy into
                // Resources/OpeningGen/SlimFingers (OpeningSetBuilder), and the game swaps it in here.
                var baked = Resources.Load<Mesh>("OpeningGen/SlimFingers/" + src.name);
                if (baked != null && baked.vertexCount == src.vertexCount) { smr.sharedMesh = baked; continue; }
                if (!src.isReadable && !Application.isEditor) { Debug.LogWarning("[Opening] " + src.name + " is not readable; fingers keep their shape"); continue; }
                var bones = smr.bones;
                var bind = src.bindposes;
                // Finger bone index -> segment in mesh space (start, end) and its place in the finger (0, 1, 2).
                var seg = new Dictionary<int, (Vector3 a, Vector3 b, int part)>();
                void Add(Transform[][] fs)
                {
                    foreach (var ch in fs)
                        for (int k = 0; k < ch.Length; k++)
                        {
                            int bi = System.Array.IndexOf(bones, ch[k]);
                            if (bi < 0 || bi >= bind.Length) continue;
                            Vector3 a = bind[bi].inverse.MultiplyPoint3x4(Vector3.zero);
                            Vector3 b;
                            int ci = k + 1 < ch.Length && ch[k + 1] != null ? System.Array.IndexOf(bones, ch[k + 1]) : -1;
                            if (ci >= 0 && ci < bind.Length) b = bind[ci].inverse.MultiplyPoint3x4(Vector3.zero);
                            else
                            {
                                int pi = k > 0 ? System.Array.IndexOf(bones, ch[k - 1]) : -1;
                                Vector3 pa = pi >= 0 && pi < bind.Length ? bind[pi].inverse.MultiplyPoint3x4(Vector3.zero) : a;
                                b = a + (a - pa) * 0.85f;                   // the end segment: as long as most of the one before
                            }
                            if ((b - a).sqrMagnitude < 1e-8f) continue;
                            seg[bi] = (a, b, k);
                        }
                }
                if (fingersL != null) Add(fingersL);
                if (fingersR != null) Add(fingersR);
                if (seg.Count == 0) continue;
                // The palm: thinner front to back (the model's palms are puffy). Bone index -> (centre, normal).
                var palms = new Dictionary<int, (Vector3 c, Vector3 n)>();
                void Palm(Transform hand, Transform[][] fs)
                {
                    int hi = System.Array.IndexOf(bones, hand);
                    if (hi < 0 || hi >= bind.Length || fs == null) return;
                    int i0 = System.Array.IndexOf(bones, fs[0][0]), i1 = System.Array.IndexOf(bones, fs[1][0]), i3 = System.Array.IndexOf(bones, fs[3][0]);
                    if (i0 < 0 || i1 < 0 || i3 < 0) return;
                    Vector3 h = bind[hi].inverse.MultiplyPoint3x4(Vector3.zero);
                    Vector3 k0 = bind[i0].inverse.MultiplyPoint3x4(Vector3.zero), k1 = bind[i1].inverse.MultiplyPoint3x4(Vector3.zero),
                            k3 = bind[i3].inverse.MultiplyPoint3x4(Vector3.zero);
                    Vector3 n = Vector3.Cross(k1 - h, k0 - k3);
                    if (n.sqrMagnitude < 1e-10f) return;
                    palms[hi] = ((h + k1) * 0.5f, n.normalized);
                }
                Palm(handL, fingersL);
                Palm(handR, fingersR);
                var mesh = Instantiate(src);
                mesh.name = src.name + SlimTag;
                var v = mesh.vertices;
                var w = mesh.boneWeights;
                if (w == null || w.Length != v.Length) { DestroyImmediate(mesh); continue; }
                int moved = 0;
                for (int i = 0; i < v.Length; i++)
                {
                    var bw = w[i];
                    int b0 = bw.boneIndex0; float wt = bw.weight0;
                    if (bw.weight1 > wt) { b0 = bw.boneIndex1; wt = bw.weight1; }
                    if (palms.TryGetValue(b0, out var pm) && wt >= 0.5f)
                    {
                        float off = Vector3.Dot(v[i] - pm.c, pm.n);
                        v[i] -= pm.n * off * (1f - 0.86f) * Mathf.Clamp01((wt - 0.5f) * 2.5f);
                        moved++;
                        continue;
                    }
                    if (!seg.TryGetValue(b0, out var sg) || wt < 0.35f) continue;
                    Vector3 ab = sg.b - sg.a;
                    float t = Mathf.Clamp(Vector3.Dot(v[i] - sg.a, ab) / ab.sqrMagnitude, 0f, 1.25f);
                    Vector3 on = sg.a + ab * Mathf.Min(t, 1f);
                    float k = 0.82f;
                    if (sg.part == 0) k = Mathf.Lerp(1f, 0.82f, Mathf.InverseLerp(0f, 0.3f, t));   // no dent at the knuckle
                    else if (sg.part == 2) k = Mathf.Lerp(0.82f, 0.66f, Mathf.InverseLerp(0.2f, 1.1f, t)); // taper to the tip
                    k = Mathf.Lerp(1f, k, Mathf.Clamp01(wt * 1.4f));
                    v[i] = on + (v[i] - on) * k;
                    moved++;
                }
                mesh.vertices = v;
                mesh.RecalculateBounds();
                smr.sharedMesh = mesh;
                slimMesh = mesh;
                Debug.Log($"[Opening] slimmer fingers on {smr.name}: {moved} vertices");
            }
        }

        void OnDestroy()
        {
            if (slimMesh != null) { if (Application.isPlaying) Destroy(slimMesh); else DestroyImmediate(slimMesh); }
            foreach (var m in skinCopies) if (m != null) { if (Application.isPlaying) Destroy(m); else DestroyImmediate(m); }
        }

        // Humanoid finger bones run proximal, intermediate, distal, index to little finger, in HumanBodyBones order.
        Transform[] Chain(HumanBodyBones first)
        {
            var c = new Transform[3];
            for (int i = 0; i < 3; i++) c[i] = anim.GetBoneTransform(first + i);
            return c[0] != null && c[1] != null ? c : null;
        }

        Transform[][] Fingers(HumanBodyBones indexProximal)
        {
            var f = new Transform[4][];
            for (int k = 0; k < 4; k++) { f[k] = Chain(indexProximal + k * 3); if (f[k] == null) return null; }
            return f;
        }

        /// <summary>Plays the seated clip (Riding on) and steps it so the pose is in place, then poses once.</summary>
        public void StepAnimator(float seconds)
        {
            if (anim == null) return;
            anim.applyRootMotion = false;
            anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
            if (HasParam("Riding")) anim.SetBool("Riding", true);
            if (HasParam("Speed")) anim.SetFloat("Speed", 0f);
            anim.Update(0f);
            anim.Update(seconds);
        }

        bool HasParam(string n)
        {
            foreach (var p in anim.parameters) if (p.name == n) return true;
            return false;
        }

        void LateUpdate() { Pose(Application.isPlaying ? Time.time : 0f); }

        public void Pose(float t)
        {
            if (!ready) return;
            // In edit mode nothing re-poses the bones between calls, so start from the clip each time.
            if (!Application.isPlaying && anim != null) anim.Update(0f);
            Vector3 f = forward; f.y = 0f; f = f.sqrMagnitude > 0.001f ? f.normalized : Vector3.forward;
            Vector3 up = Vector3.up, right = Vector3.Cross(up, f);
            transform.rotation = Quaternion.LookRotation(f, up);
            // Seat the figure: its seat anchor (a fixed child) on the cushion, sunk a little into it.
            if (anchor != null) transform.position += seat + up * -0.03f - anchor.position;

            float breath = animate ? Mathf.Sin(t * 1.7f) : 0f;
            float shift = animate ? Mathf.Sin(t * 0.23f) * 0.5f + Mathf.Sin(t * 0.61f + 1.3f) * 0.5f : 0f;

            // Back into the cushions; a slow breath in the chest.
            // Set the torso's lean outright (whatever the riding clip had): hips-to-head tipped back by `recline`.
            if (spine != null)
            {
                Vector3 torso = (head.position - spine.position).normalized;
                Vector3 want = Quaternion.AngleAxis(-recline, right) * up;    // +angle about right tips up toward forward
                Vector3 tSide = Vector3.ProjectOnPlane(torso, right), wSide = Vector3.ProjectOnPlane(want, right);
                if (tSide.sqrMagnitude > 1e-6f) spine.rotation = Quaternion.FromToRotation(tSide.normalized, wSide.normalized) * spine.rotation;
            }
            if (chest != null && chest != spine) chest.rotation = Quaternion.AngleAxis(breath * 0.8f, right) * chest.rotation;

            // Feet on the floor in front of the couch, knees together, a little apart at the ankles.
            Vector3 hipC = (thighL.position + thighR.position) * 0.5f;
            float knee = Mathf.Max(0.3f, (calfL.position - thighL.position).magnitude);
            Vector3 footBase = hipC + f * (knee * 1.02f + 0.04f);
            footBase.y = floorY + 0.075f;
            Leg(thighL, calfL, footL, footBase - right * 0.1f + f * shift * 0.02f, hipC + f * 1f + up * 0.6f - right * 0.04f);
            Leg(thighR, calfR, footR, footBase + right * 0.12f - f * 0.03f, hipC + f * 1f + up * 0.6f + right * 0.04f);

            // One hand holds the phone the way people read one: the phone resting diagonally in her right palm,
            // fingers across the back and curled round the far edge, the thumb up the near edge onto the glass.
            // The other hand rests on her lap.
            if (phone != null)
            {
                Vector3 pr = phone.right, pu = phone.up, pf = phone.forward;   // phone.forward points out of the screen
                const float hw = 0.038f, thick = 0.006f;                         // half width and half thickness
                Vector3 sideR = Vector3.Dot(pr, right) > 0f ? pr : -pr;          // the phone's edge on her right
                Vector3 elbowR = armR.position + right * 0.3f - up * 0.5f - f * 0.05f;
                HoldOne(armR, foreR, handR, midR, fingersR, thumbChainR, true, sideR, pu, pf, hw, thick, elbowR);
                RestOnLap(armL, foreL, handL, midL, fingersL, thighL, calfL, -right, f, up);

                if (head != null && lookAtPhone > 0f)
                {
                    if (faceLocal == Vector3.zero) faceLocal = Quaternion.Inverse(head.rotation) * f;
                    Vector3 face = head.rotation * faceLocal;
                    Vector3 want = (phone.position - head.position).normalized;
                    Quaternion turn = Quaternion.FromToRotation(face, want);
                    turn = Quaternion.Slerp(Quaternion.identity, turn, 0.75f * lookAtPhone);
                    if (neck != null)
                    {
                        Quaternion half = Quaternion.Slerp(Quaternion.identity, turn, 0.4f);
                        neck.rotation = half * neck.rotation;
                        face = head.rotation * faceLocal;
                        turn = Quaternion.Slerp(Quaternion.identity, Quaternion.FromToRotation(face, want), 0.6f * lookAtPhone);
                    }
                    head.rotation = turn * head.rotation;
                }
            }
        }

        // The grip, from how people hold a phone in one hand to read it (a relaxed power grip on a 7-8 cm wide
        // object): the back of the phone lies on the palm, the knuckle joints sit behind it, and each finger bends
        // at all three joints to curl round the far edge, the little finger lowest and most bent. Degrees per
        // finger, index to little. Human limits: knuckle 0-90, middle joint 0-110, end joint 0-80.
        static readonly float[] GripMcp = { 10f, 12f, 16f, 24f };
        static readonly float[] GripPip = { 68f, 72f, 76f, 80f };
        static readonly float[] GripDip = { 22f, 24f, 26f, 28f };
        static readonly float[] GripSpread = { 7f, 1f, -5f, -12f };     // toward the index (+) or little finger (-)
        const float HalfHeight = 0.078f;                               // half height of the case
        Quaternion[] fingerRest;
        bool restTaken;

        /// <summary>The holding hand: the phone on the palm, fingers curled round the far edge, the thumb relaxed
        /// by the near edge. The hand is placed by a small search so no finger, knuckle or palm point enters the
        /// case and the finger pads rest on it.</summary>
        void HoldOne(Transform arm, Transform fore, Transform hand, Transform mid, Transform[][] fingers, Transform[] thumb,
                     bool isRight, Vector3 side, Vector3 pu, Vector3 pf, float hw, float half, Vector3 elbow)
        {
            Vector3 c = phone.position;
            Vector3 along = (-side * 0.9f + pu * 0.44f).normalized;        // hand runs across the back, a little up
            Vector3 p2i = Vector3.Cross(pf, along);                         // little finger to index: palm toward the phone
            float palm = mid != null ? Mathf.Clamp((mid.position - hand.position).magnitude, 0.06f, 0.12f) : 0.09f;
            float prox = 0.042f;
            if (fingers != null && fingers[1] != null && fingers[1][0] != null && fingers[1][1] != null)
                prox = Mathf.Clamp((fingers[1][1].position - fingers[1][0].position).magnitude, 0.03f, 0.06f);
            // Middle knuckle behind the phone, so its middle joint lands at the far edge; low on the phone.
            Vector3 knuckle0 = c - side * (hw - 0.85f * prox) - pu * 0.03f - pf * (half + 0.011f);
            Vector3 best = Vector3.zero;
            float bestScore = float.MaxValue;
            restTaken = false;                                              // read the clip's finger pose this frame
            if (fingers != null)
                for (int ix = -4; ix <= 6; ix++)
                    for (int iz = -1; iz <= 4; iz++)
                    {
                        Vector3 off = side * (ix * 0.004f) - pf * (iz * 0.003f);
                        PlaceHand(arm, fore, hand, mid, fingers, knuckle0 + off, along, p2i, palm, pf, elbow);
                        float sc = GripScore(hand, fingers, pu, pf, hw, half);
                        if (sc < bestScore) { bestScore = sc; best = off; }
                    }
            PlaceHand(arm, fore, hand, mid, fingers, knuckle0 + best, along, p2i, palm, pf, elbow);
            if (thumb != null)
            {
                // Relaxed: the thumb lies along the near edge, its pad on the edge itself, low on the phone.
                Vector3 tip = c + side * (hw + 0.007f) - pu * 0.03f + pf * (half * 0.5f);
                for (int it = 0; it < 8; it++)
                    for (int j = thumb.Length - 1; j >= 0; j--)
                    {
                        var jt = thumb[j];
                        if (jt == null) continue;
                        Vector3 end = ThumbTip(thumb);
                        Vector3 from = end - jt.position, to = tip - jt.position;
                        if (from.sqrMagnitude < 1e-8f || to.sqrMagnitude < 1e-8f) continue;
                        jt.rotation = Quaternion.Slerp(Quaternion.identity, Quaternion.FromToRotation(from, to), 0.7f) * jt.rotation;
                    }
            }
            if (logHands > 0)
            {
                Debug.Log($"[Opening] grip: offset {best.ToString("F3")}, score {bestScore:F4}, index up {Vector3.Dot(p2i, pu):F2}");
                LogHand(isRight ? "R" : "L", hand, fingers, thumb, pu, pf, half);
            }
        }

        /// <summary>Arm reaches so the middle knuckle sits at `knuckle`, hand along `along` with the palm toward
        /// the phone, then every finger takes the grip angles.</summary>
        void PlaceHand(Transform arm, Transform fore, Transform hand, Transform mid, Transform[][] fingers, Vector3 knuckle,
                       Vector3 along, Vector3 p2i, float palm, Vector3 pf, Vector3 elbow)
        {
            if (fingers != null)
            {
                // Start every try from the clip's finger pose, so nothing builds up from try to try.
                if (fingerRest == null) { fingerRest = new Quaternion[fingers.Length * 3]; }
                for (int i = 0; i < fingers.Length; i++)
                    for (int k = 0; k < 3; k++)
                    {
                        var b = fingers[i] != null && k < fingers[i].Length ? fingers[i][k] : null;
                        if (b == null) continue;
                        if (!restTaken) fingerRest[i * 3 + k] = b.localRotation; else b.localRotation = fingerRest[i * 3 + k];
                    }
                restTaken = true;
            }
            Limb(arm, fore, hand, knuckle - along * palm, elbow);
            Orient(hand, mid, fingers, along, p2i);
            if (fingers == null) return;
            Vector3 spreadAxis = Vector3.Cross(along, p2i);                // turns `along` toward the index
            for (int i = 0; i < fingers.Length && i < 4; i++)
            {
                var ch = fingers[i];
                if (ch == null || ch[0] == null || ch[1] == null) continue;
                Vector3 d0 = Quaternion.AngleAxis(GripSpread[i], spreadAxis) * along;
                Vector3 flex = Vector3.Cross(d0, pf);                       // turns the finger toward the palm side
                if (flex.sqrMagnitude < 1e-8f) continue;
                flex.Normalize();
                // The end bone's own axis, read before anything moves (rigs keep one axis down each bone).
                Vector3 endAxis = ch[2] != null
                    ? Quaternion.Inverse(ch[1].rotation) * (ch[2].position - ch[1].position).normalized : Vector3.zero;
                AimDir(ch[0], ch[1].position, Quaternion.AngleAxis(GripMcp[i], flex) * d0);
                if (ch[2] == null) continue;
                AimDir(ch[1], ch[2].position, Quaternion.AngleAxis(GripMcp[i] + GripPip[i], flex) * d0);
                Vector3 endNow = ch[2].position + ch[2].rotation * endAxis * 0.02f;
                AimDir(ch[2], endNow, Quaternion.AngleAxis(GripMcp[i] + GripPip[i] + GripDip[i], flex) * d0);
            }
        }

        static void AimDir(Transform joint, Vector3 childNow, Vector3 dir)
        {
            Vector3 from = childNow - joint.position;
            if (from.sqrMagnitude < 1e-10f || dir.sqrMagnitude < 1e-10f) return;
            joint.rotation = Quaternion.FromToRotation(from, dir) * joint.rotation;
        }

        /// <summary>Signed distance from p to the phone's case (a box), in metres.</summary>
        float CaseDistance(Vector3 p, Vector3 pu, Vector3 pf, float hw, float half)
        {
            Vector3 d = p - phone.position;
            Vector3 q = new Vector3(Mathf.Abs(Vector3.Dot(d, phone.right)) - hw, Mathf.Abs(Vector3.Dot(d, pu)) - HalfHeight,
                                    Mathf.Abs(Vector3.Dot(d, pf)) - half);
            Vector3 o = Vector3.Max(q, Vector3.zero);
            return o.magnitude + Mathf.Min(Mathf.Max(q.x, Mathf.Max(q.y, q.z)), 0f);
        }

        float OverGlass(Vector3 p, Vector3 pu, Vector3 pf, float hw, float half)
        {
            Vector3 d = p - phone.position;
            float x = Mathf.Abs(Vector3.Dot(d, phone.right)), y = Mathf.Abs(Vector3.Dot(d, pu)), z = Vector3.Dot(d, pf);
            if (z < half - 0.002f || x > hw - 0.003f || y > HalfHeight) return 0f;
            return 0.01f + (hw - 0.003f - x);
        }

        /// <summary>Lower is better: any finger, knuckle or palm point inside the case costs a lot; finger pads
        /// and the palm off the case cost a little (they should rest on it).</summary>
        float GripScore(Transform hand, Transform[][] fingers, Vector3 pu, Vector3 pf, float hw, float half)
        {
            float pen = 0f, gap = 0f;
            foreach (var ch in fingers)
            {
                if (ch == null || ch[0] == null || ch[1] == null) continue;
                Vector3 j0 = ch[0].position, j1 = ch[1].position, j2 = ch[2] != null ? ch[2].position : j1;
                Vector3 tip = j2 + (j2 - j1).normalized * (j2 - j1).magnitude * 0.8f;
                for (int k = 0; k <= 3; k++)
                {
                    float t = k / 3f;
                    pen += Mathf.Max(0f, 0.0085f - CaseDistance(Vector3.Lerp(j0, j1, t), pu, pf, hw, half));
                    pen += Mathf.Max(0f, 0.0078f - CaseDistance(Vector3.Lerp(j1, j2, t), pu, pf, hw, half));
                    pen += Mathf.Max(0f, 0.0070f - CaseDistance(Vector3.Lerp(j2, tip, t), pu, pf, hw, half));
                    pen += Mathf.Max(0f, 0.0120f - CaseDistance(Vector3.Lerp(hand.position, j0, t), pu, pf, hw, half));
                }
                gap += Mathf.Abs(CaseDistance(tip, pu, pf, hw, half) - 0.007f);
                // Nothing over the picture: any finger point in front of the glass, inside its edges, costs a lot.
                for (int k = 0; k <= 3; k++) pen += OverGlass(Vector3.Lerp(j1, j2, k / 3f), pu, pf, hw, half) + OverGlass(Vector3.Lerp(j2, tip, k / 3f), pu, pf, hw, half);
                gap += Mathf.Abs(CaseDistance(j0, pu, pf, hw, half) - 0.012f) * 0.5f;
            }
            return pen * 40f + gap * 2f;
        }

        /// <summary>A point over the phone's footprint is moved back to `pad` behind its back face.</summary>
        Vector3 KeepBehind(Vector3 p, Vector3 side, Vector3 pu, Vector3 pf, float hw, float half, float pad)
        {
            const float hh = 0.078f;                                       // half height of the case
            Vector3 d = p - phone.position;
            float x = Vector3.Dot(d, side), y = Vector3.Dot(d, pu), z = Vector3.Dot(d, pf);
            if (Mathf.Abs(x) > hw + pad * 0.5f || Mathf.Abs(y) > hh + pad * 0.5f) return p;
            float zMax = -(half + pad);
            return z > zMax ? p + pf * (zMax - z) : p;
        }

        /// <summary>CI check: how many skin vertices of the hands sit inside the phone or in front of its glass,
        /// over the screen (a finger showing through the phone). Logged by the opening shots.</summary>
        public string SkinThroughPhone(float hw, float hh, float half)
        {
            if (phone == null) return "no phone";
            int inside = 0, front = 0;
            Vector3 lo = Vector3.one * 9f, hi = -Vector3.one * 9f;
            foreach (var smr in GetComponentsInChildren<SkinnedMeshRenderer>())
            {
                if (smr == null || smr.sharedMesh == null || !smr.name.StartsWith("Body")) continue;
                var mesh = new Mesh();
                smr.BakeMesh(mesh, true);
                var v = mesh.vertices;
                var m = smr.transform.localToWorldMatrix;
                // BakeMesh with useScale already holds the scale: place it with position and rotation only.
                m = Matrix4x4.TRS(smr.transform.position, smr.transform.rotation, Vector3.one);
                foreach (var lv in v)
                {
                    Vector3 l = phone.InverseTransformPoint(m.MultiplyPoint3x4(lv));
                    if (Mathf.Abs(l.x) > hw - 0.004f || Mathf.Abs(l.y) > hh - 0.004f) continue;
                    bool inP = l.z > -half && l.z < half + 0.0007f, inF = !inP && l.z >= half + 0.0007f && l.z < half + 0.03f;
                    if (inP) inside++; else if (inF) front++;
                    if (inP || inF) { lo = Vector3.Min(lo, l); hi = Vector3.Max(hi, l); }
                }
                Object.DestroyImmediate(mesh);
            }
            Vector3 sc = phone.lossyScale;
            return $"{inside} skin vertices inside the phone, {front} in front of the screen" +
                   (inside + front > 0 ? $", phone-space box {lo.ToString("F3")} to {hi.ToString("F3")}" : "") +
                   $", phone scale {sc.ToString("F3")}";
        }

        /// <summary>The point `d` along the path a -> b -> c (past c, straight on).</summary>
        static Vector3 Along(Vector3 a, Vector3 b, Vector3 c, float d)
        {
            float ab = (b - a).magnitude;
            if (d <= ab || ab < 1e-5f && d <= 0f) return ab < 1e-5f ? a : a + (b - a) * (d / ab);
            d -= ab;
            Vector3 bc = c - b;
            float n = bc.magnitude;
            return n < 1e-5f ? b : b + bc / n * d;
        }

        /// <summary>The free hand resting palm down on the top of her thigh, fingers relaxed.</summary>
        void RestOnLap(Transform arm, Transform fore, Transform hand, Transform mid, Transform[][] fingers,
                       Transform thigh, Transform calf, Vector3 outward, Vector3 f, Vector3 up)
        {
            if (thigh == null || calf == null) return;
            Vector3 lap = Vector3.Lerp(thigh.position, calf.position, 0.5f) + up * 0.085f - outward * 0.02f;
            Vector3 elbow = arm.position + outward * 0.22f - up * 0.45f - f * 0.08f;
            Vector3 along = Vector3.ProjectOnPlane(f * 0.9f - outward * 0.35f, up).normalized;
            float palm = mid != null ? Mathf.Clamp((mid.position - hand.position).magnitude, 0.06f, 0.12f) : 0.09f;
            Limb(arm, fore, hand, lap - along * palm * 0.5f, elbow);
            Orient(hand, mid, fingers, along, -outward);      // palm down: the index toward her middle
            if (fingers == null) return;
            foreach (var ch in fingers)
            {
                if (ch == null) continue;
                Bend(ch[0], ch[1], -up, 14f);
                Bend(ch[1], ch[2], -up, 20f);
                if (ch[2] != null) Bend(ch[2], null, -up, 12f);
            }
        }

        /// <summary>Bends a finger joint toward the palm side (palm = the way the palm faces) by deg.</summary>
        static void Bend(Transform joint, Transform child, Vector3 palm, float deg)
        {
            if (joint == null) return;
            Vector3 d = child != null ? child.position - joint.position
                      : joint.childCount > 0 ? joint.GetChild(0).position - joint.position : joint.rotation * Vector3.forward;
            Vector3 axis = Vector3.Cross(d, palm);
            if (axis.sqrMagnitude < 1e-8f) return;
            joint.rotation = Quaternion.AngleAxis(deg, axis.normalized) * joint.rotation;
        }

        /// <summary>One hand on its side of the phone: wrist placed so the palm sits behind the phone's edge,
        /// fingers laid on the back toward the middle, thumb round the edge onto the screen's bottom corner.
        /// Nothing here relies on which way a bone's local axes point: the hand is twisted by its knuckle line
        /// (index up, little finger down) and every finger joint is aimed at a point on the back of the phone.</summary>
        void HoldSide(Transform arm, Transform fore, Transform hand, Transform mid, Transform[][] fingers, Transform[] thumb,
                      bool isRight, Vector3 side, Vector3 pu, Vector3 pf, float hw, float half, float down, Vector3 elbow)
        {
            Vector3 along = (-side * 0.8f + pu * 0.6f).normalized;        // knuckles point across the back, a bit up
            float palm = mid != null ? Mathf.Clamp((mid.position - hand.position).magnitude, 0.06f, 0.12f) : 0.09f;
            const float pad = 0.011f;                                      // finger half-thickness: pads on the case
            // The knuckles just inside the edge, behind the phone; the wrist below and outside it.
            Vector3 knuckles = phone.position + side * (hw - 0.016f) + pu * down - pf * (half + pad + 0.004f);
            Vector3 wrist = knuckles - along * palm - pf * 0.012f;
            Limb(arm, fore, hand, wrist, elbow);
            Orient(hand, mid, fingers, along, pu);
            if (fingers != null)
            {
                // Each finger on the back of the phone, side by side up the case (index highest), pointing at the
                // middle with a slight curl. Joints are aimed at points on that plane, so they cannot fan or poke
                // round onto the glass.
                Vector3 backAt = phone.position - pf * (half + pad);
                for (int i = 0; i < fingers.Length; i++)
                {
                    var ch = fingers[i];
                    if (ch == null || ch[0] == null || ch[1] == null) continue;
                    Vector3 k = ch[0].position;
                    Vector3 kOn = k + pf * Vector3.Dot(backAt - k, pf);       // knuckle dropped onto the back plane
                    Vector3 dir = Vector3.ProjectOnPlane(-side * 0.92f + pu * (0.38f - 0.12f * i), pf).normalized;
                    float l0 = (ch[1].position - ch[0].position).magnitude;
                    float l1 = ch[2] != null ? (ch[2].position - ch[1].position).magnitude : l0 * 0.6f;
                    // Proximal joint: from the knuckle down onto the case; then along the case; tip pressed in 3 mm.
                    Vector3 p1 = kOn + dir * Mathf.Sqrt(Mathf.Max(1e-6f, l0 * l0 - (k - kOn).sqrMagnitude));
                    Vector3 p2 = p1 + dir * l1;
                    Vector3 p3 = p2 + (dir + pf * 0.15f).normalized * l1 * 0.8f;
                    Aim(ch[0], ch[1].position, p1);
                    if (ch[2] != null) { Aim(ch[1], ch[2].position, p2); Aim(ch[2], ch[2].position + (ch[2].position - ch[1].position), p3); }
                    else Aim(ch[1], ch[1].position + (ch[1].position - ch[0].position), p2);
                }
            }
            if (thumb != null)
            {
                // The thumb tip on the glass near the bottom corner, a few millimetres in from the edge.
                Vector3 tip = phone.position + side * (hw - 0.016f) + pu * (down + 0.012f) + pf * (half + 0.007f);
                for (int it = 0; it < 4; it++)
                    for (int j = thumb.Length - 1; j >= 0; j--)
                    {
                        var jt = thumb[j];
                        if (jt == null) continue;
                        Vector3 end = ThumbTip(thumb);
                        Vector3 from = end - jt.position, to = tip - jt.position;
                        if (from.sqrMagnitude < 1e-8f || to.sqrMagnitude < 1e-8f) continue;
                        jt.rotation = Quaternion.Slerp(Quaternion.identity, Quaternion.FromToRotation(from, to), 0.7f) * jt.rotation;
                    }
            }
            if (logHands > 0) LogHand(isRight ? "R" : "L", hand, fingers, thumb, pu, pf, half);
        }

        /// <summary>Turns `joint` so its child (at `childNow`) lies toward `target`.</summary>
        static void Aim(Transform joint, Vector3 childNow, Vector3 target)
        {
            if (joint == null) return;
            Vector3 from = childNow - joint.position, to = target - joint.position;
            if (from.sqrMagnitude < 1e-10f || to.sqrMagnitude < 1e-10f) return;
            joint.rotation = Quaternion.FromToRotation(from, to) * joint.rotation;
        }

        /// <summary>Editor check: where the finger tips and the thumb tip sit relative to the glass
        /// (negative = behind the phone, the screen is at +half).</summary>
        public int logHands;
        void LogHand(string tag, Transform hand, Transform[][] fingers, Transform[] thumb, Vector3 pu, Vector3 pf, float half)
        {
            var sb = new System.Text.StringBuilder("[Opening] hand " + tag + ":");
            if (fingers != null)
                foreach (var ch in fingers)
                {
                    var t = ch[2] != null ? ch[2] : ch[1];
                    Vector3 d = t.position - phone.position;
                    sb.AppendFormat(" tip x={0:F3} y={1:F3} z={2:F3}", Vector3.Dot(d, phone.right), Vector3.Dot(d, pu), Vector3.Dot(d, pf));
                }
            if (thumb != null)
            {
                Vector3 d = ThumbTip(thumb) - phone.position;
                sb.AppendFormat(" thumb x={0:F3} y={1:F3} z={2:F3}", Vector3.Dot(d, phone.right), Vector3.Dot(d, pu), Vector3.Dot(d, pf));
            }
            if (fingers != null)
            {
                Vector3 across = fingers[0][0].position - fingers[3][0].position;
                Vector3 d = fingers[1][0].position - hand.position;
                sb.AppendFormat(" knuckleUp={0:F2} wristToKnuckle.z={1:F3}", Vector3.Dot(across.normalized, pu), Vector3.Dot(d, pf));
            }
            Debug.Log(sb.ToString());
            logHands--;
        }

        static Vector3 ThumbTip(Transform[] t)
        {
            var last = t[2] != null ? t[2] : t[1];
            var prev = t[2] != null ? t[1] : t[0];
            return last.position + (last.position - prev.position) * 0.85f;
        }

        /// <summary>Points the hand (wrist to middle knuckle) along `along`, then twists it about that line so the
        /// knuckle line runs little finger to index toward `up`.</summary>
        static void Orient(Transform hand, Transform mid, Transform[][] fingers, Vector3 along, Vector3 up)
        {
            if (mid == null) return;
            Vector3 now = mid.position - hand.position;
            if (now.sqrMagnitude < 1e-8f) return;
            hand.rotation = Quaternion.FromToRotation(now.normalized, along) * hand.rotation;
            if (fingers == null || fingers[0] == null || fingers[3] == null) return;
            Vector3 n = Vector3.ProjectOnPlane(fingers[0][0].position - fingers[3][0].position, along);
            Vector3 w = Vector3.ProjectOnPlane(up, along);
            if (n.sqrMagnitude < 1e-8f || w.sqrMagnitude < 1e-8f) return;
            hand.rotation = Quaternion.AngleAxis(Vector3.SignedAngle(n, w, along), along) * hand.rotation;
        }

        void Leg(Transform a, Transform b, Transform c, Vector3 target, Vector3 pole)
        {
            Quaternion footRot = c.rotation;
            TwoBone(a, b, c, target, pole);
            c.rotation = footRot;   // keep the foot flat as the clip had it
        }

        void Limb(Transform a, Transform b, Transform c, Vector3 target, Vector3 pole) => TwoBone(a, b, c, target, pole);

        /// <summary>Two-bone IK: a (upper) -> b (lower) -> c (end) reaching target, bending toward pole.</summary>
        public static void TwoBone(Transform a, Transform b, Transform c, Vector3 target, Vector3 pole)
        {
            Vector3 ap = a.position;
            float lab = (b.position - ap).magnitude, lbc = (c.position - b.position).magnitude;
            if (lab < 1e-4f || lbc < 1e-4f) return;
            Vector3 toT = target - ap;
            float d = Mathf.Clamp(toT.magnitude, Mathf.Abs(lab - lbc) + 1e-3f, lab + lbc - 1e-3f);
            Vector3 dir = toT.sqrMagnitude > 1e-8f ? toT.normalized : (c.position - ap).normalized;
            Vector3 bend = Vector3.ProjectOnPlane(pole - ap, dir);
            if (bend.sqrMagnitude < 1e-8f) bend = Vector3.ProjectOnPlane(b.position - ap, dir);
            bend.Normalize();
            float cosA = Mathf.Clamp((lab * lab + d * d - lbc * lbc) / (2f * lab * d), -1f, 1f);
            float sinA = Mathf.Sqrt(1f - cosA * cosA);
            Vector3 bWant = ap + dir * (lab * cosA) + bend * (lab * sinA);
            a.rotation = Quaternion.FromToRotation(b.position - ap, bWant - ap) * a.rotation;
            Vector3 endWant = ap + dir * d;
            b.rotation = Quaternion.FromToRotation(c.position - b.position, endWant - b.position) * b.rotation;
        }
    }
}
