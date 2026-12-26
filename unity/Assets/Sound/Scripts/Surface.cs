using System;
using System.Collections.Generic;
using UnityEngine;

namespace GameSound
{
    /// <summary>What a hoof or foot lands on. Every surface has its own folder of sounds under Resources/Sound.</summary>
    public enum Surface
    {
        Grass, DryGrass, Dirt, Mud, Gravel, Sand, Snow, Ice, Water,
        Wood, Straw, Stone, Concrete, Metal
    }

    /// <summary>
    /// Put this on any collider (or a parent of it) to say what it sounds like underfoot. It wins over the
    /// material-name guess. On a trigger collider it marks shallow water, a mud patch or a snow drift.
    /// </summary>
    public class SurfaceTag : MonoBehaviour
    {
        public Surface surface = Surface.Wood;
    }

    /// <summary>Maps texture, material, terrain-layer and object names to surfaces, and gives each surface a fallback.</summary>
    public static class SurfaceRules
    {
        // Checked in order; the first keyword found in the lower-case name wins. Specific words come first.
        static readonly (string word, Surface surface)[] Words =
        {
            ("water", Surface.Water), ("puddle", Surface.Water), ("stream", Surface.Water), ("shallows", Surface.Water),
            ("mud", Surface.Mud), ("swamp", Surface.Mud), ("bog", Surface.Mud),
            ("snow", Surface.Snow), ("ice_", Surface.Ice), ("icy", Surface.Ice), ("frozen", Surface.Ice), ("frost", Surface.Snow), ("tundra", Surface.Snow),
            ("sand", Surface.Sand), ("beach", Surface.Sand), ("seabed", Surface.Sand), ("dune", Surface.Sand), ("desert", Surface.Sand), ("arena", Surface.Sand),
            ("gravel", Surface.Gravel), ("pebble", Surface.Gravel), ("shingle", Surface.Gravel),
            ("hay", Surface.Straw), ("straw", Surface.Straw), ("bedding", Surface.Straw), ("stall", Surface.Straw),
            ("concrete", Surface.Concrete), ("asphalt", Surface.Concrete), ("pavement", Surface.Concrete),
            ("sidewalk", Surface.Concrete), ("road", Surface.Concrete), ("tile", Surface.Concrete),
            ("cobble", Surface.Stone), ("brick", Surface.Stone), ("stone", Surface.Stone), ("rock", Surface.Stone),
            ("slate", Surface.Stone), ("marble", Surface.Stone), ("cave", Surface.Stone),
            ("iron", Surface.Metal), ("metal", Surface.Metal), ("steel", Surface.Metal), ("corrugated", Surface.Metal),
            ("trough", Surface.Metal), ("grate", Surface.Metal),
            ("plank", Surface.Wood), ("wood", Surface.Wood), ("board", Surface.Wood), ("deck", Surface.Wood),
            ("porch", Surface.Wood), ("bridge", Surface.Wood), ("floor", Surface.Wood), ("fence", Surface.Wood),
            ("barn", Surface.Wood), ("house", Surface.Wood), ("ramp", Surface.Wood), ("jump", Surface.Wood),
            ("dry", Surface.DryGrass), ("straw_grass", Surface.DryGrass), ("stubble", Surface.DryGrass),
            ("grass", Surface.Grass), ("lawn", Surface.Grass), ("turf", Surface.Grass), ("meadow", Surface.Grass),
            ("pasture", Surface.Grass), ("moss", Surface.Grass), ("forest", Surface.Grass), ("leaf", Surface.Grass),
            ("path", Surface.Dirt), ("dirt", Surface.Dirt), ("lane", Surface.Dirt), ("soil", Surface.Dirt),
            ("earth", Surface.Dirt), ("track", Surface.Dirt), ("trail", Surface.Dirt), ("ground", Surface.Dirt),
        };

        /// <summary>Guess a surface from any name; false if no keyword matched.</summary>
        public static bool TryFromName(string name, out Surface surface)
        {
            surface = Surface.Dirt;
            if (string.IsNullOrEmpty(name)) return false;
            string n = name.ToLowerInvariant();
            foreach (var w in Words)
                if (n.Contains(w.word)) { surface = w.surface; return true; }
            return false;
        }

        /// <summary>
        /// The surfaces to try, best first, when a sound set is missing: dry grass falls back to grass then dirt,
        /// straw to dirt, and so on. Dirt is always last so there is always something to play.
        /// </summary>
        public static IEnumerable<Surface> Fallbacks(Surface s)
        {
            yield return s;
            switch (s)
            {
                case Surface.DryGrass: yield return Surface.Grass; break;
                case Surface.Mud: yield return Surface.Water; break;
                case Surface.Ice: yield return Surface.Snow; yield return Surface.Stone; break;
                case Surface.Snow: yield return Surface.Sand; break;
                case Surface.Concrete: yield return Surface.Stone; break;
                case Surface.Metal: yield return Surface.Wood; break;
                case Surface.Straw: yield return Surface.DryGrass; yield return Surface.Grass; break;
                case Surface.Water: yield return Surface.Mud; break;
                case Surface.Sand: yield return Surface.Gravel; break;
            }
            if (s != Surface.Dirt) yield return Surface.Dirt;
        }

        /// <summary>How much a surface muffles an impact (0 hard, 1 very soft); used for volume when sounds are shared.</summary>
        public static float Softness(Surface s)
        {
            switch (s)
            {
                case Surface.Concrete: case Surface.Stone: case Surface.Metal: case Surface.Ice: return 0f;
                case Surface.Wood: return 0.15f;
                case Surface.Gravel: case Surface.Dirt: return 0.4f;
                case Surface.DryGrass: case Surface.Grass: return 0.6f;
                case Surface.Sand: case Surface.Straw: case Surface.Snow: case Surface.Mud: case Surface.Water: return 0.75f;
            }
            return 0.5f;
        }
    }
}
