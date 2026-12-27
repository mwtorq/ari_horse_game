using System.Collections.Generic;
using Breeds;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The birth and the foal's first two days (user, Dec 25, 2026, B1514). Two game hours before the birth you are
    /// told, "so you can go to the stall to watch". The mare goes to her own stall, turns side-on so she can be seen
    /// from the aisle, and lies down; the foal comes up out of the straw behind her, she gets up, and it tries to
    /// stand, sits down again, tries once more, and goes to her to nurse. Nothing graphic. If you sleep through it, it
    /// is simply there in the morning.
    /// For RideDays game days the foal shares its mother's stall and needs extra care: milk, a daily check and fresh
    /// straw, all on the foal's own care button. A well-kept foal grows up a little more talented. Then it is grown,
    /// can be ridden, and takes a stall of its own (or lives out in the pasture until one is free).
    /// </summary>
    public partial class Breeding
    {
        const string HourKey = "breed_hour_", WarnKey = "breed_warn_";
        const float WarnHours = 2f, CareMost = 8f;

        static float Hour => RanchClock.Instance != null ? RanchClock.Instance.hour : 12f;
        static float Clock => Day * 24f + Hour;
        static float DueHour(string mareKey) => RanchStore.GetFloat(HourKey + mareKey, 12f);

        // ------------------------------------------------------------------ age

        /// <summary>Where a foal's own facts are kept: "foal_3_" for the horse named Foal3.</summary>
        public static string FoalKey(RanchHorse h) => "foal_" + h.gameObject.name.Substring(4) + "_";

        static float AgeOf(int n) =>
            Mathf.Max(0f, Clock - RanchStore.GetInt("foal" + n + "_born", Day) * 24f - RanchStore.GetFloat("foal" + n + "_bornh", 0f)) / 24f;

        /// <summary>A foal's age in game days, to the hour.</summary>
        public static float Age(RanchHorse h) => int.TryParse(h.gameObject.name.Substring(4), out int n) ? AgeOf(n) : 99f;

        public static bool IsYoung(RanchHorse h) => IsFoal(h) && Age(h) < RideDays;

        /// <summary>The stall a young foal shares with its mother, or 0: for the name plates (RanchStallPlate, B1759).</summary>
        public static int MothersStall(RanchHorse h) => IsYoung(h) ? RanchStore.GetInt(FoalKey(h) + "stall", 0) : 0;

        /// <summary>How grown a foal is, 0 at birth to 1: slowly for a day and a half, then it shoots up.</summary>
        static float Grown(float age)
        {
            float a = Mathf.Clamp01(age / GrowDays);
            return a < 0.75f ? 0.4f * a / 0.75f : 0.4f + 0.6f * (a - 0.75f) / 0.25f;
        }

        // ------------------------------------------------------------------ places in the stall

        /// <summary>A stall seen from above: its middle, the way to the aisle, and along the stall, away from the side
        /// the open gate swings to, which the mare's head points to while she is side-on.</summary>
        public struct Nest
        {
            public Vector3 middle, aisle, along;
            Vector3 At(float a, float f) => middle + along * a + aisle * f;
            static float Yaw(Vector3 d) => Mathf.Atan2(d.x, d.z) * Mathf.Rad2Deg;

            public static Nest Of(RanchStall stall)
            {
                var n = new Nest { middle = stall.transform.position, aisle = stall.transform.forward, along = stall.transform.right };
                float near = 3f;
                foreach (var g in FindObjectsByType<RanchGate>(FindObjectsSortMode.None))
                {
                    Vector3 d = g.transform.position - n.middle;
                    if (Mathf.Abs(d.y) > 2f || new Vector2(d.x, d.z).magnitude > near) continue;
                    near = new Vector2(d.x, d.z).magnitude;
                    n.along = stall.transform.right * (Vector3.Dot(d, stall.transform.right) >= 0f ? 1f : -1f);
                }
                return n;
            }

            /// <summary>With no stall: right where the mare stands.</summary>
            public static Nest Here(RanchHorse mare) => new Nest { middle = mare.transform.position, aisle = mare.transform.right, along = mare.transform.forward };

            // On the model at size 1 the muzzle is 1.5 m ahead of the middle and the rump 0.9 m behind; a stall is
            // 4 m along and 3.1 m deep.
            float MareAlong(float size) => Mathf.Clamp(1.7f - 1.5f * size, -0.15f, 0.6f);
            public (Vector3, float) Mare(float size) => (At(MareAlong(size), -0.55f), Yaw(along));
            public (Vector3, float) Born(float mare, float foal) => (At(Mathf.Max(-1.5f, MareAlong(mare) - 0.95f * mare - 0.6f * foal), -0.3f), Yaw(aisle + along * 0.15f));
            public (Vector3, float) Nursing(float mare, float foal)
            {
                Vector3 dir = along * 0.87f - aisle * 0.5f;
                return (At(MareAlong(mare) - 0.3f * mare, -0.1f) - dir * (1.42f * foal), Yaw(dir));
            }
            public (Vector3, float) Beside(float mare, float foal) => (At(MareAlong(mare) - 1.2f * foal, 0.5f), Yaw(along * 0.8f + aisle * 0.35f));
            /// <summary>Out of the way at the back while the mare is out or coming in.</summary>
            public (Vector3, float) Corner(float foal) => (At(-1.35f, -0.4f), Yaw(aisle));
        }

        static Nest NestFor(RanchHorse mare, RanchStall stall) => stall != null ? Nest.Of(stall) : Nest.Here(mare);

        /// <summary>Walks a horse a step or two to a spot in the stall and turns it, stepping round. True when it is there.
        /// Too far off to be seen, it is simply put there.</summary>
        static bool Glide(RanchHorse h, (Vector3 spot, float yaw) to, bool now = false)
        {
            if (h == null || h.Needs == null) return false;         // Start has not run yet
            Vector3 p = h.transform.position, d = to.spot - p;
            d.y = 0f;
            float off = Mathf.DeltaAngle(h.transform.eulerAngles.y, to.yaw);
            if (d.magnitude < 0.05f && Mathf.Abs(off) < 2f) { h.stepping = false; return true; }
            var cam = Camera.main;
            if (now || cam == null || (cam.transform.position - p).magnitude > 40f)
            {
                h.PlaceAt(new Vector3(to.spot.x, Mathf.Max(p.y, to.spot.y), to.spot.z), to.yaw);
                h.stepping = false;
                return true;
            }
            h.stepping = true;
            h.PlaceAt(p + Vector3.MoveTowards(Vector3.zero, d, 0.45f * Time.deltaTime), h.transform.eulerAngles.y + Mathf.MoveTowards(0f, off, 45f * Time.deltaTime));
            return false;
        }

        /// <summary>Mother and foal stand close, so their bodies don't push each other about.</summary>
        static void Together(RanchHorse a, RanchHorse b)
        {
            if (a == null || b == null) return;
            var ca = a.GetComponent<CharacterController>();
            var cb = b.GetComponent<CharacterController>();
            if (ca != null && cb != null && ca.enabled && cb.enabled) Physics.IgnoreCollision(ca, cb, true);
        }

        // ------------------------------------------------------------------ the birth

        class Labor { public RanchHorse mare, foal; public RanchStall stall; public Nest nest; public int stage, step; public float t, due, clock; public bool quiet; }
        Labor labor;
        float nagAt;
        RanchHorse waitedFor;               // a mare that was due while you rode or led her

        static bool InLabor(RanchHorse h) => h != null && Instance != null && Instance.labor != null && Instance.labor.mare == h;

        /// <summary>Every two seconds: the two-hour warning, and the mare to her stall.</summary>
        void Deliver()
        {
            foreach (var dam in Owned(true))        // you may be miles away: that is when the warning matters most
            {
                string k = dam.gameObject.name;
                int due = RanchStore.GetInt(DueKey + k, 0);
                if (due <= 0) continue;
                float left = due * 24f + DueHour(k) - Clock;
                if (left > WarnHours) continue;
                if (RanchStore.GetInt(WarnKey + k, 0) != due)
                {
                    RanchStore.SetInt(WarnKey + k, due);
                    if (left > 0.1f)
                    {
                        string where = dam.StallNumber > 0 ? $"in stall {dam.StallNumber} of your barn" : "at your ranch";
                        string soon = left > 1.75f ? "in two hours" : "very soon";
                        Say($"{Name(dam)} will have her foal {soon}, about {RanchClock.HourText(DueHour(k))}, {where}. Go to her stall to watch!", 14f);
                    }
                }
                if (labor != null) continue;                    // one birth at a time
                if (dam.Ridden || dam.Leader != null)
                {
                    waitedFor = dam;
                    if (left <= 0.5f && Time.time > nagAt) { nagAt = Time.time + 25f; Say($"{Name(dam)} needs to lie down and have her foal. {(dam.Ridden ? "Get off" : "Let her go")} and she'll go to her stall."); }
                    continue;
                }
                Begin(dam, left);
            }
        }

        void Begin(RanchHorse mare, float left)
        {
            var stall = mare.StallNumber > 0 ? RanchStall.Numbered(mare.StallNumber) : null;
            if (stall == null) stall = HorseDealer.FreeStall();
            if (stall != null && mare.StallNumber != stall.number) mare.TakeStall(stall);
            mare.StayWith(null);
            mare.keepIn = true;
            labor = new Labor { mare = mare, stall = stall, nest = NestFor(mare, stall), clock = Clock,
                // Long past due with nobody waiting on her (you slept, or the game was off): it has already happened.
                quiet = left < -1f && waitedFor != mare, due = Clock + Mathf.Max(left, 1.6f) };
            waitedFor = null;
            if (stall == null) return;
            Vector3 d = stall.transform.position - mare.transform.position;
            d.y = 0f;
            if (d.magnitude > 1.2f && (d.magnitude > 80f || !mare.enabled || !mare.GoToStall(stall))) mare.PutInStall(stall);
        }

        void BirthFrame()
        {
            KeepFoals();
            var l = labor;
            if (l == null) return;
            if (l.mare == null || l.mare.Ridden) { EndLabor(); return; }
            float left = l.due - Clock;
            if (Clock - l.clock > 0.5f && left < 0f) l.quiet = true;            // the clock jumped to morning
            l.clock = Clock;
            float size = l.mare.transform.localScale.x;
            float dt = Time.deltaTime;
            Together(l.mare, l.foal);
            if (l.stage < 2 && l.quiet)
            {
                // You slept through it, or were not in the game: the foal is there, on its feet, beside its mother.
                l.mare.held = true;
                if (l.stall != null && !l.mare.InStall) l.mare.PutInStall(l.stall);
                Glide(l.mare, l.nest.Mare(size), true);
                Born(l.mare, l.stall, l.nest, false);
                EndLabor();
                return;
            }
            switch (l.stage)
            {
                case 0:         // to her stall, and side-on in it
                    if (l.mare.Stabling)
                    {
                        if (left < 0.7f) l.mare.PutInStall(l.stall);
                        return;
                    }
                    l.mare.held = true;
                    if (l.stall != null)
                    {
                        Vector3 d = l.stall.transform.position - l.mare.transform.position;
                        d.y = 0f;
                        if (d.magnitude > 1.8f) { l.mare.PutInStall(l.stall); return; }
                    }
                    if (Glide(l.mare, l.nest.Mare(size)) && left < 0.55f)
                    {
                        HorseLying.On(l.mare).Set(1f, 6f);
                        l.stage = 1;
                        Say($"{Name(l.mare)} is lying down in the straw. It won't be long now.");
                    }
                    return;
                case 1:         // lying down until her time comes
                    if (left > 0f || HorseLying.On(l.mare).Now < 1f) return;
                    l.foal = Born(l.mare, l.stall, l.nest, true);
                    if (l.foal == null) { EndLabor(); return; }
                    l.stage = 2;
                    l.t = 0f;
                    return;
                case 2:         // up out of the straw; the mare gets up; the foal finds its feet on the third try
                {
                    if (l.foal == null) { EndLabor(); return; }
                    l.t += dt;
                    var lie = HorseLying.On(l.foal);
                    lie.sink = 0.5f * (1f - Mathf.SmoothStep(0f, 1f, l.t / 5f));
                    if (l.step == 0 && l.t > 14f) { HorseLying.On(l.mare).Set(0f, 5f); l.step++; }
                    else if (l.step == 1 && l.t > 24f) { lie.Set(0.55f, 2.4f); l.step++; }          // halfway up
                    else if (l.step == 2 && l.t > 26.6f) { lie.Set(1f, 1.1f); l.step++; }           // and down again
                    else if (l.step == 3 && l.t > 30f) { lie.Set(0.3f, 2.6f); l.step++; }
                    else if (l.step == 4 && l.t > 33f) { lie.Set(0.75f, 0.8f); l.step++; }
                    else if (l.step == 5 && l.t > 35.5f) { lie.Set(0f, 3.4f); l.step++; }
                    else if (l.step == 6 && l.t > 41f)
                    {
                        l.stage = 3;
                        l.t = 0f;
                        Say($"{Name(l.foal)} is up on its feet! Now for the first milk.");
                    }
                    return;
                }
                default:        // the first milk
                    if (l.foal == null || !l.foal.enabled) { EndLabor(); return; }          // nobody near to watch
                    if (l.t <= 0f && !Glide(l.foal, l.nest.Nursing(size, l.foal.transform.localScale.x))) return;
                    l.t += dt;
                    HorseLying.On(l.foal).head = l.t < 26f ? NurseHead : 0f;
                    if (l.t < 27f) return;
                    if (l.foal.Needs != null) l.foal.Needs.Feed(0.2f);
                    EndLabor();
                    return;
            }
        }

        void EndLabor()
        {
            if (labor == null) return;
            foreach (var h in new[] { labor.mare, labor.foal })
            {
                if (h == null) continue;
                var lie = h.GetComponent<HorseLying>();
                if (lie != null) { lie.Set(0f, 3f); lie.head = 0f; lie.sink = 0f; }
                h.stepping = false;
            }
            if (labor.mare != null) { labor.mare.held = false; labor.mare.keepIn = false; }
            labor = null;
            keepAt = 0f;
        }

        static float Num(string[] s, int i, float other) =>
            i < s.Length && float.TryParse(s[i], System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out float v) ? v : other;

        /// <summary>The foal comes into the world: who it is, what it looks like, and the horse itself beside its mother.</summary>
        RanchHorse Born(RanchHorse dam, RanchStall stall, Nest nest, bool watch)
        {
            string k = dam.gameObject.name;
            int due = RanchStore.GetInt(DueKey + k, 0);
            string[] s = RanchStore.GetText(SireKey + k, "").Split('|');
            var sire = new Sire
            {
                breed = s[0].Length > 0 ? s[0] : null, name = s.Length > 4 ? s[4] : "the stallion", speed = Num(s, 1, 0.5f), jumping = Num(s, 2, 0.5f),
                coat = Mathf.RoundToInt(Num(s, 3, -1f)), turn = Num(s, 5, 0.5f), obedience = Num(s, 6, 0.5f), calm = Num(s, 7, 0.5f),
                genes = s.Length > 8 ? s[8] : "", coatName = s.Length > 9 ? s[9] : null, dressage = Num(s, 10, 0.5f),
                white = s.Length > 11 ? s[11] : null, key = s.Length > 12 ? s[12] : null,
            };
            var rng = new System.Random(FoalGenes.Seed(k + due + sire.name));
            string damBreed = BreedOf(dam), breed = PickBreed(dam, sire, rng);
            RanchStore.SetInt(DueKey + k, 0);
            var src = breed != null ? HorseDealer.Template(breed) : null;
            if (src == null) { RanchStore.Flush(); return null; }

            // Looks (B1514): build between the two breeds, coat by the genes of both.
            string other = breed == damBreed ? sire.breed : damBreed;
            bool cross = other != breed;
            if (string.IsNullOrEmpty(sire.coatName))
            {
                var sb = sire.breed != null ? BreedCatalog.Find(sire.breed) : null;       // bred before foals had genes
                sire.coatName = sb != null && sb.coats != null && sire.coat >= 0 && sire.coat < sb.coats.Length ? sb.coats[sire.coat].name.ToLowerInvariant() : "pinto";
            }
            var genes = FoalGenes.Cross(FoalGenes.Of(dam), FoalGenes.Parse(sire.genes) ?? FoalGenes.FromCoat(sire.coatName, sire.breed, sire.name), rng);
            if (!genes.Solid().Pick(damBreed, FoalGenes.CoatOf(dam), sire.breed, sire.coatName, rng, out string wears, out int coat)) { wears = breed; coat = 0; }

            // Unlike every foal before it, brothers and sisters most of all (B1532): white marks, shade, patches, build.
            var before = new List<FoalMarks>();
            for (int i = 1, count = RanchStore.GetInt(CountKey, 0); i <= count; i++) before.Add(FoalMarks.Parse(RanchStore.GetText("foal_" + i + "_marks", "")));
            var worn = BreedCatalog.Find(wears);
            Color mane = worn != null && worn.coats != null && coat < worn.coats.Length ? worn.coats[coat].Hair : Color.white;
            var marks = FoalMarks.Make(FoalMarks.WhiteOf(dam), FoalMarks.White.Parse(sire.white) ?? FoalMarks.WhiteOf(sire.breed, sire.coatName), genes, mane, rng, before);
            string look = marks.patch == FoalMarks.Plain ? "" : genes.Looks()[0];

            bool filly = rng.Next(2) == 0;
            // Talents: the parents' average, a small lift for good care and a little luck either way.
            float Mix(float a, float b, float lift) => Mathf.Clamp(0.5f * (a + b) + lift + (float)(rng.NextDouble() - 0.5) * 0.14f, 0.1f, 0.92f);
            int n = RanchStore.GetInt(CountKey, 0) + 1;
            string f = "foal_" + n + "_", sex = filly ? "filly" : "colt";
            RanchStore.SetText(f + "breed", breed);
            RanchStore.SetText(f + "breed2", other ?? "");
            RanchStore.SetFloat(f + "mix", cross ? 0.35f + 0.3f * (float)rng.NextDouble() : 0f);
            RanchStore.SetText(f + "genes", genes.ToString());
            RanchStore.SetText(f + "wears", wears);
            RanchStore.SetText(f + "marks", marks.ToString());
            RanchStore.SetText(f + "look", look);
            RanchStore.SetInt(f + "coat", coat);
            RanchStore.SetText(f + "sex", sex);
            RanchStore.SetText(f + "dam", Name(dam));
            RanchStore.SetText(f + "damkey", k);
            RanchStore.SetInt(f + "stall", stall != null ? stall.number : 0);
            RanchStore.SetText(f + "sire", sire.name);
            // Slept through: born at its hour, not at this one.
            float at = watch ? Clock : Mathf.Min(Clock, due * 24f + DueHour(k));
            int day = Mathf.FloorToInt(at / 24f);
            RanchStore.SetInt("foal" + n + "_born", day);
            RanchStore.SetFloat("foal" + n + "_bornh", at - day * 24f);
            RanchStore.SetFloat("ranch_need_Foal" + n + "_speed", Mix(dam.Needs.speed, sire.speed, 0.03f));      // read by HorseNeeds.Awake
            RanchStore.SetFloat("ranch_need_Foal" + n + "_jumping", Mix(dam.Needs.jumping, sire.jumping, 0.03f));
            HorseStats.SetFor("Foal" + n, Mix(HorseStats.Turn(dam), sire.turn, 0.02f), Mix(HorseStats.Obedience(dam), sire.obedience, 0.02f),
                Mix(HorseStats.Calm(dam), sire.calm, 0.02f), Mix(HorseStats.DressageSkill(dam), sire.dressage, 0.02f));
            RanchStore.SetInt(CountKey, n);
            var h = Spawn(n, src, coat, sex, AgeOf(n), stall);
            FoalMarks.Done();
            if (h == null) { RanchStore.SetInt(CountKey, n - 1); RanchStore.Flush(); return null; }
            float ms = dam.transform.localScale.x, fs = h.transform.localScale.x;
            var spot = watch ? nest.Born(ms, fs) : nest.Beside(ms, fs);
            var body = h.GetComponent<CharacterController>();
            if (body != null) body.enabled = false;
            h.transform.SetPositionAndRotation(spot.Item1 + Vector3.up * 0.05f, Quaternion.Euler(0f, spot.Item2, 0f));
            if (body != null) body.enabled = true;
            h.home = spot.Item1;
            h.homeRadius = 0.8f;
            h.held = h.keepIn = true;
            if (watch)
            {
                var lie = HorseLying.On(h);
                lie.Set(1f, 0f);
                lie.sink = 0.5f;
            }
            Together(dam, h);
            RanchStore.Flush();
            RanchHorse.Roster++;
            if (player != null) player.Did("foal");
            string coatName = h.coatNames != null && h.coatNames.Length > 0 ? h.coatNames[0] : "";
            string kin = CrossText(breed, other ?? "");
            Lineage.Of(dam);
            string sireKey = string.IsNullOrEmpty(sire.key) ? Lineage.StudKey(sire.name, sire.breed) : sire.key;
            if (Lineage.IsStud(sireKey)) Lineage.Stud(sireKey, sire.name, sire.breed, sire.coatName);
            Lineage.Foal("Foal" + n, h.GetComponent<HorseNeeds>() is HorseNeeds hn ? hn.displayName : sex, kin, FoalGenes.CoatOf(h), sex, k, sireKey, day);
            string white = marks.Words();
            if (white.Length > 0) white = " with " + white;
            string place = stall != null ? $"in stall {stall.number}, beside her" : "beside her";
            Say($"{Name(dam)} has a {sex}! A {(cross ? coatName + " " : "")}{kin}{white} by {sire.name}, {place}.  " + RanchWallet.Earn(0, 20), 10f);
            Debug.Log($"[Breeding] born: Foal{n}, {kin}, {coatName} (coat of {wears}), genes {genes}, marks {marks}");
            return h;
        }

        // ------------------------------------------------------------------ the first two days

        const float NurseHead = 26f;

        class Kept { public RanchHorse foal, dam; public RanchStall stall; public Nest nest; public float nurseAt, still; public bool nursing, nagged; }
        readonly List<Kept> kept = new List<Kept>();
        float keepAt;

        void FindKept()
        {
            keepAt = Time.time + 2f;
            kept.RemoveAll(k => k.foal == null || !IsYoung(k.foal));
            if (foalRoot == null) return;
            foreach (Transform t in foalRoot)
            {
                var h = t.GetComponent<RanchHorse>();
                if (h == null || !IsYoung(h) || kept.Exists(k => k.foal == h)) continue;
                string f = FoalKey(h);
                int no = h.StallNumber > 0 ? h.StallNumber : RanchStore.GetInt(f + "stall", 0);
                var e = new Kept { foal = h, stall = no > 0 ? RanchStall.Numbered(no) : null, nurseAt = Time.time + Random.Range(20f, 60f) };
                e.nest = NestFor(h, e.stall);
                string dam = RanchStore.GetText(f + "damkey", "");
                foreach (var m in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None)) if (dam.Length > 0 && m.gameObject.name == dam) e.dam = m;
                h.held = h.keepIn = true;
                if (h.Needs != null)
                {
                    h.Needs.hungerMinutes = RanchClock.RealMinutesPerDay * 2f / 3f;        // milk about twice a day; a grown horse lasts a day and a half
                    h.Needs.coatMinutes = RanchClock.RealMinutesPerDay * 2f;
                }
                kept.Add(e);
            }
            // Its mother was given another stall: the foal goes with her.
            foreach (var e in kept)
                if (e.foal.StallNumber == 0 && e.dam != null && e.dam.StallNumber > 0 && (e.stall == null || e.stall.number != e.dam.StallNumber))
                {
                    e.stall = RanchStall.Numbered(e.dam.StallNumber);
                    if (e.stall == null) continue;
                    e.nest = Nest.Of(e.stall);
                    RanchStore.SetInt(FoalKey(e.foal) + "stall", e.stall.number);
                    Glide(e.foal, e.nest.Corner(e.foal.transform.localScale.x), true);
                }
        }

        /// <summary>A young foal stands beside its mother, nurses now and then, and keeps out of the way when she is out.</summary>
        void KeepFoals()
        {
            if (Time.time >= keepAt) FindKept();
            foreach (var e in kept)
            {
                if (e.foal == null || e.foal.Needs == null) continue;
                e.foal.Needs.thirst = Mathf.Max(e.foal.Needs.thirst, 0.6f);         // milk is its water too
                if (e.foal.Needs.hunger < 0.3f && !e.nagged) { e.nagged = true; Say($"{Name(e.foal)} is hungry and needs milk."); }
                else if (e.foal.Needs.hunger > 0.5f) e.nagged = false;
                if (labor != null && (labor.foal == e.foal || labor.mare == e.dam)) continue;
                float fs = e.foal.transform.localScale.x;
                bool home = false;
                if (e.dam != null && e.stall != null && !e.dam.Ridden && e.dam.Leader == null && !e.dam.Stabling)
                {
                    Vector3 d = e.dam.transform.position - e.stall.transform.position;
                    d.y = 0f;
                    home = d.magnitude < 1.7f && Mathf.Abs(e.dam.transform.position.y - e.stall.transform.position.y) < 1.5f;
                }
                e.still = home ? e.still + Time.deltaTime : 0f;
                var lie = HorseLying.On(e.foal);
                if (e.stall == null) { lie.head = 0f; continue; }
                if (!home || e.still < 1.5f)
                {
                    lie.head = 0f;
                    e.nursing = false;
                    if (e.dam != null && e.dam.stepping) e.dam.stepping = false;
                    Glide(e.foal, e.dam == null ? (e.stall.transform.position, e.stall.transform.eulerAngles.y) : e.nest.Corner(fs));
                    continue;
                }
                Together(e.dam, e.foal);
                float ms = e.dam.transform.localScale.x;
                if (!Glide(e.dam, e.nest.Mare(ms))) continue;                       // she stands side-on, so there is room for both
                bool want = Time.time > e.nurseAt;
                if (Glide(e.foal, want ? e.nest.Nursing(ms, fs) : e.nest.Beside(ms, fs)) && want)
                {
                    if (!e.nursing) { e.nursing = true; e.nurseAt = Time.time; e.still = 2f; }
                    lie.head = NurseHead;
                    if (e.still > 20f)
                    {
                        e.nursing = false;
                        e.nurseAt = Time.time + Random.Range(1.7f, 2.9f) * RanchClock.SecondsPerHour;    // not enough alone: it still wants your milk
                        lie.head = 0f;
                        e.foal.Needs.Feed(0.1f);
                    }
                }
            }
        }

        /// <summary>What a young foal needs from you now, or null: shown after its name.</summary>
        static string Need(RanchHorse h)
        {
            if (!IsYoung(h) || h.Needs == null) return null;
            string f = FoalKey(h);
            if (h.Needs.hunger < 0.7f) return "needs milk";
            if (RanchStore.GetInt(f + "checked", 0) != Day) return "needs its daily check";
            if (RanchStore.GetInt(f + "straw", 0) != Day) return "needs fresh straw";
            return "well cared for today";
        }

        static readonly string[] Checks =
        {
            "bright eyes, warm ears and four steady legs. All is well.", "a strong heartbeat and a full belly. All is well.",
            "clean nose, clean coat, and it nibbles your sleeve. All is well.",
        };

        /// <summary>The care button of a young foal (HorseBoosts.Care): milk, the daily check, fresh straw.</summary>
        public static string FoalCare(RanchHorse h, bool act)
        {
            if (h == null || h.Needs == null || InBirth(h)) return null;
            string f = FoalKey(h);
            bool milk = h.Needs.hunger < 0.7f, check = RanchStore.GetInt(f + "checked", 0) != Day, straw = RanchStore.GetInt(f + "straw", 0) != Day;
            if (!milk && !check && !straw) return null;
            if (!act) return milk ? "Give milk" : check ? "Check foal" : "Fresh straw";
            RanchStore.SetFloat(f + "care", Mathf.Min(CareMost, RanchStore.GetFloat(f + "care", 0f) + 1f));
            string name = Name(h);
            if (milk)
            {
                h.Needs.Feed(0.5f);
                return $"{name} drinks the whole bottle and licks its lips.  " + RanchWallet.Earn(0, 3);
            }
            RanchStore.SetInt(f + (check ? "checked" : "straw"), Day);
            RanchStore.Flush();
            return (check ? $"You check {name} over: " + Checks[(Day + h.gameObject.name.Length) % Checks.Length] : $"You shake out clean, dry straw for {name}.") + "  " + RanchWallet.Earn(0, 3);
        }

        static bool InBirth(RanchHorse h) => Instance != null && Instance.labor != null && Instance.labor.foal == h;

        // ------------------------------------------------------------------ growing up

        /// <summary>Foals grow from BornSize to full size over GrowDays; at RideDays a filly is a mare, a colt a
        /// stallion, with a stall of its own.</summary>
        void Grow()
        {
            if (foalRoot == null) return;
            foreach (Transform t in foalRoot)
            {
                var h = t.GetComponent<RanchHorse>();
                if (h == null || h.Needs == null) continue;
                ApplySize(h);
                if (IsYoung(h) || h.Ridden) continue;
                if (h.kind == "filly" || h.kind == "colt")
                {
                    string grown = h.kind == "filly" ? "mare" : "stallion", f = FoalKey(h);
                    if (!h.Needs.Named) h.Needs.displayName = h.Needs.displayName.Replace(h.kind, grown);
                    h.kind = grown;
                    h.SetTack(true);
                    h.held = h.keepIn = h.stepping = false;
                    var lie = h.GetComponent<HorseLying>();
                    if (lie != null) { lie.Set(0f, 0.5f); lie.head = 0f; }
                    h.Needs.hungerMinutes = HorseNeeds.HungerDays * RanchClock.RealMinutesPerDay;
                    h.Needs.coatMinutes = HorseNeeds.CoatDays * RanchClock.RealMinutesPerDay;
                    // Good care shows: up to six points on what it will be good at.
                    float care = RanchStore.GetFloat(f + "care", 0f) / CareMost, lift = 0.06f * care;
                    if (lift > 0f)
                    {
                        h.Needs.TrainSpeed(lift);
                        h.Needs.TrainJumping(lift);
                        for (int i = 0; i < 4; i++) HorseStats.Train(h, i, lift);
                    }
                    var free = h.StallNumber > 0 ? null : HorseDealer.FreeStall();
                    string where = h.StallNumber > 0 ? "" : free != null ? $" It moves to stall {free.number}." : " Your stalls are full, so it lives out in the pasture until one is free.";
                    if (h.StallNumber == 0 && free == null) h.TurnOut();
                    Say($"{Name(h)} is grown and ready to ride{(care > 0.6f ? ", strong and quick from all that good care" : "")}.{where}", 9f);
                }
                if (h.StallNumber > 0 || !h.Tamed) continue;
                var stall = HorseDealer.FreeStall();
                if (stall == null) continue;
                h.TakeStall(stall);
                Vector3 d = stall.transform.position - h.transform.position;
                d.y = 0f;
                if (d.magnitude > 80f || !h.GoToStall(stall)) h.PutInStall(stall);
            }
        }
    }
}
