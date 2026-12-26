using UnityEngine;

namespace Ranch
{
    /// <summary>Marks a jump (rails on standards). A ridden horse coming at it at a trot or faster jumps it:
    /// cleanly when the rider times the takeoff, with the top rail knocked down when the takeoff is too far
    /// out or too close in. A fallen rail is put back up after a while.</summary>
    public class RanchJump : MonoBehaviour
    {
        [Tooltip("The rails, top one first. Optional: a jump without separate rails just never drops one.")]
        public Transform[] poles = new Transform[0];
        public float resetSeconds = 12f;

        Vector3[] homePos;
        Quaternion[] homeRot;
        int falling = -1;
        Vector3 velocity;
        float spin, roll, floorY, resetAt;
        public bool RailDown => falling >= 0;

        void Awake() { Remember(); }

        /// <summary>Stands the fence somewhere else (JumpCourse), with its rail back up and its height scaled.</summary>
        public void MoveTo(Vector3 at, Quaternion turn, float height)
        {
            if (falling >= 0 && poles[falling] != null) poles[falling].SetPositionAndRotation(homePos[falling], homeRot[falling]);
            falling = -1;
            transform.SetPositionAndRotation(at, turn);
            transform.localScale = new Vector3(transform.localScale.x, height, transform.localScale.z);
            Remember();
        }

        void Remember()
        {
            homePos = new Vector3[poles.Length];
            homeRot = new Quaternion[poles.Length];
            for (int i = 0; i < poles.Length; i++)
            {
                if (poles[i] == null) continue;
                homePos[i] = poles[i].position;
                homeRot[i] = poles[i].rotation;
            }
        }

        /// <summary>The top rail is hit by a horse travelling along dir at speed (m/s).</summary>
        /// <summary>Height of the top rail (or the fence's top, without rails).</summary>
        public float TopY => poles.Length > 0 && poles[0] != null ? poles[0].position.y : transform.position.y + transform.lossyScale.y;

        public void Knock(Vector3 dir, float speed)
        {
            if (falling >= 0 || poles.Length == 0 || poles[0] == null) return;
            falling = 0;
            dir.y = 0f;
            velocity = dir.normalized * Mathf.Clamp(speed * 0.35f, 1.2f, 3f) + Vector3.up * 1.6f;   // knocked well up, so it is clearly seen to fall
            spin = Random.Range(-35f, 35f);
            roll = 300f;
            floorY = transform.position.y + 0.055f;
            if (Physics.Raycast(poles[0].position + dir.normalized * 0.8f, Vector3.down, out RaycastHit hit, 5f, ~0, QueryTriggerInteraction.Ignore) &&
                hit.collider.GetComponentInParent<RanchJump>() == null && hit.collider.GetComponentInParent<RanchHorse>() == null)
                floorY = hit.point.y + 0.055f;
            resetAt = Time.time + resetSeconds;
        }

        void Update()
        {
            if (falling < 0) return;
            Transform p = poles[falling];
            float dt = Time.deltaTime;
            if (Time.time > resetAt)
            {
                p.SetPositionAndRotation(homePos[falling], homeRot[falling]);
                falling = -1;
                return;
            }
            Vector3 pos = p.position;
            if (pos.y > floorY || velocity.y > 0f)
            {
                velocity.y -= 9.8f * dt;
                pos += velocity * dt;
                p.Rotate(Vector3.up, spin * dt, Space.World);
                p.Rotate(Vector3.right, roll * dt, Space.Self);
                if (pos.y <= floorY)
                {
                    // One small bounce, then it rolls to a stop.
                    pos.y = floorY;
                    velocity.y = velocity.y < -1.5f ? -velocity.y * 0.25f : 0f;
                    velocity.x *= 0.5f;
                    velocity.z *= 0.5f;
                    spin *= 0.4f;
                }
            }
            else
            {
                Vector3 flat = new Vector3(velocity.x, 0f, velocity.z);
                flat = Vector3.MoveTowards(flat, Vector3.zero, 1.6f * dt);
                velocity = flat;
                pos += flat * dt;
                pos.y = floorY;
                p.Rotate(Vector3.right, flat.magnitude / 0.05f * Mathf.Rad2Deg * dt, Space.Self);
            }
            p.position = pos;
        }
    }
}
