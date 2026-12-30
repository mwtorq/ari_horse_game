using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>Swings a gate open on its hinge post when the player walks or rides up, and shut behind them. It swings away from
    /// whoever comes, is solid shut, swinging and open, and waits for anyone in its way (B1868).
    /// Stall gates also open for a loose horse (anyHorse), well before it gets there, and fold back flat against the boards
    /// beside them, clear of a horse that turns in or out.</summary>
    public class RanchGate : MonoBehaviour
    {
        public float openAngle = 85f;
        public float openDistance = 4.5f;
        public float closeDistance = 7.5f;
        public float swingsPerSecond = 0.9f;
        public Vector3 midpoint;
        public bool anyHorse;
        [Tooltip("Also opens for a horse walking itself to or from its stall, but not for one grazing beside it (B1902).")]
        public bool stabling;
        [Tooltip("One leaf of a shop's double door (B1910): opens for someone who walks up to the doorway or stands in it, not for one passing by.")]
        public bool shopDoor;
        [Tooltip("For a shop door: the way out to the street, level.")]
        public Vector3 street;
        [Tooltip("For a shop door: stays shut for a rider (the clock tower, B1912).")]
        public bool onFoot;

        const float FoldBack = 180f, Offset = 0.09f;      // the strap hinges carry a folded leaf clear of the post
        const float HorseSees = 5f;                       // how far along its way a horse's gate opens for it

        static readonly List<RanchGate> all = new List<RanchGate>();
        static readonly Collider[] near = new Collider[24];

        Quaternion closed;
        Vector3 shutAt, along, inward;                    // in the parent's space: the hinge, along the shut leaf, the side openAngle swings to
        BoxCollider leaf;
        Transform player;
        RanchHorse[] horses;
        int roster = -1;
        bool open, seen;
        float amount, way = 1f, reach;                    // way: 1 swings to the openAngle side, -1 to the other
        Vector3 playerWas;
        float petWait;
        const float PetPatience = 1.5f;                   // a pet that stays in the way is passed over in the end, or you would be shut in

        void OnEnable() { all.Add(this); }
        void OnDisable()
        {
            all.Remove(this);
            if (!shopDoor || leaf == null) return;               // taken away for the shut door, or out of sight: shut when it comes back
            amount = 0f; open = false; seen = false;
            transform.localPosition = shutAt;
            transform.localRotation = closed;
        }

        void Start()
        {
            closed = transform.localRotation;
            shutAt = transform.localPosition;
            leaf = GetComponent<BoxCollider>();
            Vector3 mid = transform.parent != null ? transform.parent.InverseTransformPoint(midpoint) : midpoint;
            along = mid - shutAt;
            along.y = 0f;
            along = along.normalized;
            inward = Quaternion.Euler(0f, Mathf.Sign(openAngle) * 90f, 0f) * along;
            reach = Mathf.Abs(openAngle);
            if (Camera.main != null) player = Camera.main.transform;
        }

        /// <summary>Whether a horse walking itself to or from a stall has to wait for this frame: its gate is close ahead and not
        /// open yet.</summary>
        public static bool Holds(RanchHorse horse)
        {
            foreach (var g in all)
            {
                if ((!g.anyHorse && !g.stabling) || g.amount > 0.8f) continue;
                float d = Level(g.midpoint - horse.transform.position).magnitude;
                if (d < (g.stabling ? 4.2f : 2.3f) && d > 0.7f && horse.WayGoesBy(g.midpoint, g.stabling ? 4.6f : 2.6f)) return true;
            }
            return false;
        }

        static Vector3 Level(Vector3 v) { v.y = 0f; return v; }

        void Update()
        {
            if (player == null) return;
            Vector3 you = RanchPlayer.HeadOr(player.position);      // you, not the camera behind you (B1526)
            Vector3 pace = seen && Time.deltaTime > 0f ? Level(you - playerWas) / Time.deltaTime : Vector3.zero;
            playerWas = you;
            seen = true;
            Vector3 opener = you;
            float d = Level(you - midpoint).magnitude;
            bool coming = Coming(you, Vector3.ClampMagnitude(pace, 12f)), routed = false, ridden = false;
            // A ridden horse opens the gate too; the camera trails well behind it.
            if (horses == null || roster != RanchHorse.Roster) { roster = RanchHorse.Roster; horses = FindObjectsByType<RanchHorse>(FindObjectsSortMode.None); }
            foreach (var h in horses)
            {
                if (h == null || !h.isActiveAndEnabled || (!h.Ridden && !anyHorse && !(stabling && h.Stabling))) continue;
                Vector3 at = h.transform.position;
                ridden |= h.Ridden;
                float dh = Level(at + (h.Ridden ? h.transform.forward * 1.2f : Vector3.zero) - midpoint).magnitude;
                if (dh > 40f) continue;
                if ((anyHorse || stabling) && h.Stabling)
                {
                    if (h.WayGoesBy(midpoint, anyHorse ? HorseSees : HorseSees + 3f)) { routed = coming = true; opener = at; }
                }
                else if (h.Ridden) { if (Coming(at, h.transform.forward * h.Speed)) { coming = true; opener = at; } }
                else if (h.InStall && h.Leader == null && h.Speed < 0.1f) continue;      // one at rest in its stall
                if (h.Stabling && !anyHorse) continue;            // on its way somewhere else, or already through
                if (dh < d) { d = dh; if (!routed) opener = at; }
            }
            if (onFoot && ridden) open = false;
            else if (shopDoor) open = AtDoor(opener, open ? 0.6f : 0f) || opener == you && AtDoor(you + Vector3.ClampMagnitude(pace, 6f) * 0.25f, 0f) || open && PetAtDoor();
            else if (d < openDistance || coming) open = true;
            else if (d > closeDistance) open = false;

            if (amount <= 0f && open && !PickSide(opener, routed)) return;
            float next = Mathf.MoveTowards(amount, open ? 1f : 0f, swingsPerSecond * (Swing() > 100f ? 0.75f : 1f) * Time.deltaTime);
            if (next == amount) return;
            // Someone is in the way of the leaf: it waits for them.
            float ahead = Mathf.Clamp01(next + Mathf.Sign(next - amount) * 0.03f);
            float to = Eased(ahead) * Swing();
            if (InTheWay(to)) return;
            if (!PetInTheWay(to)) petWait = 0f;
            else if ((petWait += Time.deltaTime) < PetPatience) return;
            amount = next;
            Pose(Eased(amount) * Swing(), out Vector3 p, out Quaternion r);
            transform.localPosition = p;
            transform.localRotation = r;
        }

        /// <summary>In the doorway or straight in front of it, on either side (B1910).</summary>
        bool AtDoor(Vector3 at, float more)
        {
            if (Mathf.Abs(at.y - midpoint.y) > 3.2f) return false;                 // on a floor above it
            Vector3 off = Level(at - midpoint);
            float into = Mathf.Abs(Vector3.Dot(off, street)), across = Mathf.Abs(Vector3.Dot(off, Vector3.Cross(Vector3.up, street)));
            return into < openDistance + more && across < 0.95f + into * 0.35f + more * 0.5f;
        }

        /// <summary>One of your pets is on its way through behind you.</summary>
        bool PetAtDoor()
        {
            foreach (var pet in Pets.PetActor.Out)
                if (pet != null && Level(pet.transform.position - midpoint).sqrMagnitude < 1.7f * 1.7f && Level(midpoint - playerWas).sqrMagnitude < 64f) return true;
            return false;
        }

        static float Eased(float t) => t * t * (3f - 2f * t);
        float Swing() => way < 0f && anyHorse ? FoldBack : reach;

        /// <summary>Whether someone at this pace is headed through the gate and will be there before it has swung.</summary>
        bool Coming(Vector3 from, Vector3 pace)
        {
            float speed = pace.magnitude;
            if (speed < 0.5f) return false;
            Vector3 to = Level(midpoint - from), dir = Level(pace) / speed;
            float ahead = Vector3.Dot(to, dir);
            if (ahead <= 0f || ahead > 0.8f + speed * (1.3f / Mathf.Max(0.5f, swingsPerSecond))) return false;
            return (to - dir * ahead).magnitude < (anyHorse ? 0.8f : 2f);
        }

        /// <summary>Away from whoever comes, if that way is free, else the other way. For a horse walking itself in or out, back
        /// against the boards first: it turns inside the stall. False while neither way is free.</summary>
        bool PickSide(Vector3 opener, bool routed)
        {
            Vector3 stallSide = transform.parent != null ? transform.parent.TransformDirection(inward) : inward;
            float first = routed || Vector3.Dot(Level(opener - midpoint), stallSide) > 0f ? -1f : 1f;
            if (Walled(first) && !Walled(-first)) first = -first;
            for (int k = 0; k < 2; k++)
            {
                way = k == 0 ? first : -first;
                if (k == 1 && Walled(way)) break;
                bool free = true;
                for (float a = 6f; a <= Swing() && free; a += 12f) free = !InTheWay(a);
                if (free) return true;
            }
            way = first;
            return false;
        }

        /// <summary>Where the hinge and the leaf are, in the parent's space, swung this far.</summary>
        void Pose(float angle, out Vector3 p, out Quaternion r)
        {
            Quaternion turn = Quaternion.Euler(0f, Mathf.Sign(openAngle) * way * angle, 0f);
            Vector3 pin = way < 0f && anyHorse ? inward * -Offset : Vector3.zero;
            p = shutAt + pin - turn * pin;
            r = turn * closed;
        }

        int Around(float angle, float from, out Vector3 bottom, out Vector3 run)
        {
            bottom = run = Vector3.zero;
            if (leaf == null) return 0;
            Pose(angle, out Vector3 p, out Quaternion r);
            Transform t = transform.parent;
            Quaternion turn = t != null ? t.rotation * r : r;
            Vector3 hinge = t != null ? t.TransformPoint(p) : p, scale = transform.lossyScale;
            Vector3 center = Vector3.Scale(leaf.center, scale), half = Vector3.Scale(leaf.size, scale) * 0.5f;
            half = new Vector3(Mathf.Abs(half.x), Mathf.Abs(half.y), Mathf.Abs(half.z));
            // The leaf's long side is its own x (the paddock gate) or z (a stall gate); the ends and faces are drawn in a little.
            bool byX = half.x > half.z;
            float length = byX ? half.x : half.z, cut = length * from;
            Vector3 axis = byX ? Vector3.right * Mathf.Sign(center.x) : Vector3.forward * Mathf.Sign(center.z);
            center += axis * cut;
            float slim = 0.03f;
            Vector3 box = byX ? new Vector3(length - cut - 0.02f, half.y - 0.15f, slim) : new Vector3(slim, half.y - 0.15f, length - cut - 0.02f);
            bottom = hinge;
            run = turn * axis * (2f * length);
            return Physics.OverlapBoxNonAlloc(hinge + turn * (center + Vector3.up * 0.1f), box, near, turn, ~0, QueryTriggerInteraction.Ignore);
        }

        /// <summary>Whether a person, a horse or another animal is where the leaf would be at this angle.</summary>
        bool InTheWay(float angle)
        {
            int n = Around(angle, 0f, out Vector3 bottom, out Vector3 run);
            for (int i = 0; i < n; i++) if (near[i] != leaf && RanchHorse.Alive(near[i])) return true;
            if (horses != null && leaf != null)
                foreach (var h in horses)
                {
                    if (h == null || !h.isActiveAndEnabled || Level(h.transform.position - bottom).sqrMagnitude > 25f) continue;
                    for (int k = 1; k <= 5; k++) if (h.WayOut(bottom + run * (k / 5f), 0.03f) != Vector3.zero) return true;
                }
            return false;
        }

        /// <summary>The same for a pet, which has no collider.</summary>
        bool PetInTheWay(float angle)
        {
            if (Pets.PetActor.Out.Count == 0 || leaf == null) return false;
            Around(angle, 0f, out Vector3 bottom, out Vector3 run);
            float length = run.magnitude;
            int parts = Mathf.Max(1, Mathf.CeilToInt(length / 0.15f));
            foreach (var pet in Pets.PetActor.Out)
            {
                if (pet == null || Level(pet.transform.position - bottom).magnitude > length + 1f) continue;
                for (int k = 1; k <= parts; k++) if (pet.Covers(bottom + run * (k / (float)parts), 0.05f)) return true;
            }
            return false;
        }

        /// <summary>Whether something that stays put stands where the open leaf would be.</summary>
        bool Walled(float side)
        {
            float was = way;
            way = side;
            int n = Around(Swing(), 0.3f, out _, out _);
            way = was;
            for (int i = 0; i < n; i++) if (near[i] != leaf && !(near[i] is TerrainCollider) && !RanchHorse.Alive(near[i])) return true;
            return false;
        }
    }
}
