// The world's ground close by (B1984). Every layer is one picture repeated every 3 to 16 m, so open sand, snow and lawn
// showed straight rows of the same marks running off to the horizon (build 3748, world-new-canyon). Two cheap cures:
// WorldGroundWander bends the rows by a few meters, and WorldGroundTone lays broad light and dark over them, from the
// same picture and the same place as the far ground's (WorldTerrainFar.hlsl), so it runs on past the line between them.
// Included before URP's TerrainLitPasses.hlsl; WorldTerrainNearFragment.hlsl, after it, holds the pixel stage.
#ifndef WORLD_TERRAIN_NEAR_INCLUDED
#define WORLD_TERRAIN_NEAR_INCLUDED

#define WORLD_FAR_GRAIN_ONLY 1
#include "WorldTerrainFar.hlsl"
#include "WorldGroundWander.hlsl"

half WorldGroundTone(float3 p, half3 albedo)
{
    if (_WorldFarGrainOn < 0.5h) return 1.0h;
    half4 wide = SAMPLE_TEXTURE2D(_WorldFarGrain, sampler_WorldFarGrain, p.xz * (1.0 / 231.0) + p.y * float2(0.0031, 0.0017));
    half turf = smoothstep(0.1h, 0.35h, (albedo.g - max(albedo.r, albedo.b)) / max(albedo.g, 0.001h));   // a share, since each pass holds only part of the color
    return 1.0h + (wide.g * 2.0h - 1.0h) * lerp(0.4h, 0.25h, turf);       // the turf's soft patches: the rock's hard-edged ones read as cloud shadows
}

half4 WorldNearGroundPBR(InputData inputData, half3 albedo, half metallic, half3 specular, half smoothness, half occlusion, half3 emission, half alpha)
{
    return UniversalFragmentPBR(inputData, albedo * WorldGroundTone(inputData.positionWS, albedo), metallic, specular, smoothness, occlusion, emission, alpha);
}

#define UniversalFragmentPBR WorldNearGroundPBR

#endif
