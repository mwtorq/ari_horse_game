using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace Style
{
    /// <summary>
    /// The bright style prototype (B440): one switch that changes the game's overall look and leaves every model,
    /// horse and person as it is. With the style on:
    ///   light      a warmer sun, softer shadows and a brighter, bluer fill, so shade reads cool and never black;
    ///   color      richer greens (yellow-green grass turned toward emerald) and sky blues, gentle bloom;
    ///   materials  less surface grit: normal maps eased and shine removed on the scenery (not on horses or people),
    ///              and the ground, barn, house and town textures swapped for cleaner, richer copies (B441,
    ///              Tools/style/paint_textures.py; loaded from Resources/Style/Tex by the same file name);
    ///   sky        the same sky with its real clouds, a deeper and bluer blue (a painted sky was tried and dropped:
    ///              its noise-made clouds were soft blobs);
    ///   distance   a blue haze that starts closer, so far hills step back in layers;
    ///   sea        turquoise shallows over a brighter blue.
    /// The switch is "Style" on the three-dot list; the choice is kept on the device. Everything is undone when the
    /// style is turned off, and nothing here edits another stream's code: the day clock, the seasons and the sea
    /// keep writing their own values, and this class adjusts what they wrote, last in the frame.
    /// The build's stills use the same code in the editor (Style.EditorTools.StyleShots), then call Restore().
    /// </summary>
    [DefaultExecutionOrder(1000)]
    public class StyleLook : MonoBehaviour
    {
        public static bool On { get; private set; }

        const string Pref = "style_look_bright";
        const float Near = 0.0015f;

        static readonly Color SunTint = new Color(1.04f, 0.985f, 0.88f, 1f);
        const float SunGain = 0.95f;                                             // of a sun that is 1.2 since B2314 (1.06 of 1.0 before)
        // The day's fills and shadows are worked out for true color. Until build 3769 the stills were drawn in the other color
        // setting, and there blue was 1.2 times red in these fills; in true color the same numbers made the fill light over twice
        // as strong and its blue one and a half times red, and a shadow kept 40% of the sun. So shade was pale and every dry or
        // white thing in it violet or gray (build 3770, style-winter-forest and style-fall-forest).
        const float ShadowGain = 0.90f;                                          // 0.95 becomes about 0.85
        static readonly Color SkyFill = new Color(1.07f, 1.10f, 1.13f, 1f);
        static readonly Color SideFill = new Color(1.13f, 1.16f, 1.18f, 1f);
        static readonly Color GroundFill = new Color(1.17f, 1.15f, 1.10f, 1f);  // warm light bounced up from the ground
        // By moonlight the earlier, stronger fills stay: the night yard reads well with them.
        const float NightShadowGain = 0.63f;
        static readonly Color NightSkyGain = new Color(1.16f, 1.22f, 1.40f, 1f), NightSideGain = new Color(1.30f, 1.38f, 1.52f, 1f), NightGroundGain = new Color(1.38f, 1.34f, 1.24f, 1f);
        static readonly Color HazeTint = new Color(1.00f, 1.02f, 1.03f, 1f);      // pale sky blue; at 0.94, 1.03, 1.12 far land was flat powder blue (build 3756)
        public const float HazeStart = 0.8f, HazeEnd = 0.9f;          // a little nearer than the everyday haze; at 0.45 and 0.55 half of a wide view was plain blue
        const float ReflectionGain = 0.55f;
        const float SkyGain = 0.9f;
        static readonly Color SkyBlue = new Color(0.86f, 0.93f, 1.20f, 1f);
        const float BumpGain = 0.65f, SmoothGain = 0.3f;                          // relief eased a little, shine mostly gone

        // A value some other script owns. Take() gives that script's latest value (or the remembered one when it has
        // not written since our own change); Put() notes what we wrote; Undo() gives the value to put back.
        struct Kept
        {
            public Color src, wrote;
            public bool has;

            public Color Take(Color now)
            {
                if (!has || !Same(now, wrote)) src = now;
                has = true;
                return src;
            }

            public Color Put(Color v) { wrote = v; return v; }

            public bool Undo(Color now, out Color back)
            {
                back = src;
                bool ours = has && Same(now, wrote);
                has = false;
                return ours;
            }

            static bool Same(Color a, Color b) =>
                Mathf.Abs(a.r - b.r) < Near && Mathf.Abs(a.g - b.g) < Near && Mathf.Abs(a.b - b.b) < Near;
        }

        static Color F(float v) => new Color(v, 0f, 0f, 1f);

        class MatKeep
        {
            public float bump, smooth, cutoff;
            public bool hasBump, hasSmooth, tinted;
            public Texture map, paintedMap;
            public Color color;
            public Shader shader;                          // the shader a leaf material had before ours
            public int queue;
            public Texture lookedAt;                       // the picture it carried at the last look, and whether that is a winter one
            public bool wintry;
            string name;                                   // asking a material its name makes a new copy of it each time
            /// <summary>A season's copy of a tree's leaves goes by the name of the leaves it copies.</summary>
            public string Name(Material m) => name ??= Rider.Seasons.Look.LeafName(m.name);
            public bool variant;                           // such a copy: it may still carry the picture of a season gone by
        }

        // Leaf cards get the style's own leaf shader (Resources/Style/Leaf.shader): light wraps round the crown and
        // shade stays green. A lower cut-out keeps more of each leaf cluster, so crowns read fuller.
        static readonly string[] LeafWords = { "leaf_cards", "leaf_autumn", "bloom_cards", "needle_cards", "impostor" };   // far trees too: lit by side, one of a far tree's two crossed cards went dark (B1553)
        // The Ridge's vines and creepers and Willowmere's shrubs: leaf cards too, on town models. Shaded as town paint (Style/Toon)
        // a vine row was split into near-black and pale patches like camouflage (build 3765, world-ridge-vineyard-over-style).
        // Their cut-out stays as it is: World.VineSeasons sets it, and puts it back when anything else moves it.
        static bool IsTownLeaf(string n) => n.StartsWith("Town_t_vineleaf") || n.StartsWith("Town_t_shrubleaf") || n.StartsWith("Town_t_willowleaf");
        const float TownLeafPuff = 0.02f;       // small cards close together: the trees' 14 cm would pull a row apart
        const float LeafCutoffGain = 0.72f;
        const float CorePull = -0.22f;
        static readonly int Cutoff = Shader.PropertyToID("_Cutoff");
        static readonly int LeafFlat = Shader.PropertyToID("_Flat"), LeafPuff = Shader.PropertyToID("_Puff");
        static readonly int LeafWrap = Shader.PropertyToID("_Wrap"), LeafShade = Shader.PropertyToID("_ShadeTint"), LeafShadowSoft = Shader.PropertyToID("_ShadowSoft");
        static Shader leafShader;
        // Opaque scenery, horses and people take the style's own surface shader (Resources/Style/Toon.shader, B449):
        // banded light, cool tinted shade, a rim of light and one drawn highlight. Glass, lamps and other glowing
        // or see-through materials stay on URP Lit.
        static Shader toonShader;
        static bool toonLooked;
        static readonly int ToonRim = Shader.PropertyToID("_Rim"), ToonSheen = Shader.PropertyToID("_Sheen");
        static readonly int ToonBandSoft = Shader.PropertyToID("_BandSoft");
        static readonly int ToonNatural = Shader.PropertyToID("_Natural"), ToonEdgeToMask = Shader.PropertyToID("_EdgeToMask"), ToonStrand = Shader.PropertyToID("_Strand");
        static readonly int ToonMoonGray = Shader.PropertyToID("_MoonGray");
        const float SceneryRim = 0.12f, ScenerySheen = 0.35f, BodyRim = 0.5f, BodySheen = 0.9f;

        /// <summary>Puts the stylized surface shader on an opaque Lit material; false when it has to stay on Lit.</summary>
        static bool Toon(Material m, MatKeep keep, bool body)
        {
            if (!toonLooked) { toonShader = Resources.Load<Shader>("Style/Toon"); toonLooked = true; }
            if (toonShader == null || !toonShader.isSupported) return false;
            if (m.IsKeywordEnabled("_SURFACE_TYPE_TRANSPARENT") || m.IsKeywordEnabled("_EMISSION")) return false;
            if (m.HasProperty("_Surface") && m.GetFloat("_Surface") > 0.5f) return false;
            // Grass and flower tufts stay on their own shader: the drawn light band split a meadow into dark and
            // pale patches (first build of this shader).
            var map = m.HasProperty(BaseMap) ? m.GetTexture(BaseMap) : null;
            string look = (m.name + " " + (map != null ? map.name : "")).ToLowerInvariant();
            if (look.Contains("tuft") || look.Contains("grass")) return false;
            keep.shader = m.shader;
            keep.queue = m.renderQueue;
            keep.cutoff = m.HasProperty(Cutoff) ? m.GetFloat(Cutoff) : 0.5f;
            m.shader = toonShader;
            m.renderQueue = keep.queue;
            m.SetFloat(ToonRim, body ? BodyRim : SceneryRim);
            // Horses and people shade smoothly (a soft turn from light to shade, as in both reference games);
            // scenery keeps the crisper drawn edge.
            m.SetFloat(ToonBandSoft, body ? 0.34f : 0.11f);
            m.SetFloat(ToonSheen, body ? BodySheen : ScenerySheen);
            // People and horses on a PC (B1757): real falloff from light to shade, full surface relief, matte highlights, and
            // soft edges on manes and lashes.
            bool pc = body && PcPlay.PcInput.On;
            // People on every device (realism pass, Dec 30, 2026: "Bring it all up to at least 85%"): on a phone the drawn
            // light band flattened a face to one pale tone with a bright drawn highlight, so skin read as wax. They take
            // the real falloff, relief and matte highlight that a PC already had.
            m.SetFloat(ToonNatural, pc || (body && IsPerson(m.name)) ? 1f : 0f);
            // Skin in shade is warm, from the light that passes through it; the cool shade tint of walls and cloth made
            // a face's shaded side gray, like wax or plaster.
            if (body && IsSkin(m.name)) m.SetColor(ToonShadeTint, SkinShade);
            else if (m.name.StartsWith("bark")) m.SetColor(ToonShadeTint, BarkShade);
            // Second pass (Dec 31, 2026, the city people read 84% in build 3711): the sunlit side of a pale face burned
            // out to yellow-white, and the rim light sparkled on the weave of a dark jacket. Skin takes a little less
            // sun, and a person's rim light is fainter.
            m.SetFloat(ToonSunGain, body && IsSkin(m.name) ? 0.84f : 1f);
            if (body && IsPerson(m.name)) m.SetFloat(ToonRim, BodyRim * 0.4f);
            m.SetFloat(ToonEdgeToMask, pc && m.IsKeywordEnabled("_ALPHATEST_ON") ? 1f : 0f);
            return true;
        }
        static bool leafLooked;

        static readonly int ToonShadeTint = Shader.PropertyToID("_ShadeTint"), ToonSunGain = Shader.PropertyToID("_SunGain");
        // Tree trunks in the shade of a wood drew purple-brown, as the cool shade fell on red-brown bark (build 3765, style-pines).
        static readonly Color BarkShade = new Color(0.94f, 1.0f, 0.88f, 1f);
        static readonly Color SkinShade = new Color(1.10f, 0.95f, 0.90f, 1f);

        /// <summary>A person's skin: the townsfolk's, the rider's and the merfolk's skin materials and the city people's heads.</summary>
        static bool IsSkin(string n)
        {
            if (!IsPerson(n)) return false;
            n = n.ToLowerInvariant();
            return n.Contains("skin") || (n.StartsWith("rb_") && n.Contains("_head"));
        }

        /// <summary>A material of a person: the named townsfolk, the city and background people, the rider or the merfolk.</summary>
        static bool IsPerson(string n)
        {
            n = n.ToLowerInvariant();
            return n.StartsWith("rb_") || n.StartsWith("townsfolk_") || n.StartsWith("rider_") || n.StartsWith("mer_");
        }

        /// <summary>A horse's mane and tail are many thin strand cards, every one of them an edge: the rim of light
        /// and the drawn highlight lit each card's edge, so the mane read as a spiky black mass with pale tips (B1471,
        /// user on Android, Dec 25 2026). They take neither, and a softer turn into shade. The coat keeps a gentler
        /// highlight than the shine on tack and paint, so a horse doesn't look polished or wet (B1472: "Horse also
        /// shiny").</summary>
        static void HorseHairAndCoat(Material m)
        {
            string n = m.name.ToLowerInvariant();
            // The city people's hair cards are thin strand cards too (B1450): no rim of light and no drawn highlight
            // on their edges, so the hair doesn't read as a hard pale-edged shell.
            if (n.StartsWith("rb_") && n.Contains("_opacity") && !n.Contains("glasses") && !CityHeadsAsScenery)
            {
                m.SetFloat(ToonRim, 0f);
                m.SetFloat(ToonSheen, 0f);
                m.SetFloat(ToonBandSoft, 0.5f);
                return;
            }
            if (!n.Contains("horse") && !n.Contains("akhal")) return;
            m.SetFloat(ToonMoonGray, HorseMoonGray);
            if (n.Contains("hair") || n.Contains("mane") || n.Contains("tail"))
            {
                // Light that runs along the strands, and soft strand edges wherever the device smooths edges (B1984).
                m.SetFloat(ToonStrand, 1f);
                m.SetFloat(ToonEdgeToMask, m.IsKeywordEnabled("_ALPHATEST_ON") ? 1f : 0f);
                m.SetFloat(ToonRim, 0f);
                m.SetFloat(ToonSheen, 0f);
                m.SetFloat(ToonBandSoft, 0.5f);
            }
            else if (n.Contains("coat"))
            {
                m.SetFloat(ToonSheen, HorseCoatSheen);
                // Real falloff, the muscles' full relief and a matte highlight on every device (B1984), as a PC and the
                // people already had: the drawn highlight lay on a dark coat in gray patches with hard edges.
                m.SetFloat(ToonNatural, 1f);
            }
        }
        const float HorseCoatSheen = 0.35f;
        // How much of the blue night light a horse takes (B1493): enough left to read as night, not a lavender glow.
        const float HorseMoonGray = 0.85f;

        static bool IsLeaf(string n)
        {
            // The scarlet, rust, late-green and blossom trees carry copies of the leaf material (Seasons.VariantOf). Not known
            // for leaves, they were shaded as painted wood: pale flat cards and long streaks in every such crown (B2413,
            // build 3770, style-fall-forest).
            n = Rider.Seasons.Look.LeafName(n);
            foreach (var w in LeafWords) if (n.StartsWith(w)) return true;
            return false;
        }

        static readonly Dictionary<Material, MatKeep> mats = new Dictionary<Material, MatKeep>();
        static readonly Dictionary<TerrainLayer, float> layers = new Dictionary<TerrainLayer, float>();
        static readonly Dictionary<TerrainLayer, Texture2D> layerMaps = new Dictionary<TerrainLayer, Texture2D>();
        static readonly Dictionary<string, Texture2D> painted = new Dictionary<string, Texture2D>();
        static readonly int BaseMap = Shader.PropertyToID("_BaseMap");
        static readonly int BaseColor = Shader.PropertyToID("_BaseColor");
        // The solid core inside each tree crown is nearly black, which reads as holes of black shade between the
        // leaves; with the style on it becomes an even tone of leaf shade (the leaf shader with _Flat 1; lit by
        // its own facets it showed from below as a hard shape, in the stills of runs 50988710292 to 50998704185).
        static readonly Color KelpColor = new Color(0.46f, 0.42f, 0.15f, 1f);
        static readonly Color CoralColor = new Color(1.0f, 0.36f, 0.40f, 1f);   // vivid enough to stay pink under the blue water
        static readonly int SwayId = Shader.PropertyToID("_Sway");
        static readonly int ViewCutOn = Shader.PropertyToID("_ViewCutOn");
        static readonly Color CoreGain = new Color(7.0f, 7.4f, 6.2f, 1f);
        /// <summary>The broadleaf core's own color was near black and is about twice as light now (B1836), so its gain is
        /// about half: this style looks as before. Pines keep their dark core and the full gain.</summary>
        static Color CoreGainFor(string material, bool leafShaded)
        {
            Color gain = leafShaded ? CoreGain : new Color(1.5f, 1.9f, 1.4f, 1f);
            if (!material.StartsWith("canopy_core")) return gain * new Color(0.53f, 0.78f, 0.65f, 1f);        // the color this look had before the everyday core was lightened (WorldBuilder.MatFor)
            gain *= new Color(0.46f, 0.55f, 0.5f, 1f);
            // An autumn tree's own core was lightened for the classic look (WorldBuilder.MatFor, 0.30, 0.13, 0.03 to
            // 0.50, 0.29, 0.06): this style keeps the color it had.
            return material.Contains("autumn") ? gain * new Color(0.60f, 0.45f, 0.5f, 1f) : gain;
        }
        // The sea: clear turquoise shallows over a brighter blue (World/Water's own colors are darker and grayer).
        static readonly Color SeaShallow = new Color(0.34f, 0.67f, 0.67f, 1f), SeaDeep = new Color(0.16f, 0.34f, 0.46f, 1f);   // at 0.06, 0.40, 0.84 the sea was poster blue from the air (build 3756)
        // Rivers, brooks and ponds: the sea's blue made them read as paint laid over the meadows.
        static readonly Color FreshShallow = new Color(0.34f, 0.50f, 0.43f, 1f), FreshDeep = new Color(0.15f, 0.30f, 0.29f, 1f);
        static readonly int Fresh = Shader.PropertyToID("_Fresh");
        static readonly int Shallow = Shader.PropertyToID("_Shallow"), Deep = Shader.PropertyToID("_Deep");
        static readonly Dictionary<Material, (Color shallow, Color deep)> seas = new Dictionary<Material, (Color, Color)>();
        // The sea also takes the style's own water shader (Resources/Style/Water.shader: surf and a foam line).
        static readonly Dictionary<Material, (Shader shader, int queue)> seaShaders = new Dictionary<Material, (Shader, int)>();
        static Shader seaShader;
        static bool seaLooked;
        static readonly int BumpScale = Shader.PropertyToID("_BumpScale");
        static readonly int Smoothness = Shader.PropertyToID("_Smoothness");
        static readonly int Exposure = Shader.PropertyToID("_Exposure");
        static readonly int SkyTint = Shader.PropertyToID("_Tint");

        static Kept sunColor, sunPower, sunShadow, ambSky, ambSide, ambGround, fogColor, fogStart, fogEnd, reflection, skyPower, skyColor;
        static Light sun;
        static GameObject volumeGo;
        static VolumeProfile profile;
        static TextureCurve hueCurve, satCurve;
        static Material sky;
        static Shader skyShader, skyWas;
        static bool skyLooked;
        static bool firstPass;

        static GUIStyle buttonStyle, noteStyle;
        float scanAt;

        // ------------------------------------------------------------------ the player
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Boot()
        {
            var go = new GameObject("StyleLook");
            DontDestroyOnLoad(go);
            go.AddComponent<StyleLook>();
        }

        IEnumerator Start()
        {
            // One frame later than everything else, so the day clock has taken its own copy of the sky first.
            yield return null;
            yield return null;
            if (PlayerPrefs.GetInt(Pref, 1) == 1) Apply();
        }

        void LateUpdate()
        {
            if (!On) return;
            Step();
            // Scenery that loads later (the world arrives in pieces on small devices) gets the same treatment. The look through
            // every material the game holds used to be done in one picture, which stood still for it every eight seconds
            // (B2042); now it goes on for about a thousandth of a second a picture until it is through.
            if (scan == null)
            {
                if (Time.unscaledTime < scanAt) return;
                scan = Scan();
            }
            long until = System.Diagnostics.Stopwatch.GetTimestamp() + System.Diagnostics.Stopwatch.Frequency / 1000;
            bool more = true;
            while (more && System.Diagnostics.Stopwatch.GetTimestamp() < until) more = scan.MoveNext();
            if (more) return;
            scan = null;
            scanAt = Time.unscaledTime + 8f;
        }

        // The swap takes a few seconds on a device (every material, terrain and texture), and the screen stood still
        // meanwhile, so testers tapped again (user, Dec 24: "didn't give any indication that it was changing"). A tap
        // now shows "Changing style..." at once, does the swap two frames later so that text is on screen first,
        // and ignores more taps until the swap is done.
        static bool changing;

        IEnumerator Change()
        {
            changing = true;
            yield return null;
            yield return null;
            try
            {
                if (On) Restore(); else Apply();
                PlayerPrefs.SetInt(Pref, On ? 1 : 0);
                PlayerPrefs.Save();
            }
            finally
            {
                changing = false;
            }
        }

        void OnGUI()
        {
            if (changing && !Ranch.RanchMap.IsOpen)
            {
                if (noteStyle == null) noteStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                noteStyle.fontSize = Mathf.Max(14, Ranch.RanchHud.FontBase / 30);
                noteStyle.normal.textColor = Color.white;
                var safe = GameScreen.safeArea;
                float w = Mathf.Min(safe.width * 0.8f, noteStyle.fontSize * 14f), h = noteStyle.fontSize * 2.2f;
                var box = new Rect(safe.x + (safe.width - w) / 2f, GameScreen.height - safe.yMax + safe.height * 0.45f, w, h);
                Ranch.RanchHud.Notice(box, "Changing style...", noteStyle);
            }
            if (!Ranch.RanchHud.MenuOpen || Ranch.RanchMap.IsOpen) return;
            if (buttonStyle == null) buttonStyle = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            // Same size as the other rows of the three-dot list (RanchPlayer: FontBase / 38). GameScreen.height made
            // this one larger on phones and iPads (user, Dec 22: "\"style\" button currently large text").
            buttonStyle.fontSize = Mathf.Max(12, Ranch.RanchHud.FontBase / 38);
            GUI.color = new Color(1f, 1f, 1f, 0.92f);
            string text = changing ? "Changing style..." : On ? "Style: new" + Plain() : "Style: classic";
            if (Ranch.RanchHud.Button(Ranch.RanchHud.MenuSlot(4), text, buttonStyle) && !changing)
                StartCoroutine(Change());
            GUI.color = Color.white;
        }

        // ------------------------------------------------------------------ on and off
        /// <summary>Turns the style on. Safe to call in the editor without play mode (the build's stills).</summary>
        public static void Apply()
        {
            if (On) return;
            World.WorldLamps.DayFacades();      // the city's walls as they are by day (B2116)
            On = true;
            firstPass = true;
            MakeVolume();
            Soften();
            firstPass = false;
            Step();
        }

        /// <summary>Puts everything back exactly as it was.</summary>
        public static void Restore()
        {
            if (!On) return;
            World.WorldLamps.DayFacades();
            On = false;
            scan = null;

            if (sun != null)
            {
                if (sunColor.Undo(sun.color, out var c)) sun.color = c;
                if (sunPower.Undo(F(sun.intensity), out var p)) sun.intensity = p.r;
                if (sunShadow.Undo(F(sun.shadowStrength), out var s)) sun.shadowStrength = s.r;
            }
            if (ambSky.Undo(RenderSettings.ambientSkyColor, out var a1)) RenderSettings.ambientSkyColor = a1;
            if (ambSide.Undo(RenderSettings.ambientEquatorColor, out var a2)) RenderSettings.ambientEquatorColor = a2;
            if (ambGround.Undo(RenderSettings.ambientGroundColor, out var a3)) RenderSettings.ambientGroundColor = a3;
            if (fogColor.Undo(RenderSettings.fogColor, out var f1)) RenderSettings.fogColor = f1;
            if (fogStart.Undo(F(RenderSettings.fogStartDistance), out var f2)) RenderSettings.fogStartDistance = f2.r;
            if (fogEnd.Undo(F(RenderSettings.fogEndDistance), out var f3)) RenderSettings.fogEndDistance = f3.r;
            if (reflection.Undo(F(RenderSettings.reflectionIntensity), out var r1)) RenderSettings.reflectionIntensity = r1.r;
            sun = null;

            if (sky != null)
            {
                if (skyPower.Undo(F(sky.GetFloat(Exposure)), out var e1)) sky.SetFloat(Exposure, e1.r);
                if (skyColor.Undo(sky.GetColor(SkyTint), out var e2)) sky.SetColor(SkyTint, e2);
                if (skyWas != null && sky.shader == skyShader) sky.shader = skyWas;
            }
            skyWas = null;
            skyPower.has = false;
            skyColor.has = false;
            sky = null;

            WinterCrowns(false);
            foreach (var kv in mats)
            {
                if (kv.Key == null) continue;
                if (kv.Value.hasBump) kv.Key.SetFloat(BumpScale, kv.Value.bump);
                if (kv.Value.hasSmooth) kv.Key.SetFloat(Smoothness, kv.Value.smooth);
                if (kv.Value.paintedMap != null && kv.Key.GetTexture(BaseMap) == kv.Value.paintedMap) kv.Key.SetTexture(BaseMap, kv.Value.map);
                if (kv.Value.tinted) kv.Key.SetColor(BaseColor, kv.Value.color);
                if (kv.Value.shader != null && (kv.Key.shader == leafShader || kv.Key.shader == toonShader))
                {
                    kv.Key.shader = kv.Value.shader;
                    kv.Key.renderQueue = kv.Value.queue;
                    kv.Key.SetFloat(Cutoff, kv.Value.cutoff);
                }
            }
            mats.Clear();
            foreach (var kv in glows)
            {
                if (kv.Key == null) continue;
                kv.Key.SetColor(EmissionColor, kv.Value.emission);
                if (!kv.Value.keyword) kv.Key.DisableKeyword("_EMISSION");
            }
            glows.Clear();
            foreach (var kv in panes) PaneAlpha(kv.Key, kv.Value);
            panes.Clear();
            glowNow = -1f;
            coresTurned = 0;
            foreach (var kv in seas)
            {
                if (kv.Key == null) continue;
                kv.Key.SetColor(Shallow, kv.Value.shallow);
                kv.Key.SetColor(Deep, kv.Value.deep);
            }
            seas.Clear();
            foreach (var kv in seaShaders)
            {
                if (kv.Key == null || kv.Key.shader != seaShader) continue;
                kv.Key.shader = kv.Value.shader;
                kv.Key.renderQueue = kv.Value.queue;
            }
            seaShaders.Clear();
            foreach (var kv in layers)
                if (kv.Key != null) kv.Key.normalScale = kv.Value;
            layers.Clear();
            bool ground = false;
            foreach (var kv in layerMaps)
            {
                if (kv.Key == null || kv.Value == null) continue;
                // only where our copy is still in place (the seasons may have put their own texture there since)
                if (kv.Key.diffuseTexture == Painted(kv.Value)) { kv.Key.diffuseTexture = kv.Value; ground = true; }
            }
            layerMaps.Clear();
            painted.Clear();
            foreach (var kv in groundMats)
                if (kv.Key != null && kv.Value != null && kv.Key.shader == groundShader) { kv.Key.shader = kv.Value; ground = true; }
            groundMats.Clear();
            if (ground) { FreshGround(); RebakeFarGround(); }
            TallGrass(false);

            if (volumeGo != null) Kill(volumeGo);
            if (profile != null) Kill(profile);
            hueCurve?.Release();
            satCurve?.Release();
            volumeGo = null;
            profile = null;
            hueCurve = null;
            satCurve = null;
            Rider.Seasons.Look.VariantsFollow();
            Rider.Seasons.Look.Cores();       // the crown cores are the seasons' again: brown in fall, gray-brown in winter
        }

        static void Kill(Object o)
        {
            if (Application.isPlaying) Destroy(o); else DestroyImmediate(o);
        }

        // ------------------------------------------------------------------ light, haze and sky, every frame
        static void Step()
        {
            // Under the sea the water sets its own light and murk; leave those alone.
            bool openAir = !RenderSettings.fog || RenderSettings.fogMode == FogMode.Linear;
            Shader.SetGlobalFloat(StyleUnder, openAir ? 0f : 1f);           // sunlight nets on the sea floor
            // Devices that draw without HDR (3 GB tier) cut colors off at white: the style shaders roll the top off.
            var pipe = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
            Shader.SetGlobalFloat(StyleLDR, pipe != null && !pipe.supportsHDR ? 1f : 0f);

            // The sky material (the day clock's own copy while playing): a little deeper and bluer. A different
            // material in its place starts fresh.
            var current = RenderSettings.skybox;
            if (current != sky)
            {
                sky = current != null && current.HasProperty(Exposure) && current.HasProperty(SkyTint) ? current : null;
                skyPower.has = false;
                skyColor.has = false;
                skyWas = null;
                // The photo sky gives way to the drawn one (Resources/Style/Sky.shader): a clean gradient with
                // drawn clouds. It reads the same _Exposure and _Tint, so the day clock keeps working on it.
                if (sky != null && sky.shader != null && sky.shader.name.EndsWith("Skybox/Cubemap"))
                {
                    if (!skyLooked) { skyShader = Resources.Load<Shader>("Style/Sky"); skyLooked = true; }
                    if (skyShader != null && skyShader.isSupported) { skyWas = sky.shader; sky.shader = skyShader; }
                }
            }
            if (sky != null)
            {
                bool drawn = skyWas != null;
                sky.SetFloat(Exposure, skyPower.Put(F(skyPower.Take(F(sky.GetFloat(Exposure))).r * (drawn ? 1f : SkyGain))).r);
                sky.SetColor(SkyTint, skyColor.Put(skyColor.Take(sky.GetColor(SkyTint)) * (drawn ? Color.white : SkyBlue)));
            }

            if (!openAir) return;
            if (sun == null) sun = RenderSettings.sun;
            // Night, as drawn games show it: readable blue moonlight rather than near black. The day clock turns
            // the light blue for the moon, so its color says how far into the night it is.
            float night = 0f, dusk = 0f;
            if (sun != null)
            {
                Color raw = sunColor.Take(sun.color);
                night = Mathf.Clamp01((raw.b - raw.r) / Mathf.Max(raw.b, 1e-3f) * 3f);
                // Sunset: the low orange sun leaves the ground dim; drawn games keep it glowing warm
                dusk = Mathf.Clamp01(((raw.r - raw.b) / Mathf.Max(raw.r, 1e-3f) - 0.2f) * 2.5f);
                sun.color = sunColor.Put(raw * SunTint);
                sun.intensity = sunPower.Put(F(sunPower.Take(F(sun.intensity)).r * SunGain * (1f + 0.7f * night + 0.7f * dusk))).r;
                sun.shadowStrength = sunShadow.Put(F(sunShadow.Take(F(sun.shadowStrength)).r * Mathf.Lerp(ShadowGain, NightShadowGain, night))).r;
            }
            // Lit windows and lamps: they come on over the sunset and glow warm all night. By the day clock's own
            // daylight (the editor's stills have no Instance, so they look the clock up), else by the moon's color.
            var clock = Ranch.RanchClock.Instance;
            if (clock == null && !Application.isPlaying) clock = Object.FindFirstObjectByType<Ranch.RanchClock>();
            float dark = clock != null ? 1f - clock.Daylight : night;
            dark *= 1f - Mathf.Clamp01(Ranch.RanchClock.Indoor);       // from inside the house the night stays dark
            SetGlow(Mathf.Clamp01(Mathf.Max(dark * 1.4f, (dusk - 0.3f) * 0.5f)));
            float hall = Mathf.Clamp01(Ranch.RanchClock.Hall);          // a city hall's own light already holds its fill (HallSky)
            RenderSettings.ambientSkyColor = ambSky.Put(ambSky.Take(RenderSettings.ambientSkyColor) * Color.Lerp(Color.Lerp(SkyFill, NightSkyGain, night), Color.white, hall) + NightFill * night + DuskFill * dusk);
            RenderSettings.ambientEquatorColor = ambSide.Put(ambSide.Take(RenderSettings.ambientEquatorColor) * Color.Lerp(Color.Lerp(SideFill, NightSideGain, night), Color.white, hall) + NightFill * (0.8f * night) + DuskFill * (0.9f * dusk));
            RenderSettings.ambientGroundColor = ambGround.Put(ambGround.Take(RenderSettings.ambientGroundColor) * Color.Lerp(Color.Lerp(GroundFill, NightGroundGain, night), Color.white, hall));
            RenderSettings.fogColor = fogColor.Put(fogColor.Take(RenderSettings.fogColor) * HazeTint);
            RenderSettings.fogStartDistance = fogStart.Put(F(fogStart.Take(F(RenderSettings.fogStartDistance)).r * HazeStart)).r;
            RenderSettings.fogEndDistance = fogEnd.Put(F(fogEnd.Take(F(RenderSettings.fogEndDistance)).r * HazeEnd)).r;
            RenderSettings.reflectionIntensity = reflection.Put(F(reflection.Take(F(RenderSettings.reflectionIntensity)).r * ReflectionGain)).r;
        }

        // Window glass and lamp heads (URP Lit; they never take the toon shader): their emission is raised toward a
        // warm lamplight at night. Windows had none, so _EMISSION is turned on with a black glow by day.
        static readonly Dictionary<string, float> GlowGains = new Dictionary<string, float>
        {
            { "Town_t_glass", 0.9f },          // town houses, shops' upper floors, landmarks' glass walls
            { "Town_t_winglass", 0.9f },       // landmark windows (B1599)
            { "Town_t_houseglass", 1.1f },     // the towns' houses, whose glow shows their curtains (B2218)
            { "Town_t_pane", 1.6f },           // see-through shop windows (alpha 0.22 dims the glow)
            { "glass", 0.55f },                // ranch buildings' windows (Ranch/Art/materials.json)
            { "window_glass", 0.62f },         // the walk-in farmhouses' see-through panes: see PaneNight; at 0.9 they drew white (build 3756)
            { "Town_lamp_glass", 1.6f },       // street lamp heads
            { "Town_lamp_bulb", 1.8f },        // bulbs: street lamps, cave lanterns, shop pendants, theater marquee
        };
        // True light, not a screen color: (1, 0.78, 0.42) drew every window the same pale cream card (build 3769).
        static readonly Color GlowWarm = new Color(1f, 0.56f, 0.19f, 0f);
        static readonly int EmissionColor = Shader.PropertyToID("_EmissionColor");
        static readonly Dictionary<Material, (Color emission, bool keyword, float gain)> glows =
            new Dictionary<Material, (Color, bool, float)>();
        static float glowNow = -1f;
        // The farmhouses' panes show the lit rooms behind them, and lamplight on blue and sage walls came through as
        // cold white and pale green (build 3748, style-yard-night). From outside at night the glass itself holds
        // more of the lamplight, so the windows read warm; by day, and from indoors, it is as clear as it was.
        static readonly Dictionary<Material, float> panes = new Dictionary<Material, float>();
        const float PaneNight = 0.6f;          // at 0.8 nothing of the room showed (build 3769); 0.55 was too clear only while the glow was pale

        /// <summary>Notes a window or lamp material (by its exact name) so SetGlow can light it.</summary>
        static void Glow(Material m)
        {
            if (glows.ContainsKey(m) || !GlowGains.TryGetValue(m.name, out float gain) || !m.HasProperty(EmissionColor)) return;
            bool had = m.IsKeywordEnabled("_EMISSION");
            glows[m] = (m.GetColor(EmissionColor), had, gain);
            if (!had) { m.SetColor(EmissionColor, Color.black); m.EnableKeyword("_EMISSION"); }
            if (m.name == "window_glass" && m.HasProperty(BaseColor)) panes[m] = m.GetColor(BaseColor).a;
            glowNow = -1f;                                   // lit to the hour on the next Step
        }

        static void PaneAlpha(Material m, float a)
        {
            if (m == null) return;
            var c = m.GetColor(BaseColor);
            c.a = a;
            m.SetColor(BaseColor, c);
        }

        /// <summary>0 by day, 1 at night. Writes the materials only when the value has moved (a few times a game hour).</summary>
        static void SetGlow(float g)
        {
            if (glowNow >= 0f && Mathf.Abs(g - glowNow) < 0.01f && (g > 0f || glowNow == 0f)) return;
            glowNow = g;
            foreach (var kv in glows)
                if (kv.Key != null) kv.Key.SetColor(EmissionColor, kv.Value.emission + GlowWarm * (g * kv.Value.gain));
            foreach (var kv in panes) PaneAlpha(kv.Key, Mathf.Lerp(kv.Value, Mathf.Max(kv.Value, PaneNight), g));
        }

        // ------------------------------------------------------------------ color
        static void MakeVolume()
        {
            profile = ScriptableObject.CreateInstance<VolumeProfile>();
            profile.hideFlags = HideFlags.DontSave;

            var color = profile.Add<ColorAdjustments>(false);
            color.postExposure.Override(0.02f);
            color.contrast.Override(5f);
            color.saturation.Override(4f);       // was 13 while the textures were photos; drawn textures are already clean color
            color.colorFilter.Override(new Color(1f, 0.998f, 0.985f));

            var wb = profile.Add<WhiteBalance>(false);
            wb.temperature.Override(2f);

            // Shade leans blue and is lifted a little; highlights lean warm.
            var smh = profile.Add<ShadowsMidtonesHighlights>(false);
            smh.shadows.Override(new Vector4(0.95f, 1.0f, 1.12f, 0.03f));
            smh.highlights.Override(new Vector4(1.015f, 1.0f, 0.98f, 0f));

            // Hue runs 0 to 1 along the curve (yellow 0.17, green 0.33, sky blue 0.58); 0.5 means "no change".
            // Yellow-green grass and leaves turn toward emerald, and teal sky turns toward blue; greens and blues
            // are made richer. (Tried and dropped: a plain boost gave lime grass, a stronger turn gave mint.)
            // Build 3756: with that turn and boost a lawn drew (124,190,89) and leaves (66,158,49), neon beside the everyday
            // look's (121,139,61). The turn is now slight and greens are a touch calmer, so they come out as sunlit grass.
            var curves = profile.Add<ColorCurves>(false);
            hueCurve = new TextureCurve(new[]
            {
                new Keyframe(0f, 0.5f), new Keyframe(0.13f, 0.5f), new Keyframe(0.21f, 0.515f),
                new Keyframe(0.30f, 0.5f), new Keyframe(0.39f, 0.495f), new Keyframe(0.45f, 0.5f),
                new Keyframe(0.51f, 0.532f), new Keyframe(0.60f, 0.5f), new Keyframe(1f, 0.5f),
            }, 0.5f, true, new Vector2(0f, 1f));
            satCurve = new TextureCurve(new[]
            {
                new Keyframe(0f, 0.5f), new Keyframe(0.15f, 0.5f), new Keyframe(0.22f, 0.47f),
                new Keyframe(0.33f, 0.47f), new Keyframe(0.44f, 0.5f), new Keyframe(0.58f, 0.58f), new Keyframe(0.72f, 0.5f), new Keyframe(1f, 0.5f),
            }, 0.5f, true, new Vector2(0f, 1f));
            curves.hueVsHue.Override(hueCurve);
            curves.hueVsSat.Override(satCurve);

            var bloom = profile.Add<Bloom>(false);
            bloom.threshold.Override(0.92f);
            bloom.intensity.Override(0.16f);         // a light glow only: more reads as soft focus
            bloom.scatter.Override(0.7f);

            var vig = profile.Add<Vignette>(false);
            vig.intensity.Override(0.1f);

            volumeGo = new GameObject("Style Volume") { hideFlags = HideFlags.DontSave };
            if (Application.isPlaying) DontDestroyOnLoad(volumeGo);
            var vol = volumeGo.AddComponent<Volume>();
            vol.isGlobal = true;
            vol.priority = 5f;
            vol.sharedProfile = profile;
        }

        // ------------------------------------------------------------------ materials
        /// <summary>Horses, people and other living things keep their coats, skin and hair as made; so do glass and water.</summary>
        static bool IsCharacter(string n)
        {
            n = n.ToLowerInvariant();
            // The city and background people (B1450): their heads and hair cards are named "..._head" and
            // "..._opacity", which none of the words below match, so a face was drawn as scenery (a hard edge between
            // light and shade, no soft light) on a body drawn as a person.
            if (n.StartsWith("rb_") && !CityHeadsAsScenery) return true;
            foreach (var w in CharacterWords)
                if (n.Contains(w)) return true;
            return false;
        }

        /// <summary>For the before stills only (People.Editor.PeopleShots): city heads drawn as scenery, as before B1450.</summary>
        public static bool CityHeadsAsScenery;

        static readonly string[] CharacterWords =
        {
            "horse", "coat", "akhal", "paint", "mane", "tail", "hoof", "eye", "skin", "hair", "body", "face", "teeth",
            "tongue", "lash", "brow", "cat", "fur", "mer", "rider", "townsfolk", "background", "person", "cloth",
            "shirt", "pants", "boot", "saddle", "bridle", "tack", "leather", "foal",
            "glass", "water", "window",                    // these keep their shine
        };

        // B2054: 1.4 read as flat toy paint on the town streets (style-streets-*), now about 18% less
        const float TownSatGain = 1.15f, TownValueGain = 1.05f;
        const float BodyBumpGain = 0.8f, BodySmoothGain = 0.7f;
        static readonly string[] ShineWords = { "eye", "glass", "water", "window", "teeth", "tongue", "hoof", "mer", "leather", "boot" };

        static bool KeepsShine(string n)
        {
            n = n.ToLowerInvariant();
            foreach (var w in ShineWords)
                if (n.Contains(w)) return true;
            return false;
        }

        // The look through all materials and ground layers that is under way, a little in each picture, or null.
        static IEnumerator scan;
        // Materials the style has nothing to do with (other shaders, copies), by their number: asked once, not at every look.
        static readonly HashSet<int> passed = new HashSet<int>();

        /// <summary>The whole look at once: when the style is turned on, and for the stills.</summary>
        static void Soften()
        {
            scan = null;
            passed.Clear();
            for (var all = Scan(); all.MoveNext(); ) { }
        }

        // Each step is small: a material, a ground layer, or one of the short jobs at the end.
        static IEnumerator Scan()
        {
            int looked = 0;
            foreach (var m in Resources.FindObjectsOfTypeAll<Material>())
            {
                if ((++looked & 63) == 0) yield return null;
                if (m == null || mats.ContainsKey(m) || seas.ContainsKey(m) || passed.Contains(m.GetHashCode())) continue;
                yield return null;
                if (m == null || m.shader == null) continue;
                passed.Add(m.GetHashCode());
                if (m.shader.name == "World/Water")
                {
                    if (!seas.ContainsKey(m) && m.HasProperty(Shallow) && m.HasProperty(Deep))
                    {
                        seas[m] = (m.GetColor(Shallow), m.GetColor(Deep));
                        bool fresh = m.HasProperty(Fresh) && m.GetFloat(Fresh) > 0.5f;
                        m.SetColor(Shallow, fresh ? FreshShallow : SeaShallow);
                        m.SetColor(Deep, fresh ? FreshDeep : SeaDeep);
                        if (!seaLooked) { seaShader = Resources.Load<Shader>("Style/Water"); seaLooked = true; }
                        if (seaShader != null && seaShader.isSupported)
                        {
                            seaShaders[m] = (m.shader, m.renderQueue);
                            int queue = m.renderQueue;
                            m.shader = seaShader;
                            m.renderQueue = queue;
                        }
                    }
                    continue;
                }
                if (m.shader.name != "Universal Render Pipeline/Lit" && m.shader.name != "Ranch/Leaf" && m.shader.name != "Ranch/Tuft" && m.shader.name != "World/CaveRock") continue;    // the classic leaf cards and grass tufts (B1984)
                // A copy made after the style came on already carries the softened values of its source.
                if (!firstPass && m.name.EndsWith("(Instance)")) continue;
                Glow(m);
                if (IsCharacter(m.name))
                {
                    // Horses and people keep their models, textures and colors. Only the fine surface relief and
                    // the sheen ease a little, so coats, skin and clothes take the same soft, clean light.
                    if (KeepsShine(m.name))
                    {
                        // Glass keeps its shine, but takes a painted copy of its picture when there is one (the
                        // city's glass towers), so it reads as clear drawn blue glass.
                        if (m.HasProperty(BaseMap))
                        {
                            var pane = m.GetTexture(BaseMap);
                            var drawn = Painted(pane);
                            if (drawn != null && drawn != pane)
                            {
                                m.SetTexture(BaseMap, drawn);
                                mats[m] = new MatKeep { map = pane, paintedMap = drawn };
                            }
                        }
                        continue;
                    }
                    var body = new MatKeep { hasBump = m.HasProperty(BumpScale), hasSmooth = m.HasProperty(Smoothness) };
                    if (body.hasBump) { body.bump = m.GetFloat(BumpScale); m.SetFloat(BumpScale, body.bump * (PcPlay.PcInput.On || IsPerson(m.name) ? 1f : BodyBumpGain)); }
                    if (body.hasSmooth) { body.smooth = m.GetFloat(Smoothness); m.SetFloat(Smoothness, body.smooth * BodySmoothGain); }
                    if (Toon(m, body, true)) HorseHairAndCoat(m);
                    mats[m] = body;
                    continue;
                }
                var keep = new MatKeep
                {
                    hasBump = m.HasProperty(BumpScale),
                    hasSmooth = m.HasProperty(Smoothness),
                    variant = Rider.Seasons.Look.IsVariant(m.name),
                };
                if (keep.hasBump) { keep.bump = m.GetFloat(BumpScale); m.SetFloat(BumpScale, keep.bump * BumpGain); }
                if (keep.hasSmooth) { keep.smooth = m.GetFloat(Smoothness); m.SetFloat(Smoothness, keep.smooth * SmoothGain); }
                if (m.HasProperty(BaseMap))
                {
                    var map = m.GetTexture(BaseMap);
                    var copy = SeaStone(m.name) ?? Painted(map);
                    if (copy != null && copy != map) { keep.map = map; keep.paintedMap = copy; m.SetTexture(BaseMap, copy); }
                    // The sea city's drawn masonry has its own block layout, so the photo stone's normal map (cracks and
                    // grit in other places) would draw a dirty pattern over the clean blocks: switched off there.
                    if (keep.hasBump && SeaStone(m.name) != null) m.SetFloat(BumpScale, 0f);
                    // and it is old stone under water, not glaze: the shell columns' 0.62 shine drew lilac sheets of sky (B1984)
                    if (keep.hasSmooth && SeaStone(m.name) != null) m.SetFloat(Smoothness, Mathf.Min(keep.smooth, 0.18f));
                }
                if ((IsLeaf(m.name) || IsTownLeaf(m.name)) && m.HasProperty(Cutoff))
                {
                    if (!leafLooked) { leafShader = Resources.Load<Shader>("Style/Leaf"); leafLooked = true; }
                    if (leafShader != null && leafShader.isSupported)
                    {
                        keep.shader = m.shader;
                        keep.queue = m.renderQueue;
                        keep.cutoff = m.GetFloat(Cutoff);
                        m.shader = leafShader;
                        m.renderQueue = keep.queue;
                        m.SetFloat(Cutoff, IsTownLeaf(m.name) ? keep.cutoff : keep.cutoff * LeafCutoffGain);
                        if (IsTownLeaf(m.name)) m.SetFloat(LeafPuff, TownLeafPuff);
                        if (m.name.StartsWith("needle_cards"))
                        {
                            // Build 3730 (style-pines, 72%): with the full light wrap and the lower cut-out each pine
                            // spray read as one flat painted card. Pines keep their own ragged cut-out and a darker,
                            // cooler underside, so the boughs show depth.
                            m.SetFloat(Cutoff, keep.cutoff);
                            m.SetFloat(LeafWrap, 0.28f);
                            m.SetColor(LeafShade, new Color(0.58f, 0.74f, 0.70f, 1f));
                            m.SetFloat(LeafShadowSoft, 0.85f);
                        }
                    }
                }
                // the dark middle of a vine row, like a crown's core: one even tone of leaf shade
                if (m.name.StartsWith("Town_t_vinecore") && m.HasProperty(Cutoff))
                {
                    if (!leafLooked) { leafShader = Resources.Load<Shader>("Style/Leaf"); leafLooked = true; }
                    if (leafShader != null && leafShader.isSupported)
                    {
                        keep.shader = m.shader;
                        keep.queue = m.renderQueue;
                        keep.cutoff = m.GetFloat(Cutoff);
                        m.shader = leafShader;
                        m.renderQueue = keep.queue;
                        m.SetFloat(LeafFlat, m.name.StartsWith("Town_t_vinecore_far") ? 0f : 1f);      // a far row's middle takes the sun like the leaves it stands for (B2433)
                        m.SetFloat(LeafPuff, 0f);
                    }
                }
                if (keep.shader != null && m.name.StartsWith("Town_")) { }        // leaves keep the color World.VineSeasons gives them
                else if (m.name.StartsWith("Town_m_kelpleaf") || m.name.StartsWith("Town_m_reef")) { }     // their textures already hold the plant's own color
                else if (m.name.StartsWith("Town_m_kelp") && m.HasProperty(BaseColor))
                {
                    // Kelp as it grows: olive and golden brown, not grass green, so the sea city's forests read as
                    // real kelp with the sunlight playing through them.
                    keep.color = m.GetColor(BaseColor);
                    keep.tinted = true;
                    m.SetColor(BaseColor, new Color(KelpColor.r, KelpColor.g, KelpColor.b, keep.color.a));
                }
                else if (m.name.StartsWith("Town_m_coral") && m.HasProperty(BaseColor))
                {
                    // Coral in soft reef pink and peach rather than brick red.
                    keep.color = m.GetColor(BaseColor);
                    keep.tinted = true;
                    m.SetColor(BaseColor, new Color(CoralColor.r, CoralColor.g, CoralColor.b, keep.color.a));
                }
                else if ((m.name.StartsWith("Town_rock_face") || m.name.StartsWith("Town_t_beachrock")) && m.HasProperty(BaseColor))
                {
                    // Scanned gray rock (the Gem Mine's mouth, cave mouths, sea rocks): under the drawn light its pale scan
                    // washed out to lavender white with no ledges (build 3714, style-mine-mouth). A darker, slightly warm
                    // gray keeps the stone's grain, as the red rock got.
                    keep.color = m.GetColor(BaseColor);
                    keep.tinted = true;
                    m.SetColor(BaseColor, new Color(keep.color.r * 0.68f, keep.color.g * 0.66f, keep.color.b * 0.62f, keep.color.a));
                }
                else if ((m.name == "Town_t_snow" || m.name.StartsWith("Town_t_snow_pack")) && m.HasProperty(BaseColor))
                {
                    // Snow on roofs and ledges: the drawn sun's yellow made it cream, (226,220,207), beside the ground's snow, which takes
                    // the same light without the yellow (build 3769, world-village-winter-air-style; B2336).
                    keep.color = m.GetColor(BaseColor);
                    keep.tinted = true;
                    m.SetColor(BaseColor, new Color(keep.color.r * 0.94f, keep.color.g * 0.97f, keep.color.b * 1.05f, keep.color.a));
                }
                else if (m.name.StartsWith("Town_") && m.HasProperty(BaseColor))
                {
                    // Town paint: the colored walls, doors, awnings and trim go a step more cheerful; whites and
                    // grays stay as they are.
                    var paint = m.GetColor(BaseColor);
                    Color.RGBToHSV(paint, out float h, out float s, out float v);
                    // earth is not paint: packed streets and mud walls keep their everyday color, or a desert street glowed orange (B2320)
                    bool earth = m.name.StartsWith("Town_t_street_") || m.name.StartsWith("Town_t_earth") || m.name.StartsWith("Town_t_adobe")
                        || m.name.StartsWith("Town_t_water") || m.name.StartsWith("Town_t_canalwater");         // nor is water: the fountains were basins of blue enamel
                    if (s > 0.08f && !earth)
                    {
                        // Saturation stays under 0.62 (0.72 before B2054): a deep red wall at full saturation sat on the edge of the color grade,
                        // which drew it in two flat steps (a dark oval across the red houses).
                        var rich = Color.HSVToRGB(h, Mathf.Min(0.62f, s * TownSatGain), Mathf.Min(1f, v * TownValueGain));
                        rich.a = paint.a;
                        keep.color = paint;
                        keep.tinted = true;
                        m.SetColor(BaseColor, rich);
                    }
                }
                else if ((m.name.StartsWith("canopy_core") || m.name.StartsWith("pine_core")) && m.HasProperty(BaseColor))
                {
                    // The core takes the leaf shader with even shading: one calm tone of leaf
                    // shade inside the crown, with no facets to show from below.
                    if (!leafLooked) { leafShader = Resources.Load<Shader>("Style/Leaf"); leafLooked = true; }
                    if (leafShader != null && leafShader.isSupported && m.HasProperty(Cutoff))
                    {
                        keep.shader = m.shader;
                        keep.queue = m.renderQueue;
                        keep.cutoff = m.GetFloat(Cutoff);
                        m.shader = leafShader;
                        m.renderQueue = keep.queue;
                        m.SetFloat(LeafFlat, 1f);
                        m.SetFloat(LeafPuff, CorePull);           // drawn in a little, to sit behind the leaves
                    }
                    // its own color, not the fall brown or winter gray the seasons may have given it in the other look
                    keep.color = Rider.Seasons.Look.CoreOwn(m, out var ownCore) ? ownCore : m.GetColor(BaseColor);
                    keep.tinted = true;
                    // the strong gain only suits the evenly shaded core; under URP Lit it stays a deep green
                    m.SetColor(BaseColor, keep.color * CoreGainFor(m.name, keep.shader != null));
                }
                if (keep.shader == null) Toon(m, keep, false);          // everything that did not get the leaf shader
                if (m.name.StartsWith("bark") && m.HasProperty(ViewCutOn)) m.SetFloat(ViewCutOn, 1f);     // trees never hide the rider (B1507)
                if (m.name.StartsWith("Town_m_kelp") && m.HasProperty(SwayId)) m.SetFloat(SwayId, 1f);   // swings in the current
                mats[m] = keep;
            }
            yield return null;
            bool ground = false;
            foreach (var l in Resources.FindObjectsOfTypeAll<TerrainLayer>())
            {
                if (l == null) continue;
                if (!layers.ContainsKey(l))
                {
                    layers[l] = l.normalScale;
                    l.normalScale *= BumpGain;
                }
                // Checked on every scan: the seasons put a layer's summer texture back when fall and winter end.
                var copy = Painted(l.diffuseTexture);
                if (copy != null && copy != l.diffuseTexture)
                {
                    layerMaps[l] = l.diffuseTexture;
                    l.diffuseTexture = copy;
                    ground = true;
                }
            }
            if (ground) RebakeFarGround();
            yield return null;
            DrawGround();
            TallGrass(true);
            yield return null;
            for (var all = Repaint(); all.MoveNext(); ) yield return null;
            TurnCores();
        }

        /// <summary>The seasons hand a material another picture when the season turns (fall leaves, winter grass
        /// tufts). A material the style already holds then shows the plain picture, so every scan gives it the
        /// painted copy of whatever it carries now, when there is one.</summary>
        static IEnumerator Repaint()
        {
            // Winter shows in the pictures the seasons hand out (its grass tufts carry "winter" in their name),
            // which also holds in the editor's stills, where no clock runs.
            bool winter = false;
            int done = 0;
            foreach (var kv in mats)
            {
                if ((++done & 31) == 0) yield return null;
                var m = kv.Key;
                var keep = kv.Value;
                if (m == null || !m.HasProperty(BaseMap)) continue;
                var now = m.GetTexture(BaseMap);
                if (now == null) continue;
                // The same picture as at the last look: nothing to read or change (names are copied each time they are read).
                if (now == keep.lookedAt) { winter |= keep.wintry; continue; }
                var plain = now == keep.paintedMap ? keep.map : now;       // the picture under our copy
                keep.lookedAt = now;
                keep.wintry = plain != null && plain.name.Contains("winter");
                winter |= keep.wintry;
                if (plain == null || SeaStone(keep.Name(m)) != null) continue;
                var copy = Painted(plain);
                if (copy == null || copy == now) continue;
                keep.map = plain;
                keep.paintedMap = copy;
                keep.lookedAt = copy;
                m.SetTexture(BaseMap, copy);
            }
            Shader.SetGlobalFloat(StyleSnow, winter ? 1f : 0f);
        }

        static readonly int StyleUnder = Shader.PropertyToID("_StyleUnder");
        static readonly int StyleSnow = Shader.PropertyToID("_StyleSnow");
        static readonly int StyleLDR = Shader.PropertyToID("_StyleLDR");

        /// <summary>In fall and winter the seasons give broadleaf crowns their gold and rust leaves, but the crown's
        /// inner core stayed summer green and showed through as green patches. While the leaves are turned, the
        /// core takes a golden brown instead; it goes back to green with the leaves.</summary>
        static void TurnCores()
        {
            int turned = 0;                          // 0 green, 1 fall, 2 winter
            foreach (var kv in mats)
            {
                if (kv.Key == null || kv.Value.variant || !kv.Value.Name(kv.Key).StartsWith("leaf_cards") || !kv.Key.HasProperty(BaseMap)) continue;
                var map = kv.Key.GetTexture(BaseMap);
                if (map == null) continue;
                if (map.name.Contains("winter")) { turned = 2; break; }
                if (map.name.Contains("autumn")) { turned = 1; break; }
            }
            WinterCrowns(turned == 2);
            FallShade();
            if (turned == coresTurned) return;
            coresTurned = turned;
            foreach (var kv in mats)
            {
                if (kv.Key == null || !kv.Value.tinted || !kv.Value.Name(kv.Key).StartsWith("canopy_core")) continue;
                Color gain = CoreGainFor(kv.Value.Name(kv.Key), kv.Value.shader != null);
                // An autumn tree's own core (canopy_core_autumn) is already brown: FallCore turned it dark red.
                bool own = kv.Value.Name(kv.Key).Contains("autumn");
                Color core = kv.Value.color * gain * (turned == 2 ? (own ? OwnWinterCore : WinterCore) : turned == 1 ? (own ? Color.white : FallCore) : Color.white);
                // A bare tree has no mass of shade in its middle: in winter the leaf shader cuts the core out (alpha 0 is under
                // any cutoff), so the sky shows between the twigs. It stood as green lumps inside them (build 3756).
                if (turned == 2 && leafShader != null && kv.Key.shader == leafShader) core.a = 0f;
                kv.Key.SetColor(BaseColor, core);
            }
        }

        // Winter (build 3730, style-winter-forest, 65%): the seasons' dry winter leaves came out under the style's
        // light as full orange fall crowns standing in snow. In winter the broadleaf crowns go thin and a dull
        // gray-brown, the few dead leaves an oak keeps, so the trees read as winter trees.
        // The seasons own these materials' color and set it again whenever the season is applied, so nothing is stored
        // as "the" color: in winter a crown is dulled once from whatever the seasons last set (checked on every scan, in
        // case they set it again), and when winter ends only a color that is still ours is put back.
        static readonly Dictionary<Material, (Color before, Color ours)> winterCrowns = new Dictionary<Material, (Color, Color)>();

        // Fall (build 3748, style-fall-forest, 80%): the leaf shader's cool green underside tint turned the shaded half
        // of a gold or red crown olive green, so a fall crown read as orange paint over green blobs. A crown that
        // carries the autumn leaves takes a warm shade, a bare winter one a plain gray one; green crowns keep the shader's own.
        static readonly Color LeafShadeGreen = new Color(0.78f, 0.90f, 0.70f, 1f), LeafShadeFall = new Color(0.90f, 0.76f, 0.70f, 1f),
            LeafShadeWinter = new Color(0.82f, 0.84f, 0.88f, 1f);      // bare twigs: the green shade drew them teal (build 3748, style-winter-forest)

        static void FallShade()
        {
            foreach (var kv in mats)
            {
                var m = kv.Key;
                if (m == null || kv.Value.shader == null || m.shader != leafShader || !m.HasProperty(BaseMap)) continue;
                if (!kv.Value.Name(m).StartsWith("leaf_cards") && !kv.Value.Name(m).StartsWith("leaf_autumn") && !kv.Value.Name(m).StartsWith("bloom_cards") && !IsTownLeaf(kv.Value.Name(m))) continue;
                var map = m.GetTexture(BaseMap);
                bool warm = map != null && (map.name.Contains("autumn") || map.name.Contains("fall_red") || map.name.Contains("vine_leaf_fall"));      // gold and scarlet; late-green trees stay cool
                bool bare = map != null && map.name.Contains("winter");
                m.SetColor(LeafShade, warm ? LeafShadeFall : bare ? LeafShadeWinter : LeafShadeGreen);
            }
        }

        static void WinterCrowns(bool winter)
        {
            foreach (var kv in mats)
            {
                var m = kv.Key;
                if (m == null || kv.Value.shader == null || m.shader != leafShader || !m.HasProperty(BaseColor)) continue;
                if (!kv.Value.Name(m).StartsWith("leaf_cards") && !kv.Value.Name(m).StartsWith("leaf_autumn") && !kv.Value.Name(m).StartsWith("bloom_cards")) continue;
                Color now = m.GetColor(BaseColor);
                bool had = winterCrowns.TryGetValue(m, out var w);
                if (winter)
                {
                    if (had && now == w.ours) continue;
                    Color ours = now * WinterLeaf;
                    winterCrowns[m] = (now, ours);
                    m.SetColor(BaseColor, ours);
                    m.SetFloat(Cutoff, Mathf.Min(0.9f, kv.Value.cutoff * WinterLeafCutoff));
                }
                else if (had)
                {
                    if (now == w.ours) m.SetColor(BaseColor, w.before);
                    m.SetFloat(Cutoff, kv.Value.cutoff * LeafCutoffGain);
                    winterCrowns.Remove(m);
                }
            }
        }

        static readonly Color WinterLeaf = new Color(0.94f, 0.94f, 0.94f, 1f);   // build 3737: the painted winter atlas itself was orange and dense; it is now gray-brown and thin, so only a light dimming is left here //   // dry orange-brown -> dull gray-brown
        const float WinterLeafCutoff = 1.0f;                                    // thinner crowns: sky shows through

        static readonly Color FallCore = new Color(1.8f, 0.52f, 0.45f, 1f);     // green core -> warm orange-brown
        static readonly Color WinterCore = new Color(1.15f, 0.5f, 0.38f, 1f);   // green core -> dark dull brown, behind thin winter crowns
        static readonly Color OwnWinterCore = new Color(0.8f, 0.78f, 0.78f, 1f);   // an autumn tree's brown core, a little duller in winter
        static int coresTurned;

        /// <summary>Taller, fuller grass, as in the reference games' meadows: every terrain's grass is drawn 35%
        /// taller and 10% wider while the style is on (the world's own grower too, so tiles grown later match).
        /// Classic gets the exact sizes back.</summary>
        static void TallGrass(bool on)
        {
            if (on == grassTall) return;
            grassTall = on;
            float h = on ? GrassTall : 1f / GrassTall, w = on ? GrassWide : 1f / GrassWide;
            foreach (var g in Object.FindObjectsByType<World.WorldGrass>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (g == null || g.sizes == null) continue;
                for (int i = 0; i < g.sizes.Length; i++)
                    g.sizes[i] = new Vector4(g.sizes[i].x * w, g.sizes[i].y * w, g.sizes[i].z * h, g.sizes[i].w * h);
            }
            foreach (var t in Object.FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                var td = t != null ? t.terrainData : null;
                if (td == null) continue;
                var protos = td.detailPrototypes;
                if (protos == null || protos.Length == 0) continue;
                if (!on && grassWas.TryGetValue(td, out var was) && was.Length == protos.Length)
                {
                    td.detailPrototypes = was;           // the exact original sizes
                    continue;
                }
                if (on) grassWas[td] = td.detailPrototypes;
                foreach (var p in protos)
                {
                    p.minHeight *= h; p.maxHeight *= h;
                    p.minWidth *= w; p.maxWidth *= w;
                }
                td.detailPrototypes = protos;
            }
            if (!on) grassWas.Clear();
        }

        static readonly Color DuskFill = new Color(0.205f, 0.14f, 0.12f, 0f);   // a fifth more since the grass ground is lit like its tufts
        static readonly Color NightFill = new Color(0.075f, 0.09f, 0.16f, 0f);   // a little warmer so red rock and sand still read at night
        const float GrassTall = 1.35f, GrassWide = 1.1f;
        static bool grassTall;
        static readonly Dictionary<TerrainData, DetailPrototype[]> grassWas = new Dictionary<TerrainData, DetailPrototype[]>();

        /// <summary>Puts the drawn ground shader (Resources/Style/StyleTerrain.shader: URP's terrain shader with a soft,
        /// wrapped light) on every terrain's material, switched-off terrains included. Same properties, so layers,
        /// holes and the far base map keep working; classic gets the original shader back.</summary>
        static void DrawGround()
        {
            if (!groundLooked) { groundShader = Resources.Load<Shader>("Style/StyleTerrain"); groundLooked = true; }
            if (groundShader == null || !groundShader.isSupported) return;
            bool swapped = false;
            foreach (var t in Object.FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                var m = t != null ? t.materialTemplate : null;
                if (m == null || m.shader == groundShader || groundMats.ContainsKey(m)) continue;
                if (m.shader == null || !m.shader.name.Contains("Terrain/Lit")) continue;
                groundMats[m] = m.shader;
                m.shader = groundShader;
                swapped = true;
            }
            if (swapped) FreshGround();
        }

        /// <summary>Names the drawn parts this device cannot show (a style shader that is missing from the build or
        /// not supported by the device), for the Style button, so a tester can read it off the screen: for example
        /// " (plain: ground)". Empty when everything is drawn.</summary>
        static string Plain()
        {
            string list = "";
            void Check(bool looked, Shader sh, string what)
            {
                if (looked && (sh == null || !sh.isSupported)) list += (list.Length > 0 ? ", " : "") + what;
            }
            Check(groundLooked, groundShader, "ground");
            Check(toonLooked, toonShader, "shading");
            Check(leafLooked, leafShader, "leaves");
            Check(skyLooked, skyShader, "sky");
            Check(seaLooked, seaShader, "water");
            return list.Length > 0 ? " (plain: " + list + ")" : "";
        }

        /// <summary>Hands every terrain its material again. A terrain makes its own hidden material for far ground the
        /// first time it is drawn, and kept that one when only the shader changed: past the base map distance the
        /// ground stayed plain beside drawn ground (B1553).</summary>
        static void FreshGround()
        {
            foreach (var t in Object.FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                var m = t != null ? t.materialTemplate : null;
                if (m == null) continue;
                t.materialTemplate = null;
                t.materialTemplate = m;
            }
        }

        static readonly Dictionary<Material, Shader> groundMats = new Dictionary<Material, Shader>();
        static Shader groundShader;
        static bool groundLooked;

        /// <summary>The repainted copy of a texture, by the same name, or null when there is none.</summary>
        /// <summary>The sea city's own stone (domes, plinths, paving) takes calm drawn masonry (Tools/style/
        /// paint_mer_stone.py) in place of the busy photo stone it shares with the town.</summary>
        static Texture2D SeaStone(string material)
        {
            string n = material.StartsWith("Town_m_stone") ? "mer_stone" : material.StartsWith("Town_m_mosaic") ? "mer_mosaic"
                : material.StartsWith("Town_m_shell") || material.StartsWith("Town_m_seashell") ? "mer_shell" : null;
            if (n == null) return null;
            if (!painted.TryGetValue(n, out var copy)) { copy = Resources.Load<Texture2D>("Style/Tex/" + n); painted[n] = copy; }
            return copy;
        }

        /// <summary>The seasons' summer ground (ranch_grass_summer and the like) is drawn in the style the same as the
        /// everyday ground, so it borrows that copy instead of keeping a second one.</summary>
        static string SummerBase(string name)
        {
            if (!name.EndsWith("_summer")) return name;
            string stem = name.Substring(0, name.Length - 7);
            if (stem.StartsWith("ranch_")) return "terrain_" + stem.Substring(6) + "_matte";
            return stem + "_diff";
        }

        static Texture2D Painted(Texture t)
        {
            if (t == null) return null;
            if (!painted.TryGetValue(t.name, out var copy))
            {
                // Summer grass has its own copy, in the drier color the seasons give the summer tufts: on the everyday
                // copy the olive tufts stood on fresh green ground. Other summer ground borrows the everyday copy.
                copy = Resources.Load<Texture2D>("Style/Tex/" + t.name);
                if (copy == null) copy = Resources.Load<Texture2D>("Style/Tex/" + SummerBase(t.name));
                painted[t.name] = copy;
            }
            return copy;
        }

        /// <summary>Far ground is drawn from each tile's baked base map, which has to be made again after a swap.</summary>
        static void RebakeFarGround()
        {
            foreach (var t in Terrain.activeTerrains)
                if (t != null && t.terrainData != null) t.terrainData.SetBaseMapDirty();
        }
    }
}
