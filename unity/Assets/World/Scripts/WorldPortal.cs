using UnityEngine;

namespace World
{
    /// <summary>
    /// A passage that carries whoever walks into it somewhere else: the back of the NW cave leads down to the
    /// hidden mer-city, and the mer-city's cave leads back up. Works for the player on foot and for a ridden horse
    /// (anything that moves with a CharacterController).
    /// </summary>
    [RequireComponent(typeof(BoxCollider))]
    public class WorldPortal : MonoBehaviour
    {
        public Vector3 target;
        public float targetYaw;
        static float lastUse = -10f;

        void Reset()
        {
            GetComponent<BoxCollider>().isTrigger = true;
        }

        void OnTriggerEnter(Collider other)
        {
            if (Time.time - lastUse < 2f) return;                 // just arrived through the other end
            var body = other as CharacterController;
            if (body == null) body = other.GetComponentInParent<CharacterController>();
            if (body == null) return;
            lastUse = Time.time;
            bool was = body.enabled;
            body.enabled = false;                                 // a CharacterController ignores position changes while on
            body.transform.SetPositionAndRotation(target, Quaternion.Euler(0f, targetYaw, 0f));
            body.enabled = was;
            Physics.SyncTransforms();
        }
    }
}
