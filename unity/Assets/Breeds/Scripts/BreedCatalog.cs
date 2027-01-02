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
            /// <summary>The white painted on this coat: how high on each leg (meters), and on the face.</summary>
            public Mark mark;
            public Color Tint => Col(tint);
            public Color Hair => Col(hair);
            static Color Col(float[] c) => c != null && c.Length >= 3 ? new Color(c[0], c[1], c[2]) : Color.white;
        }
        [Serializable] public class Mark { public float[] legs; public FaceMark face; }
        [Serializable] public class FaceMark { public string kind; public float width; }
        [Serializable] public class Breed
        {
            public string name, about, model;
            public int price;
            public bool rack;
            /// <summary>Only for the creator's starter, which keeps its own body: never sold, bred or in the herds.</summary>
            public bool starterOnly;
            public float size = 1f, legLength = 1f, wide = 1f, deep = 1f, neck = 1f, legs = 1f;
            /// <summary>Feathering, the long hair on the lower legs of heavy breeds: 0 none, 1 a Clydesdale's.</summary>
            public float feather;
            /// <summary>Mane cut: "" as grown, "pulled" (shortened and neat), "roached" (cropped close, the Fjord). "foal" is made for every breed and worn by its young foals.</summary>
            public string mane;
            /// <summary>Tail cut: "" as grown, "banged" (cut square above the hocks), "thin" (sparse and narrow).</summary>
            public string tail;
            public Edit[] edits;
            public Coat[] coats;
        }
        [Serializable] public class Role { public string role, bone; }
        [Serializable] public class Rig
        {
            public string model;
            public Role[] roles;
            public string[] body, neck, legs;
            /// <summary>Lower-leg bones (cannon, pastern, hoof) that feathering hangs from.</summary>
            public string[] feather;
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

        static Breed[] all;
        /// <summary>Every breed of the game (starter-only shapes left out).</summary>
        public static Breed[] All => all ??= Data.breeds.Where(b => b != null && !b.starterOnly).ToArray();
        public static string[] Names => All.Select(b => b.name).ToArray();
        public static Breed Find(string name) => All.FirstOrDefault(b => string.Equals(b.name, name, StringComparison.OrdinalIgnoreCase));

        /// <summary>The breed's shape for a horse of this model: its own entry when the model matches, else a
        /// starter-only entry of that name for the model (the creator's starter Morgan on the Akhal-Teke body).</summary>
        public static Breed FindFor(string name, string model)
        {
            var b = Find(name);
            if (b == null || b.model == model || string.IsNullOrEmpty(model)) return b;
            return Data.breeds.FirstOrDefault(x => x != null && x.model == model && string.Equals(x.name, name, StringComparison.OrdinalIgnoreCase)) ?? b;
        }
        public static Rig RigFor(string model) => Data.rigs.FirstOrDefault(r => r.model == model);
    }
}
