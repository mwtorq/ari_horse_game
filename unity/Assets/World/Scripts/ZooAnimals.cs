using UnityEngine;

namespace World
{
    /// <summary>
    /// The City Zoo's birds (B1545): king penguins that stand about, waddle a few steps and swim round their island,
    /// flamingos that shift their weight and dip or raise their necks, and macaws that shuffle on their perches or fly
    /// laps of the aviary. The scene builder (WorldTown.AddAnimals) stands copies of ZooBirds.fbx under this object from
    /// the list in Tools/world/build_landmarks.py animal(). The zebras and bison graze by themselves (WorldGraze).
    /// Nothing moves while the camera is farther than <see cref="wakeDistance"/>, so the zoo costs no time elsewhere.
    /// </summary>
    public class ZooAnimals : MonoBehaviour
    {
        /// <summary>Same order as ANIMALS in build_landmarks.py.</summary>
        public enum Kind { Zebra, Bison, PenguinWalk, PenguinSwim, Flamingo, FlamingoFeed, MacawRed, MacawBlue, MacawRedFly, MacawBlueFly }

        /// <summary>Per bird: its object, its kind, where it belongs (this object's local space) and how far it roams.</summary>
        public Transform[] birds;
        public Kind[] kinds;
        public Vector3[] homes;
        public float[] roam;
        /// <summary>Per bird: the part that moves on its own (a flamingo's neck, a flying macaw's wings), or none.</summary>
        public Transform[] partA, partB;
        public float wakeDistance = 85f;

        float[] phase, yaw, wait;
        Vector3[] goal;
        Quaternion[] rest;
        Vector3 center;
        float checkAt;
        bool awake;

        void Start()
        {
            int n = birds != null ? birds.Length : 0;
            phase = new float[n];
            yaw = new float[n];
            wait = new float[n];
            goal = new Vector3[n];
            rest = new Quaternion[n];
            for (int i = 0; i < n; i++)
            {
                phase[i] = Random.value * 10f;
                wait[i] = Random.Range(0.5f, 7f);
                goal[i] = homes[i];
                if (birds[i] == null) continue;
                yaw[i] = birds[i].localEulerAngles.y;
                rest[i] = birds[i].localRotation;
                center += birds[i].position / n;
            }
        }

        void Update()
        {
            if (Time.time >= checkAt)
            {
                checkAt = Time.time + 0.5f;
                var cam = Camera.main;
                awake = cam != null && (cam.transform.position - center).sqrMagnitude < wakeDistance * wakeDistance;
            }
            if (!awake || birds == null) return;
            float dt = Mathf.Min(Time.deltaTime, 0.1f);
            for (int i = 0; i < birds.Length; i++)
            {
                if (birds[i] == null) continue;
                phase[i] += dt;
                switch (kinds[i])
                {
                    case Kind.PenguinWalk: Waddle(i, dt); break;
                    case Kind.PenguinSwim: Swim(i); break;
                    case Kind.Flamingo:
                    case Kind.FlamingoFeed: Wade(i, dt); break;
                    case Kind.MacawRed:
                    case Kind.MacawBlue: Perch(i, dt); break;
                    case Kind.MacawRedFly:
                    case Kind.MacawBlueFly: Fly(i); break;
                }
            }
        }

        // Stands a few seconds looking about, then waddles to another spot near home, rocking from foot to foot.
        void Waddle(int i, float dt)
        {
            var t = birds[i];
            float rock = 0f;
            if (wait[i] > 0f)
            {
                wait[i] -= dt;
                if (wait[i] <= 0f)
                {
                    var p = Random.insideUnitCircle * roam[i];
                    goal[i] = homes[i] + new Vector3(p.x, 0f, p.y);
                }
            }
            else
            {
                var to = goal[i] - t.localPosition;
                to.y = 0f;
                if (to.magnitude < 0.06f) wait[i] = Random.Range(3f, 11f);
                else
                {
                    float want = Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg;
                    yaw[i] = Mathf.MoveTowardsAngle(yaw[i], want, 110f * dt);
                    if (Mathf.Abs(Mathf.DeltaAngle(yaw[i], want)) < 35f)
                        t.localPosition += to.normalized * Mathf.Min(to.magnitude, 0.28f * dt);
                    rock = Mathf.Sin(phase[i] * 11f) * 7f;
                }
            }
            // while it stands it looks slowly left and right
            float look = wait[i] > 0f ? (Mathf.PerlinNoise(i * 3.7f, phase[i] * 0.25f) - 0.5f) * 50f : 0f;
            t.localRotation = Quaternion.Euler(0f, yaw[i] + look, rock);
        }

        // Laps of the moat, lying flat in the water with its back out, now and then dipping under for a moment.
        void Swim(int i)
        {
            float r = roam[i], a = phase[i] * 1.25f / r;
            float dip = Mathf.Clamp01(Mathf.Sin(phase[i] * 0.55f + i) * 3f - 1.6f);
            birds[i].localPosition = homes[i] + new Vector3(Mathf.Sin(a) * r, Mathf.Sin(phase[i] * 2.3f) * 0.015f - dip * 0.12f, Mathf.Cos(a) * r);
            birds[i].localRotation = Quaternion.Euler(0f, a * Mathf.Rad2Deg + 90f, 0f) * Quaternion.Euler(80f, 0f, Mathf.Sin(phase[i] * 3f) * 5f);
        }

        void Wade(int i, float dt)
        {
            birds[i].localRotation = rest[i] * Quaternion.Euler(0f, (Mathf.PerlinNoise(i * 5.1f, phase[i] * 0.06f) - 0.5f) * 36f, 0f);
            if (partA[i] == null) return;
            // an upright neck bows forward and turns; a feeding one sweeps its bill from side to side in the shallows
            bool feed = kinds[i] == Kind.FlamingoFeed;
            float bow = feed ? (Mathf.PerlinNoise(phase[i] * 0.3f, i) - 0.5f) * 8f : Mathf.Clamp01(Mathf.PerlinNoise(phase[i] * 0.16f, i * 2.3f) * 2.4f - 1.1f) * 32f;
            float side = feed ? Mathf.Sin(phase[i] * 1.5f) * 9f : (Mathf.PerlinNoise(phase[i] * 0.2f, i * 7.9f) - 0.5f) * 40f;
            partA[i].localRotation = Quaternion.Euler(bow, side, 0f);
        }

        // Sidles and leans on the perch, with a quick bob every few seconds.
        void Perch(int i, float dt)
        {
            wait[i] -= dt;
            if (wait[i] < -0.9f) wait[i] = Random.Range(2.5f, 9f);
            float bob = wait[i] < 0f ? Mathf.Abs(Mathf.Sin(wait[i] / 0.9f * Mathf.PI * 2f)) * 14f : 0f;
            birds[i].localRotation = rest[i] * Quaternion.Euler(bob, (Mathf.PerlinNoise(i * 4.3f, phase[i] * 0.35f) - 0.5f) * 60f,
                (Mathf.PerlinNoise(phase[i] * 0.4f, i * 6.1f) - 0.5f) * 14f);
        }

        // Laps of the aviary, banking inward, with bursts of wingbeats between glides.
        void Fly(int i)
        {
            float r = roam[i], a = phase[i] * 4.2f / r * (i % 2 == 0 ? 1f : -1f);
            float beat = Mathf.Clamp01(Mathf.Sin(phase[i] * 0.9f + i) * 2f + 1.1f);
            float flap = Mathf.Sin(phase[i] * 19f) * 38f * beat - 8f;            // minus is up
            birds[i].localPosition = homes[i] + new Vector3(Mathf.Sin(a) * r, Mathf.Sin(phase[i] * 0.7f) * 0.5f, Mathf.Cos(a) * r);
            float turn = i % 2 == 0 ? 90f : -90f;
            birds[i].localRotation = Quaternion.Euler(-Mathf.Cos(phase[i] * 0.7f) * 5f, a * Mathf.Rad2Deg + turn, turn > 0f ? -22f : 22f);
            if (partA[i] != null) partA[i].localRotation = Quaternion.Euler(0f, 0f, flap);
            if (partB[i] != null) partB[i].localRotation = Quaternion.Euler(0f, 0f, -flap);
        }
    }
}
