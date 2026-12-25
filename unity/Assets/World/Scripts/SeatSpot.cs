using System.Collections.Generic;
using UnityEngine;

namespace World
{
    /// <summary>A place to sit on a seat that is built into a bigger model (user, Dec 25, 2026, B1444: "can't sit on
    /// couches in Grand Hotel", "need to be able to sit on all such things"): a sofa cushion, a chair, a bench place, a
    /// pew, a stool or a theater seat inside a shop, a home, a landmark, the mer city or the Grand Theater.
    /// The builders in Tools/world and Tools/theater write one per place into World/Data/seats.json, and the scene build
    /// adds them under each placed model (WorldTown.AddSeats). This object stands at the middle of the seat's top and
    /// faces the way a sitter faces; it has no collider, so no ray or trigger ever meets it.
    /// RanchPlayer finds the ones near you through All.</summary>
    [ExecuteAlways]                                     // listed in the editor too, for the build's stills and check
    public class SeatSpot : MonoBehaviour
    {
        /// <summary>Width (across the sitter), depth (front to back) and height of the seat top over its floor.</summary>
        public float width = 0.5f, depth = 0.45f, height = 0.45f;
        /// <summary>False for a stool or a bench with no back: you may sit facing either way.</summary>
        public bool back = true;
        /// <summary>Someone who sits here while they are showing (a theater audience member); the seat is free otherwise.</summary>
        public GameObject takenBy;
        /// <summary>The placed model this seat is part of.</summary>
        public Transform model;
        public bool Free => enabled && (takenBy == null || !takenBy.activeInHierarchy);

        static readonly List<SeatSpot> all = new List<SeatSpot>();
        /// <summary>Every seat place in a part of the world that is loaded and showing.</summary>
        public static IReadOnlyList<SeatSpot> All => all;

        void OnEnable() { all.Add(this); }
        void OnDisable() { all.Remove(this); }
    }
}
