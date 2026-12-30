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

        /// <summary>Whether the view from `eye` (the camera) reaches a horse, person or thing standing at `feet`, for a name
        /// label, price card or sparkle that floats over it (user, Dec 29, 2026: "Text bleeding through wall at Ethan's",
        /// B1945: a stud's name showed on the wall of the shop next door). Every label drawn over something in the world asks
        /// here first. Two lines, one to its body and one to where the label floats at `top` meters: the label shows while
        /// either is free, so a stall front or a fence in front of a horse does not take its name away, and a wall does.
        /// The last `near` meters are not looked at, which are the thing itself.</summary>
        public static bool Seen(Vector3 eye, Vector3 feet, float top = 2.35f, float near = 1.2f)
        {
            return Open(eye, feet + Vector3.up * Mathf.Min(1.4f, top), near) || Open(eye, feet + Vector3.up * top, near);
        }

        /// <summary>The same for the game's camera; with no camera, nothing is hidden.</summary>
        public static bool Seen(Camera cam, Vector3 feet, float top = 2.35f, float near = 1.2f) => cam == null || Seen(cam.transform.position, feet, top, near);

        static bool Open(Vector3 eye, Vector3 to, float near)
        {
            Vector3 way = to - eye;
            float far = way.magnitude - near;
            return far < 0.15f || Free(eye, way.normalized, far);
        }

        /// <summary>For the build's check: a label behind a wall hides and one in the open shows; what is wrong, or null.</summary>
        public static string SeenTest()
        {
            var at = new Vector3(40000f, 5000f, 40000f);            // far from everything in the world
            Vector3 eye = at + new Vector3(0f, 1.8f, -6f);
            if (!Seen(eye, at)) return "a name label in the open is hidden";
            var wall = GameObject.CreatePrimitive(PrimitiveType.Cube);
            wall.name = "LabelCheckWall";
            wall.transform.position = at + new Vector3(0f, 2f, -3f);
            wall.transform.localScale = new Vector3(8f, 4f, 0.2f);
            Physics.SyncTransforms();
            bool through = Seen(eye, at);
            wall.transform.localScale = new Vector3(8f, 1.2f, 0.2f);  // a stall front: the label over it still shows
            wall.transform.position = at + new Vector3(0f, 0.6f, -3f);
            Physics.SyncTransforms();
            bool overFront = Seen(eye, at);
            Object.DestroyImmediate(wall);
            Physics.SyncTransforms();
            if (through) return "a name label shows through a wall";
            return overFront ? null : "a name label over a stall front is hidden";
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
