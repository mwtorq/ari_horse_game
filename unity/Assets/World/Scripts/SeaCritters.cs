using UnityEngine;

namespace World
{
    /// <summary>
    /// The sea city's turtles, crabs and seahorses (B1569, user Dec 29, 2026: "More life in sea city"). The scene
    /// builder (WorldTown.AddSeaCityLife) puts copies of SeaCritters.fbx under this object and fills the lists.
    /// Turtles circle the city between the domes and the spires, beating their front flippers; crabs scuttle sideways
    /// over the plaza's tiles in short runs with pauses; seahorses hover and sway where they were placed. The sea stars
    /// lie still and need no code. Nothing is drawn or moved while the camera is away from the city.
    /// </summary>
    public class SeaCritters : MonoBehaviour
    {
        public Transform[] turtles, crabs, seahorses;
        /// <summary>Turtles: the circle each one swims (radius, height over the floor) round this object.</summary>
        public float[] turtleRadius, turtleHeight;
        /// <summary>Crabs keep to a flat ring of floor round this object, at this height over it.</summary>
        public float crabInner = 4.2f, crabOuter = 13.5f, crabY = 0.17f;
        public float wakeDistance = 150f;

        Transform[] flipL, flipR;
        Transform[][] legs;                 // each crab's eight legs, hinged at the shell
        float[] stride;                     // how far along its step cycle each crab is
        Vector3[] crabGoal, horseHome;
        float[] crabWait, phase;
        float checkAt;
        bool awake, shown = true;

        void Start()
        {
            int nt = turtles != null ? turtles.Length : 0, nc = crabs != null ? crabs.Length : 0, nh = seahorses != null ? seahorses.Length : 0;
            flipL = new Transform[nt]; flipR = new Transform[nt];
            for (int i = 0; i < nt; i++)
            {
                if (turtles[i] == null) continue;
                foreach (Transform c in turtles[i])
                {
                    if (c.name.EndsWith("FlipL")) flipL[i] = c;
                    else if (c.name.EndsWith("FlipR")) flipR[i] = c;
                }
            }
            crabGoal = new Vector3[nc]; crabWait = new float[nc];
            legs = new Transform[nc][]; stride = new float[nc];
            for (int i = 0; i < nc; i++)
            {
                var found = new System.Collections.Generic.List<Transform>();
                if (crabs[i] != null) foreach (Transform c in crabs[i]) if (c.name.Contains("Leg")) found.Add(c);
                legs[i] = found.ToArray();
            }
            for (int i = 0; i < nc; i++) if (crabs[i] != null) { crabGoal[i] = crabs[i].localPosition; crabWait[i] = Random.Range(0f, 5f); }
            horseHome = new Vector3[nh];
            for (int i = 0; i < nh; i++) if (seahorses[i] != null) horseHome[i] = seahorses[i].localPosition;
            phase = new float[Mathf.Max(nt, Mathf.Max(nc, nh))];
            for (int i = 0; i < phase.Length; i++) phase[i] = Random.value * 20f;
        }

        /// <summary>A crab's legs step in two sets, every other leg together: a leg lifts and reaches out to the side,
        /// sets down, and pulls in while the other set lifts. Standing still, the legs settle back to rest.</summary>
        void Step(int i, float moving, float dt)
        {
            var set = legs[i];
            if (set == null || set.Length == 0) return;
            stride[i] += dt * 17f * moving;
            for (int k = 0; k < set.Length; k++)
            {
                var leg = set[k];
                if (leg == null) continue;
                float side = leg.localPosition.x >= 0f ? 1f : -1f;          // which side of the shell the leg is on
                float ph = stride[i] + (k % 2 == 0 ? 0f : Mathf.PI);
                float lift = Mathf.Max(0f, Mathf.Sin(ph)) * 13f * moving;    // up only: a foot never goes under the floor
                float reach = Mathf.Cos(ph) * 9f * moving;
                var want = Quaternion.Euler(0f, reach, side * lift);
                leg.localRotation = Quaternion.RotateTowards(leg.localRotation, want, 400f * dt);
            }
        }

        void Update()
        {
            if (Time.time >= checkAt)
            {
                checkAt = Time.time + 0.5f;
                var cam = Camera.main;
                awake = cam != null && (cam.transform.position - transform.position).sqrMagnitude < wakeDistance * wakeDistance;
                if (awake != shown)
                {
                    shown = awake;
                    foreach (Transform c in transform) c.gameObject.SetActive(awake);
                }
            }
            if (!awake) return;
            float t = Time.time, dt = Mathf.Min(Time.deltaTime, 0.1f);
            for (int i = 0; turtles != null && i < turtles.Length; i++)
            {
                var tr = turtles[i];
                if (tr == null) continue;
                float r = turtleRadius[i], dirSign = i % 2 == 0 ? 1f : -1f;
                float a = phase[i] + dirSign * t * 0.55f / r;                                  // about 1.2 mph, an easy cruise
                float beat = Mathf.Sin(t * 1.5f + phase[i]);
                float y = turtleHeight[i] + Mathf.Sin(t * 0.11f + phase[i]) * 0.7f;
                tr.localPosition = new Vector3(Mathf.Cos(a) * r, y, Mathf.Sin(a) * r);
                var ahead = new Vector3(-Mathf.Sin(a), Mathf.Cos(t * 0.11f + phase[i]) * 0.08f, Mathf.Cos(a)) * dirSign;
                tr.localRotation = Quaternion.LookRotation(ahead, Vector3.up) * Quaternion.Euler(beat * 2.5f, 0f, -dirSign * 6f);   // banks into its circle
                if (flipL[i] != null) flipL[i].localRotation = Quaternion.Euler(0f, beat * 8f, -beat * 26f);
                if (flipR[i] != null) flipR[i].localRotation = Quaternion.Euler(0f, -beat * 8f, beat * 26f);
            }
            for (int i = 0; crabs != null && i < crabs.Length; i++)
            {
                var tr = crabs[i];
                if (tr == null) continue;
                if (crabWait[i] > 0f)
                {
                    crabWait[i] -= dt;
                    if (crabWait[i] <= 0f)
                    {
                        float a = Random.Range(0f, Mathf.PI * 2f), r = Random.Range(crabInner, crabOuter);
                        var g = new Vector3(Mathf.Cos(a) * r, crabY, Mathf.Sin(a) * r);
                        var from = tr.localPosition;
                        // a short run: at most 3 m, and never across the clam in the middle
                        g = from + Vector3.ClampMagnitude(g - from, 3f);
                        float gr = new Vector2(g.x, g.z).magnitude;
                        if (gr < crabInner || gr > crabOuter) { crabWait[i] = 0.2f; continue; }
                        g.y = crabY;
                        crabGoal[i] = g;
                    }
                    Step(i, 0f, dt);
                    continue;
                }
                Vector3 to = crabGoal[i] - tr.localPosition;
                to.y = 0f;
                if (to.sqrMagnitude < 0.0025f) { crabWait[i] = Random.Range(1.5f, 7f); continue; }
                var step = to.normalized;
                var pos = tr.localPosition + step * 0.55f * dt;
                pos.y = crabY;
                tr.localPosition = pos;
                Step(i, 1f, dt);
                // a crab walks sideways: its front is a quarter turn from the way it goes
                var face = Quaternion.LookRotation(new Vector3(step.z, 0f, -step.x), Vector3.up);
                tr.localRotation = Quaternion.RotateTowards(tr.localRotation, face, 240f * dt);
            }
            for (int i = 0; seahorses != null && i < seahorses.Length; i++)
            {
                var tr = seahorses[i];
                if (tr == null) continue;
                float p = phase[i];
                tr.localPosition = horseHome[i] + new Vector3(Mathf.Sin(t * 0.23f + p) * 0.12f, Mathf.Sin(t * 0.37f + p * 2f) * 0.1f, Mathf.Cos(t * 0.19f + p) * 0.12f);
                tr.localRotation = Quaternion.Euler(Mathf.Sin(t * 0.5f + p) * 7f, p * 40f + Mathf.Sin(t * 0.13f + p) * 50f, 0f);
            }
        }
    }
}
