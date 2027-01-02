// Standing water in the caves, the Old Quarry's gallery and the Gem Mine, and the wet rock round it (B1924, user:
// "water should be better drawn in caves/quarry/mine"). One material for every cave pool. The mesh (CavePool, built by
// Tools/world/build_town_art.py cave_pool_mesh) says what each point is, in uv0:
//   water:    x = depth in meters, y = -1
//   wet rock: x = 0, y = how wet (1 at the waterline, 0 where the rock is dry)
// Water darkens with depth, carries slow ripples and now and then the rings of a falling drip, and shows the lanterns as
// broken glints; it mirrors the dim lit roof and never the sky, which is what made the old puddles read as pale blue
// cutouts. Wet rock is drawn as a dark, slightly shiny skin that fades out. No textures, no depth or color buffer reads:
// cheap enough for the 3 GB iPad.
Shader "World/CaveWater"
{
    Properties
    {
        _Deep ("Deep water", Color) = (0.070, 0.118, 0.116, 1)
        _Shallow ("Shallow water", Color) = (0.190, 0.205, 0.175, 1)
        _Wet ("Wet rock", Color) = (0.050, 0.045, 0.040, 1)
        _Roof ("Roof seen in the water", Color) = (0.34, 0.27, 0.20, 1)
    }
    SubShader
    {
        Tags { "RenderType" = "Transparent" "Queue" = "Transparent" "RenderPipeline" = "UniversalPipeline" }
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off
            Cull Back

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile _ _CLUSTER_LIGHT_LOOP
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half4 _Deep;
                half4 _Shallow;
                half4 _Wet;
                half4 _Roof;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 positionWS : TEXCOORD0;
                half3 normalWS : TEXCOORD1;
                float2 kind : TEXCOORD2;             // x depth, y wetness (or -1 on water)
                half fogFactor : TEXCOORD3;
            };

            Varyings vert(Attributes input)
            {
                Varyings o;
                VertexPositionInputs p = GetVertexPositionInputs(input.positionOS.xyz);
                o.positionCS = p.positionCS;
                o.positionWS = p.positionWS;
                o.normalWS = TransformObjectToWorldNormal(input.normalOS);
                o.kind = input.uv;
                o.fogFactor = ComputeFogFactor(p.positionCS.z);
                return o;
            }

            float Hash(float2 p)
            {
                return frac(sin(dot(p, float2(127.1, 311.7))) * 43758.5453);
            }

            // Uneven rock, 0 to 1, in lumps about a unit across.
            half Lumps(float2 p)
            {
                float2 c = floor(p), f = p - c;
                f = f * f * (3.0 - 2.0 * f);
                return lerp(lerp(Hash(c), Hash(c + float2(1, 0)), f.x), lerp(Hash(c + float2(0, 1)), Hash(c + 1.0), f.x), f.y);
            }

            // The slope of the water's surface at a point (x and z), from two slow crossing swells and one drip.
            float2 Slope(float2 p, float t)
            {
                float2 a = float2(0.80, 0.60), b = float2(-0.50, 0.86);
                float2 g = a * cos(dot(p, a) * 7.0 + t * 1.3) + b * (0.6 * cos(dot(p, b) * 11.0 - t * 1.7));
                // a drip now and then: rings that widen and die away, in 2 m cells that each keep their own time
                float2 cell = floor(p / 2.1);
                float2 c = p - (cell + 0.5) * 2.1 - (float2(Hash(cell), Hash(cell + 7.3)) - 0.5) * 0.8;
                float r = length(c);
                float ph = frac(t * 0.22 + Hash(cell + 3.1));
                float ring = sin((r - ph * 1.1) * 40.0) * exp(-abs(r - ph * 1.1) * 9.0) * (1.0 - ph) * saturate(1.0 - r);
                return g + (c / max(r, 1e-3)) * (ring * 6.0);
            }

            half4 frag(Varyings i) : SV_Target
            {
                half water = step(i.kind.y, -0.5h);
                float depth = max(i.kind.x, 0.0);
                float2 slope = Slope(i.positionWS.xz, _Time.y) * 0.018 * saturate(depth * 12.0);
                float3 N = normalize(lerp(normalize(i.normalWS), float3(-slope.x, 1.0, -slope.y), water));
                float3 V = normalize(_WorldSpaceCameraPos - i.positionWS);

                // light that reaches this point: the sky's share, and every lantern in range
                half3 ambient = SampleSH(float3(0, 1, 0));
                half3 lit = ambient;
                half3 glint = 0;
                // the rock that the surface mirrors: follow the mirrored line to the roof or the far wall and ask how the
                // lanterns light it there. With the pool's own light a pool in a dark hall was a black hole in the floor (B1984).
                float3 R = reflect(-V, N);
                R.y = abs(R.y);
                float3 Q = i.positionWS + R * min(7.0, 3.4 / max(R.y, 0.05));
                half3 seen = ambient;
                half shine = lerp(48.0h, 260.0h, water);
            #if defined(_ADDITIONAL_LIGHTS)
                InputData inputData = (InputData)0;                 // the light loop reads these two fields
                inputData.positionWS = i.positionWS;
                inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(i.positionCS);
                uint lightCount = GetAdditionalLightsCount();
                LIGHT_LOOP_BEGIN(lightCount)
                    Light lamp = GetAdditionalLight(lightIndex, i.positionWS, half4(1, 1, 1, 1));
                    half3 c = lamp.color * lamp.distanceAttenuation;
                    lit += c * saturate(dot(N, lamp.direction));
                    Light there = GetAdditionalLight(lightIndex, Q, half4(1, 1, 1, 1));
                    seen += there.color * min(there.distanceAttenuation, 1.0) * 0.6h;
                    half3 H = normalize(lamp.direction + V);
                    glint += c * pow(saturate(dot(N, H)), shine);
                LIGHT_LOOP_END
            #endif

                half ndv = saturate(dot(N, V));
                half fres = 0.03h + 0.97h * pow(1.0h - ndv, 3.6h);
                // water: its own color by depth, the dim roof mirrored more at a low angle, glints on top
                half deep = saturate(depth / 0.26);
                half3 body = lerp(_Shallow.rgb, _Deep.rgb, deep) * lit;
                float2 rock = float2(Q.x + 0.7 * Q.z, Q.y * 2.2 + 0.4 * Q.z);
                half3 mirror = _Roof.rgb * seen * 2.4h * (0.55h + 0.6h * Lumps(rock * 0.9) + 0.35h * Lumps(rock * 2.7));
                half3 wcol = lerp(body, mirror, fres) + glint * 1.4h;
                // clear cave water: the gravel shows through it, dimmer with depth (at 94% a pool was a black hole in the floor, B1984)
                half walpha = max(lerp(0.30h, 0.72h, deep), fres);
                // wet rock: darker and a little shiny, fading to dry
                half wet = saturate(i.kind.y);
                half3 rcol = _Wet.rgb * lit + mirror * (0.2h * fres) + glint * 0.22h * wet;
                half ralpha = wet * 0.58h;

                half3 col = lerp(rcol, wcol, water);
                half alpha = lerp(ralpha, walpha, water);
                col = MixFog(col, i.fogFactor);
                return half4(col, alpha);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
