using System.Collections.Generic;
using UnityEngine;

namespace World
{
    /// <summary>
    /// A fairground ride that turns: the City Wheel and the Carousel (user, Dec 27, 2026, B1816: "can't get tickets to get on Ferris
    /// wheel", "it also doesn't move", "Carousel should also sell tickets and spin and be able to get on"). It turns by itself through
    /// its opening hours. For a rider it comes gently to a stop, with a car of the wheel right at the deck. The wheel's cars always
    /// hang upright; the carousel's horses go up and down their poles in three gangs. Tickets, getting on and off and the rider are in
    /// Ranch.RanchPlayer (RanchPlayer.Ride.cs). The numbers come from Tools/world/build_landmarks.py (landmarks.json "rideFlat")
    /// through WorldTown.AddRide.
    /// </summary>
    [ExecuteAlways, DefaultExecutionOrder(-60)]              // before the player, who goes along with it
    public class WorldRide : MonoBehaviour
    {
        /// <summary>The landmark's model name, whose opening hours it keeps, and what the player reads.</summary>
        public string model, title;
        /// <summary>True for the wheel (it stands up and turns about z), false for the carousel (it lies flat).</summary>
        public bool wheel;
        /// <summary>In this object's own space: what it turns about, the ticket counter's customer side and the boarding place.</summary>
        public Vector3 middle, counter, board;
        public float radius;
        /// <summary>The top of the seat in a car, from the bar the car hangs on.</summary>
        public Vector3 sit;
        /// <summary>The floor under a rider's feet: of a car, from its bar; of the carousel, over the plaza.</summary>
        public float floor;
        /// <summary>Wheel: x is a car's angle round the wheel. Carousel: a saddle, and w the way its horse faces.</summary>
        public Vector4[] seats = new Vector4[0];
        /// <summary>Which of the three gangs of horses each seat goes up and down with.</summary>
        public int[] gang = new int[0];
        /// <summary>The part that turns, then the wheel's cars one by one or the three gangs of horses.</summary>
        public Transform turn;
        public Transform[] parts = new Transform[0];
        /// <summary>How far it has turned, in degrees.</summary>
        public float angle;

        const float Rise = 0.2f;                                    // a horse's way up or down from the middle of its pole
        float speed, stopAt = float.NaN;

        /// <summary>Degrees a second: once round the wheel in 65 seconds, round the carousel in 18.</summary>
        float Most => wheel ? 360f / 65f : 20f;
        float Ease => wheel ? 1.6f : 6f;

        static readonly List<WorldRide> all = new List<WorldRide>();
        void OnEnable() { all.Add(this); Pose(); }
        void OnDisable() { all.Remove(this); speed = 0f; stopAt = float.NaN; }

        /// <summary>True from opening to closing time.</summary>
        public bool Open => Economy.ShopHours.OpensAt(model) < 0f;
        /// <summary>It has come to the stop it was asked for.</summary>
        public bool Standing => !float.IsNaN(stopAt) && speed <= 0f;
        /// <summary>Somebody waits for it or is on it: it runs on past closing time until they are off.</summary>
        [System.NonSerialized] public bool busy;

        /// <summary>The ride whose grounds a spot is on, or null.</summary>
        public static WorldRide Near(Vector3 spot)
        {
            foreach (var r in all)
            {
                if (r == null) continue;
                Vector3 p = r.transform.InverseTransformPoint(spot);
                if (Mathf.Abs(p.x) < 21f && Mathf.Abs(p.z) < 21f && p.y > -2f && p.y < 7f) return r;
            }
            return null;
        }

        public bool AtCounter(Vector3 spot)
        {
            Vector3 p = transform.InverseTransformPoint(spot) - counter;
            return Mathf.Abs(p.y) < 1.2f && p.x * p.x + p.z * p.z < 2.2f * 2.2f;
        }

        /// <summary>Where you get on: the wheel's deck, or anywhere at the carousel's edge and on its floor.</summary>
        public bool AtBoarding(Vector3 spot, float more = 0f)
        {
            Vector3 p = transform.InverseTransformPoint(spot);
            if (p.y < -0.5f || p.y > floor + 1.5f && !wheel || p.y > board.y + 1.5f && wheel) return false;
            if (!wheel) return p.x * p.x + p.z * p.z < (radius + 1.6f + more) * (radius + 1.6f + more);
            p -= board;
            return p.x * p.x + p.z * p.z < (2.6f + more) * (2.6f + more);
        }

        /// <summary>On the carousel's floor, which carries whoever stands there.</summary>
        public bool Carries(Vector3 spot)
        {
            if (wheel) return false;
            Vector3 p = transform.InverseTransformPoint(spot) - middle;
            return p.y > floor - 0.15f && p.y < floor + 2.5f && p.x * p.x + p.z * p.z < (radius - 0.1f) * (radius - 0.1f);
        }

        /// <summary>How far a spot on the floor goes with it from one angle to another.</summary>
        public Vector3 Carried(Vector3 spot, float from, float to)
        {
            Vector3 at = transform.TransformPoint(middle);
            return Quaternion.AngleAxis(from - to, transform.up) * (spot - at) + at - spot;
        }

        /// <summary>Comes to a stop: the wheel with the next car it can still make at the deck (or the one asked for), the carousel
        /// as soon as it can. Returns the car.</summary>
        public int Stop(int car = -1)
        {
            float run = speed * speed / (2f * Ease) + 1f;
            if (!wheel) { stopAt = angle + run; return -1; }
            float least = float.MaxValue;
            int found = 0;
            for (int i = 0; i < seats.Length; i++)
            {
                if (car >= 0 && i != car) continue;
                float to = Mathf.Repeat(270f - seats[i].x - angle - run, 360f) + run;
                if (to < least) { least = to; found = i; }
            }
            stopAt = angle + least;
            return found;
        }

        /// <summary>Off again.</summary>
        public void Go() => stopAt = float.NaN;

        void Update()
        {
            float dt = Time.deltaTime;
            if (!Application.isPlaying || dt <= 0f) return;
            if (!float.IsNaN(stopAt))
            {
                float left = stopAt - angle;
                speed = Mathf.Min(speed + Ease * dt, Most, Mathf.Sqrt(2f * Ease * Mathf.Max(0f, left)) + 0.05f);
                if (left <= speed * dt) { angle = stopAt; speed = 0f; }
            }
            else speed = Mathf.MoveTowards(speed, busy || Open ? Most : 0f, Ease * dt);
            if (speed <= 0f && !Standing) return;
            angle += speed * dt;
            if (angle > 7200f) { angle -= 7200f; if (!float.IsNaN(stopAt)) stopAt -= 7200f; }      // whole turns, and whole ups and downs
            Pose();
        }

        /// <summary>Puts every part where it is at this angle.</summary>
        public void Pose()
        {
            if (turn == null) return;
            if (wheel)
            {
                turn.localRotation = Quaternion.Euler(0f, 0f, angle);
                for (int i = 0; i < parts.Length && i < seats.Length; i++) if (parts[i] != null) parts[i].localPosition = Bar(i);
                return;
            }
            turn.localRotation = Quaternion.Euler(0f, -angle, 0f);
            for (int g = 0; g < parts.Length; g++) if (parts[g] != null) parts[g].localPosition = Vector3.up * Lift(g);
        }

        Vector3 Bar(int i)
        {
            float a = (seats[i].x + angle) * Mathf.Deg2Rad;
            return middle + new Vector3(Mathf.Cos(a), Mathf.Sin(a), 0f) * radius;
        }

        float Lift(int g) => Rise * Mathf.Sin((angle * 5f + g * 120f) * Mathf.Deg2Rad);

        /// <summary>The seat's top, the floor under it and the way a rider faces, now, in the world.</summary>
        public Vector3 Seat(int i, out float floorY, out float yaw)
        {
            if (wheel)
            {
                Vector3 bar = Bar(i);
                floorY = transform.TransformPoint(bar + Vector3.up * floor).y;
                yaw = transform.eulerAngles.y;
                return transform.TransformPoint(bar + sit);
            }
            Vector4 s = seats[i];
            floorY = transform.TransformPoint(Vector3.up * floor).y;
            yaw = transform.eulerAngles.y + s.w - angle;
            return transform.TransformPoint(middle + Quaternion.Euler(0f, -angle, 0f) * new Vector3(s.x, s.y + Lift(gang[i]), s.z));
        }

        /// <summary>The horse nearest a spot.</summary>
        public int Nearest(Vector3 spot)
        {
            int best = 0;
            float near = float.MaxValue;
            for (int i = 0; i < seats.Length; i++)
            {
                Vector3 d = Seat(i, out _, out _) - spot;
                d.y = 0f;
                if (d.sqrMagnitude < near) { near = d.sqrMagnitude; best = i; }
            }
            return best;
        }

        /// <summary>Where you stand when you get off: on the wheel's deck, or on the carousel's floor beside your horse.</summary>
        public Vector3 Off(int i)
        {
            if (wheel) return transform.TransformPoint(board);
            Vector3 at = Seat(i, out float floorY, out float yaw) + Quaternion.Euler(0f, yaw, 0f) * Vector3.left * 0.75f;
            // The outer ring's left side is toward the edge or the middle, whichever way it turns: stay on the floor.
            Vector3 p = transform.InverseTransformPoint(at) - middle;
            float r = new Vector2(p.x, p.z).magnitude;
            if (r > radius - 0.5f) { float k = (radius - 0.5f) / r; at = transform.TransformPoint(middle + new Vector3(p.x * k, 0f, p.z * k)); }
            at.y = floorY;
            return at;
        }
    }
}
