using System.Collections.Generic;
using Breeds;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// Coat genetics for foals (user, Dec 25, 2026, B1514: "foals should look like a combination of both parents").
    /// Each horse carries two copies of eight real coat genes; a foal takes one copy of each from its dam and one
    /// from its sire. So two chestnuts always have a chestnut foal, a palomino can only come from a parent with the
    /// cream gene, and a gray foal needs a gray parent. A bought or tamed horse's genes are worked out from its coat
    /// (what the coat can't show is drawn from its name, so it never changes); a foal's are saved with it.
    /// The coat itself is one of the game's coat textures: a parent's own when the foal's genes give that color, so
    /// its markings come down too, else one from the parents' breeds, else any breed's.
    /// </summary>
    public class FoalGenes
    {
        // How many of the two copies are the one that shows: extension (black pigment), agouti (bay), cream, dun,
        // gray, tobiano (pinto), leopard (Appaloosa) and silver.
        public const int E = 0, A = 1, Cream = 2, Dun = 3, Gray = 4, Pinto = 5, Leopard = 6, Silver = 7, Count = 8;
        public readonly int[] n = new int[Count];

        public override string ToString()
        {
            string s = "";
            foreach (int v in n) s += Mathf.Clamp(v, 0, 2);
            return s;
        }

        public static FoalGenes Parse(string s)
        {
            if (s == null || s.Length != Count) return null;
            var g = new FoalGenes();
            for (int i = 0; i < Count; i++)
            {
                if (s[i] < '0' || s[i] > '2') return null;
                g.n[i] = s[i] - '0';
            }
            return g;
        }

        /// <summary>The same number for the same text on every device (string.GetHashCode may differ between runs).</summary>
        public static int Seed(string s)
        {
            uint h = 2166136261u;
            foreach (char c in s ?? "") h = (h ^ c) * 16777619u;
            return (int)(h & 0x7fffffff);
        }

        static bool Has(string coat, string word) => coat.Contains(word);
        static bool IsRed(string coat) => Has(coat, "chestnut") || Has(coat, "sorrel") || Has(coat, "palomino") || Has(coat, "golden") || Has(coat, "red dun");
        static bool IsGray(string coat) => (Has(coat, "gray") || Has(coat, "white")) && !Has(coat, "silver");

        /// <summary>Genes that give this coat. The breed (may be null) says which hidden colors its lines carry: a
        /// breed with no red coat has no chestnut foals, and one with only gray coats is always gray.</summary>
        public static FoalGenes FromCoat(string coat, string breed, string name)
        {
            coat = (coat ?? "").ToLowerInvariant();
            var rng = new System.Random(Seed(name + "|" + coat));
            bool redLines = true, onlyGray = false;
            var b = breed != null ? BreedCatalog.Find(breed) : null;
            if (b != null && b.coats != null && b.coats.Length > 0)
            {
                redLines = false;
                onlyGray = true;
                foreach (var c in b.coats)
                {
                    string cn = c.name.ToLowerInvariant();
                    if (IsRed(cn) || Has(cn, "pinto") || Has(cn, "blanket")) redLines = true;
                    if (!IsGray(cn)) onlyGray = false;
                }
            }
            var g = new FoalGenes();
            int Shown(double single) => rng.NextDouble() < single ? 1 : 2;      // one copy or two of a gene that shows
            int Hidden() { double r = rng.NextDouble(); return r < 0.35 ? 0 : r < 0.8 ? 1 : 2; }
            int Black() => redLines ? Shown(0.6) : 2;

            if (Has(coat, "leopard") || Has(coat, "blanket") || Has(coat, "appaloosa")) g.n[Leopard] = Shown(0.7);
            if (Has(coat, "pinto") || Has(coat, "piebald")) g.n[Pinto] = Shown(0.75);
            if (IsGray(coat)) g.n[Gray] = onlyGray ? 2 : Shown(0.7);

            if (Has(coat, "palomino")) { g.n[E] = 0; g.n[A] = Hidden(); g.n[Cream] = 1; }
            else if (Has(coat, "buckskin")) { g.n[E] = Black(); g.n[A] = Shown(0.5); g.n[Cream] = 1; }
            else if (Has(coat, "grulla")) { g.n[E] = Black(); g.n[A] = 0; g.n[Dun] = Shown(0.6); }
            else if (Has(coat, "red dun")) { g.n[E] = 0; g.n[A] = Hidden(); g.n[Dun] = Shown(0.6); }
            else if (Has(coat, "dun")) { g.n[E] = Black(); g.n[A] = Shown(0.5); g.n[Dun] = Shown(0.6); }
            else if (Has(coat, "silver") || Has(coat, "chocolate")) { g.n[E] = Black(); g.n[A] = 0; g.n[Silver] = 1; }
            else if (Has(coat, "black")) { g.n[E] = Black(); g.n[A] = 0; }
            else if (IsRed(coat)) { g.n[E] = 0; g.n[A] = Hidden(); }
            else if (Has(coat, "bay") || Has(coat, "brown") || Has(coat, "dark")) { g.n[E] = Black(); g.n[A] = Shown(0.5); }
            else
            {
                // The base color can't be seen (a gray, a leopard, a plain pinto): any of the three.
                g.n[E] = redLines ? Hidden() : 2;
                g.n[A] = Hidden();
            }
            return g;
        }

        /// <summary>The plain coat name of a horse ("chestnut"), without its breed.</summary>
        public static string CoatOf(RanchHorse h)
        {
            if (h == null || h.coatNames == null || h.coatIndex < 0 || h.coatIndex >= h.coatNames.Length) return "pinto";   // the farm's Paint
            string c = h.coatNames[h.coatIndex] ?? "", b = Breeding.BreedOf(h);
            if (b != null && c.StartsWith(b, System.StringComparison.OrdinalIgnoreCase)) c = c.Substring(b.Length);
            return c.Trim().ToLowerInvariant();
        }

        public static FoalGenes Of(RanchHorse h)
        {
            if (Breeding.IsFoal(h))
            {
                var kept = Parse(RanchStore.GetText(Breeding.FoalKey(h) + "genes", ""));
                if (kept != null) return kept;
            }
            return FromCoat(CoatOf(h), Breeding.BreedOf(h), h != null ? h.gameObject.name : "");
        }

        /// <summary>One copy of each gene from each parent.</summary>
        public static FoalGenes Cross(FoalGenes dam, FoalGenes sire, System.Random rng)
        {
            var g = new FoalGenes();
            for (int i = 0; i < Count; i++)
                g.n[i] = (rng.NextDouble() * 2.0 < dam.n[i] ? 1 : 0) + (rng.NextDouble() * 2.0 < sire.n[i] ? 1 : 0);
            return g;
        }

        /// <summary>The coats of the game these genes can show as, the best match first.</summary>
        public string[] Looks()
        {
            bool red = n[E] == 0, bay = !red && n[A] > 0;
            if (n[Gray] > 0) return new[] { "dapple gray", "gray", "white" };
            if (n[Leopard] > 0) return red ? new[] { "blanket", "leopard" } : bay ? new[] { "bay blanket", "leopard" } : new[] { "leopard" };
            if (n[Pinto] > 0) return red ? new[] { "pinto" } : bay ? new[] { "dark pinto", "pinto" } : new[] { "black pinto", "dark pinto", "pinto" };
            if (n[Dun] > 0) return !red && !bay ? new[] { "grulla", "dun" } : red ? new[] { "red dun", "dun" } : new[] { "dun" };
            if (n[Cream] > 0 && red) return new[] { "palomino", "golden palomino" };
            if (n[Cream] > 0 && bay) return new[] { "buckskin" };
            if (red) return new[] { "chestnut", "sorrel", "golden", "dark chestnut", "light chestnut" };
            if (bay) return new[] { "bay", "dark bay", "brown", "dark brown" };
            if (n[Silver] > 0) return new[] { "silver dapple", "chocolate", "dark chocolate", "light chocolate" };
            return new[] { "black" };
        }

        /// <summary>The same horse without patches or spots: what a foal's own patches are painted over (B1532).</summary>
        public FoalGenes Solid()
        {
            var g = Parse(ToString());
            if (g.n[Gray] == 0) g.n[Pinto] = g.n[Leopard] = 0;
            return g;
        }

        /// <summary>A coat for these genes: the breed it is painted for and its place in that breed's list, or
        /// false when no herd horse carries one. Each parent is a breed (or null) and the coat it wears.</summary>
        public bool Pick(string damBreed, string damCoat, string sireBreed, string sireCoat, System.Random rng, out string breed, out int index)
        {
            var looks = new List<string>(Looks());
            var picks = new List<(string breed, int index)>();
            void From(string b, string only)
            {
                var cat = b != null ? BreedCatalog.Find(b) : null;
                if (cat == null || cat.coats == null) return;
                for (int i = 0; i < cat.coats.Length; i++)
                {
                    string cn = cat.coats[i].name.ToLowerInvariant();
                    if (only != null ? cn == only : looks.Contains(cn)) { if (HorseDealer.Template(cat.name) != null) picks.Add((cat.name, i)); }
                }
            }
            // A parent's own coat, so the foal has its blaze, socks or patches too.
            if (looks.Contains(damCoat)) From(damBreed, damCoat);
            if (looks.Contains(sireCoat)) From(sireBreed, sireCoat);
            if (picks.Count == 0) { From(damBreed, null); From(sireBreed, null); }
            for (int l = 0; l < looks.Count && picks.Count == 0; l++)
                foreach (var b in BreedCatalog.All) From(b.name, looks[l]);
            breed = null;
            index = -1;
            if (picks.Count == 0) return false;
            var p = picks[rng.Next(picks.Count)];
            breed = p.breed;
            index = p.index;
            return true;
        }
    }

    /// <summary>
    /// A foal's looks from both parents (B1514): the copy of one parent's breed is reshaped part of the way to the
    /// other's (height, barrel, neck, bone, leg length and head carriage), and it wears the coat its genes gave it.
    /// </summary>
    public static class FoalLooks
    {
        const float ShapeStep = 0.5f;           // Breeds/Editor/BreedSetup.ShapeStep: a blend shape at 100 is 1.5 times

        /// <summary>Reshapes this horse (not switched on yet) toward another breed; t is that breed's share. A parent
        /// with no catalog breed counts as the plain body. Gives the size factor for the horse. With shape (FoalMarks, B1532)
        /// each trait has its own share and its own luck, so no two foals of a pair are built the same.</summary>
        public static float Blend(RanchHorse h, string otherBreed, float t, float[] shape = null)
        {
            bool own1 = shape != null && shape.Length >= 10;
            float Share(int i) => own1 ? Mathf.Clamp(shape[i], 0.2f, 0.8f) : t;
            float Luck(int i) => own1 ? shape[i] : 0f;
            var hb = h.GetComponent<HorseBreed>();
            var own = hb != null ? BreedCatalog.Find(hb.breed) : null;
            var other = BreedCatalog.Find(string.IsNullOrEmpty(otherBreed) ? "Paint" : otherBreed);
            if (own == null || other == null || (own == other && !own1) || (t <= 0f && !own1) || hb.axis == null || own.model != other.model) return 1f;
            var rig = BreedCatalog.RigFor(own.model);
            var animator = h.GetComponentInChildren<Animator>(true);
            if (rig == null || animator == null) return 1f;

            float W(float k) => Mathf.Max(0f, (k - 1f) / ShapeStep * 100f);
            foreach (var smr in h.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (smr.sharedMesh == null) continue;
                void Shape(string name, float a, float b, int trait, int luck)
                {
                    int i = smr.sharedMesh.GetBlendShapeIndex(name);
                    if (i >= 0) smr.SetBlendShapeWeight(i, Mathf.Lerp(W(a + Luck(luck)), W(b + Luck(luck)), Share(trait)));
                }
                Shape("BreedWide", own.wide, other.wide, 1, 6);
                Shape("BreedDeep", own.deep, other.deep, 1, 6);
                Shape("BreedNeck", own.neck, other.neck, 2, 7);
                Shape("BreedLegs", own.legs, other.legs, 3, 8);
            }

            var tilt = hb.axis;
            var all = animator.GetComponentsInChildren<Transform>(true);
            string fore = rig.Bone("fore"), hind = rig.Bone("hind");
            float ground = float.MaxValue, sum = 0f;
            int legs = 0;
            foreach (var b in all) ground = Mathf.Min(ground, tilt.InverseTransformPoint(b.position).y);
            foreach (var b in all)
                if (b.name.Contains(fore) || b.name.Contains(hind)) { sum += tilt.InverseTransformPoint(b.position).y - ground; legs++; }
            float legHeight = legs > 0 ? sum / legs / Mathf.Max(0.3f, own.legLength) : 0f;

            var bones = new List<Transform>();
            var pitch = new List<float>();
            var scale = new List<float>();
            void Edit(string key, float p, float s)
            {
                foreach (var b in all) if (b.name.Contains(key)) { bones.Add(b); pitch.Add(p); scale.Add(s <= 0f ? 1f : s); }
            }
            foreach (var e in other.edits ?? new BreedCatalog.Edit[0]) Edit(rig.Bone(e.bone), e.pitch, e.scale);
            // The luck in leg length is worked into the other parent's, so the share between them comes out right.
            float tl = Share(3), otherLeg = other.legLength + (tl > 0f ? Luck(9) / tl : 0f);
            if (Mathf.Abs(otherLeg - 1f) > 0.001f) { Edit(fore, 0f, otherLeg); Edit(hind, 0f, otherLeg); }
            string head = rig.Bone("head"), neck = rig.neck != null && rig.neck.Length > 0 ? rig.neck[0] : "Neck";
            hb.Blend(bones.ToArray(), pitch.ToArray(), scale.ToArray(),
                b => b.name.Contains(fore) || b.name.Contains(hind) ? tl : b.name.Contains(head) ? Share(4) : b.name.Contains(neck) ? Share(2) : Share(1));

            // Longer or shorter legs raise or lower the body, as BreedSetup does for a whole breed.
            Vector3 up = Vector3.up * ((Mathf.Lerp(own.legLength, otherLeg, tl) - own.legLength) * legHeight);
            animator.transform.localPosition += up;
            if (h.seat != null) h.seat.localPosition += up;
            h.riderLegSpread *= Mathf.Lerp(1f, Mathf.Lerp(own.wide, other.wide, Share(1)) + Luck(6), 1.5f) / Mathf.Lerp(1f, own.wide, 1.5f);
            return Mathf.Lerp(own.size, other.size, Share(0)) * (1f + Luck(5)) / own.size;
        }

        /// <summary>Gives the horse one coat of any breed (the breeds share one body, so the coats fit all of them).
        /// The name leaves the breed out for a cross. marks paints it as this one foal's own (B1532); look names a
        /// painted pattern ("black pinto").</summary>
        public static bool Wear(RanchHorse h, string coatBreed, int index, bool cross, FoalMarks marks = null, FoalGenes genes = null, string look = null)
        {
            var from = HorseDealer.Template(coatBreed);
            var cat = BreedCatalog.Find(coatBreed);
            if (from == null || cat == null || cat.coats == null || from.coatTextures == null || index < 0 || index >= cat.coats.Length || index >= from.coatTextures.Length) return false;
            string own = Breeding.BreedOf(h), name = cat.coats[index].name.ToLowerInvariant();
            var tex = from.coatTextures[index];
            if (marks != null) tex = marks.Paint(h.gameObject.name, tex, cat.name, name, genes);
            if (!string.IsNullOrEmpty(look)) name = look;
            h.coatTextures = new[] { tex };
            h.coatTints = new[] { from.coatTints != null && index < from.coatTints.Length ? from.coatTints[index] : Color.white };
            h.hairTints = new[] { marks != null ? marks.hair : from.hairTints != null && index < from.hairTints.Length ? from.hairTints[index] : Color.white };
            h.coatNames = new[] { cross || own == null ? name : own + " " + name };
            h.coatIndex = 0;
            return true;
        }
    }
}
