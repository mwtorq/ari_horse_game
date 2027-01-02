using System.Collections.Generic;
using Breeds;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// A foal's build on top of its breed's (Breeding, B310): a newborn is not a small adult. It has a foal's body
    /// (the BreedFoal shape) and a foal's bones. Its legs are long
    /// for its body, its head is big and its neck short. Applied after HorseBreed each frame, fading out as the
    /// foal grows (young = 1 at birth, 0 when grown). The body is lifted by what the legs gained, and each end grows by
    /// just that much, so all four hooves stay on the ground.
    /// </summary>
    [DefaultExecutionOrder(-90)]    // after HorseBreed (-100), before RanchRider and the hoof sounds read the bones
    public class FoalBuild : MonoBehaviour
    {
        public const float NewbornLegs = 1.34f, NewbornHead = 1.22f, NewbornNeck = 0.82f;
        /// <summary>A newborn's tail is a short brush, not a grown horse's long tail (85% realism pass, Dec 30, 2026).</summary>
        public const float NewbornTail = 0.36f;
        /// <summary>A newborn is narrow through the chest and barrel: its width for its length and height (build 3710's
        /// stills still read as a small grown horse from the side and the front).</summary>
        public const float NewbornWidth = 0.86f;
        /// <summary>A newborn's head is short in the muzzle and deep through the jaw and forehead: its length and its
        /// depth, on top of NewbornHead (second foal pass after build 3710).</summary>
        public const float NewbornFace = 0.90f, NewbornJaw = 1.04f;
        /// <summary>A foal's coat is soft and fuzzy, without a grown horse's sheen: what is left of the coat's gloss.</summary>
        public const float NewbornGloss = 0.3f;
        int faceAxis = -1;
        Transform headBone;
        Renderer[] coats;
        float[] gloss;
        MaterialPropertyBlock block;
        static readonly int Smoothness = Shader.PropertyToID("_Smoothness");
        Vector3 modelScaleRest = Vector3.one;
        int widthAxis = -1;
        /// <summary>A newborn is short in the back: all legs, with the body between them short-coupled (third foal
        /// pass, Dec 31, 2026, from a Blender preview of the rig). Its length for its height.</summary>
        public const float NewbornLength = 0.86f;
        int lengthAxis = -1;
        /// <summary>A foal younger than this much (1 at birth, 0 grown) has a foal's tufts for a mane; after that its
        /// breed's own mane comes in.</summary>
        public const float FuzzyUntil = 0.35f;
        HorseBreed look;
        /// <summary>A newborn's own body, as a blend shape of every horse (Breeds/Editor/FoalShape.cs, B1984): shallow
        /// chest, thin neck, slim legs, domed forehead. Bones alone made a grown horse in miniature.</summary>
        const string Shape = "BreedFoal";
        /// <summary>How much of its breed's own bulk (wide barrel, heavy neck and legs) a newborn shows already.</summary>
        public const float NewbornBreed = 0.3f;
        static readonly string[] BreedShapes = { "BreedWide", "BreedDeep", "BreedNeck", "BreedLegs" };
        SkinnedMeshRenderer[] skins;
        float[][] bulk;

        float young = 1f;
        readonly List<Transform> bones = new List<Transform>();
        readonly List<Vector3> rest = new List<Vector3>();
        readonly List<float> breedScale = new List<float>();
        readonly List<int> part = new List<int>();          // 0 foreleg, 1 head, 2 neck, 3 tail hair, 4 hind leg, 5 fore hoof, 6 hind hoof
        Transform model, tilt;
        Vector3 modelRest;
        float legHeight;                                    // mean height of the upper leg bones above the hooves, tilt space
        // The foreleg is scaled from the elbow and the hind leg from the stifle, which is almost twice as high: scaled
        // alike, the hind hooves went into the ground and the fore hooves hung 6 cm over it (build 3769's log).
        float foreHeight, hindHeight, foreHoof, hindHoof;   // each end's upper leg bones and hoof bones above the ground

        /// <summary>How much longer a leg gets so that it gains just what the body is lifted by; the hoof itself keeps
        /// the foal's own growth, so it ends up this tall over its sole.</summary>
        static float Grow(float height, float hoof, float lift, float legs) =>
            height - hoof > 1e-3f ? Mathf.Clamp((height + lift - hoof * legs) / (height - hoof), 0.85f * legs, 1.2f * legs) : legs;    // within reason, should a leg be folded when it is measured
        bool ready;

        /// <summary>How much higher a newborn lies than its narrow chest alone would let it, as a share of the grown
        /// elbow's height (0 when grown). Below zero: its shallow chest comes nearer to the floor than a grown horse's.</summary>
        public float LegRoom => -0.037f * young;

        /// <summary>How long the legs are now for the breed (1 when grown).</summary>
        public float Legs => Mathf.Lerp(1f, NewbornLegs, young);

        public void SetAge(float youngness)
        {
            young = Mathf.Clamp01(youngness);
            if (ready) Lift();
        }

        void Awake() { Init(); }

        /// <summary>Finds the bones and measures the legs (Awake; called by hand for editor stills).</summary>
        public void Init()
        {
            if (ready) return;
            var hb = GetComponent<HorseBreed>();
            var animator = GetComponentInChildren<Animator>(true);
            var cat = hb != null ? BreedCatalog.Find(hb.breed) : null;
            var rig = cat != null ? BreedCatalog.RigFor(cat.model) : null;
            if (hb == null || animator == null || rig == null) return;
            look = hb;
            model = animator.transform;
            tilt = hb.axis != null ? hb.axis : transform;
            modelRest = model.localPosition;
            modelScaleRest = model.localScale;
            // Which of the model's own axes runs across the horse.
            float bestDot = 0f;
            for (int a = 0; a < 3; a++)
            {
                Vector3 dir = model.TransformDirection(a == 0 ? Vector3.right : a == 1 ? Vector3.up : Vector3.forward);
                float d = Mathf.Abs(Vector3.Dot(dir.normalized, tilt.right));
                if (d > bestDot) { bestDot = d; widthAxis = a; }
            }
            if (bestDot < 0.9f) widthAxis = -1;
            bestDot = 0f;
            for (int a = 0; a < 3; a++)
            {
                Vector3 dir = model.TransformDirection(a == 0 ? Vector3.right : a == 1 ? Vector3.up : Vector3.forward);
                float d = Mathf.Abs(Vector3.Dot(dir.normalized, tilt.forward));
                if (d > bestDot) { bestDot = d; lengthAxis = a; }
            }
            if (bestDot < 0.9f || lengthAxis == widthAxis) lengthAxis = -1;
            var all = GetComponentsInChildren<Transform>(true);
            string fore = rig.Bone("fore"), hind = rig.Bone("hind"), head = rig.Bone("head"), neck = rig.Bone("neck_base"), tailHair = rig.Bone("tail_hair");
            float ground = float.MaxValue;
            // The ground is where the soles are. The rig's lowest bones end up to 10 cm under them: measured from those, a
            // newborn was lifted 2 cm too high.
            foreach (var t in all)
                if (Ranch.RanchHoofIK.IsHoof(t, out _, out float sole)) ground = Mathf.Min(ground, tilt.InverseTransformPoint(t.position).y - sole);
            if (ground == float.MaxValue) foreach (var t in all) ground = Mathf.Min(ground, tilt.InverseTransformPoint(t.position).y);
            float sum = 0f, foreSum = 0f, hindSum = 0f, foreToe = 0f, hindToe = 0f; int n = 0, nFore = 0, nHind = 0, nForeToe = 0, nHindToe = 0;
            foreach (var t in all)
            {
                bool toe = Ranch.RanchHoofIK.IsHoof(t, out bool front, out _);
                int kind = toe ? front ? 5 : 6 : t.name.Contains(fore) ? 0 : t.name.Contains(hind) ? 4 : t.name.Contains(head) ? 1 : t.name.Contains(neck) ? 2 : t.name == tailHair ? 3 : -1;
                if (kind < 0) continue;
                int i = System.Array.IndexOf(hb.bones, t);
                float bs = i >= 0 && i < hb.scale.Length && hb.scale[i] > 0f ? hb.scale[i] : 1f;
                bones.Add(t);
                // A copy of a live herd horse already carries the breed's bone scale (HorseBreed sets it every
                // frame), so the rest scale is what is there now without it.
                rest.Add(t.localScale / bs);
                breedScale.Add(bs);
                part.Add(kind);
                float up = tilt.InverseTransformPoint(t.position).y - ground;
                if (kind == 0) { foreSum += up; nFore++; }
                else if (kind == 4) { hindSum += up; nHind++; }
                else if (kind == 5) { foreToe += up; nForeToe++; }
                else if (kind == 6) { hindToe += up; nHindToe++; }
                if (kind == 0 || kind == 4) { sum += up; n++; }
            }
            legHeight = n > 0 ? sum / n : 0f;
            foreHeight = nFore > 0 ? foreSum / nFore : 0f;
            hindHeight = nHind > 0 ? hindSum / nHind : 0f;
            foreHoof = nForeToe > 0 ? foreToe / nForeToe : 0f;
            hindHoof = nHindToe > 0 ? hindToe / nHindToe : 0f;
            // The head bone's own axis that runs down the face: toward the farthest bone below it (the muzzle).
            for (int i = 0; i < bones.Count; i++)
            {
                if (part[i] != 1 || bones[i].name != head && headBone != null) continue;
                headBone = bones[i];
            }
            if (headBone != null)
            {
                Vector3 far = Vector3.zero;
                foreach (var c in headBone.GetComponentsInChildren<Transform>(true))
                {
                    Vector3 l = headBone.InverseTransformPoint(c.position);
                    if (l.sqrMagnitude > far.sqrMagnitude) far = l;
                }
                Vector3 af = new Vector3(Mathf.Abs(far.x), Mathf.Abs(far.y), Mathf.Abs(far.z));
                float big = Mathf.Max(af.x, Mathf.Max(af.y, af.z));
                if (big > 1e-4f && big > 0.75f * far.magnitude) faceAxis = af.x == big ? 0 : af.y == big ? 1 : 2;
            }
            // The coat's gloss, to take down while the foal is young.
            var found = new List<Renderer>();
            var g = new List<float>();
            foreach (var r in model.GetComponentsInChildren<Renderer>(true))
            {
                var m = r.sharedMaterial;
                if (m == null || !m.HasProperty(Smoothness)) continue;
                found.Add(r);
                g.Add(m.GetFloat(Smoothness));
            }
            coats = found.ToArray();
            gloss = g.ToArray();
            skins = System.Array.FindAll(model.GetComponentsInChildren<SkinnedMeshRenderer>(true),
                s => s.sharedMesh != null && (s.sharedMesh.GetBlendShapeIndex(Shape) >= 0 || s.name == "Feathers"));
            bulk = System.Array.ConvertAll(skins, s => System.Array.ConvertAll(BreedShapes, n =>
            {
                int i = s.sharedMesh.GetBlendShapeIndex(n);
                return i >= 0 ? s.GetBlendShapeWeight(i) : 0f;
            }));
            ready = bones.Count > 0;
            if (ready) Lift();
        }

        void Lift()
        {
            float legs = Mathf.Lerp(1f, NewbornLegs, young);
            Vector3 up = tilt.TransformVector(Vector3.up * (legs - 1f) * legHeight);
            if (look != null) look.WearFoalHair(young > FuzzyUntil);
            model.localPosition = modelRest + (model.parent != null ? model.parent.InverseTransformVector(up) : up);
            if (coats != null)
            {
                if (block == null) block = new MaterialPropertyBlock();
                for (int i = 0; i < coats.Length; i++)
                {
                    if (coats[i] == null) continue;
                    coats[i].GetPropertyBlock(block);
                    block.SetFloat(Smoothness, gloss[i] * Mathf.Lerp(1f, NewbornGloss, young));
                    coats[i].SetPropertyBlock(block);
                }
            }
            if (skins != null)
                for (int i = 0; i < skins.Length; i++)
                {
                    var s = skins[i];
                    if (s == null || s.sharedMesh == null) continue;
                    if (s.name == "Feathers") s.forceRenderingOff = young > FuzzyUntil;         // a heavy breed's foal has clean legs
                    int shape = s.sharedMesh.GetBlendShapeIndex(Shape);
                    if (shape < 0) continue;
                    s.SetBlendShapeWeight(shape, 100f * young);
                    for (int b = 0; b < BreedShapes.Length; b++)
                    {
                        int at = s.sharedMesh.GetBlendShapeIndex(BreedShapes[b]);
                        if (at >= 0) s.SetBlendShapeWeight(at, bulk[i][b] * Mathf.Lerp(1f, NewbornBreed, young));
                    }
                }
            if (widthAxis >= 0 || lengthAxis >= 0)
            {
                Vector3 sc = modelScaleRest;
                if (widthAxis >= 0) sc[widthAxis] *= Mathf.Lerp(1f, NewbornWidth, young);
                if (lengthAxis >= 0) sc[lengthAxis] *= Mathf.Lerp(1f, NewbornLength, young);
                model.localScale = sc;
            }
        }

        void LateUpdate() { Apply(); }

        /// <summary>Writes the foal's bone scales (each frame after HorseBreed; called by hand for editor stills).</summary>
        public void Apply()
        {
            if (!ready) return;
            float legs = Mathf.Lerp(1f, NewbornLegs, young), head = Mathf.Lerp(1f, NewbornHead, young), neck = Mathf.Lerp(1f, NewbornNeck, young), tail = Mathf.Lerp(1f, NewbornTail, young);
            float lift = (legs - 1f) * legHeight, foreK = Grow(foreHeight, foreHoof, lift, legs), hindK = Grow(hindHeight, hindHoof, lift, legs);
            for (int i = 0; i < bones.Count; i++)
            {
                var b = bones[i];
                if (b == null) continue;
                float k = part[i] == 0 ? foreK : part[i] == 4 ? hindK : part[i] == 5 ? legs / foreK : part[i] == 6 ? legs / hindK
                    : part[i] == 1 ? head : part[i] == 2 ? neck : tail;
                Vector3 sc = rest[i] * breedScale[i] * k;
                if (b == headBone && faceAxis >= 0)
                {
                    float face = Mathf.Lerp(1f, NewbornFace, young), jaw = Mathf.Lerp(1f, NewbornJaw, young);
                    for (int a = 0; a < 3; a++) sc[a] *= a == faceAxis ? face : jaw;
                }
                b.localScale = sc;
            }
        }
    }
}
