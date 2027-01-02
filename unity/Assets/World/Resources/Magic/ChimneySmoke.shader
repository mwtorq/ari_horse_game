// Smoke rising from a chimney (B1984: the snowed-in houses of the Winter Village stood cold and empty). The model
// ChimneySmoke (Tools/world/build_town_art.py) is sixteen cards stacked over its own foot; here each one climbs out of the
// pot, swells, is taken by the wind and thins away, then starts again at the bottom. All of it is worked out per corner on
// the graphics chip, so it costs no script, no animator and one draw a chimney, and it also shows in the build's stills.
// uv0: x, y = the corner, 0 to 1; x from 2 to 3 = a winter-only chimney, which smokes while snow lies on the ground;
// x over 4 = the corners of the space the smoke can drift in, never drawn.
Shader "World/ChimneySmoke"
{
    Properties
    {
        _BaseMap ("One puff", 2D) = "white" {}
        _BaseColor ("Smoke", Color) = (0.80, 0.82, 0.86, 0.72)
    }
    SubShader
    {
        Tags { "RenderType" = "Transparent" "Queue" = "Transparent+30" "RenderPipeline" = "UniversalPipeline" "IgnoreProjector" = "True" }
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #pragma multi_compile_instancing
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            TEXTURE2D(_BaseMap);
            SAMPLER(sampler_BaseMap);
            half _WorldStubble;                                       // 1 while winter's snow is on the ground (Rider.Seasons)
            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
                half4 _BaseColor;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                half4 color : TEXCOORD1;
                half fogFactor : TEXCOORD2;
            };

            static const float CARD = 0.5, TALL = 8.0, CARDS = 16.0;      // as the model is built

            Varyings vert(Attributes input)
            {
                Varyings o;
                UNITY_SETUP_INSTANCE_ID(input);
                bool winter = input.uv.x > 1.5 && input.uv.x < 3.5;
                bool drawn = input.uv.x < 3.5 && (!winter || _WorldStubble > 0.5h);
                float2 corner = float2(winter ? input.uv.x - 2.0 : input.uv.x, input.uv.y) - 0.5;

                float3 foot = TransformObjectToWorld(float3(0.0, 0.0, 0.0));
                float rest = TransformObjectToWorld(input.positionOS.xyz).y - foot.y - corner.y * CARD;
                float card = floor(rest / TALL * CARDS);
                float own = frac(dot(foot.xz, float2(0.137, 0.271)));                // no two chimneys puff together
                float age = frac((card + 0.5) / CARDS + _Time.y * 0.085 + own);

                // Warm smoke goes straight up for a meter or two, then the cold air bends it over and it draws out level.
                float gust = _Time.y * 0.11 + foot.x * 0.004;
                float2 way = normalize(float2(1.0, 0.45) + 0.35 * float2(sin(gust), cos(gust * 0.7)));
                float2 drift = way * (4.6 * pow(age, 1.7));
                float curl = _Time.y * 0.5 + card * 2.1;
                drift += float2(sin(curl), cos(curl * 0.8)) * (0.34 * age);
                float3 at = foot + float3(drift.x, 3.9 * pow(age, 0.72), drift.y);

                float turn = card * 2.4 + own * 6.0 + age * 1.1, c = cos(turn), s = sin(turn);
                float2 q = float2(corner.x * c - corner.y * s, corner.x * s + corner.y * c) * lerp(0.42, 2.5, pow(age, 0.8));
                float3 p = at + UNITY_MATRIX_V[0].xyz * q.x + UNITY_MATRIX_V[1].xyz * q.y;
                o.positionCS = drawn ? TransformWorldToHClip(p) : float4(2.0, 2.0, 2.0, 1.0);
                o.uv = corner + 0.5;

                Light sun = GetMainLight();
                half3 light = SampleSH(half3(0.0h, 1.0h, 0.0h)) + sun.color * (0.55h * saturate(sun.direction.y * 2.0h));
                half thin = smoothstep(0.0, 0.05, age) * pow(1.0 - age, 1.3);
                o.color = half4(_BaseColor.rgb * min(light, 1.15h), _BaseColor.a * thin);
                o.fogFactor = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                half4 puff = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv);
                half3 color = i.color.rgb * (0.75h + 0.25h * puff.r);
                return half4(MixFog(color, i.fogFactor), i.color.a * puff.a);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
