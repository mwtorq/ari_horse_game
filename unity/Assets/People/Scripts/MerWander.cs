using UnityEngine;

namespace People
{
    /// <summary>
    /// Merfolk behaviour (hidden underwater city): hover upright (Idle clip, tail beating slowly), then swim to a
    /// random point within <see cref="radius"/> of home and up to <see cref="heightRange"/> above or below it, and
    /// hover again. The Swim clip already lays the body horizontal, head forward, so this only turns and moves the
    /// root. Speed feeds the animator (Idle/Swim states from PeopleBuilder). Nothing runs far from the camera.
    /// </summary>
    public class MerWander : MonoBehaviour
    {
        public float radius = 12f;
        public float heightRange = 2.5f;
        public float swimSpeed = 1.6f;
        public Vector2 hoverSeconds = new Vector2(3f, 9f);
        public float activeDistance = 120f;
        [Tooltip("When the player comes this close (m, across), the merperson swims over and hovers face to face, in talk reach.")]
        public float meetDistance = 14f;

        Vector3 home, target;
        float wait;
        bool swimming;
        Animator anim;
        static readonly int SpeedId = Animator.StringToHash("Speed");
        // Model height above and below the root, measured once, so the merperson can hover with their face at the
        // player's face height and the tail clear of the sea floor (B573: they swam too high to talk to).
        float top = 1.7f, bottom = 0f;
        bool meeting;
        static Transform player; static float playerLookAt = -10f;

        void Start()
        {
            anim = GetComponent<Animator>();
            home = transform.position;
            wait = Random.Range(0.5f, hoverSeconds.y);
            var rs = GetComponentsInChildren<Renderer>();
            if (rs.Length > 0)
            {
                var b = rs[0].bounds;
                foreach (var r in rs) b.Encapsulate(r.bounds);
                top = b.max.y - transform.position.y; bottom = transform.position.y - b.min.y;
            }
        }

        /// <summary>The player (Ranch.RanchPlayer, found by name so People does not depend on Ranch at compile time).</summary>
        static Transform Player()
        {
            if (player != null || Time.time < playerLookAt) return player;
            playerLookAt = Time.time + 3f;
            foreach (var asm in System.AppDomain.CurrentDomain.GetAssemblies())
            {
                var t = asm.GetType("Ranch.RanchPlayer");
                if (t == null) continue;
                var o = Object.FindFirstObjectByType(t) as Component;
                if (o != null) player = o.transform;
                break;
            }
            return player;
        }

        /// <summary>Swim over to the player when they are near and hover face to face, within talk reach. True while meeting.</summary>
        bool Meet()
        {
            var p = Player();
            if (p == null) return false;
            var d = p.position - transform.position; d.y = 0f;
            float across = d.magnitude;
            if (across > (meeting ? meetDistance + 4f : meetDistance))
            {
                if (meeting) { meeting = false; swimming = false; wait = Random.Range(2f, 5f); }
                return false;
            }
            meeting = true;
            // A spot 1.8 m from the player on our side, at face height (never into the sea floor).
            var side = across > 0.05f ? -d / across : -p.forward;
            var spot = p.position + side * 1.8f;
            float floor = SeaFloor(new Vector3(spot.x, p.position.y + 1.5f, spot.z));
            spot.y = Mathf.Max(p.position.y + 1.65f - top + 0.1f, floor + bottom + 0.15f);
            var to = spot - transform.position;
            float dist = to.magnitude;
            var look = new Vector3(d.x, 0f, d.z);
            var flat = new Vector3(to.x, 0f, to.z);
            // Face the way while swimming over, then turn to the player and hover.
            var face = dist > 1.2f && flat.sqrMagnitude > 0.04f ? flat : look;
            if (face.sqrMagnitude > 0.01f)
                transform.rotation = Quaternion.RotateTowards(transform.rotation, Quaternion.LookRotation(face.normalized, Vector3.up), 120f * Time.deltaTime);
            float speed = dist > 0.25f ? swimSpeed * Mathf.Clamp01(dist / 1.5f + 0.2f) : 0f;
            if (dist > 0.01f) transform.position += to / dist * Mathf.Min(speed * Time.deltaTime, dist);
            SetSpeed(dist > 1.2f ? speed : 0f);
            return true;
        }

        float SeaFloor(Vector3 at)
        {
            if (Physics.Raycast(at, Vector3.down, out var hit, 30f, ~0, QueryTriggerInteraction.Ignore)
                && hit.transform != transform && !hit.transform.IsChildOf(transform))
                return hit.point.y;
            return at.y - 50f;
        }

        void Update()
        {
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude > activeDistance * activeDistance) return;
            if (Meet()) return;
            if (!swimming)
            {
                SetSpeed(0f);
                wait -= Time.deltaTime;
                if (wait > 0f) return;
                var c = Random.insideUnitCircle * radius;
                target = home + new Vector3(c.x, Random.Range(-heightRange, heightRange), c.y);
                if (Physics.Linecast(transform.position + Vector3.up * 0.8f, target + Vector3.up * 0.8f, ~0, QueryTriggerInteraction.Ignore))
                {
                    wait = 1.5f;   // something solid (reef, wall) in the way; try another spot soon
                    return;
                }
                swimming = true;
            }

            var to = target - transform.position;
            float dist = to.magnitude;
            if (dist < 0.4f)
            {
                swimming = false;
                wait = Random.Range(hoverSeconds.x, hoverSeconds.y);
                return;
            }
            var flat = new Vector3(to.x, 0f, to.z);
            if (flat.sqrMagnitude > 0.01f)
                transform.rotation = Quaternion.RotateTowards(transform.rotation, Quaternion.LookRotation(flat.normalized, Vector3.up), 90f * Time.deltaTime);
            float facing = flat.sqrMagnitude > 0.01f ? Vector3.Dot(transform.forward, flat.normalized) : 1f;
            float speed = swimSpeed * Mathf.Clamp01((facing - 0.2f) / 0.6f) * Mathf.Clamp01(dist / 1.5f + 0.3f);
            transform.position += to / dist * speed * Time.deltaTime;
            SetSpeed(speed);
        }

        void SetSpeed(float s)
        {
            if (anim != null && anim.runtimeAnimatorController != null) anim.SetFloat(SpeedId, s, 0.25f, Time.deltaTime);
        }
    }
}
