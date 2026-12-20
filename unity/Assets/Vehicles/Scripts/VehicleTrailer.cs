using UnityEngine;

namespace Vehicles
{
    /// <summary>A towed trailer: its coupler (this transform's origin) stays on the tow vehicle's hitch, and it
    /// swings round behind like a real one, its axle following the coupler's path.</summary>
    public class VehicleTrailer : MonoBehaviour
    {
        public float axleBack = 3.6f;        // metres from the coupler back to the axles
        public float couplerHeight = 0.5f;   // the coupler's height above the ground when level

        public void Follow(VehicleDrive tow, bool snap)
        {
            if (tow == null || tow.hitch == null) return;
            Vector3 c = tow.hitch.position;
            Vector3 axle = transform.position - transform.forward * axleBack;
            Vector3 dir = c - axle; dir.y = 0f;
            Vector3 tf = tow.transform.forward; tf.y = 0f;
            if (snap || dir.sqrMagnitude < 1e-4f) dir = tf;
            dir.Normalize();
            Vector3 ax = c - dir * axleBack;
            float gy = tow.Ground(ax);
            Vector3 up = Vector3.up;
            Vector3 f = (new Vector3(c.x, c.y - couplerHeight, c.z) - new Vector3(ax.x, gy, ax.z)).normalized;
            transform.SetPositionAndRotation(c, Quaternion.LookRotation(f.sqrMagnitude > 1e-6f ? f : dir, up));
        }
    }
}
