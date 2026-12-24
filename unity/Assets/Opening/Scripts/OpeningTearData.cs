using UnityEngine;

namespace Opening
{
    /// <summary>
    /// Where tears run on one rider model's face (B693), baked in the editor by OpeningSetBuilder.BakeTears into
    /// Resources/OpeningGen/Tears_&lt;avatar name&gt;: for each eye, points down the cheek from the lower lid with the
    /// skin's normals, in the head bone's own space (so they follow the head and any size the rider has), and the
    /// wet-skin material. OpeningFace builds the tear tracks from it.
    /// </summary>
    public class OpeningTearData : ScriptableObject
    {
        public Vector3[] leftPoints, leftNormals, rightPoints, rightNormals;
        public Material wet;
        public const string ResourcePrefix = "OpeningGen/Tears_";
    }
}
