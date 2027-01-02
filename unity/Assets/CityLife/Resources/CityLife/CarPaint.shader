// The painted bodies of cars, pickups and city buses (B2371). Painted metal under clear lacquer mirrors the sky, the
// buildings along the street and the asphalt, faintly where you look straight at it and strongly along a hood or a
// roof. The bright look drew it as it draws a horse's coat, with no mirror at all, so cars read as plastic models.
// It is its own shader, so both looks show the same paint (Style.StyleLook changes only the shaders it knows).
//
// The mirrored street is worked out, not looked up: open sky over an uneven line of roofs, walls below it, the road
// under that, each lit by the game's own sun and sky, so it follows the hour, the weather and the night. That costs a
// few lines of arithmetic and no picture, for the phones' sake. _MetallicGlossMap (metal in red, gloss in alpha) keeps
// the tires' rubber and the black trim dull. _Glass is for the windows: see-through, tinted by the color's alpha, with both
// faces of the pane mirroring.
Shader "CityLife/CarPaint"
{
    Properties
    {
        [MainTexture] _BaseMap ("Paint", 2D) = "white" {}
        [MainColor] _BaseColor ("Color", Color) = (1, 1, 1, 1)
        _MetallicGlossMap ("Metal (red) and gloss (alpha)", 2D) = "white" {}
        _Smoothness ("Gloss", Range(0, 1)) = 0.8
        _Metallic ("Metal where there is no picture of it", Range(0, 1)) = 0
        _HasMap ("The picture of metal and gloss is there", Float) = 0
        _Lacquer ("Strength of the mirrored street", Range(0, 2)) = 0.85
        _Glass ("See-through (car windows)", Float) = 0
        _SrcBlend ("Source blend", Float) = 1
        _DstBlend ("Destination blend", Float) = 0
        _ZWrite ("Depth write", Float) = 1
    }
    SubShader
    {
        Tags { "RenderType" = "Opaque" "Queue" = "Geometry" "RenderPipeline" = "UniversalPipeline" }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

        TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
        TEXTURE2D(_MetallicGlossMap); SAMPLER(sampler_MetallicGlossMap);

        CBUFFER_START(UnityPerMaterial)
            float4 _BaseMap_ST;
            half4 _BaseColor;
            half _Smoothness;
            half _Metallic;
            half _HasMap;
            half _Lacquer;
            half _Glass;
            half _SrcBlend;
            half _DstBlend;
            half _ZWrite;
        CBUFFER_END
        ENDHLSL

        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull Back
            Blend [_SrcBlend] [_DstBlend]
            ZWrite [_ZWrite]

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE
            #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile _ _CLUSTER_LIGHT_LOOP
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #pragma multi_compile_fog
            #pragma multi_compile_instancing

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 positionWS : TEXCOORD1;
                half3 normalWS : TEXCOORD2;
                half4 fogAndVertexLight : TEXCOORD3;        // x fog, yzw light from lamps set to per-vertex
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input, o);
                VertexPositionInputs p = GetVertexPositionInputs(input.positionOS.xyz);
                o.positionCS = p.positionCS;
                o.positionWS = p.positionWS;
                o.normalWS = TransformObjectToWorldNormal(input.normalOS);
                o.uv = TRANSFORM_TEX(input.uv, _BaseMap);
                half3 vertexLight = VertexLighting(p.positionWS, o.normalWS);
                o.fogAndVertexLight = half4(ComputeFogFactor(p.positionCS.z), vertexLight);
                return o;
            }

            half _CityGlow;                                     // 1 on the city's streets after dark (B2432), set by the day clock

            // What the lacquer mirrors along r: p is the place on the car, soft how much the gloss blurs it.
            half3 Street(float3 r, float3 p, half soft, half3 sunDir, half3 sunColor)
            {
                half3 up = SampleSH(half3(0.0h, 1.0h, 0.0h));
                half high = saturate(sunDir.y);
                float2 way = r.xz / max(length(r.xz), 1e-3);
                // the sky: palest over the roofs, deeper overhead, with a few soft clouds
                half cloud = smoothstep(0.1h, 0.9h, sin(r.x * 5.0 + r.z * 3.1 + 1.3) * sin(r.z * 4.3 - r.x * 2.2 + 0.4));
                half3 sky = up * (lerp(1.55h, 0.8h, sqrt(saturate(r.y))) + 0.35h * cloud);
                // the walls of the street, the sunny side of it brighter, and their uneven roofs, which slide by as the car drives
                half3 wall = 0.34h * (up * 0.6h + sunColor * (0.45h * saturate(dot(sunDir.xz, -way))));
                half tops = 0.25h + 0.13h * sin(way.x * 9.0 + p.x * 0.06) * sin(way.y * 8.0 + p.z * 0.06 + 1.0);
                half3 road = 0.11h * (up + sunColor * high);
                half3 c = lerp(wall, sky, smoothstep(tops - 0.03h - soft, tops + 0.03h + soft, (half)r.y));
                return lerp(road, c, smoothstep(-0.03h - soft, 0.01h + soft, (half)r.y));
            }

            float Toss(float2 k) { return frac(sin(dot(k, float2(12.9898, 78.233))) * 43758.5453); }

            // After dark: the lit windows and shops of the two sides of the street, where the mirrored ray meets them, so they
            // slide along a hood as the car drives. The streets lie on one 74 m grid, with the buildings 13 m from their middles.
            // Windows finer than a pixel turn into their average. foot is the height of the road under the car.
            half3 LitStreet(float3 r, float3 p, float foot, half soft)
            {
                const float2 mid = float2(2599.0, 3461.0);              // where two streets cross
                float2 q = (frac((p.xz - mid) / 74.0 + 0.5) - 0.5) * 74.0;
                bool north = abs(q.x) < abs(q.y);                       // on a street that runs north and south
                float across = north ? q.x : q.y, along = north ? p.z - mid.y : p.x - mid.x;
                float2 d = north ? r.xz : r.zx;
                float side = d.x < 0.0 ? -1.0 : 1.0, t = clamp((side * 13.0 - across) / (side * max(abs(d.x), 0.01)), 0.0, 400.0);
                along += d.y * t;
                float up = p.y - foot + r.y * t, house = floor(along / 12.3333);
                float2 cell = float2(along / 3.0833, (up - 4.4) / 3.5), id = floor(cell), f = abs(cell - id - 0.5);
                float2 wide = max(fwidth(float2(along / 3.0833, up / 3.5)) * 1.5, 0.02) + soft * 2.0;
                float2 pane = smoothstep(0.0, 1.0, saturate((float2(0.27, 0.30) - f) / wide + 0.5));
                half fine = saturate(max(wide.x, wide.y) * 1.5 - 0.5);
                half kind = step(0.5, Toss(float2(house, side * 3.0)));
                half3 glow = lerp(half3(0.24h, 0.14h, 0.06h), half3(0.20h, 0.20h, 0.175h), kind);
                half rooms = lerp(step(0.52, Toss(id + side * 17.0)) * pane.x * pane.y, 0.16h, fine) * smoothstep(-0.05, 0.05, cell.y);
                half shops = smoothstep(0.4, 0.8, up) * smoothstep(3.7, 3.3, up) * lerp(saturate((0.43 - abs(frac(along / 6.1667) - 0.5)) / max(wide.x * 0.5, 0.02) + 0.5), 0.86h, fine);
                half3 c = glow * rooms + half3(0.20h, 0.115h, 0.055h) * shops + 0.006h;
                float top = 17.0 + 30.0 * Toss(float2(house, side * 5.0 + 1.0)), open = (abs(frac(along / 74.0 + 0.5) - 0.5)) * 74.0;
                return c * (step(up, top) * smoothstep(-0.1, 0.1, up) * step(13.0, open));
            }

            half4 frag(Varyings i) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(i);
                half3 albedo = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv).rgb * _BaseColor.rgb;
                half2 made = half2(_Metallic, _Smoothness);
                if (_HasMap > 0.5h) made = SAMPLE_TEXTURE2D(_MetallicGlossMap, sampler_MetallicGlossMap, i.uv).ra * half2(1.0h, _Smoothness);
                half metal = made.x, gloss = made.y;
                half coat = smoothstep(0.3h, 0.65h, gloss);

                half3 N = normalize(i.normalWS);
                half3 V = normalize(_WorldSpaceCameraPos - i.positionWS);

                InputData inputData = (InputData)0;                 // the light loop reads these two fields
                inputData.positionWS = i.positionWS;
                inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(i.positionCS);

                Light sun = GetMainLight(TransformWorldToShadowCoord(i.positionWS), i.positionWS, half4(1, 1, 1, 1));
                half cast = sun.shadowAttenuation;
                half3 ambient = SampleSH(N);
                // Less of the sky's blue in the shade, as on everything else on the street.
                ambient = lerp(ambient, dot(ambient, half3(0.2126h, 0.7152h, 0.0722h)).xxx, 0.45h);
                half3 light = sun.color * (saturate(dot(N, sun.direction)) * cast) + ambient;
                half shine = lerp(20.0h, 380.0h, gloss * gloss);
                half3 glint = sun.color * (pow(saturate(dot(N, normalize(sun.direction + V))), shine) * cast * saturate(dot(N, sun.direction) * 8.0h));

            #if defined(_ADDITIONAL_LIGHTS)
                uint lightCount = GetAdditionalLightsCount();
                LIGHT_LOOP_BEGIN(lightCount)
                    Light lamp = GetAdditionalLight(lightIndex, i.positionWS, half4(1, 1, 1, 1));
                    half3 got = lamp.color * (lamp.distanceAttenuation * lamp.shadowAttenuation);
                    light += got * saturate(dot(N, lamp.direction));
                    glint += got * pow(saturate(dot(N, normalize(lamp.direction + V))), shine);
                LIGHT_LOOP_END
            #endif
                light += i.fogAndVertexLight.yzw;

                half facing = saturate(dot(N, V));
                half edge = 1.0h - facing;
                half bounce = 0.04h + 0.96h * (edge * edge * edge * edge * edge);
                half clear_ = 1.0h;
                if (_Glass > 0.5h)
                {
                    bounce = 1.0h - (1.0h - bounce) * (1.0h - bounce);
                    light *= _BaseColor.a;
                    clear_ = saturate(_BaseColor.a + bounce);
                }
                half3 mirror = lerp(bounce.xxx, max(albedo, bounce.xxx), metal) * (coat * _Lacquer);
                half3 seen = Street(reflect(-V, N), i.positionWS, saturate(0.8h - gloss) * 0.3h, sun.direction, sun.color);
                if (_CityGlow > 0.01h) seen += LitStreet(reflect(-V, N), i.positionWS, UNITY_MATRIX_M._m13, _Glass > 0.5h ? 0.05h : 0.11h + 0.2h * saturate(1.0h - gloss) + 0.12h * metal) * _CityGlow;      // B2502

                half3 col = albedo * light * (1.0h - 0.85h * metal) * (1.0h - bounce * coat * 0.8h);
                col += seen * mirror + glint * (mirror * 8.0h);
                // colors are already weighed by how much of the glass is there, so the haze is too
                return half4(MixFog(col / max(clear_, 0.01h), i.fogAndVertexLight.x) * clear_, clear_);
            }
            ENDHLSL
        }

        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode" = "ShadowCaster" }
            Cull Back
            ZWrite On
            ZTest LEqual
            ColorMask 0

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW

            float3 _LightDirection;
            float3 _LightPosition;

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings { float4 positionCS : SV_POSITION; };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                float3 positionWS = TransformObjectToWorld(input.positionOS.xyz);
                float3 normalWS = TransformObjectToWorldNormal(input.normalOS);
            #if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
                float3 lightDirectionWS = normalize(_LightPosition - positionWS);
            #else
                float3 lightDirectionWS = _LightDirection;
            #endif
                float4 positionCS = TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, lightDirectionWS));
            #if UNITY_REVERSED_Z
                positionCS.z = min(positionCS.z, UNITY_NEAR_CLIP_VALUE);
            #else
                positionCS.z = max(positionCS.z, UNITY_NEAR_CLIP_VALUE);
            #endif
                o.positionCS = positionCS;
                return o;
            }

            half4 frag(Varyings i) : SV_Target { return 0; }
            ENDHLSL
        }

        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode" = "DepthOnly" }
            Cull Back
            ZWrite On
            ColorMask R

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing

            struct Attributes { float4 positionOS : POSITION; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings { float4 positionCS : SV_POSITION; };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                o.positionCS = TransformObjectToHClip(input.positionOS.xyz);
                return o;
            }

            half4 frag(Varyings i) : SV_Target { return i.positionCS.z; }
            ENDHLSL
        }
    }
    FallBack Off
}
