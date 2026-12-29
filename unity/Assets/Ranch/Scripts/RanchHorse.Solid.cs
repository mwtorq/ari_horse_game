using UnityEngine;

namespace Ranch
{
    // The horse as something solid to a person on foot (B1864: "Can partly walk through horse"). Its physics body is one
    // upright capsule around the middle, so the chest, neck, head and rump had nothing to walk against.
    public partial class RanchHorse
    {
        const float TrunkRear = 0.58f, TrunkSide = 0.36f, NeckBase = 0.25f, NeckTop = 0.17f, HeadSide = 0.15f;
        const float PersonTall = 2.05f;      // with a hat
        Transform muzzle;
        bool muzzleLooked;
        string solidFor;
        float wideBuild = 1f, neckBuild = 1f;      // a draft horse's barrel and neck are up to half as wide again

        /// <summary>The way out, level, for a person standing at this point with this body radius: zero when they are
        /// clear of the trunk, neck and head as the horse holds them now.</summary>
        public Vector3 WayOut(Vector3 feet, float radius)
        {
            Vector3 at = transform.position, ahead = transform.forward;
            float size = Mathf.Max(0.3f, transform.lossyScale.y);
            if (feet.y > at.y + 1.5f * size || feet.y + PersonTall < at.y) return Vector3.zero;     // over it or under it
            Vector3 way = Vector3.zero;
            // The physics capsule around the middle, with room to spare: touching it is what moved the horse aside.
            if (body != null) Deepest(at, at, body.radius * size + radius + 0.11f, feet, ref way);
            MeasureBuild();
            // The horse stands tilted on a slope, which carries its trunk forward or back over its feet.
            Vector3 rise = model != null ? model.up * (1.1f * size) : Vector3.zero;
            rise.y = 0f;
            Vector3 trunk = at + rise;
            bool necked = neck != null && neck.Length > 1 && neck[0] != null && neck[neck.Length - 1] != null;
            Vector3 low = necked ? neck[neck.Length - 1].position : trunk;
            float front = necked ? Mathf.Clamp(Vector3.Dot(low - trunk, ahead), 0.55f * size, 0.9f * size) : 0.55f * size;
            Deepest(trunk - ahead * (TrunkRear * size), trunk + ahead * front, TrunkSide * wideBuild * size + radius, feet, ref way);
            if (!necked) return way;
            Vector3 poll = neck[0].position;
            if (!muzzleLooked)
            {
                muzzleLooked = true;
                foreach (Transform c in neck[0])
                    if (c.name.IndexOf("muzzle", System.StringComparison.OrdinalIgnoreCase) >= 0 || c.name.IndexOf("Head", System.StringComparison.Ordinal) >= 0) { muzzle = c; break; }
            }
            // The neck narrows from the shoulders to the head.
            const int Parts = 4;
            for (int i = 0; i < Parts; i++)
                Deepest(Vector3.Lerp(low, poll, i / (float)Parts), Vector3.Lerp(low, poll, (i + 1f) / Parts),
                    Mathf.Lerp(NeckBase, NeckTop, (i + 0.5f) / Parts) * neckBuild * size + radius, feet, ref way);
            // Only a muzzle carried higher than the person is walked under.
            if (muzzle != null && Mathf.Min(poll.y, muzzle.position.y) < feet.y + PersonTall) Deepest(poll, muzzle.position, HeadSide * size + radius, feet, ref way);
            return way;
        }

        void MeasureBuild()
        {
            var shape = GetComponent<Breeds.HorseBreed>();
            string name = shape != null ? shape.breed : "";
            if (name == solidFor) return;
            solidFor = name;
            var b = string.IsNullOrEmpty(name) ? null : Breeds.BreedCatalog.Find(name);
            wideBuild = b != null ? Mathf.Max(1f, b.wide * 0.92f) : 1f;
            neckBuild = b != null ? Mathf.Max(1f, b.neck) : 1f;
        }

        static readonly RaycastHit[] under = new RaycastHit[12];

        /// <summary>The ground straight down from a point, looking through people, horses and pets. A horse that took whatever
        /// stood under its chest for the ground reared up as soon as someone walked in there: it leaned back by up to 24
        /// degrees, and its neck went up and away from them (user, Dec 28, 2026: "Can still partly walk through horse
        /// neck/bump it").</summary>
        public static bool GroundBelow(Vector3 from, float reach, out float y)
        {
            y = 0f;
            int n = Physics.RaycastNonAlloc(from, Vector3.down, under, reach, ~0, QueryTriggerInteraction.Ignore);
            float best = float.MaxValue;
            for (int i = 0; i < n; i++)
                if (under[i].distance < best && !Alive(under[i].collider)) { best = under[i].distance; y = under[i].point.y; }
            return best < float.MaxValue;
        }

        /// <summary>Whether this collider is a person's, a horse's or another animal's.</summary>
        internal static bool Alive(Collider c) =>
            c == null || !(c is TerrainCollider) && (c is CharacterController || c.GetComponentInParent<CharacterController>() != null ||
                c.GetComponentInParent<RanchHorse>() != null || c.GetComponentInParent<Animator>() != null);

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
