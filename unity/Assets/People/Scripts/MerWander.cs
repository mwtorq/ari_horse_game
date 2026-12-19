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

        Vector3 home, target;
        float wait;
        bool swimming;
        Animator anim;
        static readonly int SpeedId = Animator.StringToHash("Speed");

        void Start()
        {
            anim = GetComponent<Animator>();
            home = transform.position;
            wait = Random.Range(0.5f, hoverSeconds.y);
        }

        void Update()
        {
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude > activeDistance * activeDistance) return;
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
