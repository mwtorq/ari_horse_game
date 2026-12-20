using UnityEngine;

namespace Economy
{
    /// <summary>One thing to gather in the world, placed by Economy/Editor/EconomyBuild when the scene is built.</summary>
    public class GatherSpot : MonoBehaviour
    {
        [Tooltip("Goods id it gives: wood, herb, mushroom, shell or crystal.")]
        public string item = "wood";
        [Tooltip("Unique number; keys the saved day it was picked.")]
        public int id;
        public int amount = 1;

        public string Key => "gather_" + id;
    }
}
