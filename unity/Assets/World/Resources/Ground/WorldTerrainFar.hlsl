// Grain for the land far off (B1984): see WorldTerrainFar.shader. Included before URP's TerrainLitPasses.hlsl, whose
// fragment then lights the ground through WorldFarGroundPBR. The picture (Tools/world/make_far_grain.py) holds, each
// around 0.5: r = light and dark of broken rock, g = light and dark of turf, b and a = the rock's surface slope.
// World.WorldFarGround hands it over; until then _WorldFarGrainOn is 0 and the ground is drawn as URP draws it.
#ifndef WORLD_TERRAIN_FAR_INCLUDED
#define WORLD_TERRAIN_FAR_INCLUDED

#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

TEXTURE2D(_WorldFarGrain); SAMPLER(sampler_WorldFarGrain);
half _WorldFarGrainOn;

void WorldFarGrain(inout InputData inputData, inout half3 albedo)
{
    if (_WorldFarGrainOn < 0.5h) return;
    float3 p = inputData.positionWS;
    half3 n = inputData.normalWS;
    half3 a = abs(n);
    // From above on level ground, from the two sides on slopes, so nothing is drawn out down a cliff.
    half3 w = half3(a.x * a.x, a.y * a.y * 0.8h, a.z * a.z);
    w = w * w;
    w /= (w.x + w.y + w.z + 1e-4h);
    const float fine = 1.0 / 37.0;
    half4 top = SAMPLE_TEXTURE2D(_WorldFarGrain, sampler_WorldFarGrain, p.xz * fine);
    half4 sideX = SAMPLE_TEXTURE2D(_WorldFarGrain, sampler_WorldFarGrain, p.zy * fine);
    half4 sideZ = SAMPLE_TEXTURE2D(_WorldFarGrain, sampler_WorldFarGrain, p.xy * fine);
    half4 wide = SAMPLE_TEXTURE2D(_WorldFarGrain, sampler_WorldFarGrain, p.xz * (1.0 / 231.0) + p.y * float2(0.0031, 0.0017));
    half4 g = top * w.y + sideX * w.x + sideZ * w.z;

    half turf = smoothstep(0.012h, 0.07h, albedo.g - max(albedo.r, albedo.b));
    half steep = smoothstep(0.93h, 0.72h, n.y);
    half bare = (1.0h - turf) * lerp(0.35h, 1.0h, steep);       // level sand and snow keep a faint grain, slopes of rock the whole of it
    half light = 1.0h + (g.r * 2.0h - 1.0h) * bare + (g.g * 2.0h - 1.0h) * turf * 0.8h;
    // Broad light and dark: broken patches on slopes of rock, soft ones on level ground, where WorldTerrainNear.hlsl lays the same.
    light *= 1.0h + (wide.r * 2.0h - 1.0h) * (1.0h - turf) * steep * 0.7h + (wide.g * 2.0h - 1.0h) * lerp(0.4h * (1.0h - steep), 0.4h, turf);
    albedo *= clamp(light, 0.4h, 1.7h);

    half2 dTop = (top.ba * 2.0h - 1.0h) * w.y, dX = (sideX.ba * 2.0h - 1.0h) * w.x, dZ = (sideZ.ba * 2.0h - 1.0h) * w.z;
    half3 bump = half3(dTop.x + dZ.x, dX.y + dZ.y, dTop.y + dX.x);
    half2 swell = (wide.ba * 2.0h - 1.0h) * 0.8h;
    inputData.normalWS = NormalizeNormalPerPixel(n + (bump + half3(swell.x, 0.0h, swell.y)) * bare);
}

#ifndef WORLD_FAR_GRAIN_ONLY                // the bright look (StyleTerrainPasses.hlsl) takes the grain and lights it itself
half4 WorldFarGroundPBR(InputData inputData, half3 albedo, half metallic, half3 specular, half smoothness, half occlusion, half3 emission, half alpha)
{
    WorldFarGrain(inputData, albedo);
    return UniversalFragmentPBR(inputData, albedo, metallic, specular, smoothness, occlusion, emission, alpha);
}

half4 WorldFarGroundPBR(InputData inputData, SurfaceData surfaceData)
{
    WorldFarGrain(inputData, surfaceData.albedo);
    return UniversalFragmentPBR(inputData, surfaceData);
}

#define UniversalFragmentPBR WorldFarGroundPBR
#endif

#endif
