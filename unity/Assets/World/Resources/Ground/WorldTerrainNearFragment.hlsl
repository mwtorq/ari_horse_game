// The pixel stage of the world's ground close by (B1984): bends the layers' rows (WorldTerrainNear.hlsl), then hands on to
// URP's own, SplatmapFragment in TerrainLitPasses.hlsl.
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
    float2 push = WorldGroundWander(IN.positionWS.xz) / 600.0;          // a tile is 600 m, and the layers' repeats are counted per tile
    IN.uvSplat01 += push.xyxy * float4(_Splat0_ST.xy, _Splat1_ST.xy);
    IN.uvSplat23 += push.xyxy * float4(_Splat2_ST.xy, _Splat3_ST.xy);
    SplatmapFragment(IN, outColor
#ifdef _WRITE_RENDERING_LAYERS
        , outRenderingLayers
#endif
        );
}

#endif
