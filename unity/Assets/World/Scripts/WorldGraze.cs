using UnityEngine;

namespace World
{
    /// <summary>
    /// A grazing animal of the world (the bison of Bison Ranch, B1117): plays its model's grazing clip back and forth,
    /// each animal from its own point in the clip and at its own pace, so the herd never nods in step.
    /// The clip stops while the animal is off screen.
    /// </summary>
    public class WorldGraze : MonoBehaviour
    {
        void Start()
        {
            var anim = GetComponentInChildren<Animation>(true);
            if (anim == null || anim.clip == null) return;
            anim.cullingType = AnimationCullingType.BasedOnRenderers;
            var state = anim[anim.clip.name];
            state.wrapMode = WrapMode.PingPong;
            // A steady seed per animal (from where it stands), so a still or a reload shows the same herd.
            var p = transform.position;
            var rng = new System.Random(Mathf.RoundToInt(p.x * 7f + p.z * 13f));
            state.speed = 0.42f + 0.2f * (float)rng.NextDouble();
            state.time = state.length * (float)rng.NextDouble() * 2f;
            anim.Play(anim.clip.name);
        }
    }
}
