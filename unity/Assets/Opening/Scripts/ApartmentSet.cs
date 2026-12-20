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
        /// <summary>High in the sky over the map centre, well clear of anything in the world. Kept near the
        /// origin on purpose: at 9000 m out, float precision (about 1 mm) made the close-ups shimmer and the
        /// phone screen z-fight with its case. The camera's far clip is cut to 60 m while the set is shown.</summary>
        public static readonly Vector3 Place = new Vector3(0f, 900f, 0f);

        public Vector3 seat, facing = Vector3.back, lamp, window, windowLightDir = new Vector3(-0.25f, -0.55f, 1f);
        public Vector3 camOts, camOtsLook, camWide, camWideLook, camWindow, camWindowLook;
        public Transform phone;
        public Renderer phoneScreen;
        public float phoneWidth = 0.076f, phoneHeight = 0.156f, phoneThickness = 0.012f;

        public Vector3 W(Vector3 local) => transform.TransformPoint(local);
        public Vector3 Dir(Vector3 local) => transform.TransformDirection(local).normalized;
    }
}
