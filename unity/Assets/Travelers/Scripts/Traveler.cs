using System.Collections.Generic;
using UnityEngine;

namespace Travelers
{
    /// <summary>
    /// One traveler on the road (B790): who they are, what they sell, what they buy and the errand they may ask for.
    /// Drawn fresh each time one rides out, so no two days on the roads are the same.
    /// </summary>
    public class Traveler
    {
        public class Offer { public string id; public int price, left; }
        public class Errand
        {
            public bool deliver;            // true: carry something to a named person; false: bring items here
            public string item, what;       // fetch: Goods id; deliver: "letter", "parcel", ...
            public int need, coins, xp;
            public bool accepted, done;
            public float until;             // fetch: game hour the traveler waits until
        }

        public TravelerHorse horse;
        public string name, kind;
        public bool girl, english;
        public int pace = 1;
        public readonly List<Offer> stock = new List<Offer>();
        public readonly List<Offer> wants = new List<Offer>();
        public Errand errand;
        public string greeting, tip;
        // TravelerRoads' state.
        public bool turning;
        public float turnAt, turnedAt = -100f;
        public bool talkedOnce;
        // On the road: a hello as you pass, a rest now and then, a stretch at a trot.
        public float hailAgainAt, hailUntil, restAt, restUntil, trotAt, trotUntil;
        public string hail = "";
        public bool Resting => UnityEngine.Time.time < restUntil;

        public string Title => $"{name}, {kind}";

        static readonly string[] GirlNames = { "Maggie", "Mabel", "Clara", "Bess", "Hattie", "Iris", "Opal", "Lucy", "Elsie", "Tess", "Dora", "Lottie", "Wren", "Faye" };
        static readonly string[] BoyNames = { "Jed", "Roy", "Eli", "Cal", "Otis", "Clem", "Abe", "Silas", "Jasper", "Wade", "Ned", "Cyrus", "Rhett", "Luke" };
        static readonly string[] Kinds = { "peddler", "trail rider", "mail rider", "camp cook" };

        // Road goods, a little dearer than in town (Economy.Store prices), as a peddler would sell them.
        static readonly (string id, int price)[] RoadGoods =
        {
            ("apple", 6), ("sugar", 2), ("carrot", 3), ("springwater", 16), ("lemonade", 10), ("powergrain", 27),
            ("mash", 33), ("calmtea", 30), ("gallop", 45), ("springstep", 45), ("treat", 5),
        };
        // What travelers buy, for more than a shop pays (Economy.Goods sell prices).
        static readonly string[] Wanted = { "herb", "mushroom", "flower", "wood", "stone", "shell", "crystal" };
        static readonly (string id, int need)[] Fetches = { ("herb", 3), ("mushroom", 2), ("flower", 3), ("wood", 2), ("stone", 4) };
        static readonly string[] Parcels = { "letter", "parcel", "small package", "bundle of letters" };

        static readonly string[] Tips =
        {
            "The desert is far to the southwest, and the tundra to the southeast. Bring water for your horse.",
            "The city is a long ride to the northeast. The roads there are good.",
            "Wild herds graze out past the fences. Go slowly, and they may let you close.",
            "There are caves by the roads if you know where to look. Some have crystals in them.",
            "The gem mine is out to the northeast, past the dark forest.",
            "If night catches you on the road, the homesteads will put you up.",
            "Town has a notice board. The championships pay well.",
            "Herbs and mushrooms grow in the forests. A cook will always buy them.",
        };

        public static Traveler Make(System.Random rng, TravelerHorse horse)
        {
            var t = new Traveler { horse = horse };
            t.girl = rng.Next(2) == 0;
            var names = t.girl ? GirlNames : BoyNames;
            t.name = names[rng.Next(names.Length)];
            // A name a townsperson already has would be confusing: pick another.
            for (int k = 0; k < 6 && TravelerTalk.NameTaken(t.name); k++) t.name = names[rng.Next(names.Length)];
            int roll = rng.Next(100);
            t.kind = roll < 34 ? Kinds[0] : roll < 68 ? Kinds[1] : roll < 84 ? Kinds[2] : Kinds[3];
            t.english = rng.Next(100) < 35;
            t.pace = t.kind == "mail rider" ? 2 : rng.Next(100) < 20 ? 2 : 1;

            // Goods to sell: a peddler carries several; others a little or nothing.
            int sells = t.kind == "peddler" ? rng.Next(3, 6) : t.kind == "trail rider" ? rng.Next(0, 3) : t.kind == "camp cook" ? 1 : 0;
            var pool = new List<(string id, int price)>(RoadGoods);
            if (t.kind == "camp cook") pool = new List<(string, int)> { ("apple", 5), ("lemonade", 9) };
            for (int i = 0; i < sells && pool.Count > 0; i++)
            {
                var g = pool[rng.Next(pool.Count)];
                pool.Remove(g);
                t.stock.Add(new Offer { id = g.id, price = g.price, left = rng.Next(2, 6) });
            }
            // Goods to buy: cooks and peddlers pay more than the shops.
            int buys = t.kind == "camp cook" ? 3 : t.kind == "peddler" ? 2 : t.kind == "trail rider" ? rng.Next(0, 2) : 0;
            var want = new List<string>(Wanted);
            if (t.kind == "camp cook") want = new List<string> { "herb", "mushroom", "wood", "flower" };
            for (int i = 0; i < buys && want.Count > 0; i++)
            {
                string id = want[rng.Next(want.Count)];
                want.Remove(id);
                var it = Economy.Goods.Get(id);
                if (it == null) continue;
                float lift = t.kind == "camp cook" ? 1.6f : 1.35f;
                t.wants.Add(new Offer { id = id, price = Mathf.Max(it.sell + 1, Mathf.RoundToInt(it.sell * lift)), left = rng.Next(3, 8) });
            }
            // An errand: mail riders always have something to carry; others sometimes need a hand.
            int errandChance = t.kind == "mail rider" ? 100 : t.kind == "trail rider" ? 55 : t.kind == "camp cook" ? 60 : 30;
            if (rng.Next(100) < errandChance)
            {
                bool deliver = t.kind == "mail rider" || (t.kind == "peddler" && rng.Next(2) == 0) || (t.kind == "trail rider" && rng.Next(3) == 0);
                if (deliver && !TravelerTalk.Carrying)
                    t.errand = new Errand { deliver = true, what = Parcels[rng.Next(Parcels.Length)] };
                else if (!deliver || t.kind != "mail rider")
                {
                    var f = t.kind == "camp cook" ? Fetches[rng.Next(3)] : Fetches[rng.Next(Fetches.Length)];
                    var it = Economy.Goods.Get(f.id);
                    int coins = (it != null ? it.sell : 5) * f.need * 2 + 10;
                    t.errand = new Errand { deliver = false, item = f.id, need = f.need, coins = coins, xp = 12 + f.need * 2 };
                }
            }

            float hour = Ranch.RanchClock.Instance != null ? Ranch.RanchClock.Instance.hour : 12f;
            string part = hour < 12f ? "morning" : hour < 17f ? "afternoon" : "evening";
            string[] hello =
            {
                $"Good {part}! Fine day to be on the road.",
                $"Well, hello there. Not many riders out this way.",
                $"Good {part} to you. That's a handsome horse you have.",
                $"Hello! I've been riding since first light.",
            };
            t.greeting = hello[rng.Next(hello.Length)];
            t.tip = Tips[rng.Next(Tips.Length)];
            return t;
        }

        /// <summary>A plain, everyday outfit for the rider figure, in ranch colors, and English or Western boots to suit the tack.</summary>
        public void Dress()
        {
            var fig = horse != null ? horse.Rider : null;
            var app = fig != null ? fig.GetComponent<People.RiderAppearance>() : null;
            if (app == null) return;
            var r = new System.Random(name.GetHashCode() ^ System.Environment.TickCount);
            // Dressed for the season: tees and light shirts in summer, sweaters and jackets in fall and winter.
            var season = Rider.Seasons.Now;
            string[] shirts =
                season == Rider.Seasons.Season.Summer ? new[] { "redPlaid", "bluePlaid", "chambrayShirt", "sageShirt", "blueOxford", "pinkOxford", "whiteTee", "navyTee", "forestTee", "skyTee", "blackTee", "roseTee", "sunflowerTee", "coralTee", "tealTee", "lavenderTee", "blackShirt" } :
                season == Rider.Seasons.Season.Winter ? new[] { "creamSweater", "oatmealSweater", "charcoalSweater", "navySweater", "forestSweater", "burgundySweater", "roseSweater", "mustardSweater", "denimJacket", "oliveJacket", "redJacket" } :
                season == Rider.Seasons.Season.Fall ? new[] { "greenFlannel", "redPlaid", "bluePlaid", "oatmealSweater", "denimJacket", "oliveJacket", "charcoalSweater", "mustardSweater", "burgundySweater", "chambrayShirt", "blackShirt" } :
                new[] { "redPlaid", "bluePlaid", "greenFlannel", "chambrayShirt", "sageShirt", "creamSweater", "roseSweater", "denimJacket", "blueOxford", "pinkOxford", "navySweater", "tealTee", "skyTee" };
            // Each trade leans to its own look: the mail rider in a plain blue or navy, the camp cook in plaid
            // and flannel, and on a cool day an English trail rider may wear a tweedy blazer.
            bool warm = season == Rider.Seasons.Season.Summer;
            if (kind == "mail rider" && r.Next(3) < 2)
                shirts = warm ? new[] { "blueOxford", "chambrayShirt", "navyTee", "skyTee" } : new[] { "navySweater", "denimJacket", "blueOxford", "chambrayShirt" };
            else if (kind == "camp cook" && r.Next(2) == 0)
                shirts = warm ? new[] { "redPlaid", "bluePlaid", "whiteTee", "greenFlannel" } : new[] { "redPlaid", "greenFlannel", "bluePlaid", "oatmealSweater" };
            else if (english && !warm && r.Next(4) == 0)
                shirts = new[] { "camelBlazer", "charcoalBlazer" };
            string[] westernPants = { "westernJeans", "indigoJeans", "brownJeans", "grayJeans", "lightJeans", "blackJeans", "westernJeans" };
            string[] englishPants = { "tanBreeches", "beigeBreeches", "grayBreeches", "navyBreeches", "englishJods", "blackBreeches", "chocolateBreeches", "oliveBreeches" };
            string[] westernBoots = { "longWesternBoots", "brownBoots", "tanBoots", "longWesternBoots" };
            string[] englishBoots = { "blackTallBoots", "shortEnglishBoots", "brownBoots", "blackTallBoots" };
            Pick(app, "shirt", shirts, r);
            Pick(app, "pants", english ? englishPants : westernPants, r);
            Pick(app, "shoes", english ? englishBoots : westernBoots, r);
            var hair = app.Choices("hair");
            if (hair.Count > 0) app.hair = hair[r.Next(hair.Count)];
            string[] colors = { "brown", "black", "blonde", "brown" };
            app.hairColor = colors[r.Next(colors.Length)];
            app.skin = r.Next(4) == 0 ? "black" : "white";
            app.Apply();
            // Worn in: the same shirt or jeans a shade lighter, darker, warmer or more faded than the next rider's.
            try { Wear(app, "shirt", app.shirt, r, 0.8f, 1.06f); Wear(app, "pants", app.pants, r, 0.76f, 1.1f); }
            catch (System.Exception e) { Debug.LogWarning("[Travelers] wear: " + e.Message); }
            // Headwear (Rider.Headwear): most English riders wear a helmet; many Western riders a felt hat.
            string hat = english ? (r.Next(100) < 85 ? "helmet" : "") : (r.Next(100) < 55 ? "western" : "");
            Color[] felts = { new Color(0.36f, 0.25f, 0.16f), new Color(0.62f, 0.5f, 0.34f), new Color(0.12f, 0.11f, 0.1f), new Color(0.78f, 0.72f, 0.6f) };
            Color[] shells = { new Color(0.08f, 0.08f, 0.09f), new Color(0.09f, 0.12f, 0.22f), new Color(0.3f, 0.22f, 0.15f) };
            Color shell = hat == "helmet" ? shells[r.Next(shells.Length)] : felts[r.Next(felts.Length)];
            Color trim = hat == "helmet" ? new Color(0.05f, 0.05f, 0.05f) : shell * 0.6f;
            try { Rider.Headwear.Put(fig.gameObject, hat, shell, trim, hat == "helmet" ? 0.16f : 0.08f); }
            catch (System.Exception e) { Debug.LogWarning("[Travelers] hat: " + e.Message); }
            try { Rider.TallBoots.Fit(fig.gameObject); }          // tall boots tucked over the breeches, as on your rider
            catch (System.Exception e) { Debug.LogWarning("[Travelers] boots: " + e.Message); }
            // The load behind the saddle goes with the trade; the horse is a little bigger or smaller.
            try
            {
                Color[] leathers = { new Color(0.46f, 0.3f, 0.17f), new Color(0.36f, 0.23f, 0.13f), new Color(0.55f, 0.38f, 0.22f), new Color(0.3f, 0.2f, 0.13f) };   // saddle browns, lit like the saddle
                Color[] blankets = { new Color(0.55f, 0.5f, 0.42f), new Color(0.4f, 0.41f, 0.42f), new Color(0.45f, 0.16f, 0.13f), new Color(0.16f, 0.2f, 0.3f), new Color(0.3f, 0.34f, 0.22f), new Color(0.62f, 0.55f, 0.38f) };
                bool withBags = kind != "trail rider" || r.Next(3) == 0;
                bool withRoll = kind == "trail rider" || kind == "camp cook" || r.Next(2) == 0;
                horse.Pack(withBags, withRoll, leathers[r.Next(leathers.Length)], blankets[r.Next(blankets.Length)]);
                horse.transform.localScale = Vector3.one * (0.95f + (float)r.NextDouble() * 0.09f);
            }
            catch (System.Exception e) { Debug.LogWarning("[Travelers] pack: " + e.Message); }
            try { Face(fig.gameObject, app, r); }
            catch (System.Exception e) { Debug.LogWarning("[Travelers] face: " + e.Message); }
        }

        static readonly int BaseColor = Shader.PropertyToID("_BaseColor");
        static MaterialPropertyBlock faceBlock;

        /// <summary>Gives each traveler a face of their own on the shared rider body: a skin tone from a
        /// range around the two skin textures, a resting look (a small smile, raised or tired brows) from the
        /// rider's face shapes, a slightly wider or longer head, and a wider range of hair shades (auburn,
        /// light brown, dark blonde, some gray). All per renderer (property blocks), so materials stay shared.</summary>
        void Face(GameObject fig, People.RiderAppearance app, System.Random r)
        {
            faceBlock ??= new MaterialPropertyBlock();
            float F(float a, float b) => a + (float)r.NextDouble() * (b - a);
            // Skin tone: a multiply over the light or dark skin texture.
            Color[] light = { new Color(1f, 0.97f, 0.95f), new Color(1f, 0.93f, 0.86f), new Color(0.95f, 0.88f, 0.78f), new Color(0.88f, 0.76f, 0.63f), new Color(0.8f, 0.66f, 0.52f) };
            Color[] dark = { Color.white, new Color(1.12f, 1.05f, 0.98f), new Color(0.86f, 0.82f, 0.8f), new Color(1.22f, 1.1f, 1f) };
            var tones = app.skin == "black" ? dark : light;
            Color tone = tones[r.Next(tones.Length)];
            var skinMats = new HashSet<Material>();
            foreach (var s in app.skins) if (s.material != null) skinMats.Add(s.material);
            var face = new[] { "Face_Smile", "Face_BrowsUp", "Face_Sad" };
            // Resting look: most are pleasant, a few look tired from the road.
            bool tired = r.Next(5) == 0;
            float[] w = tired ? new[] { F(0f, 12f), F(22f, 45f), F(15f, 32f) } : new[] { F(22f, 62f), F(0f, 30f), 0f };
            // Face shape (Id_* shapes, travelers only): one pick from each pair of opposites, so no two look alike.
            var id = new Dictionary<string, float>();
            void One(float chance, float max, params string[] names) { if (r.NextDouble() < chance) id[names[r.Next(names.Length)]] = F(max * 0.45f, max); }
            One(0.9f, 100f, "Id_NoseWide", "Id_NoseNarrow");
            One(0.6f, 90f, "Id_NoseLong", "Id_NoseUp", "Id_NoseFlat");
            One(0.35f, 90f, "Id_NoseHump");
            One(0.9f, 100f, "Id_JawWide", "Id_JawNarrow");
            One(0.6f, 80f, "Id_ChinLong", "Id_ChinOut", "Id_ChinIn");
            One(0.2f, 80f, "Id_ChinCleft");
            One(0.8f, 100f, "Id_CheekFull", "Id_CheekBones", "Id_CheekLow");
            One(0.8f, 100f, "Id_LipsFull", "Id_LipsThin");
            One(0.4f, 80f, "Id_MouthWide", "Id_LipBowed");
            One(0.4f, 70f, "Id_MouthHigh", "Id_MouthLow");
            One(0.7f, 90f, "Id_BrowLow", "Id_BrowArch", "Id_BrowDown");
            One(0.3f, 80f, "Id_Dimples");
            if (tired || r.Next(4) == 0) id["Id_EyeBags"] = F(30f, 90f);   // weathered from the road
            One(0.6f, 100f, "Id_EyesUp", "Id_EyesDown", "Id_EyesHooded", "Id_EyesNarrow");
            One(0.6f, 100f, "Id_FaceFull", "Id_FaceLean");
            bool older = r.Next(3) == 0;                                     // one in three is past middle age
            if (older) { id["Id_Older"] = F(55f, 100f); if (!id.ContainsKey("Id_EyeBags")) id["Id_EyeBags"] = F(30f, 70f); }
            string[] ids = { "Id_NoseWide", "Id_NoseNarrow", "Id_NoseLong", "Id_NoseUp", "Id_NoseHump", "Id_NoseFlat", "Id_JawWide", "Id_JawNarrow",
                             "Id_ChinLong", "Id_ChinOut", "Id_ChinIn", "Id_ChinCleft", "Id_CheekFull", "Id_CheekBones", "Id_CheekLow", "Id_LipsFull",
                             "Id_LipsThin", "Id_MouthWide", "Id_LipBowed", "Id_MouthHigh", "Id_MouthLow", "Id_BrowLow", "Id_BrowArch", "Id_BrowDown",
                             "Id_Dimples", "Id_EyeBags", "Id_EyesUp", "Id_EyesDown", "Id_EyesHooded", "Id_EyesNarrow", "Id_Older", "Id_FaceFull", "Id_FaceLean" };
            foreach (var smr in fig.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                var im = smr.sharedMesh;
                if (im != null && im.blendShapeCount > 0)
                    foreach (var n in ids)
                    {
                        int k = im.GetBlendShapeIndex(n);
                        if (k >= 0) smr.SetBlendShapeWeight(k, id.TryGetValue(n, out var v) ? v : 0f);
                    }
                if (skinMats.Contains(smr.sharedMaterial))
                {
                    var c = smr.sharedMaterial.HasProperty(BaseColor) ? smr.sharedMaterial.GetColor(BaseColor) : Color.white;
                    smr.GetPropertyBlock(faceBlock);
                    faceBlock.SetColor(BaseColor, new Color(c.r * tone.r, c.g * tone.g, c.b * tone.b, c.a));
                    smr.SetPropertyBlock(faceBlock);
                }
                var m = smr.sharedMesh;
                if (m == null || m.blendShapeCount == 0) continue;
                for (int i = 0; i < face.Length; i++)
                {
                    int k = m.GetBlendShapeIndex(face[i]);
                    if (k >= 0) smr.SetBlendShapeWeight(k, w[i]);
                }
            }
            // Head shape: a touch wider, narrower, longer or rounder (hair and hat follow the head bone).
            var anim = fig.GetComponentInChildren<Animator>();
            var head = anim != null && anim.isHuman ? anim.GetBoneTransform(HumanBodyBones.Head) : null;
            if (head != null) head.localScale = new Vector3(F(0.96f, 1.04f), F(0.97f, 1.03f), F(0.97f, 1.03f));
            // Hair shade: a wider range than the three player colors; some men going gray.
            Color[] hair = { new Color(0.24f, 0.15f, 0.09f), new Color(0.15f, 0.09f, 0.055f), new Color(0.36f, 0.17f, 0.08f),
                             new Color(0.42f, 0.29f, 0.17f), new Color(0.035f, 0.03f, 0.028f), new Color(0.78f, 0.62f, 0.38f),
                             new Color(0.56f, 0.42f, 0.25f) };
            // Older travelers are often gray (men and women); a few younger men too.
            Color gray = new Color(0.5f, 0.48f, 0.45f), silver = new Color(0.72f, 0.71f, 0.69f);
            Color hc = older && r.Next(3) > 0 ? (r.Next(2) == 0 ? gray : silver) : !girl && r.Next(8) == 0 ? gray : hair[r.Next(hair.Length)];
            if (app.skin == "black" && !older && r.Next(3) > 0) hc = new Color(0.035f, 0.03f, 0.028f);
            // Brows go with the hair: darker under black hair, lighter and warmer or grayer under fair and gray hair.
            float lum = 0.3f * hc.r + 0.59f * hc.g + 0.11f * hc.b, top = Mathf.Max(hc.r, Mathf.Max(hc.g, hc.b), 0.01f);
            float bf = Mathf.Clamp(Mathf.Sqrt(lum / 0.17f), 0.45f, 1.9f);
            Color brow = Color.Lerp(Color.white, new Color(hc.r / top, hc.g / top, hc.b / top), 0.4f) * bf;
            brow.a = 1f;
            foreach (var smr in fig.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                bool isBrow = smr.name == "Eyebrows";
                if (!isBrow && !smr.name.StartsWith("Hair_")) continue;
                smr.GetPropertyBlock(faceBlock);
                Color bc = smr.sharedMaterial != null && smr.sharedMaterial.HasProperty(BaseColor) ? smr.sharedMaterial.GetColor(BaseColor) : Color.white;
                faceBlock.SetColor(BaseColor, isBrow ? new Color(bc.r * brow.r, bc.g * brow.g, bc.b * brow.b, bc.a) : hc);
                smr.SetPropertyBlock(faceBlock);
            }
            Debug.Log($"[Travelers] face {name}: {string.Join(" ", System.Linq.Enumerable.Select(id, kv => kv.Key.Substring(3) + " " + kv.Value.ToString("0")))}; skin {app.skin} tone {tone.r:0.00}/{tone.g:0.00}/{tone.b:0.00}, smile {w[0]:0}, brows {w[1]:0}, tired {w[2]:0}, hair {hc.r:0.00}");
        }

        static MaterialPropertyBlock wearBlock;

        /// <summary>Tints the worn meshes of one clothing pick by a small random shade (lighter or darker,
        /// a little warmer or cooler, a little faded toward gray), per renderer, so the shared materials stay
        /// as they are for the player and every other rider.</summary>
        static void Wear(People.RiderAppearance app, string category, string id, System.Random r, float lo, float hi)
        {
            wearBlock ??= new MaterialPropertyBlock();
            float v = lo + (float)r.NextDouble() * (hi - lo);
            float warm = ((float)r.NextDouble() - 0.5f) * 0.08f;
            float fade = (float)r.NextDouble() * 0.18f;
            var names = new HashSet<string>();
            foreach (var o in app.options) if (o.category == category && o.id == id) foreach (var m in o.meshes) names.Add(m);
            foreach (var rend in app.GetComponentsInChildren<Renderer>(true))
            {
                if (!names.Contains(rend.gameObject.name) || rend.sharedMaterial == null) continue;
                var mat = rend.sharedMaterial;
                Color c = mat.HasProperty(BaseColor) ? mat.GetColor(BaseColor) : Color.white;
                float g = c.grayscale;
                Color t = Color.Lerp(c, new Color(g, g, g, c.a), fade) * v;
                t.r *= 1f + warm; t.b *= 1f - warm; t.a = c.a;
                rend.GetPropertyBlock(wearBlock);
                wearBlock.SetColor(BaseColor, t);
                rend.SetPropertyBlock(wearBlock);
            }
        }

        static void Pick(People.RiderAppearance app, string category, string[] wanted, System.Random r)
        {
            var have = app.Choices(category);
            var ok = new List<string>();
            foreach (var w in wanted) if (have.Contains(w)) ok.Add(w);
            if (ok.Count == 0) return;
            string id = ok[r.Next(ok.Count)];
            switch (category)
            {
                case "shirt": app.shirt = id; break;
                case "pants": app.pants = id; break;
                case "shoes": app.shoes = id; break;
            }
        }
    }
}
