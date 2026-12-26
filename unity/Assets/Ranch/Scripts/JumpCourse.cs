using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The jump ring's course, laid out anew for every round (user, Dec 25, 2026, B1581: "all events should randomize
    /// each time"). The six fences, their number boards and the start and finish flags stand in the scene
    /// (Tools/world/make_world.py, COURSE); this moves them to one of a set of courses. Each was checked as real show
    /// jumping tracks are: fences on straight lines of 18 or 21.6 m (four or five canter strides) or after turns of
    /// 7.5 m or wider, at least 2 m from the rails, and no fence, board or flag in the way of the line you ride.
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
            new[] { 4.77f, -13.35f, 0f, 13.56f, -23.07f, 180f, 4.77f, -2.35f, 0f, 4.77f, 15.65f, 0f, -5.4f, 11.04f, 154.4f, -5.03f, 19.65f, 45.2f, 13.56f, 9.93f, 180f, 13.56f, -8.07f, 180f },
            new[] { 12.8f, -9.62f, 340f, 9.78f, -26.15f, 165.5f, 9.04f, 0.72f, 340f, 2.89f, 17.63f, 340f, -10.13f, 8.54f, 160.1f, -3.9f, 2.04f, 60.1f, 0.62f, 9.28f, 165.5f, 6.03f, -11.63f, 165.5f },
            new[] { 13.14f, -19.06f, 0f, 4.76f, -21.24f, 180f, 13.14f, -8.06f, 0f, 13.14f, 9.94f, 0f, -7.14f, 14.98f, 220.8f, -7.14f, 6.2f, 332.5f, 4.76f, 11.76f, 180f, 4.76f, -6.24f, 180f },
            new[] { 14.06f, 20.87f, 180f, 4.19f, 19.56f, 0f, 14.06f, 9.87f, 180f, 14.06f, -8.13f, 180f, -6.16f, -14.63f, 315f, -5.64f, -5.94f, 208.6f, 4.19f, -13.44f, 0f, 4.19f, 4.56f, 0f },
            new[] { -12.28f, 22.95f, 180f, -3.79f, 23.1f, 0f, -12.28f, 11.95f, 180f, -12.28f, -6.05f, 180f, 6.6f, -17.3f, 40.9f, 4.79f, -1.05f, 163.5f, -3.79f, -9.9f, 0f, -3.79f, 8.1f, 0f },
            new[] { -10.96f, -22.87f, 0f, 9.16f, -19.02f, 180f, -10.96f, -11.87f, 0f, -10.96f, 9.73f, 0f, -2.01f, -5.56f, 197f, -0.24f, 11.8f, 283.2f, 9.16f, 13.98f, 180f, 9.16f, -4.02f, 180f },
            new[] { -12.73f, 22.69f, 180f, 7.69f, 18.64f, 0f, -12.73f, 11.69f, 180f, -12.73f, -9.91f, 180f, -1.64f, 4.29f, 332.7f, -0.3f, -10.27f, 250.3f, 7.69f, -14.36f, 0f, 7.69f, 3.64f, 0f },
            new[] { 11.34f, -15f, 0f, -5.74f, -4.89f, 212.3f, 11.34f, -4f, 0f, 11.34f, 14f, 0f, -13.92f, 13.12f, 180f, -13.92f, -8.48f, 180f, -0.02f, -4.06f, 351.3f, 2.28f, 7.79f, 212.3f },
            new[] { 11.24f, 13.53f, 180f, -7.15f, 5.51f, 328.2f, 11.24f, 2.53f, 180f, 11.24f, -15.47f, 180f, -13.65f, -9.24f, 0f, -13.65f, 12.36f, 0f, -0.83f, 3.93f, 193.9f, 0.77f, -7.24f, 328.2f },
            new[] { -12.23f, 22.03f, 180f, 4.65f, 6.6f, 31.6f, -12.23f, 11.03f, 180f, -12.23f, -6.97f, 180f, 11.67f, -10.04f, 0f, 11.67f, 11.56f, 0f, -1.1f, 5.4f, 169.9f, -3.21f, -6.17f, 31.6f },
            new[] { -0.51f, 2.94f, 21.8f, 10.69f, -25.16f, 180f, 3.57f, 13.16f, 21.8f, 1.74f, -5.26f, 164.6f, -9.32f, -9.44f, 0f, -9.32f, 12.16f, 0f, 10.69f, 7.84f, 180f, 10.69f, -10.16f, 180f },
            new[] { -4.27f, 2.56f, 2.4f, -10.14f, -25.2f, 180f, -3.81f, 13.55f, 2.4f, -0.09f, -9.21f, 192.5f, 13.29f, -9.64f, 0f, 13.29f, 11.96f, 0f, -10.14f, 7.8f, 180f, -10.14f, -10.2f, 180f },
            new[] { -0.25f, -1.28f, 159.7f, 10.04f, 26.92f, 0f, 3.57f, -11.59f, 159.7f, 2.41f, 7.97f, 15.7f, -10.26f, 9.41f, 180f, -10.26f, -12.19f, 180f, 10.04f, -6.08f, 0f, 10.04f, 11.92f, 0f },
        };

        static readonly RanchJump[] fences = new RanchJump[Fences];
        static readonly Transform[] numbers = new Transform[Fences];
        static Transform start, finish;
        static int last = -1;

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
            int pick = Random.Range(0, last < 0 ? Courses.Length : Courses.Length - 1);
            if (last >= 0 && pick >= last) pick++;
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
