// Drawn ground for the new graphics style (B449). A copy of URP 17.3 TerrainLitPasses.hlsl (Unity Companion License, from
// Unity-Technologies/Graphics, branch 6000.3/staging) with only the names, includes and the light changed.

#ifndef STYLE_TERRAIN_PASSES_INCLUDED
#define STYLE_TERRAIN_PASSES_INCLUDED

half _StyleSnow;   // 1 while winter snow is out with the drawn style (set by Style.StyleLook)
#define STYLE_SOFT_SPLAT_EDGES 1   // drawn style: soft path edges from the control map (StyleSoftSplat)

#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
#include "StyleUnder.hlsl"
#include "Assets/World/Resources/Ground/WorldGroundWander.hlsl"
#include "Assets/World/Resources/Ground/WorldGroundNormal.hlsl"
#define WORLD_FAR_GRAIN_ONLY 1                            // only the grain itself; this file has its own light
#include "Assets/World/Resources/Ground/WorldTerrainFar.hlsl"
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/GBufferOutput.hlsl"
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DBuffer.hlsl"

struct Attributes
{
    float4 positionOS : POSITION;
    float3 normalOS : NORMAL;
    float2 texcoord : TEXCOORD0;
    UNITY_VERTEX_INPUT_INSTANCE_ID
};

struct Varyings
{
    float4 uvMainAndLM              : TEXCOORD0; // xy: control, zw: lightmap
    #ifndef TERRAIN_SPLAT_BASEPASS
        float4 uvSplat01                : TEXCOORD1; // xy: splat0, zw: splat1
        float4 uvSplat23                : TEXCOORD2; // xy: splat2, zw: splat3
    #endif

    #if defined(_NORMALMAP) && !defined(ENABLE_TERRAIN_PERPIXEL_NORMAL)
        half4 normal                    : TEXCOORD3;    // xyz: normal, w: viewDir.x
        half4 tangent                   : TEXCOORD4;    // xyz: tangent, w: viewDir.y
        half4 bitangent                 : TEXCOORD5;    // xyz: bitangent, w: viewDir.z
    #else
        half3 normal                    : TEXCOORD3;
        half3 vertexSH                  : TEXCOORD4; // SH
    #endif

    #ifdef _ADDITIONAL_LIGHTS_VERTEX
        half4 fogFactorAndVertexLight   : TEXCOORD6; // x: fogFactor, yzw: vertex light
    #else
        half  fogFactor                 : TEXCOORD6;
    #endif

    float3 positionWS               : TEXCOORD7;

    #if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
        float4 shadowCoord              : TEXCOORD8;
    #endif

#if defined(DYNAMICLIGHTMAP_ON)
    float2 dynamicLightmapUV        : TEXCOORD9;
#endif

#ifdef USE_APV_PROBE_OCCLUSION
    float4 probeOcclusion           : TEXCOORD10;
#endif

    float4 clipPos                  : SV_POSITION;
    UNITY_VERTEX_OUTPUT_STEREO
};

void InitializeInputData(Varyings IN, half3 normalTS, out InputData inputData)
{
    inputData = (InputData)0;

    inputData.positionWS = IN.positionWS;
    inputData.positionCS = IN.clipPos;

    #if defined(_NORMALMAP) && !defined(ENABLE_TERRAIN_PERPIXEL_NORMAL)
        half3 viewDirWS = half3(IN.normal.w, IN.tangent.w, IN.bitangent.w);
        inputData.tangentToWorld = half3x3(-IN.tangent.xyz, IN.bitangent.xyz, IN.normal.xyz);
        inputData.normalWS = TransformTangentToWorld(normalTS, inputData.tangentToWorld);
        half3 SH = 0;
    #elif defined(ENABLE_TERRAIN_PERPIXEL_NORMAL)
        half3 viewDirWS = GetWorldSpaceNormalizeViewDir(IN.positionWS);
        inputData.normalWS = WorldGroundNormal(IN.uvMainAndLM.xy, IN.normal.xyz, normalTS);
        half3 SH = IN.vertexSH;
    #else
        half3 viewDirWS = GetWorldSpaceNormalizeViewDir(IN.positionWS);
        inputData.normalWS = IN.normal;
        half3 SH = IN.vertexSH;
    #endif

    inputData.normalWS = NormalizeNormalPerPixel(inputData.normalWS);
    inputData.viewDirectionWS = viewDirWS;

    #if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
        inputData.shadowCoord = IN.shadowCoord;
    #elif defined(MAIN_LIGHT_CALCULATE_SHADOWS)
        inputData.shadowCoord = TransformWorldToShadowCoord(inputData.positionWS);
    #else
        inputData.shadowCoord = float4(0, 0, 0, 0);
    #endif

    #ifdef _ADDITIONAL_LIGHTS_VERTEX
        inputData.fogCoord = InitializeInputDataFog(float4(IN.positionWS, 1.0), IN.fogFactorAndVertexLight.x);
        inputData.vertexLighting = IN.fogFactorAndVertexLight.yzw;
    #else
    inputData.fogCoord = InitializeInputDataFog(float4(IN.positionWS, 1.0), IN.fogFactor);
    #endif

    inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(IN.clipPos);

    #if defined(DEBUG_DISPLAY)
    #if defined(DYNAMICLIGHTMAP_ON)
    inputData.dynamicLightmapUV = IN.dynamicLightmapUV;
    #endif
    #if defined(LIGHTMAP_ON)
    inputData.staticLightmapUV = IN.uvMainAndLM.zw;
    #else
    inputData.vertexSH = SH;
    #endif
    #if defined(USE_APV_PROBE_OCCLUSION)
    inputData.probeOcclusion = IN.probeOcclusion;
    #endif
    #endif
}

void InitializeBakedGIData(Varyings IN, inout InputData inputData)
{
    #if defined(_NORMALMAP) && !defined(ENABLE_TERRAIN_PERPIXEL_NORMAL)
    half3 SH = 0;
    #else
    half3 SH = IN.vertexSH;
    #endif

#if defined(_SCREEN_SPACE_IRRADIANCE)
    inputData.bakedGI = SAMPLE_GI(_ScreenSpaceIrradiance, inputData.positionCS.xy);
#elif defined(DYNAMICLIGHTMAP_ON)
    inputData.bakedGI = SAMPLE_GI(IN.uvMainAndLM.zw, IN.dynamicLightmapUV, SH, inputData.normalWS);
    inputData.shadowMask = SAMPLE_SHADOWMASK(IN.uvMainAndLM.zw);
#elif !defined(LIGHTMAP_ON) && (defined(PROBE_VOLUMES_L1) || defined(PROBE_VOLUMES_L2))
    inputData.bakedGI = SAMPLE_GI(SH,
        GetAbsolutePositionWS(inputData.positionWS),
        inputData.normalWS,
        inputData.viewDirectionWS,
        inputData.positionCS.xy,
        IN.probeOcclusion,
        inputData.shadowMask);
#else
    inputData.bakedGI = SAMPLE_GI(IN.uvMainAndLM.zw, SH, inputData.normalWS);
    inputData.shadowMask = SAMPLE_SHADOWMASK(IN.uvMainAndLM.zw);
#endif
}

#ifndef TERRAIN_SPLAT_BASEPASS

void NormalMapMix(float4 uvSplat01, float4 uvSplat23, inout half4 splatControl, inout half3 mixedNormal)
{
    #if defined(_NORMALMAP)
        half3 nrm = half(0.0);
        nrm += splatControl.r * UnpackNormalScale(SAMPLE_TEXTURE2D(_Normal0, sampler_Normal0, uvSplat01.xy), _NormalScale0);
        nrm += splatControl.g * UnpackNormalScale(SAMPLE_TEXTURE2D(_Normal1, sampler_Normal0, uvSplat01.zw), _NormalScale1);
        nrm += splatControl.b * UnpackNormalScale(SAMPLE_TEXTURE2D(_Normal2, sampler_Normal0, uvSplat23.xy), _NormalScale2);
        nrm += splatControl.a * UnpackNormalScale(SAMPLE_TEXTURE2D(_Normal3, sampler_Normal0, uvSplat23.zw), _NormalScale3);

        // avoid risk of NaN when normalizing.
        #if !HALF_IS_FLOAT
            nrm.z += half(0.01);
        #else
            nrm.z += 1e-5f;
        #endif

        mixedNormal = normalize(nrm.xyz);
    #endif
}

// Steep banks (B449): the layers are laid on the land from straight above, so on a steep bank one texel is
// stretched down the whole slope and the ground reads as smooth vertical streaks. Where the ground is steep the
// drawn style lays the layers from the side instead (from whichever side the bank faces, blended between the
// two), at the layer's own scale. Only steep pixels pay for the extra samples.
// It also tells the light what a steep pixel is made of, from the layers' weights: how much of it is snow and how much
// is rock. Reading that from the pixel's color flickered between the two in patches where snow meets rock (B1553).
// A snow layer is one whose average color (its smallest mip) is pale and bluer than it is red.
half StyleSnowLayer(half3 mean)
{
    return smoothstep(0.42h, 0.56h, min(mean.r, mean.g)) * smoothstep(0.035h, 0.07h, mean.b - mean.r);
}

half3 StyleSideSplat(float3 pos, half4 splatControl, half3 top, out half steep, out half snowy, out half rocky)
{
    snowy = 0.0h;
    rocky = 0.0h;
    float3 dpx = ddx(pos), dpy = ddy(pos);
    float3 n = normalize(cross(dpy, dpx));
    if (n.y < 0.0) n = -n;
    // The layer's repeats per meter: every terrain, the ranch and the world's tiles, is 600 m across. It was read
    // from how the coordinates change between pixels, but thousands of meters from the middle of the world that is
    // off by a fraction of a percent from pixel to pixel, which times the distance is half a repeat: cliffs near the
    // edge of the world turned to speckle (B1553).
    float2 perM = _Splat0_ST.xy / 600.0;
    // Half the scale from above: at full scale the layer repeats every few meters up a tall wall and its light
    // patches line up into a grid.
    float tile = max(perM.x, perM.y) * 0.5;
    // Rock shows its layers on gentler slopes than soft ground does: seen from above it was one smooth patch on a peak.
    half4 w = splatControl / max(dot(splatControl, 1.0h), HALF_MIN);
    half stony = dot(w, half4(_Splat0_ST.x < 50.0, _Splat1_ST.x < 50.0, _Splat2_ST.x < 50.0, _Splat3_ST.x < 50.0));
    steep = half(smoothstep(lerp(0.78, 0.92, stony), lerp(0.5, 0.66, stony), n.y));
    // Level layers dip gently across the land, the same way as the bands of strata below.
    float rise = pos.y + sin(pos.x * 0.021 + pos.z * 0.017) * 2.5 + pos.x * 0.03;
    float2 uvX = float2(pos.z, rise) * tile;          // a bank facing east or west
    float2 uvZ = float2(pos.x + 37.0, rise * 0.93 + 11.0) * tile;         // a bank facing north or south
    float2 gxX = ddx(uvX), gyX = ddy(uvX), gxZ = ddx(uvZ), gyZ = ddy(uvZ);
    UNITY_BRANCH
    if (steep < 0.004h) return top;
    half fx = half(n.x * n.x / max(n.x * n.x + n.z * n.z, 1e-4));
    float2 r1 = _Splat1_ST.xy / max(_Splat0_ST.xy, 1e-4), r2 = _Splat2_ST.xy / max(_Splat0_ST.xy, 1e-4), r3 = _Splat3_ST.xy / max(_Splat0_ST.xy, 1e-4);
    // Rock (the layers laid 12 m or more to a repeat) lies in long level beds: its painted patches are drawn out four
    // times along the cliff. At their own shape they read as camouflage blotches on a tall wall (B1553).
    const float2 beds = float2(0.25, 1.07);
    float2 r0 = _Splat0_ST.x < 50.0 ? beds : float2(1.0, 1.0);
    if (_Splat1_ST.x < 50.0) r1 *= beds;
    if (_Splat2_ST.x < 50.0) r2 *= beds;
    if (_Splat3_ST.x < 50.0) r3 *= beds;
    #define STYLE_SIDE(tex, r, uv, gx, gy) SAMPLE_TEXTURE2D_GRAD(tex, sampler_Splat0, (uv) * (r), (gx) * (r), (gy) * (r)).rgb
    half3 sx = STYLE_SIDE(_Splat0, r0, uvX, gxX, gyX) * _DiffuseRemapScale0.rgb * splatControl.r
             + STYLE_SIDE(_Splat1, r1, uvX, gxX, gyX) * _DiffuseRemapScale1.rgb * splatControl.g
             + STYLE_SIDE(_Splat2, r2, uvX, gxX, gyX) * _DiffuseRemapScale2.rgb * splatControl.b
             + STYLE_SIDE(_Splat3, r3, uvX, gxX, gyX) * _DiffuseRemapScale3.rgb * splatControl.a;
    half3 sz = STYLE_SIDE(_Splat0, r0, uvZ, gxZ, gyZ) * _DiffuseRemapScale0.rgb * splatControl.r
             + STYLE_SIDE(_Splat1, r1, uvZ, gxZ, gyZ) * _DiffuseRemapScale1.rgb * splatControl.g
             + STYLE_SIDE(_Splat2, r2, uvZ, gxZ, gyZ) * _DiffuseRemapScale2.rgb * splatControl.b
             + STYLE_SIDE(_Splat3, r3, uvZ, gxZ, gyZ) * _DiffuseRemapScale3.rgb * splatControl.a;
    #undef STYLE_SIDE
    half3 side = lerp(sz, sx, fx);
    rocky = stony;
    half3 m0 = SAMPLE_TEXTURE2D_LOD(_Splat0, sampler_Splat0, float2(0.5, 0.5), 12.0).rgb * _DiffuseRemapScale0.rgb;
    half3 m1 = SAMPLE_TEXTURE2D_LOD(_Splat1, sampler_Splat0, float2(0.5, 0.5), 12.0).rgb * _DiffuseRemapScale1.rgb;
    half3 m2 = SAMPLE_TEXTURE2D_LOD(_Splat2, sampler_Splat0, float2(0.5, 0.5), 12.0).rgb * _DiffuseRemapScale2.rgb;
    half3 m3 = SAMPLE_TEXTURE2D_LOD(_Splat3, sampler_Splat0, float2(0.5, 0.5), 12.0).rgb * _DiffuseRemapScale3.rgb;
    half4 white = w * half4(StyleSnowLayer(m0), StyleSnowLayer(m1), StyleSnowLayer(m2), StyleSnowLayer(m3));
    snowy = dot(white, 1.0h);
    // A tall snow face shows the snow's own average color: its texture repeats every few meters and drew a grid there.
    half3 plain = (m0 * white.r + m1 * white.g + m2 * white.b + m3 * white.a) / max(snowy, 0.01h);
    side = lerp(side, plain * dot(splatControl, 1.0h), snowy * snowy * 0.85h);
    return lerp(top, side, steep);
}

void SplatmapMix(float4 uvMainAndLM, float4 uvSplat01, float4 uvSplat23, inout half4 splatControl, out half weight, out half4 mixedDiffuse, out half4 defaultSmoothness, inout half3 mixedNormal)
{
    half4 diffAlbedo[4];

    diffAlbedo[0] = SAMPLE_TEXTURE2D(_Splat0, sampler_Splat0, uvSplat01.xy);
    diffAlbedo[1] = SAMPLE_TEXTURE2D(_Splat1, sampler_Splat0, uvSplat01.zw);
    diffAlbedo[2] = SAMPLE_TEXTURE2D(_Splat2, sampler_Splat0, uvSplat23.xy);
    diffAlbedo[3] = SAMPLE_TEXTURE2D(_Splat3, sampler_Splat0, uvSplat23.zw);

    // This might be a bit of a gamble -- the assumption here is that if the diffuseMap has no
    // alpha channel, then diffAlbedo[n].a = 1.0 (and _DiffuseHasAlphaN = 0.0)
    // Prior to coming in, _SmoothnessN is actually set to max(_DiffuseHasAlphaN, _SmoothnessN)
    // This means that if we have an alpha channel, _SmoothnessN is locked to 1.0 and
    // otherwise, the true slider value is passed down and diffAlbedo[n].a == 1.0.
    defaultSmoothness = half4(diffAlbedo[0].a, diffAlbedo[1].a, diffAlbedo[2].a, diffAlbedo[3].a);
    defaultSmoothness *= half4(_Smoothness0, _Smoothness1, _Smoothness2, _Smoothness3);

#if !defined(_TERRAIN_BLEND_HEIGHT) && !defined(STYLE_SOFT_SPLAT_EDGES) // density blending (off in the drawn style: StyleSoftSplat)
    if(_NumLayersCount <= 4)
    {
        // 20.0 is the number of steps in inputAlphaMask (Density mask. We decided 20 empirically)
        half4 opacityAsDensity = saturate((half4(diffAlbedo[0].a, diffAlbedo[1].a, diffAlbedo[2].a, diffAlbedo[3].a) - (1 - splatControl)) * 20.0);
        opacityAsDensity += 0.001h * splatControl;      // if all weights are zero, default to what the blend mask says
        half4 useOpacityAsDensityParam = { _DiffuseRemapScale0.w, _DiffuseRemapScale1.w, _DiffuseRemapScale2.w, _DiffuseRemapScale3.w }; // 1 is off
        splatControl = lerp(opacityAsDensity, splatControl, useOpacityAsDensityParam);
    }
#endif

    // Now that splatControl has changed, we can compute the final weight and normalize
    weight = dot(splatControl, 1.0h);

#ifdef TERRAIN_SPLAT_ADDPASS
    clip(weight <= 0.005h ? -1.0h : 1.0h);
#endif

#ifndef _TERRAIN_BASEMAP_GEN
    // Normalize weights before lighting and restore weights in final modifier functions so that the overal
    // lighting result can be correctly weighted.
    splatControl /= (weight + HALF_MIN);
#endif

    mixedDiffuse = 0.0h;
    mixedDiffuse += diffAlbedo[0] * half4(_DiffuseRemapScale0.rgb * splatControl.rrr, 1.0h);
    mixedDiffuse += diffAlbedo[1] * half4(_DiffuseRemapScale1.rgb * splatControl.ggg, 1.0h);
    mixedDiffuse += diffAlbedo[2] * half4(_DiffuseRemapScale2.rgb * splatControl.bbb, 1.0h);
    mixedDiffuse += diffAlbedo[3] * half4(_DiffuseRemapScale3.rgb * splatControl.aaa, 1.0h);

    NormalMapMix(uvSplat01, uvSplat23, splatControl, mixedNormal);
}

#endif

// Drawn style: the line where two ground layers meet wanders (B1984). The control map is one value per 2.3 m, and a
// clean line taken from it turns in blocks that read as stepped slabs of dirt in the grass. The place the map is read
// at is moved by a smooth wobble of up to about 1.4 m (value noise 4 m and 2 m across, so the line bends and never flecks), the same in every pass.
float2 StyleEdgeHash(float2 cell)
{
    cell -= 289.0 * floor(cell / 289.0);                // small numbers, so sin() stays exact on phones
    float2 q = float2(dot(cell, float2(127.1, 311.7)), dot(cell, float2(269.5, 183.3)));
    return frac(sin(q) * 43758.5453);
}
float2 StyleEdgeNoise(float2 p)
{
    float2 i = floor(p), f = frac(p);
    f = f * f * f * (f * (f * 6.0 - 15.0) + 10.0);      // the smoother fade: no creases in the line
    float2 a = StyleEdgeHash(i), b = StyleEdgeHash(i + float2(1.0, 0.0));
    float2 c = StyleEdgeHash(i + float2(0.0, 1.0)), d = StyleEdgeHash(i + float2(1.0, 1.0));
    return lerp(lerp(a, b, f.x), lerp(c, d, f.x), f.y) - 0.5;
}
float2 StyleEdgeWander(float2 xz)     // in control-map cells
{
    return StyleEdgeNoise(xz * 0.23) * 0.9 + StyleEdgeNoise(xz * 0.55 + 17.3) * 0.3;
}

// Drawn style: clean, soft path edges. The ground layers meet along a smooth line taken from the filtered control
// map alone, instead of the texture-driven height or density blend that left a ragged, flecked border.
// Each weight goes through the same symmetric curve (s(w) + s(1 - w) = 1, so a two-layer edge needs no fix-up),
// then the pass's weights are scaled back to the pass's own raw sum. So the weight SplatmapMix sees, the add-pass
// clip and the coverage alpha are exactly what they were, and the sum across the base and add passes is unchanged.
void StyleSoftSplat(inout half4 splatControl, half rawSum)
{
    half4 t = saturate(splatControl * 2.0h - 0.5h);           // 0.25..0.75 of a weight becomes the edge band
    half4 s = t * t * (3.0h - 2.0h * t) + 0.001h * splatControl; // smoothstep; the small term keeps a layer if all are low
    splatControl = s * (rawSum / max(dot(s, 1.0h), HALF_MIN));
}

#ifdef _TERRAIN_BLEND_HEIGHT
void HeightBasedSplatModify(inout half4 splatControl, in half4 masks[4])
{
    // heights are in mask blue channel, we multiply by the splat Control weights to get combined height
    half4 splatHeight = half4(masks[0].b, masks[1].b, masks[2].b, masks[3].b) * splatControl.rgba;
    half maxHeight = max(splatHeight.r, max(splatHeight.g, max(splatHeight.b, splatHeight.a)));

    // Ensure that the transition height is not zero.
    half transition = max(_HeightTransition, 1e-5);

    // This sets the highest splat to "transition", and everything else to a lower value relative to that, clamping to zero
    // Then we clamp this to zero and normalize everything
    half4 weightedHeights = splatHeight + transition - maxHeight.xxxx;
    weightedHeights = max(0, weightedHeights);

    // We need to add an epsilon here for active layers (hence the blendMask again)
    // so that at least a layer shows up if everything's too low.
    weightedHeights = (weightedHeights + 1e-6) * splatControl;

    // Normalize (and clamp to epsilon to keep from dividing by zero)
    half sumHeight = max(dot(weightedHeights, half4(1, 1, 1, 1)), 1e-6);
    splatControl = weightedHeights / sumHeight.xxxx;
}
#endif

void SplatmapFinalColor(inout half4 color, half fogCoord)
{
    color.rgb *= color.a;

    #ifndef TERRAIN_GBUFFER // Technically we don't need fogCoord, but it is still passed from the vertex shader.

    #ifdef TERRAIN_SPLAT_ADDPASS
        color.rgb = MixFogColor(color.rgb, half3(0,0,0), fogCoord);
    #else
        color.rgb = MixFog(color.rgb, fogCoord);
    #endif

    #endif
}

void SetupTerrainDebugTextureData(inout InputData inputData, float2 uv)
{
    #if defined(DEBUG_DISPLAY)
        #if defined(TERRAIN_SPLAT_ADDPASS)
            if (_DebugMipInfoMode != DEBUGMIPINFOMODE_NONE)
            {
                discard; // Layer 4 & beyond are done additively, doesn't make sense for the mipmap streaming debug views -> stop.
            }
        #endif

        switch (_DebugMipMapTerrainTextureMode)
        {
            case DEBUGMIPMAPMODETERRAINTEXTURE_CONTROL:
                SETUP_DEBUG_TEXTURE_DATA_FOR_TEX(inputData, TRANSFORM_TEX(uv, _Control), _Control);
                break;
            case DEBUGMIPMAPMODETERRAINTEXTURE_LAYER0:
                SETUP_DEBUG_TEXTURE_DATA_FOR_TEX(inputData, TRANSFORM_TEX(uv, _Splat0), _Splat0);
                break;
            case DEBUGMIPMAPMODETERRAINTEXTURE_LAYER1:
                SETUP_DEBUG_TEXTURE_DATA_FOR_TEX(inputData, TRANSFORM_TEX(uv, _Splat1), _Splat1);
                break;
            case DEBUGMIPMAPMODETERRAINTEXTURE_LAYER2:
                SETUP_DEBUG_TEXTURE_DATA_FOR_TEX(inputData, TRANSFORM_TEX(uv, _Splat2), _Splat2);
                break;
            case DEBUGMIPMAPMODETERRAINTEXTURE_LAYER3:
                SETUP_DEBUG_TEXTURE_DATA_FOR_TEX(inputData, TRANSFORM_TEX(uv, _Splat3), _Splat3);
                break;
            default:
                break;
        }

        // TERRAIN_STREAM_INFO: no streamInfo will have been set (no MeshRenderer); set status to "6" to reflect in the debug status that this is a terrain
        // also, set the per-material status to "4" to indicate warnings
        inputData.streamInfo = TERRAIN_STREAM_INFO;
    #endif
}

///////////////////////////////////////////////////////////////////////////////
//                  Vertex and Fragment functions                            //
///////////////////////////////////////////////////////////////////////////////

// Used in Standard Terrain shader
Varyings SplatmapVert(Attributes v)
{
    Varyings o = (Varyings)0;

    UNITY_SETUP_INSTANCE_ID(v);
    UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
    TerrainInstancing(v.positionOS, v.normalOS, v.texcoord);

    VertexPositionInputs Attributes = GetVertexPositionInputs(v.positionOS.xyz);

    o.uvMainAndLM.xy = v.texcoord;
    o.uvMainAndLM.zw = v.texcoord * unity_LightmapST.xy + unity_LightmapST.zw;

    #ifndef TERRAIN_SPLAT_BASEPASS
        o.uvSplat01.xy = TRANSFORM_TEX(v.texcoord, _Splat0);
        o.uvSplat01.zw = TRANSFORM_TEX(v.texcoord, _Splat1);
        o.uvSplat23.xy = TRANSFORM_TEX(v.texcoord, _Splat2);
        o.uvSplat23.zw = TRANSFORM_TEX(v.texcoord, _Splat3);
    #endif

#if defined(DYNAMICLIGHTMAP_ON)
    o.dynamicLightmapUV = v.texcoord * unity_DynamicLightmapST.xy + unity_DynamicLightmapST.zw;
#endif

    #if defined(_NORMALMAP) && !defined(ENABLE_TERRAIN_PERPIXEL_NORMAL)
        half3 viewDirWS = GetWorldSpaceNormalizeViewDir(Attributes.positionWS);
        float4 vertexTangent = float4(cross(float3(0, 0, 1), v.normalOS), 1.0);
        VertexNormalInputs normalInput = GetVertexNormalInputs(v.normalOS, vertexTangent);

        o.normal = half4(normalInput.normalWS, viewDirWS.x);
        o.tangent = half4(normalInput.tangentWS, viewDirWS.y);
        o.bitangent = half4(normalInput.bitangentWS, viewDirWS.z);
    #else
        #ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL
        v.normalOS = WorldCornerNormal(v.texcoord);
        #endif
        o.normal = TransformObjectToWorldNormal(v.normalOS);
        OUTPUT_SH4(Attributes.positionWS, o.normal.xyz, GetWorldSpaceNormalizeViewDir(Attributes.positionWS), o.vertexSH, o.probeOcclusion);
    #endif

    half fogFactor = 0;
    #if !defined(_FOG_FRAGMENT)
        fogFactor = ComputeFogFactor(Attributes.positionCS.z);
    #endif

    #ifdef _ADDITIONAL_LIGHTS_VERTEX
        o.fogFactorAndVertexLight.x = fogFactor;
        o.fogFactorAndVertexLight.yzw = VertexLighting(Attributes.positionWS, o.normal.xyz);
    #else
        o.fogFactor = fogFactor;
    #endif

    o.positionWS = Attributes.positionWS;
    o.clipPos = Attributes.positionCS;

    #if defined(REQUIRES_VERTEX_SHADOW_COORD_INTERPOLATOR)
        o.shadowCoord = GetShadowCoord(Attributes);
    #endif

    return o;
}

void ComputeMasks(out half4 masks[4], half4 hasMask, Varyings IN)
{
    masks[0] = 0.5h;
    masks[1] = 0.5h;
    masks[2] = 0.5h;
    masks[3] = 0.5h;

#ifdef _MASKMAP
    masks[0] = lerp(masks[0], SAMPLE_TEXTURE2D(_Mask0, sampler_Mask0, IN.uvSplat01.xy), hasMask.x);
    masks[1] = lerp(masks[1], SAMPLE_TEXTURE2D(_Mask1, sampler_Mask0, IN.uvSplat01.zw), hasMask.y);
    masks[2] = lerp(masks[2], SAMPLE_TEXTURE2D(_Mask2, sampler_Mask0, IN.uvSplat23.xy), hasMask.z);
    masks[3] = lerp(masks[3], SAMPLE_TEXTURE2D(_Mask3, sampler_Mask0, IN.uvSplat23.zw), hasMask.w);
#endif

    masks[0] *= _MaskMapRemapScale0.rgba;
    masks[0] += _MaskMapRemapOffset0.rgba;
    masks[1] *= _MaskMapRemapScale1.rgba;
    masks[1] += _MaskMapRemapOffset1.rgba;
    masks[2] *= _MaskMapRemapScale2.rgba;
    masks[2] += _MaskMapRemapOffset2.rgba;
    masks[3] *= _MaskMapRemapScale3.rgba;
    masks[3] += _MaskMapRemapOffset3.rgba;
}

// Used in Standard Terrain shader
#ifdef TERRAIN_GBUFFER
GBufferFragOutput SplatmapFragment(Varyings IN)
#else
void SplatmapFragment(
    Varyings IN
    , out half4 outColor : SV_Target0
#ifdef _WRITE_RENDERING_LAYERS
    , out uint outRenderingLayers : SV_Target1
#endif
    )
#endif
{
    UNITY_SETUP_STEREO_EYE_INDEX_POST_VERTEX(IN);
#ifdef _ALPHATEST_ON
    ClipHoles(IN.uvMainAndLM.xy);
#endif

    half3 normalTS = half3(0.0h, 0.0h, 1.0h);
    half steepGround = 0.0h, snowGround = 0.0h, rockGround = 0.0h;      // set by StyleSideSplat
#ifdef TERRAIN_SPLAT_BASEPASS
    half3 albedo = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, IN.uvMainAndLM.xy).rgb;
    half smoothness = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, IN.uvMainAndLM.xy).a;
    half metallic = SAMPLE_TEXTURE2D(_MetallicTex, sampler_MetallicTex, IN.uvMainAndLM.xy).r;
    half alpha = 1;
    half occlusion = 1;
#else
    // The layers' rows of repeated marks bend instead of running straight to the horizon, as in the everyday look (B1984).
    float2 push = WorldGroundWander(IN.positionWS.xz) / 600.0;
    IN.uvSplat01 += push.xyxy * float4(_Splat0_ST.xy, _Splat1_ST.xy);
    IN.uvSplat23 += push.xyxy * float4(_Splat2_ST.xy, _Splat3_ST.xy);

    half4 hasMask = half4(_LayerHasMask0, _LayerHasMask1, _LayerHasMask2, _LayerHasMask3);
    half4 masks[4];
    ComputeMasks(masks, hasMask, IN);

    float2 splatUV = (IN.uvMainAndLM.xy * (_Control_TexelSize.zw - 1.0f) + 0.5f) * _Control_TexelSize.xy;
    splatUV += StyleEdgeWander(IN.positionWS.xz) * _Control_TexelSize.xy;     // the layers' edges wander (B1984)
    half4 splatControl = SAMPLE_TEXTURE2D(_Control, sampler_Control, splatUV);

    half alpha = dot(splatControl, 1.0h);
#ifdef TERRAIN_SPLAT_ADDPASS
    // The second pass (layers five to eight) covers all the ground but holds little of it. It read all its layers before
    // dropping the empty pixels; this is SplatmapMix's own test, made before them (B2042). The soft edges below keep the sum.
    clip(alpha <= 0.005h ? -1.0h : 1.0h);
#endif
    // Drawn style: soft, clean edges from the control map in every pass, in place of the height blend.
    StyleSoftSplat(splatControl, alpha);

    half weight;
    half4 mixedDiffuse;
    half4 defaultSmoothness;
    SplatmapMix(IN.uvMainAndLM, IN.uvSplat01, IN.uvSplat23, splatControl, weight, mixedDiffuse, defaultSmoothness, normalTS);
    mixedDiffuse.rgb = StyleSideSplat(IN.positionWS, splatControl, mixedDiffuse.rgb, steepGround, snowGround, rockGround);
    half3 albedo = mixedDiffuse.rgb;

    half4 defaultMetallic = half4(_Metallic0, _Metallic1, _Metallic2, _Metallic3);
    half4 defaultOcclusion = half4(_MaskMapRemapScale0.g, _MaskMapRemapScale1.g, _MaskMapRemapScale2.g, _MaskMapRemapScale3.g) +
                            half4(_MaskMapRemapOffset0.g, _MaskMapRemapOffset1.g, _MaskMapRemapOffset2.g, _MaskMapRemapOffset3.g);

    half4 maskSmoothness = half4(masks[0].a, masks[1].a, masks[2].a, masks[3].a);
    defaultSmoothness = lerp(defaultSmoothness, maskSmoothness, hasMask);
    half smoothness = dot(splatControl, defaultSmoothness);

    half4 maskMetallic = half4(masks[0].r, masks[1].r, masks[2].r, masks[3].r);
    defaultMetallic = lerp(defaultMetallic, maskMetallic, hasMask);
    half metallic = dot(splatControl, defaultMetallic);

    half4 maskOcclusion = half4(masks[0].g, masks[1].g, masks[2].g, masks[3].g);
    defaultOcclusion = lerp(defaultOcclusion, maskOcclusion, hasMask);
    half occlusion = dot(splatControl, defaultOcclusion);
#endif

    InputData inputData;
    InitializeInputData(IN, normalTS, inputData);
    // Everything below asks which way the ground faces. In build 3766 the near ground had no slope at all in this look, so
    // meadows past the last tuft were one flat green: where the slope is missing or plainly wrong, the triangle's own is used.
    float3 face = cross(ddy(inputData.positionWS), ddx(inputData.positionWS));
    face *= (face.y < 0.0 ? -1.0 : 1.0) / max(length(face), 1e-9);
    if (dot(inputData.normalWS, half3(face)) < 0.4h) inputData.normalWS = half3(face);
    SetupTerrainDebugTextureData(inputData, IN.uvMainAndLM.xy);

#if defined(_DBUFFER)
    half3 specular = half3(0.0h, 0.0h, 0.0h);
    ApplyDecal(IN.clipPos,
        albedo,
        specular,
        inputData.normalWS,
        metallic,
        occlusion,
        smoothness);
#endif

    InitializeBakedGIData(IN, inputData);

#ifdef TERRAIN_GBUFFER

    BRDFData brdfData;
    InitializeBRDFData(albedo, metallic, /* specular */ half3(0.0h, 0.0h, 0.0h), smoothness, alpha, brdfData);

    // Baked lighting.
    half4 color;
    Light mainLight = GetMainLight(inputData.shadowCoord, inputData.positionWS, inputData.shadowMask);
    MixRealtimeAndBakedGI(mainLight, inputData.normalWS, inputData.bakedGI, inputData.shadowMask);
    color.rgb = GlobalIllumination(brdfData, (BRDFData)0, 0, inputData.bakedGI, occlusion, inputData.positionWS,
                                   inputData.normalWS, inputData.viewDirectionWS, inputData.normalizedScreenSpaceUV);
    color.a = alpha;
    SplatmapFinalColor(color, inputData.fogCoord);

    // Dynamic lighting: emulate SplatmapFinalColor() by scaling gbuffer material properties. This will not give the same results
    // as forward renderer because we apply blending pre-lighting instead of post-lighting.
    // Blending of smoothness and normals is also not correct but close enough?
    brdfData.albedo.rgb *= alpha;
    brdfData.diffuse.rgb *= alpha;
    brdfData.specular.rgb *= alpha;
    brdfData.reflectivity *= alpha;
    inputData.normalWS = inputData.normalWS * alpha;
    smoothness *= alpha;

    return PackGBuffersBRDFData(brdfData, inputData, smoothness, color.rgb, occlusion);
#else

    // Drawn light (B449): the ground takes a soft wrapped light so slopes facing away from the sun stay a clear
    // green instead of going dark, shade is lifted and a little cool, and there is no shine. Linear in albedo, so
    // the add pass for more than four layers still blends right.
    half farGrain = 1.0h;
#ifdef TERRAIN_SPLAT_BASEPASS
    // Far ground is one small color picture for a whole tile, so hills went smooth past a ruler-straight line (B1984,
    // build 3748). It takes the everyday look's grain: the rock's rough surface here, its light and dark at the end, so
    // the tests for snow, rock and grass below still read the plain color.
    half3 grained = albedo;
    WorldFarGrain(inputData, grained);
    farGrain = dot(grained, half3(0.3h, 0.59h, 0.11h)) / max(dot(albedo, half3(0.3h, 0.59h, 0.11h)), 0.001h);
#else
    // From the last grass tuft to that far ground a lawn was smooth felt: it shows the same clumps of light and dark.
    half pastTufts = _WorldFarGrainOn * WorldGrassCover(albedo) * smoothstep(0.55h, 0.75h, inputData.normalWS.y) * WorldPastTufts(inputData.positionWS);
    float2 stepX = ddx(inputData.positionWS.xz), stepY = ddy(inputData.positionWS.xz);
    UNITY_BRANCH
    if (pastTufts > 0.01h)
    {
        half broad = SAMPLE_TEXTURE2D_GRAD(_WorldFarGrain, sampler_WorldFarGrain, inputData.positionWS.xz * (1.0 / 231.0), stepX / 231.0, stepY / 231.0).g;
        farGrain = lerp(1.0h, dot(WorldTuftLook(inputData.positionWS, broad, stepX, stepY), half3(0.3h, 0.59h, 0.11h)), pastTufts);
    }
#endif
    // Old snow in loose patches on the winter lanes, the same as the everyday look's (B2380).
#ifdef TERRAIN_SPLAT_BASEPASS
    albedo = WorldLaneSnow(inputData.positionWS, inputData.normalWS.y, albedo, 1.0h);
#else
    albedo = WorldLaneSnow(inputData.positionWS, inputData.normalWS.y, albedo, alpha);
#endif
    Light sun = GetMainLight(inputData.shadowCoord, inputData.positionWS, inputData.shadowMask);
    half ndl = dot(inputData.normalWS, sun.direction);
    half wrap = saturate((ndl + 0.55h) / 1.55h);
    half cast = lerp(0.58h, 1.0h, smoothstep(0.25h, 0.65h, sun.shadowAttenuation));
    // Cliffs take a stronger light than open ground, so their gullies and ledges show a lit and a shaded side (B1553).
    half cliff = smoothstep(0.75h, 0.5h, inputData.normalWS.y);
    half fill = lerp(0.62h, 0.40h, cliff);
    half lit = lerp(fill, 1.0h, lerp(wrap, wrap * wrap, cliff * 0.6h)) * cast;
    half3 shadeTint = half3(0.93h, 0.97h, 1.08h);
    half3 light = sun.color * lit * 0.92h + inputData.bakedGI * occlusion * lerp(shadeTint, half3(1.0h, 1.0h, 1.0h), lit);
    half3 lamps = half3(0.0h, 0.0h, 0.0h);
#if defined(_ADDITIONAL_LIGHTS)
    uint lightCount = GetAdditionalLightsCount();
    LIGHT_LOOP_BEGIN(lightCount)
        Light lamp = GetAdditionalLight(lightIndex, inputData.positionWS, inputData.shadowMask);
        lamps += lamp.color * (lamp.distanceAttenuation * lamp.shadowAttenuation * saturate(dot(inputData.normalWS, lamp.direction) * 0.5h + 0.5h));
    LIGHT_LOOP_END
#endif
#if defined(_ADDITIONAL_LIGHTS_VERTEX)
    lamps += inputData.vertexLighting;
#endif
    light += lamps;
    // Snow (B449, winter): pale ground that is at least as blue as it is red is snow. The warm sun turned it to
    // the color of pale sand, so snow takes the same amount of light without the sun's yellow: near white in the
    // sun and clearly blue in shade.
    // Only while the season has snow out (StyleLook sets _StyleSnow): pale gray gravel and stone are not snow.
    // What kind of ground this is is told by the color its picture has. Dirt, snow and rock were measured in pictures, and in
    // true color the same dirt has 1.68 times as much red as green, not 1.27: it passed for red rock and drew pink, and
    // winter's snow passed for bare earth (B2301, build 3769). Grass alone (`grassy`, below) was measured in linear light.
#ifdef UNITY_COLORSPACE_GAMMA
    half3 seen = albedo;
#else
    half3 seen = LinearToSRGB(max(albedo, 0.0h));
#endif
    half snow = _StyleSnow * smoothstep(0.66h, 0.80h, min(seen.r, seen.g)) * step(seen.r, seen.b + 0.02h);
    // The tundra's snow is out all year: ground that is pale and clearly bluer than it is red is snow in any season
    // (gray gravel and stone are not bluer than red, so they stay as they are).
    half tundra = smoothstep(0.42h, 0.56h, min(seen.r, seen.g)) * smoothstep(0.035h, 0.07h, seen.b - seen.r);
#ifdef TERRAIN_SPLAT_BASEPASS
    // Far ground is one baked color map with no layers to read, so its rock is told by color: any dull, not green ground that is steep. Without
    // this a far peak was one smooth patch beside the layered cliffs in front of it (B1553).
    half top3 = max(seen.r, max(seen.g, seen.b)), low3 = min(seen.r, min(seen.g, seen.b));
    steepGround = smoothstep(0.92h, 0.66h, inputData.normalWS.y);
    snowGround = tundra;
    rockGround = smoothstep(0.62h, 0.42h, (top3 - low3) / max(top3, 0.02h)) * smoothstep(1.10h, 1.0h, albedo.g / max(albedo.r, 0.02h)) * (1.0h - tundra);
#endif
    tundra = lerp(tundra, snowGround, steepGround);      // steep ground: from the layers themselves, not the color
    snow = max(snow, tundra);
    // On flat open snow in full sun (Winter Village's square) that light passed the tonemap's white, so the
    // whole square went one flat color with no drifts and no shadows. The snow's light in the open is capped
    // at about what the open tundra's slopes get (they read near white and keep both), and shade keeps its
    // share of that, so a shadow always shows. Only the brightest open snow is changed.
    half3 lum = half3(0.3h, 0.59h, 0.11h);
    half litOpen = lerp(fill, 1.0h, lerp(wrap, wrap * wrap, cliff * 0.6h));                         // the same light with no shadow cast on it
    half3 lightOpen = sun.color * litOpen * 0.92h + inputData.bakedGI * occlusion * lerp(shadeTint, half3(1.0h, 1.0h, 1.0h), litOpen);
    half open = dot(lightOpen, lum);
    half amount = min(open * 1.3h, 1.55h) * dot(light, lum) / max(open, 0.001h);
    // The shade was violet-blue on screen, (160,178,215), in build 3756; snow in shade is a cooler gray, about (165,176,200).
    light = lerp(light, amount * lerp(half3(0.84h, 0.89h, 0.99h), half3(1.03h, 1.03h, 1.04h), smoothstep(0.62h, 0.95h, lit)), snow);
    light *= lerp(1.0h, 0.84h, cliff * snow);      // steep snow in full sun sat at pure white and lost its shape
    // Winter, bare ground between the snow (paths, town streets): the snow season's brighter sun washed it out to a pale
    // pink with no grain (builds 3711 and 3714, about 74%). Bare earth beside snow reads dark, so it takes less of that light.
    light *= lerp(1.0h, 0.72h, _StyleSnow * (1.0h - snow));
    // The tundra's snow is brighter than the ranch's and burned out to one flat white in the sun, which hid the
    // drifts and the shadows of houses and trees: a little less light keeps both.
    light *= lerp(1.0h, 0.80h, tundra);      // 0.92 still sat at the top of the tonemap: one flat warm gray, no drifts
    // Broad drifts laid out in world space (B449): the tundra's snow texture repeats every few meters, so wide soft
    // blue-shaded hollows tens of meters across (waves that never line up, so no grid) give the open snow its shape.
    float2 sp = inputData.positionWS.xz;
    half drift = half(sin(sp.x * 0.045 + sin(sp.y * 0.031) * 1.7) * sin(sp.y * 0.052 + sin(sp.x * 0.027) * 1.3)
        + 0.5 * sin((sp.x + sp.y) * 0.11 + sin(sp.x * 0.07) * 0.8));
    albedo *= lerp(half3(1.0h, 1.0h, 1.0h), half3(0.88h, 0.93h, 1.0h), tundra * smoothstep(0.15h, 0.85h, drift));
    half3 stalks = WorldStubbleLook(inputData.positionWS, albedo, inputData.normalWS.y);     // winter's dry grass past the last tuft
    albedo *= stalks * lerp(half3(1.0h, 1.0h, 1.0h), half3(1.0h, 0.96h, 0.79h), saturate(1.45h * (1.0h - stalks.b)));      // tawny like the tufts (Ranch/Tuft)
    // Grass ground is lit like the tufts that stand on it. The tufts take the sun plainly and the ground took it wrapped
    // round, so past the last tufts a meadow turned a step lighter along a straight line: 1.3 times by day and 2.3
    // times at sunset (build 3748, style-hills and style-lane-sunset). By moonlight the two already match.
    // Build 3756: still 1.15 times by day and 1.6 at sunset, so both ends of the range came down.
    half grassTop = max(albedo.r, albedo.g);
    half grassy = smoothstep(0.57h, 0.635h, albedo.g / max(albedo.r, 0.02h)) * smoothstep(0.38h, 0.28h, albedo.b / max(grassTop, 0.02h))
        * (1.0h - cliff) * (1.0h - snow);
    // Build 3765: 1.2 times by day and 1.8 at sunset, because the slope this is worked out from was wrong there
    // (WorldGroundNormal.hlsl). With a true slope no fitted numbers are needed: it is the tufts' own sum.
    half3 tuftLight = (sun.color * (saturate(ndl) * sun.shadowAttenuation) + inputData.bakedGI * occlusion + lamps) * 1.06h;      // 0.95 drew it a fifth darker than the tufts in true color (build 3769)
    light = lerp(light, tuftLight, grassy);
    light += sun.color * (StyleCaustic(inputData.positionWS, inputData.normalWS) * cast);
    albedo *= StyleRipple(inputData.positionWS);
    // The sea floor glowed mint, (85,203,180) in build 3748's style-sea-city beside columns at (86,135,145): sand under
    // this much water gets about half that light and keeps more of its own gray.
    // The three numbers go with the beach picture's color (Tools/style/real_sand.py): change one and the other must follow.
    albedo *= lerp(half3(1.0h, 1.0h, 1.0h), half3(0.88h, 0.38h, 0.25h), _StyleUnder * step(inputData.positionWS.y, -1.5) * (1.0h - cliff));
    // Canyon walls (B449): steep red rock shows level bands of strata, a light and a dark layer in turn, as drawn
    // canyons are painted. Only on red ground (red well over green) and only where the slope is steep.
    half redrock = smoothstep(1.45h, 1.75h, seen.r / max(seen.g, 0.02h)) * smoothstep(0.82h, 0.55h, inputData.normalWS.y);
    // Layers of uneven thickness (two waves that never line up), dipping gently across the land; soft edges and
    // a small step in tone, so the wall reads as layered rock and not as stripes.
    float dip = inputData.positionWS.y + sin(inputData.positionWS.x * 0.021 + inputData.positionWS.z * 0.017) * 2.5
        + inputData.positionWS.x * 0.03;
    half strata = half(sin(dip * 0.31) + 0.7 * sin(dip * 0.83 + 1.9));
    albedo *= 1.0h + redrock * (0.11h * smoothstep(-0.5h, 0.5h, strata) - 0.055h);
    // Gray cliffs get the same level layers, a little stronger, with a thin dark seam under some of them (B1553).
    half grayrock = saturate(rockGround * steepGround - redrock);
    half seam = smoothstep(0.90h, 1.0h, half(sin(dip * 0.47 + 0.6 * sin(dip * 0.19))));
    albedo *= 1.0h + grayrock * (0.20h * smoothstep(-0.7h, 0.7h, strata) - 0.10h - 0.13h * seam);
    // Bare dirt (paths, town streets): under the style's warm sun the earth came out salmon pink, and under the blue
    // moon a flat purple (build 3730, style-streets-*, style-lane-night, about 70%). Earth that is redder than it is
    // green, but not red rock, keeps less blue and a little less light, so it reads as dry brown soil.
    half earth = saturate((seen.r - seen.g) / max(seen.r, 0.02h) * 6.0h) * smoothstep(1.45h, 1.28h, seen.r / max(seen.g, 0.02h))
        * step(seen.b, seen.g + 0.03h) * (1.0h - snow) * (1.0h - grassy);
    albedo *= lerp(half3(1.0h, 1.0h, 1.0h), half3(0.92h, 0.93h, 0.82h), earth);      // with the browner picture (B2311): from (168,141,127) in build 3769 to about (160,139,102)
    // Night (build 3738, style-lane-night, 74%): under the blue moon the lane came out near-black maroon beside bright
    // teal grass, the wrong way around: dry dirt is the palest thing in a field by moonlight. At night earth is
    // lifted and cooled to a pale gray-brown.
    half moonlit = saturate((sun.color.b - sun.color.r) / max(sun.color.b, 0.001h) * 3.0h);
    // Build 3743: the ranch lane is redder than "earth" allows (it stops at red 1.45 times green, where red rock
    // begins), so it stayed near-black. At night every level stretch of red-brown ground counts, up to 2.1 times.
    half redRatio = seen.r / max(seen.g, 0.02h);
    half nightEarth = saturate((seen.r - seen.g) / max(seen.r, 0.02h) * 6.0h) * smoothstep(2.1h, 1.8h, redRatio)
        * step(seen.b, seen.g + 0.03h) * (1.0h - snow) * (1.0h - grassy) * smoothstep(0.80h, 0.95h, inputData.normalWS.y);
    // Measured in build 3743: the lane drew (28,22,30) beside grass at (27,50,42). The lift takes it to about (59,57,75),
    // paler than the grass and gray, not maroon.
    // Where the lane fades into grass the mix is barely redder than it is green, and the lift drew a yellow-green rim
    // along the verge (build 3748): only ground that is clearly earth gets it.
    // The lane's own picture is the roads' dirt now, half again as light as it was, so the lift is smaller (was 1.9, 2.25, 1.9).
    half clearEarth = saturate((seen.r - seen.g) / max(seen.r, 0.02h) * 6.0h - 0.5h);
    albedo *= lerp(half3(1.0h, 1.0h, 1.0h), half3(1.35h, 1.45h, 1.5h), max(earth, nightEarth) * clearEarth * moonlit);
    albedo *= WorldTreeShade(inputData.positionWS);           // trees past the real shadows stand in shade too
    albedo = WorldFarWoods(inputData.positionWS, albedo, half3(0.055h, 0.170h, 0.030h));   // treetops past the last trees a small device draws (B1984)
    albedo *= WorldHorseShadeGround(inputData.positionWS);    // and the ground under a horse (B2391)
    half4 color = half4(StyleKnee(albedo * farGrain * light), alpha);

    SplatmapFinalColor(color, inputData.fogCoord);

    outColor = half4(color.rgb, 1.0h);

#ifdef _WRITE_RENDERING_LAYERS
    outRenderingLayers = EncodeMeshRenderingLayer();
#endif
#endif
}

// Shadow pass

// Shadow Casting Light geometric parameters. These variables are used when applying the shadow Normal Bias and are set by UnityEngine.Rendering.Universal.ShadowUtils.SetupShadowCasterConstantBuffer in com.unity.render-pipelines.universal/Runtime/ShadowUtils.cs
// For Directional lights, _LightDirection is used when applying shadow Normal Bias.
// For Spot lights and Point lights, _LightPosition is used to compute the actual light direction because it is different at each shadow caster geometry vertex.
float3 _LightDirection;
float3 _LightPosition;

struct AttributesLean
{
    float4 position     : POSITION;
    float3 normalOS       : NORMAL;
    float2 texcoord     : TEXCOORD0;
    UNITY_VERTEX_INPUT_INSTANCE_ID
};

struct VaryingsLean
{
    float4 clipPos      : SV_POSITION;
    float2 texcoord     : TEXCOORD0;
    UNITY_VERTEX_OUTPUT_STEREO
};

VaryingsLean ShadowPassVertex(AttributesLean v)
{
    VaryingsLean o = (VaryingsLean)0;
    UNITY_SETUP_INSTANCE_ID(v);
    TerrainInstancing(v.position, v.normalOS, v.texcoord);

    float3 positionWS = TransformObjectToWorld(v.position.xyz);
    float3 normalWS = TransformObjectToWorldNormal(v.normalOS);

#if _CASTING_PUNCTUAL_LIGHT_SHADOW
    float3 lightDirectionWS = normalize(_LightPosition - positionWS);
#else
    float3 lightDirectionWS = _LightDirection;
#endif

    float4 clipPos = TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, lightDirectionWS));

#if UNITY_REVERSED_Z
    clipPos.z = min(clipPos.z, UNITY_NEAR_CLIP_VALUE);
#else
    clipPos.z = max(clipPos.z, UNITY_NEAR_CLIP_VALUE);
#endif

    o.clipPos = clipPos;

    o.texcoord = v.texcoord;

    return o;
}

half4 ShadowPassFragment(VaryingsLean IN) : SV_TARGET
{
#ifdef _ALPHATEST_ON
    ClipHoles(IN.texcoord);
#endif
    return 0;
}

// Depth pass

VaryingsLean DepthOnlyVertex(AttributesLean v)
{
    VaryingsLean o = (VaryingsLean)0;
    UNITY_SETUP_INSTANCE_ID(v);
    UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
    TerrainInstancing(v.position, v.normalOS);
    o.clipPos = TransformObjectToHClip(v.position.xyz);
    o.texcoord = v.texcoord;
    return o;
}

half4 DepthOnlyFragment(VaryingsLean IN) : SV_TARGET
{
#ifdef _ALPHATEST_ON
    ClipHoles(IN.texcoord);
#endif
#ifdef SCENESELECTIONPASS
    // We use depth prepass for scene selection in the editor, this code allow to output the outline correctly
    return half4(_ObjectId, _PassValue, 1.0, 1.0);
#endif
    return IN.clipPos.z;
}

#endif
