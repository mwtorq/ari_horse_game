using UnityEngine;

namespace Economy
{
    /// <summary>One thing to gather in the world, placed by Economy/Editor/EconomyBuild when the scene is built.</summary>
    public class GatherSpot : MonoBehaviour
    {
        [Tooltip("Goods id it gives: wood, herb, mushroom, shell, crystal, stone, flower, or a find from the sea bed.")]
        public string item = "wood";
        [Tooltip("Unique number; keys the saved day it was picked.")]
        public int id;
        public int amount = 1;
        [Tooltip("Chance of a gem with it (B422): the gem mine's rocks, the cave's crystals, a pearl in a shell.")]
        [Range(0f, 1f)] public float gemChance;
        [Tooltip("True in the gem mine: a diamond pickaxe always finds a gem here.")]
        public bool mine;
        [Tooltip("Gems a sea gem is worth (B1524): pearls, aquamarine and sea opal, which are not found in the gem mine.")]
        public int seaGems;

        public string Key => "gather_" + id;
    }
}
