// Grain for the land far off (B1984): see WorldTerrainFar.shader. Included before URP's TerrainLitPasses.hlsl, whose
// fragment then lights the ground through WorldFarGroundPBR. The picture (Tools/world/make_far_grain.py) holds, each
// around 0.5: r = light and dark of broken rock, g = light and dark of turf, b and a = the rock's surface slope.
// World.WorldFarGround hands it over; until then _WorldFarGrainOn is 0 and the ground is drawn as URP draws it.
#ifndef WORLD_TERRAIN_FAR_INCLUDED
#define WORLD_TERRAIN_FAR_INCLUDED

// Dry ground and grass mirror no sky (B1984, build 3767, house-front). URP gives even a wholly matte surface the 4% of the
// sky that smooth plastic mirrors, more the flatter it is looked along. In linear light that laid a pale blue film over
// bare lawn and far hills (blue against green 0.38, where the tufts beside them had 0.22), and real turf and soil hide it
// in their own shade. The sky's own light from above (indirectDiffuse) stays. It also spares phones a sky picture read.
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/BRDF.hlsl"
half3 WorldMatteBRDF(BRDFData brdfData, half3 indirectDiffuse, half3 indirectSpecular, half fresnelTerm)
{
    return indirectDiffuse * brdfData.diffuse;
}
#define EnvironmentBRDF WorldMatteBRDF
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

TEXTURE2D(_WorldFarGrain); SAMPLER(sampler_WorldFarGrain);
half _WorldFarGrainOn;

float _WorldTuftEnd;                        // m from the eye where the grass tufts stop (WorldGrass); 0 until it says: 80
#ifndef WORLD_TUFT_DEEP
#ifdef WORLD_FAR_GRAIN_ONLY
#define WORLD_TUFT_DEEP 1.0h                // the bright look lowers its grass light past the tufts itself
#else
#define WORLD_TUFT_DEEP 0.88h
#endif
#endif

// 1 on grass, green or dried to straw: little blue, and not much more red than green. 0 on dirt, sand, rock, snow and
// the forest floor. From shares of the color, since each near pass holds only part of it.
// The less red the color, the grayer it may be: fall's olive straw (red 1.2 of green) has as much blue as sand (1.4) has.
half WorldGrassCover(half3 albedo)
{
    half g = max(albedo.g, 0.0005h);
    return smoothstep(0.58h, 0.68h, (g - albedo.b) / g + 0.5h * max(0.0h, 1.45h - albedo.r / g)) * smoothstep(1.95h, 1.7h, albedo.r / g);
}

// 0 among the tufts, 1 past the last of them.
half WorldPastTufts(float3 p)
{
    float end = _WorldTuftEnd > 1.0 ? _WorldTuftEnd : 80.0;
    return smoothstep(0.55, 1.1, distance(p, _WorldSpaceCameraPos) / end);
}

// Grass past the last tuft (B1984, build 3756: the ridge from the air, the fall overlook): its picture repeats every few
// meters and blurs to one flat color there, so a lawn turned from grass to smooth felt along a line. Real grass from far
// shows its clumps: light and dark at 0.3, 1 and 4 m, the dark ones greener and the light ones drier. And a tuft stands
// in its neighbors' shade, so the whole is a little darker than the bare picture. `wide` is the 231 m sample's turf;
// `dx` and `dy` are the ground's steps per pixel, handed in so this can sit behind a branch.
// In fall (`_WorldFallGreen` 1, set by Rider.Seasons) low and damp spots stay green while the rest has dried: one even straw from fence to
// fence read as a carpet (build 3769, season-overlook-fall).
half _WorldFallGreen;
TEXTURE2D(_WorldTreeShade); SAMPLER(sampler_WorldTreeShade);       // every crown of the land from above (WorldTreeShade)
half _WorldTreeShadeOn;

// 0 out in the open, 1 where fall's leaves have come down: under the crowns and a few meters around them (B2352; build 3769's
// fall overlook had trees in full color on grass as clean as in June).
half WorldLeafFall(float2 at)
{
    if (_WorldFallGreen * _WorldTreeShadeOn < 0.5h) return 0.0h;
    return smoothstep(0.02h, 0.34h, SAMPLE_TEXTURE2D_LOD(_WorldTreeShade, sampler_WorldTreeShade, at / 9000.0 + 0.5, 2.5).r);   // the wind carries them a little past the crown
}

static half worldLeafShare = 1.0h;        // how much of their color the grass takes: real tufts at your feet little, as the leaves lie between the blades

// From a hilltop or the air the whole prairie was one green with the same small ripple from the sea to the hills (B1984, build
// 3770, world-seabed-air, world-new-northwest-air). Real open land lies in broad tracts a few hundred meters across: damp
// ground stays deep green, and dry rises go pale with seed heads. It comes in between 60 and 300 m off, so the lawn at your
// feet keeps the color of its tufts.
half3 WorldMeadowZones(float3 p, half wide)
{
    half away = smoothstep(60.0, 300.0, distance(p, _WorldSpaceCameraPos));
    half tract = SAMPLE_TEXTURE2D_LOD(_WorldFarGrain, sampler_WorldFarGrain, p.xz / 5300.0, 1.0).g - 0.5h;
    half part = SAMPLE_TEXTURE2D_LOD(_WorldFarGrain, sampler_WorldFarGrain, p.zx / 1900.0, 1.0).g - 0.5h;
    half k = tract * 1.3h + part * 0.9h + (wide - 0.5h) * 0.5h;
    half3 tone = lerp(half3(1.0h, 1.0h, 1.0h), half3(1.38h, 1.12h, 1.0h), smoothstep(0.0h, 0.26h, k));
    tone *= lerp(half3(1.0h, 1.0h, 1.0h), half3(0.66h, 0.80h, 0.80h), smoothstep(0.0h, 0.26h, -k));
    return lerp(half3(1.0h, 1.0h, 1.0h), tone, away);
}

half3 WorldTuftLook(float3 p, half wide, float2 dx, float2 dy)
{
    // Seen from a rider's height a far field is so foreshortened that the picture blurred to one flat color (build 3765,
    // style-fall-lane): its steps stop at 5 m, so clumps of that size and up still show.
    // Nearer than that the tufts themselves still show as specks, or a lawn went from grass to smooth felt along the line where
    // the real tufts stop (build 3769, world-new-river). They are read by the narrow way across the picture, a little soft
    // so they don't twinkle as you ride, and are gone by 350 m off.
    float least = lerp(max(2.2 * min(length(dx), length(dy)), 0.02), 5.0, saturate(distance(p, _WorldSpaceCameraPos) / 350.0));
    half tuft = SAMPLE_TEXTURE2D_LOD(_WorldFarGrain, sampler_WorldFarGrain, p.xz * (1.0 / 5.3), log2(max(least * (512.0 / 5.3), 1.0))).r * 2.0h - 1.0h;
    dx *= min(1.0, 5.0 / max(length(dx), 0.001));
    dy *= min(1.0, 5.0 / max(length(dy), 0.001));
    half clump = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, p.xz * (1.0 / 61.0), dx / 61.0, dy / 61.0).g * 2.0h - 1.0h;
    half n = clamp((wide * 2.0h - 1.0h) * 0.7h + clump * 0.7h + tuft * 0.5h, -0.45h, 0.45h);
    half3 hue = n < 0.0h ? 1.0h - n * half3(-0.12h, 0.03h, -0.06h) : 1.0h + n * half3(0.10h, 0.0h, -0.06h);
    hue *= lerp(half3(1.0h, 1.0h, 1.0h), half3(0.82h, 1.0h, 0.82h), _WorldFallGreen * smoothstep(-0.1h, 0.28h, (0.5h - wide) * 1.4h - clump * 0.5h));
    half leaves = WorldLeafFall(p.xz);                                       // straw turns rust and gold under them, more here, less there
    hue *= lerp(half3(1.0h, 1.0h, 1.0h), half3(1.30h, 0.90h, 0.60h), worldLeafShare * leaves * saturate(0.62h + 0.5h * tuft + 0.3h * clump));
    return hue * WorldMeadowZones(p, wide) * ((1.0h + n) * WORLD_TUFT_DEEP);
}

// The shade of trees past the reach of the real shadows (B2312): WorldTreeShade.cs draws every crown of the land into one
// picture. It is read toward the sun at two heights of a crown, so the shade falls away from the sun and grows longer as
// the sun sinks, and it takes over just where the real shadows fade out. Returns what to multiply the ground by.
half3 WorldTreeShade(float3 p)
{
    half past = _WorldTreeShadeOn * GetMainLightShadowFade(p);
    half power = saturate(dot(_MainLightColor.rgb, half3(0.3h, 0.59h, 0.11h)) * 1.3h);           // the moon throws hardly any
    UNITY_BRANCH
    if (past * power < 0.01h) return 1.0h;
    float2 lean = _MainLightPosition.xz / max(_MainLightPosition.y, 0.3);
    float2 low = (p.xz + lean * 2.6) / 9000.0 + 0.5, high = (p.xz + lean * 5.6) / 9000.0 + 0.5;
    half s = 0.5h * (SAMPLE_TEXTURE2D(_WorldTreeShade, sampler_WorldTreeShade, low).r + SAMPLE_TEXTURE2D(_WorldTreeShade, sampler_WorldTreeShade, high).r);
    return lerp(1.0h, half3(0.40h, 0.43h, 0.50h), s * past * power);
}

half _WorldStubble;                         // 1 while winter's snow is on the ground (Rider.Seasons)
// Small devices draw the land's trees only to 350 m, or 150 when memory runs short (RanchBootstrap.FitTerrain, RanchMemory), so past
// that every wood was open ground: bare lawn from a hilltop, and the leaf litter under the trees would show as brown fields
// (B1984). The picture of every crown from above (WorldTreeShade.cs) is laid on the ground there as treetops, sunlit on the side
// toward the sun, dusted white in the snow country, rust and gold in fall, gray and thin in winter. It comes in just where the last
// real trees stand, so nothing changes on a device that draws them all. Returns the ground's color.
float _WorldTreesEnd;                       // m from the eye where trees stop being drawn (WorldFarGround.cs); 0 until it says
#define WORLD_FAR_LEAF half3(0.042h, 0.078h, 0.018h)
half3 WorldFarWoods(float3 p, half3 ground, half3 leaf)
{
    float2 at = p.xz / 9000.0 + 0.5, dx = ddx(at), dy = ddy(at);
    half past = smoothstep(_WorldTreesEnd * 0.84, _WorldTreesEnd, distance(p, _WorldSpaceCameraPos)) * step(1.0, _WorldTreesEnd) * _WorldTreeShadeOn;
    UNITY_BRANCH
    if (past < 0.01h) return ground;
    float2 sun = _MainLightPosition.xz * (2.4 / 9000.0);
    half crown = SAMPLE_TEXTURE2D_GRAD(_WorldTreeShade, sampler_WorldTreeShade, at, dx, dy).r;
    half wood = smoothstep(0.22h, 0.50h, SAMPLE_TEXTURE2D_LOD(_WorldTreeShade, sampler_WorldTreeShade, at, 3.5).r);     // in a closed wood no floor shows from the side
    half side = SAMPLE_TEXTURE2D_GRAD(_WorldTreeShade, sampler_WorldTreeShade, at - sun, dx, dy).r - SAMPLE_TEXTURE2D_GRAD(_WorldTreeShade, sampler_WorldTreeShade, at + sun, dx, dy).r;
    half stand = SAMPLE_TEXTURE2D_LOD(_WorldFarGrain, sampler_WorldFarGrain, p.xz / 260.0, 3.0).g - 0.5h;      // no two woods quite the same green
    leaf = lerp(leaf, leaf * half3(2.7h, 1.05h, 0.75h), _WorldFallGreen * smoothstep(-0.14h, 0.10h, stand));
    leaf = lerp(leaf, half3(0.085h, 0.078h, 0.068h), _WorldStubble * 0.8h);
    leaf = lerp(leaf, half3(0.17h, 0.20h, 0.21h), smoothstep(0.30h, 0.55h, ground.b));                          // snow lies on these
    leaf *= (1.0h + stand * 1.1h) * (1.0h + clamp(side, -0.6h, 0.6h) * 0.9h);
    return lerp(ground, leaf, past * saturate(max(crown * 1.15h, wood * 0.88h)) * lerp(1.0h, 0.6h, _WorldStubble));
}

// Winter: dry grass stands through the snow on every lawn and field, and past the last tuft the field turned clean white
// along a line (B2309, build 3769, style-winter-lane). The stalks go on to the horizon: seen from a saddle they stand one
// behind the other and hide much of the snow, seen from a hilltop they hardly show. Returns what to multiply the ground by.
half3 WorldStubbleLook(float3 p, half3 albedo, half level)
{
    half high = max(albedo.r, max(albedo.g, albedo.b)), low = min(albedo.r, min(albedo.g, albedo.b));
    half snowy = _WorldStubble * _WorldFarGrainOn * smoothstep(0.76h, 0.88h, low / max(high, 0.0005h)) * smoothstep(0.80h, 0.95h, level);
    half past = snowy * WorldPastTufts(p);
    float2 dx = ddx(p.xz), dy = ddy(p.xz);
    UNITY_BRANCH
    if (past < 0.01h) return 1.0h;
    dx *= min(1.0, 5.0 / max(length(dx), 0.001));
    dy *= min(1.0, 5.0 / max(length(dy), 0.001));
    half clump = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, p.xz * (1.0 / 61.0), dx / 61.0, dy / 61.0).g;
    half tuft = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, p.xz * (1.0 / 13.0), dx / 13.0, dy / 13.0).g;
    half down = normalize(_WorldSpaceCameraPos - p).y;
    half cover = 0.68h * (1.0h - exp(-0.05h / max(down, 0.012h)));
    cover = saturate(cover * (0.35h + 0.75h * clump + 0.55h * tuft));
    return lerp(1.0h, half3(0.42h, 0.37h, 0.31h), cover * past);
}

// The broad light and dark, repeated every 231 m: from above on level ground, from the nearer side on slopes. It was read
// from above with the height mixed in, which drew it out four times as long as wide on a mountainside: slanted stripes
// all leaning one way (B1984, build 3766, the mountains behind the desert and the west range).
#include "WorldGroundWander.hlsl"
half4 WorldBroad(float3 p, half3 n)
{
    const float broad = 1.0 / 231.0;
    half4 c = SAMPLE_TEXTURE2D(_WorldFarGrain, sampler_WorldFarGrain, p.xz * broad);
    half side = smoothstep(0.86h, 0.66h, n.y);
    bool eastward = abs(n.x) > abs(n.z) * 1.27h;     // not at exactly 45 degrees: the quarry is cut that way
    float2 q = (eastward ? p.zy : p.xy) * broad;
    float2 dx = (eastward ? ddx(p.zy) : ddx(p.xy)) * broad, dy = (eastward ? ddy(p.zy) : ddy(p.xy)) * broad;
    UNITY_BRANCH
    if (side > 0.01h) c = lerp(c, SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, q, dx, dy), side);
    return c;
}

// The Old Quarry's faces are cut stone (B2333, build 3769, world-new-quarry): the mountains' mossy crag picture hung on them
// like wallpaper, its spurs standing in rows of V's. A worked face is paler, fresh rock, taken down in beds about 2.3 m high
// with a dark seam between them, split into lengths of a few meters that differ a little, ribbed by the drill here and there
// and streaked by water from the lip; the floors are the same stone as dust and chips. Only within 190 m of the quarry's
// middle. `lie` is the ground's own slope there. The bright look
// paints its own rock and does not call this.
half WorldSeam(float at, float wide, float pixel)
{
    pixel = max(pixel, 1e-4);
    return saturate((wide + 0.5 * pixel - abs(frac(at + 0.5) - 0.5)) / pixel) * min(1.0, 2.0 * wide / pixel + 0.15);
}

// The ground and grass right under a horse's body get little of the sky's light, and nothing showed it: with the sun's shadow
// off to one side, a standing horse looked set on top of the lawn (B2391, build 3769, season-horse-summer). The four horses
// nearest the camera, each as its place (x, z) and the way it faces, as long as its size (WorldFarGround.cs).
float4 _WorldHorseUnder[4];
half _WorldHorseUnderOn;
half WorldHorseShade(float3 p)
{
    half light = 1.0h;
    UNITY_BRANCH
    if (_WorldHorseUnderOn > 0.5h)
    {
        for (int i = 0; i < 4; i++)
        {
            float2 d = p.xz - _WorldHorseUnder[i].xy, way = _WorldHorseUnder[i].zw;
            float2 q = float2(dot(d, way) / 1.25, dot(d, float2(way.y, -way.x)) / 0.58) / max(dot(way, way), 0.01);
            half under = half(saturate(1.0 - dot(q, q)));
            light *= 1.0h - 0.42h * under * under * (3.0h - 2.0h * under);
        }
    }
    return light;
}

// The bare ground already has the soft spot under the belly (StallShade.cs, 30%): with half of this on top, ground and tufts
// come out equally dark, and a horse on a dirt yard stands in no dark pit.
half WorldHorseShadeGround(float3 p)
{
    return 0.5h + 0.5h * WorldHorseShade(p);
}

// Winter: old snow lies on the dirt lanes and yards in loose patches with ragged rims, and the trodden ground between them
// is bare (B2380, build 3769, season-yard-winter: an even brown-and-white speckle from fence to fence). Laid by the place
// in the world, so no patch comes back with the picture's tile. Only the snowy middle of the world: the desert and the far
// beaches start 2 km out, and the snow country's roads have their own (snowy_roads.py). weight is this pass's share.
half3 WorldLaneSnow(float3 p, half up, half3 albedo, half weight)
{
    float2 dx = ddx(p.xz), dy = ddy(p.xz);
    half dirt = smoothstep(0.35h, 0.58h, (albedo.r - albedo.b) / max(albedo.r, 0.001h)) * smoothstep(0.80h, 0.94h, up);
    dirt *= _WorldStubble * _WorldFarGrainOn * smoothstep(1900.0, 1600.0, length(p.xz));
    UNITY_BRANCH
    if (dirt < 0.01h) return albedo;
    half drift = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, p.xz / 37.0, dx / 37.0, dy / 37.0).g * 2.0h - 1.0h;
    half lump = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, p.zx / 19.0, dx.yx / 19.0, dy.yx / 19.0).g * 2.0h - 1.0h;
    half rim = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, p.xz / 2.9, dx / 2.9, dy / 2.9).r * 2.0h - 1.0h;
    half lies = smoothstep(0.0h, 0.26h, drift * 0.6h + lump * 0.8h + rim * 0.25h + 0.01h);
    return lerp(albedo, half3(0.62h, 0.66h, 0.72h) * (1.0h + 0.10h * rim) * weight, lies * dirt * 0.88h);
}

// The red country is laid down in beds, and its models show them, but the land between was one even red slope, like poured sand
// (B1984, build 3770: Mesa Tank's hills, the wall beside Hidden Falls, the canyon's rim). Steep red ground now shows beds of
// uneven thickness, light and dark, that rise and dip a little as they run on; heaps of rubble lie flatter and show none.
// Returns what to multiply the ground by.
half WorldRedBeds(float3 p, float3 dx, float3 dy, half up, half3 albedo)
{
    half red = smoothstep(2.4h, 3.6h, albedo.r / max(albedo.g, 0.0005h)) * smoothstep(0.82h, 0.64h, up) * _WorldFarGrainOn;
    UNITY_BRANCH
    if (red < 0.01h) return 1.0h;
    float dip = (SAMPLE_TEXTURE2D_LOD(_WorldFarGrain, sampler_WorldFarGrain, p.xz / 61.0, 4.5).g * 2.0 - 1.0) * 5.0;
    float2 at = float2(p.y + dip, (p.x + p.z) * 0.066);              // the picture's other way is the run along the face, slowly
    float2 ax = float2(dx.y, (dx.x + dx.z) * 0.066), ay = float2(dy.y, (dy.x + dy.z) * 0.066);
    half thick = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, at / 23.0 + float2(0.0, 0.11), ax / 23.0, ay / 23.0).r * 2.0h - 1.0h;
    half thin = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, at / 7.3 + float2(0.37, 0.53), ax / 7.3, ay / 7.3).r * 2.0h - 1.0h;
    return 1.0h + clamp(thick * 1.1h + thin * 0.85h, -0.5h, 0.55h) * red;
}

// The Old Quarry's benches and pit are cut in rings around one middle, so which way a wall faces, and how far along it a spot
// lies, come from that middle. Worked out from the land's corners (every 2.3 m, on walls 7 m high) they turned from one triangle
// to the next: pleats and arrowheads all along the faces, and the sky's blue on them as if they lay open to it (B2401, build
// 3770, world-new-quarry).
static const float2 worldQuarryMiddle = float2(1702.0, 3710.5);
bool WorldQuarryWall(float3 p, half up)
{
    float2 off = p.xz - worldQuarryMiddle;
    return up < 0.80h && dot(off, off) < 136.0 * 136.0 && _WorldFarGrainOn > 0.5h;
}
float WorldQuarryAlong(float2 xz)                                           // meters along the wall, the same from its foot to its top
{
    float2 off = xz - worldQuarryMiddle;
    float r = length(off);
    return atan2(off.x, off.y) * (r < 48.0 ? 40.0 : 52.0 + 19.0 * round((r - 52.0) / 19.0));
}
half3 WorldQuarryNormal(float3 p, half3 n)
{
    half2 in_ = half2(normalize(worldQuarryMiddle - p.xz));
    return normalize(lerp(n, half3(in_.x, 0.10h, in_.y), 0.82h));
}

half3 WorldQuarryStone(float3 p, half3 lie, half3 albedo)
{
    float3 dx = ddx(p), dy = ddy(p);
    albedo *= WorldRedBeds(p, dx, dy, lie.y, albedo);
    float2 off = p.xz - float2(1700.0, 3710.0);
    half here = smoothstep(190.0 * 190.0, 172.0 * 172.0, dot(off, off)) * _WorldFarGrainOn;
    UNITY_BRANCH
    if (here < 0.01h) return albedo;
    half level = dot(albedo, half3(0.3h, 0.59h, 0.11h));
    here *= smoothstep(0.66h, 0.52h, level);                                // snow stays snow
    half own = level / 0.325h;                                              // the picture's light and dark around its middle tone
    bool ring = WorldQuarryWall(p, lie.y);
    if (ring) here *= 1.0h - WorldGrassCover(albedo) * smoothstep(0.55h, 0.65h, lie.y);      // the hill's own grass stays
    if (!ring && lie.y >= 0.62h)                                            // floors and benches: dust and chips, where no grass grows
    {
        half chips = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, p.xz / 5.0, dx.xz / 5.0, dy.xz / 5.0).r * 2.0h - 1.0h;
        half3 dust = half3(1.12h, 1.0h, 0.82h) * (0.42h * pow(max(own, 0.02h), 0.4h) * (1.0h + 0.18h * chips));
        return lerp(albedo, dust, here * (1.0h - WorldGrassCover(albedo)));
    }
    bool east = abs(lie.x) > abs(lie.z) * 1.27h;
    float along = east ? p.z : p.x, dax = east ? dx.z : dx.x, day = east ? dy.z : dy.x;
    if (ring)
    {
        float2 way = normalize(p.xz - worldQuarryMiddle).yx * float2(1.0, -1.0);         // along the wall
        along = WorldQuarryAlong(p.xz);
        dax = dot(dx.xz, way);
        day = dot(dy.xz, way);
    }
    half4 rough = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, float2(along, p.y) / 23.0, float2(dax, dx.y) / 23.0, float2(day, dy.y) / 23.0);
    half wet = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, float2(along / 11.0, p.y / 130.0), float2(dax / 11.0, dx.y / 130.0), float2(day / 11.0, dy.y / 130.0)).g * 2.0h - 1.0h;
    half uneven = rough.r * 2.0h - 1.0h;
    float up = (p.y - 41.76) / 2.33 + uneven * 0.05, bed = floor(up);
    float run = along / 3.7 + uneven * 0.05 + frac(bed * 0.618), block = floor(run);
    float chance = frac(sin(block * 12.99 + bed * 78.23) * 437.58);
    float wideStep = length(float2(dax, day)), tallStep = length(float2(dx.y, dy.y));
    half tone = 1.0h + (chance - 0.5) * 0.22h;
    half worn = smoothstep(0.30h, 0.62h, rough.g);                          // a cut shows in places and is lost in others: unbroken lines looked like brickwork
    tone *= 1.0h - 0.46h * worn * WorldSeam(up, 0.02, tallStep / 2.33);
    tone *= 1.0h - 0.42h * worn * WorldSeam(run, 0.011, wideStep / 3.7) * step(0.45, chance);
    half rib = 0.5 + 0.5 * cos(along * (6.28318 / 0.34));                   // the halves of the drill holes, 34 cm apart
    tone *= 1.0h - 0.26h * rib * rib * rib * rib * smoothstep(0.25, 0.6, chance) * smoothstep(0.28, 0.1, wideStep);
    tone *= 1.0h + wet * 0.4h + uneven * 0.12h;
    return lerp(albedo, half3(1.06h, 1.0h, 0.86h) * (0.48h * tone * pow(max(own, 0.02h), 0.22h)), here);
}

// Close by, bare slopes wear the rock picture every ROCK_TILE meters; the far ground had only the same picture at 37 m, and
// the near ground none of that, so a mountainside changed its stone along straight upright lines where one took over from the
// other (B1984, build 3770, world-new-ice-lake). Now the near ground takes on the large stone before the line, and the far
// ground lays the small stone in the very same place after it.
#define WORLD_ROCK_TILE (600.0 / 38.0)                     // WorldBuilder.LayerTile("rock"): a whole number of repeats in a 600 m tile
half3 WorldSideWeights(half3 n)
{
    half3 a = abs(n);
    // From above on level ground, from the two sides on slopes, so nothing is drawn out down a cliff.
    half3 w = half3(a.x * a.x, a.y * a.y * 0.8h, a.z * a.z);
    w = w * w;
    return w / (w.x + w.y + w.z + 1e-4h);
}
// 1 on sand and on snow, whose steep sides are smooth: dunes and drifts wore the mountains' mossy crags as stains. From shares of
// the color, since each near pass holds only part of it. Sand has little blue, snow more blue than red.
half WorldSoftGround(half3 albedo)
{
    half g = max(albedo.g, 0.0005h);
    return max(smoothstep(0.62h, 0.50h, albedo.b / g) * smoothstep(2.2h, 1.7h, albedo.r / g), smoothstep(0.98h, 1.08h, albedo.b / max(albedo.r, 0.0005h)));
}
half WorldLargeStone(float3 p) { return lerp(0.6h, 1.0h, (half)smoothstep(250.0, 700.0, distance(p, _WorldSpaceCameraPos))); }   // the small stone is gone by then

// What the far ground's large stone does to a bare slope, for the near ground: nothing up to 60 m, all of it at 200 m.
half WorldSlopeTone(float3 p, half3 n, half4 wide, half bareSteep)
{
    half on = bareSteep * (half)smoothstep(60.0, 200.0, distance(p, _WorldSpaceCameraPos));
    float3 q = p / 37.0, dx = ddx(q), dy = ddy(q);
    UNITY_BRANCH
    if (on < 0.02h) return 1.0h;
    half3 w = WorldSideWeights(n);
    half r = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, q.xz, dx.xz, dy.xz).r * w.y
           + SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, q.zy, dx.zy, dy.zy).r * w.x
           + SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, q.xy, dx.xy, dy.xy).r * w.z;
    return lerp(1.0h, clamp((1.0h + (r * 2.0h - 1.0h) * WorldLargeStone(p)) * (1.0h + (wide.r * 2.0h - 1.0h) * 0.7h), 0.4h, 1.7h), on);
}

void WorldFarGrain(inout InputData inputData, inout half3 albedo)
{
    if (_WorldFarGrainOn < 0.5h) return;
    float3 p = inputData.positionWS;
    half3 n = inputData.normalWS;
    half3 w = WorldSideWeights(n);
    const float fine = 1.0 / 37.0;
    half4 top = SAMPLE_TEXTURE2D(_WorldFarGrain, sampler_WorldFarGrain, p.xz * fine);
    half4 sideX = SAMPLE_TEXTURE2D(_WorldFarGrain, sampler_WorldFarGrain, p.zy * fine);
    half4 sideZ = SAMPLE_TEXTURE2D(_WorldFarGrain, sampler_WorldFarGrain, p.xy * fine);
    half4 wide = WorldBroad(p, n);
    half4 g = top * w.y + sideX * w.x + sideZ * w.z;

    half turf = smoothstep(0.012h, 0.07h, albedo.g - max(albedo.r, albedo.b));
    half steep = smoothstep(0.93h, 0.72h, n.y);
    half bare = (1.0h - turf) * lerp(0.35h, 1.0h, steep);       // level sand and snow keep a faint grain, slopes of rock the whole of it
#ifdef WORLD_FAR_GRAIN_ONLY
    half crag = steep;
    half large = 1.0h;                                                      // the bright look has a rock of its own close by
#else
    half crag = steep * (1.0h - 0.8h * WorldSoftGround(albedo));
    bare = (1.0h - turf) * lerp(0.35h, 1.0h, steep) * lerp(1.0h, 0.35h, steep - crag);
    half large = lerp(1.0h, WorldLargeStone(p), steep);
#endif
    half light = 1.0h + (g.r * 2.0h - 1.0h) * bare * large + (g.g * 2.0h - 1.0h) * turf * 0.8h;
    // The same look as the near ground past its tufts (WorldTerrainNear.hlsl), so no ring shows where the two meet.
    half grass = WorldGrassCover(albedo) * smoothstep(0.55h, 0.75h, n.y) * WorldPastTufts(p);
    half3 dents = half3(0.0h, 0.0h, 0.0h);
#ifndef WORLD_FAR_GRAIN_ONLY
    // The near ground's own rock picture, laid as WorldSplatFragment lays it. Not on the red rock, whose picture is another,
    // nor on snow. Past 700 m it is too small to see.
    half gray = bare * steep * smoothstep(2.4h, 1.7h, albedo.r / max(albedo.g, 0.0005h)) * smoothstep(0.62h, 0.45h, dot(albedo, half3(0.3h, 0.59h, 0.11h)));
    gray *= (half)smoothstep(700.0, 500.0, distance(p, _WorldSpaceCameraPos));
    bool aside = n.y < 0.62h, east = abs(n.x) > abs(n.z) * 1.27h;
    float2 at = aside ? (east ? p.zy : p.xy) : p.xz;
    float2 ax = aside ? (east ? ddx(p.zy) : ddx(p.xy)) : ddx(p.xz), ay = aside ? (east ? ddy(p.zy) : ddy(p.xy)) : ddy(p.xz);
    half4 stone = half4(0.5h, 0.5h, 0.5h, 0.5h);
    UNITY_BRANCH
    if (gray > 0.02h) stone = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, (at + WorldGroundWander(p.xz)) / WORLD_ROCK_TILE, ax / WORLD_ROCK_TILE, ay / WORLD_ROCK_TILE);
    // How that picture's own colors run with the grain: its stones are pale and a little cool, the moss between them dark and warm.
    albedo *= max(1.0h + (stone.r * 2.0h - 1.0h) * gray * half3(2.2h, 2.25h, 2.5h), 0.2h);
    half2 dent = (stone.ba * 2.0h - 1.0h) * gray;
    dents = aside ? (east ? half3(0.0h, dent.y, dent.x) : half3(dent.x, dent.y, 0.0h)) : half3(dent.x, 0.0h, dent.y);
#endif
    // Broad light and dark: broken patches on slopes of rock, soft ones on level ground, where WorldTerrainNear.hlsl lays the same.
    light *= 1.0h + (wide.r * 2.0h - 1.0h) * (1.0h - turf) * crag * 0.7h + (wide.g * 2.0h - 1.0h) * lerp(0.4h * (1.0h - steep), 0.4h, turf);
    albedo *= lerp(clamp(light, 0.4h, 1.7h).xxx, WorldTuftLook(p, wide.g, ddx(p.xz), ddy(p.xz)), grass);

    half2 dTop = (top.ba * 2.0h - 1.0h) * w.y, dX = (sideX.ba * 2.0h - 1.0h) * w.x, dZ = (sideZ.ba * 2.0h - 1.0h) * w.z;
    half3 bump = half3(dTop.x + dZ.x, dX.y + dZ.y, dTop.y + dX.x);
    bump += dents;
    half2 swell = (wide.ba * 2.0h - 1.0h) * 0.8h;
    inputData.normalWS = NormalizeNormalPerPixel(n + (bump + half3(swell.x, 0.0h, swell.y)) * bare);
}

#ifndef WORLD_FAR_GRAIN_ONLY                // the bright look (StyleTerrainPasses.hlsl) takes the grain and lights it itself
#define WORLD_FAR_NORMAL 1
#include "WorldGroundNormal.hlsl"
// Set by WorldFarFragment (WorldGroundVertex.hlsl): what WorldGroundNormal needs, which this stage is not handed.
static half3 worldCorner = half3(0.0h, 1.0h, 0.0h), worldCornerSH = half3(0.0h, 0.0h, 0.0h);
static float2 worldTileUV = float2(0.0, 0.0);

void WorldFarNormal(inout InputData inputData)
{
#ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL
    inputData.normalWS = NormalizeNormalPerPixel(TransformObjectToWorldNormal(WorldGroundNormal(worldTileUV, worldCorner)));
    if (WorldQuarryWall(inputData.positionWS, inputData.normalWS.y)) inputData.normalWS = WorldQuarryNormal(inputData.positionWS, inputData.normalWS);
    #if !defined(LIGHTMAP_ON) && !defined(DYNAMICLIGHTMAP_ON) && !defined(PROBE_VOLUMES_L1) && !defined(PROBE_VOLUMES_L2) && !defined(_SCREEN_SPACE_IRRADIANCE)
    inputData.bakedGI = SampleSHPixel(worldCornerSH, inputData.normalWS);
    #endif
#endif
}

half4 WorldFarGroundPBR(InputData inputData, half3 albedo, half metallic, half3 specular, half smoothness, half occlusion, half3 emission, half alpha)
{
    WorldFarNormal(inputData);
    albedo = WorldQuarryStone(inputData.positionWS, inputData.normalWS, albedo);
    albedo = WorldLaneSnow(inputData.positionWS, inputData.normalWS.y, albedo, 1.0h);
    albedo *= WorldStubbleLook(inputData.positionWS, albedo, inputData.normalWS.y) * WorldTreeShade(inputData.positionWS);
    WorldFarGrain(inputData, albedo);
    albedo = WorldFarWoods(inputData.positionWS, albedo, WORLD_FAR_LEAF);
    return UniversalFragmentPBR(inputData, albedo, metallic, specular, smoothness, occlusion, emission, alpha);
}

half4 WorldFarGroundPBR(InputData inputData, SurfaceData surfaceData)
{
    WorldFarNormal(inputData);
    surfaceData.albedo = WorldQuarryStone(inputData.positionWS, inputData.normalWS, surfaceData.albedo);
    surfaceData.albedo = WorldLaneSnow(inputData.positionWS, inputData.normalWS.y, surfaceData.albedo, 1.0h);
    surfaceData.albedo *= WorldStubbleLook(inputData.positionWS, surfaceData.albedo, inputData.normalWS.y) * WorldTreeShade(inputData.positionWS);
    WorldFarGrain(inputData, surfaceData.albedo);
    surfaceData.albedo = WorldFarWoods(inputData.positionWS, surfaceData.albedo, WORLD_FAR_LEAF);
    return UniversalFragmentPBR(inputData, surfaceData);
}

#define UniversalFragmentPBR WorldFarGroundPBR
#endif

#endif
