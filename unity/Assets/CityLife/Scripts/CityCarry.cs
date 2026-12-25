using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// Something a city walker carries in their right hand (B1168): a shopping bag, a briefcase or a coffee cup. It
    /// follows the hand and hangs (or, for a cup, stands) upright, turned the way the walker faces, so it swings with
    /// the arm without tipping over.
    /// </summary>
    public class CityCarry : MonoBehaviour
    {
        public Transform hand;
        public Transform item;
        [Tooltip("How far below the hand the item's pivot sits (negative: above).")]
        public float drop = 0.02f;
        public float forward = 0f;

        void LateUpdate() => Place();

        public void Place()
        {
            if (hand == null || item == null) return;
            Vector3 f = transform.forward; f.y = 0f;
            if (f.sqrMagnitude < 1e-4f) f = Vector3.forward;
            var rot = Quaternion.LookRotation(f.normalized, Vector3.up);
            item.SetPositionAndRotation(hand.position + Vector3.down * drop + rot * new Vector3(0f, 0f, forward), rot);
        }
    }
}
