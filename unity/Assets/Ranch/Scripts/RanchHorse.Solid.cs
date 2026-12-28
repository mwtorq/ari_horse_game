using UnityEngine;

namespace Ranch
{
    // The horse as something solid to a person on foot (B1864: "Can partly walk through horse"). Its physics body is one
    // upright capsule around the middle, so the chest, neck, head and rump had nothing to walk against.
    public partial class RanchHorse
    {
        const float TrunkRear = 0.55f, TrunkSide = 0.34f, NeckSide = 0.16f, HeadSide = 0.12f;
        const float PersonTall = 1.9f;
        Transform muzzle;
        bool muzzleLooked;

        /// <summary>The way out, level, for a person standing at this point with this body radius: zero when they are
        /// clear of the trunk, neck and head as the horse holds them now.</summary>
        public Vector3 WayOut(Vector3 feet, float radius)
        {
            Vector3 at = transform.position, ahead = transform.forward;
            float size = Mathf.Max(0.3f, transform.lossyScale.y);
            if (feet.y > at.y + 1.5f * size || feet.y + PersonTall < at.y) return Vector3.zero;     // over it or under it
            Vector3 way = Vector3.zero;
            bool necked = neck != null && neck.Length > 1 && neck[0] != null && neck[neck.Length - 1] != null;
            Vector3 low = necked ? neck[neck.Length - 1].position : at;
            float front = necked ? Mathf.Clamp(Vector3.Dot(low - at, ahead), 0.4f * size, 0.9f * size) : 0.5f * size;
            Deepest(at - ahead * (TrunkRear * size), at + ahead * front, TrunkSide * size + radius, feet, ref way);
            if (!necked) return way;
            Vector3 poll = neck[0].position;
            if (!muzzleLooked)
            {
                muzzleLooked = true;
                foreach (Transform c in neck[0])
                    if (c.name.IndexOf("muzzle", System.StringComparison.OrdinalIgnoreCase) >= 0 || c.name.IndexOf("Head", System.StringComparison.Ordinal) >= 0) { muzzle = c; break; }
            }
            // A head carried higher than the person is walked under.
            float top = feet.y + PersonTall;
            if (Mathf.Min(low.y, poll.y) < top) Deepest(low, poll, NeckSide * size + radius, feet, ref way);
            if (muzzle != null && Mathf.Min(poll.y, muzzle.position.y) < top) Deepest(poll, muzzle.position, HeadSide * size + radius, feet, ref way);
            return way;
        }

        // Keeps the longest way out found so far: from the line between a and b, seen from above, to reach away from it.
        void Deepest(Vector3 a, Vector3 b, float reach, Vector3 feet, ref Vector3 way)
        {
            a.y = b.y = feet.y = 0f;
            Vector3 line = b - a;
            float t = line.sqrMagnitude > 1e-6f ? Mathf.Clamp01(Vector3.Dot(feet - a, line) / line.sqrMagnitude) : 0f;
            Vector3 off = feet - (a + line * t);
            float d = off.magnitude;
            if (d >= reach || reach - d <= way.magnitude) return;
            // Right on the middle line: out to whichever side of the horse is nearer.
            if (d < 0.01f) off = transform.right * (Vector3.Dot(feet - new Vector3(transform.position.x, 0f, transform.position.z), transform.right) < 0f ? -1f : 1f);
            way = off.normalized * (reach - d);
        }

        /// <summary>A person's body and the horse's don't push each other: the physics moved the horse aside when someone
        /// walked into it (B1864). WayOut keeps the person out instead. Asked again and again, because the physics forgets
        /// it each time either body is switched off (riding, stalls).</summary>
        public void NoShove(Collider person)
        {
            if (body == null || person == null || !body.enabled || !person.enabled) return;
            if (!Physics.GetIgnoreCollision(body, person)) Physics.IgnoreCollision(body, person, true);
        }
    }
}
