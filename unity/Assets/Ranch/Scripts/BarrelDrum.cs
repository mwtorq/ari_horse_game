using UnityEngine;

namespace Ranch
{
    /// <summary>One drum of the barrel pen. A horse that runs into it or brushes it knocks it over: it tips onto its side
    /// away from the horse and stays down until the next round (user, Dec 25, 2026, B1580: "if you hit a barrel in
    /// barrel racing, add 5 secs to time"). RanchRace adds the time.</summary>
    public class BarrelDrum : MonoBehaviour
    {
        const float FallSeconds = 0.55f, Brush = 0.06f;

        Collider[] solids;
        float radius = 0.3f, fell = -1f, floorY;
        Vector3 stood, away;
        Quaternion upright;

        /// <summary>The drum standing at a barrel marker, or null.</summary>
        public static BarrelDrum Near(Vector3 marker)
        {
            foreach (var c in Physics.OverlapSphere(marker + Vector3.up * 0.5f, 1.2f, ~0, QueryTriggerInteraction.Ignore))
            {
                Transform drum = null;
                for (var t = c.transform; t != null; t = t.parent) if (t.name.StartsWith("Barrel")) drum = t;
                if (drum == null) continue;
                var d = drum.GetComponent<BarrelDrum>();
                if (d != null) return d;
                d = drum.gameObject.AddComponent<BarrelDrum>();
                d.solids = drum.GetComponentsInChildren<Collider>();
                d.radius = Mathf.Max(0.2f, Mathf.Max(c.bounds.extents.x, c.bounds.extents.z));
                d.floorY = drum.position.y;
                d.upright = drum.rotation;
                return d;
            }
            return null;
        }

        /// <summary>Stands the drum up at a spot.</summary>
        public void Stand(Vector3 at)
        {
            fell = -1f;
            at.y = floorY;
            stood = at;
            transform.SetPositionAndRotation(at, upright);
            foreach (var c in solids) if (c != null) c.enabled = true;
        }

        /// <summary>True once, when this horse knocks the drum over.</summary>
        public bool Hit(RanchHorse horse)
        {
            if (fell >= 0f || horse == null) return false;
            bool ran = Time.time - horse.BumpedAt < 0.1f && horse.Bumped != null && horse.Bumped.transform.IsChildOf(transform) && horse.Speed > 0.4f;
            Vector3 fwd = horse.transform.forward, to = transform.position - horse.transform.position;
            fwd.y = to.y = 0f;
            fwd.Normalize();
            // The horse's length is a line from its croup to its chest, half a body wide on each side.
            float along = Mathf.Clamp(Vector3.Dot(to, fwd), -1.0f, Mathf.Max(0f, horse.chestAhead - horse.bodyRadius));
            Vector3 gap = to - fwd * along;
            bool brushed = horse.Speed > 0.4f && gap.magnitude < radius + horse.bodyRadius * 0.8f + Brush;
            if (!ran && !brushed) return false;
            away = gap.sqrMagnitude > 1e-4f ? gap.normalized : fwd;
            fell = 0f;
            foreach (var c in solids) if (c != null) c.enabled = false;      // the horse goes on past it
            return true;
        }

        void Update()
        {
            if (fell < 0f || fell >= 1f) return;
            fell = Mathf.Min(1f, fell + Time.deltaTime / FallSeconds);
            // It tips over the edge of its base, slowly at first and then all at once, and lies on its side.
            float turn = 90f * fell * fell;
            Quaternion tip = Quaternion.AngleAxis(turn, Vector3.Cross(Vector3.up, away));
            Vector3 edge = stood + away * radius;
            transform.SetPositionAndRotation(edge + tip * (stood - edge), tip * upright);
        }
    }
}
