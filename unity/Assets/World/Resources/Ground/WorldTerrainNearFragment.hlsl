// The pixel stage of the world's ground close by (B1984): bends the layers' rows (WorldTerrainNear.hlsl) and lays them
// on cliffs from the side, then hands on to URP's own, SplatmapFragment in TerrainLitPasses.hlsl.
#ifndef WORLD_TERRAIN_NEAR_FRAGMENT_INCLUDED
#define WORLD_TERRAIN_NEAR_FRAGMENT_INCLUDED

void WorldSplatFragment(
    Varyings IN
    , out half4 outColor : SV_Target0
#ifdef _WRITE_RENDERING_LAYERS
    , out uint outRenderingLayers : SV_Target1
#endif
    )
{
    float3 p = IN.positionWS;
    float2 push = WorldGroundWander(p.xz) / 600.0;                      // a tile is 600 m, and the layers' repeats are counted per tile
#ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL
    float2 normalUV = (IN.uvMainAndLM.xy / _TerrainHeightmapRecipSize.zw + 0.5f) * _TerrainHeightmapRecipSize.xy;
    half3 n = normalize(SAMPLE_TEXTURE2D(_TerrainNormalmapTexture, sampler_TerrainNormalmapTexture, normalUV).rgb * 2.0h - 1.0h);
#else
    half3 n = normalize(IN.normal.xyz);
#endif
    // A cliff wore the picture laid on it from above, drawn out into streaks from top to foot (build 3748,
    // world-new-overlook). Faces steeper than about 58 degrees take it from the side instead, along a ragged line, so it
    // costs no more pictures read.
    half ragged = half(sin(p.x * 1.9 + 2.0 * sin(p.z * 1.3)) * sin(p.y * 2.3 + p.z * 1.7)) * 0.08h;
    if (n.y + ragged < 0.52h)
    {
        float2 side = abs(n.x) + ragged > abs(n.z) ? p.zy : p.xy;
        side = side / 600.0 + push;
        IN.uvSplat01 = side.xyxy * float4(_Splat0_ST.xy, _Splat1_ST.xy);
        IN.uvSplat23 = side.xyxy * float4(_Splat2_ST.xy, _Splat3_ST.xy);
    }
    else
    {
        IN.uvSplat01 += push.xyxy * float4(_Splat0_ST.xy, _Splat1_ST.xy);
        IN.uvSplat23 += push.xyxy * float4(_Splat2_ST.xy, _Splat3_ST.xy);
    }
    SplatmapFragment(IN, outColor
#ifdef _WRITE_RENDERING_LAYERS
        , outRenderingLayers
#endif
        );
}

#endif
