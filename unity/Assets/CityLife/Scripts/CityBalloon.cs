using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// A balloon on a string in a child's fist (B2513). It wants to go up, the air holds it back as the child walks, and the string keeps it at
    /// its length, so it trails a little, bobs with the swinging arm and straightens up when the child stands still. CityCarry closes
    /// the hand and says where the string begins.
    /// </summary>
    [DefaultExecutionOrder(60)]           // after CityCarry
    public class CityBalloon : MonoBehaviour
    {
        /// <summary>What CityCarry keeps in the fist: the string's lower end.</summary>
        public Transform held;
        public Transform balloon, line;    // the knot at the origin; a tube 1 m long along +y

        const float Long = 0.92f, Lift = 6f, Drag = 1.7f;

        Vector3 at, speed;
        float size = 1f, own;
        bool begun;

        void OnEnable() => begun = false;

        void LateUpdate()
        {
            if (held == null || balloon == null) return;
            Vector3 hand = held.position;
            if (!begun || (hand - at).sqrMagnitude > 4f) { Still(hand); return; }          // just come out, or moved somewhere else
            float left = Mathf.Min(Time.deltaTime, 0.1f);
            while (left > 1e-5f)
            {
                float dt = Mathf.Min(left, 0.02f); left -= dt;
                float t = Time.time + own;
                // A light breeze between the buildings, more in a shower.
                Vector3 air = new Vector3(Mathf.PerlinNoise(t * 0.35f, own) - 0.5f, 0f, Mathf.PerlinNoise(own, t * 0.35f) - 0.5f) * (CityLife.Raining ? 1.6f : 0.8f);
                speed += (Vector3.up * Lift - (speed - air) * Drag) * dt;
                Vector3 next = at + speed * dt, from = next - hand;
                if (from.sqrMagnitude > Long * Long) next = hand + from.normalized * Long;
                speed = (next - at) / dt;
                at = next;
            }
            Show(hand);
        }

        /// <summary>For the stills and the first frame: trailing as at a walk.</summary>
        public void Place()
        {
            if (held != null && balloon != null) Still(held.position);
        }

        void Still(Vector3 hand)
        {
            begun = true;
            size = 1f / Mathf.Max(0.01f, transform.lossyScale.y);
            own = (GetInstanceID() & 0xfff) * 0.37f;
            at = hand + (Vector3.up - CityLife.Flat(transform.forward).normalized * 0.28f).normalized * Long;
            speed = Vector3.zero;
            Show(hand);
        }

        void Show(Vector3 hand)
        {
            Vector3 up = at - hand;
            float far = up.magnitude;
            if (far < 1e-3f) return;
            var turn = Quaternion.FromToRotation(Vector3.up, up);
            balloon.SetPositionAndRotation(at, turn);
            balloon.localScale = Vector3.one * size;
            if (line == null) return;
            line.SetPositionAndRotation(hand, turn);
            line.localScale = new Vector3(size, far * size, size);
        }
    }
}
