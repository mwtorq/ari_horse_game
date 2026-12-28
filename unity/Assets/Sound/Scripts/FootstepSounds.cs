using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// The walking player's footsteps: one step every stride length travelled on the ground, with the sound of the
    /// surface underfoot (boots on grass, gravel, barn boards...). Quiet while riding.
    /// </summary>
    public class FootstepSounds : MonoBehaviour
    {
        public float walkStride = 0.72f, runStride = 1.15f, runSpeed = 3.6f;
        public float volume = 0.8f;

        PlayerLink link;
        CharacterController body;
        Vector3 last;
        float travelled;
        bool leftFoot;
        bool wasGrounded = true;
        float airTime;

        public void Init(PlayerLink playerLink) { link = playerLink; }

        void Start()
        {
            body = GetComponent<CharacterController>();
            last = transform.position;
        }

        void Update()
        {
            float dt = Mathf.Max(Time.deltaTime, 1e-4f);
            Vector3 p = transform.position;
            Vector3 d = p - last;
            last = p;
            if (link != null && link.Riding) { travelled = 0f; return; }
            // Sitting in the truck or car the player is carried along: no steps ("when driving, it sounds like you're
            // walking or trotting very fast", user, Dec 23, 2026; B623).
            if (Vehicles.VehicleDrive.Current != null || CityLife.BusRide.Riding) { travelled = 0f; return; }

            if (Ranch.RanchPlayer.Gliding) { travelled = 0f; airTime = 0f; return; }       // on skates: the blades have their own sound (B1808)

            bool grounded = body == null || body.isGrounded;
            if (!grounded) airTime += dt;
            if (grounded && !wasGrounded && airTime > 0.35f) Step(1.2f, "land");     // dropped off something
            if (grounded) airTime = 0f;
            wasGrounded = grounded;
            if (!grounded) return;

            d.y = 0f;
            float speed = d.magnitude / dt;
            if (speed < 0.2f || speed > 20f) { travelled = Mathf.Min(travelled, 0.2f); return; }
            travelled += d.magnitude;
            bool running = speed > runSpeed;
            float stride = running ? runStride : walkStride;
            if (travelled >= stride)
            {
                travelled -= stride;
                Step(running ? 1f : 0.75f, running ? "run" : "walk");
            }
        }

        void Step(float loud, string kind)
        {
            leftFoot = !leftFoot;
            Vector3 foot = transform.position + transform.right * (leftFoot ? -0.12f : 0.12f);
            Surface s = SurfaceProbe.At(foot + Vector3.up * 0.3f, 0.6f);
            var clip = SoundBank.PickFirst(SoundBank.SurfaceKeys("Foot", s, kind, "walk"));
            SoundOut.Play(clip, foot, Bus.Footsteps, volume * loud, 0.05f, 0.15f, 1f, 25f);
        }
    }
}
