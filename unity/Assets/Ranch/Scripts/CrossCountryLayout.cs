using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Where everything on the Cross Country Course stands (user, Dec 26, 2026: "Cross Country Course is just a field?";
    /// B1690). The scene build digs the ground, lays the track and stands the fences from this
    /// (World/Editor/WorldTown.CrossCountry.cs), Tools/world/build_cross_country.py draws the course board from it, and
    /// CrossCountry rides it. World meters; a heading is the way the rider goes, in degrees clockwise from north.
    /// </summary>
    public static class CrossCountryLayout
    {
        public const string Place = "Cross-Country Course", RootName = "CrossCountryCourse";

        public readonly struct Fence
        {
            public readonly string model;
            public readonly Vector2 at;
            public readonly float heading, height, depth;      // height and depth: the solid part a horse meets
            public Fence(string model, float x, float z, float heading, float height, float depth)
            {
                this.model = model; at = new Vector2(x, z); this.heading = heading; this.height = height; this.depth = depth;
            }
            public Vector2 Way => new Vector2(Mathf.Sin(heading * Mathf.Deg2Rad), Mathf.Cos(heading * Mathf.Deg2Rad));
        }

        /// <summary>The fences in riding order. The two ditches lie on a line of the ground's own grid (2.34 m), due east
        /// and west, so the dug ditch has straight sides.</summary>
        public static readonly Fence[] Fences =
        {
            new Fence("XcRollLog", 1566f, -462f, 90f, 0.84f, 0.8f),
            new Fence("XcPalisade", 1626f, -460f, 90f, 0.88f, 0.7f),
            new Fence("XcTable", 1690f, -464f, 100f, 0.92f, 1.2f),
            new Fence("XcCordwood", 1746f, -498f, 155f, 0.95f, 0.8f),
            new Fence("XcTrakehner", 1757f, -560.156f, 180f, 0.86f, 0.5f),
            new Fence("XcCoop", 1735f, -622f, 214f, 0.94f, 1.0f),
            new Fence("XcLogStack", 1682f, -660f, 262f, 0.96f, 0.9f),
            new Fence("XcBrushBox", 1628f, -648f, 300f, 0.9f, 0.8f),
            new Fence("XcWaterLog", 1590f, -580f, 0f, 0.58f, 0.5f),
            new Fence("XcFeeder", 1584f, -528f, 340f, 0.9f, 0.9f),
            new Fence("XcCabin", 1530f, -506f, 268f, 0.98f, 1.1f),
            new Fence("XcOxer", 1468f, -520f, 262f, 0.92f, 0.9f),
            new Fence("XcDitchRails", 1424f, -480.469f, 0f, 0.9f, 0.4f),
            new Fence("XcFlowers", 1482f, -432f, 90f, 0.86f, 1.0f),
        };

        /// <summary>Fences in one round: each round leaves two of them out, never the water, the way out of it or the
        /// last, and the numbers move to match, so no two rounds running are the same (B1581's rule for every event).</summary>
        public const int PerRound = 12;
        public const int Water = 8, Last = 13;

        public static readonly Vector2 StartBox = new Vector2(1532f, -462f), Finish = new Vector2(1528f, -432f);
        public const float StartHeading = 90f, FinishHeading = 90f;
        /// <summary>The pond: a shallow oval the horse canters through, 23 m along the track and 19 m across.</summary>
        public static readonly Vector2 Pond = new Vector2(1590f, -566f);
        public static readonly Vector2 PondHalf = new Vector2(8.6f, 10.6f);
        public const float PondDepth = 0.55f, WaterBelow = 0.2f;
        /// <summary>Where the host waits, beside the way from the start to the finish.</summary>
        public static readonly Vector2 Host = new Vector2(1522f, -447f);
        /// <summary>Where you arrive on foot or horseback, and the way you look: over the start box to the first fences.</summary>
        public static readonly Vector2 Arrive = new Vector2(1507f, -446f);
        public const float ArriveHeading = 97f;

        static List<Vector2> track;
        /// <summary>The way round, a point about every two meters: straight for 14 m either side of each fence, and
        /// smooth turns between.</summary>
        public static List<Vector2> Track
        {
            get
            {
                if (track != null) return track;
                var k = new List<Vector2> { StartBox, StartBox + new Vector2(12f, 0f) };
                foreach (var f in Fences) { k.Add(f.at - f.Way * 14f); k.Add(f.at); k.Add(f.at + f.Way * 14f); }
                k.Add(Finish); k.Add(Finish + new Vector2(16f, 0f));
                var o = new List<Vector2>();
                for (int i = 0; i + 1 < k.Count; i++)
                {
                    Vector2 a = k[i], b = k[i + 1];
                    float d = (b - a).magnitude;
                    // Hermite curve, leaving and arriving along the line through the neighbours
                    Vector2 ta = (b - (i > 0 ? k[i - 1] : a)).normalized * d, tb = ((i + 2 < k.Count ? k[i + 2] : b) - a).normalized * d;
                    int n = Mathf.Max(1, Mathf.CeilToInt(d / 2f));
                    for (int s = 0; s < n; s++)
                    {
                        float t = s / (float)n, t2 = t * t, t3 = t2 * t;
                        o.Add(a * (2f * t3 - 3f * t2 + 1f) + ta * (t3 - 2f * t2 + t) + b * (-2f * t3 + 3f * t2) + tb * (t3 - t2));
                    }
                }
                o.Add(k[k.Count - 1]);
                return track = o;
            }
        }

        public static float TrackLength
        {
            get { float l = 0f; for (int i = 0; i + 1 < Track.Count; i++) l += (Track[i + 1] - Track[i]).magnitude; return l; }
        }
    }
}
