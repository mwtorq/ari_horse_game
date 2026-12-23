using System.Collections.Generic;
using UnityEngine;

namespace Backlog
{
    /// <summary>The mer-horse's mane drifts in the sea current (Dec 23, 2026): each mane bone turns a few degrees on a
    /// slow wave, a little later down the chain, so the hair ripples like weed in water. Works whether or not the
    /// animation moves the mane bones (an unanimated bone keeps its own rest pose, not last frame's drift).</summary>
    public class MerManeDrift : MonoBehaviour
    {
        readonly List<Transform> bones = new List<Transform>();
        readonly List<int> depth = new List<int>();
        Quaternion[] baseRot, written;
        float phase;

        void Start()
        {
            foreach (var t in GetComponentsInChildren<Transform>(true))
            {
                if (!t.name.StartsWith("BN_Hair_")) continue;
                int d = 0;
                for (var p = t.parent; p != null && p.name.StartsWith("BN_Hair_"); p = p.parent) d++;
                bones.Add(t);
                depth.Add(d);
            }
            baseRot = new Quaternion[bones.Count];
            written = new Quaternion[bones.Count];
            for (int i = 0; i < bones.Count; i++) { baseRot[i] = bones[i].localRotation; written[i] = baseRot[i]; }
            phase = Random.value * 6.28f;
        }

        void LateUpdate()
        {
            phase += Time.deltaTime * 1.6f;
            for (int i = 0; i < bones.Count; i++)
            {
                var b = bones[i];
                if (b == null) continue;
                Quaternion q = b.localRotation, w = written[i];
                if (q.x != w.x || q.y != w.y || q.z != w.z || q.w != w.w) baseRot[i] = q;   // the animation set it this frame
                float a = phase - depth[i] * 0.9f - i * 0.35f;
                float amp = 4f + 2.5f * depth[i];
                b.localRotation = baseRot[i] * Quaternion.Euler(amp * Mathf.Sin(a), 0f, 0.6f * amp * Mathf.Sin(a * 0.7f + 1.3f));
                written[i] = b.localRotation;
            }
        }
    }
}
