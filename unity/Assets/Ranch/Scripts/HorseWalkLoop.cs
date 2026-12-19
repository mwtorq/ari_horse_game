using UnityEngine;

namespace Ranch
{
    /// <summary>Idles, then walks between two ground points and back, forever.</summary>
    public class HorseWalkLoop : MonoBehaviour
    {
        public Vector3 pointA;
        public Vector3 pointB;
        public float walkSpeed = 1.45f;
        public float idleSeconds = 5f;
        public float turnRate = 2.5f;

        Animator animator;
        bool toB = true;
        bool walking;
        float idleUntil;

        void Start()
        {
            animator = GetComponentInChildren<Animator>();
            transform.position = pointA;
            idleUntil = Time.time + idleSeconds;
            Play("Idle");
        }

        void Update()
        {
            if (Time.time < idleUntil) return;
            Vector3 goal = toB ? pointB : pointA;
            Vector3 to = goal - transform.position;
            to.y = 0f;
            if (to.magnitude < 0.05f)
            {
                toB = !toB;
                walking = false;
                idleUntil = Time.time + idleSeconds;
                Play("Idle");
                return;
            }
            if (!walking)
            {
                walking = true;
                Play("Walk");
            }
            Quaternion face = Quaternion.LookRotation(to.normalized, Vector3.up);
            transform.rotation = Quaternion.Slerp(transform.rotation, face, turnRate * Time.deltaTime);
            float step = Mathf.Min(walkSpeed * Time.deltaTime, to.magnitude);
            Vector3 p = transform.position + to.normalized * step;
            var terrain = Terrain.activeTerrain;
            if (terrain != null) p.y = terrain.SampleHeight(p) + terrain.transform.position.y;
            transform.position = p;
        }

        void Play(string state)
        {
            if (animator != null) animator.CrossFadeInFixedTime(state, 0.35f);
        }
    }
}
