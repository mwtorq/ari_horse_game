using System;
using System.Collections.Generic;
using System.Globalization;
using Breeds;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// What makes one foal unlike every other, even with the same parents (B1532; user, Dec 26, 2026: "Foals should look
    /// different each breeding - even repeat breedings"): its own white on the face and on each leg, its own shade of
    /// coat and mane, its own pinto patches or Appaloosa spots, and its own build. How much white it has follows its
    /// parents. Drawn once at birth, compared with every foal before it and drawn again when too much alike, then kept
    /// with the foal as text. Paint() makes its coat texture from that, the same one every time.
    /// </summary>
    public class FoalMarks
    {
        /// <summary>White on a horse: face and the four legs (left fore, right fore, left hind, right hind), 0 none to 1.</summary>
        public class White
        {
            public readonly float[] n = new float[5];
            public override string ToString() => string.Join(";", Array.ConvertAll(n, v => v.ToString("0.00", CultureInfo.InvariantCulture)));
            public static White Parse(string s)
            {
                var p = (s ?? "").Split(';');
                if (p.Length != 5) return null;
                var w = new White();
                for (int i = 0; i < 5; i++) w.n[i] = F(p[i]);
                return w;
            }
        }

        public const int Plain = 0, Pinto = 1, Blanket = 2, Leopard = 3;
        const float LegMost = 0.47f;            // meters: a stocking up to the knee or hock

        public float star, stripe, length, snip, crook;         // face, in meters on the horse (length 1 = down to the nostrils)
        public readonly float[] legs = new float[4];            // height of the white, in meters; 0 none
        public int patch;
        public float amount;
        public Vector3 seed;
        public Color shade = Color.white, hair = Color.white;   // linear factors for the coat; the mane and tail's own color
        /// <summary>Share of the other parent's build for size, barrel, neck, legs and head; then this foal's own luck
        /// for size, barrel, neck, leg bone and leg length.</summary>
        public readonly float[] shape = { 0.5f, 0.5f, 0.5f, 0.5f, 0.5f, 0f, 0f, 0f, 0f, 0f };

        static float F(string s) => float.TryParse(s, NumberStyles.Float, CultureInfo.InvariantCulture, out float v) ? v : 0f;

        // ------------------------------------------------------------------ kept as text

        float[] All() => new[]
        {
            star, stripe, length, snip, crook, legs[0], legs[1], legs[2], legs[3], patch, amount, seed.x, seed.y, seed.z,
            shade.r, shade.g, shade.b, hair.r, hair.g, hair.b,
            shape[0], shape[1], shape[2], shape[3], shape[4], shape[5], shape[6], shape[7], shape[8], shape[9],
        };

        public override string ToString() => string.Join(",", Array.ConvertAll(All(), v => v.ToString("0.####", CultureInfo.InvariantCulture)));

        public static FoalMarks Parse(string s)
        {
            var p = (s ?? "").Split(',');
            if (p.Length != 30) return null;
            var v = Array.ConvertAll(p, F);
            var m = new FoalMarks { star = v[0], stripe = v[1], length = v[2], snip = v[3], crook = v[4], patch = Mathf.RoundToInt(v[9]), amount = v[10],
                seed = new Vector3(v[11], v[12], v[13]), shade = new Color(v[14], v[15], v[16]), hair = new Color(v[17], v[18], v[19]) };
            for (int i = 0; i < 4; i++) m.legs[i] = v[5 + i];
            for (int i = 0; i < 10; i++) m.shape[i] = v[20 + i];
            return m;
        }

        public static FoalMarks Of(RanchHorse h) => Breeding.IsFoal(h) ? Parse(RanchStore.GetText(Breeding.FoalKey(h) + "marks", "")) : null;

        // ------------------------------------------------------------------ the parents' white

        /// <summary>The white a parent hands on.</summary>
        public static White WhiteOf(RanchHorse h)
        {
            var own = Of(h);
            if (own == null) return WhiteOf(Breeding.BreedOf(h), FoalGenes.CoatOf(h));
            var w = new White();
            w.n[0] = own.stripe > 0f ? Mathf.Clamp(0.5f + own.stripe * 10f, 0.5f, 1f) : own.star > 0f || own.snip > 0f ? 0.32f : 0f;
            for (int i = 0; i < 4; i++) w.n[i + 1] = own.legs[i] / LegMost;
            return w;
        }

        /// <summary>The white painted on a breed's coat (breeds.json "mark").</summary>
        public static White WhiteOf(string breed, string coat)
        {
            var w = new White();
            if ((coat ?? "").Contains("pinto")) for (int i = 0; i < 5; i++) w.n[i] = 0.55f;
            var mark = Mark(breed, coat);
            if (mark == null) return w;
            if (mark.face != null && !string.IsNullOrEmpty(mark.face.kind))
                w.n[0] = mark.face.kind == "blaze" ? 0.65f + mark.face.width * 5f : mark.face.kind == "stripe" ? 0.55f : 0.32f;
            for (int i = 0; mark.legs != null && i < 4 && i < mark.legs.Length; i++) w.n[i + 1] = mark.legs[i] / LegMost;
            return w;
        }

        static BreedCatalog.Mark Mark(string breed, string coat)
        {
            var b = breed != null ? BreedCatalog.Find(breed) : null;
            if (b == null || b.coats == null) return null;
            foreach (var c in b.coats) if (string.Equals(c.name, coat, StringComparison.OrdinalIgnoreCase)) return c.mark;
            return null;
        }

        // ------------------------------------------------------------------ a new foal

        static float Bell(System.Random r) => (float)(r.NextDouble() + r.NextDouble() + r.NextDouble()) / 1.5f - 1f;        // -1 to 1, mostly near 0
        static float Between(System.Random r, float a, float b) => Mathf.Lerp(a, b, (float)r.NextDouble());

        /// <summary>One foal of these parents. hairOf is the mane color that goes with its coat.</summary>
        static FoalMarks Draw(White dam, White sire, FoalGenes g, Color hairOf, System.Random r)
        {
            var m = new FoalMarks { seed = new Vector3(Between(r, 0f, 90f), Between(r, 0f, 90f), Between(r, 0f, 90f)), crook = Bell(r) };
            bool gray = g.n[FoalGenes.Gray] > 0, red = g.n[FoalGenes.E] == 0;
            m.patch = gray ? Plain : g.n[FoalGenes.Leopard] > 1 ? Leopard : g.n[FoalGenes.Leopard] > 0 ? Blanket : g.n[FoalGenes.Pinto] > 0 ? Pinto : Plain;
            m.amount = Between(r, 0.2f, 0.9f);

            float face = Mathf.Lerp(dam.n[0], sire.n[0], Between(r, 0.15f, 0.85f)) + 0.08f + 0.42f * Bell(r) + (m.patch == Pinto ? 0.15f : 0f);
            if (face > 0.14f && face < 0.32f && r.NextDouble() < 0.35) m.snip = Between(r, 0.012f, 0.026f);
            else if (face > 0.14f) m.star = Between(r, 0.014f, 0.03f) + 0.018f * Mathf.Clamp01(face);
            if (face > 0.5f)
            {
                m.stripe = Mathf.Lerp(0.008f, 0.042f, Mathf.Clamp01((face - 0.5f) / 0.6f + 0.15f * Bell(r)));
                m.length = Between(r, 0.55f, 1.12f);
            }
            if (face > 0.36f && r.NextDouble() < 0.4) m.snip = Between(r, 0.014f, 0.034f);

            float all = Mathf.Lerp(Legs(dam), Legs(sire), Between(r, 0.15f, 0.85f));
            for (int i = 0; i < 4; i++)
            {
                float leg = 0.5f * all + 0.5f * Mathf.Lerp(dam.n[i + 1], sire.n[i + 1], Between(r, 0f, 1f)) + 0.5f * Bell(r) + (i > 1 ? 0.06f : 0f);
                if (m.patch == Pinto) leg = Mathf.Max(leg, 0.35f) + 0.3f;           // a pinto's legs are mostly white
                m.legs[i] = leg < 0.17f ? 0f : Mathf.Lerp(0.085f, LegMost, Mathf.Clamp01(leg));
            }

            // Shade: lighter or darker, redder or browner. A gray can be anything from iron to nearly white.
            float light = gray ? Between(r, 0.42f, 1.15f) : Mathf.Exp(0.42f * Bell(r)), warm = (gray ? 0.03f : 0.12f) * Bell(r);
            m.shade = new Color(light * (1f + warm), light, light * (1f - warm));
            var hair = hairOf;
            if (red && !gray && g.n[FoalGenes.Cream] == 0) hair = Color.Lerp(hair, new Color(1f, 0.92f, 0.76f), Mathf.Max(0f, Bell(r)) * 0.9f);        // flaxen
            float hl = Mathf.Exp(0.3f * Bell(r));
            m.hair = new Color(Mathf.Min(hair.r * hl, 1.05f), Mathf.Min(hair.g * hl, 1.05f), Mathf.Min(hair.b * hl, 1.05f));
            if (m.patch == Leopard || (m.patch == Pinto && r.NextDouble() < 0.25 + 0.4 * m.amount)) m.hair = new Color(0.93f, 0.9f, 0.85f);

            for (int i = 0; i < 5; i++) m.shape[i] = Between(r, 0.2f, 0.8f);
            m.shape[5] = 0.045f * Bell(r);
            for (int i = 6; i < 9; i++) m.shape[i] = 0.09f * Bell(r);
            m.shape[9] = 0.03f * Bell(r);
            return m;
        }

        static float Legs(White w) => (w.n[1] + w.n[2] + w.n[3] + w.n[4]) / 4f;

        /// <summary>How unlike two foals look: about 1 for one clear difference, such as a sock more or a blaze for a star.</summary>
        public float Unlike(FoalMarks o)
        {
            if (o.patch != patch) return 9f;
            float d = patch == Plain ? 0f : 1.2f;           // patches and spots never fall the same way
            if (patch != Leopard)
            {
                for (int i = 0; i < 4; i++) d += Mathf.Min(1f, Mathf.Abs(legs[i] - o.legs[i]) * 6f);
                d += Mathf.Min(1f, Mathf.Abs(star - o.star) * 14f + Mathf.Abs(stripe - o.stripe) * 40f) + (snip > 0f != o.snip > 0f ? 0.5f : 0f);
            }
            d += Mathf.Min(1.5f, Mathf.Abs(Mathf.Log(shade.g / o.shade.g)) * 2.5f) + Mathf.Abs(shape[5] - o.shape[5]) * 5f;
            return d;
        }

        /// <summary>A foal that looks like none of the others: drawn again, up to 24 times, while it is too much like one.</summary>
        public static FoalMarks Make(White dam, White sire, FoalGenes g, Color hairOf, System.Random r, List<FoalMarks> others)
        {
            FoalMarks best = null;
            float bestBy = -1f;
            for (int i = 0; i < 24 && bestBy < 1.4f; i++)
            {
                var m = Draw(dam, sire, g, hairOf, r);
                float by = 99f;
                foreach (var o in others) if (o != null) by = Mathf.Min(by, m.Unlike(o));
                if (by <= bestBy) continue;
                best = m;
                bestBy = by;
            }
            return best;
        }

        /// <summary>"a blaze and two white stockings", for the birth and the family page; empty for a horse without white.</summary>
        public string Words()
        {
            string face = stripe > 0.021f ? "a blaze" : stripe > 0f ? "a stripe" : star > 0f ? "a star" : snip > 0f ? "a white snip" : "";
            int socks = 0, high = 0;
            foreach (float h in legs) { if (h > 0.27f) high++; else if (h > 0f) socks++; }
            string N(int n) => n == 1 ? "one" : n == 2 ? "two" : n == 3 ? "three" : "four";
            string leg = high > 0 && socks > 0 ? $"{N(high + socks)} white legs" : high > 0 ? $"{N(high)} white stocking{(high > 1 ? "s" : "")}" : socks > 0 ? $"{N(socks)} white sock{(socks > 1 ? "s" : "")}" : "";
            if (patch == Leopard) return "";
            return face.Length > 0 && leg.Length > 0 ? face + " and " + leg : face + leg;
        }

        // ------------------------------------------------------------------ the coat texture

        static Material paint;
        static Texture2D map, parts;
        static readonly Dictionary<string, Texture2D> made = new Dictionary<string, Texture2D>();

        static bool Ready()
        {
            if (paint != null && map != null && parts != null) return true;
            var shader = Resources.Load<Shader>("Backlog/FoalCoat");
            var data = Resources.Load<TextAsset>("Backlog/horse_mark_map");
            const int N = 512;
            if (shader == null || !shader.isSupported || data == null || data.bytes.Length != N * N * 8) { Debug.LogWarning("[Breeding] no foal coat painter: foals wear a plain coat"); return false; }
            Texture2D Load(FilterMode f)
            {
                var t = new Texture2D(N, N, TextureFormat.RGBAHalf, false, true) { filterMode = f, wrapMode = TextureWrapMode.Clamp, hideFlags = HideFlags.DontSave };
                t.LoadRawTextureData(data.bytes);
                t.Apply(false, true);
                return t;
            }
            map = Load(FilterMode.Bilinear);
            parts = Load(FilterMode.Point);
            Resources.UnloadAsset(data);
            paint = new Material(shader) { hideFlags = HideFlags.DontSave };
            return true;
        }

        /// <summary>Frees the painter once the foals are painted: 4 MB the iPad can use.</summary>
        public static void Done()
        {
            foreach (var o in new UnityEngine.Object[] { map, parts, paint })
                if (o != null) { if (Application.isPlaying) UnityEngine.Object.Destroy(o); else UnityEngine.Object.DestroyImmediate(o); }
            map = parts = null;
            paint = null;
        }

        /// <summary>The foal's coat, painted over one of the game's coats; that coat itself when it can't be painted.
        /// Kept by the horse's name: painting it again frees the texture from before.</summary>
        public Texture2D Paint(string key, Texture2D coat, string coatBreed, string coatName, FoalGenes g)
        {
            if (coat == null || !Ready()) return coat;
            var mark = Mark(coatBreed, coatName);
            bool marked = mark != null && ((mark.face != null && !string.IsNullOrEmpty(mark.face.kind)) || (mark.legs != null && mark.legs.Length > 0));
            int size = Mathf.Clamp(coat.width, 256, 1024);
            var rt = RenderTexture.GetTemporary(size, size, 0, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB);
            var was = RenderTexture.active;
            var body = marked ? Middle(coat) : Color.gray;
            bool dark = g != null && g.n[FoalGenes.E] > 0;
            paint.SetTexture("_Map", map);
            paint.SetTexture("_Part", parts);
            paint.SetVector("_Legs", new Vector4(legs[0], legs[1], legs[2], legs[3]));
            paint.SetVector("_Face", new Vector4(star, stripe, length, snip));
            paint.SetVector("_Seed", new Vector4(seed.x, seed.y, seed.z, crook));
            paint.SetVector("_Shade", new Vector4(shade.r, shade.g, shade.b, 1f));
            paint.SetVector("_Patch", new Vector4(patch, amount, marked ? 1f : 0f, 0f));
            paint.SetVector("_Body", new Vector4(body.r, body.g, body.b, 1f));
            paint.SetVector("_LegFill", dark ? new Vector4(0.02f, 0.016f, 0.014f, 1f) : new Vector4(body.r * 0.7f, body.g * 0.65f, body.b * 0.6f, 1f));
            Graphics.Blit(coat, rt, paint);
            RenderTexture.active = rt;
            var t = new Texture2D(size, size, TextureFormat.RGBA32, true) { name = "coat " + key, wrapMode = coat.wrapMode, filterMode = coat.filterMode, anisoLevel = coat.anisoLevel, hideFlags = HideFlags.DontSave };
            t.ReadPixels(new Rect(0, 0, size, size), 0, 0, false);
            t.Apply(true, true);
            RenderTexture.active = was;
            RenderTexture.ReleaseTemporary(rt);
            if (made.TryGetValue(key, out var old) && old != null) { if (Application.isPlaying) UnityEngine.Object.Destroy(old); else UnityEngine.Object.DestroyImmediate(old); }
            made[key] = t;
            return t;
        }

        /// <summary>The plain color of the barrel, in linear light: the coat's middle, read from a tiny copy.</summary>
        static Color Middle(Texture2D coat)
        {
            var a = RenderTexture.GetTemporary(64, 64, 0, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB);
            var was = RenderTexture.active;
            Graphics.Blit(coat, a);
            RenderTexture.active = a;
            var t = new Texture2D(16, 16, TextureFormat.RGBA32, false);
            t.ReadPixels(new Rect(24, 24, 16, 16), 0, 0, false);
            Color sum = Color.black;
            foreach (var c in t.GetPixels()) sum += c.linear;
            RenderTexture.active = was;
            RenderTexture.ReleaseTemporary(a);
            if (Application.isPlaying) UnityEngine.Object.Destroy(t); else UnityEngine.Object.DestroyImmediate(t);
            return sum / 256f;
        }
    }
}
