using System.Collections.Generic;
using Breeds;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// A foal's build on top of its breed's (Breeding, B310): a newborn is not a small adult. Its legs are long
    /// for its body, its head is big and its neck short. Applied after HorseBreed each frame, fading out as the
    /// foal grows (young = 1 at birth, 0 when grown). The body is lifted by what the legs gained, the same way
    /// Editor/BreedSetup lifts a long-legged breed, so the hooves stay on the ground.
    /// </summary>
    [DefaultExecutionOrder(-90)]    // after HorseBreed (-100), before RanchRider and the hoof sounds read the bones
    public class FoalBuild : MonoBehaviour
    {
        public const float NewbornLegs = 1.24f, NewbornHead = 1.12f, NewbornNeck = 0.86f;
        /// <summary>A newborn's tail is a short brush, not a grown horse's long tail (85% realism pass, Dec 30, 2026).</summary>
        public const float NewbornTail = 0.45f;

        float young = 1f;
        readonly List<Transform> bones = new List<Transform>();
        readonly List<Vector3> rest = new List<Vector3>();
        readonly List<float> breedScale = new List<float>();
        readonly List<int> part = new List<int>();          // 0 leg, 1 head, 2 neck, 3 tail hair
        Transform model, tilt;
        Vector3 modelRest;
        float legHeight;                                    // mean height of the upper leg bones above the hooves, tilt space
        bool ready;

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
            model = animator.transform;
            tilt = hb.axis != null ? hb.axis : transform;
            modelRest = model.localPosition;
            var all = GetComponentsInChildren<Transform>(true);
            string fore = rig.Bone("fore"), hind = rig.Bone("hind"), head = rig.Bone("head"), neck = rig.Bone("neck_base"), tailHair = rig.Bone("tail_hair");
            float ground = float.MaxValue;
            foreach (var t in all) ground = Mathf.Min(ground, tilt.InverseTransformPoint(t.position).y);
            float sum = 0f; int n = 0;
            foreach (var t in all)
            {
                int kind = t.name.Contains(fore) || t.name.Contains(hind) ? 0 : t.name.Contains(head) ? 1 : t.name.Contains(neck) ? 2 : t.name == tailHair ? 3 : -1;
                if (kind < 0) continue;
                int i = System.Array.IndexOf(hb.bones, t);
                float bs = i >= 0 && i < hb.scale.Length && hb.scale[i] > 0f ? hb.scale[i] : 1f;
                bones.Add(t);
                // A copy of a live herd horse already carries the breed's bone scale (HorseBreed sets it every
                // frame), so the rest scale is what is there now without it.
                rest.Add(t.localScale / bs);
                breedScale.Add(bs);
                part.Add(kind);
                if (kind == 0) { sum += tilt.InverseTransformPoint(t.position).y - ground; n++; }
            }
            legHeight = n > 0 ? sum / n : 0f;
            ready = bones.Count > 0;
            if (ready) Lift();
        }

        void Lift()
        {
            float legs = Mathf.Lerp(1f, NewbornLegs, young);
            Vector3 up = tilt.TransformVector(Vector3.up * (legs - 1f) * legHeight);
            model.localPosition = modelRest + (model.parent != null ? model.parent.InverseTransformVector(up) : up);
        }

        void LateUpdate() { Apply(); }

        /// <summary>Writes the foal's bone scales (each frame after HorseBreed; called by hand for editor stills).</summary>
        public void Apply()
        {
            if (!ready) return;
            float legs = Mathf.Lerp(1f, NewbornLegs, young), head = Mathf.Lerp(1f, NewbornHead, young), neck = Mathf.Lerp(1f, NewbornNeck, young), tail = Mathf.Lerp(1f, NewbornTail, young);
            for (int i = 0; i < bones.Count; i++)
            {
                var b = bones[i];
                if (b == null) continue;
                float k = part[i] == 0 ? legs : part[i] == 1 ? head : part[i] == 2 ? neck : tail;
                b.localScale = rest[i] * breedScale[i] * k;
            }
        }
    }
}
