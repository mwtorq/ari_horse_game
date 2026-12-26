using System;
using UnityEngine;

namespace Breeds
{
    /// <summary>
    /// One breed's build for the starter horse, so the profile creator can turn the same horse into any of its six
    /// breeds while the game runs (B1313). BreedSetup.StarterBuilds measures them when the scene is built: every breed
    /// is applied to the starter in turn and what it changed is kept here.
    /// </summary>
    [Serializable]
    public class StarterBuild
    {
        public string breed;
        [Tooltip("Weights of the BreedWide, BreedDeep, BreedNeck and BreedLegs shapes.")]
        public float[] shapes;
        public SkinnedMeshRenderer hair;
        [Tooltip("The mane and tail with this breed's cut.")]
        public Mesh hairMesh;
        public Transform[] bones;
        public float[] pitch, scale;
        [Tooltip("Where the model stands under its pivot, and the rider's seat: longer legs lift both.")]
        public Vector3 body, seat;
        public float legSpread;
        public Texture2D[] coatTextures;
        public Color[] coatTints, hairTints;
        [Tooltip("The breed's coats without its name: Bay, Dark bay ...")]
        public string[] coats;

        public static readonly string[] ShapeNames = { "BreedWide", "BreedDeep", "BreedNeck", "BreedLegs" };

        /// <summary>Gives the horse this build: body, mane and tail, carriage, legs and seat. Its tack follows, since every
        /// tack mesh has the same shapes.</summary>
        public void Shape(Ranch.RanchHorse h)
        {
            if (h == null || h.model == null || h.model.childCount == 0) return;
            foreach (var r in h.model.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (r == hair && hairMesh != null) r.sharedMesh = hairMesh;
                if (r.sharedMesh == null) continue;
                for (int i = 0; i < ShapeNames.Length; i++)
                {
                    int k = r.sharedMesh.GetBlendShapeIndex(ShapeNames[i]);
                    if (k >= 0) r.SetBlendShapeWeight(k, shapes[i]);
                }
            }
            h.model.GetChild(0).localPosition = body;
            if (h.seat != null) h.seat.localPosition = seat;
            h.riderLegSpread = legSpread;
            var hb = h.GetComponent<HorseBreed>();
            if (hb != null) hb.Become(breed, bones, pitch, scale);
        }
    }
}
