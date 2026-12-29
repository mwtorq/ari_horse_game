using UnityEngine;

namespace People
{
    /// <summary>Name and job of a person in town (game-design-42 items 30-39), for dialogue and shop wiring.</summary>
    public class PersonInfo : MonoBehaviour
    {
        public string displayName;
        public string role;
        /// <summary>Where this person belongs: town, ranch, farm_heather, farm_arianna, farm_liz, farm_maxenne, farm_alexis, dressage, jump, racetrack, barrel, underwater.</summary>
        public string place;
    }
}
