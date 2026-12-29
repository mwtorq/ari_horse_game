using UnityEngine;

namespace Economy
{
    /// <summary>One thing to gather in the world, placed by Economy/Editor/EconomyBuild when the scene is built.</summary>
    public class GatherSpot : MonoBehaviour
    {
        [Tooltip("Goods id it gives: wood, herb, mushroom, shell, crystal, stone, flower, a find from the sea bed, or treasure in the Sunken Ship.")]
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
        [Tooltip("Coins it pays (B1536): the chests and loose coins in the Sunken Ship.")]
        public int coins;
        [Tooltip("Bag item needed to open it, such as the captain's key; empty for none.")]
        public string needs = "";
        [Tooltip("True for a thing there is only one of (the key, the ship's log): gone for good once it is in the bag.")]
        public bool once;
        [Tooltip("When it is ripe: a bit per season (1 spring, 2 summer, 4 fall, 8 winter); 0 for all year.")]
        public int ripe;
        [Tooltip("Game days until it can be picked again; 0 for the usual two.")]
        public int regrow;
        [Tooltip("How far over it the sparkle shows, in meters.")]
        public float glint = 0.45f;
        [Tooltip("How many spots of this kind show at once, at random places that change each game day; 0 shows them all (Copper Pond, B1691).")]
        public int roams;
        [Tooltip("Where it can come up (B1890): it takes a random free one each time it grows back. Null for one that stays put.")]
        public GatherBed bed;
        [Tooltip("Shown while this is picked, such as the empty chest.")]
        public GameObject after;

        /// <summary>Shows the find, or what is left of it.</summary>
        public void Show(bool on)
        {
            gameObject.SetActive(on);
            if (after != null) after.SetActive(!on);
        }

        /// <summary>Whether it is there to pick in this season.</summary>
        public bool RipeIn(Rider.Seasons.Season s) => ripe == 0 || (ripe & (1 << (int)s)) != 0;

        public string Key => "gather_" + id;
        /// <summary>Which of its bed's places it took, and for which picking.</summary>
        public string PlaceKey => "gather_at_" + id;
        public string PlacedForKey => "gather_for_" + id;
    }
}
