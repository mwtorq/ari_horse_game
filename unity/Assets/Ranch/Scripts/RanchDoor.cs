using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A house door on its hinges: it swings open away from you as you walk up on foot and shuts behind you.
    /// It stays shut for a horse (ridden or not). Its leaf is solid while it is shut and while it stands open,
    /// so nobody walks through an open door (B1970); it swings to the far side, so it never stands in your way.
    /// </summary>
    public class RanchDoor : MonoBehaviour
    {
        public float openAngle = -95f;
        public float openDistance = 1.9f;
        public float closeDistance = 2.7f;
        public float swingsPerSecond = 1.8f;
        /// <summary>The middle of the doorway, in world space.</summary>
        public Vector3 midpoint;

        Quaternion closed;
        Collider[] blockers;
        RanchPlayer player;
        bool open;
        float amount;
        float side = 1f;
        float thin = -1f;   // the leaf's own thickness, as built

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
            if (onFoot && flat < openDistance && Mathf.Abs(to.y) < 2.2f)
            {
                // Pick the way to swing only while the door is shut: away from the side you stand on.
                if (!open && amount < 0.05f && transform.parent != null)
                {
                    Vector3 hinge = transform.position;
                    Vector3 tipOpen = transform.parent.TransformPoint(transform.parent.InverseTransformPoint(hinge)
                        + closed * Quaternion.Euler(0f, openAngle, 0f) * new Vector3(-1.04f, 0f, 0f));
                    Vector3 swing = tipOpen - hinge;
                    Vector3 you = player.transform.position - hinge;
                    Vector3 across = Vector3.Cross(Vector3.up, midpoint - hinge);   // level, square to the shut leaf
                    across.y = 0f;
                    side = Vector3.Dot(swing, across) * Vector3.Dot(you, across) > 0f ? -1f : 1f;
                }
                open = true;
            }
            else if (!onFoot || flat > closeDistance) open = false;

            amount = Mathf.MoveTowards(amount, open ? 1f : 0f, swingsPerSecond * Time.deltaTime);
            float eased = amount * amount * (3f - 2f * amount);
            transform.localRotation = closed * Quaternion.Euler(0f, side * openAngle * eased, 0f);
            // Solid the whole time, swinging too: it swings away from you, so it never sweeps over you, and with the
            // leaf off while it moved you could step into it and stand half way through (B1970, second report).
            bool block = true;
            foreach (var c in blockers)
            {
                if (c == null) continue;
                if (c.enabled != block) c.enabled = block;
                // Standing open, the leaf keeps you a little farther off, so a backpack or an elbow never goes into
                // it (user, Dec 30, 2026: "Backpack goes through kitchen door", B1970). Shut, it is its own thickness.
                if (c is BoxCollider box)
                {
                    if (thin < 0f) thin = box.size.z;
                    float deep = amount > 0.97f ? thin + 0.36f : thin;
                    if (!Mathf.Approximately(box.size.z, deep)) box.size = new Vector3(box.size.x, box.size.y, deep);
                }
            }
        }
    }
}
