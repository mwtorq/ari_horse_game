using UnityEngine;
using UnityEngine.Rendering;

namespace Ranch
{
    /// <summary>
    /// The game day (design point 9): 48 real minutes make 24 game hours (B1755; 24 before). Moves the sun from east to west, then
    /// a dim moon at night, and darkens the sky, ambient light, fog and reflections with it. The time and the
    /// day number are kept per profile through RanchStore. Indoors (RanchHouse sets Indoor) the ambient light is
    /// lowered and warmed, so the rooms are lit mostly by the windows and lamps.
    /// Sits on the Sun (the scene's directional light).
    /// </summary>
    [RequireComponent(typeof(Light))]
    public class RanchClock : MonoBehaviour
    {
        public static RanchClock Instance { get; private set; }
        /// <summary>0 outdoors, 1 inside the house (eased by RanchHouse).</summary>
        public static float Indoor;
        /// <summary>0 outdoors, 1 inside a city hall or shop (eased by World.HallLight, B1539).</summary>
        public static float Hall;
        /// <summary>0 to 1: how much the ranch house's lamps fill the view after dark (eased by RanchHouse, B1663).</summary>
        public static float Lamplit;
        /// <summary>Light from the night sky itself on the land, black for none: the northern lights over Aurora Lookout
        /// (set by World.WorldAurora, B1689).</summary>
        public static Color SkyGlow = Color.black;
        /// <summary>0 in open country, 1 on a street full of lamps after dark (set by World.WorldLamps, B2116): the light of lamps,
        /// shop windows and lit rooms thrown back by pavement and walls.</summary>
        public static float StreetGlow;
        /// <summary>0 in open country, 1 among the city's buildings (eased by CityLife.CityLife, B2132): by day the light that
        /// sunlit walls, glass and pavement throw into a street's shade, and an eye that has got used to it.</summary>
        public static float StreetDay;
        /// <summary>0 in open country, 1 in the red canyon country (eased by World.HallLight, B1984): by day the light its sunlit
        /// sand and walls throw into the shade.</summary>
        public static float RedDay;
        /// <summary>0 in the open, 1 deep under thick pines (eased by World.HallLight, B1984): by day an eye gets used to the dark there.</summary>
        public static float WoodDay;
        /// <summary>0 under a clear sky to 1 under a gray one: rain and snow bring their own clouds (set by Rider.SeasonFall, B2336).</summary>
        public static float Overcast;
        static readonly int OvercastId = Shader.PropertyToID("_Overcast");

        /// <summary>A gray sky's light: a weaker sun with soft, pale shadows, and more light from all over the sky, grayer than a
        /// blue one's. It snowed and rained out of a blue sky in hard sunshine before. Both skies draw the clouds from
        /// _Overcast (Ranch/PhotoSky, Style/Sky). Public for the CI stills, which run no clock.</summary>
        public static void CloudOver(Light light, float gray, float day)
        {
            gray = Mathf.Clamp01(gray);
            Shader.SetGlobalFloat(OvercastId, gray);
            if (gray <= 0f) return;
            if (light != null)
            {
                light.intensity *= Mathf.Lerp(1f, 0.38f, gray);
                // never bluer than red: blue light means the moon to the bright look
                light.color = Color.Lerp(light.color, new Color(1f, 0.985f, 0.97f) * light.color.maxColorComponent, gray * 0.6f * day);
                light.shadowStrength *= Mathf.Lerp(1f, 0.6f, gray);
            }
            float k = gray * day * (1f - Mathf.Clamp01(Mathf.Max(Indoor, Hall)));
            Color Grayer(Color c, float more)
            {
                float mean = (c.r + c.g + c.b) / 3f;
                return Color.Lerp(c, Color.Lerp(c, new Color(mean * 0.97f, mean, mean * 1.04f, c.a), 0.65f) * more, k);
            }
            RenderSettings.ambientSkyColor = Grayer(RenderSettings.ambientSkyColor, 1.16f);
            RenderSettings.ambientEquatorColor = Grayer(RenderSettings.ambientEquatorColor, 1.14f);
            RenderSettings.ambientGroundColor = Grayer(RenderSettings.ambientGroundColor, 1.08f);
            RenderSettings.fogColor = Color.Lerp(RenderSettings.fogColor, new Color(0.69f, 0.72f, 0.76f), gray * 0.75f * day);
        }

        /// <summary>A clear day's fill light in open country: from overhead, from the sides and off the ground (screen values).
        /// Set again in true color (B2314): sunlit grass had only 2.4 times the light of grass in shade, as on a hazy day, and
        /// everything looked flat. Now about 3.7 times, with a stronger sun (layout.json) and deeper shadows (DayShadow).</summary>
        public static readonly Color DaySky = new Color(0.483f, 0.557f, 0.687f), DaySide = new Color(0.409f, 0.437f, 0.409f), DayGround = new Color(0.24f, 0.24f, 0.18f);
        /// <summary>How much of the sun a shadow takes away by day, in open country and on a city street.</summary>
        public const float DayShadow = 0.95f, StreetShadow = 0.85f;
        /// <summary>How much more fill light a city street has by day (about a third to a half more light; these are screen values).
        /// It was twice as much, set from pictures drawn in the wrong color space: in true color a sunlit street came out only 1.7
        /// times as bright as its shade, and the city looked overcast under a blue sky (B2302). From the sides and the ground it
        /// is nearly gray, as walls and paving throw it: open country's is green with grass and made every wall in the shade olive (B2397).
        /// From above it is less blue than the open sky, since sunlit walls fill much of it: roads in the shade looked navy (B2550).</summary>
        public static readonly Color StreetDaySky = new Color(1.30f, 1.24f, 1.149f), StreetDaySide = new Color(1.327f, 1.267f, 1.281f), StreetDayGround = new Color(1.23f, 1.21f, 1.36f);
        /// <summary>How much stronger the sun is there (B2302): an eye, or a camera, set for a street that is mostly in shade sees
        /// its sunny side bright. With the fill above, sunlit pavement has about 2.5 times the light of pavement in shade, and the
        /// shade is as light as it was.</summary>
        public const float StreetDaySun = 1.58f;          // times open country's, which is 1.2 itself (B2314)
        /// <summary>How much more fill light the red canyon country has by day (B1984, screen values). Its shade took the light of green
        /// country, blue from above and olive from the sides, which red rock hardly throws back: it came out near black, a tenth as
        /// bright as the sun beside it (build 3770, world-new-canyon-shade). Real canyon shade glows, lit by the sunny sand and the
        /// wall across the way.</summary>
        public static readonly Color RedDaySky = new Color(1.16f, 1.04f, 0.95f), RedDaySide = new Color(1.46f, 1.19f, 1.04f), RedDayGround = new Color(2.0f, 1.42f, 1.30f);

        /// <summary>How much lighter the shade under thick pines is drawn by day (B1984, screen values). Build 3770 drew the Dark
        /// Forest a twentieth as light as a sunny meadow, near black on a phone outdoors. It stays the darkest wood in the game,
        /// but the bark and the needles on the ground can be made out, as they can once your eyes have got used to it.</summary>
        public static readonly Color WoodDaySky = new Color(1.22f, 1.22f, 1.10f), WoodDaySide = new Color(1.26f, 1.25f, 1.16f), WoodDayGround = new Color(1.35f, 1.28f, 1.2f);

        /// <summary>So much more fill light from above, the sides and the ground, all of it at k = 1. The stills use it too.</summary>
        public static void MoreFill(Color sky, Color side, Color ground, float k)
        {
            if (k <= 0f) return;
            RenderSettings.ambientSkyColor *= Color.Lerp(Color.white, sky, k);
            RenderSettings.ambientEquatorColor *= Color.Lerp(Color.white, side, k);
            RenderSettings.ambientGroundColor *= Color.Lerp(Color.white, ground, k);
        }

        /// <summary>How far into the red canyon country a spot lies: 0 outside, 1 well inside. The land's red rock paint reaches from
        /// x 150 to 1500 and z -4350 to -2650.</summary>
        public static float RedLand(Vector3 at)
        {
            if (at.y < -50f) return 0f;                                  // the sea's and the opening's own stages
            float x = Mathf.Max(Mathf.Abs(at.x - 825f) - 560f, 0f), z = Mathf.Max(Mathf.Abs(at.z + 3500f) - 740f, 0f);
            return Mathf.SmoothStep(1f, 0f, Mathf.Sqrt(x * x + z * z) / 220f);
        }

        /// <summary>The same after dark, where the street lamps are (B2116). What comes down on a street is lamplight and a lit-up
        /// sky, twice what it was (B2406): halfway along a block the roadway was darker than the night sky above it.</summary>
        static readonly int CityGlowId = Shader.PropertyToID("_CityGlow");
        static readonly Color StreetSky = new Color(0.325f, 0.300f, 0.300f), StreetSide = new Color(0.285f, 0.25f, 0.215f), StreetGround = new Color(0.235f, 0.20f, 0.165f);
        static readonly Color HomeSky = new Color(0.33f, 0.275f, 0.21f), HomeSide = new Color(0.30f, 0.245f, 0.185f), HomeGround = new Color(0.21f, 0.17f, 0.13f);
        /// <summary>Daylight in a room of the house (B2151): it comes in at the windows, lands on the floor and is thrown back up at
        /// pale walls and a white ceiling. Without it the ceiling took the dim green of the grass outside and was the darkest
        /// thing in every room. Build 3765: a white ceiling still drew (113,105,87), brown-gray, so there is twice the light now
        /// (these are screen values) and less yellow in it, as daylight has. A quarter more since the baked shade came (B2324), which
        /// takes about that much away again everywhere but by the windows.</summary>
        static readonly Color RoomSky = new Color(0.82f, 0.81f, 0.77f), RoomSide = new Color(0.92f, 0.91f, 0.87f), RoomGround = new Color(0.95f, 0.93f, 0.88f);
        /// <summary>The neighbor's house the camera is in, if any (set by FarmHouse): lit like your own.</summary>
        public static FarmHouse Visiting;
        float visit;
        /// <summary>The fill light inside a hall, day and night: lamplight bounced off pale floors and walls.</summary>
        // A little warm, not orange, with less on the floor and more on the ceiling (B2182): pale floors glared, cream walls turned
        // mustard yellow and white ceilings read as brown, where in a lit room the floor throws its light up at the ceiling.
        // B2306: whiter, and most of it on the ceiling, now that the lamps light the floor (WorldTown.HallLampPower). The old
        // colors were set from pictures that drew this fill about half again too bright and everything a little more yellow.
        // B2414: the halls' pictures were drawn with the bright look's fills on top of these, which a phone in the everyday look does not
        // have, so there every hall was about half as bright as in its picture. The fills are in the numbers now, and StyleLook adds none.
        public static readonly Color HallSky = new Color(0.673f, 0.683f, 0.728f), HallSide = new Color(0.806f, 0.828f, 0.851f),
            HallGround = new Color(1.02f, 0.972f, 0.868f);     // B2403: whiter, as it lights every ceiling and beam from below and they read yellow

        /// <summary>User, Dec 26, 2026, B1755: "make days last 48 real minutes, not 24". Anything that turns real time
        /// into game time uses this or SecondsPerHour, never a number of its own.</summary>
        public const float RealMinutesPerDay = 48f;
        /// <summary>User, Dec 28, 2026, B1895: "Seasons should last 12 game days each" (28 before). Everything that asks
        /// for the season goes by this number.</summary>
        public const int DaysPerSeason = 12;
        /// <summary>Real seconds in one game hour.</summary>
        public const float SecondsPerHour = RealMinutesPerDay * 60f / 24f;
        /// <summary>The clock stands still while any menu is open (user, Dec 28, 2026, B1835: "Hitting all menus should pause
        /// the clock"; before, only the map, B1761, and the Bag, B1762). Horses get no hungrier or thirstier meanwhile either (RanchHorse).</summary>
        public static bool Held => OpenMenus.Any;
        public const float NewGameHour = 8f;
        public const float WakeHour = 6f;                 // 6 AM (user, Dec 29, 2026: "Wake up time becomes 6am instead of 6:30am")
        const float Latitude = 35f;              // noon sun 55 degrees up, a little south of overhead

        [Range(0f, 24f)] public float hour = NewGameHour;
        public int day = 1;

        Light sun;
        float baseIntensity, baseReflection, baseExposure = 1f;
        Color baseColor, baseSky, baseEquator, baseGround, baseFog;
        Material sky;
        float saveAt;

        /// <summary>Bedtime: the day ends at midnight.</summary>
        public const float Bedtime = 24f;

        /// <summary>Whether something that takes this many game hours (SecondsPerHour real seconds each) can
        /// finish before midnight. The game-wide rule: nothing starts that cannot finish before bedtime ("You
        /// can't start anything that you won't have enough time before midnight (bedtime) to finish - rule across
        /// the whole game", user, Dec 22, 2026; B533). Other scripts call this, or TooLate(), before starting.</summary>
        public static bool CanFinish(float gameHours)
        {
            if (Instance == null) return true;
            float h = Instance.hour;
            if (h < 5f) return false;                         // between midnight and 5 AM nothing starts
            return h + Mathf.Max(0f, gameHours) <= Bedtime;
        }

        /// <summary>Opening hours, shared by shows, stores and lessons ("Not only lessons follow the game clock -
        /// shows/competitions, stores, etc. Reasonable hours and can't start if midnight sleep requirement would
        /// interrupt", user, Dec 22, 2026; B542). True when it is open now and something taking gameHours ends by
        /// closing time and before midnight.</summary>
        public static bool OpenFor(float openHour, float closeHour, float gameHours = 0f)
        {
            if (Instance == null) return true;
            float h = Instance.hour;
            return h >= openHour && h + Mathf.Max(0f, gameHours) <= Mathf.Min(closeHour, Bedtime);
        }

        /// <summary>The line to show when OpenFor says no ("Closed. Open 8 AM to 8 PM."); null when open.</summary>
        public static string ClosedLine(float openHour, float closeHour, float gameHours = 0f)
        {
            if (OpenFor(openHour, closeHour, gameHours)) return null;
            return "Closed now. Open " + HourText(openHour) + " to " + HourText(closeHour) + ".";
        }

        /// <summary>"8 AM", "7:30 PM".</summary>
        public static string HourText(float hour)
        {
            hour = Mathf.Repeat(hour, 24f);
            int h = Mathf.FloorToInt(hour), m = Mathf.RoundToInt((hour - h) * 60f);
            if (m == 60) { h = (h + 1) % 24; m = 0; }
            int h12 = h % 12 == 0 ? 12 : h % 12;
            return h12 + (m > 0 ? ":" + m.ToString("00") : "") + (h < 12 ? " AM" : " PM");
        }

        /// <summary>The line to show when CanFinish says no; null when there is time.</summary>
        public static string TooLate(float gameHours) =>
            CanFinish(gameHours) ? null : "Not enough time left before midnight to finish that. Try again tomorrow.";

        /// <summary>True from 6 PM to 5 AM, when the bed lets you sleep.</summary>
        public bool Night => hour >= 18f || hour < 5f;
        public float Daylight { get; private set; } = 1f;

        void Awake()
        {
            Instance = this;
            sun = GetComponent<Light>();
            day = Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));
            hour = Mathf.Repeat(RanchStore.GetFloat("ranch_clock_hour", NewGameHour), 24f);
        }

        void Start()
        {
            baseIntensity = sun.intensity;
            baseColor = sun.color;
            baseSky = RenderSettings.ambientSkyColor;
            baseEquator = RenderSettings.ambientEquatorColor;
            baseGround = RenderSettings.ambientGroundColor;
            baseFog = RenderSettings.fogColor;
            baseReflection = RenderSettings.reflectionIntensity;
            if (RenderSettings.skybox != null)
            {
                sky = new Material(RenderSettings.skybox);       // a copy, so the saved asset never changes
                if (sky.HasProperty("_Exposure")) baseExposure = sky.GetFloat("_Exposure");
                RenderSettings.skybox = sky;
            }
            Apply();
        }

        void Update()
        {
            if (!Held) hour += Time.deltaTime / SecondsPerHour;
            if (hour >= 24f) { hour -= 24f; day++; }
            visit = Mathf.MoveTowards(visit, Visiting != null ? 1f : 0f, Time.deltaTime * 1.5f);
            Apply();
            if (Time.unscaledTime > saveAt)
            {
                saveAt = Time.unscaledTime + 5f;
                Save();
            }
        }

        void Save()
        {
            RanchStore.SetFloat("ranch_clock_hour", hour);
            RanchStore.SetInt("ranch_clock_day", day);
        }

        /// <summary>Sleep through to the morning. Returns the game hours slept.</summary>
        public float SleepUntilMorning()
        {
            // Bedtime puts every horse of yours away for the night (user, Dec 25, 2026, B1217: "when you go to bed,
            // all horses should go to their stalls"), pasture horses included; the one with you away from home stays.
            try { var p = FindFirstObjectByType<RanchPlayer>(); if (p != null) p.StableForNight(); }
            catch (System.Exception e) { Debug.LogWarning("[Ranch] horses not stabled for the night: " + e.Message); }
            float slept = hour >= WakeHour ? 24f - hour + WakeHour : WakeHour - hour;
            if (hour >= WakeHour) day++;
            hour = WakeHour;
            Apply();
            Save();
            RanchStore.Flush();
            return slept;
        }

        /// <summary>Names the day for the label; Rider.Seasons sets it ("Spring, day 3", B78).</summary>
        public static System.Func<int, string> DayName;

        /// <summary>"Day 3  7:40 AM", or "Spring, day 3  7:40 AM" with the seasons.</summary>
        public string Label
        {
            get
            {
                int minutes = Mathf.FloorToInt(hour * 60f) % 1440;
                int h = minutes / 60, m = minutes % 60;
                int h12 = h % 12 == 0 ? 12 : h % 12;
                return $"{(DayName != null ? DayName(day) : "Day " + day)}  {h12}:{m:00} {(h < 12 ? "AM" : "PM")}";
            }
        }

        /// <summary>The hour the sun comes up on a day: early in summer, late in winter.</summary>
        public static float Sunrise(int day)
        {
            int season = ((Mathf.Max(1, day) - 1) / DaysPerSeason) % 4;
            return season == 1 ? 5.5f : season == 3 ? 7f : 6.25f;
        }

        void Apply()
        {
            // Day length goes by the season (user, Dec 22, 2026; B474). Summer: bright through the afternoon,
            // sunset until 9 PM, then dusk, and fully dark at 11 PM. Winter has the shortest days, but 6 PM is
            // never dark. The sun turns from due east at sunrise through the south to due west at sunset.
            int season = ((Mathf.Max(1, day) - 1) / DaysPerSeason) % 4;         // spring, summer, fall, winter
            float rise = Sunrise(day);
            float set = season == 1 ? 21f : season == 3 ? 19f : 20f;
            float a = hour >= rise && hour <= set
                ? (hour - rise) / (set - rise) * Mathf.PI
                : Mathf.PI + Mathf.Repeat(hour - set, 24f) / (24f - (set - rise)) * Mathf.PI;
            Vector3 east = Vector3.right, upSouth = Quaternion.AngleAxis(-Latitude, Vector3.right) * Vector3.up;
            Vector3 toSun = (Mathf.Cos(a) * east + Mathf.Sin(a) * upSouth).normalized;
            float elevation = Mathf.Asin(Mathf.Clamp(toSun.y, -1f, 1f)) * Mathf.Rad2Deg;
            // Full daylight from half an hour after sunrise to half an hour before sunset; the light then goes
            // over two hours of dusk (one and a half of dawn).
            float day01 = hour < 12f
                ? Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(rise - 1.5f, rise + 0.5f, hour))
                : 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(set - 0.5f, set + 2f, hour));
            float lowSun = 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(2f, 24f, elevation));
            Daylight = day01;

            if (elevation > -1.5f)
            {
                transform.rotation = Quaternion.LookRotation(-toSun, Vector3.up);
                sun.intensity = baseIntensity * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(-1.5f, 8f, elevation));
                sun.color = Color.Lerp(baseColor, new Color(1f, 0.6f, 0.36f), lowSun * 0.85f);
                sun.shadowStrength = DayShadow;
            }
            else
            {
                // The moon: opposite the sun, much dimmer and blue.
                Vector3 toMoon = (-toSun + Vector3.up * 0.35f).normalized;
                transform.rotation = Quaternion.LookRotation(-toMoon, Vector3.up);
                sun.intensity = 0.19f * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(-1.5f, -10f, elevation));
                sun.color = new Color(0.62f, 0.72f, 1f);
                sun.shadowStrength = 0.55f;
            }

            // Set again in true color (build 3769): in the old pictures this read as night, on a phone as near black.
            Color night = new Color(0.085f, 0.108f, 0.165f);
            Color warm = new Color(1f, 0.78f, 0.6f);
            float inside = Mathf.Clamp01(Mathf.Max(Indoor, visit));
            float amb = Mathf.Lerp(1f, 0.78f, inside);
            RenderSettings.ambientSkyColor = Tint(Color.Lerp(night * 1.6f, Color.Lerp(baseSky, baseSky * warm, lowSun * 0.5f), day01), inside, amb);
            RenderSettings.ambientEquatorColor = Tint(Color.Lerp(night, Color.Lerp(baseEquator, baseEquator * warm, lowSun * 0.6f), day01), inside, amb);
            RenderSettings.ambientGroundColor = Tint(Color.Lerp(night * 0.5f, baseGround, day01), inside, amb);
            if (SkyGlow.maxColorComponent > 0f)
            {
                float open = (1f - inside) * (1f - day01);
                RenderSettings.ambientSkyColor += SkyGlow * open;
                RenderSettings.ambientEquatorColor += SkyGlow * (0.6f * open);
            }
            if (StreetDay > 0f && !Style.StyleLook.On)                       // the bright look has a bright, cool shade of its own
            {
                // Snow already throws a winter day's light back up (Seasons), so less of it then.
                float fill = Mathf.Clamp01(StreetDay) * (1f - inside) * day01 * (season == 3 ? 0.25f : 1f);
                RenderSettings.ambientSkyColor *= Color.Lerp(Color.white, StreetDaySky, fill);
                RenderSettings.ambientEquatorColor *= Color.Lerp(Color.white, StreetDaySide, fill);
                RenderSettings.ambientGroundColor *= Color.Lerp(Color.white, StreetDayGround, fill);
                if (elevation > -1.5f)
                {
                    sun.intensity *= Mathf.Lerp(1f, StreetDaySun, fill);
                    sun.shadowStrength = Mathf.Lerp(DayShadow, StreetShadow, fill);
                }
            }
            if (!Style.StyleLook.On)
            {
                // The low sun leaves the red sand itself in shade, and snow is not red.
                float clear = (1f - inside) * day01 * (1f - 0.7f * Overcast);
                MoreFill(RedDaySky, RedDaySide, RedDayGround, RedDay * clear * (1f - 0.5f * lowSun) * (season == 3 ? 0.6f : 1f));
                MoreFill(WoodDaySky, WoodDaySide, WoodDayGround, WoodDay * clear);
            }
            float street = Mathf.Clamp01(StreetGlow) * (1f - inside) * (1f - day01);
            Shader.SetGlobalFloat(CityGlowId, street);                       // both skies: a warm haze and few stars over the city (B2432)
            if (street > 0f)
            {
                RenderSettings.ambientSkyColor = Color.Lerp(RenderSettings.ambientSkyColor, StreetSky, street);
                RenderSettings.ambientEquatorColor = Color.Lerp(RenderSettings.ambientEquatorColor, StreetSide, street);
                RenderSettings.ambientGroundColor = Color.Lerp(RenderSettings.ambientGroundColor, StreetGround, street);
            }
            if (inside > 0f) RoomLight(inside * day01, Color.Lerp(Color.white, warm, lowSun * 0.5f));
            float lamplit = Mathf.Max(Lamplit, visit);
            if (lamplit > 0f)
            {
                // Lamplight bounced off the walls: without it the house was near black after dark but for a pool under each
                // lamp, and whoever stood in the doorway was a green-black shape.
                float home = Mathf.Clamp01(lamplit) * (1f - day01);
                RenderSettings.ambientSkyColor = Color.Lerp(RenderSettings.ambientSkyColor, HomeSky, home);
                RenderSettings.ambientEquatorColor = Color.Lerp(RenderSettings.ambientEquatorColor, HomeSide, home);
                RenderSettings.ambientGroundColor = Color.Lerp(RenderSettings.ambientGroundColor, HomeGround, home);
            }
            if (Hall > 0f)
            {
                float hall = Mathf.Clamp01(Hall);
                RenderSettings.ambientSkyColor = Color.Lerp(RenderSettings.ambientSkyColor, HallSky, hall);
                RenderSettings.ambientEquatorColor = Color.Lerp(RenderSettings.ambientEquatorColor, HallSide, hall);
                RenderSettings.ambientGroundColor = Color.Lerp(RenderSettings.ambientGroundColor, HallGround, hall);
            }
            RenderSettings.fogColor = Color.Lerp(new Color(0.108f, 0.128f, 0.175f) + new Color(0.065f, 0.045f, 0.015f) * street, Color.Lerp(baseFog, new Color(0.95f, 0.72f, 0.56f), lowSun * 0.5f), day01);
            float lit = Mathf.Clamp01(Hall);                               // B2410: a hall's lamps shine on its floors and brass at night too
            RenderSettings.reflectionIntensity = baseReflection * Mathf.Lerp(Mathf.Lerp(0.12f, 1f, day01), 1f, lit) * Mathf.Lerp(1f, 0.5f, inside)
                * Mathf.Lerp(0.4f, 1f, Mathf.Abs(2f * lit - 1f));          // dimmer halfway through the door, where HallLight.Mirror changes the picture
            if (sky != null && sky.HasProperty("_Exposure")) sky.SetFloat("_Exposure", baseExposure * Mathf.Lerp(0.035f, 1f, day01));
            if (sky != null && sky.HasProperty("_Night")) sky.SetFloat("_Night", 1f - day01);
            if (sky != null && sky.HasProperty("_Tint"))
                sky.SetColor("_Tint", Color.Lerp(new Color(0.5f, 0.5f, 0.5f), Color.Lerp(new Color(0.5f, 0.5f, 0.5f), new Color(0.62f, 0.45f, 0.36f), lowSun * 0.7f), day01));
        }

        GUIStyle labelStyle;

        // The time of day, small, left of the three-dot button in the top right corner.
        void OnGUI()
        {
            if (labelStyle == null) labelStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleRight, fontStyle = FontStyle.Bold };
            float h = Mathf.Max(30f, Ranch.RanchHud.ButtonBase * 0.075f);
            labelStyle.fontSize = Mathf.Max(12, Ranch.RanchHud.FontBase / 40);
            var r = RanchHud.ClockRect;          // one fixed place: top center, under the coins (B451)
            if (HorseChapter.UiLook.HudSpace.UnderPanel(r)) return;     // an open panel over it hides it (B1431)
            labelStyle.alignment = TextAnchor.MiddleCenter;
            string text = Label;
            GUI.color = new Color(0f, 0f, 0f, 0.6f);
            Ranch.RanchHud.Label(new Rect(r.x + 1.5f, r.y + 1.5f, r.width, r.height), text, labelStyle);
            GUI.color = Color.white;
            Ranch.RanchHud.Label(r, text, labelStyle);
        }

        /// <summary>Turns the fill light into that of a room by day, by this much. Public for the CI stills, which run no clock.</summary>
        public static void RoomLight(float amount, Color tint)
        {
            RenderSettings.ambientSkyColor = Color.Lerp(RenderSettings.ambientSkyColor, RoomSky * tint, amount);
            RenderSettings.ambientEquatorColor = Color.Lerp(RenderSettings.ambientEquatorColor, RoomSide * tint, amount);
            RenderSettings.ambientGroundColor = Color.Lerp(RenderSettings.ambientGroundColor, RoomGround * tint, amount);
        }

        static Color Tint(Color c, float inside, float amount) =>
            Color.Lerp(c, c * new Color(1f, 0.9f, 0.78f), inside * 0.5f) * amount;
    }
}
