using System;
using System.Collections.Generic;
using UnityEngine;

namespace Pets
{
    /// <summary>
    /// The tricks pets learn, one for each bond level (B1797; user, Dec 27, 2026: "make bond levels. up to level 5 they learn a new
    /// trick - level appropriate and animal (dog/cat)/breed appropriate", and "make good movements").
    /// The movements are in Resources/Pets/tricks.json (Tools/pets/build_tricks.py), with how high each body is held so that no part of
    /// it sinks into the floor. Two tricks are walked instead: a circle and a figure eight around you (PetPlay).
    /// </summary>
    public static class PetTricks
    {
        public const int Levels = 5;

        [Serializable] public class Track
        {
            public string part = "", axis = "";
            public float[] t = new float[0], v = new float[0];

            public float At(float s)
            {
                if (t.Length == 0) return 0f;
                if (s <= t[0]) return v[0];
                for (int i = 1; i < t.Length; i++)
                    if (s <= t[i]) return Mathf.SmoothStep(v[i - 1], v[i], (s - t[i - 1]) / Mathf.Max(1e-6f, t[i] - t[i - 1]));
                return v[v.Length - 1];
            }
        }

        [Serializable] public class Trick
        {
            public string id = "", pose = "";
            public float seconds = 1f;
            public float[] barks = new float[0];
            public Track[] tracks = new Track[0];
        }

        [Serializable] public class Floor { public string key = ""; public float[] y = new float[0]; }
        [Serializable] class Book { public float rate = 12f; public Trick[] tricks = new Trick[0]; public Floor[] floors = new Floor[0]; }

        static Book book;
        static readonly Dictionary<string, float[]> floors = new Dictionary<string, float[]>();

        static Book Read()
        {
            if (book != null) return book;
            var file = Resources.Load<TextAsset>("Pets/tricks");
            if (file == null) Debug.LogWarning("[Pets] no tricks file");
            book = file != null ? JsonUtility.FromJson<Book>(file.text) : new Book();
            foreach (var f in book.floors) floors[f.key] = f.y;
            return book;
        }

        public static Trick Find(string id) { foreach (var t in Read().tricks) if (t.id == id) return t; return null; }

        /// <summary>How much higher this body is held at a moment of the trick, so that its lowest part just touches the floor.</summary>
        internal static float Rise(string id, string body, float s)
        {
            Read();
            if (!floors.TryGetValue(id + "/" + body, out var y) || y.Length == 0) return 0f;
            float k = Mathf.Clamp(s * book.rate, 0f, y.Length - 1);
            int a = (int)k;
            return Mathf.Lerp(y[a], y[Mathf.Min(a + 1, y.Length - 1)], k - a);
        }

        // ------------------------------------------------------------------ who learns what

        static readonly Dictionary<string, string[]> learns = new Dictionary<string, string[]>
        {
            { "corgi", new[] { "sit", "paw", "spin", "roll", "circle" } },                  // a herder
            { "shepherd", new[] { "sit", "speak", "paw", "crawl", "dead" } },              // a working dog
            { "jackrussell", new[] { "sit", "spin", "beg", "jump", "flip" } },             // an acrobat
            { "yorkie", new[] { "sit", "paw", "spin", "beg", "dance" } },
            { "greatdane", new[] { "sit", "down", "paw", "bow", "tall" } },
            { "dalmatian", new[] { "sit", "paw", "bow", "jump", "circle" } },              // a coach dog
            { "bernese", new[] { "sit", "down", "paw", "roll", "dead" } },
            { "bordercollie", new[] { "sit", "highfive", "spin", "crawl", "weave" } },
            { "black", new[] { "sit", "paw", "spin", "jump", "dance" } },
            { "tabby", new[] { "sit", "highfive", "spin", "beg", "jump" } },
            { "calico", new[] { "sit", "paw", "spin", "beg", "roll" } },
            { "siamese", new[] { "sit", "speak", "paw", "jump", "dance" } },               // the talker
            { "british", new[] { "sit", "down", "paw", "beg", "roll" } },                  // never in a hurry
            { "russian", new[] { "sit", "paw", "spin", "beg", "dance" } },
            { "white", new[] { "sit", "paw", "beg", "jump", "dance" } },
        };

        /// <summary>The five tricks of a breed, in the order it learns them: number 0 at level 1.</summary>
        public static string[] Of(PetInfo p) => learns.TryGetValue(p.Kind.id, out var l) ? l : learns["corgi"];

        public static List<string> Known(PetInfo p)
        {
            var l = new List<string>(Of(p));
            return l.GetRange(0, Mathf.Clamp(p.level, 1, l.Count));
        }

        public static string Name(string id, bool cat)
        {
            switch (id)
            {
                case "sit": return "Sit";
                case "down": return "Lie down";
                case "speak": return cat ? "Meow" : "Speak";
                case "paw": return "Shake paws";
                case "highfive": return "High five";
                case "beg": return "Sit pretty";
                case "bow": return "Take a bow";
                case "spin": return "Spin";
                case "roll": return "Roll over";
                case "dead": return "Play dead";
                case "crawl": return "Crawl";
                case "jump": return "Jump";
                case "flip": return "Back flip";
                case "tall": return "Stand up tall";
                case "dance": return "Dance";
                case "circle": return "Circle around you";
                case "weave": return "Figure eight";
                default: return id;
            }
        }
    }
}
