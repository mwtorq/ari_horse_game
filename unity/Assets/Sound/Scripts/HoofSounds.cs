using System;
using System.Collections.Generic;
using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// Hoof beats for one horse. Each beat plays the sound of the ground under that hoof, at the gait's loudness.
    ///
    /// Timing comes from the animation: the four hoof bones are found (the lowest bone in each corner of the skeleton)
    /// and a beat fires when a hoof comes down onto the ground. If the bones can't be found or the animation isn't
    /// moving them, a footfall timer with the real gait rhythms takes over:
    /// walk is four even beats (left hind, left fore, right hind, right fore), trot two diagonal beats,
    /// canter three beats then a moment of suspension, gallop four quick beats then suspension.
    /// </summary>
    public class HoofSounds : MonoBehaviour
    {
        public static readonly string[] GaitClass = { "walk", "walk", "trot", "canter", "gallop" };
        // When a surface has no clips for a gait, the nearest gait on the same surface is used first.
        static readonly string[][] GaitFallback =
        {
            new[] { "walk", "trot", "canter", "gallop" },
            new[] { "walk", "trot", "canter", "gallop" },
            new[] { "trot", "walk", "canter", "gallop" },
            new[] { "canter", "gallop", "trot", "walk" },
            new[] { "gallop", "canter", "trot", "walk" },
        };
        // Loudness by gait: halt, walk, trot, canter, gallop.
        public static readonly float[] GaitVolume = { 0.45f, 0.55f, 0.75f, 0.88f, 1f };
        // Strides per second at each gait's usual speed, and that speed (m/s), for the timer fallback.
        static readonly float[] StrideHz = { 0f, 0.95f, 1.35f, 1.7f, 2.1f };
        static readonly float[] NominalSpeed = { 0f, 1.7f, 3.8f, 6.6f, 11.5f };
        // Footfall times within one stride, per hoof: left hind, left fore, right hind, right fore (right lead).
        static readonly float[][] Pattern =
        {
            new[] { 0f, 0.25f, 0.5f, 0.75f },
            new[] { 0f, 0.25f, 0.5f, 0.75f },     // walk: lateral four-beat
            new[] { 0f, 0.51f, 0.5f, 0.01f },     // trot: diagonal pairs, a hair apart
            new[] { 0f, 0.3f, 0.32f, 0.56f },     // canter: hind, diagonal pair, leading fore
            new[] { 0f, 0.3f, 0.12f, 0.42f },     // gallop: four-beat transverse
        };
        public const int LeftHind = 0, LeftFore = 1, RightHind = 2, RightFore = 3;

        /// <summary>Fires on every beat: hoof index (0-3), surface, gait index.</summary>
        public event Action<int, Surface, int> Footfall;

        public float volume = 1f;
        public bool shod = true;

        HorseLink link;
        readonly Transform[] hooves = new Transform[4];
        readonly float[] lastHeight = new float[4];
        readonly bool[] lifted = new bool[4];
        readonly float[] soleOffset = { float.MaxValue, float.MaxValue, float.MaxValue, float.MaxValue };
        float[] lastBeatAt = new float[4];
        float phase, lastBoneBeat = -10f;
        bool wasAirborne;
        public Surface LastSurface { get; private set; } = Surface.Dirt;

        public void Init(HorseLink horseLink) { link = horseLink; }

        void Start()
        {
            if (link == null) { enabled = false; return; }
            FindHooves();
        }

        void FindHooves()
        {
            var root = link.Model.Obj<Transform>();
            if (root == null) root = transform;
            var bones = new HashSet<Transform>();
            foreach (var smr in root.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                if (smr.bones != null) foreach (var b in smr.bones) if (b != null) bones.Add(b);
            if (bones.Count == 0) return;

            // A hoof is the lowest bone in its corner (left/right of the spine, ahead of/behind the middle).
            Vector3 mid = Vector3.zero;
            foreach (var b in bones) mid += transform.InverseTransformPoint(b.position);
            mid /= bones.Count;
            var lowest = new float[] { float.MaxValue, float.MaxValue, float.MaxValue, float.MaxValue };
            foreach (var b in bones)
            {
                Vector3 p = transform.InverseTransformPoint(b.position);
                bool left = p.x < mid.x, fore = p.z > mid.z;
                int corner = left ? (fore ? LeftFore : LeftHind) : (fore ? RightFore : RightHind);
                if (Mathf.Abs(p.x - mid.x) < 0.04f) continue;       // spine and tail bones sit on the center line
                if (p.y < lowest[corner]) { lowest[corner] = p.y; hooves[corner] = b; }
            }
            foreach (var h in hooves) if (h == null) { Array.Clear(hooves, 0, 4); return; }
        }

        void Update()
        {
            if (link == null || link.Horse == null) return;
            // A horse riding in the trailer behind the truck makes no hoof beats (B623).
            var car = Vehicles.VehicleDrive.Current;
            if (car != null && (car.transform.position - transform.position).sqrMagnitude < 144f) { phase = 0f; return; }
            float dt = Time.deltaTime;
            int gait = link.GaitIndex;
            float speed = link.Speed.Float();
            bool airborne = link.Airborne.Bool();

            if (wasAirborne && !airborne) Landing(gait);
            wasAirborne = airborne;
            if (airborne) return;

            bool moving = speed > 0.25f;
            bool boneMode = hooves[0] != null && Time.time - lastBoneBeat < 1.6f;
            if (hooves[0] != null) TrackBones(gait, moving);
            if (!moving) { phase = 0f; return; }
            if (boneMode) return;

            // Timer fallback with true gait rhythms.
            int g = Mathf.Max(1, gait);
            float hz = StrideHz[g] * Mathf.Clamp(Mathf.Sqrt(speed / NominalSpeed[g]), 0.6f, 1.4f);
            float before = phase;
            phase += dt * hz;
            for (int hoof = 0; hoof < 4; hoof++)
            {
                float at = Pattern[g][hoof];
                if (Crossed(before, phase, at)) Beat(hoof, g);
            }
            if (phase >= 1f) phase -= 1f;
        }

        static bool Crossed(float a, float b, float t)
        {
            if (b < 1f) return a <= t && t < b;
            return (a <= t && t < 1f) || t < b - 1f;
        }

        void TrackBones(int gait, bool moving)
        {
            for (int i = 0; i < 4; i++)
            {
                Vector3 p = hooves[i].position;
                float ground = GroundY(p, out bool hit);
                if (!hit) continue;
                float h = p.y - ground;
                // The bone's pivot sits above the sole by a fixed amount: learn it as the lowest height seen.
                if (h < soleOffset[i]) soleOffset[i] = h;
                else soleOffset[i] += Time.deltaTime * 0.01f;   // drift back up slowly in case of a bad low
                float rel = h - soleOffset[i];
                if (rel > 0.07f) lifted[i] = true;
                if (moving && lifted[i] && rel < 0.025f && h < lastHeight[i] && Time.time - lastBeatAt[i] > 0.18f)
                {
                    lifted[i] = false;
                    lastBoneBeat = Time.time;
                    Beat(i, Mathf.Max(1, gait));
                }
                lastHeight[i] = h;
            }
        }

        static readonly RaycastHit[] groundHits = new RaycastHit[6];
        float GroundY(Vector3 p, out bool hit)
        {
            int n = Physics.RaycastNonAlloc(p + Vector3.up * 0.8f, Vector3.down, groundHits, 2.5f, ~0, QueryTriggerInteraction.Ignore);
            float best = float.MaxValue, y = 0f;
            hit = false;
            for (int i = 0; i < n; i++)
            {
                var c = groundHits[i].collider;
                if (c is CharacterController || c.transform.IsChildOf(transform)) continue;
                if (groundHits[i].distance < best) { best = groundHits[i].distance; y = groundHits[i].point.y; hit = true; }
            }
            return y;
        }

        Vector3 HoofPosition(int hoof)
        {
            if (hooves[hoof] != null) return hooves[hoof].position;
            float side = (hoof == LeftHind || hoof == LeftFore) ? -0.25f : 0.25f;
            float along = (hoof == LeftFore || hoof == RightFore) ? 0.75f : -0.75f;
            return transform.TransformPoint(new Vector3(side, 0.05f, along));
        }

        void Beat(int hoof, int gait)
        {
            lastBeatAt[hoof] = Time.time;
            Vector3 pos = HoofPosition(hoof);
            Surface s = SurfaceProbe.At(pos);
            LastSurface = s;
            var clip = SoundBank.PickFirst(SoundBank.SurfaceKeys("Hoof", s, GaitFallback[gait]));
            bool fore = hoof == LeftFore || hoof == RightFore;
            float v = volume * GaitVolume[gait] * (fore ? 1f : 0.9f);
            if (!shod && SurfaceRules.Softness(s) < 0.3f) v *= 0.7f;      // a bare hoof rings less on hard ground
            SoundOut.Play(clip, pos, Bus.Hooves, v, 0.06f, 0.15f, 2f, gait >= 3 ? 70f : 45f);
            if (s == Surface.Water || s == Surface.Mud)
                SoundOut.Play(SoundBank.PickFirst("Hoof/" + s + "/splash", "Hoof/Water/splash", "Foot/Water/walk"), pos, Bus.Hooves, v * 0.8f);
            Footfall?.Invoke(hoof, s, gait);
        }

        void Landing(int gait)
        {
            // Both forefeet, then both hind feet, land hard after a jump.
            Surface s = SurfaceProbe.At(transform.position);
            var keys = new List<string>(SoundBank.SurfaceKeys("Hoof", s, "land", "gallop"));
            SoundOut.Play(SoundBank.PickFirst(keys), HoofPosition(LeftFore), Bus.Hooves, volume * 1.1f, 0.05f, 0.1f, 2f, 70f);
            SoundOut.Play(SoundBank.PickFirst(keys), HoofPosition(RightHind), Bus.Hooves, volume, 0.05f, 0.1f, 2f, 70f, 1f, 0.16f);
            Footfall?.Invoke(LeftFore, s, Mathf.Max(3, gait));
        }
    }
}
