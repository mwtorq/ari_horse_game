using UnityEngine;

namespace Ranch
{
    /// <summary>Swings the paddock gate open on its hinge post when the player walks up, and shut behind them.</summary>
    public class RanchGate : MonoBehaviour
    {
        public float openAngle = 85f;
        public float openDistance = 4.5f;
        public float closeDistance = 7.5f;
        public float swingsPerSecond = 0.9f;
        public Vector3 midpoint;

        Quaternion closed;
        Collider blocker;
        Transform player;
        RanchHorse[] horses;
        bool open;
        float amount;

        void Start()
        {
            closed = transform.localRotation;
            blocker = GetComponent<Collider>();
            if (Camera.main != null) player = Camera.main.transform;
        }

        void Update()
        {
            if (player == null) return;
            Vector3 to = player.position - midpoint;
            to.y = 0f;
            float d = to.magnitude;
            // A ridden horse opens the gate too; the camera trails well behind it.
            if (horses == null) horses = FindObjectsByType<RanchHorse>(FindObjectsSortMode.None);
            foreach (var h in horses)
            {
                if (h == null || !h.Ridden) continue;
                Vector3 th = h.transform.position + h.transform.forward * 1.2f - midpoint;
                th.y = 0f;
                d = Mathf.Min(d, th.magnitude);
            }
            if (d < openDistance) open = true;
            else if (d > closeDistance) open = false;

            amount = Mathf.MoveTowards(amount, open ? 1f : 0f, swingsPerSecond * Time.deltaTime);
            float eased = amount * amount * (3f - 2f * amount);
            transform.localRotation = closed * Quaternion.Euler(0f, openAngle * eased, 0f);
            if (blocker != null) blocker.enabled = amount < 0.02f;
        }
    }
}
