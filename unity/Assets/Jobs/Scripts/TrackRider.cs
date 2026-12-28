using System.Collections.Generic;
using UnityEngine;

namespace Jobs
{
    /// <summary>
    /// A borrowed traveler's horse that rides in the player's own tracks, a set way behind, at whatever pace keeps it there,
    /// from a walk to a flat-out gallop: the tour guide's tourists (user, Dec 27, 2026, B1811: "tourists need to ride their
    /// horses faster"; they only ever trotted) and the riding student between her tasks (JobLesson). Riding in the tracks
    /// takes it through doors and gates and around everything the player rode around.
    /// </summary>
    public class TrackRider
    {
        /// <summary>The fastest it rides, m/s: a race rival's top pace, so a galloping guide is kept up with.</summary>
        public const float Top = 14.5f;
        const int Most = 240;                                  // meters of tracks remembered

        public readonly Travelers.TravelerHorse horse;
        readonly float gap, lane;
        readonly List<Vector2> tracks = new List<Vector2>();
        Vector2 lastYou;
        float yourSpeed;

        /// <summary>gap: meters behind the player; lane: meters to the right of the player's tracks (two riders side by side).</summary>
        public TrackRider(Travelers.TravelerHorse horse, float gap, float lane = 0f) { this.horse = horse; this.gap = gap; this.lane = lane; }

        static Vector2 Flat(Vector3 v) => new Vector2(v.x, v.z);

        /// <summary>Forgets the tracks so far (it was moved, or rode something else).</summary>
        public void Clear() { tracks.Clear(); }

        /// <summary>One frame: remembers where the player is and rides on.</summary>
        public void Tick(Vector3 player)
        {
            if (horse == null || Time.deltaTime <= 0f) return;
            Vector2 you = Flat(player), at = Flat(horse.transform.position);
            if (tracks.Count == 0) lastYou = you;
            float moved = Vector2.Distance(you, lastYou);
            // The player was put somewhere else (map travel): those tracks lead nowhere.
            if (moved > 20f) { tracks.Clear(); moved = 0f; }
            lastYou = you;
            yourSpeed = Mathf.Lerp(yourSpeed, moved / Time.deltaTime, 1f - Mathf.Exp(-3f * Time.deltaTime));
            if (tracks.Count == 0 || Vector2.Distance(tracks[tracks.Count - 1], you) >= 1f) tracks.Add(you);
            if (tracks.Count > Most) tracks.RemoveAt(0);

            // Drop the tracks already ridden: everything before the nearest one just ahead.
            int near = 0;
            float best = float.MaxValue;
            for (int i = 0; i < tracks.Count && i < 14; i++)
            {
                float d = (tracks[i] - at).sqrMagnitude;
                if (d < best) { best = d; near = i; }
            }
            if (near > 0) tracks.RemoveRange(0, near);

            float behind = Vector2.Distance(at, tracks[0]) + tracks.Count - 1f;
            float want = Mathf.Clamp(yourSpeed + (behind - gap) * 0.6f, 0f, Top);
            if (Vector2.Distance(at, you) < gap && yourSpeed < 1f || behind < gap - 1f || want < 0.5f) want = 0f;
            int look = Mathf.Clamp(Mathf.RoundToInt(horse.Speed * 0.6f), 2, 8);
            Vector2 aim = tracks[Mathf.Min(look, tracks.Count - 1)];
            if (lane != 0f && tracks.Count > 2)
            {
                int k = Mathf.Min(look, tracks.Count - 1);
                Vector2 way = (tracks[k] - tracks[Mathf.Max(0, k - 2)]).normalized;
                aim += new Vector2(way.y, -way.x) * lane;
            }
            horse.racing = true;
            horse.raceAim = new Vector3(aim.x, 0f, aim.y);
            horse.racePace = Mathf.MoveTowards(horse.racePace, want, (want > horse.racePace ? 3f : 5f) * Time.deltaTime);
        }
    }
}
