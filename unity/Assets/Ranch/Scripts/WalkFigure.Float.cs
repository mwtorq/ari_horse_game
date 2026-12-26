using UnityEngine;

namespace Ranch
{
    // Stopped in deep water (user, Dec 26: "if you stop, you stand - in the middle of the water"; B1666).
    public sealed partial class WalkFigure
    {
        /// <summary>Still in the water: at the top you tread water, leaning forward with the knees up and apart, the shins
        /// circling in turn; under it you hover, lying forward with the legs drifting behind. The hands scull out to the
        /// sides. `w` is how far into the pose, and it fades out as the stroke starts.</summary>
        void Afloat(in Doing d, float w)
        {
            if (w < 0.001f) return;
            float deep = d.surface ? 0f : 1f;
            float slow = stroke * Mathf.PI * 2f;                       // about half a turn a second
            Quaternion was = fig.rotation;
            Vector3 right = was * Vector3.right, chest = fig.position + was * Vector3.up * 1.2f;
            Quaternion lean = Quaternion.AngleAxis((Mathf.Lerp(12f, 44f, deep) + Mathf.Sin(slow * 0.5f) * 3f) * w, right);
            fig.SetPositionAndRotation(chest - lean * was * Vector3.up * 1.2f, lean * was);
            // Everything below is set from the level heading, so it does not turn with the lean.
            Quaternion level = Quaternion.LookRotation(Vector3.Cross(right, Vector3.up), Vector3.up);
            Vector3 up = Vector3.up, front = level * Vector3.forward;
            right = level * Vector3.right;
            float look = Mathf.Lerp(20f, 44f, deep) * w;               // the face stays up, looking ahead
            if (neck != null) Bend(neck, -look * 0.5f, right);
            if (head != null) Bend(head, -look * 0.5f, right);
            for (int k = 0; k < 2; k++)
            {
                bool left = k == 0;
                Vector3 outward = left ? -right : right;
                float turn = slow * 1.5f + (left ? 0f : Mathf.PI), sin = Mathf.Sin(turn), cos = Mathf.Cos(turn);
                Transform thigh = left ? thighL : thighR, calf = left ? calfL : calfR, foot = left ? footL : footR;
                Vector3 thighTop = front * (0.70f + 0.22f * sin) + outward * 0.30f - up * (0.85f - 0.1f * sin);
                Vector3 shinTop = -up * 0.9f + outward * (0.22f * cos) - front * (0.55f + 0.42f * sin);
                Vector3 thighDeep = -up * (0.62f - 0.10f * sin) - front * (0.30f + 0.16f * sin) + outward * 0.16f;
                Vector3 shinDeep = -front * 0.95f - up * (0.22f - 0.22f * sin) + outward * 0.06f;
                Aim(thigh, calf.position, Vector3.Slerp(thighTop.normalized, thighDeep.normalized, deep), w);
                Aim(calf, foot.position, Vector3.Slerp(shinTop.normalized, shinDeep.normalized, deep), w);
                Bend(foot, Mathf.Lerp(12f, 34f, deep) * w, right);
                Transform arm = left ? armL : armR, lower = left ? foreL : foreR, hand = left ? handL : handR;
                float scull = Mathf.Sin(slow + 0.4f);
                Vector3 upper = outward * 0.72f - up * 0.62f + front * (0.32f + 0.12f * scull);
                Vector3 fore = outward * (0.35f + 0.40f * scull) + front * (0.85f - 0.15f * scull) - up * 0.05f;
                Aim(arm, lower.position, upper.normalized, w);
                Aim(lower, hand.position, fore.normalized, w);
                Paddle(left, (-up + outward * 0.35f * scull).normalized, w);
            }
        }
    }
}
