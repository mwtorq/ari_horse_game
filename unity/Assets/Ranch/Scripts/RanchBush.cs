using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A bush you can push through (B1926; user, Dec 29, 2026: "Should be able to go through a bush but more realistically than
    /// this"). Its sprays of leaves part around your body (or your horse's) and swing back behind you with a rustle, lower ones
    /// less than upper ones, since they are held by their stems. Leaves between the camera and you move aside as well, so a bush
    /// never fills the screen. Pushing through slows you (RanchPlayer asks Drag). The work is done only for the bush you are in:
    /// it takes its own copy of the mesh then and gives it back once the leaves hang still again.
    /// </summary>
    public class RanchBush : MonoBehaviour
    {
        static readonly List<RanchBush> all = new List<RanchBush>();

        /// <summary>How fast you can walk here: slower in the thick of a bush.</summary>
        public static float Drag(Vector3 feet)
        {
            for (int i = 0; i < all.Count; i++)
            {
                var b = all[i];
                Vector3 d = feet - b.transform.position;
                if (d.y < -1f || d.y > b.tall) continue;
                d.y = 0f;
                float r = b.reach * 0.8f;
                if (d.sqrMagnitude < r * r) return Mathf.Lerp(0.55f, 1f, d.magnitude / r * 0.6f);
            }
            return 1f;
        }

        MeshFilter filter;
        Mesh shared, own;
        float reach = 1f, tall = 1.3f;
        bool measured, live, unreadable;

        // Sprays of leaves (cards) move in one piece; a bigger piece (the dark heart of the bush) gives way point by point.
        Vector3[] rest, now;
        int[] pieceOf;
        Vector3[] pieceAt, pieceOff, pieceVel;
        bool[] pieceBig;
        Vector3[] pointOff, pointVel;
        Vector3 lastBody;
        float nextRustle;

        void OnEnable()
        {
            all.Add(this);
            if (!measured) Measure();
        }

        void OnDisable()
        {
            all.Remove(this);
            Sleep();
        }

        void Measure()
        {
            measured = true;
            filter = GetComponentInChildren<MeshFilter>();
            if (filter == null || filter.sharedMesh == null) { unreadable = true; return; }
            shared = filter.sharedMesh;
            var b = shared.bounds;
            float s = filter.transform.lossyScale.x;
            reach = Mathf.Max(b.extents.x, b.extents.z) * s;
            tall = b.max.y * s + 0.3f;
        }

        void Update()
        {
            if (unreadable) return;
            var player = RanchPlayer.Now;
            var cam = Camera.main;
            if (player == null || cam == null) return;
            bool riding = player.Riding && player.Mount != null;
            Vector3 body = riding ? player.Mount.transform.position : player.transform.position;
            float girth = riding ? 0.85f : 0.42f, height = riding ? 2.5f : 1.8f;
            Vector3 center = transform.position;
            Vector3 flat = body - center; flat.y = 0f;
            bool inside = flat.magnitude < reach + girth && body.y > center.y - 1.2f && body.y < center.y + tall;
            Vector3 eye = cam.transform.position;
            bool eyeIn = (new Vector3(eye.x - center.x, 0f, eye.z - center.z)).magnitude < reach * 1.05f && eye.y > center.y - 0.2f && eye.y < center.y + tall + 0.3f;
            if (!inside && !eyeIn && !live) return;
            if (!live && !Wake()) return;

            float dt = Mathf.Min(Time.deltaTime, 1f / 30f);
            var t = filter.transform;
            float scale = Mathf.Max(0.01f, t.lossyScale.x);
            Vector3 chest = body + Vector3.up * (riding ? 1.9f : 1.25f);
            float baseY = center.y;
            float stir = 0f;

            Vector3 Want(Vector3 local)
            {
                Vector3 c = t.TransformPoint(local);
                Vector3 push = Vector3.zero;
                if (inside)
                {
                    Vector3 h = c - body; h.y = 0f;
                    float d = h.magnitude;
                    if (d < girth && c.y > body.y - 0.1f && c.y < body.y + height + 0.2f)
                    {
                        Vector3 dir = d > 0.02f ? h / d : t.right;
                        push += dir * (girth - d) * 0.95f + Vector3.down * (girth - d) * 0.2f;
                    }
                }
                if (inside || eyeIn)
                {
                    // Out of the line from the camera to you: wider at the camera, where a leaf would cover the whole view.
                    Vector3 line = chest - eye;
                    float along = Mathf.Clamp01(Vector3.Dot(c - eye, line) / Mathf.Max(0.01f, line.sqrMagnitude));
                    Vector3 off = c - (eye + line * along);
                    float room = Mathf.Lerp(0.6f, 0.34f, along), d = off.magnitude;
                    if (d < room) push += (d > 0.02f ? off / d : cam.transform.right) * (room - d);
                }
                // Held by its stem: nothing moves at the ground, everything from knee height up.
                float hold = Mathf.Clamp01((c.y - baseY - 0.08f * scale) / (0.45f * scale));
                return t.InverseTransformVector(push * hold);
            }

            void Swing(ref Vector3 off, ref Vector3 vel, Vector3 want)
            {
                vel += ((want - off) * 110f - vel * 9f) * dt;
                off += vel * dt;
                stir = Mathf.Max(stir, Mathf.Max(vel.sqrMagnitude * 0.01f, off.sqrMagnitude));
            }

            for (int p = 0; p < pieceAt.Length; p++)
                if (!pieceBig[p]) Swing(ref pieceOff[p], ref pieceVel[p], Want(pieceAt[p]));
            for (int i = 0; i < rest.Length; i++)
            {
                int p = pieceOf[i];
                if (pieceBig[p]) { Swing(ref pointOff[i], ref pointVel[i], Want(rest[i])); now[i] = rest[i] + pointOff[i]; }
                else now[i] = rest[i] + pieceOff[p];
            }
            own.vertices = now;

            // Leaves brushing past: a soft rustle while you move through.
            float moved = (body - lastBody).magnitude / Mathf.Max(dt, 0.001f);
            lastBody = body;
            if (inside && flat.magnitude < reach && moved > 0.4f && Time.time >= nextRustle)
            {
                nextRustle = Time.time + Mathf.Lerp(0.42f, 0.2f, Mathf.Clamp01(moved / 6f));
                GameSound.SoundOut.Play(GameSound.SoundBank.Pick("Foot/Grass/walk"), body + Vector3.up * 0.9f, GameSound.Bus.Footsteps, 0.5f, 0.18f, 0.2f, 1.5f, 25f, 1.25f);
            }
            if (!inside && !eyeIn && stir < 1e-6f) Sleep();
        }

        bool Wake()
        {
            if (!shared.isReadable) { unreadable = true; return false; }
            if (rest == null) Pieces();
            own = Instantiate(shared);
            own.MarkDynamic();
            var b = own.bounds; b.Expand(1.4f); own.bounds = b;
            filter.sharedMesh = own;
            for (int i = 0; i < pieceOff.Length; i++) pieceOff[i] = pieceVel[i] = Vector3.zero;
            for (int i = 0; i < pointOff.Length; i++) pointOff[i] = pointVel[i] = Vector3.zero;
            live = true;
            return true;
        }

        void Sleep()
        {
            if (!live) return;
            live = false;
            if (filter != null) filter.sharedMesh = shared;
            if (own != null) Destroy(own);
            own = null;
        }

        /// <summary>Which points hang together (joined by triangles), and where each such piece sits.</summary>
        void Pieces()
        {
            rest = shared.vertices;
            now = new Vector3[rest.Length];
            var up = new int[rest.Length];
            for (int i = 0; i < up.Length; i++) up[i] = i;
            int Top(int i) { while (up[i] != i) i = up[i] = up[up[i]]; return i; }
            var tris = shared.triangles;
            for (int k = 0; k < tris.Length; k += 3)
            {
                int a = Top(tris[k]), b = Top(tris[k + 1]), c = Top(tris[k + 2]);
                up[b] = a; up[Top(c)] = a;
            }
            var number = new Dictionary<int, int>();
            pieceOf = new int[rest.Length];
            var sum = new List<Vector3>();
            var count = new List<int>();
            for (int i = 0; i < rest.Length; i++)
            {
                int top = Top(i);
                if (!number.TryGetValue(top, out int p)) { number[top] = p = sum.Count; sum.Add(Vector3.zero); count.Add(0); }
                pieceOf[i] = p;
                sum[p] += rest[i];
                count[p]++;
            }
            pieceAt = new Vector3[sum.Count];
            pieceOff = new Vector3[sum.Count];
            pieceVel = new Vector3[sum.Count];
            pieceBig = new bool[sum.Count];
            for (int p = 0; p < sum.Count; p++) { pieceAt[p] = sum[p] / count[p]; pieceBig[p] = count[p] > 8; }
            pointOff = new Vector3[rest.Length];
            pointVel = new Vector3[rest.Length];
        }
    }
}
