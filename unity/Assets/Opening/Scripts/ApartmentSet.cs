using UnityEngine;

namespace Opening
{
    /// <summary>
    /// The New York apartment the opening plays in (built by Opening.EditorTools.OpeningSetBuilder from
    /// Tools/opening/build_apartment.py). It is loaded from Resources only while the story plays, far outside
    /// the world, and destroyed afterwards. Points are local to the set's root.
    /// </summary>
    public class ApartmentSet : MonoBehaviour
    {
        public const string ResourcePath = "OpeningGen/ApartmentSet";
        /// <summary>Far outside the playable world (its edge walls are near 3900 m) and past the far clip.</summary>
        public static readonly Vector3 Place = new Vector3(9000f, 40f, 9000f);

        public Vector3 seat, facing = Vector3.back, lamp, window, windowLightDir = new Vector3(-0.25f, -0.55f, 1f);
        public Vector3 camOts, camOtsLook, camWide, camWideLook, camWindow, camWindowLook;
        public Transform phone;
        public Renderer phoneScreen;
        public float phoneWidth = 0.076f, phoneHeight = 0.156f, phoneThickness = 0.012f;

        public Vector3 W(Vector3 local) => transform.TransformPoint(local);
        public Vector3 Dir(Vector3 local) => transform.TransformDirection(local).normalized;
    }
}
