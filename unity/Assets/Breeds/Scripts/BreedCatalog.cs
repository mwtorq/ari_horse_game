using System;
using System.Linq;
using UnityEngine;

namespace Breeds
{
    /// <summary>
    /// The horse breeds of the game, read from Resources/Breeds/breeds.json. The scene builder, the character
    /// creator and the horse dealer all read this one list. Each breed is one of the two rigged horse models
    /// reshaped (see HorseBreed) with its own coats.
    /// </summary>
    public static class BreedCatalog
    {
        [Serializable] public class Edit { public string bone; public float pitch; public float scale = 1f; }
        [Serializable] public class Coat
        {
            public string name, source, texture;
            public float[] tint, hair;
            public Color Tint => Col(tint);
            public Color Hair => Col(hair);
            static Color Col(float[] c) => c != null && c.Length >= 3 ? new Color(c[0], c[1], c[2]) : Color.white;
        }
        [Serializable] public class Breed
        {
            public string name, about, model;
            public int price;
            public bool rack;
            public float size = 1f, legLength = 1f, wide = 1f, deep = 1f, neck = 1f, legs = 1f;
            public Edit[] edits;
            public Coat[] coats;
        }
        [Serializable] public class Role { public string role, bone; }
        [Serializable] public class Rig
        {
            public string model;
            public Role[] roles;
            public string[] body, neck, legs;
            public string Bone(string role) => roles?.FirstOrDefault(r => r.role == role)?.bone ?? role;
        }
        [Serializable] class File { public Breed[] breeds; public Rig[] rigs; }

        static File data;

        static File Data
        {
            get
            {
                if (data == null)
                {
                    var ta = Resources.Load<TextAsset>("Breeds/breeds");
                    data = ta != null ? JsonUtility.FromJson<File>(ta.text) : new File();
                    data.breeds ??= new Breed[0];
                    data.rigs ??= new Rig[0];
                }
                return data;
            }
        }

        public static Breed[] All => Data.breeds;
        public static string[] Names => Data.breeds.Select(b => b.name).ToArray();
        public static Breed Find(string name) => Data.breeds.FirstOrDefault(b => string.Equals(b.name, name, StringComparison.OrdinalIgnoreCase));
        public static Rig RigFor(string model) => Data.rigs.FirstOrDefault(r => r.model == model);
    }
}
