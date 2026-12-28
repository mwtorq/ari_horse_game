using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Hooves on the ground on hills ("make the legs bend to fit the slope", Dec 23, 2026; B518). The walk and gait
    /// clips are made on flat ground, so on a slope or across one, the uphill hooves sank into the hill and the
    /// downhill ones hung in the air. After the animation has posed the legs, each hoof looks for the ground under it
    /// and its leg bends (two-joint IK: the elbow or stifle end of the leg and the knee or hock) so the hoof stands
    /// on it.
    /// Works with both horse rigs (the Paint's BN_ bones and the Akhal-Teke's DEF- bones); added by RanchHorse.
    /// </summary>
    [DefaultExecutionOrder(100)]
    public class RanchHoofIK : MonoBehaviour
    {
        class Leg
        {
            public Transform upper, mid, hoof;
            public Transform inner;   // the Paint's second hoof bone, in the same place under the first (B1862)
            public bool front;
            public float delta;
            // How far the hoof bone is over the sole, and what the clip's own footing is off by (B1434).
            public float sole;
            // Planting (B649): where the hoof came down, how firmly it is held there, the lowest it gets.
            public Vector3 plantAt, slide, held;
            public float plantW, floor;
            public bool planted, seen;
        }

        RanchHorse horse;
        Leg[] legs;
        float weight;
        static readonly RaycastHit[] hits = new RaycastHit[8];
        const float MaxUp = 0.32f, MaxDown = 0.3f;

        /// <summary>For the build's stills, which do not run the game loop: poses the legs once at full weight.</summary>
        public static bool PoseNow(GameObject horseObject)
        {
            var ik = horseObject.GetComponent<RanchHoofIK>();
            if (ik == null) ik = horseObject.AddComponent<RanchHoofIK>();
            if (ik.legs == null) ik.Find();
            if (ik.legs == null) return false;
            ik.SeatHooves();
            ik.Solve(1f, 1f, true);
            return true;
        }

        void Start() { Find(); }

        /// <summary>Whether a bone is a hoof, which end it is on, and how far over the sole it sits on the model as made
        /// (m, measured on the meshes): Akhal-Teke "DEF-fore_hoof.L" under the pastern; Paint "BN_L_Toe..." under Hand
        /// or Foot.</summary>
        public static bool IsHoof(Transform t, out bool front, out float sole)
        {
            front = false;
            sole = 0f;
            var p = t.parent;
            if (p == null) return false;
            string n = t.name, pn = p.name;
            if (n.IndexOf("end", System.StringComparison.OrdinalIgnoreCase) >= 0) return false;
            bool akhal = n.IndexOf("hoof", System.StringComparison.OrdinalIgnoreCase) >= 0 &&
                         pn.IndexOf("pastern", System.StringComparison.OrdinalIgnoreCase) >= 0;
            bool hand = pn.IndexOf("Hand", System.StringComparison.Ordinal) >= 0;
            bool paint = n.IndexOf("Toe", System.StringComparison.Ordinal) >= 0 && (hand || pn.IndexOf("Foot", System.StringComparison.Ordinal) >= 0);
            if (!akhal && !paint) return false;
            front = akhal ? n.IndexOf("fore", System.StringComparison.OrdinalIgnoreCase) >= 0 : hand;
            sole = akhal ? 0.068f : front ? 0.07f : 0.086f;
            return true;
        }

        // The clip's own footing (B1434): with the hoof at the bottom of its stride the sole should be on the ground the
        // horse stands on, but a clip can hold it a few centimeters under or over it. Returns what the hoof has to move
        // so that it is not; the lift of the stride on top of that is the clip's own.
        const float FootUp = 0.12f, FootDown = 0.05f;

        float Footing(Leg l, float height, bool still)
        {
            float sole = l.sole * transform.lossyScale.y;
            // A still has only the one frame: a hoof well off the ground is in its stride and is left there.
            if (still) return height > sole + 0.06f ? 0f : Mathf.Clamp(sole - height, -FootDown, FootUp);
            return Mathf.Clamp(sole - l.floor, -FootDown, FootUp);
        }

        void Find()
        {
            horse = GetComponent<RanchHorse>();
            var root = horse != null && horse.model != null ? horse.model : transform;
            var found = new System.Collections.Generic.List<Leg>();
            foreach (var t in root.GetComponentsInChildren<Transform>(true))
            {
                var p = t.parent;
                if (p == null || p.parent == null || p.parent.parent == null) continue;
                if (!IsHoof(t, out bool front, out float sole)) continue;
                var mid = p.parent;
                Transform inner = null;
                foreach (Transform c in t)
                    if (c.name.IndexOf("Toe", System.StringComparison.Ordinal) >= 0 && c.name.IndexOf("end", System.StringComparison.OrdinalIgnoreCase) < 0) inner = c;
                found.Add(new Leg { hoof = t, inner = inner, mid = mid, upper = mid.parent, front = front, sole = sole });
            }
            legs = found.Count == 4 ? found.ToArray() : null;
            if (legs == null && found.Count > 0) Debug.LogWarning($"[Ranch] hoof IK: {name} has {found.Count} legs, off");
        }

        /// <summary>Keeps every hoof in its shoe (B1862: "Horseshoe visible?"). The Paint has two hoof bones in one place:
        /// the shoe is fixed to the outer one and the hoof itself to the inner one, which no clip ever turns. A turn left
        /// on the inner bone swings the hoof away and leaves the shoe lying behind it, so it is always set straight.</summary>
        void SeatHooves()
        {
            if (legs == null) return;
            foreach (var l in legs)
                if (l.inner != null) l.inner.SetLocalPositionAndRotation(Vector3.zero, Quaternion.identity);
        }

        void LateUpdate()
        {
            SeatHooves();
            Step();
            // Last of all the horse's bone edits this frame: the neck pass and the breed's shape edits note the
            // pose as it ends, so a frame where the Animator wrote nothing (culled, far away, or a bone no clip
            // moves) is seen as such and their edits are not stacked again on top of themselves (B627).
            if (horse != null) horse.NoteBonesFinal();
            if (breed == null && !breedLooked) { breed = GetComponentInChildren<Breeds.HorseBreed>(); breedLooked = true; }
            if (breed != null) breed.NoteFinal();
        }

        Breeds.HorseBreed breed;
        bool breedLooked;
        RanchHorseRest rest;

        void Step()
        {
            if (legs == null || horse == null || horse.model == null) return;
            float dt = Time.deltaTime;
            if (dt <= 0f) return;
            if (rest == null) rest = GetComponent<RanchHorseRest>();
            var cam = Camera.main;
            if (cam != null && (cam.transform.position - transform.position).sqrMagnitude > 60f * 60f) return;
            // Full at a stand and a walk, less at speed (the hooves are mostly in the air), none in a jump or swimming.
            float want = horse.Jumping || horse.Swimming || horse.UnderSea ? 0f : Mathf.Lerp(1f, 0.45f, Mathf.InverseLerp(2f, 9f, horse.Speed)) * Mathf.Clamp01(1f - horse.lying * 6f);
            weight = Mathf.MoveTowards(weight, want, dt * 3f);
            if (weight < 0.01f)
            {
                foreach (var l in legs) { l.planted = false; l.plantW = 0f; }
                return;
            }
            Solve(weight, 1f - Mathf.Exp(-12f * dt), false);
        }

        void Solve(float w, float ease, bool still)
        {
            var model = horse != null && horse.model != null ? horse.model : transform;
            Vector3 n = model.up, p0 = model.position;
            foreach (var l in legs)
            {
                Vector3 c = l.hoof.position;
                // Where the clip thinks the ground is under this hoof: the horse's own (tilted) ground plane.
                float planeY = p0.y - (n.x * (c.x - p0.x) + n.z * (c.z - p0.z)) / Mathf.Max(0.2f, n.y);
                Plant(l, c, c.y - planeY, still);
                float d = 0f;
                if (Ground(c, out float g)) d = Mathf.Clamp(g - planeY + Footing(l, c.y - planeY, still), -MaxDown, MaxUp);
                l.delta = still ? d : Mathf.Lerp(l.delta, d, ease);
            }
            foreach (var l in legs)
            {
                float d = Mathf.Clamp(l.delta, -MaxDown, MaxUp) * w;
                Vector3 slide = l.slide * w;
                if (Mathf.Abs(d) < 0.004f && slide.sqrMagnitude < 0.004f * 0.004f) continue;
                Quaternion keep = l.hoof.rotation;
                Reach(l, l.hoof.position + Vector3.up * d + slide);
                l.hoof.rotation = keep;
            }
        }

        // A hoof that bears weight stays where it came down. The gait clips are made on a treadmill: over a stance
        // the hoof drifts up to 8 cm against the ground (the walk's planted hoof moves back at 0.6 to 2.1 m/s while
        // the clip covers 1.5 m/s), which shows as the feet skating. While a hoof is at the bottom of its swing it
        // is held where it landed and the leg bends to keep it there; it lets go as the hoof lifts.
        const float PlantBand = 0.03f, PlantMax = 0.14f;

        void Plant(Leg l, Vector3 c, float height, bool still)
        {
            l.slide = Vector3.zero;
            if (still) return;
            float dt = Time.deltaTime;
            // The lowest the hoof gets (the rig's hoof bone sits a little above the sole), eased up slowly so it
            // follows a change of gait or rig.
            // A hind hoof tipped onto its toe (RanchHorseRest) is held up on purpose, so the footing stays as it was.
            bool cocked = !l.front && rest != null && rest.Weight > 0f;
            l.floor = l.seen ? Mathf.Min(l.floor + (cocked ? 0f : 0.04f * dt), height) : height;
            l.seen = true;
            bool down = height < l.floor + PlantBand && horse.Speed > 0.2f && !horse.Pivoting && !horse.Backing;
            if (down && !l.planted) { l.planted = true; l.plantAt = c; RanchHoofDust.Strike(c, horse.transform.forward, horse.Speed); RanchHoofPrints.Strike(c, horse.transform.forward, horse.Speed); }
            else if (!down) l.planted = false;
            l.plantW = Mathf.MoveTowards(l.plantW, l.planted ? 1f : 0f, dt * (l.planted ? 25f : 12f));
            if (l.plantW <= 0f) return;
            if (l.planted)
            {
                Vector3 off = l.plantAt - c;
                off.y = 0f;
                float m = off.magnitude;
                if (m > PlantMax * 1.6f) { l.planted = false; l.plantW = 0f; l.held = Vector3.zero; return; }   // a jump, a teleport, a hard slide
                if (m > PlantMax) off *= PlantMax / m;
                l.held = off;
            }
            // Lifting, the hold eases off from where it last was, so the leg doesn't jerk back as the hoof leaves.
            l.slide = l.held * l.plantW;
        }

        bool Ground(Vector3 at, out float y)
        {
            y = 0f;
            int k = Physics.RaycastNonAlloc(at + Vector3.up * 0.6f, Vector3.down, hits, 1.4f, ~0, QueryTriggerInteraction.Ignore);
            float best = float.MaxValue;
            for (int i = 0; i < k; i++)
            {
                if (hits[i].collider == null || hits[i].collider.transform.IsChildOf(transform)) continue;
                if (hits[i].distance < best) { best = hits[i].distance; y = hits[i].point.y; }
            }
            return best < float.MaxValue;
        }

        /// <summary>Two-joint IK in world space: turns upper and mid so the hoof reaches target, keeping the bend
        /// in the leg's own plane (front knees bend with the cannon going back, hind hocks with it going forward).</summary>
        void Reach(Leg l, Vector3 t)
        {
            Vector3 a = l.upper.position, b = l.mid.position, c = l.hoof.position;
            // Measured in the pose as it is now (B1725: "horse back legs move weird (appaloosa)"). They used to be noted
            // once at the start, but the leg below the hock shortens each time the fetlock bends, and a starter given
            // its breed in the profile creator has other leg lengths from then on: the solver then folded the hocks and
            // knees by up to 40 degrees to make up a difference that was not there.
            float lab = (b - a).magnitude, lcb = (c - b).magnitude;
            if (lab < 1e-4f || lcb < 1e-4f) return;
            float lat = Mathf.Clamp((t - a).magnitude, 0.05f, lab + lcb - 0.002f);
            Vector3 ca = (c - a).normalized, ba = (b - a).normalized, ab = (a - b).normalized, cb = (c - b).normalized, ta = (t - a).normalized;
            float ac_ab_0 = Mathf.Acos(Mathf.Clamp(Vector3.Dot(ca, ba), -1f, 1f));
            float ba_bc_0 = Mathf.Acos(Mathf.Clamp(Vector3.Dot(ab, cb), -1f, 1f));
            float ac_at_0 = Mathf.Acos(Mathf.Clamp(Vector3.Dot(ca, ta), -1f, 1f));
            float ac_ab_1 = Mathf.Acos(Mathf.Clamp((lcb * lcb - lab * lab - lat * lat) / (-2f * lab * lat), -1f, 1f));
            float ba_bc_1 = Mathf.Acos(Mathf.Clamp((lat * lat - lab * lab - lcb * lcb) / (-2f * lab * lcb), -1f, 1f));
            Vector3 axis0 = Vector3.Cross(c - a, b - a);
            if (axis0.sqrMagnitude < 1e-6f)
            {
                // A straight leg: bend the way a horse's does (the joint goes forward in front, back behind).
                Vector3 hint = l.front ? transform.forward : -transform.forward;
                axis0 = Vector3.Cross(c - a, hint);
            }
            axis0.Normalize();
            Vector3 axis1 = Vector3.Cross(c - a, t - a);
            Quaternion r0 = Quaternion.AngleAxis((ac_ab_1 - ac_ab_0) * Mathf.Rad2Deg, axis0);
            Quaternion r1 = Quaternion.AngleAxis((ba_bc_1 - ba_bc_0) * Mathf.Rad2Deg, axis0);
            Quaternion r2 = axis1.sqrMagnitude < 1e-8f ? Quaternion.identity : Quaternion.AngleAxis(ac_at_0 * Mathf.Rad2Deg, axis1.normalized);
            l.mid.rotation = r1 * l.mid.rotation;
            l.upper.rotation = r2 * r0 * l.upper.rotation;
        }
    }
}
