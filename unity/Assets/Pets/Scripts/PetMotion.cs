using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using UnityEngine;

namespace Pets
{
    /// <summary>
    /// The movements of one pet body, read from Resources/Pets/Models/BODY_moves.bytes (Tools/pets/build_pets.py). The
    /// file holds, 15 times a second, how far each bone turns from its rest pose (in the model's own space) and where the
    /// hips are. An FBX with the same movements took 2 MB a pet; this takes about a tenth of that.
    /// </summary>
    public class PetMoves
    {
        public const float KeysPerSecond = 15f;

        public class Clip
        {
            public string name;
            public bool loop;
            public int keys;
            public Vector3[] hips;
            public Quaternion[] turns;           // key * bones + bone
            public float Length => Mathf.Max(1, keys - 1) / KeysPerSecond;
        }

        public string[] bones;
        public float walkSpeed, trotSpeed, runSpeed, height, length, width;
        /// <summary>Cats step quicker than their movements were made for (B1794; user, Dec 27, 2026: "make kittens/cats walk
        /// faster"): 1 for dogs.</summary>
        public float quick = 1f;
        /// <summary>How fast it goes about by itself, in meters a second.</summary>
        public float WalkPace => walkSpeed * quick;
        public float TrotPace => quick > 1f ? trotSpeed * 1.4f : trotSpeed;
        public readonly Dictionary<string, Clip> clips = new Dictionary<string, Clip>();

        static readonly Dictionary<string, PetMoves> cache = new Dictionary<string, PetMoves>();

        public static PetMoves Load(string body)
        {
            if (cache.TryGetValue(body, out var m)) return m;
            var file = Resources.Load<TextAsset>("Pets/Models/" + body + "_moves");
            if (file == null) { Debug.LogWarning("[Pets] no movements for " + body); return null; }
            try { m = Read(file.bytes); }
            catch (Exception e) { Debug.LogWarning("[Pets] movements of " + body + " not read: " + e.Message); m = null; }
            Resources.UnloadAsset(file);
            if (m != null && (body.Contains("cat") || body.StartsWith("siamese") || body.StartsWith("british"))) m.quick = body.EndsWith("_young") ? 3f : 2.5f;
            cache[body] = m;
            return m;
        }

        /// <summary>Drops the movements read so far (called when you are far from every pet).</summary>
        public static void Forget() { cache.Clear(); }

        static string Text(BinaryReader r) => Encoding.ASCII.GetString(r.ReadBytes(r.ReadByte()));

        static PetMoves Read(byte[] data)
        {
            using (var r = new BinaryReader(new MemoryStream(data)))
            {
                if (Encoding.ASCII.GetString(r.ReadBytes(4)) != "PET2") throw new InvalidDataException("not a pet file");
                var m = new PetMoves { bones = new string[r.ReadByte()] };
                int n = m.bones.Length;
                for (int i = 0; i < n; i++) m.bones[i] = Text(r);
                m.walkSpeed = r.ReadSingle(); m.trotSpeed = r.ReadSingle(); m.runSpeed = r.ReadSingle();
                m.height = r.ReadSingle(); m.length = r.ReadSingle(); m.width = r.ReadSingle();
                int count = r.ReadByte();
                for (int c = 0; c < count; c++)
                {
                    var clip = new Clip { name = Text(r), loop = r.ReadByte() != 0, keys = r.ReadUInt16() };
                    clip.hips = new Vector3[clip.keys];
                    clip.turns = new Quaternion[clip.keys * n];
                    for (int k = 0; k < clip.keys; k++)
                    {
                        clip.hips[k] = new Vector3(r.ReadSingle(), r.ReadSingle(), r.ReadSingle());
                        for (int b = 0; b < n; b++)
                            clip.turns[k * n + b] = new Quaternion(r.ReadInt16() / 32767f, r.ReadInt16() / 32767f, r.ReadInt16() / 32767f, r.ReadInt16() / 32767f);
                    }
                    m.clips[clip.name] = clip;
                }
                return m;
            }
        }
    }

    /// <summary>
    /// Moves a pet's bones. Ask for a pose with Take ("Stand", "Sit", "Lie", "Sleep", "Eat", "Happy", "Bow") and it goes
    /// there the way an animal does: a sleeping dog lifts its head, gets up and only then sits. Sitting down, lying down
    /// and dozing off play backward to get up again. Walk moves the legs at the speed the pet is moving.
    /// </summary>
    public class PetMotion : MonoBehaviour
    {
        struct Step { public string clip; public bool back; }

        PetMoves moves;
        Transform[] bones;
        int[] parent;                   // place of each bone's parent in bones, or -1
        Quaternion[] rest, above;       // the bone's rest turn in model space; the turn of what holds a parentless bone
        Quaternion[] now, from;
        Vector3 hipsNow, hipsFrom;
        int hips;
        Renderer skin;

        PetMoves.Clip clip;
        float at, rate = 1f, fade = 1f, fadeTime = 0.2f;
        bool back;
        readonly Queue<Step> ahead = new Queue<Step>();
        string pose = "Stand";
        bool walking;

        /// <summary>The pose it is in or on its way to.</summary>
        public string Pose => pose;
        /// <summary>Settled: nothing left to do before the pose it was asked for.</summary>
        public bool Settled => ahead.Count == 0 && clip != null && (clip.loop || walking);
        /// <summary>On its feet and free to walk.</summary>
        public bool OnFeet => ahead.Count == 0 && (walking || pose == "Stand" || pose == "Happy") && clip != null && clip.loop;
        public PetMoves Moves => moves;

        public bool Begin(PetMoves m)
        {
            moves = m;
            if (m == null) return false;
            int n = m.bones.Length;
            var byName = new Dictionary<string, Transform>();
            foreach (var t in GetComponentsInChildren<Transform>(true)) if (!byName.ContainsKey(t.name)) byName[t.name] = t;
            bones = new Transform[n]; parent = new int[n];
            rest = new Quaternion[n]; above = new Quaternion[n]; now = new Quaternion[n]; from = new Quaternion[n];
            var inverse = Quaternion.Inverse(transform.rotation);
            for (int i = 0; i < n; i++)
            {
                if (!byName.TryGetValue(m.bones[i], out bones[i])) { Debug.LogWarning($"[Pets] {name} has no bone {m.bones[i]}"); return false; }
                rest[i] = inverse * bones[i].rotation;
                if (m.bones[i] == "Hips") hips = i;
            }
            for (int i = 0; i < n; i++)
            {
                parent[i] = Array.IndexOf(bones, bones[i].parent);
                above[i] = inverse * bones[i].parent.rotation;
            }
            skin = GetComponentInChildren<SkinnedMeshRenderer>();
            Play("Stand", false, 0f);
            at = UnityEngine.Random.value * 2f;
            Sample();
            Apply();
            return true;
        }

        void Play(string name, bool backward, float fadeFor)
        {
            if (!moves.clips.TryGetValue(name, out var c)) { if (name != "Stand") Play("Stand", false, fadeFor); return; }
            for (int i = 0; i < now.Length; i++) from[i] = now[i];
            hipsFrom = hipsNow;
            clip = c; back = backward; rate = 1f;
            at = backward ? c.Length : 0f;
            fadeTime = Mathf.Max(0.0001f, fadeFor);
            fade = fadeFor > 0f ? 0f : 1f;
        }

        static string Under(string pose) => pose == "Sleep" ? "Lie" : "Stand";
        static string Way(string pose)
        {
            switch (pose)
            {
                case "Sit": return "SitDown";
                case "Lie": return "LieDown";
                case "Sleep": return "DozeOff";
                case "Eat": return "EatDown";
                default: return null;
            }
        }

        /// <summary>Goes to a pose, by way of standing up when it has to.</summary>
        public void Take(string want)
        {
            if (moves == null) return;
            if (want == "Bow" && !moves.clips.ContainsKey("Bow")) want = "Happy";
            if (want == pose && !walking) return;
            ahead.Clear();
            string here = walking ? "Stand" : pose;
            walking = false;
            // Down the tree from where it is to a pose the two share, then up to the one asked for.
            var up = new List<string>();
            for (string p = want; p != "Stand"; p = Under(p)) up.Add(p);
            while (here != "Stand" && !up.Contains(here))
            {
                if (Way(here) != null) ahead.Enqueue(new Step { clip = Way(here), back = true });
                here = Under(here);
            }
            for (int i = up.Count - 1; i >= 0; i--)
            {
                if (here != "Stand" && up.IndexOf(here) <= i) continue;
                if (Way(up[i]) != null) ahead.Enqueue(new Step { clip = Way(up[i]), back = false });
            }
            ahead.Enqueue(new Step { clip = want, back = false });
            if (want == "Bow") { ahead.Enqueue(new Step { clip = "Stand", back = false }); want = "Stand"; }       // one bow, then up again
            pose = want;
            Next();
        }

        void Next()
        {
            if (ahead.Count == 0) return;
            var s = ahead.Dequeue();
            Play(s.clip, s.back, 0.22f);
        }

        /// <summary>Walks, trots or gallops on the spot at this speed (meters a second); the caller moves the pet.</summary>
        public void Walk(float speed)
        {
            if (moves == null) return;
            float turnover = moves.quick > 1f ? moves.WalkPace * 1.12f : Mathf.Lerp(moves.walkSpeed, moves.trotSpeed, 0.45f);
            bool trot = clip != null && clip.name == "Trot" ? speed > turnover * 0.85f : speed > turnover;
            string want = trot ? "Trot" : "Walk";
            float own = trot ? moves.trotSpeed : moves.walkSpeed, most = trot ? 1.7f : Mathf.Max(1.7f, moves.quick * 1.15f);
            // A dog keeping up with a horse gallops: the run clip has flight in it, and little ones just go faster (B1746).
            float runs = moves.trotSpeed * 1.5f;
            if (moves.clips.ContainsKey("Run") && speed > (clip != null && clip.name == "Run" ? runs * 0.82f : runs)) { want = "Run"; own = moves.runSpeed; most = 2.4f; }
            if (!walking || clip.name != want)
            {
                float phase = walking && clip.loop ? at / clip.Length : 0f;
                Play(want, false, 0.2f);
                at = phase * clip.Length;
                walking = true;
                pose = "Stand";
                ahead.Clear();
            }
            rate = Mathf.Clamp(speed / Mathf.Max(0.05f, own), 0.45f, most);
        }

        /// <summary>Stops walking and stands.</summary>
        public void Halt()
        {
            if (!walking) return;
            walking = false;
            pose = "Stand";
            Play("Stand", false, 0.25f);
        }

        // ------------------------------------------------------------------ tricks (B1797)

        PetTricks.Trick act;
        float actAt;
        string body = "";
        Action acted;
        int[][] actParts;

        public bool Acting => act != null;
        /// <summary>Seconds into the trick, or less than 0 while it takes the pose the trick starts from.</summary>
        public float ActTime => act != null ? actAt : -1f;

        /// <summary>Does a trick on the spot: first the pose it starts from, then the trick over it. Calls back when it is over.</summary>
        public bool Act(string trick, string ofBody, Action done = null)
        {
            var t = PetTricks.Find(trick);
            if (moves == null || t == null) return false;
            act = t; body = ofBody; acted = done;
            actAt = -1f;
            actParts = new int[t.tracks.Length][];
            for (int k = 0; k < t.tracks.Length; k++)
            {
                int top = Array.IndexOf(moves.bones, t.tracks[k].part);
                var under = new List<int>();
                for (int i = 0; i < bones.Length && top >= 0; i++)
                    for (int b = i; b >= 0; b = parent[b]) if (b == top) { under.Add(i); break; }
                actParts[k] = under.ToArray();
            }
            if (t.pose != "Walk") Take(t.pose);
            return true;
        }

        /// <summary>Leaves the trick where it is.</summary>
        public void EndAct() { act = null; acted = null; }

        /// <summary>The editor's stills: straight to a moment of a trick.</summary>
        public void SetAct(string trick, string ofBody, float seconds)
        {
            if (!Act(trick, ofBody)) return;
            Set(act.pose, 0f);
            actAt = seconds;
            Sample(); Overlay(); Apply();
            act = null;
        }

        /// <summary>Keeps the trick's time. True when it has just ended.</summary>
        bool ActOn(float dt)
        {
            if (act.pose == "Walk") Walk(moves.WalkPace * 1.1f);
            if (actAt < 0f)
            {
                if (act.pose != "Walk" && !(Settled && pose == act.pose && fade >= 1f)) return false;
                actAt = 0f;
            }
            else actAt += dt;
            return actAt >= act.seconds;
        }

        void ActEnd()
        {
            foreach (var t in act.tracks)
                if (t.part.Length == 0 && t.axis == "go") transform.parent.position += transform.parent.forward * t.At(act.seconds) * moves.length;
            if (act.pose == "Walk") Halt();
            act = null;
            var call = acted; acted = null;
            call?.Invoke();
        }

        /// <summary>Turns the parts the trick turns, on top of the pose. Every turn in now is in the pet's own space, so a part is
        /// turned by turning each bone of it.</summary>
        void Overlay()
        {
            if (act == null || actAt < 0f) return;
            for (int k = 0; k < act.tracks.Length; k++)
            {
                var t = act.tracks[k];
                if (t.part.Length == 0) continue;
                var q = Quaternion.AngleAxis(t.At(actAt), t.axis == "x" ? Vector3.right : t.axis == "y" ? Vector3.up : Vector3.forward);
                foreach (int i in actParts[k]) now[i] = q * now[i];
            }
            foreach (var t in act.tracks)
            {
                if (t.part.Length > 0) continue;
                float a = t.At(actAt);
                if (t.axis == "lift") { hipsNow.y += a * moves.height; continue; }
                if (t.axis == "go") { hipsNow.z += a * moves.length; continue; }
                var q = Quaternion.AngleAxis(a, t.axis == "x" ? Vector3.right : t.axis == "z" ? Vector3.forward : Vector3.up);
                var about = t.axis == "turn" ? Vector3.zero : new Vector3(0f, hipsNow.y, 0f);
                hipsNow = q * (hipsNow - about) + about;
                for (int i = 0; i < now.Length; i++) now[i] = q * now[i];
            }
            hipsNow.y += PetTricks.Rise(act.id, body, actAt);
        }

        /// <summary>Puts it straight into a pose, for pictures and for pets first seen.</summary>
        public void Set(string want, float seconds)
        {
            if (moves == null) return;
            ahead.Clear(); walking = want == "Walk" || want == "Trot" || want == "Run"; pose = walking ? "Stand" : want;
            Play(want, false, 0f);
            at = seconds % clip.Length;
            Sample();
            Apply();
        }

        void LateUpdate()
        {
            if (moves == null || clip == null) return;
            at += Time.deltaTime * rate * (back ? -1f : 1f);
            fade = Mathf.Min(1f, fade + Time.deltaTime / fadeTime);
            if (clip.loop) at = Mathf.Repeat(at, clip.Length);
            else if (back ? at <= 0f : at >= clip.Length)
            {
                at = Mathf.Clamp(at, 0f, clip.Length);
                Sample();
                Next();
            }
            if (act != null && ActOn(Time.deltaTime)) ActEnd();
            if (skin != null && !skin.isVisible) return;            // out of sight: keep time, leave the bones
            Sample();
            Overlay();
            Apply();
        }

        void Sample()
        {
            int n = bones.Length;
            float k = Mathf.Clamp(at * PetMoves.KeysPerSecond, 0f, clip.keys - 1);
            int a = Mathf.Min((int)k, clip.keys - 1), b = Mathf.Min(a + 1, clip.keys - 1);
            float t = k - a, w = fade * fade * (3f - 2f * fade);
            for (int i = 0; i < n; i++)
            {
                var q = Quaternion.SlerpUnclamped(clip.turns[a * n + i], clip.turns[b * n + i], t);
                now[i] = w >= 1f ? q : Quaternion.Slerp(from[i], q, w);
            }
            var h = Vector3.LerpUnclamped(clip.hips[a], clip.hips[b], t);
            hipsNow = w >= 1f ? h : Vector3.Lerp(hipsFrom, h, w);
        }

        void Apply()
        {
            int n = bones.Length;
            for (int i = 0; i < n; i++)
            {
                int p = parent[i];
                var over = p < 0 ? above[i] : now[p] * rest[p];
                bones[i].localRotation = Quaternion.Inverse(over) * (now[i] * rest[i]);
            }
            bones[hips].position = transform.TransformPoint(hipsNow);
        }
    }
}
