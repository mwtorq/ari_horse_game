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

        /// <summary>Points the camera at the rider (or the horse) with the subject left of the option panel.</summary>
        public void Aim(Camera cam, bool horsePage, float yaw, float pitch, float panelShare)
        {
            if (cam == null) return;
            Vector3 target, baseDir;
            float dist, height;
            var horse = look.Starter;
            if (Riding)
            {
                var m = look.Player.Mount;
                target = m.transform.position + Vector3.up * (horsePage ? 1.15f : 1.6f);
                baseDir = m.transform.right;
                dist = horsePage ? 6.2f : 4.6f;
                height = 0.4f;
            }
            else if (horsePage && horse != null)
            {
                target = Vector3.Lerp(stage, horse.transform.position, 0.6f) + Vector3.up * 1.1f;
                baseDir = fwd;
                dist = 7.4f;
                height = 0.5f;
            }
            else
            {
                target = stage + Vector3.up * 0.9f;
                baseDir = fwd;
                dist = 3.5f;                    // head to boots in view on a 4:3 iPad
                height = 0.2f;
            }
            Vector3 dir = Quaternion.Euler(pitch, yaw, 0f) * baseDir;
            Vector3 eye = target + dir * dist + Vector3.up * height;
            // Keep walls from coming between the camera and the subject (the subject's own bodies don't count).
            Vector3 to = eye - target;
            float best = to.magnitude;
            foreach (var h in Physics.RaycastAll(target, to.normalized, to.magnitude, ~0, QueryTriggerInteraction.Ignore))
                if (!(h.collider is CharacterController) && h.distance < best) best = h.distance;
            if (best < to.magnitude) eye = target + to.normalized * Mathf.Max(0.8f, best - 0.2f);
            float halfW = Mathf.Tan(cam.fieldOfView * 0.5f * Mathf.Deg2Rad) * Vector3.Distance(eye, target) * cam.aspect;
            // Aim to the right of the subject so it sits in the open left part of the screen. (The first
            // version aimed left of it, which put the rider and horse under the panel.)
            Vector3 right = Vector3.Cross(Vector3.up, target - eye).normalized;
            Vector3 aim = target + right * (halfW * panelShare);
            cam.transform.SetPositionAndRotation(eye, Quaternion.LookRotation(aim - eye));
        }
    }
}
