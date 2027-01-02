using System.Collections.Generic;
using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// A musician with a guitar on a city sidewalk (B2536, Tools/city/build_busker.py): there from 10 AM to 8 PM in dry weather, playing in
    /// time with the tune you hear near them. A <see cref="CityParking"/> moves the whole place near you; they come and go only where you
    /// don't look. Now and then someone walking by stops to listen (CityWalker.Browse). The animator is off: every joint starts from its
    /// own rest each frame, so nothing adds up.
    /// </summary>
    [DefaultExecutionOrder(52)]
    public class CityBusker : MonoBehaviour
    {
        [Tooltip("Everything that comes and goes: the player, the guitar and its case.")]
        public GameObject act;
        public Transform player, guitar;
        public AudioSource tune;

        const float From = 10f, Until = 20f, Beat = 0.56f, Loud = 0.55f;
        /// <summary>Where the fretting hand is in each bar of the tune (G, G, Em, Em, C, C, D, D, G, Bm, C, G, Am, C, D, G): meters along the neck.</summary>
        static readonly float[] Frets = { 0.40f, 0.40f, 0.42f, 0.42f, 0.385f, 0.385f, 0.365f, 0.365f, 0.40f, 0.33f, 0.385f, 0.40f, 0.41f, 0.385f, 0.365f, 0.40f };
        static readonly Vector3 Hole = new Vector3(0.055f, 1.085f, 0.235f);

        static readonly List<CityBusker> playing = new List<CityBusker>();

        [SerializeField] Transform spine1, spine2, neck, head, foot;
        [SerializeField] CityCyclist.Limb[] arms = new CityCyclist.Limb[0];
        [SerializeField] Transform[] index = new Transform[0], little = new Transform[0], joints = new Transform[0];
        [SerializeField] Quaternion[] rest = new Quaternion[0];
        float lookAt, fret = 0.40f;
        bool fresh;

        public bool Ready => player != null && guitar != null && rest.Length > 0 && rest.Length == joints.Length;

        /// <summary>Someone plays within earshot, in front of this place: where they stand.</summary>
        public static bool Near(Vector3 from, out Vector3 at)
        {
            foreach (var b in playing)
            {
                if (b == null || b.act == null || !b.act.activeSelf) continue;
                Vector3 v = CityLife.Flat(from - b.transform.position);
                float d = v.magnitude;
                if (d < 1.9f || d > 5f || Vector3.Dot(v, b.transform.forward) < 0.35f * d) continue;
                at = b.transform.position;
                return true;
            }
            at = Vector3.zero;
            return false;
        }

        void OnEnable() { fresh = true; lookAt = 0f; playing.Add(this); }
        void OnDisable() => playing.Remove(this);                     // the sound stops with the object

        public void Show(bool on)
        {
            if (act != null && act.activeSelf != on) act.SetActive(on);
            if (tune == null || !Application.isPlaying) return;
            if (on && !tune.isPlaying) { tune.time = 0f; tune.Play(); }
            else if (!on && tune.isPlaying) tune.Stop();
        }

        /// <summary>Takes the joints from the body as it stands in its model. Once, when the scene is built.</summary>
        public bool Fit()
        {
            var all = player.GetComponentsInChildren<Transform>(true);
            Transform Bone(string name) { foreach (var t in all) if (t.name.EndsWith(" " + name)) return t; return null; }
            spine1 = Bone("Spine1"); spine2 = Bone("Spine2"); neck = Bone("Neck"); head = Bone("Head"); foot = Bone("R Foot");
            arms = new CityCyclist.Limb[2]; index = new Transform[2]; little = new Transform[2];
            var list = new List<Transform> { spine1, spine2, neck, head, foot };
            for (int k = 0; k < 2; k++)
            {
                string q = k == 0 ? "L " : "R ";
                arms[k] = new CityCyclist.Limb { upper = Bone(q + "UpperArm"), lower = Bone(q + "Forearm"), end = Bone(q + "Hand"), tip = Bone(q + "Finger2") };
                index[k] = Bone(q + "Finger1"); little[k] = Bone(q + "Finger4");
                list.Add(arms[k].upper); list.Add(arms[k].lower); list.Add(arms[k].end);
                if (arms[k].tip == null || index[k] == null || little[k] == null) return false;
            }
            foreach (var t in list) if (t == null) return false;
            for (int k = 0; k < 2; k++)
            {
                // The fretting hand's fingers come round the neck onto the strings; the other's hang loosely over them.
                string q = k == 0 ? "L " : "R "; float s = k == 0 ? -1f : 1f;
                var bends = k == 0 ? new[] { 62f, 82f, 42f } : new[] { 28f, 40f, 25f };
                Vector3 way = (arms[k].tip.position - arms[k].end.position).normalized;
                Vector3 axis = Vector3.ProjectOnPlane(little[k].position - index[k].position, way).normalized, palm = Vector3.Cross(axis, way) * s;      // out of the palm
                for (int f = 1; f <= 4; f++)
                {
                    Transform a = Bone(q + "Finger" + f), b = Bone(q + "Finger" + f + "1"), c = Bone(q + "Finger" + f + "2");
                    if (a == null || b == null || c == null) continue;
                    CityCarry.Aim(a, b.position, CityCarry.Curl(way, palm, bends[0]));
                    CityCarry.Aim(b, c.position, CityCarry.Curl(way, palm, bends[1]));
                    CityCarry.Aim(c, CityCarry.Tip(c), CityCarry.Curl(way, palm, bends[2]));
                    list.Add(a); list.Add(b); list.Add(c);
                }
            }
            joints = list.ToArray();
            rest = new Quaternion[joints.Length];
            for (int i = 0; i < joints.Length; i++) rest[i] = joints[i].localRotation;
            return true;
        }

        /// <summary>For the stills: at some moment of the tune.</summary>
        public void Place(float at = 1.3f) { fret = Frets[0]; Pose(at); }

        void LateUpdate()
        {
            var cam = Camera.main;
            if (cam == null || !Ready) return;
            float d2 = (cam.transform.position - transform.position).sqrMagnitude;
            if (Time.time >= lookAt)
            {
                lookAt = Time.time + 0.5f;
                float hour = Ranch.RanchClock.Instance != null ? Ranch.RanchClock.Instance.hour : 12f;
                bool on = act.activeSelf, want = hour >= From && hour < Until && Ranch.RanchClock.Overcast < 0.6f;
                if (want != on && (fresh || d2 > 70f * 70f || !CityLife.Seen(cam, transform.position + Vector3.up, 90f))) Show(want);
                fresh = false;
            }
            if (!act.activeSelf) return;
            if (tune != null)
            {
                tune.volume = Loud * GameSound.SoundOut.BusVolume(GameSound.Bus.Actions);        // the player's own sound setting
                if (!tune.isPlaying) tune.Play();
            }
            // Past 35 m the hands are a few pixels: every fourth frame there.
            if (d2 > 1225f && (Time.frameCount + GetInstanceID()) % 4 != 0) return;
            float at = tune != null && tune.isPlaying ? tune.time : Time.time;
            fret = Mathf.MoveTowards(fret, Frets[Mathf.FloorToInt(at / (Beat * 4f)) % Frets.Length], Time.deltaTime * 0.45f);
            Pose(at);
        }

        void Pose(float at)
        {
            if (!Ready) return;
            for (int i = 0; i < joints.Length; i++) joints[i].localRotation = rest[i];
            Vector3 f = transform.forward, r = transform.right, up = transform.up;
            float beat = at / Beat, slow = Mathf.Sin(beat * Mathf.PI * 0.25f), nod = 0.5f - 0.5f * Mathf.Cos(beat * Mathf.PI * 2f), pick = Mathf.Sin(beat * Mathf.PI * 4f);
            void Tip(Transform b, float degrees, Vector3 about) => b.rotation = Quaternion.AngleAxis(degrees, about) * b.rotation;
            Tip(spine1, 2f, r); Tip(spine1, slow * 1.2f, f); Tip(spine2, slow * 0.8f, f);
            Tip(neck, 8f, r); Tip(head, 7f + 3.5f * nod, r); Tip(head, slow * 7f - 4f, up);
            Tip(foot, -9f * Mathf.Max(0f, Mathf.Sin(beat * Mathf.PI * 2f)), r);                  // the toes tap on the beat, the heel stays down
            // The guitar: its hole before the belly, the neck up to the player's left, its face a little up.
            Vector3 hole = transform.TransformPoint(Hole) + r * (slow * 0.006f);
            Vector3 along = (-r * 0.9135f + up * (0.4067f + slow * 0.02f) + f * 0.16f).normalized, out_ = Vector3.ProjectOnPlane(f * 0.97f + up * 0.24f, along).normalized;
            guitar.SetPositionAndRotation(hole, Quaternion.LookRotation(out_, Vector3.Cross(out_, along)));
            Vector3 over = Vector3.Cross(along, out_);                                                     // across the strings, upward
            if (Vector3.Dot(over, up) < 0f) over = -over;
            Vector3 On(float x, float y, float z) => hole + along * x + over * y + out_ * z;
            Vector3 left = (out_ * 0.80f + over * 0.52f + along * 0.12f).normalized;
            Hand(0, On(fret, -0.050f, 0.026f) - left * 0.092f, -r * 0.35f - up - f * 0.25f, left, -along * 0.95f - over * 0.1f);
            Vector3 right = (along * 0.45f - over * 0.85f - out_ * 0.15f).normalized;
            Hand(1, On(-0.045f, 0.075f + 0.007f * pick, 0.055f + 0.003f * pick), r - up * 0.35f - f * 0.6f, right, -along * 0.75f - over * 0.45f - out_ * 0.3f);
        }

        /// <summary>A wrist to its place, the elbow toward pole, the fingers along way and the little finger's side toward side.</summary>
        void Hand(int k, Vector3 wrist, Vector3 pole, Vector3 way, Vector3 side)
        {
            var m = arms[k];
            CityCyclist.Reach(m.upper, m.lower, m.end, wrist, pole);
            m.end.rotation = Quaternion.LookRotation(way, side) * Quaternion.Inverse(Quaternion.LookRotation(m.tip.position - m.end.position, little[k].position - index[k].position)) * m.end.rotation;
        }
    }
}
