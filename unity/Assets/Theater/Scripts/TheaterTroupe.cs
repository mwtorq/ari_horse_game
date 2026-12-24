using System;
using System.Collections;
using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Theater
{
    /// <summary>
    /// The curtain-raiser at the Grand Theater: once you are billed as a featured act or higher, a show (not a
    /// rehearsal, not an encore) opens with the Silverline Ponies, a liberty troupe of two or three ponies with no
    /// handler, who trot in from the wings, circle the stage round the brass marks in their show costumes
    /// (<see cref="TheaterCostume.Dress"/>) for about 25 seconds while the house claps lightly, and trot off
    /// backstage. You wait in the wings meanwhile; then your own act begins as before.
    /// The ponies are copies of herd horses (<see cref="Backlog.HorseDealer.Template"/>), made the way the dealer's
    /// pen makes its horses for sale (<see cref="Economy.RosaPen.MakeDisplay"/>): model, Animator and breed build only,
    /// so they are nobody's horses, write no saves and are gone when the troupe leaves. They are walked along the path
    /// by this script with the trot playing. If anything goes wrong (no herd horse, no marks), the troupe is skipped.
    /// </summary>
    public static class TheaterTroupe
    {
        public const string Name = "the Silverline Ponies";
        public const string CueCard = "In the wings: the Silverline Ponies open the show";
        /// <summary>Featured act or higher (GrandTheater's billing index).</summary>
        public const int MinBilling = 1;
        const float Length = 25f;            // seconds, about
        const float Gap = 3.4f;              // nose to nose along the path
        const string Prefix = "TheaterTroupe_";

        // Ponies first, then any small, light breed, then whatever the herds have.
        static readonly string[] Prefer = { "Connemara", "Welsh Pony", "Shetland Pony", "Haflinger", "Icelandic", "Fjord", "Arabian", "Morgan", "Quarter Horse", "Mustang" };

        /// <summary>True when the stage has what the troupe needs (the center mark).</summary>
        public static bool CanPlay(TheaterStage stage) =>
            stage != null && stage.marks != null && stage.marks.Length > 0 && stage.marks[0] != null;

        /// <summary>Where you wait while the troupe plays: off stage in the wing opposite the troupe's, facing the
        /// stage. (Its yaw in degrees.)</summary>
        public static (Vector3 at, float yaw) Wing(TheaterStage stage)
        {
            Frame(stage, out var c, out var right, out var fwd, out float zMid);
            Vector3 at = c + right * Off(stage, c, right, 12.8f) + fwd * zMid;
            Vector3 look = c - at;
            look.y = 0f;
            return (at, look.sqrMagnitude > 0.01f ? Mathf.Atan2(look.x, look.z) * Mathf.Rad2Deg : 0f);
        }

        /// <summary>Plays the curtain-raiser, then calls <paramref name="onDone"/> (always, also when it fails or is
        /// skipped). <paramref name="clap"/> is the house's applause (0 to 1).</summary>
        public static IEnumerator Play(TheaterStage stage, Action onDone, Action<float> clap = null)
        {
            var made = new List<GameObject>();
            IEnumerator inner = null;
            try { if (CanPlay(stage)) inner = Run(stage, made, clap); }
            catch (Exception e) { Debug.LogWarning("[Theater] troupe skipped: " + e.Message); }
            // Stepped by hand so that an error in any frame ends the troupe instead of the show.
            while (inner != null)
            {
                object step;
                try
                {
                    if (!inner.MoveNext()) break;
                    step = inner.Current;
                }
                catch (Exception e) { Debug.LogWarning("[Theater] troupe stopped: " + e.Message); break; }
                yield return step;
            }
            foreach (var go in made) if (go != null) UnityEngine.Object.Destroy(go);
            try { onDone?.Invoke(); }
            catch (Exception e) { Debug.LogWarning("[Theater] troupe end: " + e.Message); }
        }

        // The stage's own frame: the center mark, its right and forward on the ground, and the depth between center
        // and upstage (where the act starts).
        static void Frame(TheaterStage stage, out Vector3 c, out Vector3 right, out Vector3 fwd, out float zMid)
        {
            var m = stage.marks[0];
            c = m.position;
            right = Vector3.ProjectOnPlane(m.right, Vector3.up).normalized;
            fwd = Vector3.ProjectOnPlane(m.forward, Vector3.up).normalized;
            if (right.sqrMagnitude < 0.5f || fwd.sqrMagnitude < 0.5f) { right = Vector3.right; fwd = Vector3.forward; }
            zMid = 0f;
            if (stage.start != null) zMid = Mathf.Clamp(Vector3.Dot(stage.start.position - c, fwd) * 0.5f, -5f, 5f);
        }

        // How far out to that side (up to the given distance) is still inside the hall.
        static float Off(TheaterStage stage, Vector3 c, Vector3 side, float want)
        {
            for (float d = want; d > 6f; d -= 0.5f)
                if (stage.Inside(c + side * (d + 1f) + Vector3.up)) return d;
            return Mathf.Min(want, 11f);
        }

        static IEnumerator Run(TheaterStage stage, List<GameObject> made, Action<float> clap)
        {
            var src = PickTemplate();
            if (src == null) { Debug.Log("[Theater] troupe skipped: no herd horse to copy"); yield break; }
            int n = 3;
            var horses = new List<(GameObject go, Animator anim, Breeds.HorseBreed build)>();
            for (int i = 0; i < n; i++)
            {
                var go = Copy(src, i, stage);
                if (go == null) continue;
                made.Add(go);
                var anim = go.GetComponentInChildren<Animator>();
                horses.Add((go, anim, go.GetComponent<Breeds.HorseBreed>()));
            }
            if (horses.Count < 2) { Debug.Log("[Theater] troupe skipped: the copies could not be made"); yield break; }

            // The path: in from the far wing, round the marks on a ring (as many laps as fit about 25 s), back out.
            Frame(stage, out var c, out var right, out var fwd, out float zMid);
            float radius = 0f;
            int counted = 0;
            for (int i = 1; i < stage.marks.Length && i < 5; i++)
            {
                if (stage.marks[i] == null) continue;
                Vector3 d = stage.marks[i].position - c;
                d.y = 0f;
                radius += d.magnitude;
                counted++;
            }
            radius = Mathf.Clamp(counted > 0 ? radius / counted * 1.15f : 5f, 3.5f, 8f);
            Vector3 Ring(float a) => c + right * (Mathf.Cos(a) * radius) + fwd * (Mathf.Sin(a) * radius + zMid * 0.3f);
            Vector3 wing = c + right * -Off(stage, c, -right, 15f) + fwd * zMid, gate = Ring(Mathf.PI);
            float circle = 2f * Mathf.PI * radius;
            float pace = src.gaitSpeeds != null && src.gaitSpeeds.Length > 2 ? Mathf.Max(1f, src.gaitSpeeds[2]) : 3.8f;
            float entry = Vector3.Distance(wing, gate);
            int laps = Mathf.Clamp(Mathf.RoundToInt((Length * pace - 2f * entry - Gap * (horses.Count - 1)) / circle), 1, 4);
            var path = new List<Vector3> { wing, gate };
            int steps = 48 * laps;
            for (int s = 1; s <= steps; s++) path.Add(Ring(Mathf.PI - s * (2f * Mathf.PI * laps / steps)));     // round the house's way
            path.Add(wing);
            path.Add(wing + (wing - gate).normalized * 4f);                                                     // on into the backstage dark
            var along = new float[path.Count];
            for (int i = 1; i < path.Count; i++) along[i] = along[i - 1] + Vector3.Distance(path[i - 1], path[i]);
            float total = along[path.Count - 1];
            float speed = Mathf.Clamp((total + Gap * (horses.Count - 1)) / Length, pace * 0.75f, pace * 1.3f);
            float floorY = c.y;

            Vector3 At(float d, out Vector3 dir)
            {
                d = Mathf.Clamp(d, 0f, total);
                int k = 1;
                while (k < path.Count - 1 && along[k] < d) k++;
                float seg = Mathf.Max(0.0001f, along[k] - along[k - 1]);
                dir = path[k] - path[k - 1];
                Vector3 p = Vector3.Lerp(path[k - 1], path[k], (d - along[k - 1]) / seg);
                p.y = floorY;
                return p;
            }

            // Every pony starts in the wing, in line, at the trot.
            for (int i = 0; i < horses.Count; i++)
            {
                var h = horses[i];
                Vector3 p = wing + (wing - gate).normalized * (i * Gap);
                p.y = floorY;
                Vector3 face = gate - wing;
                face.y = 0f;
                h.go.transform.SetPositionAndRotation(p, Quaternion.LookRotation(face.sqrMagnitude > 0.01f ? face : fwd, Vector3.up));
                if (h.anim != null)
                {
                    h.anim.SetFloat("Speed", pace);
                    h.anim.speed = Mathf.Clamp(speed / pace, 0.7f, 1.4f);
                }
            }
            if (clap != null) clap(0.5f);
            float t = 0f, clapAt = Length * 0.5f;
            bool clapped = false;
            float end = (total + Gap * (horses.Count - 1)) / speed + 0.5f;
            while (t < end && t < Length * 2f)
            {
                t += Time.deltaTime;
                if (!clapped && t >= clapAt) { clapped = true; if (clap != null) clap(0.5f); }    // the house claps lightly again on the second lap
                for (int i = 0; i < horses.Count; i++)
                {
                    var h = horses[i];
                    if (h.go == null) continue;
                    if (h.build != null) h.build.NoteFinal();          // the pose as last frame left it (as RanchHoofIK does)
                    float d = t * speed - i * Gap;
                    Vector3 p;
                    Vector3 dir;
                    if (d < 0f)
                    {
                        // Still in the wing, waiting its turn behind the one ahead.
                        p = wing + (wing - gate).normalized * -d;
                        p.y = floorY;
                        dir = gate - wing;
                    }
                    else p = At(d, out dir);
                    dir.y = 0f;
                    Quaternion want = dir.sqrMagnitude > 0.0001f ? Quaternion.LookRotation(dir, Vector3.up) : h.go.transform.rotation;
                    h.go.transform.SetPositionAndRotation(p, Quaternion.Slerp(h.go.transform.rotation, want, 1f - Mathf.Exp(-8f * Time.deltaTime)));
                }
                yield return null;
            }
        }

        static RanchHorse PickTemplate()
        {
            foreach (var b in Prefer)
            {
                var t = Backlog.HorseDealer.Template(b);
                if (t != null) return t;
            }
            foreach (var b in Breeds.BreedCatalog.All)
            {
                if (b == null) continue;
                var t = Backlog.HorseDealer.Template(b.name);
                if (t != null) return t;
            }
            return null;
        }

        // A copy of a herd horse with its model, Animator and breed build only (as RosaPen.MakeDisplay), dressed in
        // the show costume while it still has its RanchHorse (the costume reads its bones), which is then taken off.
        static GameObject Copy(RanchHorse src, int i, TheaterStage stage)
        {
            var hold = new GameObject(Prefix + "Hold");
            hold.SetActive(false);
            try
            {
                var go = UnityEngine.Object.Instantiate(src.gameObject, stage.transform.position + Vector3.down * 50f, Quaternion.identity, hold.transform);
                go.name = Prefix + "Pony" + (i + 1);
                var h = go.GetComponent<RanchHorse>();
                if (h == null) return null;
                foreach (var r in go.GetComponentsInChildren<Renderer>(true)) r.enabled = true;
                if (h.coatNames != null && h.coatNames.Length > 0) h.coatIndex = Silver(h.coatNames, i);
                h.ApplyCoat();
                h.SetTack(false);                                   // the troupe works at liberty, with no tack
                TheaterCostume.Dress(h);
                TheaterCostume.Forget(h);                           // the pieces stay on the copy and go with it
                // Scripts first (they require the controller and colliders), then the physics and sound parts.
                foreach (var c in go.GetComponentsInChildren<MonoBehaviour>(true))
                    if (c != null && !(c is Breeds.HorseBreed)) UnityEngine.Object.DestroyImmediate(c);
                foreach (var c in go.GetComponentsInChildren<Component>(true))
                {
                    if (c == null || c is Transform || c is Animator || c is Renderer || c is MeshFilter || c is LODGroup || c is Breeds.HorseBreed || c is Rigidbody) continue;
                    UnityEngine.Object.DestroyImmediate(c);
                }
                foreach (var c in go.GetComponentsInChildren<Rigidbody>(true)) UnityEngine.Object.DestroyImmediate(c);
                foreach (var an in go.GetComponentsInChildren<Animator>(true)) { an.enabled = true; an.cullingMode = AnimatorCullingMode.AlwaysAnimate; }
                go.transform.SetParent(stage.transform, true);
                go.SetActive(true);
                return go;
            }
            catch (Exception e)
            {
                Debug.LogWarning("[Theater] troupe pony not made: " + e.Message);
                return null;
            }
            finally { UnityEngine.Object.DestroyImmediate(hold); }
        }

        // A silver troupe: grays and whites first, in turn, else the coats in turn.
        static int Silver(string[] coats, int i)
        {
            var pale = new List<int>();
            for (int k = 0; k < coats.Length; k++)
            {
                string n = (coats[k] ?? "").ToLowerInvariant();
                if (n.Contains("gray") || n.Contains("grey") || n.Contains("white") || n.Contains("silver") || n.Contains("cremello")) pale.Add(k);
            }
            return pale.Count > 0 ? pale[i % pale.Count] : i % coats.Length;
        }
    }
}
