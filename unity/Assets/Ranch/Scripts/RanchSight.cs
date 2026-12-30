using UnityEngine;

namespace Ranch
{
    /// <summary>Whether a wall stands between you and something you could use. Buttons went by distance alone, so you could
    /// talk to Mark from the alley behind the shop, and sit down inside a store from out on the street (user, Dec 29, 2026,
    /// B1906, B1907). Everything that shows a button for a thing near you asks here first. The lines run at eye height:
    /// counters, chairs and stall fronts are below them, and people, horses and pets don't count.</summary>
    public static class RanchSight
    {
        const float Eyes = 1.55f;
        static readonly RaycastHit[] between = new RaycastHit[24];

        /// <summary>No wall between someone standing at `feet` and the floor spot `at`. `near` meters short of it are not looked
        /// at, for a thing that hangs on a wall or stands in a frame of its own.</summary>
        public static bool Clear(Vector3 feet, Vector3 at, float near = 0f, float height = Eyes)
        {
            Vector3 eyes = feet + Vector3.up * height, way = at + Vector3.up * height - eyes;
            var flat = new Vector3(way.x, 0f, way.z);
            float far = way.magnitude - near;
            if (far < 0.15f || flat.sqrMagnitude < 0.0225f) return true;
            way.Normalize();
            // Three lines side by side, so a post or a lamp in the way is not a wall. They start inside your own body's width.
            Vector3 side = Vector3.Cross(Vector3.up, flat.normalized) * 0.18f;
            for (int k = -1; k <= 1; k++)
                if (Free(eyes + side * k, way, far)) return true;
            return false;
        }

        static bool Free(Vector3 from, Vector3 way, float far)
        {
            int n = Physics.RaycastNonAlloc(from, way, between, far, ~0, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++) if (!RanchHorse.Alive(between[i].collider)) return false;
            return true;
        }

        /// <summary>Whether you can talk to someone from where you stand. A clerk who faces you through a ticket window can
        /// hear you too.</summary>
        public static bool Person(Vector3 feet, Transform who)
        {
            Vector3 to = feet - who.position;
            to.y = 0f;
            if (to.sqrMagnitude > 0.01f && who.TryGetComponent(out People.PersonWander w) && w.Facing(out Vector3 front) &&
                Vector3.Dot(front, to.normalized) > 0.7f) return true;
            return Clear(feet, who.position);
        }
    }
}
