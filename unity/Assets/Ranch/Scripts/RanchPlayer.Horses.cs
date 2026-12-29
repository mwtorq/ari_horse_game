using UnityEngine;

namespace Ranch
{
    // On foot you stop at a horse's side, chest, neck and head, slide along it, and never push it (B1864).
    public partial class RanchPlayer
    {
        const float GiveWay = 1.2f;       // m/s: how fast a horse that turns or steps into you moves you aside

        /// <summary>Would a body of this radius at this spot stand in a horse's trunk, neck or head?</summary>
        public bool InHorse(Vector3 at, float radius)
        {
            if (horses == null) return false;
            foreach (var h in horses)
                if (h != null && h != mount && h.isActiveAndEnabled && (h.transform.position - at).sqrMagnitude < 16f && h.WayOut(at, radius) != Vector3.zero) return true;
            return false;
        }

        /// <summary>The way out of the horse a body of this radius stands in, the longest one, or zero (for your pets, B1911).</summary>
        public Vector3 OutOfHorses(Vector3 at, float radius)
        {
            Vector3 way = Vector3.zero;
            if (horses == null) return way;
            foreach (var h in horses)
            {
                if (h == null || h == mount || !h.isActiveAndEnabled || (h.transform.position - at).sqrMagnitude > 16f) continue;
                Vector3 one = h.WayOut(at, radius);
                if (one.sqrMagnitude > way.sqrMagnitude) way = one;
            }
            way.y = 0f;
            return way;
        }

        const float ArmReach = 0.32f;     // from the middle of the body to the outside of a hanging arm, and a little
        static readonly RaycastHit[] beside = new RaycastHit[8];

        /// <summary>Indoors your body is only 0.2 m to a side, to slip through doorways, so along a wall the arm went into it
        /// (user, Dec 28, 2026: "Arm in stall wall", B1874). This moves you sideways until the arm is clear; in a gap too narrow
        /// for both arms, to its middle.</summary>
        void ArmRoom(Vector3 before, float dt)
        {
            if (Swimming || jumping || !body.enabled || !body.isGrounded || body.radius > ArmReach - 0.03f) return;
            Vector3 right = transform.right;
            right.y = 0f;
            right.Normalize();
            float r = Beside(right), l = Beside(-right);
            float shift = r < ArmReach && l < ArmReach ? (r - l) * 0.5f : r < ArmReach ? -Mathf.Min(ArmReach - r, l - ArmReach) : l < ArmReach ? Mathf.Min(ArmReach - l, r - ArmReach) : 0f;
            if (Mathf.Abs(shift) < 0.004f) return;
            Vector3 step = transform.position - before;
            step.y = 0f;
            shift = Mathf.Sign(shift) * Mathf.Min(Mathf.Abs(shift), step.magnitude + GiveWay * dt);
            // Never off a ledge.
            if (!RanchHorse.GroundBelow(transform.position + right * (shift + Mathf.Sign(shift) * 0.1f) + Vector3.up * 0.5f, 1.1f, out _)) return;
            body.Move(right * shift);
        }

        /// <summary>How far it is to something solid on this side, between the hand and the shoulder.</summary>
        float Beside(Vector3 way)
        {
            const float Thick = 0.08f, Look = 0.7f;
            Vector3 feet = transform.position;
            int n = Physics.CapsuleCastNonAlloc(feet + Vector3.up * 0.9f, feet + Vector3.up * 1.4f, Thick, way, beside, Look, ~0, QueryTriggerInteraction.Ignore);
            float best = Look + Thick;
            for (int i = 0; i < n; i++)
                if (beside[i].distance > 0f && !RanchHorse.Alive(beside[i].collider)) best = Mathf.Min(best, beside[i].distance + Thick);
            return best;
        }

        const float PetPatience = 1.2f;   // s: a pet with nowhere to go is stepped past in the end, or it could shut you in
        Pets.PetActor petInWay;
        float petPushed;

        /// <summary>Takes back the part of this frame's step that went onto a dog or a cat, so you slide round it (user, Dec 29,
        /// 2026: "Should not step on dogs/cats while they are out with you", B1903). A pet that walks up to you never pushes you.</summary>
        void KeepOffPets(Vector3 before, float dt)
        {
            if (!body.enabled || Swimming || Riding) return;
            const float Feet = 0.2f;
            bool any = false;
            foreach (var pet in Pets.PetActor.Out)
            {
                if (pet == null) continue;
                Vector3 gap = pet.transform.position - transform.position;
                if (gap.x * gap.x + gap.z * gap.z > 4f) continue;
                Vector3 way = pet.WayOut(transform.position, Feet);
                float deep = way.magnitude, own = deep - pet.WayOut(before, Feet).magnitude;
                if (own < 0.0005f) { if (deep > 0f && pet == petInWay) any = true; continue; }
                any = true;
                if (pet != petInWay) { petInWay = pet; petPushed = 0f; }
                if ((petPushed += dt) > PetPatience) continue;
                body.Move(way / deep * own);
            }
            if (!any && (petPushed -= dt) <= 0f) { petInWay = null; petPushed = 0f; }
        }

        /// <summary>Takes back the part of this frame's step that went into a horse. before is where the step began.</summary>
        void KeepOutOfHorses(Vector3 before, float dt)
        {
            if (horses == null || !body.enabled) return;
            foreach (var h in horses)
            {
                if (h == null || h == mount || !h.isActiveAndEnabled) continue;
                Vector3 gap = h.transform.position - transform.position;
                if (gap.x * gap.x + gap.z * gap.z > 16f) continue;
                h.NoShove(body);
                Vector3 way = h.WayOut(transform.position, body.radius);
                float deep = way.magnitude;
                if (deep < 0.001f) continue;
                // Your own step into it is undone at once; the rest (the horse moved, or you got off beside it) eases
                // out, so nobody is thrown aside.
                float own = Mathf.Max(0f, deep - h.WayOut(before, body.radius).magnitude);
                body.Move(way / deep * Mathf.Min(deep, own + GiveWay * dt));
            }
        }
    }
}
