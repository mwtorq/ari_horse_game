using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A house door on its hinges: it swings open into the house as you walk up on foot and shuts behind you.
    /// It stays shut for a horse (ridden or not), and its leaf blocks the doorway while it is shut.
    /// </summary>
    public class RanchDoor : MonoBehaviour
    {
        public float openAngle = -95f;
        public float openDistance = 1.9f;
        public float closeDistance = 2.7f;
        public float swingsPerSecond = 1.1f;
        /// <summary>The middle of the doorway, in world space.</summary>
        public Vector3 midpoint;

        Quaternion closed;
        Collider[] blockers;
        RanchPlayer player;
        bool open;
        float amount;

        void Start()
        {
            closed = transform.localRotation;
            blockers = GetComponentsInChildren<Collider>(true);
        }

        void Update()
        {
            if (player == null) player = FindFirstObjectByType<RanchPlayer>();
            if (player == null) return;
            Vector3 to = player.transform.position - midpoint;
            float flat = new Vector2(to.x, to.z).magnitude;
            bool onFoot = !player.Riding;
            if (onFoot && flat < openDistance && Mathf.Abs(to.y) < 2.2f) open = true;
            else if (!onFoot || flat > closeDistance) open = false;

            amount = Mathf.MoveTowards(amount, open ? 1f : 0f, swingsPerSecond * Time.deltaTime);
            float eased = amount * amount * (3f - 2f * amount);
            transform.localRotation = closed * Quaternion.Euler(0f, openAngle * eased, 0f);
            bool block = amount < 0.05f;
            foreach (var c in blockers) if (c != null && c.enabled != block) c.enabled = block;
        }
    }
}
