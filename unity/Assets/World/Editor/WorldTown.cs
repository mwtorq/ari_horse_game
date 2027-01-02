using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// World map pass 2: the walled town (stone wall, gates, fountain plaza, clock tower, shops and homes), the four
    /// neighbor farms, the show grounds, the racetrack and the signposts. Placements come from
    /// Assets/World/Data/props.json (Tools/world/make_world.py); models from Assets/World/Art/Models/Town
    /// (Tools/world/build_town_art.py). Also paints dirt lanes across the ranch tile to the three world road heads.
    /// </summary>
    public static partial class WorldTown
    {
        const string Root = "Assets/World";
        const string Gen = Root + "/Generated";
        const string Art = Root + "/Art";
        const string Data = Root + "/Data";
        const string Tex = Art + "/Textures/Town/";
        const string RanchTex = "Assets/Ranch/Art/Textures/";
        const string DiveTex = "Assets/Economy/Art/Textures/";
        const string RanchPrefabs = "Assets/Ranch/Generated/Prefabs/";
        const int SignCols = 4, SignRows = 50;   // build_town_art.sign_atlas: names past 160 had no cell (Dec 25, 2026)

        [Serializable] class Prop { public string m; public float x, y, z, r; public float[] s; public int col; public int c; }
        [Serializable] class Shop { public string name; public float x, y, z, face; }
        [Serializable] class Lane { public float[] flat; }
        [Serializable] class Zone { public float x, z, r; }
        [Serializable] class PropFile { public Prop[] props; public string[] signs; public Shop[] shops; public Lane[] lanes; public Zone[] zones; public Lane[] roads; public Shop[] people; public Portal[] portals; public Sea sea; public Shop[] markers; public WorldMap.Place[] mapPlaces; public float half; public WorldInn.Inn[] inns; public Lane[] rivers; public Zone[] gloom; public Door[] landmarks; }
        [Serializable] class Door { public string name; public float x, z, doorX, doorZ; }   // a city landmark's way in (B1250)
        [Serializable] class Portal { public float x, y, z, sx, sy, sz, tx, ty, tz, yaw; }
        [Serializable] class Sea { public float x, z, r, y; }

        struct Spec
        {
            public string tex, nor;
            public Color tint;
            public float smooth, metal, emit;
            public Spec(string tex, string nor, Color tint, float smooth = 0.06f, float metal = 0f, float emit = 0f)
            {
                this.tex = tex; this.nor = nor; this.tint = tint; this.smooth = smooth; this.metal = metal; this.emit = emit;
            }
        }

        static Color C(float r, float g, float b) => new Color(r, g, b);

        // Material names are the contract with Tools/world/build_town_art.py.
        static readonly Dictionary<string, Spec> Specs = new Dictionary<string, Spec>
        {
            // Shop goods (B511, Tools/world/shop_goods.py): one atlas for everything on the shelves; metal and
            // smoothness come from goods_atlas_mask.png (set up in Mat()).
            { "garden_plants", new Spec(RanchTex + "garden_plants_atlas.png", null, Color.white, 0.18f) },     // the plants in Frank's shop (B1508), the garden's own sheet
            { "seed_packets", new Spec(Tex + "seed_packets_diff.jpg", null, Color.white, 0.3f) },
            { "pg_goods", new Spec(Tex + "goods_atlas_diff.jpg", Tex + "goods_atlas_nor.jpg", Color.white, 1f) },
            { "t_plaster", new Spec(Tex + "town_plaster_diff.jpg", Tex + "town_plaster_nor.jpg", C(1f, 0.98f, 0.94f)) },
            { "t_plaster_ochre", new Spec(Tex + "town_plaster_diff.jpg", Tex + "town_plaster_nor.jpg", C(1.15f, 1.07f, 0.92f)) },   // B2464: the picture is tan already, and the old tint drew City Hall and the Grand Theater in mustard
            { "t_plaster_rose", new Spec(Tex + "town_plaster_diff.jpg", Tex + "town_plaster_nor.jpg", C(0.95f, 0.77f, 0.74f)) },
            // earthen desert homes (B1658): hand-troweled mud plaster with its swaths, hairline cracks, pits and straw
            // (B2057, Tools/world/make_adobe_plaster.py), in place of the smooth plaster that read as flat boxes
            { "t_earth", new Spec(Tex + "town_adobe_diff.jpg", Tex + "town_adobe_nor.jpg", C(0.80f, 0.65f, 0.50f)) },
            { "t_adobe_rose", new Spec(Tex + "town_adobe_diff.jpg", Tex + "town_adobe_nor.jpg", C(0.77f, 0.57f, 0.46f)) },
            // country-town look (B198): painted lap siding in five colors, brick, white trim, shingle roofs
            { "t_siding", new Spec(Tex + "town_siding_diff.jpg", Tex + "town_siding_nor.jpg", C(0.95f, 0.94f, 0.90f), 0.1f) },
            { "t_siding_cream", new Spec(Tex + "town_siding_diff.jpg", Tex + "town_siding_nor.jpg", C(0.93f, 0.86f, 0.66f), 0.1f) },
            { "t_siding_sage", new Spec(Tex + "town_siding_diff.jpg", Tex + "town_siding_nor.jpg", C(0.62f, 0.70f, 0.58f), 0.1f) },
            { "t_siding_blue", new Spec(Tex + "town_siding_diff.jpg", Tex + "town_siding_nor.jpg", C(0.58f, 0.68f, 0.78f), 0.1f) },
            { "t_siding_yellow", new Spec(Tex + "town_siding_diff.jpg", Tex + "town_siding_nor.jpg", C(0.92f, 0.82f, 0.52f), 0.1f) },
            { "t_siding_gray", new Spec(Tex + "town_siding_diff.jpg", Tex + "town_siding_nor.jpg", C(0.56f, 0.60f, 0.64f), 0.1f) },
            { "t_roof_red", new Spec(Tex + "town_roof_slate_diff.jpg", Tex + "town_roof_slate_nor.jpg", C(0.58f, 0.31f, 0.26f), 0.12f) },
            { "t_siding_red", new Spec(Tex + "town_siding_diff.jpg", Tex + "town_siding_nor.jpg", C(0.57f, 0.19f, 0.15f), 0.1f) },   // barn red; darker, it went near black in the shade with its boards lost (B1984, build 3765)
            { "t_brick", new Spec(Tex + "town_brick_diff.jpg", Tex + "town_brick_nor.jpg", Color.white, 0.08f) },
            // B1092: weathered copies for the city stores (Tools/world/make_worn_tex.py), same normal maps
            { "t_brick_worn", new Spec(Tex + "town_brick_worn_diff.jpg", Tex + "town_brick_nor.jpg", Color.white, 0.06f) },
            { "t_plaster_worn", new Spec(Tex + "town_plaster_worn_diff.jpg", Tex + "town_plaster_nor.jpg", C(1f, 0.98f, 0.94f)) },
            { "t_trim", new Spec(Tex + "town_plaster_diff.jpg", Tex + "town_plaster_nor.jpg", C(1.06f, 1.085f, 1.13f), 0.15f) },   // painted wood, not flat gray; B2322: a step whiter, to stand out from the paler walls; B2403: less yellow
            // Shop room finishes (B602): tinted plaster for the walls above the wainscot, and a checker tile floor.
            // B2322: the picture is tan itself (0.73, 0.70, 0.64), so a tint above 1 is what makes a pale or white painted wall.
            { "t_wall_sage", new Spec(Tex + "town_wall_diff.jpg", Tex + "town_wall_nor.png", C(0.79f, 0.90f, 0.81f)) },
            { "t_wall_butter", new Spec(Tex + "town_wall_diff.jpg", Tex + "town_wall_nor.png", C(1.13f, 1.12f, 1.06f)) },
            { "t_wall_court", new Spec(Tex + "town_wall_diff.jpg", Tex + "town_wall_nor.png", C(0.86f, 0.93f, 1f)) },   // B1488: a lighter courthouse blue
            { "t_porch_red", new Spec(Tex + "town_plaster_diff.jpg", Tex + "town_plaster_nor.jpg", C(0.56f, 0.25f, 0.19f)) },     // B1613: behind the museum's columns
            { "t_porch_slate", new Spec(Tex + "town_plaster_diff.jpg", Tex + "town_plaster_nor.jpg", C(0.36f, 0.45f, 0.54f)) },   // and the courthouse's
            { "t_wall_blue", new Spec(Tex + "town_wall_diff.jpg", Tex + "town_wall_nor.png", C(0.70f, 0.80f, 0.88f)) },
            { "t_wall_rose", new Spec(Tex + "town_wall_diff.jpg", Tex + "town_wall_nor.png", C(1.0f, 0.89f, 0.84f)) },
            { "t_wall_gray", new Spec(Tex + "town_wall_diff.jpg", Tex + "town_wall_nor.png", C(0.95f, 0.99f, 1.04f)) },
            // Shop ceilings glow faintly warm, as if lit by the lamps below: a shop is one big mesh and Unity gives a
            // mesh only its few strongest lights, so beside street lamps a ceiling could go dark (Gary's did).
            { "t_ceiling", new Spec(Tex + "town_wall_diff.jpg", Tex + "town_wall_nor.png", C(1.16f, 1.24f, 1.40f), 0.06f) },      // B2214: white plaster. B2319, B2403: cooler, as it still read yellow in build 3770; its glow never drew in a build
            { "t_hall_ceiling", new Spec(Tex + "town_wall_diff.jpg", null, C(1.12f, 1.15f, 1.20f)) },     // B2326: the picture is tan (0.73), so 0.85 still drew a brown ceiling. B2182: painted plaster; B2306: near white, it was held down for pictures drawn in the old color setting
            { "t_floor_check", new Spec(Tex + "town_floor_check_diff.jpg", null, C(0.86f, 0.83f, 0.80f), 0.35f) },
            // B511 wear: foot traffic from the door to the counter; the texture's alpha carries the dirt (tint alpha
            // under 0.99 makes the material see-through, like the window glass)
            { "t_floor_wear", new Spec(Tex + "town_floor_wear.png", null, new Color(1f, 1f, 1f, 0.98f), 0.12f) },
            // B1038 baked-shadow fake for the city halls: plain see-through dark sheets on the floor along walls and
            // under counters (build_landmarks shade/room_shade). Each sheet darkens about 10%; overlaps stack in soft steps.
            { "t_corner", new Spec(Tex + "town_corner_diff.png", null, new Color(1f, 1f, 1f, 0.98f), 0f) },   // B2150: the soft shade in a room's corners (make_surface_tex.corner)
            { "t_palmleaf", new Spec(Tex + "town_palmleaf_diff.jpg", null, Color.white, 0.25f) },   // B2150: the potted palms' leaves
            { "t_paper_gold", new Spec(Tex + "town_paper_gold_diff.jpg", null, C(0.94f, 0.95f, 1f), 0.08f) },       // B2169: wallpaper in the Crown Hotel
            { "t_paper_blue", new Spec(Tex + "town_paper_blue_diff.jpg", null, Color.white, 0.08f) },       // and in the Riverside Apartments
            { "t_acoustic", new Spec(Tex + "town_acoustic_diff.jpg", null, C(0.84f, 0.84f, 0.83f)) },       // B2169: ceiling tiles, drawn unlit like t_hall_ceiling
            { "t_damask", new Spec(Tex + "town_damask_diff.jpg", null, C(0.82f, 0.74f, 0.74f), 0.12f) },       // B2150: silk on the opera foyer's wall
            { "t_linen", new Spec(Tex + "town_paint_diff.jpg", null, C(0.93f, 0.92f, 0.88f), 0.03f) },   // B2150: tablecloths
            { "t_shade", new Spec(null, null, new Color(0.03f, 0.025f, 0.02f, 0.10f), 0f) },
            // B1038 lamp-light fake: thin sheets on walls, floors and ceilings next to the city halls' lamps (build_landmarks
            // glow()), so the light near a lamp shows whatever URP's per-object light limit. B2402: the World/LampWash shader
            // brightens what is behind by 2.5% a sheet (0.17 as a screen color); as pale paint they were milky rings on dark things.
            { "t_lampglow", new Spec(null, null, new Color(0.68f, 0.665f, 0.625f, 0.03f), 0f) },    // B2496: the same light as one sheet that fades out (World/LampGlow), 1.4 times as bright in the middle
            { "t_glowwash", new Spec(null, null, new Color(0.17f, 0.165f, 0.15f, 0.03f), 0f) },
            { "t_roof_brown", new Spec(Tex + "town_roof_slate_diff.jpg", Tex + "town_roof_slate_nor.jpg", C(0.61f, 0.47f, 0.40f), 0.12f) },
            { "t_roof_green", new Spec(Tex + "town_roof_slate_diff.jpg", Tex + "town_roof_slate_nor.jpg", C(0.62f, 0.75f, 0.64f), 0.12f) },   // B2464: read as black
            { "t_verdigris", new Spec(Tex + "town_verdigris_diff.jpg", null, Color.white, 0.14f) },   // B2464: the domes' old copper (make_zoo_banners.py)
            { "t_zoobanner", new Spec(Tex + "town_zoo_diff.jpg", null, Color.white, 0.1f) },   // B2464: the zoo wall's printed banners
            { "t_timber", new Spec(Tex + "town_timber_diff.jpg", Tex + "town_timber_nor.jpg", C(0.92f, 0.82f, 0.73f)) },   // aged brown timber; at 0.45 the lookout tower and every shed post were near black (B1984, build 3765)
            { "t_roof_clay", new Spec(Tex + "town_roof_clay_diff.jpg", Tex + "town_roof_clay_nor.jpg", Color.white, 0.1f) },
            { "t_roof_slate", new Spec(Tex + "town_roof_slate_diff.jpg", Tex + "town_roof_slate_nor.jpg", C(0.62f, 0.64f, 0.70f), 0.14f) },
            { "t_stone", new Spec(Tex + "town_stone_diff.jpg", Tex + "town_stone_nor.jpg", Color.white) },
            // Castle Ruins (B1551): the same stones with moss in the joints, and rain-stained with lichen (Tools/world/ruin_tex.py)
            { "t_stone_moss", new Spec(Tex + "town_stone_moss_diff.jpg", Tex + "town_stone_nor.jpg", Color.white, 0.04f) },
            { "t_stone_stained", new Spec(Tex + "town_stone_stained_diff.jpg", Tex + "town_stone_nor.jpg", Color.white, 0.05f) },
            { "t_ruingrass", new Spec(null, null, C(0.33f, 0.40f, 0.16f), 0.04f) },                    // grass rooted in the walls
            { "t_cobble", new Spec(Tex + "town_cobble_diff.jpg", Tex + "town_cobble_nor.jpg", Color.white, 0.1f) },
            { "t_wood", new Spec(Tex + "town_wood_diff.jpg", Tex + "town_wood_nor.jpg", Color.white) },
            { "t_bark", new Spec(RanchTex + "tree02_bark_diff.jpg", RanchTex + "tree02_bark_nor.jpg", C(0.92f, 0.86f, 0.78f), 0.04f) },   // the cross-country fences' logs (B1690)
            // B2199: joinery in the city's halls (desks, paneling, pews, shelves): one unbroken oak grain, no floor-board joints
            { "t_veneer", new Spec(Tex + "town_veneer_diff.jpg", null, C(0.76f, 0.70f, 0.66f), 0.3f) },
            { "t_veneer_dark", new Spec(Tex + "town_veneer_diff.jpg", null, C(0.60f, 0.53f, 0.49f), 0.3f) },
            { "t_wood_old", new Spec(Tex + "town_wood_diff.jpg", Tex + "town_wood_nor.jpg", C(0.92f, 0.90f, 0.88f)) },
            { "t_wood_gray", new Spec(Tex + "town_wood_gray_diff.jpg", Tex + "town_wood_gray_nor.jpg", Color.white, 0.02f) },   // B1984: sun-silvered boards (piers, boardwalks, boats, mine sheds, the winery's upper story); they drew the orange floor boards (make_gray_planks.py)
            { "t_logpeel", new Spec(Tex + "town_peeled_log_diff.jpg", Tex + "town_peeled_log_nor.jpg", Color.white, 0.03f) },   // a log cabin's weathered logs, no board joints on them (B2512, make_peeled_log.py)
            { "t_wood_aged", new Spec(Tex + "town_wood_gray_diff.jpg", Tex + "town_wood_gray_nor.jpg", C(1.00f, 0.80f, 0.61f), 0.06f) },   // boards gone brown indoors with smoke and hands (B2512)
            { "t_wicker", new Spec(Tex + "town_wicker_diff.jpg", null, Color.white, 0.05f) },   // woven rush and wicker: chair seats, baskets (B2522, make_wicker.py)
            { "t_quilt", new Spec("Assets/Ranch/Art/House/Textures/quilt_diff.jpg", null, C(0.96f, 0.95f, 0.93f), 0.03f) },   // the ranch bed's patchwork, on the village beds (B2522)
            { "t_ragstripe", new Spec("Assets/Ranch/Art/House/Textures/rag_rug_diff.jpg", null, C(0.94f, 0.93f, 0.91f), 0.03f) },   // the ranch house's striped rag rugs (B2522)
            { "t_soot", new Spec(Tex + "town_brick_diff.jpg", null, C(0.20f, 0.18f, 0.17f), 0.02f) },   // bricks black with smoke inside a fireplace (B2522)
            // B1984: the same boards laid as a room's floor, at about half the board width (builder UVS), and a plain cast bronze
            { "t_wood_floor", new Spec(Tex + "town_wood_diff.jpg", Tex + "town_wood_nor.jpg", C(1.14f, 1.10f, 1.06f)) },   // B2319, as below
            { "t_floorboards", new Spec(Tex + "town_wood_diff.jpg", Tex + "town_wood_nor.jpg", C(0.86f, 0.82f, 0.78f), 0.02f) },   // Ridge rooms: boards at half the width of t_wood, duller (B1984)
            { "t_wood_old_floor", new Spec(Tex + "town_wood_diff.jpg", Tex + "town_wood_nor.jpg", C(0.94f, 0.91f, 0.88f)) },   // B2319: lighter, a waxed floor that shows its boards under the hall lamps
            { "t_bronze", new Spec(null, null, C(0.36f, 0.25f, 0.14f), 0.55f, 0.85f) },
            { "t_paint_worn", new Spec(Tex + "town_paint_worn_diff.jpg", Tex + "town_wood_gray_nor.jpg", Color.white, 0.10f) },     // white paint that has stood outdoors, flaking off gray boards: track rails, arena boards, jump standards (B2473, make_worn_paint.py)
            { "t_paint_bands", new Spec(Tex + "town_paint_bands_diff.jpg", Tex + "town_wood_gray_nor.jpg", Color.white, 0.10f) },   // the same boards in red, blue, green and white: jump poles and slats (B2475)
            { "t_white", new Spec(Tex + "town_paint_diff.jpg", null, C(0.96f, 0.96f, 0.94f), 0.12f) },   // B2096: paint and cloth have a fine surface (make_surface_tex.py); each tint is the color over the tile's mean, 0.93
            { "t_snow", new Spec(null, null, C(0.93f, 0.95f, 0.98f), 0.3f) },
            { "t_snow_pack", new Spec("Assets/World/Art/Textures/world_snow_diff.png", "Assets/World/Art/Textures/world_snow_nor.jpg", C(0.94f, 0.96f, 1.0f), 0.12f) },   // cut snow, with the same grain as the snow on the ground (B1984)
            { "t_snow_shade", new Spec("Assets/World/Art/Textures/world_snow_diff.png", "Assets/World/Art/Textures/world_snow_nor.jpg", C(0.34f, 0.40f, 0.50f), 0.12f) },  // the inside of an igloo's tunnel, blue with shade
            // the lodging stall (B1412): weathered gray boards and a rusty tin roof, from the ranch's own textures
            { "t_stallboard", new Spec(RanchTex + "boards_grey_diff.jpg", RanchTex + "boards_grey_nor.jpg", C(1.55f, 1.49f, 1.38f), 0.08f) },   // the scan is very dark: lifted to weathered gray, or the stalls stand as black boxes (B1984, build 3765)
            { "t_stallframe", new Spec(RanchTex + "boards_grey_diff.jpg", RanchTex + "boards_grey_nor.jpg", C(1.15f, 0.98f, 0.82f), 0.06f) },   // sawn, weathered brown posts and rails
            { "t_stallboard_new", new Spec(RanchTex + "fence_worn_diff.jpg", RanchTex + "boards_grey_nor.jpg", C(0.64f, 0.51f, 0.38f), 0.06f) },   // a newer board, still tan
            { "t_roof_rust", new Spec(RanchTex + "roof_rust_diff.jpg", RanchTex + "corrugated_iron_nor.jpg", Color.white, 0.2f, 0.12f) },   // mostly rust, so hardly a mirror: at 0.45 metal it read near black under the sky
            { "t_corr", new Spec(RanchTex + "corrugated_iron_diff.jpg", RanchTex + "corrugated_iron_nor.jpg", Color.white, 0.35f, 0.6f) },
            // Old farm sheet that has lost its shine (Ridge Vineyard's tractor shed, build 3748 farm-over: the new sheet's
            // mirror of the sky drew the whole roof white, 201 of 255, beside a yard at 180).
            { "t_corr_old", new Spec(RanchTex + "corrugated_iron_diff.jpg", RanchTex + "corrugated_iron_nor.jpg", C(0.74f, 0.75f, 0.74f), 0.16f, 0.25f) },
            { "t_glass", new Spec(null, null, C(0.42f, 0.48f, 0.52f), 0.9f, 0.82f) },   // mirrors the sky, as a pane does by day (B2218); a near-black tint read as a hole in the wall
            { "t_houseglass", new Spec(Tex + "town_house_glass_diff.jpg", Tex + "town_house_glass_nor.jpg", Color.white, 1f) },   // B2218: t_glass on the towns' houses and stores, with curtains (Tools/world/make_house_glass.py)
            { "t_iron", new Spec(Tex + "town_iron_diff.jpg", null, Color.white, 0.32f, 0.2f) },   // cast iron in old black paint (make_plain_surfaces.py, B1984): one flat near-black mirrored the sky and drew navy blue
            { "t_sea_chart", new Spec(Tex + "town_sea_chart_diff.jpg", null, Color.white, 0.06f) },   // the lighthouse keeper's chart of the coast (make_sea_chart.py)
            { "t_water", new Spec(Tex + "town_water_diff.jpg", Tex + "town_water_nor.png", C(0.25f, 0.42f, 0.45f), 0.92f) },   // B2096: ripples; it was one flat blue
            { "t_stadium_seats", new Spec(Tex + "stadium_seats_diff.jpg", null, Color.white, 0.2f) },   // B2097: the City Stadium's seats and boards
            { "t_chimneysmoke", new Spec(Tex + "smoke_puff_diff.png", null, new Color(0.80f, 0.82f, 0.86f, 0.72f), 0.0f) },   // smoke from a chimney: the World/ChimneySmoke shader (B1984)
            { "t_fallwater", new Spec(Tex + "falls_mask.png", null, C(0.93f, 0.96f, 0.97f)) },                                     // the hidden waterfall's sheet, mist and foam: the World/FallWater shader (B1984)
            { "t_closed", new Spec(Tex + "town_closed_diff.png", null, Color.white, 0.1f) },     // the shops' CLOSED card (B1749, Tools/world/make_closed_sign.py)
            { "t_sign", new Spec(Tex + "town_sign_diff.png", null, Color.white, 0.08f) },
            // landmark letters that light up at night (B1420): the same paint as t_white, g_gold, t_red and g_orange
            { "sl_white", new Spec(null, null, C(0.90f, 0.90f, 0.88f), 0.12f) },
            // B1425: letters in gold are matte gold leaf, not metal: metal gold reflects the dark of a hall and reads
            // black, leaving only the letters' lit edges (the user's Union Station photo)
            { "sl_gold", new Spec(null, null, C(0.92f, 0.72f, 0.26f), 0.3f) },
            { "t_goldleaf", new Spec(Tex + "town_brass_diff.jpg", null, C(0.84f, 0.65f, 0.37f), 0.3f) },
            { "sl_red", new Spec(null, null, C(0.62f, 0.10f, 0.09f), 0.2f) },
            { "sl_orange", new Spec(null, null, C(0.85f, 0.45f, 0.10f), 0.3f) },
            { "t_roadsign", new Spec(Tex + "town_roadsign_diff.png", null, Color.white, 0.25f) },   // town road signs (B522)
            { "t_clock", new Spec(Tex + "town_clock_diff.png", null, Color.white, 0.2f) },
            { "t_art", new Spec(Tex + "town_art_diff.png", null, Color.white, 0.12f) },          // B1452: paintings and globe map
            { "t_transit", new Spec(Tex + "town_transit_diff.jpg", null, Color.white, 0.12f) },    // B1693: departures board, route map, newspapers
            { "t_garment", new Spec(Tex + "town_garment_diff.jpg", null, Color.white, 0.03f) },          // B2507: woven cloth with shaded folds on the stores' clothes (Tools/world/make_garment_tex.py)
            { "t_cloth_sage", new Spec(Tex + "town_garment_diff.jpg", null, C(0.70f, 0.83f, 0.76f), 0.03f) },   // B2524: hospital curtains, the pale column tinted
            { "t_denim", new Spec(Tex + "town_garment_diff.jpg", null, C(0.27f, 0.36f, 0.50f), 0.03f) },       // B2573: jeans and felt hats at the mall, the pale column dyed
            { "t_denim_dark", new Spec(Tex + "town_garment_diff.jpg", null, C(0.17f, 0.21f, 0.30f), 0.03f) },
            { "t_denim_pale", new Spec(Tex + "town_garment_diff.jpg", null, C(0.50f, 0.61f, 0.75f), 0.03f) },
            { "t_felt_brown", new Spec(Tex + "town_garment_diff.jpg", null, C(0.42f, 0.29f, 0.20f), 0.03f) },
            { "t_felt_wine", new Spec(Tex + "town_garment_diff.jpg", null, C(0.46f, 0.18f, 0.18f), 0.03f) },
            { "t_cloth_sky", new Spec(Tex + "town_garment_diff.jpg", null, C(0.62f, 0.77f, 0.95f), 0.03f) },
            { "t_cloth_velvet", new Spec(Tex + "town_garment_diff.jpg", null, C(0.74f, 0.58f, 0.66f), 0.05f) },   // and the cinema's, as deep as its padded walls
            { "t_toybox", new Spec(Tex + "town_toybox_diff.jpg", null, Color.white, 0.3f) },          // B2425: printed fronts of boxed toys (Tools/world/make_toy_boxes.py)
            { "t_mallprint", new Spec(Tex + "town_mallprints_diff.jpg", null, Color.white, 0.2f) },   // B1699: the mall's phone and sports pictures
            { "t_sportball", new Spec(Tex + "town_mallprints_diff.jpg", null, Color.white, 0.22f) },  // and its balls
            { "t_station", new Spec(Tex + "town_station_diff.jpg", null, Color.white, 0.1f) },    // B1696: Union Station's board, map and mural
            { "t_museum", new Spec(Tex + "town_museum_diff.jpg", null, Color.white, 0.1f) },    // B1707: the City Museum's mural, fossils and charts
            { "t_parquet", new Spec(Tex + "town_parquet_diff.jpg", null, Color.white, 0.32f) },    // B1707: herringbone oak
            { "t_wall_museum", new Spec(Tex + "town_wall_diff.jpg", Tex + "town_wall_nor.png", C(0.50f, 0.66f, 0.60f)) },
            { "t_science", new Spec(Tex + "town_science_diff.jpg", null, Color.white, 0.15f) },    // B1708: the Science Center's murals and planets
            { "t_scifloor", new Spec(Tex + "town_scifloor_diff.jpg", null, Color.white, 0.3f) },    // B1708: speckled rubber floor
            { "t_sky", new Spec(Tex + "town_sky_diff.jpg", null, Color.white, 0.2f) },    // B1709: the Observatory's star floor, moon and charts
            { "t_litglass_sky", new Spec(Tex + "town_sky_diff.jpg", null, Color.white, 0.1f) },  // B1709: the planetarium's night all round
            { "t_wall_night", new Spec(Tex + "town_wall_diff.jpg", Tex + "town_wall_nor.png", C(0.46f, 0.56f, 0.76f)) },
            { "t_halls", new Spec(Tex + "town_halls_diff.jpg", null, Color.white, 0.08f) },    // B1710: the University's tapestries and the hospital's mural
            { "t_flagstone", new Spec(Tex + "town_flagstone_diff.jpg", null, Color.white, 0.14f) },    // B1710: worn stone flags
            { "t_vinyl", new Spec(Tex + "town_vinyl_diff.jpg", null, Color.white, 0.4f) },    // B1710: pale green hospital floor
            { "t_terrazzo", new Spec(Tex + "town_terrazzo_diff.jpg", null, Color.white, 0.38f) },    // B1710: gray station floor
            { "t_marble_green", new Spec(Tex + "town_marble_green_diff.jpg", null, Color.white, 0.55f) },    // B1712: Liberty Tower's floor
            { "t_marble_rose", new Spec(Tex + "town_marble_rose_diff.jpg", null, Color.white, 0.5f) },    // B1712: the Crown Hotel's floor
            { "t_limestone", new Spec(Tex + "town_limestone_diff.jpg", null, C(0.90f, 0.885f, 0.87f), 0.45f) },    // B2115: station, mall and bus hall floors, 0.8 m tiles (make_surface_tex.py)
            { "t_concrete_floor", new Spec(Tex + "town_concrete_floor_diff.jpg", null, Color.white, 0.4f) },    // B2115: the expo hall's and the fire station's polished concrete
            { "t_tile_green", new Spec(Tex + "town_tile_glazed_diff.jpg", null, C(0.20f, 0.44f, 0.37f), 0.6f) },    // B2115: glazed tiles of the bus hall's lower walls (they were the sea city's mosaic)
            { "t_tile_white", new Spec(Tex + "town_tile_glazed_diff.jpg", null, C(1f, 0.99f, 0.95f), 0.6f) },    // and the fire station's
            { "t_tile_blue", new Spec(Tex + "town_tile_glazed_diff.jpg", null, C(0.20f, 0.30f, 0.47f), 0.55f) },    // B2506: the lower walls of the Sports Center and the Science Center
            { "t_tile_red", new Spec(Tex + "town_tile_glazed_diff.jpg", null, C(0.50f, 0.225f, 0.19f), 0.5f) },
            { "t_tile_sage", new Spec(Tex + "town_tile_glazed_diff.jpg", null, C(0.56f, 0.64f, 0.545f), 0.5f) },    // B2526: the hospital's lower walls
            { "t_concrete_pale", new Spec(Tex + "city_concrete_diff.jpg", Tex + "city_concrete_nor.jpg", C(1.58f, 1.62f, 1.84f), 0.08f) },    // B2525: the parking garage's painted decks and beams
            { "t_granite", new Spec(Tex + "town_granite_diff.jpg", null, Color.white, 0.6f) },    // B2110: a bar's polished top (make_surface_tex.py; 1 m to a tile)
            { "t_marble_slate", new Spec(Tex + "town_marble_slate_diff.jpg", null, Color.white, 0.5f) },    // B1712: the Downtown Office Tower's floor
            { "t_filmposter", new Spec(Tex + "town_filmposter_diff.jpg", null, Color.white, 0.1f) },
            // the film's name over each screen door (user, Dec 31, 2026), one row a film; CinemaScreen.ShowTitle picks the row
            { "t_filmtitle_a", new Spec(Tex + "town_filmtitles_diff.jpg", null, Color.white, 0.1f) },
            { "t_filmtitle_b", new Spec(Tex + "town_filmtitles_diff.jpg", null, Color.white, 0.1f) },    // B1715: the posters of the two cinema films
            // B1806: the cinema's audience; "skin" in the name makes the style light it like the townsfolk
            { "t_crowd_skin", new Spec(Tex + "town_moviegoers_diff.jpg", null, Color.white, 0.08f) },
            { "t_velvet_red", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.52f, 0.17f, 0.155f), 0.05f) },    // B1715, B2364: woven, and not pure red: cinema curtains and wall panels
            { "t_velvet_blue", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.20f, 0.26f, 0.48f), 0.05f) },
            { "t_modern", new Spec(Tex + "town_modern_diff.jpg", null, Color.white, 0.1f) },    // B1712: modern paintings in the office towers
            { "t_marble_cream", new Spec(Tex + "town_marble_cream_diff.jpg", null, C(0.84f, 0.82f, 0.80f), 0.5f) },    // B1713: City Hall's and the department store's floor
            { "t_marble_blue", new Spec(Tex + "town_marble_blue_diff.jpg", null, Color.white, 0.5f) },    // B1713: the Courthouse's floor
            { "t_marble_bank", new Spec(Tex + "town_marble_bank_diff.jpg", null, Color.white, 0.5f) },    // B1713: the City Bank's floor
            { "t_mural", new Spec(Tex + "town_mural_diff.jpg", null, Color.white, 0.08f) },        // B1693: the Bus Terminal's wall paintings
            { "t_posters", new Spec(Tex + "town_posters_diff.jpg", null, Color.white, 0.12f) },    // B1657: printed posters
            { "t_books", new Spec(Tex + "town_books_diff.jpg", null, Color.white, 0.12f) },        // B1655: rows of book spines
            { "t_persian", new Spec(Tex + "town_persian_diff.jpg", null, Color.white, 0.04f) },     // B2256: woven hall carpets (make_carpet_tex.py)
            { "t_weave_brown", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.30f, 0.205f, 0.155f), 0.05f) },   // B2562: carpet borders
            { "t_weave_gold", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.66f, 0.52f, 0.28f), 0.05f) },
            { "t_packs", new Spec(Tex + "town_packs_diff.jpg", null, Color.white, 0.2f) },        // B2561: printed packages and tins on the halls' shelves (Tools/world/make_market_tex.py)
            { "t_weave_red", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.42f, 0.135f, 0.125f), 0.05f) },     // B1460: runner fields
            { "t_weave_blue", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.20f, 0.265f, 0.43f), 0.05f) },
            { "t_weave_green", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.16f, 0.325f, 0.19f), 0.05f) },
            { "t_rug_rust", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.47f, 0.21f, 0.16f), 0.05f) },     // B1984: faded farmhouse cloth for the east ridge, where the bright weaves read as toys
            { "t_rug_blue", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.25f, 0.32f, 0.42f), 0.05f) },     // faded blue
            { "t_rug_sage", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.34f, 0.40f, 0.30f), 0.05f) },     // faded green
            { "t_ashlar", new Spec(Tex + "town_ashlar_diff.jpg", Tex + "town_ashlar_nor.jpg", Color.white, 0.06f) },   // B1466: dressed stone liners
            { "t_carpet_cinema", new Spec(Tex + "town_carpet_cinema_diff.png", null, Color.white, 0.05f) },  // B1398: woven cinema lobby carpet
            { "t_red", new Spec(Tex + "town_paint_diff.jpg", null, C(0.56f, 0.175f, 0.15f), 0.16f) },     // B2347: duller, and these three less pure: true color draws the low channels as nothing, which read as toys
            { "t_paint_oldred", new Spec(null, null, C(0.34f, 0.15f, 0.12f), 0.08f) },   // sun-faded red paint: the Ridge tractor and chapel doors (B1984)
            { "t_blue", new Spec(Tex + "town_paint_diff.jpg", null, C(0.20f, 0.29f, 0.455f), 0.16f) },
            { "t_green", new Spec(Tex + "town_paint_diff.jpg", null, C(0.20f, 0.345f, 0.235f), 0.16f) },
            { "t_drum", new Spec(Tex + "town_drum_diff.jpg", null, C(1f, 1f, 1f), 0.25f, 0.15f) },   // dull blue paint chipped to rust (Tools/world/make_plain_surfaces.py, B1984)
            { "t_boatpaint", new Spec(Tex + "boat_paint_diff.jpg", null, C(1f, 1f, 1f), 0.14f) },   // the beach boats' lapped planks (Tools/world/make_boat_paint.py, B1984)
            { "t_char", new Spec(RanchTex + "tree02_bark_diff.jpg", RanchTex + "tree02_bark_nor.jpg", C(0.115f, 0.10f, 0.095f), 0.03f) },   // burnt wood and dead coals (B2541)
            { "t_ash", new Spec(Tex + "town_plaster_diff.jpg", null, C(0.60f, 0.59f, 0.575f), 0.01f) },   // wood ash (B2541)
            { "t_logend", new Spec(Tex + "log_end_diff.jpg", null, C(1f, 1f, 1f), 0.05f) },   // the sawn ends of logs (Tools/world/make_log_end.py, B1984)
            { "t_galv_old", new Spec(Tex + "town_galv_old_diff.jpg", null, C(1f, 1f, 1f), 0.22f, 0.3f) },   // the silos' weathered sheets
            { "t_ballast", new Spec(Tex + "town_ballast_diff.jpg", null, C(1f, 1f, 1f), 0.04f) },   // the railroad's broken stone
            { "t_orebed", new Spec(Tex + "rock_boulder_dry_diff.jpg", Tex + "rock_boulder_dry_nor.jpg", C(0.56f, 0.52f, 0.50f), 0.1f) },   // darker ore in the mine's tubs
            { "t_salt", new Spec(Tex + "town_plaster_diff.jpg", null, C(1.0f, 0.93f, 0.89f), 0.28f) },   // a stock salt block, a little pink
            { "t_yucca", new Spec(null, null, C(0.37f, 0.44f, 0.27f), 0.14f) },   // stiff, waxy, gray-green
            { "t_yucca_pale", new Spec(null, null, C(0.50f, 0.53f, 0.31f), 0.12f) },
            { "t_oldred_cloth", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.47f, 0.17f, 0.14f), 0.04f) },   // a washed-out red work shirt
            { "t_redboard", new Spec(Tex + "town_timber_diff.jpg", Tex + "town_timber_nor.jpg", C(0.98f, 0.38f, 0.30f), 0.05f) },   // old red barn boards
            { "t_redboard_pale", new Spec(Tex + "town_timber_diff.jpg", Tex + "town_timber_nor.jpg", C(1.00f, 0.50f, 0.41f), 0.04f) },   // and ones the sun has faded
            { "t_brushwood", new Spec(null, null, C(0.36f, 0.27f, 0.19f), 0.03f) },   // cut twigs packed in a brush fence
            { "t_brushgreen", new Spec(null, null, C(0.30f, 0.37f, 0.18f), 0.03f) },   // and the birch tops still green
            { "t_whitebrick", new Spec(Tex + "town_painted_brick_diff.jpg", Tex + "town_brick_nor.jpg", C(1f, 1f, 1f), 0.12f) },   // the lighthouse: painted masonry
            { "t_redpaintbrick", new Spec(Tex + "town_painted_brick_diff.jpg", Tex + "town_brick_nor.jpg", C(0.66f, 0.13f, 0.10f), 0.14f) },
            { "t_shutter_white", new Spec(Tex + "town_shutter_diff.jpg", null, C(0.98f, 0.97f, 0.93f), 0.15f) },   // louvered window shutters
            { "t_shutter_green", new Spec(Tex + "town_shutter_diff.jpg", null, C(0.25f, 0.41f, 0.30f), 0.15f) },
            { "t_shutter_red", new Spec(Tex + "town_shutter_diff.jpg", null, C(0.48f, 0.13f, 0.10f), 0.15f) },
            { "t_shutter_blue", new Spec(Tex + "town_shutter_diff.jpg", null, C(0.20f, 0.30f, 0.45f), 0.15f) },
            { "t_lichenrock", new Spec(Tex + "lichen_rock_diff.jpg", null, C(1f, 1f, 1f), 0.06f) },   // dry brook stones
            { "t_lichenrock_wet", new Spec(Tex + "lichen_rock_diff.jpg", null, C(0.50f, 0.52f, 0.47f), 0.5f) },   // the same stone below its waterline (B1984)
            { "t_wetrock", new Spec(Tex + "rock_boulder_dry_diff.jpg", Tex + "rock_boulder_dry_nor.jpg", C(0.42f, 0.46f, 0.47f), 0.42f) },   // and wet ones
            { "t_blade", new Spec(null, null, C(0.50f, 0.50f, 0.49f), 0.6f, 0.8f) },   // the bright line wheels keep clean on a rail
            { "t_saw", new Spec(Tex + "town_saw_diff.jpg", null, Color.white, 0.5f, 0.55f) },   // a circular saw's plate, bright at the rim from use, brown at the middle (B2481, make_mill_tex.py)
            { "t_net_heap", new Spec(Tex + "town_net_diff.jpg", null, C(1f, 1f, 1f), 0.04f) },   // fishing net in a heap (Tools/world/make_net.py, B1984)
            { "t_cork", new Spec(null, null, C(0.60f, 0.43f, 0.28f), 0.05f) },                 // the floats of a net
            { "t_netcord", new Spec(null, null, C(0.33f, 0.30f, 0.24f), 0.08f) },   // tarred twine on the lobster pots
            { "t_sail", new Spec(Tex + "sail_cloth_diff.jpg", null, C(1f, 1f, 1f), 0.05f) },           // old sailcloth (Tools/world/make_mill_wall.py, B1984)
            { "t_millwall", new Spec(Tex + "mill_wall_diff.jpg", Tex + "mill_wall_nor.jpg", C(1f, 1f, 1f), 0.05f) },   // whitewash over fieldstone, once around a windmill (B1984)
            { "fort_wall", new Spec(Tex + "modular_fort_01_wall_diff.jpg", Tex + "modular_fort_01_wall_nor.jpg", Color.white) },
            { "fort_trim", new Spec(Tex + "modular_fort_01_trim_diff.jpg", Tex + "modular_fort_01_trim_nor.jpg", Color.white) },
            { "fort_plaster", new Spec(Tex + "modular_fort_01_plaster_diff.jpg", Tex + "modular_fort_01_plaster_nor.jpg", Color.white) },
            { "statue", new Spec(Tex + "horse_statue_01_diff.jpg", Tex + "horse_statue_01_nor.jpg", C(0.42f, 0.30f, 0.18f), 0.55f, 0.85f) },
            { "statue_base", new Spec(Tex + "town_stone_diff.jpg", Tex + "town_stone_nor.jpg", Color.white) },
            { "lamp", new Spec(Tex + "street_lamp_01_diff.jpg", Tex + "street_lamp_01_nor.jpg", Color.white, 0.4f, 0.6f) },
            { "lamp_glass", new Spec(null, null, C(0.92f, 0.88f, 0.74f), 0.8f, 0f, 0.35f) },
            { "lamp_bulb", new Spec(null, null, C(1f, 0.92f, 0.7f), 0.5f, 0f, 0.8f) },
            { "lamp_panel", new Spec(null, null, C(1f, 0.98f, 0.92f), 0.3f, 0f, 2.2f) },   // B1093: lit ceiling panels in the big city stores
            // pass 3 landmarks: mine, cave mouth, city
            // the hidden mer-city
            { "m_stone", new Spec(Tex + "mer_stone_diff.jpg", Tex + "town_stone_nor.jpg", C(0.94f, 0.94f, 0.84f), 0.14f) },      // B1984: the same walls after ages under water (make_sea_stone.py)
            { "m_shell", new Spec(Tex + "mer_tabby_diff.jpg", Tex + "mer_tabby_nor.jpg", C(0.96f, 0.93f, 0.90f), 0.22f) },      // B1984: lime with broken shell in it, rubbed smooth (make_tabby_tex.py); plain plaster left the dome rooms blank
            { "m_seashell", new Spec(Tex + "town_plaster_diff.jpg", Tex + "town_plaster_nor.jpg", C(0.92f, 0.86f, 0.80f), 0.3f) },      // the real little shells on the sand (build_mer_life.py)
            { "m_column", new Spec(Tex + "mer_column_diff.jpg", Tex + "mer_column_nor.jpg", C(0.96f, 0.95f, 0.90f), 0.16f) },      // B1984: columns the sea has grown over (Tools/world/mer_growth.py)
            { "m_growth", new Spec(Tex + "mer_wall_diff.jpg", Tex + "mer_wall_nor.jpg", C(0.96f, 0.94f, 0.89f), 0.16f) },      // the same on broad round walls
            { "m_barnacle", new Spec(null, null, C(0.66f, 0.62f, 0.52f), 0.1f) },
            { "m_mosaic", new Spec(Tex + "town_cobble_diff.jpg", Tex + "town_cobble_nor.jpg", C(0.74f, 0.83f, 0.80f), 0.16f) },
            { "m_mosaic_old", new Spec(Tex + "mer_mosaic_diff.jpg", Tex + "town_cobble_nor.jpg", C(0.94f, 0.93f, 0.84f), 0.14f) },      // the same out of doors in the sea, grown over
            { "m_paving", new Spec(Tex + "rock_boulder_dry_diff.jpg", Tex + "rock_boulder_dry_nor.jpg", C(0.84f, 0.92f, 0.84f), 0.1f) },      // the worn slabs of the sea city's processional way (B1984)
            { "m_paving_old", new Spec(Tex + "mer_wall_diff.jpg", Tex + "mer_wall_nor.jpg", C(0.90f, 0.90f, 0.84f), 0.12f) },      // the same, grown over
            { "m_scale", new Spec(Tex + "mer_scale_diff.jpg", Tex + "mer_scale_nor.jpg", C(0.76f, 0.88f, 0.84f), 0.26f) },   // the domes' scale tiles (B1569, Tools/world/mer_tiles.py)
            { "m_glow", new Spec(null, null, C(0.97f, 0.97f, 0.90f), 0.6f, 0f, 1f) },      // B1984: pearl white, drawn by World/Pearl; the sea around it adds the blue
            { "m_seapane", new Spec(Tex + "mer_pane_diff.jpg", null, C(1f, 1f, 0.96f), 0.5f, 0f, 1f) },      // windows of thin oyster shell with the lamplight behind: drawn unlit (make_seapane_tex.py)
            { "m_quartz", new Spec(Tex + "town_quartz_diff.jpg", null, C(0.96f, 0.98f, 1.0f), 0.9f, 0f, 0.05f) },   // clear quartz with milky veils: glassy, and hardly any light of its own (B1923; at 0.22 it drew as flat white paper in the dark, build 3769)
            { "m_quartz_root", new Spec(Tex + "town_quartz_diff.jpg", null, C(0.74f, 0.72f, 0.68f), 0.5f) },   // the cloudy, stained root of a quartz point
            { "m_fish", new Spec(null, null, C(0.70f, 0.78f, 0.80f), 0.8f, 0.6f) },          // silvery fish in the sea city (B670)  // cave crystals (B524)
            { "m_kelp", new Spec(null, null, C(0.26f, 0.38f, 0.15f), 0.25f) },
            // the city's coral heads and kelp (B1569, Tools/world/build_mer_life.py), on the dive reefs' textures; blue water
            // swallows red, so the corals give some of their own color back
            { "m_reef_rose", new Spec(DiveTex + "dive_reef_diff.jpg", DiveTex + "dive_reef_nor.jpg", C(0.97f, 0.47f, 0.42f), 0.12f, 0f, 0.46f) },
            { "m_reef_ochre", new Spec(DiveTex + "dive_reef_diff.jpg", DiveTex + "dive_reef_nor.jpg", C(1f, 0.62f, 0.30f), 0.12f, 0f, 0.24f) },
            { "m_reef_stag", new Spec(Tex + "mer_staghorn_diff.jpg", Tex + "mer_staghorn_nor.jpg", C(1f, 0.66f, 0.64f), 0.12f, 0f, 0.42f) },      // the sea city's branching corals (make_staghorn_tex.py, B1984)
            { "m_reef_staggold", new Spec(Tex + "mer_staghorn_diff.jpg", Tex + "mer_staghorn_nor.jpg", C(1f, 0.82f, 0.56f), 0.12f, 0f, 0.28f) },
            { "m_brain", new Spec(DiveTex + "dive_brain_diff.jpg", DiveTex + "dive_brain_nor.jpg", C(0.80f, 0.62f, 0.42f), 0.12f, 0f, 0.18f) },
            { "m_reefrock", new Spec(DiveTex + "dive_reefrock_diff.jpg", DiveTex + "dive_reefrock_nor.jpg", Color.white, 0.1f) },
            { "m_kelpleaf", new Spec(DiveTex + "dive_weed_diff.jpg", null, C(1.3f, 0.92f, 0.42f), 0.3f) },          // no glow: a glowing material does not sway with its stem in the bright look
            { "m_seagrass", new Spec(DiveTex + "dive_weed_diff.jpg", null, C(0.82f, 0.88f, 0.55f), 0.04f) },       // the sea grass between the sea city's buildings (B1984)
            { "m_silk", new Spec(Tex + "mer_silk_diff.jpg", Tex + "mer_silk_nor.jpg", C(0.34f, 0.56f, 0.52f), 0.1f) },             // B1984: the sea city's woven cloth (Tools/world/mer_room_art.py): blankets and cushions
            { "m_silk_pale", new Spec(Tex + "mer_silk_diff.jpg", Tex + "mer_silk_nor.jpg", C(0.93f, 0.91f, 0.84f), 0.1f) },       // pillows, sheets
            { "m_silk_rose", new Spec(Tex + "mer_silk_diff.jpg", Tex + "mer_silk_nor.jpg", C(0.74f, 0.42f, 0.38f), 0.1f) },
            { "c_wrack", new Spec(DiveTex + "dive_weed_diff.jpg", null, C(0.80f, 0.52f, 0.85f), 0.22f) },         // kelp the tide left on Driftwood Cove's sand, drying (B1984); lies still
            { "m_kelpstem", new Spec(null, null, C(0.40f, 0.36f, 0.16f), 0.3f) },
            // the Sunken Ship (B1536, Tools/world/build_wreck.py)
            { "w_wood", new Spec(Tex + "wreck_planks_diff.jpg", Tex + "wreck_planks_nor.jpg", Color.white) },
            { "w_dark", new Spec(Tex + "wreck_planks_diff.jpg", Tex + "wreck_planks_nor.jpg", C(0.74f, 0.71f, 0.68f)) },
            { "w_weed", new Spec(Tex + "wreck_weed_diff.jpg", Tex + "town_wood_nor.jpg", Color.white) },
            { "w_carved", new Spec(Tex + "wreck_wood_diff.jpg", null, C(1f, 0.88f, 0.62f), 0.2f) },
            { "w_canvas", new Spec(Tex + "wreck_canvas_diff.jpg", null, Color.white, 0.03f) },
            { "w_rust", new Spec(Tex + "wreck_rust_diff.jpg", null, Color.white, 0.25f, 0.2f) },
            { "w_chart", new Spec(Tex + "wreck_chart_diff.jpg", null, Color.white, 0.05f) },
            { "w_gilt", new Spec(null, null, C(0.36f, 0.28f, 0.12f), 0.35f, 0.45f) },
            { "m_coral", new Spec(null, null, C(0.86f, 0.33f, 0.26f), 0.2f) },
            // the beach (B342)
            { "t_rope", new Spec(null, null, C(0.62f, 0.54f, 0.40f), 0.05f) },
            { "t_rope_laid", new Spec(Tex + "rope_diff.jpg", Tex + "rope_nor.jpg", C(1f, 1f, 1f), 0.05f) },   // three strands twisted (Tools/world/make_rope.py, B1984)
            { "t_rag_rug", new Spec(Tex + "rag_rug_diff.jpg", Tex + "rag_rug_nor.jpg", C(1f, 1f, 1f), 0.04f) },   // the log cabins' braided rug (Tools/world/make_cloth_goods.py, B1984)
            { "t_fur_brown", new Spec(Tex + "fur_diff.jpg", Tex + "fur_nor.jpg", C(0.50f, 0.32f, 0.19f), 0.12f) },   // pelts, same tool
            { "t_fur_tan", new Spec(Tex + "fur_diff.jpg", Tex + "fur_nor.jpg", C(0.86f, 0.62f, 0.38f), 0.12f) },
            { "t_fur_gray", new Spec(Tex + "fur_diff.jpg", Tex + "fur_nor.jpg", C(0.56f, 0.53f, 0.50f), 0.12f) },
            { "t_weave_dark", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.13f, 0.12f, 0.13f), 0.05f) },   // dark wool
            { "t_oilcloth", new Spec(null, null, C(0.72f, 0.50f, 0.07f), 0.42f) },   // the keeper's oilskins
            { "t_leather", new Spec(Tex + "town_leather_diff.jpg", Tex + "town_leather_nor.png", C(0.47f, 0.27f, 0.145f), 0.3f) },          // saddles at the Line Camp (B1018)
            { "t_rust", new Spec(Tex + "town_rust_diff.jpg", null, C(1f, 1f, 1f), 0.14f) },   // make_plain_surfaces.py (B1984)
            { "t_adobe", new Spec(null, null, C(0.56f, 0.39f, 0.26f), 0.08f) },              // bare adobe brick at the Old Mission (B1014)
            { "t_adobe_joint", new Spec(null, null, C(0.36f, 0.25f, 0.16f), 0.04f) },      // the shaded mud joints between bare adobe bricks (B2075)
            { "t_galv", new Spec(Tex + "town_galv_diff.jpg", null, C(1f, 1f, 1f), 0.3f, 0.45f) },          // weathered galvanized windpump steel (B1017)
            { "t_stockwater", new Spec(null, null, C(0.17f, 0.22f, 0.19f), 0.9f) },           // dark still water in a stock tank
            { "t_driedfish", new Spec(Tex + "town_driedfish_diff.jpg", null, Color.white, 0.08f) },   // split cod on the harbors' racks (B2489, make_dried_fish.py)
            { "t_adobe_bricks", new Spec(Tex + "town_adobe_bricks_diff.jpg", Tex + "town_adobe_bricks_nor.jpg", Color.white, 0.03f) },   // mud bricks where a desert home's plaster fell (B2492, make_adobe_wear.py)
            { "t_wallstain", new Spec(Tex + "town_wallstain.png", null, new Color(1f, 1f, 1f, 0.98f), 0f) },   // rain runs and splashed earth on its walls, see-through
            { "t_canvas_red", new Spec(Tex + "town_canvas_diff.jpg", null, C(0.56f, 0.165f, 0.145f), 0.05f) },   // dyed canvas: the fair tents' red stripes were house paint (B2483)
            { "t_lumber", new Spec(Tex + "town_lumber_diff.jpg", Tex + "town_wood_gray_nor.jpg", Color.white, 0.05f) },   // fresh-sawn pine (B2481, make_mill_tex.py)
            { "t_canvas_green", new Spec(Tex + "town_canvas_diff.jpg", null, C(0.24f, 0.40f, 0.28f), 0.05f) },   // B2544: the Market Hall's striped awnings
            { "t_canvas_blue", new Spec(Tex + "town_canvas_diff.jpg", null, C(0.25f, 0.36f, 0.54f), 0.05f) },
            { "t_canvas_gold", new Spec(Tex + "town_canvas_diff.jpg", null, C(0.86f, 0.68f, 0.42f), 0.05f) },
            { "t_stall_red", new Spec(Tex + "town_paint_worn_diff.jpg", Tex + "town_wood_gray_nor.jpg", C(0.58f, 0.25f, 0.21f), 0.10f) },   // B2544: painted boards, worn at the edges
            { "t_stall_green", new Spec(Tex + "town_paint_worn_diff.jpg", Tex + "town_wood_gray_nor.jpg", C(0.30f, 0.46f, 0.34f), 0.10f) },
            { "t_stall_yellow", new Spec(Tex + "town_paint_worn_diff.jpg", Tex + "town_wood_gray_nor.jpg", C(0.86f, 0.73f, 0.48f), 0.10f) },
            { "t_stall_blue", new Spec(Tex + "town_paint_worn_diff.jpg", Tex + "town_wood_gray_nor.jpg", C(0.32f, 0.46f, 0.60f), 0.10f) },
            { "t_market", new Spec(Tex + "town_market_diff.jpg", null, Color.white, 0.22f) },     // B2544: fruit, bread, cheese and fish (Tools/world/make_market_tex.py)
            { "t_bottles", new Spec(Tex + "town_bottles_diff.jpg", null, Color.white, 0.72f) },   // B2545: the bars' bottles, glass and label in one picture
            { "t_canvas", new Spec(Tex + "town_canvas_diff.jpg", null, C(1f, 1f, 1f), 0.05f) },
            { "t_canvas_old", new Spec(Tex + "sail_cloth_diff.jpg", null, C(0.95f, 0.87f, 0.73f), 0.05f) },                                              // weathered tent canvas (B1984)
            { "t_paint_yellow", new Spec(null, null, C(0.84f, 0.63f, 0.12f), 0.12f) },   // road and floor markings, matte
            { "t_beachrock", new Spec(Tex + "rock_boulder_dry_diff.jpg", Tex + "rock_boulder_dry_nor.jpg", C(0.66f, 0.64f, 0.60f), 0.08f) },   // B1984: a picture that repeats, where rock_face_01 drew stripes
            // Sea city boulders (B686): scanned rocks from Poly Haven (rock_07, rock_09, CC0), built by build_sea_rocks.py
            // Standing Stones, headstones and the altar stone (B1023): Poly Haven rock_boulder_dry, CC0
            { "t_rune", new Spec(null, null, C(0.36f, 0.33f, 0.29f), 0.08f, 0f, 0.02f) },             // the Standing Stones' old carvings; World.StoneMagic makes them glow (B1692)
            { "t_menhir", new Spec(Tex + "rock_boulder_dry_diff.jpg", Tex + "rock_boulder_dry_nor.jpg", C(0.95f, 0.94f, 0.91f), 0.06f) },
            { "r_rock07", new Spec(Tex + "rock_07_diff.jpg", Tex + "rock_07_nor.jpg", C(0.86f, 0.86f, 0.84f), 0.08f) },
            { "r_rock09", new Spec(Tex + "rock_09_diff.jpg", Tex + "rock_09_nor.jpg", C(0.86f, 0.86f, 0.84f), 0.08f) },
            { "t_rootsoil", new Spec(RanchTex + "garden_soil_diff.jpg", RanchTex + "garden_soil_nor.jpg", C(0.86f, 0.80f, 0.74f), 0.03f) },   // soil held in the roots of a fallen bank tree (B1984)
            { "t_driftwood", new Spec(Tex + "town_timber_diff.jpg", Tex + "town_timber_nor.jpg", C(0.86f, 0.83f, 0.78f), 0.04f) },
            { "c_driftwood", new Spec(Tex + "driftwood_diff.jpg", Tex + "driftwood_nor.jpg", C(0.94f, 0.92f, 0.88f), 0.06f) },   // B1984: the beaches' logs, sea-worn gray (build_driftwood.py)
            { "t_dunegrass", new Spec(null, null, C(0.56f, 0.58f, 0.34f), 0.05f) },
            { "t_glasswort", new Spec(null, null, C(0.36f, 0.45f, 0.22f), 0.22f) },   // the Saltmarsh's fleshy glasswort, its red tips and sea lavender (B1984)
            { "t_glasswort_red", new Spec(null, null, C(0.62f, 0.30f, 0.22f), 0.22f) },
            { "t_sealavender", new Spec(null, null, C(0.70f, 0.62f, 0.74f), 0.05f) },
            { "t_woodfern", new Spec("Assets/World/Art/Textures/world_fern_atlas.png", null, Color.white, 0.04f) },   // sword ferns on the forest floor, real fronds (B1984, Tools/world/make_ferns.py)
            { "t_fern", new Spec(null, null, C(0.20f, 0.33f, 0.12f), 0.08f) },   // wood ferns on the dark forest floor (B1984)
            { "t_bunchgrass", new Spec(null, null, C(0.70f, 0.58f, 0.36f), 0.05f) },   // dry bunch grass of the red rock country (B1984)
            { "t_datepalm", new Spec(null, null, C(0.33f, 0.42f, 0.21f), 0.14f) },   // date palm leaves: gray-green, a little waxy (B1984)
            { "t_palmdry", new Spec(null, null, C(0.55f, 0.45f, 0.29f), 0.03f) },
            { "t_gingham", new Spec(null, null, C(0.76f, 0.47f, 0.43f), 0.05f) },    // the half-tone squares of a red checked picnic cloth (B1984)
            { "t_crust", new Spec(null, null, C(0.62f, 0.38f, 0.17f), 0.08f) },      // the crust of a loaf
            { "t_chalk", new Spec(null, null, C(0.84f, 0.86f, 0.78f), 0.05f) },   // line marker's chalk on turf (B1984)
            { "t_reed_dead", new Spec(null, null, C(0.63f, 0.54f, 0.37f), 0.05f) },   // last summer's reeds at a frozen shore (B1984)
            { "t_lily", new Spec(Tex + "town_lily_diff.jpg", null, Color.white, 0.30f) },      // water lilies on the ponds (B1984, Tools/world/make_lily_tex.py)
            { "t_reed", new Spec(null, null, C(0.43f, 0.53f, 0.25f), 0.06f) },       // reeds, sedge and cattail leaves: duller than g_leaf (B1984)
            { "t_willowleaf", new Spec(Tex + "willow_twig_atlas.png", null, C(1.15f, 1.15f, 1.05f), 0.08f) },     // leafy twigs of the willows along the water, cut out (B1984, Tools/world/make_willow_tex.py)
            // shop interiors (B172)
            { "t_winglass", new Spec(Tex + "town_window_glass_diff.jpg", null, Color.white, 0.72f) },   // B1599: landmark windows (Tools/world/make_window_glass.py)
            { "t_pane", new Spec(null, null, new Color(0.75f, 0.85f, 0.9f, 0.22f), 0.9f) },
            { "t_viewglass", new Spec(null, null, new Color(0.82f, 0.9f, 0.94f, 0.07f), 0.6f) },          // the clear wall round the Observation Tower's deck: hardly there, so the view stays (B1590)
            { "t_skylight", new Spec(null, null, new Color(0.86f, 0.9f, 0.88f, 0.3f), 0.7f) },   // clear roof panels (City Horse Market sale hall)
            { "g_tan", new Spec(null, null, C(0.66f, 0.54f, 0.36f), 0.05f) },
            { "g_cream", new Spec(null, null, C(0.86f, 0.82f, 0.70f), 0.08f) },
            { "g_clay", new Spec(Tex + "town_clay_diff.jpg", null, C(1f, 1f, 1f), 0.1f) },   // terra-cotta with lime bloom (make_plain_surfaces.py, B1984)
            { "g_orange", new Spec(Tex + "town_paint_diff.jpg", null, C(0.80f, 0.43f, 0.13f), 0.16f) },
            { "g_gold", new Spec(Tex + "town_brass_diff.jpg", null, C(0.90f, 0.70f, 0.39f), 0.5f, 0.5f) },
            { "t_hide", new Spec(Tex + "town_leather_diff.jpg", Tex + "town_leather_nor.png", C(0.72f, 0.52f, 0.33f), 0.25f) },     // B2573: tan boots
            { "t_leather_black", new Spec(Tex + "town_leather_diff.jpg", Tex + "town_leather_nor.png", C(0.12f, 0.11f, 0.105f), 0.35f) },
            { "t_oxblood", new Spec(Tex + "town_leather_diff.jpg", Tex + "town_leather_nor.png", C(0.37f, 0.15f, 0.13f), 0.3f) },   // B2199: the opera and concert hall doors' padding
            { "g_leather", new Spec(Tex + "town_leather_diff.jpg", Tex + "town_leather_nor.png", C(0.36f, 0.205f, 0.11f), 0.3f) },   // B2096: grain and creases
            // Preserves in glass jars at the fair tent (B1984, build 3769): dark and glossy, as fruit seen through glass.
            { "t_jam_red", new Spec(null, null, C(0.30f, 0.03f, 0.05f), 0.8f) },
            { "t_jam_honey", new Spec(null, null, C(0.58f, 0.32f, 0.05f), 0.8f) },
            { "t_jam_peach", new Spec(null, null, C(0.66f, 0.30f, 0.09f), 0.78f) },
            { "g_black", new Spec(null, null, C(0.05f, 0.05f, 0.055f), 0.3f) },
            { "t_bale", new Spec(RanchTex + "straw_bed_diff.jpg", RanchTex + "straw_bed_nor.jpg", C(1.12f, 1.03f, 0.76f), 0.04f) },   // the stacked hay bales (B1984)
            { "t_muck", new Spec(RanchTex + "straw_bed_diff.jpg", RanchTex + "straw_bed_nor.jpg", C(0.50f, 0.40f, 0.29f), 0.10f) },   // the City Horse Market's muck heap: damp, dark straw (B1984)
            { "t_laundryblue", new Spec(null, null, C(0.36f, 0.45f, 0.58f), 0.05f) },   // washed blue cotton on the homestead's line (B1984)
            { "t_cane", new Spec(null, null, C(0.36f, 0.24f, 0.18f), 0.10f) },       // blackberry canes
            { "t_brambleleaf", new Spec(null, null, C(0.30f, 0.43f, 0.19f), 0.12f) },   // blackberry leaves, single sheets that show both sides
            { "t_berry", new Spec(null, null, C(0.10f, 0.06f, 0.12f), 0.45f) },
            { "t_stalk", new Spec(null, null, C(0.74f, 0.63f, 0.38f), 0.06f) },      // loose stalks
            { "t_hay", new Spec(RanchTex + "hay_diff.jpg", null, C(1.0f, 0.95f, 0.85f), 0.05f) },
            { "g_soil", new Spec(null, null, C(0.25f, 0.2f, 0.155f), 0.04f) },
            // City Horse Market grounds (B1080, Tools/world/build_horse_market.py): dry packed yard, gravel drive, arena
            // sand, sawdust in the sale ring and dry paddock turf, all from the ranch's matte ground textures
            { "t_yard", new Spec(RanchTex + "terrain_path_diff.jpg", RanchTex + "terrain_path_nor.jpg", C(0.80f, 0.75f, 0.66f), 0.03f) },
            { "t_gravel", new Spec(RanchTex + "terrain_path_diff.jpg", RanchTex + "terrain_path_nor.jpg", C(0.74f, 0.72f, 0.68f), 0.04f) },
            // the desert village's streets (B1479): packed earth darker than the sand round it, darker still in the wheel ruts
            { "t_street_dirt", new Spec(RanchTex + "terrain_path_diff.jpg", RanchTex + "terrain_path_nor.jpg", C(0.82f, 0.79f, 0.75f), 0.03f) },   // packed earth a shade under the sand, of the same yellow: redder, it lay on the desert like an orange carpet (build 3769), as the bright look turned it lemon yellow (B1984, build 3713)
            { "t_street_rut", new Spec(RanchTex + "terrain_path_diff.jpg", RanchTex + "terrain_path_nor.jpg", C(0.75f, 0.71f, 0.67f), 0.03f) },
            { "t_arena", new Spec(RanchTex + "terrain_path_diff.jpg", RanchTex + "terrain_path_nor.jpg", C(1.0f, 0.95f, 0.84f), 0.03f) },
            { "t_sawdust", new Spec(RanchTex + "terrain_path_diff.jpg", RanchTex + "terrain_path_nor.jpg", C(0.90f, 0.86f, 0.80f), 0.03f) },
            { "t_turf", new Spec(Tex + "town_paddock_turf.jpg", null, C(0.96f, 0.93f, 0.88f), 0.03f) },   // trodden paddock: dry grass worn to dirt (Tools/world/paddock_turf.py)
            { "g_leaf", new Spec(null, null, C(0.27f, 0.45f, 0.20f), 0.10f) },
            { "g_ember", new Spec(null, null, C(1.0f, 0.42f, 0.08f), 0.2f, 0f, 2.2f) },
            { "g_embers", new Spec(Tex + "embers_diff.png", null, Color.white, 0.15f, 0f, 2.4f) },   // coals glowing in their cracks
            { "t_canalwater", new Spec(Tex + "canal_water_diff.png", Tex + "canal_water_nor.png", C(0.13f, 0.21f, 0.19f), 0.94f) },   // the city canal: dark, still, rippled (B1061)
            // the campfire's flames (B1101): see-through and glowing, an orange tongue round a yellow core
            // campfire flames: soft painted tongues on crossed cards (flame_card_diff.png is both the picture and the glow)
            // outer tongues thinner and redder, so the three crossed cards no longer add up to one solid orange cone and
            // the yellow core shows through them (campfire realism pass, Dec 25)
            { "g_flame", new Spec(Tex + "flame_card_diff.png", null, new Color(1.0f, 0.5f, 0.2f, 0.5f), 0.1f, 0f, 1.9f) },
            { "g_flamecore", new Spec(Tex + "flame_card_diff.png", null, new Color(1.0f, 0.8f, 0.42f, 0.78f), 0.1f, 0f, 2.8f) },
            { "g_flamehot", new Spec(Tex + "flame_card_diff.png", null, new Color(1.0f, 0.97f, 0.88f, 0.85f), 0.1f, 0f, 3.6f) },  // white-hot heart
            { "g_spark", new Spec(null, null, C(1.0f, 0.78f, 0.42f), 0.1f, 0f, 9.0f) },                  // flying sparks, bright
            { "t_smoke", new Spec(null, null, new Color(0.5f, 0.5f, 0.5f, 0.24f), 0.0f, 0f, 0f) },       // campfire smoke (old lumps)
            { "t_smokepuff", new Spec(Tex + "smoke_puff_diff.png", null, new Color(0.86f, 0.89f, 0.95f, 0.5f), 0.0f) },   // soft smoke cards, faded edge
            { "t_steel", new Spec(null, null, C(0.66f, 0.67f, 0.68f), 0.62f, 0.35f) },   // B1269: brushed steel lift doors
            // B1267: the cathedral's stained glass, drawn unlit (lit from outside) in deep medieval colours
            // B1681: the Aquarium's tanks (textures from Tools/world/make_aquarium.py)
            { "t_fishskin", new Spec(Tex + "town_fish_diff.jpg", null, Color.white, 0.45f) },  // painted skins of the reef fish, sharks and rays
            { "t_seacritter", new Spec(Tex + "town_seacritters_diff.jpg", Tex + "town_seacritters_nor.jpg", Color.white, 0.35f) },  // painted skins of the sea city's turtles, crabs, sea stars and seahorses (B1569)
            { "t_fishcards", new Spec(Tex + "town_fishcards_diff.jpg", null, Color.white, 0.15f) },  // the printed name cards beside the tanks
            { "t_litglass_tank", new Spec(Tex + "town_tank_diff.jpg", null, Color.white, 0.1f) },  // the lit water at the back of a tank
            { "t_litglass_caustic", new Spec(Tex + "town_caustic_diff.jpg", null, Color.white, 0.1f) },  // the rippling surface seen from under water
            { "t_litglass_jelly", new Spec(null, null, new Color(0.74f, 0.86f, 1f, 0.42f), 0.1f) },  // a moon jelly's clear bell
            { "t_litglass_jellyring", new Spec(null, null, new Color(0.96f, 0.74f, 0.86f, 0.8f), 0.1f) },
            { "t_gallopers", new Spec(Tex + "town_arena_diff.jpg", null, Color.white, 0.2f) },           // the Sports Center's crest and banners (B1739)
            { "t_litglass_arena", new Spec(Tex + "town_arena_diff.jpg", null, Color.white, 0.1f) },  // its lit scoreboard and ribbon board
            { "t_litglass_tv", new Spec(Tex + "town_tv_diff.jpg", null, Color.white, 0.1f) },  // the TV Tower's screens and news studio (B1738)
            { "t_litglass_station", new Spec(Tex + "town_station_diff.jpg", null, Color.white, 0.1f) },  // the stadium's lit scoreboard (B1695)
            { "t_litglass_polar", new Spec(Tex + "town_polar_diff.jpg", null, Color.white, 0.1f) },  // the ice shore behind the penguins
            { "t_kelpblade", new Spec(null, null, C(0.4f, 0.42f, 0.13f), 0.35f) },
            { "c_shopglass", new Spec(null, null, new Color(0.72f, 0.88f, 0.94f, 0.05f), 0.35f) },  // the city's shop windows, CityLife/ShopGlass (B2375)
            { "t_tankglass", new Spec(null, null, new Color(0.72f, 0.88f, 0.94f, 0.07f), 0.35f) },  // tank glass: nearly clear, with no hard lamp spots on it
            { "t_pooltile", new Spec(Tex + "town_pooltile_diff.jpg", null, Color.white, 0.55f) },  // B1809: the City Pool's small blue tiles
            { "t_poolwater", new Spec(null, null, new Color(0.42f, 0.72f, 0.78f, 0.2f), 0.8f) },  // shallow clear water
            { "t_tankcase", new Spec(null, null, C(0.075f, 0.13f, 0.2f), 0.22f) },  // the dark blue casing round the tanks
            { "t_aquafloor", new Spec(Tex + "town_concrete_floor_diff.jpg", null, C(0.52f, 0.62f, 0.67f), 0.45f) },  // B2364: lighter, it came out near black in linear color; B2128: polished blue-gray concrete in 2 m bays (the sidewalk slabs read as black boards)
            { "t_reefrock", new Spec(Tex + "town_coral_diff.jpg", Tex + "town_coral_nor.jpg", C(0.44f, 0.40f, 0.36f), 0.1f) },  // live rock, a little rosy
            { "t_reefsand", new Spec(Tex + "town_reefsand_diff.jpg", null, Color.white, 0.08f) },
            { "t_bone", new Spec(null, null, C(0.79f, 0.71f, 0.56f), 0.2f) },  // whale bone and the dinosaur, old ivory (B2169: it read as white plastic)
            { "t_coral_pink", new Spec(Tex + "town_coral_diff.jpg", Tex + "town_coral_nor.jpg", C(0.78f, 0.50f, 0.48f), 0.2f) },
            { "t_coral_green", new Spec(Tex + "town_coral_diff.jpg", Tex + "town_coral_nor.jpg", C(0.42f, 0.50f, 0.32f), 0.2f) },
            { "t_coral_tan", new Spec(Tex + "town_coral_diff.jpg", Tex + "town_coral_nor.jpg", C(0.70f, 0.57f, 0.42f), 0.2f) },
            { "t_coral_purple", new Spec(Tex + "town_coral_diff.jpg", Tex + "town_coral_nor.jpg", C(0.47f, 0.36f, 0.52f), 0.2f) },
            { "t_coral_red", new Spec(Tex + "town_coral_diff.jpg", Tex + "town_coral_nor.jpg", C(0.60f, 0.24f, 0.19f), 0.2f) },
            { "t_coral_yellow", new Spec(Tex + "town_coral_diff.jpg", Tex + "town_coral_nor.jpg", C(0.76f, 0.63f, 0.31f), 0.2f) },
            { "t_litglass_blue", new Spec(null, null, C(0.16f, 0.25f, 0.62f), 0.5f) },
            { "t_litglass_red", new Spec(null, null, C(0.66f, 0.13f, 0.13f), 0.5f) },
            { "t_litglass_gold", new Spec(null, null, C(0.86f, 0.62f, 0.22f), 0.5f) },
            { "t_litglass_green", new Spec(null, null, C(0.20f, 0.46f, 0.26f), 0.5f) },
            // B1535: a mown lawn and its darker mowing stripe, from Tools/world/make_lawn.py
            { "t_lawn", new Spec(Tex + "town_lawn_diff.jpg", null, C(1f, 1f, 1f), 0.03f) },
            // The wine cellar's hill (B2165): the world lawn's ground and grass. Rider.Seasons knows both by the start of their names.
            { "Garden_Lawn_turf", new Spec("Assets/World/Art/Textures/world_grass_diff.png", null, Color.white, 0.04f) },
            { "weeds_dry_turf", new Spec(RanchTex + "ground_tuft_atlas.png", null, Color.white, 0f) },
            { "t_lawn_dark", new Spec(Tex + "town_lawn_diff.jpg", null, C(0.80f, 0.84f, 0.80f), 0.03f) },
            { "t_savanna", new Spec(Tex + "town_savanna_diff.jpg", null, C(1f, 1f, 1f), 0.03f) },   // B1545: sun-dried grass of the zoo's big yards
            { "t_beam_dark", new Spec(Tex + "town_wood_diff.jpg", Tex + "town_wood_nor.jpg", C(0.58f, 0.49f, 0.42f), 0.1f) },   // B1512: oiled old timber
            // B1512: lantern paper and lit paper windows of the Lantern District, drawn unlit so they glow
            { "t_litglass_paper", new Spec(null, null, C(1f, 0.76f, 0.42f), 0.1f) },
            { "t_litglass_amber", new Spec(null, null, C(0.94f, 0.55f, 0.22f), 0.1f) },
            { "t_litglass_lantern", new Spec(null, null, C(0.93f, 0.34f, 0.16f), 0.1f) },
            { "t_litglass_ember", new Spec(null, null, C(0.74f, 0.18f, 0.09f), 0.1f) },
            { "t_litglass_window", new Spec(null, null, C(0.98f, 0.8f, 0.52f), 0.1f) },
            { "t_litglass_pale", new Spec(null, null, C(0.86f, 0.82f, 0.68f), 0.5f) },
            { "t_stained", new Spec(Tex + "stained_glass.png", null, C(1f, 0.97f, 0.9f), 0.35f, 0f, 1.15f) },   // Hillside Chapel leaded glass, brighter than the wall around it: lit from outside (B1021, B2435)
            { "t_wool_gray", new Spec(Tex + "town_carpet_weave_diff.png", null, C(0.52f, 0.50f, 0.46f), 0.03f) },   // knitted wool: the pickers' socks (B2444)
            { "t_rune_worn", new Spec(Tex + "rock_boulder_dry_diff.jpg", null, C(0.34f, 0.33f, 0.31f), 0.03f) },   // words cut in the churchyard's stones, in their own shade (B2445)
            { "t_hoop", new Spec(Tex + "town_iron_diff.jpg", null, C(1.0f, 0.90f, 0.80f), 0.06f) },     // barrel hoops and cellar fittings: dull, a little rusty, no sky shine indoors (B2437)
            { "t_hose", new Spec(null, null, C(0.13f, 0.20f, 0.14f), 0.2f) },                      // the winery's rubber hose (B2437)
            { "t_stable_red", new Spec(RanchTex + "br_wool_red_diff.jpg", RanchTex + "br_wool_red_nor.jpg", Color.white, 0.04f) },   // folded wool blankets on the city stall fronts (B1984)
            { "t_stable_navy", new Spec(RanchTex + "br_wool_navy_diff.jpg", RanchTex + "br_wool_navy_nor.jpg", Color.white, 0.04f) },
            { "t_sack", new Spec(Tex + "sail_cloth_diff.jpg", null, C(0.74f, 0.71f, 0.63f), 0.04f) },   // filled cloth sacks (B2437)
            { "t_lead", new Spec(null, null, C(0.36f, 0.37f, 0.38f), 0.15f) },                     // lead rolls on the chapel spire's hips (B2435)
            { "t_lichen_rust", new Spec(Tex + "rock_boulder_dry_diff.jpg", null, C(1.22f, 0.92f, 0.50f), 0.04f) },   // orange lichen on the Standing Stones (B2436)
            { "t_moss", new Spec(Tex + "town_moss_diff.jpg", null, Color.white, 0.04f) },         // moss on headstones, logs and the wet rock at the falls (B1021; a real picture, B1984, make_moss.py)
            { "t_lichen", new Spec(Tex + "rock_boulder_dry_diff.jpg", null, C(1.28f, 1.30f, 0.95f), 0.04f) },                  // pale lichen spots on them
            // Build 3748 (world-ridge-vineyard-over, both looks): the vine block drew as one near-black slab, under half as
            // light as the lawn beside it (41, 59, 30 against 120, 146, 71). Leaves and the hedge inside are 1.4 times
            // lighter, the sunlit yellow-green of vine leaves; World.VineSeasons takes it back out of its spring tint.
            { "t_vineleaf", new Spec(Tex + "vine_leaf_atlas.png", null, C(1.14f, 1.14f, 0.86f), 0.12f) },          // Ridge Vineyard leaf cards (cut out, two-sided)
            { "t_shrubleaf", new Spec(Tex + "vine_leaf_atlas.png", null, C(0.95f, 1.05f, 0.85f), 0.1f) },          // the evergreen shrubs by Willowmere's houses (B1984): the same leaf sheet, a darker green that stays all year
            { "t_shrubcore", new Spec(null, null, C(0.18f, 0.28f, 0.12f), 0.05f) },                  // the dark inside them
            { "t_vineleaf_grape", new Spec(Tex + "vine_leaf_grape_atlas.png", null, C(1.14f, 1.14f, 0.86f), 0.12f) },          // the vine rows: real five-lobed grape leaves (B2452, Tools/world/grape_leaves.py); the creepers and bushes keep the sheet above
            { "t_vinebunch", new Spec(Tex + "vine_bunch_atlas.png", null, C(0.86f, 0.84f, 0.88f), 0.25f) },           // bunches of grapes on the rows, cut out (B2452)
            { "t_ridgebloom", new Spec(Tex + "ridge_bloom_atlas.png", null, C(1f, 1f, 1f), 0.10f) },           // the lavender field and the roses at the ends of the vine rows, cut out (B2560, Tools/world/make_bloom_sheet.py)
            { "t_vinefall", new Spec(Tex + "vine_leaf_fall_ground_atlas.png", null, C(0.80f, 0.72f, 0.60f), 0.05f) },      // fallen leaves in the alleys: cut out, shown only in fall (World.VineSeasons)
            { "t_vinealley", new Spec(Tex + "vine_alley_atlas.png", null, C(1f, 1f, 1f), 0.03f) },     // the alley between two vine rows: wheel rut and mowed strip, cut out (Tools/world/vine_alley.py)
            { "t_vinecore", new Spec(null, null, C(0.21f, 0.40f, 0.14f), 0.08f) },                  // the dark hedge inside them
            { "t_vinecore_far", new Spec(null, null, C(0.33f, 0.45f, 0.15f), 0.08f) },              // and in the rows' far copies, where it stands for most of the leaves: the field drew as a dark slab from the air (B2433)
            { "t_grape", new Spec(null, null, C(0.27f, 0.14f, 0.33f), 0.4f) },                    // Ridge Vineyard bunches (B1021)
            { "t_vinegrape", new Spec(null, null, C(0.21f, 0.125f, 0.235f), 0.3f) },               // the same on the vine: only there in summer and fall (B1685)
            { "t_sunflower", new Spec(Tex + "town_sunflower_diff.png", null, C(1f, 1f, 1f), 0.10f) },       // Sunflower Fields, whole plants on one picture (B1984, Tools/world/make_sunflower_sheet.py)
            { "t_sunleaf", new Spec(null, null, C(0.33f, 0.46f, 0.20f), 0.10f) },                 // Sunflower Fields stems and leaves (B1984)
            { "t_petal", new Spec(null, null, C(0.93f, 0.70f, 0.08f), 0.15f) },                   // Sunflower Fields petals (B1116)
            { "t_seedhead", new Spec(Tex + "town_seedhead_diff.jpg", null, Color.white, 0.05f) },      // the velvet heads of the cattails (B1984, Tools/world/make_seedhead_tex.py)
            { "t_seedcenter", new Spec(null, null, C(0.40f, 0.30f, 0.10f), 0.08f) },              // the paler unripe middle of a seed head (B1984)
            { "b_bison", new Spec(Tex + "town_bison_diff.jpg", Tex + "town_bison_nor.jpg", Color.white, 0.0f) },   // the Bison Ranch herd (B1117): its own painted fur, tan wool in front, near-black head and legs (B1984, Tools/world/bison_fur.py)
            { "b_bisonfur", new Spec(Tex + "bisonfur_atlas.png", null, Color.white, 0.0f) },   // the woolly tufts of its cape
            // the exhibit on how this game was made, in the Observation Tower (B1717, Tools/world/build_exhibit.py)
            { "x_wall", new Spec(Tex + "town_plaster_diff.jpg", Tex + "town_plaster_nor.jpg", C(0.20f, 0.33f, 0.36f), 0.05f) },
            { "x_clay", new Spec(null, null, C(0.74f, 0.72f, 0.69f), 0.12f) },
            { "x_wire", new Spec(null, null, C(0.13f, 0.17f, 0.22f), 0.2f) },
            { "x_bone", new Spec(null, null, C(0.86f, 0.80f, 0.66f), 0.2f) },
            { "x_relief", new Spec("Assets/World/Art/Textures/world_map.jpg", null, Color.white, 0.05f) },
            { "x_coat", new Spec(RanchTex + "horse_coat_diff.jpg", RanchTex + "horse_coat_nor.jpg", Color.white, 0.18f) },
            { "x_coatswatch", new Spec(RanchTex + "horse_coat_diff.jpg", RanchTex + "horse_coat_nor.jpg", Color.white, 0.18f) },
            { "x_hair", new Spec(RanchTex + "horse_hair_cut.png", null, Color.white, 0.08f) },
            // the saddle shops' saddles (B2425): the leather, quilting and woven blanket the horses wear
            { "x_hide", new Spec(RanchTex + "tack_saddle_diff.jpg", null, Color.white, 0.34f) },
            { "x_hidetan", new Spec(RanchTex + "tack_saddle_diff.jpg", null, C(1.55f, 1.6f, 1.6f), 0.3f) },
            { "x_hideblack", new Spec(RanchTex + "tack_saddle_diff.jpg", null, C(0.36f, 0.46f, 0.62f), 0.36f) },
            { "x_quilt", new Spec(RanchTex + "tack_quilt_diff.png", RanchTex + "tack_quilt_nor.png", Color.white, 0.05f) },
            { "x_quiltblue", new Spec(RanchTex + "tack_quilt_diff.png", RanchTex + "tack_quilt_nor.png", C(0.17f, 0.26f, 0.42f), 0.05f) },
            { "x_quiltred", new Spec(RanchTex + "tack_quilt_diff.png", RanchTex + "tack_quilt_nor.png", C(0.47f, 0.16f, 0.17f), 0.05f) },
            { "x_quiltgreen", new Spec(RanchTex + "tack_quilt_diff.png", RanchTex + "tack_quilt_nor.png", C(0.18f, 0.32f, 0.22f), 0.05f) },
            { "x_blanket", new Spec(RanchTex + "tack_blanket_diff.png", RanchTex + "tack_blanket_nor.png", Color.white, 0.03f) },
            { "x_tack", new Spec(RanchTex + "horse_tack_diff.jpg", RanchTex + "horse_tack_nor.jpg", Color.white, 0.25f) },
            { "x_shoe", new Spec(RanchTex + "horse_shoe_diff.jpg", null, Color.white, 0.4f) },
            { "x_eye", new Spec(null, null, C(0.06f, 0.045f, 0.035f), 0.85f) },
            { "x_grass", new Spec("Assets/World/Art/Textures/world_grass_diff.png", null, Color.white, 0.04f) },
            { "x_sand", new Spec("Assets/World/Art/Textures/world_sand_diff.png", "Assets/World/Art/Textures/world_sand_nor.jpg", Color.white, 0.04f) },
            { "x_snow", new Spec("Assets/World/Art/Textures/world_snow_diff.png", "Assets/World/Art/Textures/world_snow_nor.jpg", Color.white, 0.1f) },
            { "x_rock", new Spec("Assets/World/Art/Textures/world_rock_diff.png", "Assets/World/Art/Textures/world_rock_nor.jpg", Color.white, 0.06f) },
            { "x_redrock", new Spec("Assets/World/Art/Textures/world_redrock_diff.png", null, Color.white, 0.05f) },
            { "b_zebra", new Spec(Tex + "zebra_coat_diff.jpg", null, C(1f, 1f, 1f), 0.04f) },      // the City Zoo's animals (B1545)
            { "b_slate", new Spec(null, null, C(0.09f, 0.10f, 0.13f), 0.18f) },
            { "b_feather", new Spec(null, null, C(0.90f, 0.88f, 0.83f), 0.10f) },
            { "b_flamingo", new Spec(null, null, C(0.94f, 0.55f, 0.50f), 0.08f) },
            { "b_flamingo_deep", new Spec(null, null, C(0.88f, 0.36f, 0.33f), 0.08f) },
            { "b_macaw_red", new Spec(null, null, C(0.74f, 0.08f, 0.07f), 0.12f) },
            { "b_macaw_blue", new Spec(null, null, C(0.07f, 0.25f, 0.62f), 0.14f) },
            { "b_macaw_gold", new Spec(null, null, C(0.95f, 0.66f, 0.10f), 0.12f) },
            { "b_horn", new Spec(null, null, C(0.085f, 0.078f, 0.07f), 0.35f) },
            { "b_bisonhair", new Spec(RanchTex + "horse_hair_cut.png", null, C(0.34f, 0.26f, 0.19f), 0.05f) },   // the zebra's tail
            { "c_dark", new Spec(null, null, C(0.012f, 0.012f, 0.014f), 0f) },
            { "m_gem", new Spec(null, null, C(0.86f, 0.16f, 0.5f), 0.85f, 0f, 1.4f) },
            { "cave_floor", new Spec(Tex + "cave_floor_diff.jpg", Tex + "cave_floor_nor.jpg", C(0.92f, 0.82f, 0.69f), 0.05f) },
            { "cave_wall", new Spec(Tex + "cave_rock_diff.jpg", Tex + "cave_wall_nor.jpg", C(0.84f, 0.80f, 0.75f), 0.08f) },
            { "cave_drip", new Spec(Tex + "town_dripstone_diff.jpg", Tex + "town_dripstone_nor.jpg", C(0.86f, 0.82f, 0.77f), 0.16f) },     // columns, stalagmites and stalactites (Tools/world/make_dripstone.py, B1984): the walls' beds drew rings around them
            { "quarry_floor", new Spec(Tex + "cave_floor_diff.jpg", Tex + "cave_floor_nor.jpg", C(0.92f, 0.92f, 0.92f), 0.05f) },     // the Old Quarry's gallery (B1679): paler stone
            { "quarry_top", new Spec("Assets/World/Art/Textures/world_rock_diff.png", "Assets/World/Art/Textures/world_rock_nor.jpg", C(1f, 1f, 1f), 0.05f) },   // the bench over its gallery: the same rock as the ground beside it (B1984)
            { "quarry_wall", new Spec(Tex + "quarry_wall_diff.jpg", Tex + "cave_wall_nor.jpg", C(0.96f, 0.95f, 0.92f), 0.06f) },   // its own repeating rock picture (B1923): rock_face_01 is a scan's sheet of pieces and smeared on every face
            { "desert_wall", new Spec(Tex + "quarry_wall_diff.jpg", Tex + "cave_wall_nor.jpg", C(0.99f, 0.85f, 0.69f), 0.05f) },   // the Canyon Cave's mouth: the same beds as tan sandstone, like the hill it opens in (B1984: gray in the sand)
            { "t_quarryface", new Spec(Tex + "town_quarry_diff.jpg", Tex + "town_quarry_nor.jpg", C(1f, 1f, 1f), 0.05f) },   // the benches' cut faces (make_quarry_face.py, B1984)
            { "t_quarryface_new", new Spec(Tex + "town_quarry_diff.jpg", Tex + "town_quarry_nor.jpg", C(1.05f, 1.035f, 1.0f), 0.05f) },   // cut lately, deep in the pit
            { "t_quarryface_gray", new Spec(Tex + "town_quarry_diff.jpg", Tex + "town_quarry_nor.jpg", C(0.91f, 0.915f, 0.895f), 0.05f) },   // long in the weather, high on the wall
            { "t_quarryface_old", new Spec(Tex + "town_quarry_old_diff.jpg", Tex + "town_quarry_nor.jpg", C(1f, 1f, 1f), 0.05f) },   // faces cut long ago, stained by the weather
            { "t_quarrytop", new Spec(Tex + "town_quarry_top_diff.jpg", "Assets/World/Art/Textures/world_rock_nor.jpg", C(1f, 1f, 1f), 0.05f) },   // the blocks' tops: the floors' dust and chips (WorldQuarryStone), so no slab stands out of the ground
            { "t_sawn", new Spec(Tex + "rock_boulder_dry_diff.jpg", Tex + "rock_boulder_dry_nor.jpg", C(1.05f, 1.09f, 1.12f), 0.05f) },          // sawn blocks: the quarry's own stone (B1984; a small painted picture drew them as flat green slabs)
            { "t_sawn_old", new Spec(Tex + "rock_boulder_dry_diff.jpg", Tex + "rock_boulder_dry_nor.jpg", C(0.91f, 0.945f, 0.95f), 0.05f) },
            { "quarry_loose", new Spec(Tex + "rock_boulder_dry_diff.jpg", Tex + "rock_boulder_dry_nor.jpg", C(0.98f, 1.02f, 1.04f), 0.05f) },    // waste rock by the faces (B2333), the gray of WorldQuarryStone
            { "cave_water", new Spec(null, null, C(0.17f, 0.25f, 0.28f), 0.9f) },              // every cave pool and its wet brim: one material, the World/CaveWater shader (B1924)
            { "rock_face", new Spec(Tex + "quarry_wall_diff.jpg", Tex + "cave_wall_nor.jpg", C(0.78f, 0.79f, 0.80f), 0.05f) },   // the cave mouths' gray bedded rock, as gray as the hillside around it (B1984)
            { "t_redrock", new Spec(Tex + "red_sandstone_diff.jpg", Tex + "cave_wall_nor.jpg", C(0.96f, 0.96f, 0.96f), 0.05f) },   // red sandstone in level beds (Tools/world/make_red_sandstone.py, B1984): a picture that repeats; rock_face_01 is a scan's sheet of pieces and drew stripes
            { "t_redrock_bed", new Spec(Tex + "red_sandstone_diff.jpg", Tex + "cave_wall_nor.jpg", C(1f, 1f, 1f), 0.05f) },
            { "t_ice", new Spec(null, null, C(0.68f, 0.82f, 0.92f), 0.88f) },
            { "t_ice_clear", new Spec(null, null, C(0.36f, 0.55f, 0.70f), 0.92f) },                                            // windows of clear dark ice where the wind swept the lake bare (B1984)                                                  // the frozen lake (B750)
            // The Frozen Lake's ice (B1984): one picture of the whole lake, 200 m across (Tools/world/make_lake_ice.py),
            // with its shine from lake_ice_mask.png (set up in Mat()): clear ice like glass, snow matte.
            { "t_lake_ice", new Spec(Tex + "lake_ice_diff.jpg", null, Color.white, 1f) },
            // The plain city buildings' walls (B2117, Tools/world/facade_relief.py): windows set back in the wall, with the shine of
            // glass, frame and wall apart in city_facade_*_mask.png (set up in Mat()).
            { "c_fac_brick", new Spec(Tex + "city_facade_brick.jpg", Tex + "city_facade_brick_nor.jpg", Color.white, 1f) },
            { "c_shopinside", new Spec(Tex + "city_shops.jpg", null, Color.white, 0.1f, 0f, 0.3f) },   // the lit shop behind the plain city buildings' windows (B2088); the glow follows the picture
            { "c_fac_concrete", new Spec(Tex + "city_facade_concrete.jpg", Tex + "city_facade_concrete_nor.jpg", Color.white, 1f) },
            { "c_fac_tile", new Spec(Tex + "city_facade_tile.jpg", Tex + "city_facade_tile_nor.jpg", Color.white, 1f) },
            { "c_fac_glass", new Spec(Tex + "city_facade_glass.jpg", Tex + "city_facade_glass_nor.jpg", Color.white, 1f, 0.1f) },
            { "c_fac_brown", new Spec(Tex + "city_facade_brown.jpg", Tex + "city_facade_brick_nor.jpg", Color.white, 1f) },   // B2192: c_fac_brick on the tall brick buildings
            { "c_fac_mirror", new Spec(Tex + "city_facade_mirror.jpg", Tex + "city_facade_mirror_nor.jpg", Color.white, 1f, 0.1f) },   // B2191: c_fac_glass on the plain glass towers, whose coated panes mirror the sky
            { "c_asphalt", new Spec(Tex + "city_asphalt_diff.jpg", Tex + "city_asphalt_nor.jpg", C(0.8f, 0.8f, 0.82f), 0.12f) },
            { "c_patch", new Spec(Tex + "city_asphalt_diff.jpg", Tex + "city_asphalt_nor.jpg", C(0.52f, 0.52f, 0.55f), 0.16f) },   // patched asphalt (B521)
            { "c_pave", new Spec(Tex + "city_pave_diff.jpg", Tex + "city_pave_nor.jpg", Color.white, 0.1f) },
            { "c_concrete", new Spec(Tex + "city_concrete_diff.jpg", Tex + "city_concrete_nor.jpg", C(0.8f, 0.8f, 0.8f), 0.1f) },
            { "t_concrete_wall", new Spec(Tex + "city_concrete_diff.jpg", Tex + "city_concrete_nor.jpg", C(1.24f, 1.25f, 1.36f), 0.1f) },   // B2469: the landmarks' parapets, ramps and steps: clean gray; the street concrete above reads near black and green on a big wall
            { "c_curb", new Spec(Tex + "city_curb_diff.jpg", Tex + "city_curb_nor.jpg", Color.white, 0.08f) },   // B2154: c_concrete on the city's ground blocks
            { "c_setts", new Spec(Tex + "city_setts_diff.jpg", Tex + "city_setts_nor.jpg", Color.white, 0.1f) },   // B2237: t_cobble on the city's ground blocks, cut granite along the curb
            { "c_court", new Spec(Tex + "city_court_diff.jpg", Tex + "city_court_nor.jpg", Color.white, 0.1f) },   // B2173: the brick paving inside the blocks, behind the sidewalk
            { "c_stone", new Spec(Tex + "city_stone_diff.jpg", Tex + "city_stone_nor.jpg", Color.white, 0.12f) },   // B2187: c_concrete on the city's plain buildings
            { "c_awning", new Spec(Tex + "city_awning_diff.jpg", null, Color.white, 0.04f) },   // B2179: the city shops' canvas awnings
            { "c_line", new Spec(Tex + "city_line_diff.jpg", null, Color.white, 0.1f) },   // B2172: the streets' yellow center lines, worn (t_paint_yellow on the city's ground blocks)
            { "c_concrete_worn", new Spec(Tex + "city_concrete_worn_diff.jpg", Tex + "city_concrete_nor.jpg", C(0.8f, 0.8f, 0.8f), 0.08f) },
            { "t_concrete_worn", new Spec(Tex + "city_concrete_worn_diff.jpg", Tex + "city_concrete_nor.jpg", C(1.16f, 1.17f, 1.26f), 0.08f) },   // B2469: the stadium's piers, weathered gray and not black green
            { "c_plinth", new Spec(Tex + "city_concrete_worn_diff.jpg", Tex + "city_concrete_nor.jpg", C(0.5f, 0.48f, 0.46f), 0.08f) },   // B1093
            { "c_roof", new Spec(Tex + "city_roof_diff.jpg", Tex + "city_roof_nor.jpg", Color.white, 0.08f) },   // B2188: rolled tar roofing with seams
        };

        static readonly Dictionary<string, Material> Mats = new Dictionary<string, Material>();
        static readonly Dictionary<string, GameObject> Prefabs = new Dictionary<string, GameObject>();
        static readonly Dictionary<string, Mesh> SignMeshes = new Dictionary<string, Mesh>();
        static readonly Dictionary<string, float[]> ModelBoxes = new Dictionary<string, float[]>();
        [Serializable] class BoxSet { public string m; public float[] b; }
        [Serializable] class BoxFile { public BoxSet[] models; }
        // B603: shop buildings differ in depth (build_town_art writes shop_rooms.json); the front wall stays at local
        // z = +5 and the back wall moves, so the lamps over the tables sit at the middle of each room.
        [Serializable] class RoomSet { public string m; public float w; public float d; public float[] keeper; }
        [Serializable] class RoomFile { public RoomSet[] shops; }
        static readonly Dictionary<string, float> ShopDepth = new Dictionary<string, float>();
        static readonly Dictionary<string, float> ShopWidth = new Dictionary<string, float>();   // B1090: city stores are wider
        // Lamps inside walk-in landmarks (interiors thread): landmarks.json "lampsFlat" = x, y, z, intensity, range per lamp,
        // in the model's Unity local coordinates.
        static readonly Dictionary<string, float[]> ModelLamps = new Dictionary<string, float[]>();
        static readonly HashSet<string> PanelLit = new HashSet<string>               // halls lit by white ceiling panels (B2182)
        {
            "LmHospital", "LmPolice", "LM_DeptStore", "LmMall", "LmScience", "LM_SportsCenter", "LM_ParkingGarage", "LM_PostOffice", "LmConvention",
            "LM_TVTower", "LmFire", "LM_GlassTower", "LmBusDepot", "LM_Aquarium", "LM_CityPool",
        };
        static readonly HashSet<string> ShadowLampModels = new HashSet<string>();    // halls whose first lamp casts shadows (B1038)
        // B1427: tanks whose fish swim (landmarks.json "swimFlat" = min x, y, z, max x, y, z, count, kind, size per tank)
        static readonly Dictionary<string, float[]> ModelCars = new Dictionary<string, float[]>();
        static readonly Dictionary<string, float[]> ModelSwim = new Dictionary<string, float[]>();
        // B1715: cinema screens (landmarks.json "filmsFlat" = x, y, z of the picture's middle, its width, the hall's min x, min z, max x, max z)
        static readonly Dictionary<string, float[]> ModelFilms = new Dictionary<string, float[]>();
        static readonly Dictionary<string, LmSet> ModelShops = new Dictionary<string, LmSet>();    // B1568: counters that sell inside a landmark
        [Serializable] class LmSet { public string m; public float[] lampsFlat; public bool shadowLamp; public float[] swimFlat; public float[] filmsFlat; public float[] carsFlat; public string[] shopNames; public float[] shopsFlat; public float[] animalsFlat; public float[] treesFlat; public float[] nightFlat; public float[] clearFlat; public float[] poolsFlat, laddersFlat, slideFlat, rinkFlat, rideFlat; public float[] gatesFlat; public float[] doorsFlat; public float[] kitFlat; }
        [Serializable] class LmFile { public LmSet[] landmarks; }

        /// <summary>How far across a river's strip (-1 to 1, 0 in the middle) the water is still at least `deep` meters deep,
        /// going from its middle toward `reach` meters to one side (B1984).</summary>
        static float BankAt(Vector3 c, Vector3 side, float reach, float deep)
        {
            float Depth(float t) { var q = c + side * (reach * t); return c.y - WorldBuilder.GroundAt(q.x, q.z); }
            const int Steps = 24;
            for (int k = 1; k <= Steps; k++)
            {
                if (Depth(k / (float)Steps) >= deep) continue;
                float lo = (k - 1) / (float)Steps, hi = k / (float)Steps;
                for (int b = 0; b < 6; b++) { float m = (lo + hi) * 0.5f; if (Depth(m) >= deep) lo = m; else hi = m; }
                return Mathf.Sign(reach) * hi;
            }
            return Mathf.Sign(reach) * 0.999f;
        }

        /// <summary>The middle of every river, brook and pond about every 5 m (x, water height, z, half width), for the sedge
        /// that WorldGrass grows along their banks (B1984).</summary>
        internal static Vector4[] RiverMiddles()
        {
            string json = Path.GetFullPath(Data + "/props.json");
            var all = new List<Vector4>();
            if (!File.Exists(json)) return all.ToArray();
            foreach (var r in JsonUtility.FromJson<PropFile>(File.ReadAllText(json)).rivers ?? new Lane[0])
                for (int k = 0, last = -1; r.flat != null && k + 3 < r.flat.Length; k += 4)
                {
                    var q = new Vector4(r.flat[k], r.flat[k + 1], r.flat[k + 2], r.flat[k + 3]);
                    bool end = k + 7 >= r.flat.Length;
                    if (last >= 0 && !end && new Vector2(q.x - all[last].x, q.z - all[last].z).magnitude < 5f) continue;
                    last = all.Count;
                    all.Add(q);
                }
            return all.ToArray();
        }

        // Rivers (B677): a ribbon of the sea's own water material laid on the river's surface (x, y, z, half width
        // every few meters from make_world.py), and the same points handed to WorldSea for wading.
        static void BuildRivers(Lane[] rivers, Transform parent, WorldSea sea)
        {
            Material water = null;
            foreach (var g in AssetDatabase.FindAssets("WorldWater t:Material"))
            {
                water = AssetDatabase.LoadAssetAtPath<Material>(AssetDatabase.GUIDToAssetPath(g));
                if (water != null) break;
            }
            if (water == null) Debug.LogWarning("[World] river: WorldWater material missing");
            // B1202: ponds, lakes and rivers get their own copy of the water, which takes its depth from the ribbon
            // (0 at the banks, deepest in the middle) instead of the sea's 9 m-a-texel depth map, and has finer,
            // calmer ripples than the open sea.
            if (water != null)
            {
                var fresh = new Material(water) { name = "WorldFreshWater" };
                fresh.SetFloat("_Fresh", 1f);
                fresh.SetFloat("_Tiling", 0.09f);
                fresh.SetFloat("_Speed", 0.01f);
                fresh.SetFloat("_Glint", 0.9f);
                // A pond over a muddy, weedy bed reads darker and greener than sea shallows over sand.
                fresh.SetColor("_Shallow", new Color(0.36f, 0.34f, 0.22f));
                fresh.SetColor("_Deep", new Color(0.22f, 0.25f, 0.16f));      // B1984: a silty olive, fitted on build 3769's linear stills; the old blue-green read navy
                Directory.CreateDirectory(Gen + "/Materials");
                AssetDatabase.CreateAsset(fresh, Gen + "/Materials/WorldFreshWater.mat");
                water = fresh;
            }
            var pts = new List<Vector4>();
            int n = 0, ponds = 0;
            foreach (var rv in rivers)
            {
                var f = rv.flat;
                int count = f.Length / 4;
                if (count < 2) continue;
                var v = new List<Vector3>();
                var uv = new List<Vector2>();
                var uv2 = new List<Vector3>();
                List<Vector4> sky0 = new List<Vector4>(), sky1 = new List<Vector4>(), bank = new List<Vector4>();      // the treetops and the land around, for the water to mirror
                var tri = new List<int>();
                // A brook or river runs downhill along its strip; a pond, the lake and the canal lie still.
                float along = 0f;
                bool flows = count > 60 && f[1] - f[(count - 1) * 4 + 1] > 0.5f;
                float widest = 0f;
                for (int i = 0; i < count; i++) widest = Mathf.Max(widest, f[i * 4 + 3]);
                int Across = flows ? 9 : Mathf.Clamp(Mathf.RoundToInt(widest / 4f) * 2 + 1, 9, 65);
                for (int i = 0; i < count; i++)
                {
                    var c = new Vector3(f[i * 4], f[i * 4 + 1] + 0.03f, f[i * 4 + 2]);
                    float w = f[i * 4 + 3] + 0.6f;
                    if (i > 0) along += new Vector2(c.x - f[i * 4 - 4], c.z - f[i * 4 - 2]).magnitude;
                    pts.Add(new Vector4(c.x, f[i * 4 + 1], c.z, f[i * 4 + 3]));
                    int a = Mathf.Max(0, i - 1), b = Mathf.Min(count - 1, i + 1);
                    var d = new Vector3(f[b * 4] - f[a * 4], 0f, f[b * 4 + 2] - f[a * 4 + 2]).normalized;
                    var side = new Vector3(-d.z, 0f, d.x);
                    // The strip carries its depth (B1202): deepest in the middle, none at the waterline. The waterline is
                    // where the ground really comes up through the water, so nine points across read the ground under
                    // them (B1686): the strip runs on into the banks, and with a plain bank-middle-bank depth its
                    // straight cut edges showed on the grass.
                    float mid = Mathf.Clamp(0.35f + 0.08f * f[i * 4 + 3], 0.6f, 1.6f);
                    // The nine points stand where the bank is (B1984): one on each waterline, one at 0.2 m and one at 0.4 m
                    // deep. Evenly spread they were 2 m apart on a river, so the water still had half its color where
                    // the bank cut it off, in one hard straight line.
                    // A pond's shore has points and coves now (B1984): on the broad lake, points 27 m apart would fade the
                    // water out far from the bank, so a still strip has one every 4 m.
                    float l0 = BankAt(c, side, -w, 0f), l2 = Mathf.Max(l0, BankAt(c, side, -w, 0.2f)), l4 = Mathf.Max(l2, BankAt(c, side, -w, 0.4f));
                    float r0 = BankAt(c, side, w, 0f), r2 = Mathf.Min(r0, BankAt(c, side, w, 0.2f)), r4 = Mathf.Min(r2, BankAt(c, side, w, 0.4f));
                    Vector4 around = default, behind = default, land = default;
                    if (flows) WorldSkyline.Around(c, out around, out behind, out land);          // the same right across a river
                    var spread = new[] { -1f, l0, l2, l4, (l4 + r4) * 0.5f, r4, r2, r0, 1f };
                    for (int a1 = 0; a1 < Across; a1++)
                    {
                        float o = flows ? spread[a1] : a1 * 2f / (Across - 1) - 1f;      // a pond keeps its broad soft shallows
                        var q = c + side * (w * o);
                        float deep = c.y - WorldBuilder.GroundAt(q.x, q.z);
                        v.Add(q);
                        uv.Add(new Vector2(mid * Mathf.Clamp(deep / 0.4f, 0f, 1f) * (1f - 0.35f * o * o), flows ? 1f + along : 0f));
                        uv2.Add(new Vector3(w * o, w, deep));        // y: half width, for how calm the water lies; z: meters to the bed, for the white water at a ford
                        if (!flows) WorldSkyline.Around(q, out around, out behind, out land);
                        sky0.Add(around);
                        sky1.Add(behind);
                        bank.Add(land);
                    }
                    if (i > 0)
                        for (int a1 = 0; a1 < Across - 1; a1++)
                        {
                            int k = Across * i + a1, p = k - Across;
                            tri.AddRange(new[] { p, p + 1, k, k, p + 1, k + 1 });
                        }
                }
                var mesh = new Mesh { name = "River" + n };
                if (v.Count > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
                mesh.SetVertices(v);
                mesh.SetUVs(0, uv);
                mesh.SetUVs(1, uv2);
                mesh.SetUVs(2, sky0);
                mesh.SetUVs(3, sky1);
                mesh.SetUVs(4, bank);
                mesh.SetTriangles(tri, 0);
                mesh.RecalculateNormals();
                var nrm = new Vector3[v.Count];
                for (int i = 0; i < nrm.Length; i++) nrm[i] = Vector3.up;      // flat water, whatever the winding
                mesh.normals = nrm;
                mesh.RecalculateBounds();
                Directory.CreateDirectory("Assets/World/Generated");
                AssetDatabase.CreateAsset(mesh, "Assets/World/Generated/River" + n + ".asset");
                var go = new GameObject("River " + n);
                go.transform.SetParent(parent, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = water;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                mr.receiveShadows = false;
                // Water mirrors the sky only (B1984). A river runs for a mile, so its box takes in the ranch house, whose own
                // dark indoor reflection picture was then used along the whole river, and it read as a black strip.
                mr.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
                // Ponds and lakes freeze in winter (B759); brooks and rivers keep running. A pond's ribbon is short and
                // wide; the oasis and the canyon pools in the warm south-west and south stay open.
                float maxW = 0f;
                for (int i = 0; i < count; i++) maxW = Mathf.Max(maxW, f[i * 4 + 3]);
                bool warm = (f[0] < -2200f && f[2] < -2200f) || f[2] < -3300f;
                if (count < 60 && maxW >= 9f && !warm)
                {
                    var wi = go.AddComponent<WorldIce>();
                    wi.water = water;
                    wi.ice = Mat("t_ice");
                    ponds++;
                }
                n++;
            }
            WorldSkyline.Clear();
            sea.river = pts.ToArray();
            // The water lilies die back under the ice: each pond hides its own while it is frozen (B1984).
            var lilies = parent.root.GetComponentsInChildren<MeshRenderer>(true).Where(r => r.name.StartsWith("LilyPads") || (r.transform.parent != null && r.transform.parent.name.StartsWith("LilyPads"))).ToArray();
            foreach (var wi in parent.GetComponentsInChildren<WorldIce>(true))
            {
                var over = wi.GetComponent<MeshRenderer>().bounds;
                wi.lilies = lilies.Where(r => Mathf.Abs(r.transform.position.x - over.center.x) < over.extents.x + 3f && Mathf.Abs(r.transform.position.z - over.center.z) < over.extents.z + 3f).ToArray();
            }
            Debug.Log($"[World] ponds that freeze in winter: {ponds}");
            Debug.Log($"[World] rivers: {n}, {pts.Count} points");
        }

        public static void Build(Transform holder, Terrain ranchTerrain)
        {
            Mats.Clear();
            Prefabs.Clear();
            SignMeshes.Clear();
            string json = Path.GetFullPath(Data + "/props.json");
            if (!File.Exists(json)) { Debug.LogWarning("[World] no props.json, town and farms left out"); return; }
            var file = JsonUtility.FromJson<PropFile>(File.ReadAllText(json));
            if (!AssetDatabase.IsValidFolder(Gen + "/Meshes")) AssetDatabase.CreateFolder(Gen, "Meshes");
            ModelBoxes.Clear();
            ShopFrames.Clear();
            string boxJson = Path.GetFullPath(Data + "/colliders.json");
            if (File.Exists(boxJson))
                foreach (var set in JsonUtility.FromJson<BoxFile>(File.ReadAllText(boxJson)).models ?? new BoxSet[0])
                    ModelBoxes[set.m] = set.b;
            ShopDepth.Clear();
            ShopWidth.Clear();
            string roomJson = Path.GetFullPath(Data + "/shop_rooms.json");
            if (File.Exists(roomJson))
                foreach (var room in JsonUtility.FromJson<RoomFile>(File.ReadAllText(roomJson)).shops ?? new RoomSet[0])
                { ShopDepth[room.m] = room.d; ShopWidth[room.m] = room.w; }

            LoadSeats(true);
            ModelLamps.Clear();
            ModelGates.Clear();
            ModelKits.Clear();
            ModelDoors.Clear();
            ShadowLampModels.Clear();
            ModelSwim.Clear();
            ModelFilms.Clear();
            ModelCars.Clear();
            ModelAnimals.Clear();
            ModelWater.Clear();
            ModelRides.Clear();
            string lmJson = Path.GetFullPath(Data + "/landmarks.json");
            if (File.Exists(lmJson))
                foreach (var lm in JsonUtility.FromJson<LmFile>(File.ReadAllText(lmJson)).landmarks ?? new LmSet[0])
                {
                    if (lm.lampsFlat != null && lm.lampsFlat.Length >= 5) ModelLamps[lm.m] = lm.lampsFlat;
                    if (lm.gatesFlat != null && lm.gatesFlat.Length >= 8) ModelGates[lm.m] = lm.gatesFlat;     // B2018
                    if (lm.kitFlat != null && lm.kitFlat.Length >= 6) ModelKits[lm.m] = lm.kitFlat;            // B1984
                    if (lm.doorsFlat != null && lm.doorsFlat.Length >= 7) ModelDoors[lm.m] = lm.doorsFlat;     // B2022
                    if (lm.shadowLamp) ShadowLampModels.Add(lm.m);
                    if (lm.filmsFlat != null && lm.filmsFlat.Length >= 8) ModelFilms[lm.m] = lm.filmsFlat;
                    if (lm.swimFlat != null && lm.swimFlat.Length >= 9) ModelSwim[lm.m] = lm.swimFlat;
                    if (lm.shopNames != null && lm.shopNames.Length > 0 && lm.shopsFlat != null) ModelShops[lm.m] = lm;
                    if (lm.carsFlat != null && lm.carsFlat.Length >= 5) ModelCars[lm.m] = lm.carsFlat;
                    if (lm.animalsFlat != null && lm.animalsFlat.Length >= 6) ModelAnimals[lm.m] = lm.animalsFlat;
                    if (lm.rideFlat != null && lm.rideFlat.Length > 15) ModelRides[lm.m] = lm.rideFlat;
                    if (lm.poolsFlat != null && lm.poolsFlat.Length > 0 || lm.rinkFlat != null && lm.rinkFlat.Length > 0) ModelWater[lm.m] = lm;
                }

            var parent = new GameObject("Places").transform;
            parent.SetParent(holder, false);
            int placed = 0, missing = 0;
            leaned = airBefore = airAfter = 0;
            var poolsAt = file.props.Where(q => ModelWater.TryGetValue(q.m, out var w) && w.poolsFlat != null && w.poolsFlat.Length > 0).Select(q => new Vector3(q.x, q.r, q.z)).ToList();
            foreach (var p in file.props)
            {
                float turn = p.m == "Kelp" ? Stream(p.r) : p.r;
                var prefab = PrefabFor(BlockFor(p.m, p.x, p.z, poolsAt, ref turn));
                if (prefab == null) { missing++; continue; }
                var h = new GameObject(p.m.Replace("ranch:", "")).transform;
                h.SetParent(parent, false);
                h.position = new Vector3(p.x, p.y, p.z);
                h.rotation = Quaternion.Euler(0f, turn, 0f);
                if (p.s != null && p.s.Length == 3) h.localScale = new Vector3(p.s[0], p.s[1], p.s[2]);
                var inst = (GameObject)PrefabUtility.InstantiatePrefab(prefab, h);
                inst.transform.localPosition = Vector3.zero;
                LieOnSlope(h, p.m, prefab);                              // B2519: stones and plants follow the slope
                if (p.c >= 0) ApplySign(inst, p.c);
                if (p.m == "Grandstand") AddStandCrowd(inst, p, file.props);     // B1984: people on the benches at polo and the rodeo
                AddColliders(inst, p.col, p.m);
                if (p.m == "LookoutTower") GuardDeck(h);
                if (p.m == "ClockTower") { GuardDeck(h, 20.25f, 3.6f, 2.8f); TowerDoors(h, holder); }     // B1912
                if (p.m == "ranch:Barn") FitFarmBarn(inst.transform);
                if (p.m == "ranch:House")
                {
                    // Finished, furnished rooms in the neighbors' farmhouses (B1763).
                    try { global::Ranch.EditorTools.RanchSceneBuilder.BuildFarmHouseInside(h); }
                    catch (Exception e) { Debug.LogError("[World] farmhouse rooms failed: " + e); }
                }
                if (p.m == "ranch:Barn" || p.m == "ranch:House") PaintFarm(h, p, file.props);      // B1984: six farms, six paints
                if (p.m.StartsWith("CaveSystem")) LightCave(inst.transform);
                if (p.m == "Bison")
                {
                    // B1117: the skinned bison grazes (WorldGraze); it has no mesh filter for AddColliders, so one
                    // body box keeps riders from passing through it.
                    AddGrazer(inst, new Vector3(1.0f, 1.6f, 2.2f));
                }
                foreach (var r in inst.GetComponentsInChildren<Renderer>(true))
                    if (r.GetComponentInParent<WorldSpin>() == null && r.GetComponentInParent<CampfireFlames>() == null && r.GetComponentInParent<WorldGraze>() == null
                        && r.GetComponentInParent<TankSwimmers>() == null && r.GetComponentInParent<ZooAnimals>() == null && r.GetComponentInParent<CinemaCrowd>(true) == null && !NotSolid(r.transform) && !Moves(r.transform))
                        GameObjectUtility.SetStaticEditorFlags(r.gameObject, StaticEditorFlags.BatchingStatic);
                placed++;
            }

            Debug.Log($"[World] lying with the slope: {leaned} stones and plants; with more than 0.3 m of air under one side: {airBefore} before, {airAfter} now");

            try { PlaceStreetTrees(holder); }
            catch (Exception e) { Debug.LogError("[World] street trees failed: " + e); }

            // Railings that keep people and horses out of the city canal (B1530, WorldTown.Canal.cs).
            try { BuildCanalGuard(file.props, holder, parent); }
            catch (Exception e) { Debug.LogWarning("[World] canal guard failed: " + e); }

            // A hitching rail and a stall for your horse at every place you can stay the night (B1412, WorldTown.Lodging.cs).
            try { PlaceLodgings(parent, file); }
            catch (Exception e) { Debug.LogWarning("[World] lodging rails and stalls failed: " + e); }

            // The Cross Country Course (B1690, WorldTown.CrossCountry.cs).
            try { PlaceCourse(parent); }
            catch (Exception e) { Debug.LogError("[World] Cross Country Course failed: " + e); }

            // Street lamps light up after dark (B756): only their positions and one glow material go into the scene;
            // WorldLamps pools a few lights and glow quads on the lamps near the camera.
            var lampAt = file.props.Where(lp => lp.m == "StreetLamp").Select(lp => new Vector3(lp.x, lp.y, lp.z)).ToArray();
            var headAt = lampAt.Select(_ => 0f).ToArray();          // 0: the street lamp's own height
            LandmarkNightLamps(file.props, ref lampAt, ref headAt);  // and the landmarks' own outdoor lamps (B1552)
            HouseNightLamps(file.props, ref lampAt, ref headAt);     // the lanterns by the doors of the houses (B1663)
            if (lampAt.Length > 0)
            {
                var lampGo = new GameObject("Street Lamps");
                lampGo.transform.SetParent(holder, false);   // not under Places: the memory stream switches those off by distance
                var wl = lampGo.AddComponent<WorldLamps>();
                wl.lamps = lampAt;
                wl.heads = headAt;
                wl.glow = LampGlowMaterial();
                wl.windows = new[] { Mat("t_glass"), Mat("t_winglass"), Mat("t_houseglass") };        // house and shop windows glow warm at night (B759)
                wl.signs = new[] { Mat("t_sign"), Mat("sl_white"), Mat("sl_gold"), Mat("sl_red"), Mat("sl_orange"), Mat("c_shopinside") };   // B1420; the shops behind the city's windows too (B2161: their glow never showed)
                // The city's painted windows (B2116): the sizes are those build_town_art.py facade_textures draws.
                wl.facades = new[] { Mat("c_fac_brick"), Mat("c_fac_concrete"), Mat("c_fac_tile"), Mat("c_fac_glass"), Mat("c_fac_mirror"), Mat("c_fac_brown") };
                wl.facadeWindows = new[] { new Vector4(0.42f, 0.56f, 0.185f, 1f), new Vector4(0.62f, 0.5f, 0.21f, 2f), new Vector4(0.5f, 0.6f, 0.168f, 1f), new Vector4(0.95f, 0.75f, 0f, 0f), new Vector4(0.95f, 0.75f, 0f, 0f), new Vector4(0.42f, 0.56f, 0.185f, 1f) };
                wl.facadeBays = new[] { new Vector4(4f, 4f, 0f, 0f), new Vector4(4f, 4f, 1f, 0f), new Vector4(4f, 4f, 0f, 0f), new Vector4(8f, 4f, 1f, 0f), new Vector4(8f, 4f, 1f, 0f), new Vector4(4f, 4f, 0f, 0f) };
                wl.facadeDim = new[] { 1f, 1f, 1f, 1f, 0.24f, 1f };          // the coated glass is pale so that it mirrors; with no sky in it after dark it is as dark as the other glass
                wl.facadeNight = AssetDatabase.LoadAssetAtPath<Shader>("Assets/World/Art/Night/CityNight.shader");
                if (wl.facadeNight == null) Debug.LogWarning("[World] city night windows FAIL: no CityNight shader");
                Debug.Log($"[World] street lamps that light at night: {lampAt.Length}");
            }

            // Sunrise with horses of mist at the Standing Stones (B1692).
            foreach (var p in file.props)
            {
                if (p.m != "AltarStone") continue;
                var magic = new GameObject("Standing Stones Magic");
                magic.transform.SetParent(holder, false);        // not under Places: the memory stream switches those off by distance
                var sm = magic.AddComponent<StoneMagic>();
                sm.altar = new Vector3(p.x, p.y, p.z);
                sm.carving = Mat("t_rune");
                break;
            }

            // The vineyard's vines turn with the seasons (B1685).
            var vines = holder.gameObject.AddComponent<VineSeasons>();
            vines.leaf = Mat("t_vineleaf");
            vines.core = Mat("t_vinecore");
            vines.coreFar = Mat("t_vinecore_far");
            vines.grape = Mat("t_vinegrape");
            vines.fallen = Mat("t_vinefall");
            vines.grapeLeaf = Mat("t_vineleaf_grape");
            vines.bunch = Mat("t_vinebunch");
            vines.bloom = Mat("t_ridgebloom");
            vines.bloomGreen = AssetDatabase.LoadAssetAtPath<Texture2D>(Tex + "ridge_bloom_green_atlas.png");
            vines.bloomBare = AssetDatabase.LoadAssetAtPath<Texture2D>(Tex + "ridge_bloom_bare_atlas.png");
            if (vines.bloomGreen == null || vines.bloomBare == null) Debug.LogWarning("[World] town texture missing: the lavender's green and bare sheets");
            vines.grapeFall = AssetDatabase.LoadAssetAtPath<Texture2D>(Tex + "vine_leaf_fall_grape_atlas.png");
            vines.fallLeaf = AssetDatabase.LoadAssetAtPath<Texture2D>(Tex + "vine_leaf_fall_atlas.png");

            // Door markers for the shopkeepers (people thread): empty objects in front of each shop, facing out.
            if (file.shops != null)
            {
                var shutDoors = new GameObject("Shut Doors").transform;
                shutDoors.SetParent(holder, false);       // not under Places: the memory stream switches places with anything to draw off by distance
                foreach (var s in file.shops)
                {
                    var d = new GameObject("ShopDoor " + s.name).transform;
                    d.SetParent(parent, false);
                    d.position = new Vector3(s.x, s.y, s.z);
                    d.rotation = Quaternion.Euler(0f, s.face, 0f);
                    var size = d.gameObject.AddComponent<ShopRoom>();        // B1736: closed over its whole floor
                    string model = s.name == "City Horse Market" ? "Shop_Horse" : "Shop_" + s.name.Split('\'')[0];
                    if (ShopWidth.TryGetValue(model, out float wide)) size.width = wide;
                    if (ShopDepth.TryGetValue(model, out float deep)) size.depth = deep;
                    size.shut = ShutDoor(d, shutDoors, out size.door, wide >= 13f);       // the twelve city stores (B1090) are 13.6 m wide or more
                    size.swing = SwingDoor(d, shutDoors);
                }
            }

            // Named markers for the ranch thread's shows: RaceStart, RaceCenter, BarrelStart, Barrel 1-3.
            if (file.markers != null)
            {
                foreach (var mk in file.markers)
                {
                    var d = new GameObject(mk.name).transform;
                    d.SetParent(parent, false);
                    d.position = new Vector3(mk.x, mk.y, mk.z);
                    d.rotation = Quaternion.Euler(0f, mk.face, 0f);
                }
                Debug.Log($"[World] show markers: {file.markers.Length}");
            }

            // The player's map (B197): painted map texture, place names, cloud that clears as the player travels.
            {
                var mapTex = AssetDatabase.LoadAssetAtPath<Texture2D>(Tex.Replace("/Town/", "/") + "world_map.jpg");
                if (mapTex == null) Debug.LogWarning("[World] world_map.jpg not found; the map button will show nothing");
                var wm = holder.gameObject.AddComponent<WorldMap>();
                wm.map = mapTex;
                wm.half = file.half > 0f ? file.half : 3900f;
                wm.places = file.mapPlaces ?? new WorldMap.Place[0];
                // A city landmark is reached at its door, not at its middle (B1250; user, Dec 25: "where is Westgate
                // Mall? couldn't find it from teleport to it"): the search from the middle of a big building can end on
                // a street behind it.
                int doors = 0;
                foreach (var lm in file.landmarks ?? new Door[0])
                    foreach (var pl in wm.places)
                        if (pl != null && lm != null && pl.name == lm.name && (lm.doorX != lm.x || lm.doorZ != lm.z))
                        { pl.door = true; pl.doorX = lm.doorX; pl.doorZ = lm.doorZ; doors++; }
                Debug.Log($"[World] map: {doors} places arrive at their door");
                Debug.Log($"[World] map: {wm.places.Length} places, texture {(mapTex != null ? mapTex.width : 0)} px");
            }

            // Homesteads that take the player in for the night (B406).
            if (file.inns != null && file.inns.Length > 0)
            {
                holder.gameObject.AddComponent<WorldInn>().inns = file.inns;
                Debug.Log($"[World] homesteads with a bed for the night: {file.inns.Length}");
            }

            // Camping wherever you are, far from the ranch (B514).
            var campOut = holder.gameObject.AddComponent<WorldCamp>();
            campOut.tentPrefab = PrefabFor("CampTent");
            campOut.firePrefab = PrefabFor("Campfire");
            Debug.Log($"[World] camping: tent {(campOut.tentPrefab != null ? "ok" : "missing")}, fire {(campOut.firePrefab != null ? "ok" : "missing")}");

            // Who is out in town and in the city follows the clock (B290).
            foreach (var mp in file.mapPlaces ?? new WorldMap.Place[0])
            {
                if (mp.name != "Town" && mp.name != "City") continue;
                var crowd = new GameObject("Crowd " + mp.name).AddComponent<WorldCrowd>();
                crowd.transform.SetParent(holder, false);
                crowd.center = new Vector3(mp.x, 0f, mp.z);
                crowd.radius = mp.name == "City" ? 460f : 70f;
                crowd.nightShare = mp.name == "City" ? 0.17f : 0f;
                Debug.Log($"[World] crowd schedule: {mp.name}");
            }

            try { ProbeShopDoors(); }
            catch (Exception e) { Debug.LogWarning("[World] door probe failed: " + e.Message); }

            // The townsfolk the ranch build placed on the ranch move to their shop doors and the plaza (B158).
            if (file.people != null)
            {
                int moved = 0;
                var all = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsSortMode.None);
                foreach (var who in file.people)
                {
                    var person = all.FirstOrDefault(t => t.name == who.name && t.parent != null && t.parent.name == "People");
                    if (person == null) continue;
                    person.SetPositionAndRotation(new Vector3(who.x, who.y, who.z), Quaternion.Euler(0f, who.face, 0f));
                    moved++;
                }
                Debug.Log($"[World] townsfolk moved into town: {moved} of {file.people.Length}");
            }

            // The sea: depth API for wading and swimming, the underwater look, the mer-city's walkable floor, and an
            // unseen wall around the mer-city so nobody walks off into the open sea bed.
            var seaComp = holder.gameObject.AddComponent<WorldSea>();
            if (file.sea != null && file.sea.r > 0f)
            {
                seaComp.cityCenter = new Vector3(file.sea.x, 0f, file.sea.z);
                seaComp.cityRadius = file.sea.r + 4f;
                var ring = new GameObject("MerCity Bounds").transform;
                ring.SetParent(parent, false);
                const int segs = 36;
                float segLen = 2f * Mathf.PI * file.sea.r / segs + 1f;
                for (int i = 0; i < segs; i++)
                {
                    float a = 2f * Mathf.PI * i / segs;
                    var wall = new GameObject("Wall").transform;
                    wall.SetParent(ring, false);
                    wall.position = new Vector3(file.sea.x + Mathf.Cos(a) * file.sea.r, file.sea.y + 15f, file.sea.z + Mathf.Sin(a) * file.sea.r);
                    wall.rotation = Quaternion.Euler(0f, -a * Mathf.Rad2Deg, 0f);
                    var wc = wall.gameObject.AddComponent<BoxCollider>();
                    wc.size = new Vector3(1f, 34f, segLen);
                }
                // fish circling over the city and over its four sea-floor places (B670)
                var fishGo = new GameObject("MerCity Fish");
                fishGo.transform.SetParent(parent, false);
                var fish = fishGo.AddComponent<WorldFish>();
                fish.material = Mat("m_fish");
                fish.center = new Vector3(file.sea.x, file.sea.y, file.sea.z);
                fish.radius = file.sea.r - 10f;
                var low = new List<Vector3>();
                foreach (var (deg, rad) in new[] { (45f, 80f), (135f, 80f), (225f, 80f), (315f, 88f) })   // make_world.MER_SPOTS
                    low.Add(new Vector3(file.sea.x + rad * Mathf.Cos(deg * Mathf.Deg2Rad), file.sea.y, file.sea.z + rad * Mathf.Sin(deg * Mathf.Deg2Rad)));
                fish.lowSpots = low.ToArray();
                PaintFish(fish);
                AddSeaCityLife(parent, fish.center);
                AddSeaCityCritters(parent, fish.center);
                AddSeaCityGrowth(parent, fish.center);
                AddSeaCityMeadows(parent, fish.center, file.props);
            }
            // The Dark Forest has its own sounds (B676): ravens, a woodpecker and creaking trunks by day, an owl at night.
            if (file.gloom != null)
                foreach (var g in file.gloom)
                    GameSound.AmbientZone.Create("DarkForest", new Vector3(g.x, 0f, g.z), g.r, 90f, 5, holder);
            if (file.rivers != null && file.rivers.Length > 0) BuildRivers(file.rivers, holder, seaComp);      // under the world root, not Places: Places children stream by distance
            if (file.portals != null)
            {
                foreach (var pt in file.portals)
                {
                    var go = new GameObject("Cave Passage");
                    go.transform.SetParent(parent, false);
                    go.transform.position = new Vector3(pt.x, pt.y, pt.z);
                    var trig = go.AddComponent<BoxCollider>();
                    trig.isTrigger = true;
                    trig.size = new Vector3(pt.sx, pt.sy, pt.sz);
                    var portal = go.AddComponent<WorldPortal>();
                    portal.target = new Vector3(pt.tx, pt.ty, pt.tz);
                    portal.targetYaw = pt.yaw;
                }
                Debug.Log($"[World] cave passages: {file.portals.Length}");
            }

            // Keep-clear zones for wild herds (ranch thread calls World.WorldZones.WildOk by reflection).
            var zones = holder.gameObject.AddComponent<WorldZones>();
            if (file.zones != null) zones.places = file.zones.Select(z => new Vector3(z.x, z.r, z.z)).ToArray();
            if (file.roads != null)
            {
                var pts = new List<Vector2>();
                var starts = new List<int>();
                foreach (var rd in file.roads)
                {
                    if (rd.flat == null) continue;
                    starts.Add(pts.Count);
                    for (int i = 0; i + 1 < rd.flat.Length; i += 2) pts.Add(new Vector2(rd.flat[i], rd.flat[i + 1]));
                }
                zones.roadPoints = pts.ToArray();
                zones.roadStarts = starts.ToArray();
            }

            if (ranchTerrain != null && file.lanes != null)
            {
                try { PaintLanes(ranchTerrain, file.lanes); }
                catch (Exception e) { Debug.LogWarning("[World] ranch lanes not painted: " + e); }
            }
            Debug.Log($"[World] places: {placed} props placed, {missing} left out (model missing), {file.signs?.Length ?? 0} sign texts");
        }

        // ------------------------------------------------------------------ materials and prefabs
        /// <summary>Landmarks that are one tall hall inside: their walls don't get the lit rooms, floor over floor, that the other city
        /// walls show after dark (B2116, landmarks thread).</summary>
        static readonly HashSet<string> OneHall = new HashSet<string> { "LM_Aquarium", "LM_ArenaHall", "LM_ConcertHall", "LM_SportsCenter", "LmConvention", "LmGallery", "LmOpera" };

        /// <summary>A city wall's own copy for those halls, which World.WorldLamps doesn't know.</summary>
        static Material HallWall(string key)
        {
            if (Mats.TryGetValue(key + "_hall", out var m)) return m;
            var wall = Mat(key);
            if (wall != null)
            {
                m = new Material(wall) { name = wall.name + "_hall" };
                AssetDatabase.CreateAsset(m, $"{Gen}/Materials/{m.name}.mat");
            }
            return Mats[key + "_hall"] = m;
        }

        public static Material OldWood => Mat("t_wood_old");

        static Material Mat(string key)
        {
            if (Mats.TryGetValue(key, out var cached)) return cached;
            if (!Specs.TryGetValue(key, out var s))
            {
                Debug.LogWarning("[World] no town material spec for '" + key + "'");
                Mats[key] = null;
                return null;
            }
            // B1095: lamp bulbs and ceiling panels draw unlit at their own color. Their URP Lit emission never showed
            // in any Unity still (shop and landmark threads, Dec 23-24): the bulbs read as pale paint. Unlit is lit-looking
            // at any light level; the _EMISSION keyword stays on so the style switch leaves them on this shader.
            // t_hall_ceiling (City Horse Market sale hall): a lit board ceiling drawn unlit at a mid warm white, standing in
            // for the bounce light URP doesn't give a big hall (its Lit emission doesn't show, as above)
            bool glow = key == "lamp_bulb" || key == "lamp_panel" || key == "t_hall_ceiling" || key == "t_acoustic"
                || key == "m_seapane" || key.StartsWith("t_litglass");                     // B1267 cathedral glass, lit from outside
            // t_rune (Standing Stones carvings, B1692): its own shader, because Lit's glow doesn't show, as above
            string look = glow ? "Universal Render Pipeline/Unlit" : key == "t_rune" ? "World/Rune" : key == "m_glow" ? "World/Pearl" : key == "t_glowwash" ? "World/LampWash" : key == "t_lampglow" ? "World/LampGlow" : key == "c_shopglass" ? "CityLife/ShopGlass" : key == "cave_water" ? "World/CaveWater" : key == "t_fallwater" ? "World/FallWater"
                : key == "t_chimneysmoke" ? "World/ChimneySmoke"
                : key == "cave_wall" || key == "cave_floor" || key == "quarry_wall" || key == "desert_wall" || key == "quarry_floor" ? "World/CaveRock" : "Universal Render Pipeline/Lit";
            if (key == "c_shopglass" && (Shader.Find(look) == null || !Shader.Find(look).isSupported))
            {
                Debug.LogWarning("[World] shop glass FAIL: the CityLife/ShopGlass shader did not compile, plain clear glass instead");
                look = "Universal Render Pipeline/Lit";
            }
            var m = new Material(Shader.Find(look) ?? Shader.Find("Universal Render Pipeline/Lit")) { name = "Town_" + key };
            if (key == "Garden_Lawn_turf" || key == "weeds_dry_turf") m.name = key;      // for Rider.Seasons, see the list above
            m.SetColor("_BaseColor", s.tint);
            var t = string.IsNullOrEmpty(s.tex) ? null : AssetDatabase.LoadAssetAtPath<Texture2D>(s.tex);
            if (t != null) m.SetTexture("_BaseMap", t);
            else if (!string.IsNullOrEmpty(s.tex)) Debug.LogWarning("[World] town texture missing: " + s.tex);
            var n = string.IsNullOrEmpty(s.nor) ? null : AssetDatabase.LoadAssetAtPath<Texture2D>(s.nor);
            if (n != null)
            {
                m.SetTexture("_BumpMap", n);
                // A bison's coat is coarse wool, not a groomed horse's: deeper relief so it does not read as plastic (B1984).
                m.SetFloat("_BumpScale", key == "b_bison" ? 1.5f : 1f);
                m.EnableKeyword("_NORMALMAP");
            }
            m.SetFloat("_Smoothness", s.smooth);
            if (m.HasProperty("_RoofMap"))          // the gravel floor is its own picture from above
            {
                if (t != null) m.SetTexture("_RoofMap", t);
                if (n != null) m.SetTexture("_RoofBump", n);
            }
            if ((key == "cave_wall" || key == "quarry_wall" || key == "desert_wall") && m.HasProperty("_FootMap"))
            {
                var bed = Specs[key == "quarry_wall" ? "quarry_floor" : "cave_floor"];       // the floor's gravel, banked against the walls (World/CaveRock, B1984)
                m.SetTexture("_FootMap", AssetDatabase.LoadAssetAtPath<Texture2D>(bed.tex));
                m.SetColor("_SpecColor", bed.tint);
                // What a roof shows: the underside of a bed, no beds on edge (Tools/world/make_cave_roof.py).
                m.SetTexture("_RoofMap", AssetDatabase.LoadAssetAtPath<Texture2D>(Tex + (key == "cave_wall" ? "cave_roof_diff.jpg" : "quarry_roof_diff.jpg")));
                m.SetTexture("_RoofBump", AssetDatabase.LoadAssetAtPath<Texture2D>(Tex + "rock_boulder_dry_nor.jpg"));
                // Where water has run down the wall (vertex color, Tools/world/build_town_art.py flowstone).
                m.SetTexture("_FlowMap", AssetDatabase.LoadAssetAtPath<Texture2D>(Tex + "town_dripstone_diff.jpg"));
                m.SetTexture("_FlowBump", AssetDatabase.LoadAssetAtPath<Texture2D>(Tex + "town_dripstone_nor.jpg"));
            }
            if (key == "c_roof") m.SetTextureScale("_BaseMap", new Vector2(0.5f, 0.5f));   // its picture covers 8 m; roofs are laid out at 4 m
            if (key == "c_curb") m.SetTextureScale("_BaseMap", new Vector2(2f, 2f));       // its picture covers 2 m; the blocks are laid out at 4 m
            if (key == "c_setts") m.SetTextureScale("_BaseMap", new Vector2(1.25f, 1.25f));   // its picture covers 2.4 m; the strip is laid out at 3 m
            if (key == "t_houseglass") m.SetTextureScale("_BaseMap", new Vector2(0.125f, 0.125f));   // 8 m of wall; the panes are laid out at 1 m
            if (key == "c_line") m.SetTextureScale("_BaseMap", new Vector2(0.25f, 0.25f)); // 4 m of worn paint; the markings are laid out at 1 m
            m.SetFloat("_Metallic", s.metal);
            bool wall = key.StartsWith("c_fac_");
            if (key == "pg_goods" || key == "t_lake_ice" || key == "t_houseglass" || wall)
            {
                string maskPath = Tex + (key == "c_fac_brown" ? "city_facade_brick_mask.png" : wall ? "city_facade_" + key.Substring(6) + "_mask.png" : key == "pg_goods" ? "goods_atlas_mask.png" : key == "t_houseglass" ? "town_house_glass_mask.png" : "lake_ice_mask.png");
                var mask = AssetDatabase.LoadAssetAtPath<Texture2D>(maskPath);
                if (mask != null)
                {
                    m.SetTexture("_MetallicGlossMap", mask);         // R metal, A smoothness (linear)
                    m.SetFloat("_SmoothnessTextureChannel", 0f);
                    m.EnableKeyword("_METALLICSPECGLOSSMAP");
                }
                else
                {
                    Debug.LogWarning("[World] mask missing: " + maskPath);
                    if (wall) m.SetFloat("_Smoothness", 0.2f);
                    if (key == "t_lake_ice") m.SetFloat("_Smoothness", 0.45f);   // without its mask the whole lake would shine like glass
                }
            }
            if (key == "c_fac_glass" || key == "c_fac_mirror")
            {
                // The glass towers mirror the houses across the street and the sky (B2553).
                var tower = Shader.Find("World/CityGlass");
                if (tower != null && !ShaderUtil.ShaderHasError(tower)) m.shader = tower;
                else Debug.LogWarning("[World] glass towers FAIL: the World/CityGlass shader did not compile");
            }
            if (key == "t_lake_ice")
            {
                // Fine frost grain over the lake's picture, 5 m to a tile (URP Lit's detail map, doubled over the base
                // color; its gray is neutral): the picture alone is 10 cm to a pixel, a blur under the feet (B1984).
                var grain = AssetDatabase.LoadAssetAtPath<Texture2D>(Tex + "lake_ice_grain.jpg");
                if (grain != null)
                {
                    m.SetTexture("_DetailAlbedoMap", grain);
                    m.SetTextureScale("_DetailAlbedoMap", new Vector2(40f, 40f));
                    m.EnableKeyword("_DETAIL_MULX2");
                }
                else Debug.LogWarning("[World] town texture missing: " + Tex + "lake_ice_grain.jpg");
            }
            if (key == "t_vineleaf" || key == "t_vineleaf_grape" || key == "t_ridgebloom" || key == "t_vinebunch" || key == "t_shrubleaf" || key == "t_willowleaf" || key == "t_vinefall" || key == "t_vinealley" || key == "weeds_dry_turf" || key == "x_hair" || key == "b_bisonhair" || key == "b_bisonfur" || key == "garden_plants" || key == "t_woodfern")
            {
                m.SetFloat("_Cull", 0f);                     // leaf cards seen from both sides, cut out on the atlas alpha
                m.doubleSidedGI = true;
                m.SetFloat("_AlphaClip", 1f);
                m.SetFloat("_Cutoff", 0.45f);
                m.EnableKeyword("_ALPHATEST_ON");
                m.SetOverrideTag("RenderType", "TransparentCutout");
                m.renderQueue = (int)UnityEngine.Rendering.RenderQueue.AlphaTest;
            }
            if (key == "c_awning") { m.SetFloat("_Cull", 0f); m.doubleSidedGI = true; }         // one sheet of cloth, seen from below too
            if (key == "t_vineleaf" || key == "t_vineleaf_grape" || key == "t_ridgebloom")
            {
                // The trees' leaf shader (B1984): a spray seen edge on fades out near the eye. In URP Lit the rows were full of
                // long green blades (build 3757). Same property names, so World.VineSeasons dresses the vines as before.
                var leafy = Shader.Find("Ranch/Leaf");
                if (leafy != null)
                {
                    m.shader = leafy;
                    m.renderQueue = (int)UnityEngine.Rendering.RenderQueue.AlphaTest;
                    m.SetFloat("_CTopLift", 0.5f);         // the rows were already lightened for the view from the air
                }
            }
            if (key == "Garden_Lawn_turf")
            {
                var land = Shader.Find("Ranch/Tuft");         // the lawn's light and dark clumps on the cellar's hill; cutoff 0 says it is ground, not blades
                if (land != null && !ShaderUtil.ShaderHasError(land)) { m.shader = land; m.SetFloat("_Cutoff", 0f); }
            }
            if (key == "weeds_dry_turf")
            {
                var tuft = Shader.Find("Ranch/Tuft");         // the lawn tufts' own shader, as RanchSceneBuilder gives them
                if (tuft != null && !ShaderUtil.ShaderHasError(tuft)) m.shader = tuft;
                m.SetFloat("_Cutoff", 0.3f);
                m.renderQueue = (int)UnityEngine.Rendering.RenderQueue.AlphaTest;
            }
            if (key == "t_vinefall") m.SetFloat("_Cutoff", 1.1f);   // clipped away until World.VineSeasons shows the fallen leaves in fall
            if (key == "t_vinecore" || key == "t_vinecore_far" || key == "t_vinegrape")   // solid, but World.VineSeasons can clip them away for the bare winter vines (B1685)
            {
                m.SetFloat("_AlphaClip", 1f);
                m.SetFloat("_Cutoff", 0f);
                m.EnableKeyword("_ALPHATEST_ON");
            }
            if (key == "m_kelp" || key == "t_kelpblade" || key == "m_kelpleaf" || key == "m_seagrass" || key == "t_dunegrass" || key == "t_reed_dead" || key == "t_brambleleaf" || key == "t_sunleaf" || key == "t_sunflower" || key == "t_lily" || key == "t_petal" || key == "t_bunchgrass" || key == "t_fern" || key == "t_ruingrass" || key == "t_palmleaf" || key == "t_datepalm" || key == "t_palmdry")
            {
                m.SetFloat("_Cull", 0f);                     // blades are single sheets, seen from both sides
                m.doubleSidedGI = true;
            }
            if (s.tint.a < 0.99f)
            {
                // see-through glass (shop windows): URP Lit, transparent surface
                m.SetFloat("_Surface", 1f);
                m.SetFloat("_Blend", 0f);
                m.SetFloat("_SrcBlend", (float)UnityEngine.Rendering.BlendMode.SrcAlpha);
                m.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
                m.SetFloat("_ZWrite", 0f);
                m.SetOverrideTag("RenderType", "Transparent");
                m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
                m.DisableKeyword("_ALPHATEST_ON");
                m.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent;
            }
            if (key == "t_corner" || key == "t_shade" || key == "t_wallstain")
            {
                m.SetFloat("_EnvironmentReflections", 0f);   // B2410: it mirrored the sky, so the shade under the bar stools was blue
                m.EnableKeyword("_ENVIRONMENTREFLECTIONS_OFF");
            }
            if (key == "t_corner" || key == "t_wallstain")
            {
                m.SetFloat("_Cull", 0f);                     // one sheet, whichever way it faces, and no shadow or highlight of its own
                m.SetShaderPassEnabled("ShadowCaster", false);
                m.SetFloat("_SpecularHighlights", 0f);
                m.EnableKeyword("_SPECULARHIGHLIGHTS_OFF");
            }
            if (key == "t_skylight")
                m.SetShaderPassEnabled("ShadowCaster", false);   // the sun comes through clear roof panels
            if (key == "t_sign" || key.StartsWith("sl_"))
            {
                // Signs light up after dark (B1420): WorldLamps raises the glow from black at dusk. The board's own
                // picture is the emission map, so each sign glows in its paint colors; the keyword is on from the start
                // so the lit variant is in every build.
                m.EnableKeyword("_EMISSION");
                if (t != null) m.SetTexture("_EmissionMap", t);
                m.SetColor("_EmissionColor", Color.black);
                m.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
            }
            if (key == "t_glass" || key == "t_winglass" || key == "t_houseglass")
            {
                // Windows light up after dark (B759): WorldLamps raises this from black at dusk. The keyword is on
                // from the start, so the lit shader variant is in every build.
                m.EnableKeyword("_EMISSION");
                m.SetColor("_EmissionColor", Color.black);
                m.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
                var room = key == "t_houseglass" ? AssetDatabase.LoadAssetAtPath<Texture2D>(Tex + "town_house_glass_glow.jpg") : null;
                if (room != null) m.SetTexture("_EmissionMap", room);        // the lit room, softer through its curtains
            }
            if (s.emit > 0f)
            {
                m.EnableKeyword("_EMISSION");
                m.SetColor("_EmissionColor", s.tint * s.emit);
                if ((key.StartsWith("m_reef") || key == "m_brain") && t != null) m.SetTexture("_EmissionMap", t);   // polyps and ridges keep their shade
                if ((key == "t_stained" || key.StartsWith("c_shop")) && t != null) m.SetTexture("_EmissionMap", t);   // the glow follows the panes
                if (key.StartsWith("g_flame") && t != null)
                {
                    // the glow follows the painted flame and is black outside it, and the card takes no shine from the fire's
                    // own light: the card's square showed round the flames (B2111, Tools/world/flame_glow.py)
                    var flameGlow = AssetDatabase.LoadAssetAtPath<Texture2D>(Tex + "flame_card_glow.png");
                    m.SetTexture("_EmissionMap", flameGlow != null ? flameGlow : t);
                    m.SetFloat("_SpecularHighlights", 0f);
                    m.EnableKeyword("_SPECULARHIGHLIGHTS_OFF");
                    m.SetFloat("_EnvironmentReflections", 0f);
                    m.EnableKeyword("_ENVIRONMENTREFLECTIONS_OFF");
                }
                if (key == "g_embers")
                {
                    var emberGlow = AssetDatabase.LoadAssetAtPath<Texture2D>(Tex + "embers_glow.png");      // only the cracks glow
                    if (emberGlow != null) m.SetTexture("_EmissionMap", emberGlow);
                    else Debug.LogWarning("[World] embers glow missing: " + Tex + "embers_glow.png");
                }
                m.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
            }
            m.enableInstancing = true;
            AssetDatabase.CreateAsset(m, $"{Gen}/Materials/{m.name}.mat");
            Mats[key] = m;
            return m;
        }

        /// <summary>A town model's prefab, made on first use; other builds place their own copies of it (the vineyard's grapes, B1685).</summary>
        public static GameObject PrefabFor(string model)
        {
            if (Prefabs.TryGetValue(model, out var cached)) return cached;
            GameObject prefab = null;
            if (model.StartsWith("Veh"))
            {
                prefab = VehiclePrefab(model);
            }
            else if (model.StartsWith("ranch:"))
            {
                prefab = AssetDatabase.LoadAssetAtPath<GameObject>(RanchPrefabs + model.Substring(6) + ".prefab");
                if (prefab == null) Debug.LogWarning("[World] ranch prefab missing: " + model);
            }
            else
            {
                var src = AssetDatabase.LoadAssetAtPath<GameObject>($"{Art}/Models/Town/{model}.fbx");
                if (src == null) Debug.LogWarning("[World] town model missing: " + model);
                else
                {
                    var inst = (GameObject)PrefabUtility.InstantiatePrefab(src);
                    foreach (var r in inst.GetComponentsInChildren<Renderer>(true))
                    {
                        var shared = r.sharedMaterials;
                        for (int i = 0; i < shared.Length; i++)
                        {
                            string key = shared[i] ? shared[i].name.Split(' ')[0] : "";
                            if (key == "t_water" && (model == "LmCanal" || model.StartsWith("Canal"))) key = "t_canalwater";   // canal water, not fountain water
                            if (key == "t_glass" && TownHouse(model)) key = "t_houseglass";   // B2218
                            if (key == "c_fac_glass" && CityStone(model)) key = "c_fac_mirror";
                            if (key == "t_tankglass" && CityStone(model)) key = "c_shopglass";   // B2375: shop windows mirror the street, an aquarium's tanks don't
                            if (key == "c_fac_brick" && model == "CityMid2") key = "c_fac_brown";
                            if (key == "c_concrete" && CityStone(model)) key = "c_stone";   // B2187: cut stone on the city's shop floors and trim
                            if (key == "c_concrete_worn" && (model.StartsWith("LM_") || model.StartsWith("Lm"))) key = "t_concrete_worn";   // B2469
                            if (key == "c_concrete" && (model.StartsWith("LM_") || model.StartsWith("Lm"))) key = "t_concrete_wall";   // B2469
                            if (key == "c_concrete" && (CityGround(model) || model == "CityBlockPool")) key = "c_curb";   // B2154: the curb, not the shops' wall concrete
                            if (key == "t_cobble" && (CityGround(model) || model == "CityBlockPool")) key = "c_setts";   // B2237: cut granite by the curb, not the villages' field stones
                            if (key == "t_paint_yellow" && (CityGround(model) || model == "CityBlockPool")) key = "c_line";
                            shared[i] = (key.StartsWith("c_fac_") && OneHall.Contains(model) ? HallWall(key) : Mat(key)) ?? shared[i];
                        }
                        r.sharedMaterials = shared;
                    }
                    PrefabUtility.UnpackPrefabInstance(inst, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                    // Shop goods (B511): culled once the shop is small on screen, so far shops cost no draw time.
                    foreach (var gr in inst.GetComponentsInChildren<MeshRenderer>(true))
                    {
                        if (!gr.name.EndsWith("_Goods")) continue;
                        gr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                        var lg = gr.gameObject.AddComponent<LODGroup>();
                        lg.fadeMode = LODFadeMode.None;
                        lg.SetLODs(new[] { new LOD(0.04f, new Renderer[] { gr }) });
                        lg.RecalculateBounds();
                    }
                    // The small parts on the city stores' back and side walls (B2122: glazing bars, grilles, slats, meters,
                    // build_city_shops.service_wall) are drawn only within about 60 m; windows, doors and stone stay.
                    foreach (var tr in inst.GetComponentsInChildren<MeshRenderer>(true))
                    {
                        if (!tr.name.EndsWith("_Trim") || !model.StartsWith("Shop_")) continue;
                        tr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                        var tlg = tr.gameObject.AddComponent<LODGroup>();
                        tlg.fadeMode = LODFadeMode.None;
                        tlg.RecalculateBounds();
                        var span = tr.bounds.size;
                        float share = Mathf.Max(span.x, span.y, span.z) / (2f * 60f * Mathf.Tan(30f * Mathf.Deg2Rad));
                        tlg.SetLODs(new[] { new LOD(Mathf.Clamp(share, 0.05f, 0.6f), new Renderer[] { tr }) });
                        tlg.RecalculateBounds();
                    }
                    // The Ridge farm's rooms (phone frame rate, Dec 31, 2026): the furniture of the farm shop, bunkhouse
                    // and house is in <model>_Inside (vineyard_art.py split_inside), 60,000 triangles that were drawn
                    // from any distance. It is drawn only while the room is over 7% of the screen high (about 110 m,
                    // half that on a phone), and casts no shadow: the rooms are lit by lamps that cast none.
                    // A city landmark's furniture and exhibits (Android frame rate, Jan 1, 2027; build_landmarks.split_inside)
                    // are in room pieces <model>_R<i>_<j>_Inside, so each piece still takes the lamps over it. One LOD group
                    // for all of them, on the model, hides the whole inside at once while the building is under 35% of the
                    // screen high (about 50 to 75 m for a downtown landmark), instead of piece by piece.
                    // The village homes, the run-in shed and the desert homes have them too (Android frame rate, Jan 1, 2027;
                    // build_town_art.split_room and far_copy): 113 homes were 20 draw calls each from any distance. A home's
                    // furniture shows while the house is over 30% of the screen high (about 30 m; B2522, its rooms are finer now), its shell down to 10%.
                    // The seven Ridge farm buildings too (B2069): shell, creepers, barrels and rooms over 10% of the screen
                    // high (about 75 m), without the rooms down to 7% (about 110 m), then the far copy alone.
                    bool landmark = model.StartsWith("LM_") || model.StartsWith("Lm") || LightFar.Contains(model);
                    var insides = new List<Renderer>();
                    foreach (var ir in inst.GetComponentsInChildren<MeshRenderer>(true))
                    {
                        if (!ir.name.EndsWith("_Inside")) continue;
                        ir.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                        if (landmark) { insides.Add(ir); continue; }
                        var ilg = ir.gameObject.AddComponent<LODGroup>();
                        ilg.fadeMode = LODFadeMode.None;
                        ilg.SetLODs(new[] { new LOD(ir.name.StartsWith("VineFence") ? 0.22f : ir.name.StartsWith("CellarTurf") ? 0.14f : 0.07f, new Renderer[] { ir }) });
                        ilg.RecalculateBounds();
                    }
                    // Its far copy, <model>_Far (build_landmarks.make_far): the shell as one object without its small trim,
                    // a few draw calls instead of 16 room pieces with every material each. The shell shows down to 10% of
                    // the screen high (about 200 m for a downtown landmark), then the far copy; the inside only over 35%.
                    var far = landmark ? inst.GetComponentsInChildren<MeshRenderer>(true).FirstOrDefault(fr => fr.name.EndsWith("_Far")) : null;
                    if ((insides.Count > 0 || far != null) && inst.GetComponent<LODGroup>() == null)
                    {
                        var shell = inst.GetComponentsInChildren<MeshRenderer>(true)
                            .Where(sr => (RidgeFar.Contains(model) ? !sr.name.EndsWith("_Far") : sr.name == model || sr.name.StartsWith(model + "_R")) && !sr.name.EndsWith("_Inside")).Cast<Renderer>().ToArray();   // only the room pieces: water, rides and cars stay drawn (a Ridge building: its creepers, arbor and barrels too)
                        var lmg = inst.AddComponent<LODGroup>();
                        lmg.fadeMode = LODFadeMode.None;
                        if (far != null && shell.Length > 0)
                        {
                            // A house or a city building switches nearer than a landmark, inside the PC's shadow distance, so its far copy keeps its shadow.
                            if (!LightFar.Contains(model)) far.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                            // A Ridge building's creepers and arbor leaves (one draw call each, turned by the seasons) stay beside its far copy.
                            var farSet = new List<Renderer> { far };
                            if (RidgeFar.Contains(model)) farSet.AddRange(shell.Where(sr => sr.name.EndsWith("Creeper") || sr.name == "ArborLeaves"));
                            // A plain city building has two more copies (B2190). The middle one has all its shops and trim without the roof
                            // equipment and the fire escape's bars, and takes over when the building fills under 60% of the screen's height. The
                            // outline is its walls and roof in 120 to 250 triangles, for under 10% (200 m off and more): some 300 of the city's
                            // 1,100 buildings are in view from a street.
                            Renderer Copy(string end) => CityStone(model) ? inst.GetComponentsInChildren<MeshRenderer>(true).FirstOrDefault(hr => hr.name == model + end) : null;
                            Renderer half = Copy("_Mid"), outline = Copy("_Block");
                            if (outline != null) outline.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                            if (half != null && outline != null)
                                lmg.SetLODs(new[] { new LOD(0.60f, shell), new LOD(ShellShare(model), new[] { half }), new LOD(0.10f, farSet.ToArray()), new LOD(0.002f, new[] { outline }) });
                            else lmg.SetLODs(new[] { new LOD(InsideShare(model), shell.Concat(insides).ToArray()), new LOD(ShellShare(model), shell), new LOD(0.002f, farSet.ToArray()) });
                        }
                        else lmg.SetLODs(new[] { new LOD(InsideShare(model), insides.ToArray()) });
                        lmg.RecalculateBounds();
                    }
                    // East ridge (B1021): vine rows and headstones are small and many; draw them only while they are
                    // more than 2% of the screen high.
                    if (model.StartsWith("VineRow") || model.StartsWith("Grave") || model == "Reeds")   // and the mere's reed beds (B1201)
                    {
                        // A vine row has a light stand-in (VineRowA_Far, about 150 triangles, no shadow) that takes over
                        // once the row is under 15% of the screen high, about 115 m off: 70 full rows were 380,000
                        // triangles drawn out to 870 m (Android frame rate, Dec 31, 2026).
                        MeshRenderer farRow = null, nearRow = null;
                        MeshRenderer alley = null;                       // the alley ground: drawn with the near row, casts no shadow
                        foreach (var vr in inst.GetComponentsInChildren<MeshRenderer>(true))
                            if (vr.name.EndsWith("_Far")) farRow = vr; else if (vr.name.EndsWith("_Alley")) alley = vr; else nearRow = vr;
                        if (alley != null) alley.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                        if (model.StartsWith("VineRow") && farRow != null && nearRow != null && inst.GetComponent<LODGroup>() == null)
                        {
                            farRow.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                            var rlg = inst.AddComponent<LODGroup>();
                            rlg.fadeMode = LODFadeMode.None;
                            rlg.SetLODs(new[] { new LOD(0.15f, alley != null ? new Renderer[] { nearRow, alley } : new Renderer[] { nearRow }), new LOD(0.02f, new Renderer[] { farRow }) });
                            rlg.RecalculateBounds();
                        }
                        else
                        foreach (var vr in inst.GetComponentsInChildren<MeshRenderer>(true))
                        {
                            var vlg = vr.gameObject.AddComponent<LODGroup>();
                            vlg.fadeMode = LODFadeMode.None;
                            vlg.SetLODs(new[] { new LOD(0.02f, new Renderer[] { vr }) });
                            vlg.RecalculateBounds();
                        }
                    }
                    // The sea city's coral and kelp (B1569): 150 of them, not drawn once the murk has swallowed them
                    // (on the smaller iPad a coral head 5 m tall from about 105 m, a stand of kelp from about 200 m).
                    if (model == "Coral") KelpFar(inst, 0.22f, 0.028f);
                    if (model == "Kelp") KelpFar(inst);
                    // Willow bushes and blackberry thickets (the 3 GB iPad, Jan 2, 2027: 69 bare willows round one winter brook were
                    // 180,000 triangles): the full bush over 10% of the screen high, about 21 m on a phone, then the light copy.
                    if (model == "BankWillow" || model == "BankWillowBare") KelpFar(inst, 0.10f, SmallCull(model));
                    if (model == "LavenderRow" || model.StartsWith("Rose")) KelpFar(inst, model == "LavenderRow" ? 0.16f : 0.07f, model == "LavenderRow" ? 0.010f : 0.008f);      // 8 m of lavender, a rose bush (B2560): the full plants to about 45 m and 15 m, the light copy to 700 m and 130 m
                    if (model == "Bramble") KelpFar(inst, 0.11f, SmallCull(model));
                    // The Shell Theater (69,000 triangles) and the Kelp Stables (71,000): all their growth and carving to about 50 m, then
                    // the same shells at about a sixth of that (build_town_art.py sea_far).
                    if (model == "MerTheater") KelpFar(inst, 0.25f, 0.01f);
                    if (model == "MerStable") KelpFar(inst, 0.18f, 0.01f);
                    if (model == "StreetLamp") LampStandIn(inst);                               // a light far lamp (B2042)
                    // Canyon walls (B1984): 617 stretches of bedded rock. The near copy (27,000 triangles) is drawn while a
                    // wall is over half the screen high, the same rock thinned (CanyonWall_Mid, 7,000) down to 15%, its light
                    // stand-in (CanyonWall_Far, 1,340) past that, and nothing once it is under 1%. On a phone the steps come
                    // about 50 m and 170 m off a middling wall. Until Jan 2, 2027 (B2042) the scanned rock was drawn to a
                    // quarter of the screen: 14 to 31 such walls in a phone's view of the canyons, up to 1.2 million triangles
                    // and nearly as many again for their shadows.
                    if (model == "CanyonWall")
                    {
                        var nearRs = new List<Renderer>();
                        var farRs = new List<Renderer>();
                        var midRs = new List<Renderer>();
                        var closeRs = new List<Renderer>();          // the same beds weathered and four times as fine, for a wall taller than the screen: within about 20 m on a phone, two to three times that on a PC
                        foreach (var wr in inst.GetComponentsInChildren<MeshRenderer>(true))
                        {
                            (wr.name.EndsWith("_Far") ? farRs : wr.name.EndsWith("_Mid") ? midRs : wr.name.EndsWith("_Close") ? closeRs : nearRs).Add(wr);
                            // The far stand-in is past a phone's shadows.
                            if (wr.name.EndsWith("_Far")) wr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                        }
                        if (nearRs.Count > 0 && farRs.Count > 0)
                        {
                            var wlg = inst.AddComponent<LODGroup>();
                            wlg.fadeMode = LODFadeMode.None;
                            // A step can't be set past one screen high, and the weathered beds (93,000 triangles) should wait
                            // for 1.3: so the wall counts as three quarters of its size, and the other steps are set higher to match.
                            const float seen = 1f / 0.75f;
                            var steps = new List<LOD>();
                            if (closeRs.Count > 0) steps.Add(new LOD(0.975f, closeRs.ToArray()));
                            steps.Add(new LOD(0.5f * seen, nearRs.ToArray()));
                            if (midRs.Count > 0) steps.Add(new LOD(0.15f * seen, midRs.ToArray()));
                            steps.Add(new LOD(0.01f * seen, farRs.ToArray()));
                            wlg.SetLODs(steps.ToArray());
                            wlg.RecalculateBounds();
                            wlg.size /= seen;
                        }
                        // Solid as drawn (build 3747 failed the sink check, B1758: 86 walls had rock beds over the ground
                        // and no collider). One mesh collider from the wall's own beds and fallen blocks, so nobody
                        // walks through the rock and whoever steps onto a bed stands on it. The other copies get none.
                        var wallCore = inst.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(wf => wf.sharedMesh != null && !wf.name.EndsWith("_Far") && !wf.name.EndsWith("_Close") && !wf.name.EndsWith("_Mid") && !wf.name.StartsWith("RedRock"));
                        if (wallCore == null) Debug.LogWarning("[World] CanyonWall has no bed mesh to make solid");
                        else if (wallCore.GetComponent<Collider>() == null)
                        {
                            var wallSolid = wallCore.gameObject.AddComponent<MeshCollider>();
                            wallSolid.sharedMesh = wallCore.sharedMesh;
                        }
                    }
                    if (model == "Hoodoo" || model == "Campfire" || model == "Sunflower" || model == "ReedBelt" || model == "SaltPatch" || model == "MarramClump" || model == "Palm" || model == "CampTent" || model == "CampKit" || model == "CampYardKit" || model == "RedBoulders" || model == "RedSlab" || model == "RedCap") WholeFar(inst, model);   // a light far copy (B2069, B2072; the oasis grove, B1984)
                    // The most-placed small props (Android frame rate, Jan 1, 2027, B2072): 1,758 fence rails, 1,049 picket
                    // fences, 618 cross-country logs and 589 tufts of dune grass were a draw call each from any distance.
                    // Each is not drawn once it is a few pixels high: a fence rail (3 m) under 0.8% of the screen, a picket
                    // fence (2.4 m) under 0.6%, a log (4.8 m) under 1% and a tuft (1.1 m) under 0.4%, which is past about
                    // 230, 240, 290 and 170 m on a phone. No fade: the pieces are under half a pixel thick by then.
                    float cullAt = SmallCull(model);
                    if (cullAt > 0f && inst.GetComponent<LODGroup>() == null) Cull(inst, cullAt);
                    if (model == "Campfire") inst.AddComponent<CampfireFlames>().Bake();       // the flames move (B1101)
                    if (model == "Windmill")
                    {
                        var sails = inst.GetComponentsInChildren<Transform>(true).FirstOrDefault(t => t.name == "Sails");
                        if (sails != null) sails.gameObject.AddComponent<WorldSpin>();
                    }
                    prefab = PrefabUtility.SaveAsPrefabAsset(inst, $"{Gen}/Prefabs/Town_{model}.prefab");
                    UnityEngine.Object.DestroyImmediate(inst);
                }
            }
            Prefabs[model] = prefab;
            return prefab;
        }

        [Serializable] class VehMat { public string name, baseMap, msMap; public float[] color; public float smoothness, metallic; public bool transparent; }
        [Serializable] class VehFile { public VehMat[] materials; }

        static bool IsCityCar(string kind) => kind == "Sedan" || kind == "Hatch" || kind == "Van" || kind == "Wagon";

        /// <summary>Parked cars and pickups (B521): "VehCar_&lt;paint&gt;" is the opening's SUV, "VehTruck_&lt;paint&gt;" the
        /// ranch pickup, both from the CC-BY car pack, with the body texture from Art/Textures/Vehicles
        /// (Tools/world/repaint_vehicles.py) unless the paint is the model's own (sage, red).</summary>
        static GameObject VehiclePrefab(string model)
        {
            var parts = model.Substring(3).Split('_');
            string kind = parts[0], paint = parts.Length > 1 ? parts[1] : "";
            // "VehTruckHD_<paint>" is the heavy-duty pickup that hauls horse trailers (B1979): the pickup's own
            // materials and paints on the bigger model; its added parts keep the materials the model came with.
            // "VehTruckHS_<paint>" is the same truck with single rear wheels (user, Dec 30, 2026: "Not all trucks should
            // be dually").
            bool single = kind == "TruckHS", heavy = kind == "TruckHD" || single;
            if (heavy) kind = "Truck";
            // "VehSedan_", "VehHatch_", "VehVan_" and "VehWagon_" (B2170): more everyday cars from the same pack, each with
            // its model, pictures and materials in Art (Tools/city/build_city_cars.py).
            bool city = IsCityCar(kind);
            string dir = city ? Art : kind == "Car" ? "Assets/Opening/Art" : "Assets/Trailer/Resources/Trailer";
            string fbx = city ? dir + "/Models/Vehicles/" + kind + ".fbx" : kind == "Car" ? dir + "/Models/Car.fbx" : dir + (single ? "/TruckHDSingle.fbx" : heavy ? "/TruckHD.fbx" : "/Truck.fbx");
            string texDir = city ? dir + "/Textures/Vehicles/" : kind == "Car" ? dir + "/Textures/" : dir + "/";
            string json = Path.GetFullPath(city ? dir + "/Models/Vehicles/" + kind + ".json" : kind == "Car" ? dir + "/car.json" : dir + "/truck.json");
            var src = AssetDatabase.LoadAssetAtPath<GameObject>(fbx);
            if (src == null || !File.Exists(json)) { Debug.LogWarning("[World] vehicle model missing: " + model); return null; }
            var specs = JsonUtility.FromJson<VehFile>(File.ReadAllText(json)).materials ?? new VehMat[0];
            string bodyTex = Art + "/Textures/Vehicles/" + kind + "_Body_" + paint + ".png";
            var mats = new Dictionary<string, Material>();
            foreach (var sp in specs)
            {
                // The lamps and the glass are the same on every car, so they share the SUV's materials.
                string key = "Veh_" + (city && (sp.name.EndsWith("_Optics") || sp.name.EndsWith("_Glass")) ? "Car" : kind) + "_" + sp.name + (sp.name.EndsWith("_Body") ? "_" + paint : "");
                if (!Mats.TryGetValue(key, out var m))
                {
                    // Painted bodies, wheel rims and lamps mirror the street (B2371); the bright look drew them as it draws a horse's coat.
                    var lacquer = !sp.transparent || sp.name.EndsWith("_Glass") ? Shader.Find("CityLife/CarPaint") : null;
                    if ((!sp.transparent || sp.name.EndsWith("_Glass")) && (lacquer == null || !lacquer.isSupported)) { Debug.LogWarning("[World] car paint FAIL: the CityLife/CarPaint shader did not compile"); lacquer = null; }
                    m = new Material(lacquer != null ? lacquer : Shader.Find("Universal Render Pipeline/Lit")) { name = key };
                    var c = sp.color != null && sp.color.Length >= 3 ? new Color(sp.color[0], sp.color[1], sp.color[2], sp.color.Length > 3 ? sp.color[3] : 1f) : Color.white;
                    m.SetColor("_BaseColor", c);
                    Texture2D bt = null;
                    if (sp.name.EndsWith("_Body")) bt = AssetDatabase.LoadAssetAtPath<Texture2D>(bodyTex);
                    if (bt == null && !string.IsNullOrEmpty(sp.baseMap)) bt = AssetDatabase.LoadAssetAtPath<Texture2D>(sp.baseMap.StartsWith("Assets/") ? sp.baseMap : texDir + sp.baseMap);
                    if (bt) m.SetTexture("_BaseMap", bt);
                    var ms = string.IsNullOrEmpty(sp.msMap) ? null : AssetDatabase.LoadAssetAtPath<Texture2D>(texDir + sp.msMap);
                    if (ms) { m.SetTexture("_MetallicGlossMap", ms); if (lacquer != null) m.SetFloat("_HasMap", 1f); else m.EnableKeyword("_METALLICSPECGLOSSMAP"); }
                    m.SetFloat("_Smoothness", Mathf.Clamp01(sp.smoothness));
                    m.SetFloat("_Metallic", sp.metallic);
                    if (sp.transparent)
                    {
                        m.SetFloat("_Surface", 1f); m.SetFloat("_Blend", 0f);
                        m.SetFloat("_SrcBlend", (float)(lacquer != null ? UnityEngine.Rendering.BlendMode.One : UnityEngine.Rendering.BlendMode.SrcAlpha));
                        m.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
                        m.SetFloat("_ZWrite", 0f);
                        if (lacquer != null) m.SetFloat("_Glass", 1f); else m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
                        m.SetOverrideTag("RenderType", "Transparent"); m.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent;
                    }
                    m.enableInstancing = true;
                    AssetDatabase.CreateAsset(m, $"{Gen}/Materials/Town_{key}.mat");
                    Mats[key] = m;
                }
                mats[sp.name] = m;
            }
            var inst = (GameObject)PrefabUtility.InstantiatePrefab(src);
            PrefabUtility.UnpackPrefabInstance(inst, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
            foreach (var r in inst.GetComponentsInChildren<Renderer>(true))
            {
                var shared = r.sharedMaterials;
                for (int i = 0; i < shared.Length; i++)
                {
                    string key = shared[i] ? shared[i].name.Split(' ')[0] : "";
                    if (mats.TryGetValue(key, out var m)) shared[i] = m;
                }
                r.sharedMaterials = shared;
                if (r.sharedMaterial != null && r.sharedMaterial.name.EndsWith("_Glass")) r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            }
            var prefab = PrefabUtility.SaveAsPrefabAsset(inst, $"{Gen}/Prefabs/Town_{model}.prefab");
            UnityEngine.Object.DestroyImmediate(inst);
            return prefab;
        }

        /// <summary>Sign faces share one atlas of 4 x 24 cells; each sign gets a mesh copy whose text faces map to its cell.</summary>
        static void ApplySign(GameObject inst, int cell)
        {
            foreach (var mf in inst.GetComponentsInChildren<MeshFilter>(true))
            {
                var r = mf.GetComponent<Renderer>();
                if (r == null || mf.sharedMesh == null) continue;
                var mats = r.sharedMaterials;
                for (int sub = 0; sub < mats.Length; sub++)
                {
                    if (mats[sub] == null || mats[sub].name != "Town_t_sign") continue;
                    string key = mf.sharedMesh.name + "_" + cell;
                    if (!SignMeshes.TryGetValue(key, out var mesh))
                    {
                        mesh = UnityEngine.Object.Instantiate(mf.sharedMesh);
                        mesh.name = key;
                        var uv = mesh.uv;
                        var seen = new HashSet<int>();
                        int col = cell % SignCols, row = cell / SignCols;
                        foreach (int vi in mesh.GetTriangles(sub))
                        {
                            if (!seen.Add(vi)) continue;
                            var u = uv[vi];
                            uv[vi] = new Vector2((col + Mathf.Clamp01(u.x)) / SignCols, 1f - (row + 1f - Mathf.Clamp01(u.y)) / SignRows);
                        }
                        mesh.uv = uv;
                        AssetDatabase.CreateAsset(mesh, $"{Gen}/Meshes/{key}.asset");
                        SignMeshes[key] = mesh;
                    }
                    mf.sharedMesh = mesh;
                    break;
                }
            }
        }

        static System.Reflection.MethodInfo farmBarnFit;
        static bool farmBarnLooked;

        /// <summary>Farm barns are the ranch's walk-in barn: the ranch thread's builder adds its stall gates and lamp.</summary>
        static void FitFarmBarn(Transform barn)
        {
            if (!farmBarnLooked)
            {
                farmBarnLooked = true;
                foreach (var asm in AppDomain.CurrentDomain.GetAssemblies())
                {
                    var t = asm.GetType("Ranch.EditorTools.RanchSceneBuilder");
                    if (t == null) continue;
                    farmBarnFit = t.GetMethod("BuildFarmBarnInside", System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static,
                                              null, new[] { typeof(Transform) }, null);
                    break;
                }
                if (farmBarnFit == null) Debug.LogWarning("[World] RanchSceneBuilder.BuildFarmBarnInside not found; farm barns stay bare");
            }
            if (farmBarnFit == null) return;
            try { farmBarnFit.Invoke(null, new object[] { barn }); }
            catch (Exception e) { Debug.LogWarning("[World] farm barn fit failed: " + (e.InnerException ?? e).Message); }
        }

        static readonly List<Transform> ShopFrames = new List<Transform>();

        /// <summary>
        /// Build-time check that a person (radius 0.3) and a horse (radius 0.45) can walk from the street through each
        /// shop doorway to the counter: steps along the door axis, finds the ground, and reports anything solid in the
        /// way with its name and size. Written to the build log (B212: "I can't go in the places in town").
        /// </summary>
        static void ProbeShopDoors()
        {
            Physics.SyncTransforms();
            foreach (var t in ShopFrames)
            {
                if (t == null) continue;
                foreach (float radius in new[] { 0.3f, 0.45f })
                {
                    var sb = new System.Text.StringBuilder();
                    string block = null;
                    float lastGround = float.NaN, maxStep = 0f;
                    for (float z = 10f; z >= 2.9f; z -= 0.25f)
                    {
                        Vector3 p = t.TransformPoint(new Vector3(0f, 0f, z));
                        float ground = float.NaN;
                        foreach (var h in Physics.RaycastAll(p + Vector3.up * 2.2f, Vector3.down, 6f, ~0, QueryTriggerInteraction.Ignore))
                            if (float.IsNaN(ground) || h.point.y > ground) ground = h.point.y;
                        if (float.IsNaN(ground)) { sb.Append($" z{z:F1}:none"); continue; }
                        if (!float.IsNaN(lastGround)) maxStep = Mathf.Max(maxStep, ground - lastGround);
                        lastGround = ground;
                        if (Mathf.Abs(z % 1f) < 0.01f) sb.Append($" z{z:F0}:{ground - t.position.y:F2}");
                        var hits = Physics.OverlapCapsule(new Vector3(p.x, ground + 0.40f + radius, p.z),
                            new Vector3(p.x, ground + 1.70f - radius, p.z), radius, ~0, QueryTriggerInteraction.Ignore);
                        if (hits.Length > 0 && block == null)
                            block = $"z {z:F2}: " + string.Join("; ", hits.Take(4).Select(c =>
                                $"{c.name} ({c.GetType().Name}) size {c.bounds.size.x:F2} x {c.bounds.size.y:F2} x {c.bounds.size.z:F2} at height {c.bounds.min.y - ground:F2}..{c.bounds.max.y - ground:F2}"));
                    }
                    Debug.Log($"[World] door probe {t.root.name}/{t.parent?.name} r{radius:F2}: {(block == null ? "CLEAR" : "BLOCKED at " + block)}; biggest step up {maxStep:F2}; ground{sb}");
                }
            }
            ShopFrames.Clear();
        }

        /// <summary>Explorable caves (B524): a warm point light at every CaveLight marker of the model (lanterns along
        /// the passage, one high in each chamber). No shadows; the cave is cut into pieces so each piece stays within
        /// URP's per-object light limit.</summary>
        static void LightCave(Transform cave)
        {
            int n = 0;
            foreach (var t in cave.GetComponentsInChildren<Transform>(true))
            {
                if (!t.name.StartsWith("CaveLight")) continue;
                var lamp = t.gameObject.AddComponent<Light>();
                lamp.type = LightType.Point;
                lamp.color = new Color(1f, 0.8f, 0.56f);
                lamp.intensity = 3.6f;                 // 2.4 to B1984: the rock between two lanterns sank into black
                lamp.range = 18f;
                lamp.shadows = LightShadows.None;
                // cave sound (B524): dripping water close by, outside sounds muffled, and a stony echo
                var zone = GameSound.AmbientZone.Create("Cave", t.position, 9f, 3f, 20, t);
                zone.halfHeight = 6f;
                var echo = t.gameObject.AddComponent<AudioReverbZone>();
                echo.reverbPreset = AudioReverbPreset.Cave;
                echo.minDistance = 7f;
                echo.maxDistance = 11f;
                n++;
            }
            // Gem veins (user: "Some caves should have gems to harvest randomly"): each CaveGem piece is a gather spot
            // of the economy thread's Economy.GatherSpot (added by reflection, as with RanchJump), crystal with a good
            // chance of a gem. Ids 9000 and up, apart from the economy's own numbered spots (saved picked days).
            var spotType = AppDomain.CurrentDomain.GetAssemblies().Select(asm => asm.GetType("Economy.GatherSpot")).FirstOrDefault(ty => ty != null);
            int caveNo = 0;
            int.TryParse(new string(cave.parent.name.Where(char.IsDigit).ToArray()), out caveNo);
            int gems = 0;
            foreach (var t in cave.GetComponentsInChildren<Transform>(true))
            {
                if (!t.name.StartsWith("CaveGem") || spotType == null) continue;
                var spot = t.gameObject.AddComponent(spotType);
                spotType.GetField("item")?.SetValue(spot, "crystal");
                spotType.GetField("id")?.SetValue(spot, 9000 + caveNo * 40 + gems);
                spotType.GetField("amount")?.SetValue(spot, 2);
                spotType.GetField("gemChance")?.SetValue(spot, 0.6f);
                spotType.GetField("mine")?.SetValue(spot, true);
                gems++;
            }
            Debug.Log($"[World] cave {cave.parent.name}: {n} lights, {gems} gem veins" + (spotType == null ? " (no Economy.GatherSpot)" : ""));
        }

        /// <summary>A soft round dot (white, alpha falling off from the middle) on an unlit see-through material: the
        /// street lamps' halo and their pool of light on the ground (WorldLamps tints it and sets its strength).</summary>
        static Material LampGlowMaterial()
        {
            const int N = 64;
            // Half floats (B2304): light is added in true color, where the faintest step of an 8-bit picture already shows
            // against the night as the hard edge of a disc.
            var tex = new Texture2D(N, N, TextureFormat.RGBAHalf, true) { name = "LampGlow", wrapMode = TextureWrapMode.Clamp };
            var px = new Color[N * N];
            for (int y = 0; y < N; y++)
                for (int x = 0; x < N; x++)
                {
                    float d = Mathf.Clamp01(Vector2.Distance(new Vector2(x + 0.5f, y + 0.5f), new Vector2(N / 2f, N / 2f)) / (N / 2f));
                    float a = Mathf.Pow(1f - d, 5f);                     // bright at the lamp, gone well before the edge
                    px[y * N + x] = new Color(1f, 1f, 1f, a);
                }
            tex.SetPixels(px); tex.Apply();
            Directory.CreateDirectory($"{Gen}/Materials");
            AssetDatabase.CreateAsset(tex, $"{Gen}/Materials/LampGlow.asset");
            var m = new Material(Shader.Find("Universal Render Pipeline/Unlit")) { name = "LampGlow" };
            m.SetTexture("_BaseMap", tex);
            m.SetColor("_BaseColor", Color.white);
            m.SetFloat("_Surface", 1f); m.SetFloat("_Blend", 0f);
            m.SetFloat("_SrcBlend", (float)UnityEngine.Rendering.BlendMode.SrcAlpha);
            m.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
            m.SetFloat("_ZWrite", 0f);
            m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
            m.SetOverrideTag("RenderType", "Transparent");
            m.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent + 5;
            AssetDatabase.CreateAsset(m, $"{Gen}/Materials/LampGlow.mat");
            return m;
        }

        // B1533: landmarks.json "carsFlat" lists parked cars (x, y, z, yaw, index into CarModels), the same order as
        // CAR_MODELS in Tools/world/build_landmarks.py (B2170: five of its SUVs are a sedan, hatchback, minivan or wagon here).
        static readonly string[] CarModels = { "VehSedan_silver", "VehCar_navy", "VehHatch_white", "VehTruck_gray", "VehSedan_black",
            "VehVan_maroon", "VehWagon_tan", "VehTruck_white", "VehCar_sage", "VehTruck_red", "VehTruck_forest" };

        /// <summary>B1533: the game's own SUVs and pickups in a landmark's parking bays. Up close the full model shows, from
        /// about 14 m a light copy (Tools/world/build_vehicle_lods.py), and past about 50 m nothing.</summary>
        static void AddCars(GameObject inst, string model)
        {
            if (!ModelCars.TryGetValue(model, out var cars)) return;
            var holder = new GameObject("ParkedCars").transform;
            holder.SetParent(inst.transform, false);
            int n = 0;
            for (int i = 0; i + 4 < cars.Length; i += 5)
            {
                string kind = CarModels[Mathf.Clamp((int)cars[i + 4], 0, CarModels.Length - 1)];
                var full = PrefabFor(kind);
                var low = AssetDatabase.LoadAssetAtPath<GameObject>(Art + "/Models/Vehicles/" + kind.Substring(3).Split('_')[0] + "Low.fbx");
                if (full == null || low == null) { Debug.LogWarning("[World] parked car model missing: " + kind); continue; }
                var car = new GameObject(kind);
                car.transform.SetParent(holder, false);
                car.transform.localPosition = new Vector3(cars[i], cars[i + 1], cars[i + 2]);
                car.transform.localRotation = Quaternion.Euler(0f, cars[i + 3], 0f);
                var near = (GameObject)PrefabUtility.InstantiatePrefab(full, car.transform);
                var far = (GameObject)PrefabUtility.InstantiatePrefab(low, car.transform);
                var nearR = near.GetComponentsInChildren<Renderer>(true);
                var farR = far.GetComponentsInChildren<Renderer>(true);
                var paints = nearR.SelectMany(r => r.sharedMaterials).Where(m => m != null).ToArray();
                foreach (var r in farR)
                {
                    var shared = r.sharedMaterials;
                    for (int k = 0; k < shared.Length; k++)
                    {
                        // the light copy keeps the model's own names ("Car_Body"); the painted ones end "..._Car_Body_navy"
                        string own = shared[k] != null ? "_" + shared[k].name.Split(' ')[0] : null;
                        var pm = own == null ? null : paints.FirstOrDefault(m => (m.name + "_").Contains(own + "_"));
                        if (pm != null) shared[k] = pm;
                    }
                    r.sharedMaterials = shared;
                    r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                }
                var lods = car.AddComponent<LODGroup>();
                lods.fadeMode = LODFadeMode.None;
                lods.SetLODs(new[] { new LOD(0.28f, nearR), new LOD(0.08f, farR) });
                lods.RecalculateBounds();
                var box = car.AddComponent<BoxCollider>();
                box.center = new Vector3(0f, 0.9f, 0f);
                box.size = new Vector3(1.9f, 1.6f, 4.6f);
                n++;
            }
            Debug.Log($"[World] parked cars in {model}: {n}");
        }

        /// <summary>A grazing animal of the world: WorldGraze plays its clip, and since it has no mesh filter for
        /// AddColliders, one body box keeps riders from passing through it (B1117).</summary>
        static void AddGrazer(GameObject inst, Vector3 size)
        {
            if (size.z > 2f) inst.transform.localScale = Vector3.Scale(inst.transform.localScale, new Vector3(1f, 1f, 1.14f));   // the bison: made from a horse, it stood as tall as it was long; a bull is longer (B1984)
            inst.AddComponent<WorldGraze>();
            var body = inst.AddComponent<BoxCollider>();
            body.center = new Vector3(0f, size.y / 2f + 0.15f, 0f);
            body.size = size;
        }

        // B1545: landmarks.json "animalsFlat" lists a landmark's animals (x, y, z, yaw, ZooAnimals.Kind, roam in meters).
        static readonly Dictionary<string, float[]> ModelAnimals = new Dictionary<string, float[]>();

        /// <summary>B1545: the City Zoo's animals. Zebras and bison are their own grazing models; the birds are put together
        /// from the parts in ZooBirds.fbx and moved by World.ZooAnimals. Small ones are drawn only up to a fair distance.</summary>
        static void AddAnimals(GameObject inst, string model)
        {
            if (!ModelAnimals.TryGetValue(model, out var list)) return;
            var proto = PrefabFor("ZooBirds");
            var parts = new Dictionary<string, GameObject>();
            if (proto != null)
                foreach (var r in proto.GetComponentsInChildren<MeshRenderer>(true)) parts[r.name] = r.gameObject;
            var holder = new GameObject("ZooBirds");
            holder.transform.SetParent(inst.transform, false);
            var birds = new List<Transform>(); var kinds = new List<ZooAnimals.Kind>(); var homes = new List<Vector3>();
            var roam = new List<float>(); var partA = new List<Transform>(); var partB = new List<Transform>();
            Transform Part(string name, Transform under, Vector3 at)
            {
                if (!parts.TryGetValue(name, out var src)) { Debug.LogWarning("[World] zoo bird part missing: " + name); return null; }
                var go = UnityEngine.Object.Instantiate(src, under);
                go.name = name;
                go.transform.localPosition = at;
                go.transform.localRotation = Quaternion.identity;
                return go.transform;
            }
            int herd = 0;
            for (int i = 0; i + 5 < list.Length; i += 6)
            {
                var at = new Vector3(list[i], list[i + 1], list[i + 2]);
                var turn = Quaternion.Euler(0f, list[i + 3], 0f);
                var kind = (ZooAnimals.Kind)(int)list[i + 4];
                if (kind == ZooAnimals.Kind.Zebra || kind == ZooAnimals.Kind.Bison)
                {
                    var src = PrefabFor(kind.ToString());
                    if (src == null) continue;
                    var spot = new GameObject(kind.ToString()).transform;
                    spot.SetParent(inst.transform, false);
                    spot.localPosition = at;
                    spot.localRotation = turn;
                    var beast = (GameObject)PrefabUtility.InstantiatePrefab(src, spot);
                    beast.transform.localPosition = Vector3.zero;
                    AddGrazer(beast, kind == ZooAnimals.Kind.Bison ? new Vector3(1.0f, 1.6f, 2.2f) : new Vector3(0.7f, 1.2f, 1.9f));
                    Cull(spot.gameObject, 0.012f);
                    herd++;
                    continue;
                }
                var bird = new GameObject(kind.ToString()).transform;
                bird.SetParent(holder.transform, false);
                bird.localPosition = at;
                bird.localRotation = turn;
                string body = kind == ZooAnimals.Kind.PenguinWalk || kind == ZooAnimals.Kind.PenguinSwim ? "Penguin" : kind.ToString();
                if (Part(body, bird, Vector3.zero) == null) { UnityEngine.Object.DestroyImmediate(bird.gameObject); continue; }
                Transform a = null, b = null;
                if (kind == ZooAnimals.Kind.Flamingo || kind == ZooAnimals.Kind.FlamingoFeed)
                    a = Part(kind + "Neck", bird, new Vector3(0f, 0.88f, 0.17f));                      // where the neck joins the body
                else if (kind == ZooAnimals.Kind.MacawRedFly || kind == ZooAnimals.Kind.MacawBlueFly)
                {
                    string wing = kind == ZooAnimals.Kind.MacawRedFly ? "MacawRedWing" : "MacawBlueWing";
                    // the model reaches out along Blender +x, Unity -x; the other wing is its mirror image
                    a = Pivot("Left", bird, new Vector3(-0.04f, 0.03f, 0.06f));
                    b = Pivot("Right", bird, new Vector3(0.04f, 0.03f, 0.06f));
                    Part(wing, a, Vector3.zero);
                    var mirror = Part(wing, b, Vector3.zero);
                    if (mirror != null) mirror.localScale = Vector3.Scale(mirror.localScale, new Vector3(-1f, 1f, 1f));
                }
                if (kind == ZooAnimals.Kind.PenguinSwim) bird.localPosition = at + new Vector3(0f, 0f, list[i + 5]);
                else if (kind >= ZooAnimals.Kind.MacawRedFly) bird.localPosition = at + new Vector3(0f, 0f, list[i + 5]);
                if (kind == ZooAnimals.Kind.PenguinSwim) bird.localRotation = Quaternion.Euler(0f, 90f, 0f) * Quaternion.Euler(80f, 0f, 0f);
                else if (kind >= ZooAnimals.Kind.MacawRedFly) bird.localRotation = Quaternion.Euler(0f, 90f, 0f);
                foreach (var r in bird.GetComponentsInChildren<MeshRenderer>(true))
                    r.shadowCastingMode = kind >= ZooAnimals.Kind.MacawRed || kind == ZooAnimals.Kind.PenguinSwim
                        ? UnityEngine.Rendering.ShadowCastingMode.Off : UnityEngine.Rendering.ShadowCastingMode.On;
                Cull(bird.gameObject, 0.01f);
                birds.Add(bird); kinds.Add(kind); homes.Add(at); roam.Add(list[i + 5]); partA.Add(a); partB.Add(b);
            }
            var zoo = holder.AddComponent<ZooAnimals>();
            zoo.birds = birds.ToArray(); zoo.kinds = kinds.ToArray(); zoo.homes = homes.ToArray(); zoo.roam = roam.ToArray();
            zoo.partA = partA.ToArray(); zoo.partB = partB.ToArray();
            Debug.Log($"[World] animals in {model}: {herd} grazing, {birds.Count} birds");
        }

        static Transform Pivot(string name, Transform under, Vector3 at)
        {
            var t = new GameObject(name).transform;
            t.SetParent(under, false);
            t.localPosition = at;
            return t;
        }

        /// <summary>Draws the object only while it is taller than the given share of the screen.</summary>
        /// <summary>
        /// A street lamp is about 4,600 triangles, and 77 of them stand within 250 m of the Bandshell (Android frame rate,
        /// B2042). Past about 65 m (under 6% of the screen high) a stand-in of 44 triangles takes over: a six-sided post
        /// and a box for the lantern, in the lamp's own paint, with no shadow; under 1.2% nothing is drawn.
        /// </summary>
        static void LampStandIn(GameObject inst)
        {
            if (inst.GetComponent<LODGroup>() != null) return;
            var near = inst.GetComponentsInChildren<MeshRenderer>(true);
            if (near.Length == 0) return;
            var box = near[0].bounds;
            foreach (var r in near) box.Encapsulate(r.bounds);
            Vector3 lo = inst.transform.InverseTransformPoint(box.min), hi = inst.transform.InverseTransformPoint(box.max);
            Vector3 min = Vector3.Min(lo, hi), max = Vector3.Max(lo, hi);
            float h = max.y - min.y;
            if (h < 1f) return;
            string path = Gen + "/Meshes/StreetLamp_Far.asset";
            var mesh = AssetDatabase.LoadAssetAtPath<Mesh>(path);
            if (mesh == null)
            {
                var v = new List<Vector3>(); var t = new List<int>();
                Vector3 c = new Vector3((min.x + max.x) * 0.5f, 0f, (min.z + max.z) * 0.5f);
                float post = 0.07f, topY = max.y - h * 0.16f;
                for (int i = 0; i < 6; i++)
                {
                    float a0 = i * Mathf.PI / 3f, a1 = (i + 1) * Mathf.PI / 3f;
                    Vector3 p0 = c + new Vector3(Mathf.Cos(a0), 0f, Mathf.Sin(a0)) * post, p1 = c + new Vector3(Mathf.Cos(a1), 0f, Mathf.Sin(a1)) * post;
                    int k = v.Count;
                    v.Add(p0 + Vector3.up * min.y); v.Add(p1 + Vector3.up * min.y); v.Add(p1 + Vector3.up * topY); v.Add(p0 + Vector3.up * topY);
                    t.AddRange(new[] { k, k + 2, k + 1, k, k + 3, k + 2 });
                }
                // the lantern: a box over the top sixth, no wider than the lamp itself
                float hx = Mathf.Min((max.x - min.x) * 0.5f, 0.3f), hz = Mathf.Min((max.z - min.z) * 0.5f, 0.3f);
                Vector3 b0 = new Vector3(c.x - hx, topY, c.z - hz), b1 = new Vector3(c.x + hx, max.y, c.z + hz);
                Vector3[] q = {
                    new Vector3(b0.x, b0.y, b0.z), new Vector3(b1.x, b0.y, b0.z), new Vector3(b1.x, b0.y, b1.z), new Vector3(b0.x, b0.y, b1.z),
                    new Vector3(b0.x, b1.y, b0.z), new Vector3(b1.x, b1.y, b0.z), new Vector3(b1.x, b1.y, b1.z), new Vector3(b0.x, b1.y, b1.z) };
                int[][] faces = { new[] { 0, 1, 5, 4 }, new[] { 1, 2, 6, 5 }, new[] { 2, 3, 7, 6 }, new[] { 3, 0, 4, 7 }, new[] { 4, 5, 6, 7 }, new[] { 3, 2, 1, 0 } };
                foreach (var f in faces)
                {
                    int k = v.Count;
                    foreach (int i in f) v.Add(q[i]);
                    t.AddRange(new[] { k, k + 2, k + 1, k, k + 3, k + 2 });
                }
                mesh = new Mesh { name = "StreetLamp_Far" };
                mesh.SetVertices(v); mesh.SetTriangles(t, 0);
                mesh.RecalculateNormals(); mesh.RecalculateBounds();
                // Faces wound the wrong way round are flipped so every face looks out from the post.
                var nrm = mesh.normals; var tri = mesh.triangles; bool flip = false;
                for (int i = 0; i < tri.Length; i += 3)
                {
                    Vector3 mid = (v[tri[i]] + v[tri[i + 1]] + v[tri[i + 2]]) / 3f, n = Vector3.Cross(v[tri[i + 1]] - v[tri[i]], v[tri[i + 2]] - v[tri[i]]);
                    Vector3 out_ = mid - new Vector3(c.x, mid.y < topY - 0.01f ? mid.y : (topY + max.y) * 0.5f, c.z);
                    if (Vector3.Dot(n, out_) < 0f) { (tri[i + 1], tri[i + 2]) = (tri[i + 2], tri[i + 1]); flip = true; }
                }
                if (flip) { mesh.triangles = tri; mesh.RecalculateNormals(); }
                if (!AssetDatabase.IsValidFolder(Gen + "/Meshes")) AssetDatabase.CreateFolder(Gen, "Meshes");
                AssetDatabase.CreateAsset(mesh, path);
            }
            var far = new GameObject("StreetLamp_Far");
            far.transform.SetParent(inst.transform, false);
            far.AddComponent<MeshFilter>().sharedMesh = mesh;
            var fr = far.AddComponent<MeshRenderer>();
            fr.sharedMaterial = near[0].sharedMaterials.FirstOrDefault(m => m != null && !m.name.Contains("glass") && !m.name.Contains("bulb")) ?? near[0].sharedMaterial;
            fr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            var lg = inst.AddComponent<LODGroup>();
            lg.fadeMode = LODFadeMode.None;
            lg.SetLODs(new[] { new LOD(0.06f, near.Cast<Renderer>().ToArray()), new LOD(0.012f, new Renderer[] { fr }) });
            lg.RecalculateBounds();
        }

        /// <summary>Country and town models with a light far copy and their furniture split off, drawn like the landmarks (see PrefabFor).</summary>
        static readonly HashSet<string> LightFar = new HashSet<string> { "House1", "House2", "House3", "House4", "House5", "House6", "House7", "House8",
            "HomesteadShed", "DesertHouse1", "DesertHouse2", "WinterHouse1", "WinterHouse2",
            // the generic city buildings (B2067): about 1,100 of them, 14 to 17 draw calls each; the far copy is 8 to 10
            "CityLow1", "CityLow2", "CityLow3", "CityMid1", "CityMid2", "CityMid3", "CityTower1", "CityTower2", "CityTower3",
            // the city's ground blocks (B2071): 515 blocks of five materials; the far copy is asphalt and paving
            "CityBlock", "CityRoadSide", "CityLawnBlock", "CityLawnCorner", "CityCanalBlock", "CityCanalEnd",
            // the Ridge farm buildings (B2069): 22 to 31 draw calls a shell, and more for the creepers and barrels
            "RidgeChapel", "RidgeWinery", "RidgeTasting", "RidgeCellar", "RidgeBarn", "RidgeBunkhouse", "RidgeHouse" };

        /// <summary>The Ridge farm buildings: every part that is not a room or the far copy is part of the near look.</summary>
        static readonly HashSet<string> RidgeFar = new HashSet<string> { "RidgeChapel", "RidgeWinery", "RidgeTasting", "RidgeCellar", "RidgeBarn", "RidgeBunkhouse", "RidgeHouse" };

        /// <summary>
        /// A prop of several objects with a light copy, &lt;model&gt;_Far (Android frame rate, Jan 1, 2027, B2069;
        /// build_town_art.py far_join and campfire_far). Every other renderer is drawn while the prop is big on screen, then
        /// only the copy. A hoodoo (rock core and scanned cladding, 25,800 triangles) switches under 12% of the screen high,
        /// about 70 m, to 5,100 triangles. A campfire (33 draw calls: five flame tongues of three layers, six smoke puffs,
        /// eight sparks) switches under 5%, about 30 m, to its ring at a third of the triangles with two of the moving
        /// tongues and two puffs (11 draw calls), and is not drawn under 0.4%.
        /// </summary>
        static void WholeFar(GameObject inst, string model)
        {
            var all = inst.GetComponentsInChildren<MeshRenderer>(true);
            var far = all.FirstOrDefault(r => r.name.EndsWith("_Far"));
            if (far == null || inst.GetComponent<LODGroup>() != null) return;
            bool fire = model == "Campfire", flower = model == "Sunflower", reeds = model == "ReedBelt", salt = model == "SaltPatch", marram = model == "MarramClump", red = model == "RedBoulders" || model == "RedSlab" || model == "RedCap";
            var farSet = new List<Renderer> { far };
            if (fire)
            {
                farSet.AddRange(all.Where(r => r.name == "Flame0" || r.name == "Flame2" || r.name == "Smoke0" || r.name == "Smoke3"));
                far.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            }
            var lg = inst.AddComponent<LODGroup>();
            lg.fadeMode = LODFadeMode.None;
            // Four rows of sunflowers (4.5 m across, about 340 in the field, B1984): the full plants over 22% of the screen high, about 12 m on a phone, then 34 triangles a plant.
            // A stretch of reed bed (4.4 m, B1984): the full bed over 7% of the screen high, about 35 m on a phone, then a few broad blades, nothing under 0.8%.
            // A patch of salt plants (3 m, ankle to knee high, B1984): every sprig over 9% of the screen high, about 28 m, then the light copy, nothing under 2.5%.
            // A clump of marram (2 m, B1984): every blade over 11% of the screen high, about 18 m, then the light copy, nothing under 0.9%.
            // Fallen red blocks (5 m across, 2,400 of them, B1984): every bed and crack over 14% of the screen high, about 35 m on a phone, then the light copy, nothing under 0.6%.
            if (flower || reeds || salt || marram) far.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            lg.SetLODs(new[] { new LOD(fire ? 0.05f : flower ? 0.22f : reeds ? 0.07f : salt ? 0.09f : marram ? 0.11f : red ? 0.14f : 0.12f, all.Where(r => r != far).Cast<Renderer>().ToArray()), new LOD(fire ? 0.004f : flower ? 0.003f : reeds ? 0.008f : salt ? 0.025f : marram ? 0.009f : red ? 0.006f : 0.002f, farSet.ToArray()) });
            lg.RecalculateBounds();
        }

        /// <summary>How big on screen a building's inside keeps drawing: a landmark's halls to 35% of the screen high, a home's room to 30%
        /// (a generic city building has no inside: the first step only has to be above ShellShare).</summary>
        static float InsideShare(string model) => model.StartsWith("LM_") || model.StartsWith("Lm") ? 0.35f : CityGround(model) ? 0.95f : model.StartsWith("City") ? 0.50f : RidgeFar.Contains(model) ? 0.10f : 0.30f;

        /// <summary>The city's flat ground blocks, 74 m across: their curb, cobble band and center line show to half the screen wide, about 130 m.</summary>
        static bool CityGround(string model) => model == "CityBlock" || model == "CityRoadSide" || model.StartsWith("CityLawn") || model.StartsWith("CityCanal");

        /// <summary>The city's plain buildings, whose shop floor and trim are cut stone (B2187, Tools/city/make_city_stone.py).</summary>
        static bool CityStone(string model) => model.StartsWith("CityLow") || model.StartsWith("CityMid") || model.StartsWith("CityTower");

        /// <summary>The towns' houses and stores, all built by build_town_art.py's house() with their windows at the same places, which
        /// make_house_glass.py draws curtains for (B2218). Not the city's stores, which are built as city buildings.</summary>
        static bool TownHouse(string model) => model.StartsWith("House") || model.StartsWith("WinterHouse") || model.StartsWith("DesertHouse") ||
            model.StartsWith("Shop_") && !CityStores.Contains(model.Substring(5));
        static readonly HashSet<string> CityStores = new HashSet<string> { "Nora", "Owen", "Ida", "Leo", "Bea", "Cal", "Gus", "Vera", "Finn", "Jade", "Ben", "Gwen", "Hotel" };

        /// <summary>The tall towers (B2071): 10% of the screen high is over a kilometer off for a 150 m tower, so its 200 to 350 draw
        /// calls were drawn from all over the city. Their far copies take over under 30% of the screen high, about 500 m (half that on a phone).</summary>
        static readonly HashSet<string> TallFar = new HashSet<string> { "LM_Skyscraper", "LM_GlassTower", "LM_TVTower", "LM_DowntownTower", "LM_HotelTower", "LM_ApartmentTowers" };

        /// <summary>How small on screen the full shell is still drawn before the far copy takes over: 10% of the screen high, and 25% for
        /// the generic city buildings (about 70 m for a four-story one, 120 m for a ten-story one), which stand by the hundred.</summary>
        static float ShellShare(string model) => TallFar.Contains(model) ? 0.30f : CityGround(model) ? 0.50f : model.StartsWith("City") ? 0.25f : RidgeFar.Contains(model) ? 0.07f : 0.10f;

        /// <summary>The share of the screen under which a small, much-placed prop is not drawn (B2072), or 0 for every other model.</summary>
        static float SmallCull(string model) =>
            model == "FenceRail" || model == "FenceRailPost" ? 0.008f : model == "PicketFence" ? 0.006f : model == "XcLog" ? 0.01f : model == "DuneGrass" ? 0.004f : model == "FernPatch" ? 0.012f : model == "DeadFall" ? 0.01f : model == "SnowRocks" ? 0.008f : model == "CanyonGrass" ? 0.006f : 
            model == "ReedBed" ? 0.030f : model == "BankGravel" ? 0.03f : model == "LilyPads" ? 0.014f : model == "PondLog" || model == "RiverSnag" ? 0.008f : model == "CampTripod" ? 0.012f : model == "ShellScatter" ? 0.02f : model == "BankWillow" || model == "BankWillowBare" ? 0.015f : model == "PalmYoung" ? 0.008f : model == "PicnicSpread" ? 0.006f : model == "Bramble" ? 0.014f : model == "PorchChair" ? 0.012f : model == "GrapeCrate" || model == "XcCordwood" ? 0.01f : model == "LaundryLine" ? 0.01f : 0f;   // the river's banks and the oasis grove (B1984)

        /// <summary>A stand of kelp 11 m tall (B1984): its full blades while it is over 30% of the screen high, about 35 m, then the
        /// light copy Kelp_Far (build_mer_life.py), and nothing under 4%, where the murk has swallowed it. Coral heads work the same way.</summary>
        static void KelpFar(GameObject inst, float near = 0.30f, float gone = 0.04f)
        {
            if (inst.GetComponentInChildren<LODGroup>(true) != null) return;
            var all = inst.GetComponentsInChildren<Renderer>(true);
            var far = all.Where(r => r.name.EndsWith("_Far")).ToArray();
            if (far.Length == 0) { Cull(inst, gone); return; }
            var lods = inst.AddComponent<LODGroup>();
            lods.fadeMode = LODFadeMode.None;
            lods.SetLODs(new[] { new LOD(near, all.Except(far).ToArray()), new LOD(gone, far) });
            lods.RecalculateBounds();
        }

        static void Cull(GameObject go, float share)
        {
            var lods = go.AddComponent<LODGroup>();
            lods.fadeMode = LODFadeMode.None;
            lods.SetLODs(new[] { new LOD(share, go.GetComponentsInChildren<Renderer>(true)) });
            lods.RecalculateBounds();
        }

        /// <summary>B1552: a landmark's own outdoor lamps that light the ground after dark (landmarks.json "nightFlat": x, y, z
        /// of the foot and the height of the light, in the model's own space; a height below zero has no halo).</summary>
        static void LandmarkNightLamps(Prop[] props, ref Vector3[] lampAt, ref float[] headAt)
        {
            string lmJson = Path.GetFullPath(Data + "/landmarks.json");
            if (!File.Exists(lmJson) || props == null) return;
            var sets = (JsonUtility.FromJson<LmFile>(File.ReadAllText(lmJson)).landmarks ?? new LmSet[0])
                .Where(l => l.nightFlat != null && l.nightFlat.Length >= 4).ToDictionary(l => l.m, l => l.nightFlat);
            var at = new List<Vector3>(lampAt);
            var head = new List<float>(headAt);
            foreach (var p in props)
            {
                if (!sets.TryGetValue(p.m, out var n)) continue;
                var turn = Quaternion.Euler(0f, p.r, 0f);
                for (int i = 0; i + 3 < n.Length; i += 4)
                {
                    at.Add(new Vector3(p.x, p.y, p.z) + turn * new Vector3(n[i], n[i + 1], n[i + 2]));
                    head.Add(n[i + 3]);
                }
            }
            lampAt = at.ToArray(); headAt = head.ToArray();
        }

        /// <summary>B1663 (user, Dec 26: "Entrance to ranch house at night"): the lanterns by the doors of the ranch house and its
        /// copies (build_house.py, lantern()), and a light under the porch of every other home that has one.</summary>
        static void HouseNightLamps(Prop[] props, ref Vector3[] lampAt, ref float[] headAt)
        {
            const float head = -2.1f;                                // WorldLamps: a small lantern's light, no halo
            var at = new List<Vector3>(lampAt);
            var heads = new List<float>(headAt);
            void Add(Vector3 foot) { at.Add(foot); heads.Add(head); }
            void Doors(Vector3 pos, Quaternion turn)                 // in front of the front door and beside the kitchen door
            {
                Add(pos + turn * new Vector3(0f, 0.72f, 5.5f));          // far enough out not to scorch the wall over the door (B1695)
                Add(pos + turn * new Vector3(-5.9f, 0.72f, 1.2f));
            }
            var own = UnityEngine.Object.FindFirstObjectByType<global::Ranch.RanchHouse>(FindObjectsInactive.Include);
            if (own != null) Doors(own.transform.position, own.transform.rotation);
            foreach (var p in props ?? new Prop[0])
            {
                var pos = new Vector3(p.x, p.y, p.z);
                var turn = Quaternion.Euler(0f, p.r, 0f);
                if (p.m == "ranch:House") { Doors(pos, turn); continue; }
                if (!p.m.Contains("House") || !ModelBoxes.TryGetValue(p.m, out var b)) continue;
                float x0 = float.MaxValue, x1 = float.MinValue, z = 0f, low = 0f;
                int posts = 0;
                for (int i = 0; i + 5 < b.Length; i += 6)            // the porch posts, as in AddColliders
                {
                    if (Mathf.Abs(Mathf.Abs(b[i + 3]) - 0.14f) > 0.02f || Mathf.Abs(Mathf.Abs(b[i + 4]) - 2.62f) > 0.05f || Mathf.Abs(Mathf.Abs(b[i + 5]) - 0.14f) > 0.02f) continue;
                    x0 = Mathf.Min(x0, b[i]); x1 = Mathf.Max(x1, b[i]); z = b[i + 2]; low = b[i + 1] - 1.31f; posts++;
                }
                if (posts >= 2) Add(pos + turn * new Vector3((x0 + x1) / 2f, low + 0.1f, z - Mathf.Sign(z) * 0.9f));
            }
            lampAt = at.ToArray(); headAt = heads.ToArray();
            Debug.Log($"[World] house lanterns that light at night: {heads.Count(h => h == head)}");
        }

        /// <summary>An unseen wall 4.8 m tall along the railing of a lookout tower's deck (B1705), as the Observation Tower's
        /// glass is: the rails are footholds, so a player could hop up them, and from the stair railing onto the shelter's roof (its
        /// ridge is 3.1 m over the deck), and over the edge.</summary>
        static void GuardDeck(Transform tower, float deck = 12f, float tall = 4.8f, float edge = 3.22f)
        {
            for (int k = 0; k < 4; k++)
            {
                float s = k < 2 ? 1f : -1f;
                var wall = tower.gameObject.AddComponent<BoxCollider>();
                bool side = k % 2 == 0;
                wall.center = new Vector3(side ? s * edge : 0f, deck + tall / 2f, side ? 0f : s * edge);
                wall.size = new Vector3(side ? 0.12f : 2f * edge + 0.12f, tall, side ? 2f * edge + 0.12f : 0.12f);
            }
        }

        /// <summary>B1555: the world's trees without the ones standing on a landmark that lays out its own garden
        /// (landmarks.json "clearFlat": half its width and depth): park trees grew through the glasshouses.</summary>
        public static float[] ClearTrees(float[] trees)
        {
            string lmJson = Path.GetFullPath(Data + "/landmarks.json"), json = Path.GetFullPath(Data + "/props.json");
            if (!File.Exists(lmJson) || !File.Exists(json)) return trees;
            var sets = (JsonUtility.FromJson<LmFile>(File.ReadAllText(lmJson)).landmarks ?? new LmSet[0])
                .Where(l => l.clearFlat != null && l.clearFlat.Length >= 2).ToDictionary(l => l.m, l => l.clearFlat);
            sets["LookoutTower"] = new[] { 8f, 8f };              // none inside a lookout tower or its stairs (B1705)
            sets["CityLawnBlock"] = new[] { 27f, 27f };           // the small parks' trees are planted to their walks (B2241, CityLawnParks.Trees)
            var lots = JsonUtility.FromJson<PropFile>(File.ReadAllText(json)).props.Where(p => sets.ContainsKey(p.m)).ToArray();
            var o = new List<float>(trees.Length);
            var grates = Grates();
            for (int i = 0; i + 4 < trees.Length; i += 5)
            {
                bool on = InGrate(grates, trees[i], trees[i + 1])        // a street tree stands there instead (B1836)
                    || CityLife.EditorTools.CityLawnParks.OnCentralPaving(trees[i], trees[i + 1]);      // or a walk (B2273)
                foreach (var p in lots)
                {
                    if (Mathf.Abs(trees[i] - p.x) > 90f || Mathf.Abs(trees[i + 1] - p.z) > 90f) continue;
                    var at = Quaternion.Euler(0f, -p.r, 0f) * new Vector3(trees[i] - p.x, 0f, trees[i + 1] - p.z);
                    var half = sets[p.m];
                    if (Mathf.Abs(at.x) < half[0] && Mathf.Abs(at.z) < half[1]) { on = true; break; }
                }
                if (!on) for (int k = 0; k < 5; k++) o.Add(trees[i + k]);
            }
            return o.ToArray();
        }

        /// <summary>B1545: real terrain trees that belong to a landmark (landmarks.json "treesFlat": x, z, kind, scale, yaw in
        /// the model's own space), as world.json tree entries (x, z, kind, scale, yaw) for WorldBuilder to plant.</summary>
        public static List<float> LandmarkTrees()
        {
            var o = new List<float>();
            string lmJson = Path.GetFullPath(Data + "/landmarks.json"), json = Path.GetFullPath(Data + "/props.json");
            if (!File.Exists(lmJson) || !File.Exists(json)) return o;
            var sets = (JsonUtility.FromJson<LmFile>(File.ReadAllText(lmJson)).landmarks ?? new LmSet[0])
                .Where(l => l.treesFlat != null && l.treesFlat.Length >= 5).ToDictionary(l => l.m, l => l.treesFlat);
            foreach (var p in JsonUtility.FromJson<PropFile>(File.ReadAllText(json)).props)
            {
                if (p.m == "CityLawnBlock") o.AddRange(CityLife.EditorTools.CityLawnParks.Trees(p.x, p.z));      // B2241
                if (!sets.TryGetValue(p.m, out var t)) continue;
                var turn = Quaternion.Euler(0f, p.r, 0f);
                for (int i = 0; i + 4 < t.Length; i += 5)
                {
                    var at = turn * new Vector3(t[i], 0f, t[i + 1]);
                    o.AddRange(new[] { p.x + at.x, p.z + at.z, t[i + 2], t[i + 3], t[i + 4] });
                }
            }
            return o;
        }

        /// <summary>More life in the sea city (B1569, user Dec 29, 2026: "More life in sea city"): the painted reef fish of
        /// Swimmers.fbx in schools of one kind over the Coral Garden, round the plaza's clam, between the domes and over
        /// the coral fields, eagle rays gliding over the roofs, and moon jellies drifting high above. Each kind keeps to a
        /// box of open water chosen clear of the domes, spires and arches (make_world.py's sea-city layout), in the order
        /// min x, y, z, max x, y, z, count, kind, size, measured from the city's middle on its floor. World.TankSwimmers
        /// moves them, and neither draws nor moves them while the camera is away from the city.</summary>
        static void AddSeaCityLife(Transform parent, Vector3 center)
        {
            var sw = new List<float>();
            void Box(float deg, float rad, float half, float y0, float y1, int count, int kind, float size)
            {
                float x = rad * Mathf.Cos(deg * Mathf.Deg2Rad), z = rad * Mathf.Sin(deg * Mathf.Deg2Rad);
                sw.AddRange(new[] { x - half, y0, z - half, x + half, y1, z + half, count, kind, size });
            }
            Box(135f, 80f, 11f, 0.8f, 4.6f, 20, TankSwimmers.Fish, 0.8f);                        // Coral Garden
            Box(0f, 0f, 12f, 3.8f, 6.6f, 14, TankSwimmers.Fish, 0.85f);                          // over the plaza's clam, above heads
            foreach (float deg in new[] { 60f, 120f, 240f, 300f })                               // the gaps between the domes
                Box(deg, 30f, 5f, 0.8f, 4f, 6, TankSwimmers.Fish, 0.7f);
            foreach (var (deg, rad) in new[] { (20f, 62f), (160f, 75f), (250f, 60f), (290f, 62f) })   // the coral and kelp fields
                Box(deg, rad, 8f, 0.8f, 5f, 10, TankSwimmers.Fish, 0.8f);
            Box(0f, 0f, 44f, 10.5f, 13f, 3, TankSwimmers.Ray, 2.2f);                             // rays over the roofs, inside the spires
            Box(60f, 40f, 30f, 14f, 21f, 5, TankSwimmers.Jelly, 1.3f);                           // jellies above everything built
            Box(240f, 40f, 30f, 14f, 21f, 5, TankSwimmers.Jelly, 1.3f);
            var holder = new GameObject("MerCity Life");
            holder.transform.SetParent(parent, false);
            holder.transform.position = center;
            ModelSwim["MerCity Life"] = sw.ToArray();
            AddSwimmers(holder, "MerCity Life");
            var ts = holder.GetComponentInChildren<TankSwimmers>();
            if (ts == null) return;
            ts.wakeDistance = 150f;
            ts.spread = 2.2f;
            ts.hideAsleep = true;
        }

        /// <summary>The aquarium's painted reef fish for the schools in open water (B1984): plain gray spindles before.</summary>
        static void PaintFish(WorldFish fish)
        {
            var proto = PrefabFor("Swimmers");
            if (proto == null) return;
            var parts = new Dictionary<string, MeshFilter>();
            foreach (var mf in proto.GetComponentsInChildren<MeshFilter>(true)) parts[mf.name] = mf;
            var kinds = new List<Mesh>();
            foreach (string kind in new[] { "Swim_jack", "Swim_yellowtang", "Swim_bluetang", "Swim_parrot", "Swim_butterfly", "Swim_gramma", "Swim_idol" })
                if (parts.TryGetValue(kind, out var mf) && mf.sharedMesh != null) kinds.Add(mf.sharedMesh);
            if (kinds.Count == 0) { Debug.LogWarning("[World] no reef fish in Swimmers.fbx: the sea's schools stay plain"); return; }
            fish.kinds = kinds.ToArray();
            fish.skin = Mat("t_fishskin");
        }

        /// <summary>The sea city's turtles, crabs, sea stars and seahorses (B1569): copies of SeaCritters.fbx
        /// (Tools/world/build_sea_critters.py). Three green turtles circle the city between the domes and the spires;
        /// eight crabs walk the plaza's tiles; sea stars lie on the plaza's rim and on the sea floor in the Coral Garden
        /// and the coral fields, each set on the ground under it; seahorses hover in the Coral Garden. World.SeaCritters
        /// moves them. No shadows, no colliders.</summary>
        static void AddSeaCityCritters(Transform parent, Vector3 center)
        {
            var proto = PrefabFor("SeaCritters");
            if (proto == null) { Debug.LogWarning("[World] SeaCritters model missing: the sea city has no turtles, crabs or sea stars"); return; }
            var parts = new Dictionary<string, GameObject>();
            foreach (var r in proto.GetComponentsInChildren<MeshRenderer>(true))
                if (!parts.ContainsKey(r.name)) parts[r.name] = r.gameObject;
            var holder = new GameObject("MerCity Critters");
            holder.transform.SetParent(parent, false);
            holder.transform.position = center;
            var sc = holder.AddComponent<SeaCritters>();
            var rnd = new System.Random(1569);
            float R(float a, float b) => a + (float)rnd.NextDouble() * (b - a);
            Transform Copy(string part, Vector3 local, float yaw, float size)
            {
                if (!parts.TryGetValue(part, out var src)) return null;
                var f = UnityEngine.Object.Instantiate(src, holder.transform);
                f.name = part;
                foreach (var mr in f.GetComponentsInChildren<MeshRenderer>(true))
                {
                    mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                    mr.receiveShadows = false;
                }
                foreach (var c in f.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
                f.transform.localPosition = local;
                f.transform.localRotation = Quaternion.Euler(0f, yaw, 0f);
                f.transform.localScale = Vector3.one * size;
                return f.transform;
            }
            Vector3 Polar(float deg, float rad, float y) => new Vector3(rad * Mathf.Cos(deg * Mathf.Deg2Rad), y, rad * Mathf.Sin(deg * Mathf.Deg2Rad));
            // on the sea floor outside the plaza: the ground's own height there, measured from the city's floor
            Vector3 OnFloor(Vector3 local) { local.y = WorldBuilder.GroundAt(center.x + local.x, center.z + local.z) - center.y; return local; }

            var turtles = new List<Transform>(); var tr = new List<float>(); var th = new List<float>();
            foreach (var (rad, y, deg) in new[] { (42f, 7.2f, 20f), (44.5f, 9.4f, 150f), (40.5f, 6.4f, 265f) })     // domes reach 36 m out, spires start at 48
            {
                var t = Copy("Sea_turtle", Polar(deg, rad, y), 0f, R(1.0f, 1.25f));
                if (t != null) { turtles.Add(t); tr.Add(rad); th.Add(y); }
            }
            var crabs = new List<Transform>();
            for (int k = 0; k < 8; k++)
            {
                var c = Copy("Sea_crab", Polar(R(0f, 360f), R(5f, 13f), sc.crabY), R(0f, 360f), R(0.9f, 1.4f));
                if (c != null) crabs.Add(c);
            }
            int stars = 0;
            for (int k = 0; k < 7; k++)                                                          // on the plaza's tiles, near the rim
                if (Copy("Sea_star", Polar(R(0f, 360f), R(9f, 14f), sc.crabY), R(0f, 360f), R(0.8f, 1.3f)) != null) stars++;
            foreach (var (deg, rad, n) in new[] { (135f, 80f, 7), (20f, 62f, 3), (160f, 75f, 3), (250f, 60f, 3), (290f, 62f, 3) })
                for (int k = 0; k < n; k++)
                    if (Copy("Sea_star", OnFloor(Polar(deg, rad, 0f) + new Vector3(R(-7f, 7f), 0f, R(-7f, 7f))), R(0f, 360f), R(0.8f, 1.4f)) != null) stars++;
            var horses = new List<Transform>();
            for (int k = 0; k < 7; k++)                                                          // the Coral Garden, between its lamps and its ring of coral
            {
                var at = OnFloor(Polar(135f, 80f, 0f) + Polar(R(0f, 360f), R(6.3f, 8f), 0f));
                var h = Copy("Sea_horse", at + Vector3.up * R(0.9f, 2.2f), R(0f, 360f), R(1.0f, 1.5f));
                if (h != null) horses.Add(h);
            }
            sc.turtles = turtles.ToArray(); sc.turtleRadius = tr.ToArray(); sc.turtleHeight = th.ToArray();
            sc.crabs = crabs.ToArray(); sc.seahorses = horses.ToArray();
            Debug.Log($"[World] sea city critters: {turtles.Count} turtles, {crabs.Count} crabs, {stars} sea stars, {horses.Count} seahorses");
        }

        /// <summary>A stand of kelp's own turn, kept within 30 degrees of the current: its blades stream to one side (B1984), and
        /// stands that streamed every way at once would belie the water.</summary>
        static float Stream(float turn) => Mathf.Repeat(turn, 60f) - 30f;

        /// <summary>Kelp and coral growing around Kelp Stables and the theater (B1984, realism to 85%: both stood alone on
        /// bare sand). Copies of the city's own Kelp and Coral models on the sea floor in a loose ring behind and beside
        /// each, the side toward the plaza left open for the way in. Like the city's other kelp and coral they have no
        /// colliders and are not drawn once the murk has swallowed them.</summary>
        static void AddSeaCityGrowth(Transform parent, Vector3 center)
        {
            var kelp = PrefabFor("Kelp"); var coral = PrefabFor("Coral");
            if (kelp == null || coral == null) { Debug.LogWarning("[World] Kelp or Coral model missing: no growth at Kelp Stables and the theater"); return; }
            var holder = new GameObject("MerCity Growth");
            holder.transform.SetParent(parent, false);
            holder.transform.position = center;
            var rnd = new System.Random(1984);
            float R(float a, float b) => a + (float)rnd.NextDouble() * (b - a);
            int n = 0;
            foreach (float deg in new[] { 45f, 225f })                                         // make_world.MER_SPOTS: the theater, Kelp Stables
            {
                var mid = new Vector3(80f * Mathf.Cos(deg * Mathf.Deg2Rad), 0f, 80f * Mathf.Sin(deg * Mathf.Deg2Rad));
                for (int k = 0; k < 12; k++)
                {
                    // around the far side: from 70 degrees off the line back to the plaza, all the way round
                    float a = (deg + 180f + 70f + 220f * (k + R(0.1f, 0.9f)) / 12f) * Mathf.Deg2Rad;
                    float far = R(15f, 24f);
                    var at = mid + new Vector3(far * Mathf.Cos(a), 0f, far * Mathf.Sin(a));
                    at.y = WorldBuilder.GroundAt(center.x + at.x, center.z + at.z) - center.y - 0.05f;
                    bool tall = k % 3 != 1;
                    var g = UnityEngine.Object.Instantiate(tall ? kelp : coral, holder.transform);
                    g.name = tall ? "Kelp" : "Coral";
                    foreach (var c in g.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
                    g.transform.localPosition = at;
                    float turn = R(0f, 360f);
                    g.transform.localRotation = Quaternion.Euler(0f, tall ? Stream(turn) : turn, 0f);
                    g.transform.localScale = Vector3.one * (tall ? R(0.9f, 1.4f) : R(1.4f, 2.6f));
                    if (tall) KelpFar(g); else KelpFar(g, 0.22f, 0.028f);
                    n++;
                }
            }
            Debug.Log($"[World] sea city growth: {n} kelp and coral at Kelp Stables and the theater");
        }

        /// <summary>Sea grass (SeaMeadow.fbx, B1984) in meadows around the theater, Kelp Stables and the sea city's rocks, coral
        /// and kelp, and pebbles, shells and broken coral (SeaLitter.fbx) on the open sand between, where wide sand lay bare.
        /// Both keep clear of every building, lamp and column, and the grass of the road under the arches. No colliders and no
        /// shadows; grass is drawn within about 45 m, pebbles and shells within about 25 m.</summary>
        static void AddSeaCityMeadows(Transform parent, Vector3 center, Prop[] props)
        {
            var grass = PrefabFor("SeaMeadow"); var litter = PrefabFor("SeaLitter"); var crop = PrefabFor("SeaOutcrop");
            if (grass == null || litter == null) { Debug.LogWarning("[World] SeaMeadow or SeaLitter model missing: the sea city's sand stays bare"); return; }
            var holder = new GameObject("MerCity Meadows");
            holder.transform.SetParent(parent, false);
            holder.transform.position = center;
            var rnd = new System.Random(1985);
            float R(float a, float b) => a + (float)rnd.NextDouble() * (b - a);
            float Reach(string m) =>                          // how far each thing reaches from its middle, at scale 1
                m == "MerPlaza" ? 15.8f : m == "MerTheater" ? 11.5f : m == "MerStable" ? 8.2f : m == "MerWreck" ? 20f : m == "CaveMouth" ? 17f
                : m == "MerSpire" ? 3.8f : m == "MerArch" || m == "MerColumnBroken" || m == "MerFallen" ? 4f : m.StartsWith("MerDome") ? 5.6f : m == "MerColumn" ? 1.2f
                : m == "MerLamp" ? 0.5f : m.StartsWith("MerBoulder") ? 0.5f : 0f;
            const float Edge = 112f;
            var near = new List<(Vector2 at, float r)>(); var seeds = new List<Vector2>();
            // first a ring of meadows around the theater and Kelp Stables, open toward the plaza, then wherever the rocks are
            foreach (float deg in new[] { 45f, 225f })
                for (int k = 0; k < 11; k++)
                {
                    float a = (deg + 180f + 18f + 324f * (k + R(0.2f, 0.8f)) / 11f) * Mathf.Deg2Rad, far = R(11f, 18f);
                    seeds.Add(80f * new Vector2(Mathf.Cos(deg * Mathf.Deg2Rad), Mathf.Sin(deg * Mathf.Deg2Rad)) + far * new Vector2(Mathf.Cos(a), Mathf.Sin(a)));
                }
            int rings = seeds.Count;
            foreach (var p in props)
            {
                var at = new Vector2(p.x - center.x, p.z - center.z);
                if (at.magnitude > 118f) continue;
                float size = p.s != null && p.s.Length > 0 ? p.s[0] : 1f, reach = Reach(p.m) * size;
                if (reach > 0f) near.Add((at, reach));
                if (p.m == "Coral" || p.m == "Kelp" || p.m.StartsWith("MerBoulder")) seeds.Add(at);
            }
            var placed = new List<Vector2>(); var strewn = new List<Vector2>();
            bool Free(Vector2 at, float r, List<Vector2> others, float gap) =>
                at.magnitude <= Edge && !near.Any(o => (o.at - at).magnitude < o.r + r) && !others.Any(o => (o - at).magnitude < gap);
            GameObject Put(GameObject proto, Vector2 at, float yaw, float size, float share)
            {
                var g = UnityEngine.Object.Instantiate(proto, holder.transform);
                g.name = proto.name;
                foreach (var c in g.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
                g.transform.localPosition = new Vector3(at.x, WorldBuilder.GroundAt(center.x + at.x, center.z + at.y) - center.y, at.y);
                g.transform.localRotation = Quaternion.Euler(0f, yaw, 0f);
                g.transform.localScale = Vector3.one * size;
                foreach (var mr in g.GetComponentsInChildren<MeshRenderer>(true)) mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                Cull(g, share);
                return g;
            }
            void CropFar(GameObject g)                        // every sponge and sprig within about 13 m, then the light copy, nothing past about 30 m
            {
                var all = g.GetComponentsInChildren<MeshRenderer>(true);
                var far = all.FirstOrDefault(r => r.name.EndsWith("_Far"));
                var lods = g.GetComponent<LODGroup>();
                if (far == null || lods == null) return;
                lods.SetLODs(new[] { new LOD(0.11f, all.Where(r => r != far).Cast<Renderer>().ToArray()), new LOD(0.045f, new Renderer[] { far }) });
                lods.RecalculateBounds();
            }
            for (int k = 0; k < 90 && seeds.Count > rings; k++)
            {
                var seed = k < rings ? seeds[k] : seeds[rings + rnd.Next(seeds.Count - rings)];
                int want = 3 + rnd.Next(4);
                float a0 = R(0f, 6.283f);
                for (int j = 0; j < want; j++)
                {
                    float a = a0 + j * 1.1f + R(-0.3f, 0.3f), d = 1.2f + j * 0.9f + R(-0.5f, 0.5f), size = R(0.75f, 1.25f);
                    var at = seed + new Vector2(Mathf.Cos(a), Mathf.Sin(a)) * d;
                    if (at.x > 12f && Mathf.Abs(at.y) < 6f) continue;                                // the road in from the cave, under the arches
                    if (!Free(at, 1.7f * size, placed, 1.8f)) continue;
                    Put(grass, at, R(-30f, 30f), size, 0.07f);                                       // all leaning with one current
                    placed.Add(at);
                }
            }
            for (int k = 0; k < 420; k++)
            {
                float a = R(0f, 6.283f), d = Edge * Mathf.Sqrt(R(0.03f, 1f)), size = R(0.8f, 1.3f), yaw = R(0f, 360f);
                var at = new Vector2(Mathf.Cos(a), Mathf.Sin(a)) * d;
                if (!Free(at, 2f * size, strewn, 4.5f)) continue;
                Put(litter, at, yaw, size, 0.14f);
                strewn.Add(at);
            }
            // stones, sponges and weed (SeaOutcrop.fbx, 1.5 m across) gathered at the feet of the big rocks, columns and arches, and
            // now and then alone on the open sand
            var crops = new List<Vector2>();
            void Crop(Vector2 at, float size, float gap)
            {
                if (crop == null || at.magnitude > Edge || crops.Any(o => (o - at).magnitude < gap)) return;
                CropFar(Put(crop, at, R(0f, 360f), size, 0.045f));
                crops.Add(at);
            }
            foreach (var p in props)
            {
                var mid = new Vector2(p.x - center.x, p.z - center.z);
                if (mid.magnitude > Edge) continue;
                float size = p.s != null && p.s.Length > 0 ? p.s[0] : 1f, yaw = p.r * Mathf.Deg2Rad;
                Vector2 Foot(float x, float z) =>            // a point of the model on the ground, from its own middle
                    mid + size * new Vector2(x * Mathf.Cos(yaw) + z * Mathf.Sin(yaw), z * Mathf.Cos(yaw) - x * Mathf.Sin(yaw));
                if (p.m.StartsWith("MerBoulder") && size > 1.25f)
                    for (int k = 0, want = size > 2.4f ? 4 : 3; k < want; k++)
                    {
                        float a = (k + R(0.1f, 0.9f)) / want * 6.283f, q = R(0.7f, 1.15f);
                        Crop(Foot(Mathf.Cos(a) * (0.44f + 0.22f * q / size), Mathf.Sin(a) * (0.86f + 0.22f * q / size)), q, 0.9f);
                    }
                else if (p.m == "MerColumn" || p.m == "MerColumnBroken")
                    for (int k = 0; k < 2; k++)
                    {
                        float a = 1.9f + k * 2.4f + R(-0.4f, 0.4f);
                        Crop(Foot(Mathf.Cos(a) * 1.45f, Mathf.Sin(a) * 1.45f), R(0.7f, 1f), 0.9f);
                    }
                else if (p.m.StartsWith("MerDome") || p.m == "MerSpire")                            // round the back and sides, the door (toward the plaza) left open
                {
                    float wall = (p.m == "MerSpire" ? 3.75f : 5.6f) * size, door = Mathf.Atan2(-mid.y, -mid.x);
                    for (int k = 0, want = p.m == "MerSpire" ? 5 : 8; k < want; k++)
                    {
                        float a = door + 0.75f + (6.283f - 1.5f) * (k + R(0.1f, 0.9f)) / want, q = R(0.6f, 1.15f), d = wall + 0.3f * q + R(0f, 0.25f);
                        Crop(mid + d * new Vector2(Mathf.Cos(a), Mathf.Sin(a)), q, 1.1f);
                        if (k % 2 == 1) continue;
                        float b = a + R(0.25f, 0.4f), g = R(0.75f, 1.1f);
                        Put(grass, mid + (wall + 1.1f * g) * new Vector2(Mathf.Cos(b), Mathf.Sin(b)), R(-30f, 30f), g, 0.07f);
                        placed.Add(mid + (wall + 1.1f * g) * new Vector2(Mathf.Cos(b), Mathf.Sin(b)));
                    }
                }
                else if (p.m == "MerArch")
                    foreach (float side in new[] { -1f, 1f }) Crop(Foot(side * 4.55f, R(-0.9f, 0.9f)), R(0.75f, 1.05f), 0.9f);
            }
            int held = crops.Count;
            for (int k = 0; k < 260; k++)
            {
                float a = R(0f, 6.283f), d = Edge * Mathf.Sqrt(R(0.03f, 1f)), size = R(0.6f, 1.25f);
                var at = new Vector2(Mathf.Cos(a), Mathf.Sin(a)) * d;
                if (at.x > 12f && Mathf.Abs(at.y) < 6f) continue;
                if (Free(at, size, placed, 2f)) Crop(at, size, 8f);
            }
            Debug.Log($"[World] sea city meadows: {placed.Count} patches of sea grass, {strewn.Count} of shells and pebbles, {held} outcrops at rocks, columns and houses and {crops.Count - held} on open sand");
        }

        /// <summary>B1427: copies of Swimmers.fbx (fish of five colors, a shark, a ray) in each tank of the landmark, in
        /// schools of one color, moved by World.TankSwimmers while the camera is near. No shadows, no colliders.</summary>
        static void AddSwimmers(GameObject inst, string model)
        {
            if (!ModelSwim.TryGetValue(model, out var sw)) return;
            var proto = PrefabFor("Swimmers");
            if (proto == null) { Debug.LogWarning("[World] Swimmers model missing: " + model + " keeps still tanks"); return; }
            var parts = new Dictionary<string, GameObject>();
            foreach (var r in proto.GetComponentsInChildren<MeshRenderer>(true))
                if (!parts.ContainsKey(r.name)) parts[r.name] = r.gameObject;
            string[] colors = { "Swim_clown", "Swim_bluetang", "Swim_yellowtang", "Swim_butterfly", "Swim_idol", "Swim_jack", "Swim_parrot", "Swim_gramma" };
            var holder = new GameObject("Swimmers");
            holder.transform.SetParent(inst.transform, false);
            var ts = holder.AddComponent<TankSwimmers>();
            var rnd = new System.Random(1427);
            var lo = new List<Vector3>(); var hi = new List<Vector3>();
            var fish = new List<Transform>(); var tankOf = new List<int>(); var kindOf = new List<int>();
            var schoolOf = new List<int>(); var speedOf = new List<float>(); var schoolTank = new List<int>();
            float R(float a, float b) => a + (float)rnd.NextDouble() * (b - a);
            for (int i = 0; i + 8 < sw.Length; i += 9)
            {
                int t = lo.Count;
                Vector3 a = new Vector3(sw[i], sw[i + 1], sw[i + 2]), b = new Vector3(sw[i + 3], sw[i + 4], sw[i + 5]);
                lo.Add(Vector3.Min(a, b)); hi.Add(Vector3.Max(a, b));
                int count = (int)sw[i + 6], kind = (int)sw[i + 7];
                float size = sw[i + 8];
                int left = 0;
                string color = colors[0];
                for (int k = 0; k < count; k++)
                {
                    if (kind != TankSwimmers.Fish || left == 0)                    // a new school of 3 to 6 of one color
                    {
                        schoolTank.Add(t);
                        left = kind == TankSwimmers.Fish ? rnd.Next(3, 7) : 1;
                        color = colors[rnd.Next(colors.Length)];
                    }
                    left--;
                    string part = kind == TankSwimmers.Shark ? "Swim_shark" : kind == TankSwimmers.Ray ? "Swim_ray" : kind == TankSwimmers.Jelly ? "Swim_jelly" : color;
                    if (!parts.TryGetValue(part, out var src)) continue;
                    var f = UnityEngine.Object.Instantiate(src, holder.transform);
                    f.name = part;
                    var mr = f.GetComponent<MeshRenderer>();
                    mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                    mr.receiveShadows = false;
                    f.transform.localPosition = new Vector3(R(lo[t].x, hi[t].x), R(lo[t].y, hi[t].y), R(lo[t].z, hi[t].z));
                    f.transform.localRotation = Quaternion.Euler(0f, R(0f, 360f), 0f);
                    f.transform.localScale = Vector3.one * size * (kind == TankSwimmers.Fish ? R(0.8f, 1.2f) : kind == TankSwimmers.Jelly ? R(0.7f, 1.15f) : 1f);
                    fish.Add(f.transform); tankOf.Add(t); kindOf.Add(kind); schoolOf.Add(schoolTank.Count - 1);
                    speedOf.Add(kind == TankSwimmers.Fish ? R(0.25f, 0.6f) * Mathf.Sqrt(size / 0.65f) : kind == TankSwimmers.Shark ? R(0.5f, 0.7f) : kind == TankSwimmers.Jelly ? R(0.05f, 0.09f) : 0.4f);
                }
            }
            ts.lo = lo.ToArray(); ts.hi = hi.ToArray(); ts.swimmers = fish.ToArray(); ts.tankOf = tankOf.ToArray();
            ts.kindOf = kindOf.ToArray(); ts.schoolOf = schoolOf.ToArray(); ts.speedOf = speedOf.ToArray();
            ts.schoolTank = schoolTank.ToArray();
            Debug.Log($"[World] swimmers in {model}: {fish.Count} in {lo.Count} tanks");
        }

        // Lights inside the walk-in country buildings, in the model's own space (Blender (x, y, z) is Unity (-x, z, -y)):
        // the log cabin's room and fireplace, the lighthouse's tower room and keeper's cottage, the depot's waiting room.
        static readonly Dictionary<string, (Vector3 at, Color col, float power, float reach)[]> RoomLamps =
            new Dictionary<string, (Vector3, Color, float, float)[]>
            {
                ["MountainHut"] = new[] { (new Vector3(0.4f, 3.3f, 0.2f), new Color(1f, 0.82f, 0.58f), 2.4f, 8.5f),
                                          (new Vector3(-3.0f, 1.7f, -1.4f), new Color(1f, 0.55f, 0.25f), 1.4f, 4.5f) },
                ["Lighthouse"] = new[] { (new Vector3(0f, 3.8f, 0f), new Color(1f, 0.85f, 0.62f), 2.2f, 7.5f),
                                         (new Vector3(-8.1f, 2.9f, -1.0f), new Color(1f, 0.82f, 0.58f), 2.1f, 8f) },
                // The clock tower's stairs (B1912): one at each lantern (TOWER_LAMPS in Tools/world/build_town_art.py), low, middle, high.
                ["ClockTower"] = new[] { (new Vector3(-2.2f, 2.7f, 1.9f), new Color(1f, 0.84f, 0.6f), 2.4f, 9f),
                                         (new Vector3(2.2f, 8.7f, 0f), new Color(1f, 0.84f, 0.6f), 2.4f, 9f),
                                         (new Vector3(-2.2f, 14.7f, 0f), new Color(1f, 0.84f, 0.6f), 2.4f, 9f) },
                ["RailStation"] = new[] { (new Vector3(0f, 3.3f, -6f), new Color(1f, 0.86f, 0.62f), 2.2f, 11f),
                                          (new Vector3(4.7f, 2.7f, -6.9f), new Color(1f, 0.8f, 0.52f), 1.2f, 6f),
                                          (new Vector3(-4.7f, 2.7f, -6.9f), new Color(1f, 0.8f, 0.52f), 1.2f, 6f) },
            };

        /// <summary>B1568 (user, of the mall: "and nothing can be bought at them!"): a "LandmarkShop &lt;name&gt;" marker for each
        /// shop inside a landmark, stretched over the shop's floor (landmarks.json "shopsFlat" = x, y, z, half width, half depth).
        /// Ranch.RanchShop shows the Shop button to anyone standing in it.</summary>
        static void AddShops(GameObject inst, string model)
        {
            if (!ModelShops.TryGetValue(model, out var set)) return;
            for (int i = 0; i < set.shopNames.Length && i * 5 + 4 < set.shopsFlat.Length; i++)
            {
                var f = set.shopsFlat;
                var t = new GameObject("LandmarkShop " + set.shopNames[i]).transform;
                t.SetParent(inst.transform, false);
                t.localPosition = new Vector3(f[i * 5], f[i * 5 + 1] + 1f, f[i * 5 + 2]);
                t.localScale = new Vector3(f[i * 5 + 3] * 2f, 3f, f[i * 5 + 4] * 2f);
            }
        }

        /// <summary>B1715 (user, Dec 26, 2026: "make a silly short film you can watch at the city Cinema", "two different ones -
        /// one for each screen"): a CinemaScreen on each screen a model lists, playing Resources/Cinema/film_a, film_b, ...</summary>
        static void AddFilms(GameObject inst, string model)
        {
            if (!ModelFilms.TryGetValue(model, out var f)) return;
            for (int i = 0; i * 8 + 7 < f.Length; i++)
            {
                int k = i * 8;
                var go = new GameObject("CinemaScreen " + (char)('A' + i));
                go.transform.SetParent(inst.transform, false);
                go.transform.localPosition = new Vector3(f[k], f[k + 1], f[k + 2]);
                go.transform.localRotation = Quaternion.Euler(0f, 180f, 0f);       // the audience looks toward the model's -z
                go.transform.localScale = Vector3.one * (f[k + 3] / CinemaScreen.Wide);
                var screen = go.AddComponent<CinemaScreen>();
                screen.film = "film_" + (char)('a' + i);
                screen.seat = i;                                                   // B1982: in play each screen takes one of the pair of the six now showing
                screen.hallMin = new Vector2(f[k + 4], f[k + 5]);
                screen.hallMax = new Vector2(f[k + 6], f[k + 7]);
                AddMoviegoers(inst, model, screen, (char)('a' + i));
                // the board over this screen's door names the film it plays, not a fixed one
                string board = "t_filmtitle_" + (char)('a' + i);
                foreach (var r in inst.GetComponentsInChildren<Renderer>(true))
                    foreach (var mat in r.sharedMaterials)
                        if (mat != null && mat.name.EndsWith(board)) screen.title = mat;
                if (screen.title == null) Debug.LogError($"[World] cinema title FAIL: no {board} board in {model}");
                screen.ShowTitle();
            }
        }

        // Lamps under an open roof, in the barns of the City Horse Market or on a ride: these still shine all round (B2306).
        static readonly HashSet<string> OpenLamps = new HashSet<string>
        {
            "LM_HorseMarket", "LM_FerrisWheel", "LM_Carousel", "LM_Zoo", "LmBandshell", "LmLanternGate", "LmMonument", "LmStadium", "LmWaterTower",
        };

        /// <summary>How strong a hall's lamp is (B2306): what it takes to light the floor under it from its own height, a little less
        /// under a low ceiling (people stand close to those lamps), and shared with the lamps near it.</summary>
        static float HallLampPower(float[] lamps, int i)
        {
            float h = Mathf.Max(lamps[i + 1], 2.5f), shared = 0f;
            for (int j = 0; j + 4 < lamps.Length; j += 5)
            {
                float dx = lamps[i] - lamps[j], dz = lamps[i + 2] - lamps[j + 2], hj = Mathf.Max(lamps[j + 1], 2.5f);
                float part = hj * hj / (hj * hj + dx * dx + dz * dz);
                shared += part * part;
            }
            return Mathf.Lerp(0.55f, 0.95f, (h - 3f) / 3f) * h * h / shared;
        }

        static void AddColliders(GameObject inst, int kind, string model)
        {
            AddSwimmers(inst, model);
            AddFilms(inst, model);
            AddWater(inst, model);                                   // B1808, B1809: pools, slides and the skating rink
            AddRide(inst, model);                                    // B1816: the City Wheel and the Carousel
            AddCars(inst, model);
            AddShops(inst, model);
            AddAnimals(inst, model);
            AddSaleCrowd(inst, model);                               // B1388: people watching the sale from the stands
            AddSeats(inst, model);                                   // B1444: places to sit on its built-in seats
            AddStallGates(inst, model);                              // B2018: stall doors that open
            AddStallKit(inst, model);                                // B1984: hay nets, buckets, blankets and bales in the stalls
            AddShutDoors(inst, model);                               // B2022: shut doors while it is closed
            TakeSeats(inst);                                         // B1806: the cinema's audience has some of them
            if (ModelLamps.TryGetValue(model, out var hallLamps))
                for (int i = 0; i + 4 < hallLamps.Length; i += 5)
                {
                    var hallGo = new GameObject("HallLamp");
                    hallGo.transform.SetParent(inst.transform, false);
                    hallGo.transform.localPosition = new Vector3(hallLamps[i], hallLamps[i + 1], hallLamps[i + 2]);
                    var hall = hallGo.AddComponent<Light>();
                    hall.type = LightType.Point;
                    // B2182: white ceiling panels in offices, stores and the hospital, warm bulbs in the older halls. The orange lamp
                    // color of a campsite (1, 0.86, 0.62) turned every pale wall yellow. The strengths keep each room as bright as it was.
                    bool panels = PanelLit.Contains(model);
                    hall.color = panels ? new Color(1f, 0.95f, 0.85f) : new Color(1f, 0.90f, 0.74f);
                    hall.intensity = hallLamps[i + 3] * (panels ? 0.83f : 0.92f);
                    hall.range = hallLamps[i + 4];
                    if (!OpenLamps.Contains(model) && !model.StartsWith("Ridge"))
                    {
                        // B2306: a hall's lamps shine down, as strong as their height needs. In true color (B2268) a bare point of light
                        // gave the floor a tenth of what the fill light did, so every wall, floor and column had one flat tone, with a
                        // hot spot on the ceiling. Tried out on copies of 18 halls whose match was checked against build 3769's stills.
                        hall.type = LightType.Spot;
                        hallGo.transform.localRotation = Quaternion.Euler(90f, 0f, 0f);
                        hall.spotAngle = 155f;
                        hall.innerSpotAngle = 40f;
                        hall.color = panels ? new Color(1f, 0.97f, 0.92f) : new Color(1f, 0.93f, 0.82f);
                        hall.intensity = HallLampPower(hallLamps, i);
                        hall.range = Mathf.Max(hallLamps[i + 4], 2.6f * hallLamps[i + 1]);
                    }
                    // The first lamp of a city hall casts soft shadows (B1038), so its columns, desks and counters
                    // ground the room; URP draws them only on 4 GB+ devices and within the shadow distance. They start
                    // 1.2 m below the lamp, so a chandelier's own arms throw none (B2306).
                    bool shadowed = i == 0 && ShadowLampModels.Contains(model);
                    hall.shadows = shadowed ? LightShadows.Soft : LightShadows.None;
                    if (shadowed) { hall.shadowStrength = 0.65f; hall.shadowNearPlane = 1.2f; }
                    hall.renderMode = LightRenderMode.ForcePixel;
                }
            if (RoomLamps.TryGetValue(model, out var roomLamps))
            {
                // Walk-in country buildings (B1437, B1438): warm lights inside so the room is not a dark hole.
                foreach (var (at, col, power, reach) in roomLamps)
                {
                    var lampGo = new GameObject("RoomLamp");
                    lampGo.transform.SetParent(inst.transform, false);
                    lampGo.transform.localPosition = at;
                    var lamp = lampGo.AddComponent<Light>();
                    lamp.type = LightType.Point;
                    lamp.color = col;
                    lamp.intensity = power;
                    lamp.range = reach;
                    lamp.shadows = LightShadows.None;
                }
            }
            if (model.StartsWith("Rose"))
            {
                // A rose bush at the end of a vine row (B2560): solid like the garden beds, and no wider than the trellis it stands against.
                var bush = inst.AddComponent<BoxCollider>();
                bush.center = new Vector3(0f, 0.6f, 0f);
                bush.size = new Vector3(0.6f, 1.3f, 0.5f);
                return;
            }
            if (model.StartsWith("VineRow") || model == "LavenderRow")
            {
                bool lavender = model == "LavenderRow";        // 8 m rows 2.8 m apart (B2560): solid like the garden beds, every plant laid onto the ground
                // B1778 (user, Dec 27, 2026: "Able to run through vine rows at ridge vineyard"): one box along each 20 m of trellis,
                // from below the lowest ground to above the leaves, too high to jump. The lanes between rows stay 2.4 m wide.
                var row = inst.AddComponent<BoxCollider>();
                row.center = new Vector3(0f, 0.6f, 0f);
                row.size = new Vector3(0.6f, 3.6f, 20f);
                if (lavender) { row.center = new Vector3(0f, 0.5f, 0f); row.size = new Vector3(0.6f, 1.6f, 8f); }
                // The alley ground beside the row (mown strip, wheel ruts, fallen leaves; ridge_art.py `_Alley`): the ground
                // dips up to 45 cm along a 20 m row, so every point is laid onto the ground where this row stands and keeps
                // its few centimeters above it. Each row gets its own copy of the small mesh (about 600 triangles).
                foreach (var af in inst.GetComponentsInChildren<MeshFilter>(true))
                {
                    if (!(lavender || af.name.EndsWith("_Alley")) || af.sharedMesh == null) continue;
                    var laid = UnityEngine.Object.Instantiate(af.sharedMesh);
                    laid.name = af.sharedMesh.name + " laid";
                    var pts = laid.vertices;
                    float zero = inst.transform.position.y;
                    for (int i = 0; i < pts.Length; i++)
                    {
                        var w = af.transform.TransformPoint(pts[i]);
                        w.y = WorldBuilder.GroundAt(w.x, w.z) + (w.y - zero);
                        pts[i] = af.transform.InverseTransformPoint(w);
                    }
                    laid.vertices = pts;
                    laid.RecalculateBounds();
                    af.sharedMesh = laid;
                }
                return;
            }
            // Beds, planter boxes and pots: solid to above their plants, so no one steps up and walks through the flowers or
            // stands on the soil (user, Dec 28, 2026: "Able to walk through flowerbox at Fernhill", "Able to float on flowerpot";
            // B1896, B1897). Their boxes were only as high as the boards, 0.33 m, which is one step up.
            if (model.StartsWith("GardenBed") || model == "Planter" || model == "FlowerPot")
            {
                var bed = inst.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.sharedMesh != null && !f.name.EndsWith("_Plants"));
                if (bed == null) { Debug.LogWarning("[World] " + model + " has no box to make solid"); return; }
                var b = bed.sharedMesh.bounds;
                var solid = bed.gameObject.AddComponent<BoxCollider>();
                solid.center = new Vector3(b.center.x, b.min.y + 0.65f, b.center.z);
                solid.size = new Vector3(b.size.x, 1.3f, b.size.z);
                return;
            }
            if (kind <= 0) return;
            // A hay stack is solid where its bales are, not out to the loose hay and stalks around its foot (B1984).
            if (model == "HayStack")
            {
                var pile = inst.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.sharedMesh != null);
                if (pile == null) return;
                var box = pile.gameObject.AddComponent<BoxCollider>();
                box.center = new Vector3(pile.sharedMesh.bounds.center.x, 0.53f, 0f);
                box.size = new Vector3(3.8f, 1.06f, 1.04f);
                return;
            }
            // A city block is a street with a raised paved middle. One box round both was as high as the paving out over the
            // street, so people, horses and things on the street stood 15 cm above it (B1612): use its own shape.
            if (GroundsCheck.IsStreetCell(model)) kind = 2;
            if (ModelBoxes.ContainsKey(model)) kind = 5;      // every model with its own collider boxes is enterable (homes, B212)
            if (kind == 5)
            {
                // Enterable building: wall, floor, counter and shelf boxes written by build_town_art.py, in the
                // model's own space. A warm lamp inside so the room is not a dark hole.
                var first = inst.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.sharedMesh != null && !f.name.EndsWith("_Goods") && !f.name.EndsWith("_Far") && !f.name.EndsWith("_Inside"));
                if (first == null || !ModelBoxes.TryGetValue(model, out var b))
                {
                    Debug.LogWarning("[World] no collider boxes for '" + model + "'; left without colliders");
                    return;
                }
                ShopFrames.Add(first.transform);
                for (int i = 0; i + 5 < b.Length; i += 6)
                {
                    var box = first.gameObject.AddComponent<BoxCollider>();
                    box.center = new Vector3(b[i], b[i + 1], b[i + 2]);
                    box.size = new Vector3(Mathf.Abs(b[i + 3]), Mathf.Abs(b[i + 4]), Mathf.Abs(b[i + 5]));
                }
                // Its walls as lines too (B1937): every box that is thin, long and at least head high. A step through one is taken
                // back by rule (World.SolidWalls), whatever becomes of the box.
                var wallLines = new List<float>();
                float wallFar = 0f;
                for (int i = 0; i + 5 < b.Length; i += 6)
                {
                    float wallSx = Mathf.Abs(b[i + 3]), wallSy = Mathf.Abs(b[i + 4]), wallSz = Mathf.Abs(b[i + 5]);
                    if (wallSy < 2.2f || Mathf.Min(wallSx, wallSz) > 0.32f || Mathf.Max(wallSx, wallSz) < 0.6f) continue;
                    bool wallAlongX = wallSx > wallSz;
                    float wallHalf = (wallAlongX ? wallSx : wallSz) * 0.5f + Mathf.Min(wallSx, wallSz) * 0.5f;      // to the outside of the corner
                    wallLines.Add(b[i] - (wallAlongX ? wallHalf : 0f)); wallLines.Add(b[i + 2] - (wallAlongX ? 0f : wallHalf));
                    wallLines.Add(b[i] + (wallAlongX ? wallHalf : 0f)); wallLines.Add(b[i + 2] + (wallAlongX ? 0f : wallHalf));
                    wallLines.Add(b[i + 1] - wallSy * 0.5f); wallLines.Add(b[i + 1] + wallSy * 0.5f);
                    wallFar = Mathf.Max(wallFar, new Vector2(Mathf.Abs(b[i]) + wallSx, Mathf.Abs(b[i + 2]) + wallSz).magnitude);
                }
                if (wallLines.Count > 0)
                {
                    var wallSet = first.gameObject.AddComponent<SolidWalls>();
                    wallSet.walls = wallLines.ToArray();
                    wallSet.reach = wallFar * Mathf.Max(1f, first.transform.lossyScale.x);
                }
                // The porch beam over the posts (camera thread, Dec 23: riders passed through it at Miller Homestead):
                // build_town_art gives the posts boxes (0.14 x 2.62 x 0.14) but not the fascia at 2.8 m; add it here.
                var posts = new List<Vector3>();
                for (int i = 0; i + 5 < b.Length; i += 6)
                    if (Mathf.Abs(Mathf.Abs(b[i + 3]) - 0.14f) < 0.02f && Mathf.Abs(Mathf.Abs(b[i + 4]) - 2.62f) < 0.05f && Mathf.Abs(Mathf.Abs(b[i + 5]) - 0.14f) < 0.02f)
                        posts.Add(new Vector3(b[i], b[i + 1], b[i + 2]));
                if (posts.Count >= 2)
                {
                    float x0 = posts.Min(q => q.x), x1 = posts.Max(q => q.x), pz = posts.Average(q => q.z);
                    var beam = first.gameObject.AddComponent<BoxCollider>();
                    beam.center = new Vector3((x0 + x1) / 2f, 2.80f, pz);
                    beam.size = new Vector3(x1 - x0 + 0.4f, 0.22f, 0.16f);
                }
                // Shops (B511): a wide downward spot under each of the two pendant lamps (build_town_art.PENDANTS at
                // Blender (+-2.8, 0.2), so Unity (-+2.8, z -0.2)), like light out of an enamel shade, and one soft
                // fill so walls and ceiling are not black; no hot spot on the ceiling. Homes keep one lamp. Lit per
                // pixel once URP additional lights are on (ranch thread).
                bool shop = model.StartsWith("Shop_");
                // The render settings give each mesh only its 2 strongest extra lights (RanchSceneBuilder,
                // m_AdditionalLightsPerObjectLimit), so a shop has exactly two: a point light under each pendant
                // lamp, which reaches the goods, the walls and the ceiling. (Two spots plus a fill was three, and
                // some shops lost the fill, so their ceilings went dark.)
                float lz = -0.2f - ((ShopDepth.TryGetValue(model, out float roomDepth) ? roomDepth : 10f) - 10f) / 2f;   // room middle
                float extraDepth = Mathf.Max(0f, roomDepth - 10f);   // roomDepth is 0 when the model has no entry
                // B1090: the city's big stores (up to 27 m wide) put the two lamps a quarter of the width out and reach
                // across the extra width too
                float extraWidth = Mathf.Max(0f, (ShopWidth.TryGetValue(model, out float roomWidth) ? roomWidth : 9f) - 10.2f);
                float lampX = roomWidth > 12f ? roomWidth / 4f : 2.2f;       // town shops keep theirs over the two tables
                float shopReach = 9f + extraDepth * 0.7f + extraWidth * 0.55f, shopGlow = 2.6f + extraDepth * 0.15f + extraWidth * 0.12f;
                // Mer rooms (B528): the pearl ring under the dome lights the room and a second, warmer glow sits at the
                // back where the room's main piece stands; a tower gets one light per floor. Two lights each, as above.
                bool mer = model.StartsWith("Mer"), spire = model == "MerSpire";
                var lamps = shop
                    // deeper rooms (B603) reach farther and burn a little brighter, so the back shelves and the door end
                    // are as well lit as in a 10 m shop; shallow rooms keep the 10 m values
                    // B2327: they shine down out of their shades, like the halls' (B2306). As point lights they burned two bright patches
                    // on the ceiling; the ceiling and upper walls have the indoor fill light (HallLight) instead.
                    ? new[] { (new Vector3(-lampX, 2.4f, lz), LightType.Spot, shopGlow + 0.6f, shopReach), (new Vector3(lampX, 2.4f, lz), LightType.Spot, shopGlow + 0.6f, shopReach) }
                    : spire ? new[] { (new Vector3(0f, 2.6f, 0f), LightType.Point, 2.4f, 7f), (new Vector3(0f, 6.2f, 0f), LightType.Point, 2.2f, 6f) }
                    : mer ? new[] { (new Vector3(0f, 4.4f, 0f), LightType.Point, 3.4f, 11f), (new Vector3(0f, 1.9f, -2.2f), LightType.Point, 1.8f, 5f) }
                    : new[] { (new Vector3(0f, 2.3f, 0.6f), LightType.Point, 2.2f, 9f) };
                int lampNo = 0;
                foreach (var (pos, type, intensity, range) in lamps)
                {
                    var lampGo = new GameObject("ShopLamp");
                    lampGo.transform.SetParent(first.transform, false);
                    lampGo.transform.localPosition = pos;
                    if (type == LightType.Spot) lampGo.transform.localRotation = Quaternion.Euler(90f, 0f, 0f);   // straight down
                    var lamp = lampGo.AddComponent<Light>();
                    lamp.type = type;
                    if (type == LightType.Spot) { lamp.spotAngle = 155f; lamp.innerSpotAngle = 40f; }
                    // the mer-city's rooms are lit by glowing pearls: cool sea-green, not lamp-warm (B528)
                    lamp.color = shop ? new Color(1f, 0.93f, 0.82f) : !mer ? new Color(1f, 0.86f, 0.62f) : lampNo == 1 && !spire ? new Color(1f, 0.93f, 0.78f) : new Color(0.72f, 0.98f, 0.95f);
                    lampNo++;
                    if (mer) lamp.renderMode = LightRenderMode.ForcePixel;
                    lamp.intensity = intensity;
                    lamp.range = range;
                    lamp.shadows = LightShadows.None;
                    // A shop is one mesh and gets only its few strongest lights; mark the shop's own lamps important so
                    // street lamps outside do not push them out (Gary's ceiling went dark without its fill light).
                    if (shop) lamp.renderMode = LightRenderMode.ForcePixel;
                }
                return;
            }
            if (kind == 4)
            {
                // Gate: solid piers each side, open archway 3.5 m wide in the middle.
                foreach (var mf in inst.GetComponentsInChildren<MeshFilter>(true))
                {
                    if (mf.sharedMesh == null) continue;
                    var gb = mf.sharedMesh.bounds;
                    bool alongX = gb.size.x > gb.size.z;
                    float len = alongX ? gb.size.x : gb.size.z, pier = Mathf.Max(0.3f, len / 2f - 1.75f);
                    for (int side = -1; side <= 1; side += 2)
                    {
                        var pierBox = mf.gameObject.AddComponent<BoxCollider>();
                        float off = side * (1.75f + pier / 2f);
                        pierBox.center = gb.center + (alongX ? new Vector3(off, 0f, 0f) : new Vector3(0f, 0f, off));
                        pierBox.size = alongX ? new Vector3(pier, gb.size.y, gb.size.z) : new Vector3(gb.size.x, gb.size.y, pier);
                    }
                }
                return;
            }
            if (kind == 3)
            {
                // A jump the horses take by themselves (ranch thread's contract): Ranch.RanchJump on the jump with a
                // rail-sized box collider under it. Added by reflection so the world code needs no ranch assembly.
                var jumpType = AppDomain.CurrentDomain.GetAssemblies().Select(a => a.GetType("Ranch.RanchJump")).FirstOrDefault(t => t != null);
                var holder = inst.transform.parent != null ? inst.transform.parent.gameObject : inst;
                if (jumpType == null) { Debug.LogWarning("[World] Ranch.RanchJump not found; jump left without a collider"); return; }
                // Same shape as the ranch's own jump: collider and marker on one object.
                var rail = holder.AddComponent<BoxCollider>();
                rail.center = new Vector3(0f, 0.39f, 0f);
                rail.size = new Vector3(3.3f, 0.78f, 0.14f);
                holder.AddComponent(jumpType);
                return;
            }
            if (model == "Palm" || model == "BankWillow" || model == "BankWillowBare")
            {
                // Only what stops a horse is solid: a palm's leaning trunk and the thick middle of a willow bush. A box round
                // the whole model was 7 m wide for a palm, and you walked into nothing under its leaves (B1984).
                var trunk = inst.AddComponent<CapsuleCollider>();
                bool palm = model == "Palm";
                trunk.center = palm ? new Vector3(-0.12f, 1.9f, 0f) : new Vector3(0f, 0.9f, 0f);      // the trunk leans along the model's -x in Unity
                trunk.radius = palm ? 0.4f : 1.0f;
                trunk.height = palm ? 4.4f : 2.2f;
                return;
            }
            if (model == "MerStable")
            {
                // The pearls over the Kelp Stables' stalls light the stalls under them (B1984): one soft light for each pair.
                for (int side = -1; side <= 1; side += 2)
                {
                    var pearl = new GameObject("PearlLight");
                    pearl.transform.SetParent(inst.transform, false);
                    pearl.transform.localPosition = new Vector3(3.3f * side, 2.9f, 0.9f);
                    var glow = pearl.AddComponent<Light>();
                    glow.type = LightType.Point;
                    glow.color = new Color(0.94f, 0.97f, 0.88f);
                    glow.intensity = 1.6f;
                    glow.range = 6.5f;
                    glow.shadows = LightShadows.None;
                    glow.renderMode = LightRenderMode.ForcePixel;
                }
            }
            var cars = inst.transform.Find("ParkedCars");
            foreach (var mf in inst.GetComponentsInChildren<MeshFilter>(true))
            {
                if (mf.sharedMesh == null || mf.GetComponentInParent<WorldSpin>() != null || NotSolid(mf.transform) || Moves(mf.transform)) continue;
                if (mf.name.EndsWith("_Far") || mf.name.EndsWith("_Mid") || mf.name.EndsWith("_Block")) continue;                 // a landmark's far copy is only drawn: the shell is solid
                // parked cars and the cinema's audience have boxes of their own, and nothing collides with fish or the zoo's birds
                if (mf.GetComponentInParent<TankSwimmers>() != null || mf.GetComponentInParent<ZooAnimals>() != null || mf.GetComponentInParent<CinemaCrowd>(true) != null || (cars != null && mf.transform.IsChildOf(cars))) continue;
                if (kind == 2)
                {
                    var mc = mf.gameObject.AddComponent<MeshCollider>();
                    mc.sharedMesh = mf.sharedMesh;
                }
                else
                {
                    var box = mf.gameObject.AddComponent<BoxCollider>();
                    Bounds solid = mf.sharedMesh.bounds;
                    // A plain city building is solid where its walls are (B2262). Round the whole model the box took in the fire
                    // escape up on the wall and stood up to 1.4 m out over the sidewalk, where people ran into nothing and the
                    // walkers had no room. "_Block" is the building's walls and roof alone.
                    var walls = inst.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(w => w.name == mf.name + "_Block" && w.sharedMesh != null);
                    if (walls != null)
                    {
                        Bounds b = walls.sharedMesh.bounds;
                        solid = new Bounds(mf.transform.InverseTransformPoint(walls.transform.TransformPoint(b.center)), Vector3.zero);
                        for (int c = 0; c < 8; c++)
                            solid.Encapsulate(mf.transform.InverseTransformPoint(walls.transform.TransformPoint(b.center + Vector3.Scale(b.extents, new Vector3((c & 1) * 2 - 1, (c & 2) - 1, (c & 4) / 2 - 1)))));
                    }
                    box.center = solid.center;
                    box.size = solid.size;
                }
            }
        }

        // ------------------------------------------------------------------ lanes across the ranch tile
        static List<Vector2> Smooth(float[] flat, float step)
        {
            var pts = new List<Vector2>();
            for (int i = 0; i + 1 < flat.Length; i += 2) pts.Add(new Vector2(flat[i], flat[i + 1]));
            var o = new List<Vector2>();
            for (int i = 0; i < pts.Count - 1; i++)
            {
                Vector2 p0 = pts[Mathf.Max(i - 1, 0)], p1 = pts[i], p2 = pts[i + 1], p3 = pts[Mathf.Min(i + 2, pts.Count - 1)];
                int n = Mathf.Max(2, Mathf.CeilToInt((p2 - p1).magnitude / step));
                for (int k = 0; k < n; k++)
                {
                    float t = k / (float)n, t2 = t * t, t3 = t2 * t;
                    o.Add(0.5f * (2f * p1 + (p2 - p0) * t + (2f * p0 - 5f * p1 + 4f * p2 - p3) * t2 + (3f * p1 - p0 - 3f * p2 + p3) * t3));
                }
            }
            o.Add(pts[pts.Count - 1]);
            return o;
        }

        /// <summary>
        /// Dirt lanes from the ranch drive to the world road heads at the ranch tile's edge: blends the ranch terrain's
        /// own path layer in along each lane (soft, slightly ragged edges, worn grass down the middle between the wheels)
        /// and thins the grass tufts toward it. The tufts used to stop at one value, cell by cell, which cut the lane's
        /// edge into square steps (B2162); now fewer and fewer stand toward the dirt, by chance in each cell.
        /// </summary>
        static void PaintLanes(Terrain ranch, Lane[] lanes)
        {
            var td = ranch.terrainData;
            var layers = td.terrainLayers;
            int path = -1;
            for (int i = 0; i < layers.Length; i++)
            {
                if (layers[i] == null) continue;
                string n = (layers[i].name + " " + (layers[i].diffuseTexture ? layers[i].diffuseTexture.name : "")).ToLowerInvariant();
                if (n.Contains("path")) { path = i; break; }
            }
            if (path < 0) { Debug.LogWarning("[World] ranch terrain has no path layer; lanes not painted"); return; }

            int ar = td.alphamapResolution;
            Vector3 origin = ranch.transform.position, size = td.size;
            float cell = size.x / ar;
            var dist = new float[ar, ar];
            for (int r = 0; r < ar; r++) for (int c = 0; c < ar; c++) dist[r, c] = 1e9f;
            const float reach = 5.5f;
            int rad = Mathf.CeilToInt(reach / cell);
            foreach (var lane in lanes)
            {
                if (lane.flat == null || lane.flat.Length < 4) continue;
                foreach (var p in Smooth(lane.flat, 0.5f))
                {
                    float fc = (p.x - origin.x) / cell - 0.5f, fr = (p.y - origin.z) / cell - 0.5f;
                    int c0 = Mathf.RoundToInt(fc), r0 = Mathf.RoundToInt(fr);
                    for (int r = Mathf.Max(0, r0 - rad); r <= Mathf.Min(ar - 1, r0 + rad); r++)
                    {
                        for (int c = Mathf.Max(0, c0 - rad); c <= Mathf.Min(ar - 1, c0 + rad); c++)
                        {
                            float dx = (c - fc) * cell, dz = (r - fr) * cell;
                            float d = Mathf.Sqrt(dx * dx + dz * dz);
                            if (d < dist[r, c]) dist[r, c] = d;
                        }
                    }
                }
            }

            var a = td.GetAlphamaps(0, 0, ar, ar);
            int L = a.GetLength(2);
            var w = new float[ar, ar];
            for (int r = 0; r < ar; r++)
            {
                for (int c = 0; c < ar; c++)
                {
                    if (dist[r, c] > reach) continue;
                    float wx = origin.x + (c + 0.5f) * cell, wz = origin.z + (r + 0.5f) * cell;
                    float ragged = (Mathf.PerlinNoise(wx * 0.31f + 40f, wz * 0.31f + 40f) - 0.5f) * 1.2f
                                 + (Mathf.PerlinNoise(wx * 1.3f, wz * 1.3f) - 0.5f) * 0.5f;
                    float lane = 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(2.2f, 3.7f, dist[r, c] + ragged));
                    if (lane <= 0f) continue;
                    // Grass that the wheels and hooves miss: a broken strip along the middle, in stretches 5 to 15 m long.
                    float strip = 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.15f, 0.85f, dist[r, c] + ragged * 0.3f));
                    strip *= Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.30f, 0.46f, Mathf.PerlinNoise(wx * 0.13f + 7f, wz * 0.13f + 90f)));
                    // Where the lanes meet at the ranch drive, everything turns and the dirt is bare.
                    float meet = float.MaxValue;
                    foreach (var lp in lanes)
                        if (lp.flat != null && lp.flat.Length > 1) meet = Mathf.Min(meet, new Vector2(wx - lp.flat[0], wz - lp.flat[1]).magnitude);
                    strip *= Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(5f, 10f, meet));
                    // Only a hint of it: at 0.72 the bright look, which sharpens the edge between two grounds, drew each stretch as
                    // a solid green blob in the middle of the lane (build 3766, style-lane).
                    lane *= 1f - 0.42f * strip;
                    w[r, c] = lane;
                    float target = Mathf.Max(a[r, c, path], lane * 0.96f);
                    float others = 0f;
                    for (int k = 0; k < L; k++) if (k != path) others += a[r, c, k];
                    float scale = others > 1e-5f ? (1f - target) / others : 0f;
                    for (int k = 0; k < L; k++) a[r, c, k] = k == path ? target : a[r, c, k] * scale;
                }
            }
            td.SetAlphamaps(0, 0, a);

            int dr = td.detailResolution, cleared = 0;
            int dl = td.detailPrototypes != null ? td.detailPrototypes.Length : 0;
            var chance = new System.Random(7);
            for (int layer = 0; layer < dl; layer++)
            {
                var d = td.GetDetailLayer(0, 0, dr, dr, layer);
                for (int r = 0; r < dr; r++)
                {
                    int ra = Mathf.Min(ar - 1, r * ar / dr);
                    for (int c = 0; c < dr; c++)
                    {
                        int ca = Mathf.Min(ar - 1, c * ar / dr);
                        float lane = w[ra, ca];
                        if (lane <= 0f) continue;
                        // Short lawn thins over the whole edge; long grass and flowers keep to the shoulder. The middle
                        // strip is worn grass in the ground itself: tufts on it stood there like rugs (build 3765).
                        int left;
                        if (dist[ra, ca] < 1.3f) left = 0;
                        else
                        {
                            float keep = layer == 0 ? 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.02f, 0.5f, lane))
                                                    : 1f - Mathf.InverseLerp(0f, 0.35f, lane);
                            left = keep > 0f ? Mathf.FloorToInt(d[r, c] * keep + (float)chance.NextDouble()) : 0;
                        }
                        if (left < d[r, c]) cleared += d[r, c] - left;
                        d[r, c] = left;
                    }
                }
                td.SetDetailLayer(0, 0, layer, d);
            }
            EditorUtility.SetDirty(td);
            Debug.Log($"[World] painted {lanes.Length} lanes across the ranch tile ({cleared} grass tufts cleared)");
        }
    }
}
