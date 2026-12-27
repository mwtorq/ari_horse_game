using System.Collections.Generic;

namespace Pets
{
    /// <summary>
    /// The dogs and cats of the Pet Adoption Center (B1718; user, Dec 26, 2026: "you can adopt dogs or cats that stay
    /// in your ranch house with you", "puppies, kittens, adults", the eight dog breeds and seven cats, and "all dogs
    /// should come in different colors appropriate for that breed").
    /// A coat's picture is Resources/Pets/Coats/PIC.jpg (Tools/pets/paint_coats.py) and its body is
    /// Resources/Pets/Models/BODY_adult or BODY_young (Tools/pets/build_pets.py).
    /// </summary>
    public static class PetKinds
    {
        public class Coat
        {
            public string id, name, picture, body;
            /// <summary>The puppy's body is unwrapped another way than the adult's, so it has a picture of its own.</summary>
            public bool ownYoung;
            public string Picture(bool young) => "Pets/Coats/" + picture + (young && ownYoung ? "_young" : "");
        }

        public class Kind
        {
            public string id, name, about;
            public bool cat;
            public Coat[] coats;
        }

        static Kind Dog(string id, string name, string about, bool ownYoung, params (string id, string name)[] coats)
        {
            var list = new Coat[coats.Length];
            for (int i = 0; i < coats.Length; i++)
                list[i] = new Coat { id = coats[i].id, name = coats[i].name, picture = id + "_" + coats[i].id, body = id, ownYoung = ownYoung };
            return new Kind { id = id, name = name, about = about, coats = list };
        }

        static Kind Cat(string id, string name, string about, string body, params (string id, string name)[] coats)
        {
            var list = new Coat[coats.Length];
            for (int i = 0; i < coats.Length; i++)
                list[i] = new Coat { id = coats[i].id, name = coats[i].name, picture = "cat_" + coats[i].id, body = body };
            return new Kind { id = id, name = name, about = about, cat = true, coats = list };
        }

        public static readonly Kind[] All =
        {
            Dog("corgi", "Corgi", "Short legs, big ears, herds everyone to the kitchen.", false,
                ("red", "Red and white"), ("sable", "Sable"), ("tri", "Black, tan and white"), ("fawn", "Fawn and white")),
            Dog("shepherd", "German Shepherd", "Smart and loyal, always knows where you are.", false,
                ("tan", "Black and tan"), ("red", "Black and red"), ("sable", "Sable"), ("black", "Solid black"), ("white", "White")),
            Dog("jackrussell", "Jack Russell", "A small dog with a big dog's day planned.", false,
                ("tan", "White and tan"), ("black", "White and black"), ("tri", "White, black and tan"), ("lemon", "White and lemon")),
            Dog("yorkie", "Yorkie", "Tiny, silky and sure that the sofa is theirs.", false,
                ("bluetan", "Blue and tan"), ("bluegold", "Blue and gold"), ("blacktan", "Black and tan"), ("blackgold", "Black and gold")),
            Dog("greatdane", "Great Dane", "As tall as a pony foal, and as gentle.", true,
                ("fawn", "Fawn"), ("brindle", "Brindle"), ("blue", "Blue"), ("black", "Black"), ("harlequin", "Harlequin"), ("mantle", "Mantle"), ("merle", "Merle")),
            Dog("dalmatian", "Dalmatian", "Coach dogs once ran beside horses all day.", true,
                ("black", "Black spots"), ("liver", "Liver spots"), ("lemon", "Lemon spots")),
            Dog("bernese", "Bernese Mountain Dog", "A big, calm farm dog who leans on friends.", false,
                ("rust", "Black, rust and white"), ("tan", "Black, tan and white")),
            Dog("bordercollie", "Border Collie", "Quick, bright and happiest with a job.", false,
                ("black", "Black and white"), ("red", "Red and white"), ("merle", "Blue merle"), ("tri", "Black, tan and white"), ("sable", "Sable and white")),
            Cat("black", "Black cat", "Quiet feet and golden eyes.", "slimcat", ("black", "Black")),
            Cat("tabby", "Tabby", "Every barn's favorite mouser.", "slimcat", ("tabbybrown", "Brown tabby"), ("tabbygray", "Silver tabby"), ("tabbyorange", "Orange tabby")),
            Cat("calico", "Calico", "Three colors and one strong opinion.", "slimcat", ("calico", "Calico")),
            Cat("siamese", "Siamese", "Blue eyes, and a lot to say.", "siamese", ("siameseseal", "Seal point"), ("siameseblue", "Blue point")),
            Cat("british", "British Shorthair", "Round, plush and never in a hurry.", "british", ("british", "Blue"), ("britishwhite", "Blue and white")),
            Cat("russian", "Russian Blue", "Shy at first, then always beside you.", "slimcat", ("russian", "Blue")),
            Cat("white", "White cat", "Snow white, and knows it.", "slimcat", ("white", "White")),
        };

        public static int Find(string id)
        {
            for (int i = 0; i < All.Length; i++) if (All[i].id == id) return i;
            return -1;
        }

        /// <summary>The kinds that are cats, or the ones that are dogs, as places in All.</summary>
        public static List<int> Of(bool cat)
        {
            var list = new List<int>();
            for (int i = 0; i < All.Length; i++) if (All[i].cat == cat) list.Add(i);
            return list;
        }

        static readonly string[] Boys = { "Biscuit", "Scout", "Max", "Cooper", "Finn", "Rusty", "Otis", "Bear", "Jasper", "Murphy", "Ziggy", "Oliver", "Gus", "Milo", "Cedar", "Banjo" };
        static readonly string[] Girls = { "Daisy", "Maple", "Willow", "Penny", "Hazel", "Luna", "Poppy", "Ruby", "Clover", "Olive", "Honey", "Juniper", "Sadie", "Birdie", "Pepper", "Ginger" };

        /// <summary>The name a pet has at the center, until you give it yours.</summary>
        public static string NameFor(int seed, bool male)
        {
            var from = male ? Boys : Girls;
            return from[(seed & 0x7fffffff) % from.Length];
        }
    }

    /// <summary>One dog or cat: what it is and, once it is yours, what you named it.</summary>
    public class PetInfo
    {
        public int kind, coat;
        public bool young, male;
        public string name = "";
        /// <summary>How far it is from one bond level to the next, 0 to 1. Food, treats, play and pats fill it, and a day without food
        /// takes some away, but never a level (B1797; user, Dec 27, 2026: "if you don't feed as necessary, bond amount (but not
        /// level) goes down").</summary>
        public float bond = 0.3f;
        /// <summary>The bond level, 1 to 5: each brings a new trick.</summary>
        public int level = 1;
        /// <summary>The last game day it has food for.</summary>
        public int fed;
        /// <summary>The game day its pats, games and treats below were counted on.</summary>
        public int funDay;
        public int pats, games, treats;
        /// <summary>Out with you, not at home (B1744 to B1746), until you send it home: kept in the save (B1786).</summary>
        public bool along;

        /// <summary>The game day it came home, or 0 when not known yet: a puppy or kitten grows up from there (B1793).</summary>
        public int home;

        /// <summary>Game days from coming home to grown up.</summary>
        public const int GrowDays = 5;
        /// <summary>Days until a puppy or kitten is grown up, at least 1.</summary>
        public int DaysLeft(int today) => UnityEngine.Mathf.Clamp(home > 0 ? home + GrowDays - today : GrowDays, 1, GrowDays);

        public PetKinds.Kind Kind => PetKinds.All[kind];
        public PetKinds.Coat Coat => Kind.coats[coat];
        public bool Cat => Kind.cat;
        /// <summary>"puppy", "kitten", "dog" or "cat".</summary>
        public string Word => young ? (Cat ? "kitten" : "puppy") : Cat ? "cat" : "dog";
        public string Body => Coat.body + (young ? "_young" : "_adult");
        /// <summary>What the center asks for its care: little ones need more shots and food.</summary>
        public int Fee => young ? 40 : 25;
        /// <summary>"Corgi puppy", "Tabby kitten", "Black cat", "Great Dane".</summary>
        public string Title
        {
            get
            {
                string n = Kind.name;
                if (!young) return n;
                return (n.EndsWith(" cat") ? n.Substring(0, n.Length - 4) : n.EndsWith(" Dog") ? n.Substring(0, n.Length - 4) : n) + " " + Word;
            }
        }
        public string Line => $"{Coat.name}, {(male ? "boy" : "girl")}";
        public string Key => Kind.id + "|" + Coat.id + "|" + (young ? "y" : "a") + "|" + (male ? "m" : "f");

        /// <summary>Reads Key back, or null when the pet it names is not in the game.</summary>
        public static PetInfo Read(string key)
        {
            var p = (key ?? "").Split('|');
            if (p.Length < 4) return null;
            int k = PetKinds.Find(p[0]);
            if (k < 0) return null;
            var info = new PetInfo { kind = k, young = p[2] == "y", male = p[3] == "m" };
            for (int i = 0; i < info.Kind.coats.Length; i++) if (info.Kind.coats[i].id == p[1]) info.coat = i;
            return info;
        }

        public PetInfo Copy() => (PetInfo)MemberwiseClone();
    }
}
