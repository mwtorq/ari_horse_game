using UnityEngine;

namespace Ranch
{
    // Astride a carousel horse (B1816).
    public sealed partial class WalkFigure
    {
        float astride;
        Vector3 saddleAt;

        /// <summary>In the saddle of a carousel horse: the back straight, a leg down each side of it, both hands on the brass pole.</summary>
        void Astride(in Doing d, float dt)
        {
            float w = Mathf.SmoothStep(0f, 1f, astride);
            if (d.astride) saddleAt = d.seat;
            fig.SetPositionAndRotation(baseAt, baseRot);
            float size = fig.lossyScale.y;
            Vector3 right = fig.right, fwd = fig.forward, up = Vector3.up;
            // The hip joints sit about 10 cm over whatever you sit on.
            fig.position += (saddleAt + up * (0.1f * size) - hips.position) * w;
            if (spine != null) Bend(spine, 4f * w, right);
            Vector3 pole = saddleAt + fwd * 0.35f;                          // build_landmarks.py: carousel_seats
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                Vector3 outward = left ? -right : right;
                Transform thigh = left ? thighL : thighR, calf = left ? calfL : calfR, foot = left ? footL : footR;
                Aim(thigh, calf.position, outward * 0.52f + fwd * 0.62f - up * 0.58f, w);
                Aim(calf, foot.position, -up - fwd * 0.22f - outward * 0.1f, w);
                if (ankleUp > 0f) foot.rotation = Quaternion.Slerp(foot.rotation, Quaternion.AngleAxis(-8f, right) * Quaternion.AngleAxis(left ? -14f : 14f, up) * fig.rotation * (left ? levelL : levelR), w);
                Vector3 grip = pole + up * ((left ? 0.3f : 0.4f) * size);
                Transform arm = left ? armL : armR, fore = left ? foreL : foreR, hand = left ? handL : handR;
                // Elbows down by the ribs, so the forearms run forward and the hands close on the pole and don't fold across the chest.
                Vector3 elbow = outward * 0.15f - up - fwd * 0.25f, palm = -outward;
                Vector3 free = hand.position;
                Limb(arm, fore, hand, Vector3.Lerp(free, grip + outward * (0.045f * size) - fwd * (0.085f * size), w), elbow);
                Paddle(left, palm, w);
                Fist(left, palm, w);
            }
        }
    }
}
