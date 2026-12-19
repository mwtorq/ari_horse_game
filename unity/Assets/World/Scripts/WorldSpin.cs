using UnityEngine;

namespace World
{
    /// <summary>Slow steady turn about a local axis (windmill sails).</summary>
    public class WorldSpin : MonoBehaviour
    {
        public Vector3 axis = Vector3.forward;
        public float degreesPerSecond = 14f;

        void Update()
        {
            transform.Rotate(axis, degreesPerSecond * Time.deltaTime, Space.Self);
        }
    }
}
