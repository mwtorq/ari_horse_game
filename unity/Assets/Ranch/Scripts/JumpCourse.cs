using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The jump ring's course, laid out anew for every round (user, Dec 25, 2026, B1581: "all events should randomize
    /// each time"). The six fences, their number boards and the start and finish flags stand in the scene
    /// (Tools/world/make_world.py, COURSE); this moves them to one of a set of courses, all built the way a real course is
    /// (user, Dec 27, 2026: "jumping fences are not logically positioned", B1578): the six fences stand in three straight
    /// lines of two, each line 18 or 21.6 m long (four or five canter strides), down the long sides of the ring and across
    /// its diagonals, with one wide turn round each end of the ring between them. Tools/world/jump_courses.py draws them
    /// and checks them: turns of 11 m or wider, 2 m or more from the rails, and no fence, board or flag in the way.
    /// </summary>
    public static class JumpCourse
    {
        public const int Fences = 6;
        // The middle of the ring; every course is meters east and north of it.
        static readonly Vector2 Middle = new Vector2(630f, -47f);

        // Start x, z, heading; finish x, z, heading; then each fence in order. Headings are the way the rider goes,
        // in degrees clockwise from north.
        static readonly float[][] Courses =
        {
            new[] { 13.5f, -22f, 0f, -9.03f, 15.36f, 329f, 13.5f, -9f, 0f, 13.5f, 9f, 0f, -13.5f, 10.8f, 180f, -13.5f, -10.8f, 180f, 5.14f, -8.21f, 329f, -4.14f, 7.21f, 329f },
            new[] { -13.5f, -22f, 0f, 9.03f, 15.36f, 31f, -13.5f, -9f, 0f, -13.5f, 9f, 0f, 13.5f, 10.8f, 180f, 13.5f, -10.8f, 180f, -5.14f, -8.21f, 31f, 4.14f, 7.21f, 31f },
            new[] { 13.5f, 22f, 180f, -9.03f, -15.36f, 211f, 13.5f, 9f, 180f, 13.5f, -9f, 180f, -13.5f, -10.8f, 0f, -13.5f, 10.8f, 0f, 5.14f, 8.21f, 211f, -4.14f, -7.21f, 211f },
            new[] { -13.5f, 22f, 180f, 9.03f, -15.36f, 149f, -13.5f, 9f, 180f, -13.5f, -9f, 180f, 13.5f, -10.8f, 0f, 13.5f, 10.8f, 0f, -5.14f, 8.21f, 149f, 4.14f, -7.21f, 149f },
            new[] { 13.5f, -23.8f, 0f, -9.03f, 15.36f, 329f, 13.5f, -10.8f, 0f, 13.5f, 10.8f, 0f, -13.5f, 9f, 180f, -13.5f, -9f, 180f, 5.14f, -8.21f, 329f, -4.14f, 7.21f, 329f },
            new[] { -13.5f, -23.8f, 0f, 9.03f, 15.36f, 31f, -13.5f, -10.8f, 0f, -13.5f, 10.8f, 0f, 13.5f, 9f, 180f, 13.5f, -9f, 180f, -5.14f, -8.21f, 31f, 4.14f, 7.21f, 31f },
            new[] { 13.5f, 23.8f, 180f, -9.03f, -15.36f, 211f, 13.5f, 10.8f, 180f, 13.5f, -10.8f, 180f, -13.5f, -9f, 0f, -13.5f, 9f, 0f, 5.14f, 8.21f, 211f, -4.14f, -7.21f, 211f },
            new[] { -13.5f, 23.8f, 180f, 9.03f, -15.36f, 149f, -13.5f, 10.8f, 180f, -13.5f, -10.8f, 180f, 13.5f, -9f, 0f, 13.5f, 9f, 0f, -5.14f, 8.21f, 149f, 4.14f, -7.21f, 149f },
            new[] { 14f, -22f, 0f, -14f, 21.8f, 0f, 14f, -9f, 0f, 14f, 9f, 0f, -4.77f, 7.63f, 148f, 4.77f, -7.63f, 148f, -14f, -10.8f, 0f, -14f, 10.8f, 0f },
            new[] { -14f, -22f, 0f, 14f, 21.8f, 0f, -14f, -9f, 0f, -14f, 9f, 0f, 4.77f, 7.63f, 212f, -4.77f, -7.63f, 212f, 14f, -10.8f, 0f, 14f, 10.8f, 0f },
            new[] { 14f, 22f, 180f, -14f, -21.8f, 180f, 14f, 9f, 180f, 14f, -9f, 180f, -4.77f, -7.63f, 32f, 4.77f, 7.63f, 32f, -14f, 10.8f, 180f, -14f, -10.8f, 180f },
            new[] { -14f, 22f, 180f, 14f, -21.8f, 180f, -14f, 9f, 180f, -14f, -9f, 180f, 4.77f, -7.63f, 328f, -4.77f, 7.63f, 328f, 14f, 10.8f, 180f, 14f, -10.8f, 180f },
            new[] { 14f, -23.8f, 0f, -14f, 20f, 0f, 14f, -10.8f, 0f, 14f, 10.8f, 0f, -4.77f, 7.63f, 148f, 4.77f, -7.63f, 148f, -14f, -9f, 0f, -14f, 9f, 0f },
            new[] { -14f, -23.8f, 0f, 14f, 20f, 0f, -14f, -10.8f, 0f, -14f, 10.8f, 0f, 4.77f, 7.63f, 212f, -4.77f, -7.63f, 212f, 14f, -9f, 0f, 14f, 9f, 0f },
            new[] { 14f, 23.8f, 180f, -14f, -20f, 180f, 14f, 10.8f, 180f, 14f, -10.8f, 180f, -4.77f, -7.63f, 32f, 4.77f, 7.63f, 32f, -14f, 9f, 180f, -14f, -9f, 180f },
            new[] { -14f, 23.8f, 180f, 14f, -20f, 180f, -14f, 10.8f, 180f, -14f, -10.8f, 180f, 4.77f, -7.63f, 328f, -4.77f, 7.63f, 328f, 14f, 9f, 180f, 14f, -9f, 180f },
            new[] { -9f, -17.32f, 30f, -8.5f, 16.45f, 330f, -3.5f, -7.79f, 30f, 5.5f, 7.79f, 30f, -15f, 10.8f, 180f, -15f, -10.8f, 180f, 5.5f, -7.79f, 330f, -3.5f, 7.79f, 330f },
            new[] { 9f, -17.32f, 330f, 8.5f, 16.45f, 30f, 3.5f, -7.79f, 330f, -5.5f, 7.79f, 330f, 15f, 10.8f, 180f, 15f, -10.8f, 180f, -5.5f, -7.79f, 30f, 3.5f, 7.79f, 30f },
            new[] { -9f, 17.32f, 150f, -8.5f, -16.45f, 210f, -3.5f, 7.79f, 150f, 5.5f, -7.79f, 150f, -15f, -10.8f, 0f, -15f, 10.8f, 0f, 5.5f, 7.79f, 210f, -3.5f, -7.79f, 210f },
            new[] { 9f, 17.32f, 210f, 8.5f, -16.45f, 150f, 3.5f, 7.79f, 210f, -5.5f, -7.79f, 210f, 15f, -10.8f, 0f, 15f, 10.8f, 0f, -5.5f, 7.79f, 150f, 3.5f, -7.79f, 150f },
        };

        static readonly RanchJump[] fences = new RanchJump[Fences];
        static readonly Transform[] numbers = new Transform[Fences];
        static Transform start, finish;
        static int last;           // course 0 stands in the scene

        static bool Find()
        {
            if (fences[0] != null) return true;
            for (int i = 0; i < Fences; i++)
            {
                var n = GameObject.Find("JumpNumber" + (i + 1));
                if (n == null) return false;
                numbers[i] = n.transform;
            }
            var s = GameObject.Find("JumpStart");
            var f = GameObject.Find("JumpFinish");
            if (s == null || f == null) return false;
            start = s.transform;
            finish = f.transform;
            // A fence is the jump beside its number board (3 m to its left).
            var all = Object.FindObjectsByType<RanchJump>(FindObjectsSortMode.None);
            for (int i = 0; i < Fences; i++)
            {
                float best = 5f;
                RanchJump pick = null;
                foreach (var j in all)
                {
                    float d = Vector3.Distance(j.transform.position, numbers[i].position);
                    if (d < best) { best = d; pick = j; }
                }
                if (pick == null) { fences[0] = null; return false; }
                fences[i] = pick;
            }
            return true;
        }

        /// <summary>Lays out a course, never the same one twice running, with every fence at its own height.
        /// Returns false when the ring's fences are not in the scene.</summary>
        public static bool Lay()
        {
            int pick = Random.Range(0, Courses.Length - 1);
            if (pick >= last) pick++;
            if (!Lay(pick)) return false;
            last = pick;
            return true;
        }

        /// <summary>Lays out one course by its number (the build's stills show a few).</summary>
        public static bool Lay(int pick)
        {
            if (!Find()) return false;
            float[] c = Courses[pick];
            Stand(start, c[0], c[1], c[2], 0f, 0f);
            Stand(finish, c[3], c[4], c[5], 0f, 0f);
            // Fences grow with the rider: about 0.85 of full height for a new rider, a little over it from level 10.
            float height = Mathf.Lerp(0.85f, 1.02f, Mathf.InverseLerp(1f, 10f, RanchWallet.Level));
            for (int i = 0; i < Fences; i++)
            {
                float x = c[6 + i * 3], z = c[7 + i * 3], h = c[8 + i * 3];
                fences[i].MoveTo(new Vector3(Middle.x + x, fences[i].transform.position.y, Middle.y + z), Quaternion.Euler(0f, h + 180f, 0f),
                    height + Random.Range(-0.06f, 0.06f));
                Stand(numbers[i], x, z, h, 3f, -0.7f);         // at the rider's right, a little before the fence
            }
            Physics.SyncTransforms();
            return true;
        }

        /// <summary>Where a round starts: on the starting line, the horse's nose at the flags, facing fence 1.</summary>
        public static bool StartSpot(out Vector2 spot, out float yaw)
        {
            spot = Middle;
            yaw = 0f;
            if (start == null) return false;
            Vector3 way = -start.forward, at = start.position - way * 1.6f;
            spot = new Vector2(at.x, at.z);
            yaw = Mathf.Atan2(way.x, way.z) * Mathf.Rad2Deg;
            return true;
        }

        static void Stand(Transform t, float x, float z, float heading, float right, float ahead)
        {
            float a = heading * Mathf.Deg2Rad, s = Mathf.Sin(a), c = Mathf.Cos(a);
            t.SetPositionAndRotation(new Vector3(Middle.x + x + right * c + ahead * s, t.position.y, Middle.y + z - right * s + ahead * c),
                Quaternion.Euler(0f, heading + 180f, 0f));
        }

        /// <summary>The number of a fence, from 0, or -1 for a jump that is not on the course.</summary>
        public static int IndexOf(RanchJump j)
        {
            for (int i = 0; i < Fences; i++) if (j != null && fences[i] == j) return i;
            return -1;
        }

        /// <summary>Meters past the finish flags (negative before them), or a big negative number when not between them.</summary>
        public static float PastFinish(Vector3 at)
        {
            if (finish == null) return -100f;
            Vector3 d = at - finish.position, way = -finish.forward;
            d.y = 0f;
            float along = Vector3.Dot(d, way), side = (d - way * along).magnitude;
            return side < 4.5f ? along : -100f;
        }
    }
}
