using UnityEngine;

namespace Travelers
{
    /// <summary>
    /// A traveler looks at you as you come near (B790): the rider's neck and head turn toward the player, up to
    /// about 70 degrees off the horse's line, eased in and out. Runs after the rider is posed (RanchRider), so
    /// the turn is added on top of the riding pose each frame.
    /// </summary>
    [DefaultExecutionOrder(500)]
    public class TravelerLook : MonoBehaviour
    {
        /// <summary>Who to look at (null: straight ahead).</summary>
        [System.NonSerialized] public Transform target;
        TravelerHorse horse;
        Transform figure, neck, head;
        float yaw, nod;

        void Awake() { horse = GetComponent<TravelerHorse>(); }

        void LateUpdate()
        {
            var fig = horse != null ? horse.Rider : null;
            if (fig == null) { yaw = 0f; nod = 0f; return; }
            if (fig != figure)
            {
                figure = fig;
                var an = fig.GetComponent<Animator>();
                neck = an != null && an.isHuman ? an.GetBoneTransform(HumanBodyBones.Neck) : null;
                head = an != null && an.isHuman ? an.GetBoneTransform(HumanBodyBones.Head) : null;
                yaw = 0f; nod = 0f;
            }
            if (head == null) return;
            // In the saddle the turn is off the horse's line; sitting by a camp fire (TravelerCamp), off the rider's own.
            Transform basis = fig.IsChildOf(transform) ? transform : fig;
            float want = 0f, wantNod = 0f;
            if (target != null)
            {
                Vector3 to = target.position + Vector3.up * 1.5f - head.position;
                Vector3 flat = Vector3.ProjectOnPlane(to, basis.up);
                if (flat.sqrMagnitude > 0.04f)
                {
                    float a = Vector3.SignedAngle(basis.forward, flat, basis.up);
                    // Past the shoulder there is nothing to look at without twisting round: face forward again.
                    if (Mathf.Abs(a) < 115f) want = Mathf.Clamp(a, -70f, 70f);
                    wantNod = Mathf.Clamp(-Mathf.Atan2(to.y, flat.magnitude) * Mathf.Rad2Deg, -12f, 18f);
                    if (Mathf.Abs(a) >= 115f) wantNod = 0f;
                }
            }
            float k = 1f - Mathf.Exp(-3.5f * Time.deltaTime);
            yaw = Mathf.Lerp(yaw, want, k);
            nod = Mathf.Lerp(nod, wantNod, k);
            if (Mathf.Abs(yaw) < 0.3f && Mathf.Abs(nod) < 0.3f) return;
            Vector3 up = basis.up, right = basis.right;
            if (neck != null) neck.Rotate(up, yaw * 0.4f, Space.World);
            head.Rotate(up, yaw * 0.6f, Space.World);
            head.Rotate(Quaternion.AngleAxis(yaw, up) * right, nod, Space.World);
        }
    }
}
