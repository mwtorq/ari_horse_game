using Ranch;
using UnityEngine;

namespace Creator
{
    /// <summary>
    /// Where the creator shows its subject (B225, fix for "you need to be able to see what you're designing").
    /// The rider stands where the player stands (always open ground the player could walk to), facing the
    /// way the player was looking, and the starter horse is brought alongside for the horse page, then put
    /// back. A camera of the creator's own frames them, so nothing else that moves the game camera matters.
    /// CreatorShots uses the same code for its CI pictures.
    /// </summary>
    public class CreatorStage
    {
        public readonly PlayerLook look;
        public readonly Vector3 stage, fwd, side;

        RanchHorse moved;
        Vector3 horsePos;
        Quaternion horseRot;
        bool bodyWas;

        public CreatorStage(PlayerLook look)
        {
            this.look = look;
            var p = look.Player.transform;
            Vector3 f = p.forward;
            f.y = 0f;
            fwd = f.sqrMagnitude > 0.01f ? f.normalized : Vector3.forward;
            side = Vector3.Cross(Vector3.up, fwd);
            stage = Ground(p.position, p.position.y);
        }

        public bool Riding => look.Player.Riding && look.Player.Mount != null;

        /// <summary>The ground under a point, looking down from just above it (not from roof or tree height).</summary>
        public static Vector3 Ground(Vector3 at, float fallbackY)
        {
            var hits = Physics.RaycastAll(new Vector3(at.x, at.y + 1.2f, at.z), Vector3.down, 6f, ~0, QueryTriggerInteraction.Ignore);
            float best = float.MaxValue;
            Vector3 point = new Vector3(at.x, fallbackY, at.z);
            foreach (var h in hits)
            {
                if (h.collider is CharacterController) continue;        // the player or a horse
                if (h.distance < best) { best = h.distance; point = h.point; }
            }
            return point;
        }

        public void PlaceFigure(GameObject fig)
        {
            if (fig == null || Riding) return;
            fig.transform.SetParent(null, true);
            fig.transform.SetPositionAndRotation(stage, Quaternion.LookRotation(fwd));
            fig.transform.localScale = Vector3.one;
            fig.SetActive(true);
        }

        /// <summary>Brings the starter horse beside the rider, side on to the camera.</summary>
        public void PlaceHorse()
        {
            var h = look.Starter;
            if (h == null || Riding || moved != null) return;
            moved = h;
            horsePos = h.transform.position;
            horseRot = h.transform.rotation;
            var body = h.GetComponent<CharacterController>();
            bodyWas = body != null && body.enabled;
            if (body != null) body.enabled = false;
            Vector3 at = Ground(stage + side * 2.3f, stage.y);
            h.transform.SetPositionAndRotation(at, Quaternion.LookRotation(-side));
        }

        public void RestoreHorse()
        {
            if (moved == null) return;
            moved.transform.SetPositionAndRotation(horsePos, horseRot);
            var body = moved.GetComponent<CharacterController>();
            if (body != null) body.enabled = bodyWas;
            moved = null;
        }

        const float Fov = 40f, Margin = 0.9f;

        /// <summary>Points the camera so the whole subject, hat to boots (or rider and horse), fills the free part of the
        /// screen: free is the part no panel covers, 0 to 1 from the bottom left (B1594, user, Dec 25, 2026: "rider needs to
        /// be higher on screen to see pants better").</summary>
        public void Aim(Camera cam, bool horsePage, float yaw, float pitch, Rect free)
        {
            if (cam == null) return;
            Vector3 target, baseDir;
            Vector2 size;                               // what must show, in meters: across, up
            var horse = look.Starter;
            if (Riding)
            {
                var m = look.Player.Mount;
                target = m.transform.position + Vector3.up * (horsePage ? 1.25f : 1.5f);
                baseDir = m.transform.right;
                size = horsePage ? new Vector2(2.9f, 2.6f) : new Vector2(1.4f, 2.2f);
            }
            else if (horsePage && horse != null)
            {
                target = Vector3.Lerp(stage, horse.transform.position, 0.7f) + Vector3.up * 1f;
                baseDir = fwd;
                size = new Vector2(4.1f, 2.1f);
            }
            else
            {
                target = stage + Vector3.up * 0.92f;
                baseDir = fwd;
                size = new Vector2(1.1f, 1.95f);
            }
            Vector3 flat = Quaternion.Euler(0f, yaw, 0f) * baseDir;
            Vector3 dir = flat * Mathf.Cos(pitch * Mathf.Deg2Rad) + Vector3.up * Mathf.Sin(pitch * Mathf.Deg2Rad);
            float tan = Mathf.Tan(Fov * 0.5f * Mathf.Deg2Rad);
            float tall = Mathf.Max(size.y / Mathf.Max(0.1f, free.height), size.x / Mathf.Max(0.1f, free.width * cam.aspect)) / Margin;    // the full screen's height at the subject
            float want = tall * 0.5f / tan, dist = want;
            // Keep walls from coming between the camera and the subject (the subject's own bodies don't count).
            foreach (var h in Physics.RaycastAll(target, dir, want, ~0, QueryTriggerInteraction.Ignore))
                if (!(h.collider is CharacterController) && h.distance - 0.2f < dist) dist = Mathf.Max(0.8f, h.distance - 0.2f);
            // Close to a wall a wider view shows as much.
            cam.fieldOfView = Mathf.Min(80f, 2f * Mathf.Atan(tan * want / dist) * Mathf.Rad2Deg);
            float half = Mathf.Tan(cam.fieldOfView * 0.5f * Mathf.Deg2Rad) * dist;
            Vector3 eye = target + dir * dist;
            // Look past the subject, so it stands in the middle of the free part.
            Quaternion straight = Quaternion.LookRotation(-dir);
            Vector2 off = (free.center - new Vector2(0.5f, 0.5f)) * 2f;
            Vector3 aim = target - straight * new Vector3(off.x * half * cam.aspect, off.y * half, 0f);
            cam.transform.SetPositionAndRotation(eye, Quaternion.LookRotation(aim - eye));
        }
    }
}
