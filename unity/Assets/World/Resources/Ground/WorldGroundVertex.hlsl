// The corner stage of the everyday look's ground: URP's own (TerrainLitPasses.hlsl, which comes first), with the normal
// worked out from the land's heights (WorldGroundNormal.hlsl) in place of URP's straight up. WorldFarFragment is URP's
// pixel stage for the land far off, which hands that normal to WorldFarGroundPBR (WorldTerrainFar.hlsl).
#ifndef WORLD_GROUND_VERTEX_INCLUDED
#define WORLD_GROUND_VERTEX_INCLUDED

Varyings WorldSplatVertex(Attributes v)
{
    Varyings o = SplatmapVert(v);
#ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL
    o.normal = TransformObjectToWorldNormal(WorldCornerNormal(o.uvMainAndLM.xy));
    OUTPUT_SH4(o.positionWS, o.normal.xyz, GetWorldSpaceNormalizeViewDir(o.positionWS), o.vertexSH, o.probeOcclusion);
#endif
    return o;
}

#ifdef WORLD_FAR_NORMAL
void WorldFarFragment(
    Varyings IN
    , out half4 outColor : SV_Target0
#ifdef _WRITE_RENDERING_LAYERS
    , out uint outRenderingLayers : SV_Target1
#endif
    )
{
#ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL
    worldCorner = IN.normal.xyz;
    worldCornerSH = IN.vertexSH;
    worldTileUV = IN.uvMainAndLM.xy;
#endif
    SplatmapFragment(IN, outColor
#ifdef _WRITE_RENDERING_LAYERS
        , outRenderingLayers
#endif
        );
}
#endif
#endif
