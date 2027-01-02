// The world's ground close by (B1984). Every layer is one picture repeated every 3 to 16 m, so open sand, snow and lawn
// showed straight rows of the same marks running off to the horizon (build 3748, world-new-canyon). Two cheap cures:
// WorldGroundWander bends the rows by a few meters, and WorldGroundTone lays broad light and dark over them, from the
// same picture and the same place as the far ground's (WorldTerrainFar.hlsl), so it runs on past the line between them.
// Past the last grass tuft the lawn takes WorldTuftLook, the same in both.
// Included before URP's TerrainLitPasses.hlsl; WorldTerrainNearFragment.hlsl, after it, holds the pixel stage.
#ifndef WORLD_TERRAIN_NEAR_INCLUDED
#define WORLD_TERRAIN_NEAR_INCLUDED

#define WORLD_FAR_GRAIN_ONLY 1
#define WORLD_TUFT_DEEP 0.88h
#include "WorldTerrainFar.hlsl"
#include "WorldGroundNormal.hlsl"

half3 WorldGroundTone(float3 p, half3 albedo, half3 n)
{
    if (_WorldFarGrainOn < 0.5h) return 1.0h;
    half up = n.y;
    half4 broad = WorldBroad(p, n);
    half wide = broad.g;
    half turf = smoothstep(0.1h, 0.35h, (albedo.g - max(albedo.r, albedo.b)) / max(albedo.g, 0.001h));   // a share, since each pass holds only part of the color
    half steep = (1.0h - turf) * smoothstep(0.93h, 0.72h, up);
    half slope = WorldSlopeTone(p, n, broad, steep * (1.0h - 0.8h * WorldSoftGround(albedo)));
    half off = steep * (half)smoothstep(60.0, 200.0, distance(p, _WorldSpaceCameraPos));                  // the far ground's slopes have no soft patches
    half3 tone = slope + (wide * 2.0h - 1.0h) * lerp(0.4h * (1.0h - off), 0.25h, turf);       // the turf's soft patches: the rock's hard-edged ones read as cloud shadows
    half grass = WorldGrassCover(albedo) * smoothstep(0.55h, 0.75h, up) * WorldPastTufts(p);
    float2 dx = ddx(p.xz), dy = ddy(p.xz);
    UNITY_BRANCH
    if (grass > 0.01h) tone = lerp(tone, WorldTuftLook(p, wide, dx, dy), grass);
    return tone * WorldStubbleLook(p, albedo, up) * (WorldTreeShade(p) * WorldHorseShadeGround(p));
}

half4 WorldNearGroundPBR(InputData inputData, half3 albedo, half metallic, half3 specular, half smoothness, half occlusion, half3 emission, half alpha)
{
    return UniversalFragmentPBR(inputData, albedo * WorldGroundTone(inputData.positionWS, albedo, inputData.normalWS), metallic, specular, smoothness, occlusion, emission, alpha);
}

#define UniversalFragmentPBR WorldNearGroundPBR

#endif
