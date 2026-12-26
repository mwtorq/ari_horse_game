using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace World
{
    /// <summary>
    /// Sunrise with horses of mist at the Standing Stones (B1692; user, Dec 26, 2026: "Some sort of \"magic\" at Standing
    /// Stones, like Stonehenge", then the pick "Sunrise with horses of mist"). On the first morning of each season the low
    /// sun shines in between the two tallest stones, due east, onto the altar stone; the old carvings on the stones glow
    /// in the season's color; pale horses of mist trot round the ring, and all of it fades as the sun climbs. Touch the
    /// altar stone while the carvings glow and it leaves you a small carved stone, a different one each season. It pays
    /// off what Mom says in the opening: "like stepping into another world" (B206).
    ///
    /// Mornings begin at 6:30, when you wake, so in summer, when the sun is up before that, it begins at 6:30 too.
    /// The evening before, and again as you wake that morning, a line on the screen says so. The horses are still copies
    /// of herd horses in the mist shader (Resources/Magic), made only while it lasts and you are near. The altar stone, the
    /// carvings' material and this script are put in the scene by World/Editor/WorldTown. The same on iOS and Android.
    /// </summary>
    public class StoneMagic : MonoBehaviour
    {
        /// <summary>The altar stone's foot, in the middle of the ring.</summary>
        public Vector3 altar;
        /// <summary>The carvings' own material (Town_t_rune), dull until they glow.</summary>
        public Material carving;

        const float Lasts = 1.75f, Rises = 0.12f, Fades = 0.45f;        // game hours; a game hour is a real minute
        const float Near = 260f, Reach = 4.2f;
        const int Horses = 6;
        const float Ring = 15.2f, Pace = 3.4f;

        static readonly int Emission = Shader.PropertyToID("_EmissionColor");
        static readonly int Tone = Shader.PropertyToID("_Color"), Fade = Shader.PropertyToID("_Fade");
        static readonly int GroundId = Shader.PropertyToID("_Ground"), SeedId = Shader.PropertyToID("_Seed"), SpeedId = Animator.StringToHash("Speed");

        /// <summary>What the altar leaves you: spring, summer, fall, winter (Economy/Scripts/Goods.cs).</summary>
        public static readonly string[] Gifts = { "keep_stone_leaf", "keep_stone_sun", "keep_stone_horse", "keep_stone_star" };
        static readonly string[] GiftText =
        {
            "A small stone carved with a new leaf lies in your hand, warm as sunlight.",
            "A small stone carved with the sun lies in your hand, warm as sunlight.",
            "A small stone carved with a running horse lies in your hand, warm as sunlight.",
            "A small stone carved with a star lies in your hand, warm as sunlight.",
        };
        static readonly Color[] Glow =
        {
            new Color(0.62f, 1f, 0.55f), new Color(1f, 0.78f, 0.3f), new Color(1f, 0.5f, 0.2f), new Color(0.55f, 0.8f, 1f),
        };

        class MistHorse { public GameObject go; public Material mat; public Animator anim; public float at, radius, pace; }

        readonly List<MistHorse> horses = new List<MistHorse>();
        GameObject shaft;
        Material shaftMat;
        Light glowLight;
        RanchPlayer player;
        float findAt, horseAt, noteUntil;
        string note = "";
        bool begun, atAltar;
        Rect button;
        bool buttonShown;
        GUIStyle buttonStyle, textStyle;
        Color dull;
        bool dullKept;

        void OnEnable() { RanchPlayer.ExtraOver += Over; }
        void OnDisable() { RanchPlayer.ExtraOver -= Over; End(); }
        bool Over(Vector2 gui) => buttonShown && button.Contains(gui);

        /// <summary>When it begins on that morning: sunrise, or the hour you wake if the sun is up first.</summary>
        public static float Begins(int day) => Mathf.Max(RanchClock.Sunrise(day), RanchClock.WakeHour);

        /// <summary>0 to 1: how strong it is at this day and hour; 0 on every other morning.</summary>
        public static float Strength(int day, float hour)
        {
            if (Rider.Seasons.DayOfSeason(day) != 1) return 0f;
            float t = hour - Begins(day);
            if (t < 0f || t > Lasts) return 0f;
            return Mathf.SmoothStep(0f, 1f, t / Rises) * Mathf.SmoothStep(0f, 1f, (Lasts - t) / Fades);
        }

        void Update()
        {
            var clock = RanchClock.Instance;
            if (clock == null) return;
            if (player == null)
            {
                if (Time.unscaledTime < findAt) return;
                findAt = Time.unscaledTime + 2f;
                player = FindFirstObjectByType<RanchPlayer>();
                if (player == null) return;
            }
            Tell(clock);
            float k = Strength(clock.day, clock.hour);
            Vector3 me = player.transform.position;
            float dx = me.x - altar.x, dz = me.z - altar.z, away = Mathf.Sqrt(dx * dx + dz * dz);
            atAltar = false;
            if (k <= 0f || away > Near) { if (begun) End(); return; }
            if (!begun) Begin();
            int season = (int)Rider.Seasons.Of(clock.day);
            Show(season, k, clock.transform.forward);
            if (horses.Count < Horses && Time.time > horseAt) { horseAt = Time.time + 0.35f; AddHorse(horses.Count); }     // one at a time: no hitch
            Trot(Time.deltaTime, k);
            atAltar = away < Reach && k > 0.15f && !player.Riding && RanchStore.GetInt("stones_gift_day", 0) != clock.day;
        }

        /// <summary>The evening before, and on the morning itself, a line says what the old folks know.</summary>
        void Tell(RanchClock clock)
        {
            int day = clock.day;
            bool eve = Rider.Seasons.DayOfSeason(day) == Rider.Seasons.DaysPerSeason && clock.hour >= 18f && clock.hour < 23f;
            bool morning = Strength(day, clock.hour) > 0f && clock.hour < Begins(day) + Lasts - Fades;
            if (!eve && !morning) return;
            int key = day * 2 + (morning ? 1 : 0);
            if (RanchStore.GetInt("stones_told", 0) == key || WorldPanels.AnyOpen || RanchHud.Covered) return;
            RanchStore.SetInt("stones_told", key);
            var s = Rider.Seasons.Of(eve ? day + 1 : day);
            string name = Rider.Seasons.Name(s).ToLowerInvariant();
            Say(eve ? $"Tomorrow is the first morning of {name}. Old folks say the Standing Stones wake at sunrise."
                    : $"The first sunrise of {name}. The Standing Stones are waking.", 8f);
        }

        void Say(string s, float seconds) { note = s; noteUntil = Time.time + seconds; }

        void Begin()
        {
            begun = true;
            horseAt = 0f;
            GameSound.SoundOut.Play("Opening/Magic/shimmer", altar + Vector3.up, GameSound.Bus.Ambient, 0.8f);
        }

        void End()
        {
            begun = false;
            atAltar = false;
            foreach (var h in horses) { if (h.go != null) Kill(h.go); if (h.mat != null) Kill(h.mat); }
            horses.Clear();
            if (shaft != null) { Kill(shaft); shaft = null; }
            if (shaftMat != null) { Kill(shaftMat); shaftMat = null; }
            glowLight = null;
            if (carving != null && dullKept) carving.SetColor(Emission, dull);
        }

        static void Kill(Object o) { if (Application.isPlaying) Destroy(o); else DestroyImmediate(o); }

        /// <summary>The carvings' glow, the light through the gap and the light on the altar, at strength k.</summary>
        void Show(int season, float k, Vector3 sunDown)
        {
            float breath = 0.88f + 0.12f * Mathf.Sin(Time.time * 1.7f);
            if (carving != null)
            {
                if (!dullKept) { dull = carving.GetColor(Emission); dullKept = true; }
                carving.SetColor(Emission, Color.Lerp(dull, Glow[season] * 1.25f, k * breath));
            }
            if (shaft == null) MakeShaft();
            if (shaft == null) return;
            // From the altar back toward the sun, but never steeper than the gap lets in.
            Vector3 toSun = -sunDown;
            toSun.y = Mathf.Clamp(toSun.y, 0.1f, 0.34f);
            shaft.transform.rotation = Quaternion.LookRotation(toSun.normalized, Vector3.up);
            shaftMat.SetColor(Tone, new Color(1f, 0.72f, 0.42f, 0.26f * k));
            if (glowLight != null) { glowLight.color = Color.Lerp(new Color(1f, 0.8f, 0.55f), Glow[season], 0.5f); glowLight.intensity = 2.6f * k * breath; }
        }

        void MakeShaft()
        {
            var shader = Resources.Load<Shader>("Magic/SunShaft");
            if (shader == null || !shader.isSupported) return;
            shaftMat = new Material(shader) { name = "Stone sun shaft" };
            shaft = new GameObject("Stone Sun Shaft");
            shaft.transform.SetParent(transform, false);
            shaft.transform.position = altar + Vector3.up * 0.75f;
            // Seven sheets fanned round the beam, 70 m long: it covers the altar stone, fills the gap and goes on up toward the sun.
            var v = new List<Vector3>(); var uv = new List<Vector2>(); var tri = new List<int>();
            const float far = 70f, w0 = 1.1f, w1 = 4.2f;
            for (int i = 0; i < 7; i++)
            {
                float a = i * Mathf.PI / 7f;
                var side = new Vector3(Mathf.Cos(a), Mathf.Sin(a), 0f);
                for (int j = 0; j <= 8; j++)
                {
                    float u = j / 8f, w = Mathf.Lerp(w0, w1, u);
                    v.Add(side * -w + Vector3.forward * (far * u)); uv.Add(new Vector2(0f, u));
                    v.Add(side * w + Vector3.forward * (far * u)); uv.Add(new Vector2(1f, u));
                    if (j == 8) continue;
                    int b = v.Count - 2;
                    tri.AddRange(new[] { b, b + 2, b + 1, b + 1, b + 2, b + 3 });
                }
            }
            var mesh = new Mesh { name = "Stone sun shaft" };
            mesh.SetVertices(v); mesh.SetUVs(0, uv); mesh.SetTriangles(tri, 0);
            mesh.RecalculateBounds();
            shaft.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = shaft.AddComponent<MeshRenderer>();
            r.sharedMaterial = shaftMat;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            r.receiveShadows = false;
            var lamp = new GameObject("Altar glow");
            lamp.transform.SetParent(shaft.transform, false);
            lamp.transform.position = altar + Vector3.up * 1.7f;
            glowLight = lamp.AddComponent<Light>();
            glowLight.type = LightType.Point;
            glowLight.range = 13f;
            glowLight.shadows = LightShadows.None;
        }

        // ------------------------------------------------------------------ the horses

        static readonly string[] Breeds_ = { "Andalusian", "Arabian", "Mustang", "Friesian", "Thoroughbred", "Quarter Horse" };

        void AddHorse(int i)
        {
            var h = new MistHorse { at = i * Mathf.PI * 2f / Horses + (i % 2) * 0.25f, radius = Ring + (i % 3 - 1) * 0.9f, pace = Pace * (0.96f + 0.04f * (i % 3)) };
            horses.Add(h);                                            // also when none can be made, so it isn't tried every frame
            var shader = Resources.Load<Shader>("Magic/MistHorse");
            if (shader == null || !shader.isSupported) return;
            RanchHorse src = null;
            for (int b = 0; b < Breeds_.Length && src == null; b++) src = Backlog.HorseDealer.Template(Breeds_[(i + b) % Breeds_.Length]);
            if (src == null) return;
            var slot = new GameObject("MistSlot").transform;
            slot.SetPositionAndRotation(altar, Quaternion.identity);
            h.go = Economy.RosaPen.MakeDisplay(src, Mathf.Max(0, src.coatIndex), slot, "Mist Horse " + (i + 1));
            Kill(slot.gameObject);
            if (h.go == null) return;
            h.go.transform.SetParent(transform, true);
            h.mat = new Material(shader) { name = "Mist horse" };
            h.mat.SetFloat(SeedId, i * 17.3f);
            foreach (var r in h.go.GetComponentsInChildren<Renderer>(true))
            {
                var mats = new Material[r.sharedMaterials.Length];
                for (int m = 0; m < mats.Length; m++) mats[m] = h.mat;
                r.sharedMaterials = mats;
                r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                r.receiveShadows = false;
            }
            h.anim = h.go.GetComponentInChildren<Animator>();
            if (h.anim != null) { h.anim.applyRootMotion = false; h.anim.SetFloat(SpeedId, h.pace); }
            Place(h, 0f);
        }

        /// <summary>Round the ring, sunwise, each at its own distance from the stones.</summary>
        void Trot(float dt, float k)
        {
            foreach (var h in horses)
            {
                if (h.go == null) continue;
                h.at -= h.pace / h.radius * dt;
                if (h.anim != null) h.anim.SetFloat(SpeedId, h.pace);
                Place(h, k);
            }
        }

        void Place(MistHorse h, float k)
        {
            var p = new Vector3(altar.x + Mathf.Cos(h.at) * h.radius, altar.y, altar.z + Mathf.Sin(h.at) * h.radius);
            p.y = GroundAt(p);
            var ahead = new Vector3(Mathf.Sin(h.at), 0f, -Mathf.Cos(h.at));
            h.go.transform.SetPositionAndRotation(p, Quaternion.LookRotation(ahead, Vector3.up));
            h.mat.SetFloat(GroundId, p.y);
            h.mat.SetFloat(Fade, k);
        }

        float GroundAt(Vector3 at)
        {
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 o = t.transform.position, sz = t.terrainData.size;
                if (at.x < o.x || at.z < o.z || at.x > o.x + sz.x || at.z > o.z + sz.z) continue;
                return t.SampleHeight(at) + o.y;
            }
            return altar.y;
        }

        // ------------------------------------------------------------------ the altar stone's gift

        void Touch()
        {
            var clock = RanchClock.Instance;
            if (clock == null) return;
            int season = (int)Rider.Seasons.Of(clock.day);
            RanchStore.SetInt("stones_gift_day", clock.day);
            bool first = true;
            foreach (var g in Gifts) if (RanchWallet.Count(g) > 0) first = false;
            RanchWallet.Add(Gifts[season], 1);
            GameSound.SoundOut.Play("Opening/Magic/shimmer", altar + Vector3.up, GameSound.Bus.Ambient, 1f);
            Say(GiftText[season] + (first ? " Nina was right: it's like stepping into another world." : ""), 9f);
        }

        void OnGUI()
        {
            buttonShown = false;
            if (RanchHud.Covered || WorldPanels.AnyOpen) return;
            bool line = Time.time < noteUntil && note.Length > 0;
            if (!line && !atAltar) return;
            if (buttonStyle == null)
            {
                buttonStyle = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = false };
                textStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            buttonStyle.fontSize = Mathf.Max(14, RanchHud.FontBase / 28);
            textStyle.fontSize = Mathf.Max(14, RanchHud.FontBase / 30);
            if (atAltar)
            {
                const string text = "Touch the altar stone";
                button = WorldPanels.EveningButton(0, text, buttonStyle);
                buttonShown = true;
                GUI.color = new Color(1f, 1f, 1f, 0.92f);
                if (RanchHud.Button(button, text, buttonStyle)) Touch();
            }
            if (line)
            {
                GUI.depth = -40;
                float pad = textStyle.fontSize * 0.5f, w = GameScreen.width * 0.7f;
                float h = textStyle.CalcHeight(new GUIContent(note), w - 2f * pad) + pad;
                var r = new Rect((GameScreen.width - w) / 2f, GameScreen.height * 0.26f, w, h);
                GUI.color = new Color(0f, 0f, 0f, 0.6f);
                RanchHud.Shape(r, Texture2D.whiteTexture);
                GUI.color = Color.white;
                RanchHud.Label(new Rect(r.x + pad, r.y, r.width - 2f * pad, r.height), note, textStyle);
            }
            GUI.color = Color.white;
        }

#if UNITY_EDITOR
        /// <summary>For the build's stills: everything as it stands at that hour, with the horses in mid stride.</summary>
        public void ForStill(int day, float hour, Vector3 sunDown)
        {
            float k = Strength(day, hour);
            Show((int)Rider.Seasons.Of(day), k, sunDown);
            while (horses.Count < Horses) AddHorse(horses.Count);
            foreach (var h in horses)
            {
                if (h.go == null) continue;
                Place(h, k);
                if (h.anim == null) continue;
                h.anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                h.anim.Rebind();
                h.anim.SetFloat(SpeedId, h.pace);
                h.anim.Update(0f);
                h.anim.Update(0.6f + 0.17f * horses.IndexOf(h));
                h.anim.Update(0.1f);
                h.go.transform.hasChanged = true;
            }
            Debug.Log($"[World] stone magic still: day {day}, hour {hour:F2}, strength {k:F2}, {horses.FindAll(x => x.go != null).Count} horses");
        }

        /// <summary>Puts everything away after the stills.</summary>
        public void StillDone() => End();
#endif
    }
}
