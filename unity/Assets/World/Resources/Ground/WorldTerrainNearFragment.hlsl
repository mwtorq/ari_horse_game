// The pixel stage of the world's ground close by (B1984): bends the layers' rows (WorldTerrainNear.hlsl) and lays them
// on cliffs from the side, and gives the layers a ragged, clear edge where they meet. The rest is URP's own
// SplatmapFragment (TerrainLitPasses.hlsl, 6000.3), which has no place to step in between reading the paint map and mixing.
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
    UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(IN);
#ifdef _ALPHATEST_ON
    ClipHoles(IN.uvMainAndLM.xy);
#endif
    float3 p = IN.positionWS;
    float2 push = WorldGroundWander(p.xz) / 600.0;                      // a tile is 600 m, and the layers' repeats are counted per tile
#ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL
    half3 n = WorldGroundNormal(IN.uvMainAndLM.xy, IN.normal.xyz);
#else
    half3 n = normalize(IN.normal.xyz);
#endif
    // A cliff wore the picture laid on it from above, drawn out into streaks from top to foot (build 3748,
    // world-new-overlook). Faces steeper than about 52 degrees take it from the side instead, so it costs no more
    // pictures read.
    // The corners' slopes are shared with the ground beside them: at the lip of a bench or a cliff the level part still
    // counted as steep and wore a band of streaks, and the steep part as gentle (builds 3765 and 3766, world-new-quarry).
    // So wherever the ground slopes at all, the triangle's own slope decides, both for this and for which side. It is the
    // same over a whole triangle: a line across one left a row of dots, where neighboring pixels read far-apart spots.
    // Measured on the tile (600 m), not in the world: 4 km out a world position has a quarter of a millimeter of rounding, which
    // made a triangle right at the limit flicker between the two in blocks (world-new-falls).
    half3 lie = n;
    if (n.y < 0.84h)
    {
        float3 q = float3(IN.uvMainAndLM.x * 600.0, p.y, IN.uvMainAndLM.y * 600.0);
        float3 facet = cross(ddy(q), ddx(q));
        float size = length(facet);
        if (size > 1e-10) lie = half3(facet * ((facet.y < 0.0 ? -1.0 : 1.0) / size));
    }
    bool quarry = WorldQuarryWall(p, lie.y);
    if (quarry || lie.y < 0.62h)
    {
        // The quarry is cut at exactly 45 degrees to the map, where "the wider side" came out by chance from one pixel to the
        // next and the face drew as specks (build 3769): the turn from one side to the other lies at 52 degrees instead.
        float2 side = abs(lie.x) > abs(lie.z) * 1.27h ? p.zy : p.xy;
        if (quarry) side = float2(WorldQuarryAlong(p.xz), p.y);
        side = side / 600.0 + push;
        IN.uvSplat01 = side.xyxy * float4(_Splat0_ST.xy, _Splat1_ST.xy);
        IN.uvSplat23 = side.xyxy * float4(_Splat2_ST.xy, _Splat3_ST.xy);
    }
    else
    {
        IN.uvSplat01 += push.xyxy * float4(_Splat0_ST.xy, _Splat1_ST.xy);
        IN.uvSplat23 += push.xyxy * float4(_Splat2_ST.xy, _Splat3_ST.xy);
    }

    half3 normalTS = half3(0.0h, 0.0h, 1.0h);
    half4 hasMask = half4(_LayerHasMask0, _LayerHasMask1, _LayerHasMask2, _LayerHasMask3);
    half4 masks[4];
    ComputeMasks(masks, hasMask, IN);

    // The paint map has one value per 2.3 m, and its layers ran into each other as one soft stain: lanes faded out through
    // a wide band of see-through green (B1984, build 3756, world-ridge-lane). The place it is read at moves by up to
    // 1.3 m with a picture of clumps, so grass reaches into the dirt and dirt into the grass, and the stronger layer
    // takes more of the spot. What this pass holds in all stays the same, so the other passes still add up to one.
    float2 splatUV = (IN.uvMainAndLM.xy * (_Control_TexelSize.zw - 1.0f) + 0.5f) * _Control_TexelSize.xy;
    half2 clumps = SAMPLE_TEXTURE2D(_WorldFarGrain, sampler_WorldFarGrain, p.xz * (1.0 / 13.0)).rg * 2.0h - 1.0h;
    splatUV += clamp(clumps * 1.6h, -0.55h, 0.55h) * (_WorldFarGrainOn * _Control_TexelSize.xy);
    half4 splatControl = SAMPLE_TEXTURE2D(_Control, sampler_Control, splatUV);
    half alpha = dot(splatControl, 1.0h);
#ifdef TERRAIN_SPLAT_ADDPASS
    clip(alpha <= 0.005h ? -1.0h : 1.0h);               // SplatmapMix's own test, before the layers are read
#endif
    half4 strong = splatControl * splatControl + 0.001h * splatControl;
    splatControl = strong * (alpha / max(dot(strong, 1.0h), 1e-4h));

    half weight;
    half4 mixedDiffuse;
    half4 defaultSmoothness;
    SplatmapMix(IN.uvMainAndLM, IN.uvSplat01, IN.uvSplat23, splatControl, weight, mixedDiffuse, defaultSmoothness, normalTS);
    half3 albedo = WorldLaneSnow(p, lie.y, WorldQuarryStone(p, lie, mixedDiffuse.rgb), alpha);

    half4 defaultMetallic = half4(_Metallic0, _Metallic1, _Metallic2, _Metallic3);
    half4 defaultOcclusion = half4(_MaskMapRemapScale0.g, _MaskMapRemapScale1.g, _MaskMapRemapScale2.g, _MaskMapRemapScale3.g) +
                            half4(_MaskMapRemapOffset0.g, _MaskMapRemapOffset1.g, _MaskMapRemapOffset2.g, _MaskMapRemapOffset3.g);

    half4 maskSmoothness = half4(masks[0].a, masks[1].a, masks[2].a, masks[3].a);
    defaultSmoothness = lerp(defaultSmoothness, maskSmoothness, hasMask);
    half smoothness = min(dot(splatControl, defaultSmoothness), 0.3h);      // snow is the smoothest (0.28): nothing here is ever wet

    half4 maskMetallic = half4(masks[0].r, masks[1].r, masks[2].r, masks[3].r);
    defaultMetallic = lerp(defaultMetallic, maskMetallic, hasMask);
    half metallic = dot(splatControl, defaultMetallic);

    half4 maskOcclusion = half4(masks[0].g, masks[1].g, masks[2].g, masks[3].g);
    defaultOcclusion = lerp(defaultOcclusion, maskOcclusion, hasMask);
    half occlusion = dot(splatControl, defaultOcclusion);

    InputData inputData;
    InitializeInputData(IN, normalTS, inputData);
#ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL
    inputData.normalWS = WorldGroundNormal(IN.uvMainAndLM.xy, IN.normal.xyz, normalTS);
    if (quarry) inputData.normalWS = WorldQuarryNormal(p, inputData.normalWS);
#endif
    SetupTerrainDebugTextureData(inputData, IN.uvMainAndLM.xy);

#if defined(_DBUFFER)
    half3 specular = half3(0.0h, 0.0h, 0.0h);
    ApplyDecal(IN.clipPos, albedo, specular, inputData.normalWS, metallic, occlusion, smoothness);
#endif

    InitializeBakedGIData(IN, inputData);

    half4 color = UniversalFragmentPBR(inputData, albedo, metallic, /* specular */ half3(0.0h, 0.0h, 0.0h), smoothness, occlusion, /* emission */ half3(0.0h, 0.0h, 0.0h), alpha);
    SplatmapFinalColor(color, inputData.fogCoord);
    outColor = half4(color.rgb, 1.0h);

#ifdef _WRITE_RENDERING_LAYERS
    outRenderingLayers = EncodeMeshRenderingLayer();
#endif
}

#endif
