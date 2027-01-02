// The light of a shop window on the sidewalk after dark (B2161): a flat patch in front of each window of the plain city
// buildings, added over the paving as light is, brightest by the wall and fading out toward the curb, with the soft shadows of the
// window's two mullions. Drawn from its place on the patch (uv: x across, -1 to 1 at that distance; y out from the wall, 0 to 1),
// so it needs no texture for that. CityLife.nightGlows switches it on from dusk to dawn.
// It falls on the paving's own picture (B2343): in true color it lay over the bricks and joints as a flat beige card. The city's
// blocks are all laid the same way round on one 74 m grid, so the place alone says which paving is there and which part of its
// picture (city_block in build_town_art.py: brick out to 24.2 m from the middle, sidewalk squares out to 28.5 m, then granite).
// A bus shelter's pool of light (ShelterLamp) uses it too, with its own round picture as the shape.
Shader "CityLife/ShopSpill"
{
    Properties
    {
        _Color ("Light", Color) = (1, 0.85, 0.64, 1)
        _Strength ("Strength", Float) = 0.8
        _Brick ("Brick inside the blocks", 2D) = "gray" {}
        _Pave ("Sidewalk squares", 2D) = "gray" {}
        _Block ("Middle of a block: x, z", Vector) = (2562, 3424, 0, 0)
        _Shape ("Shape of the light", 2D) = "black" {}
        _Pictured ("Shape from the picture", Float) = 0
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-61" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "Spill"
            Tags { "LightMode" = "UniversalForward" }
            Blend One One
            ZWrite Off
            ZTest LEqual
            Cull Off
            Offset -1, -1

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half4 _Color;
                half _Strength;
                half _Pictured;
                float4 _Block;
            CBUFFER_END
            TEXTURE2D(_Brick); SAMPLER(sampler_Brick);
            TEXTURE2D(_Pave); SAMPLER(sampler_Pave);
            TEXTURE2D(_Shape); SAMPLER(sampler_Shape);

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; float fog : TEXCOORD1; float2 at : TEXCOORD2; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = v.uv;
                o.at = TransformObjectToWorld(v.positionOS.xyz).xz - _Block.xy;
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            // the paving's own color there
            half3 Ground(float2 at)
            {
                float2 dx = ddx(at), dy = ddy(at);
                float2 q = at - 74.0 * floor(at / 74.0 + 0.5);
                float far = max(abs(q.x), abs(q.y));
                half3 brick = SAMPLE_TEXTURE2D_GRAD(_Brick, sampler_Brick, -q / 6.0, dx / 6.0, dy / 6.0).rgb;
                half3 pave = SAMPLE_TEXTURE2D_GRAD(_Pave, sampler_Pave, -q / 4.0, dx / 4.0, dy / 4.0).rgb;
                return far < 24.2 ? brick : far < 28.5 ? pave : half3(0.20, 0.19, 0.17);
            }

            half4 frag(Varyings i) : SV_Target
            {
                float away = saturate(i.uv.y), across = abs(i.uv.x);
                float soft = 0.06 + 0.30 * away;                                     // every edge blurs with distance from the glass
                float side = 1.0 - smoothstep(0.86 - soft, 0.86 + soft * 0.45, across);
                float bar = (across - 0.30) / (0.035 + 0.16 * away);                 // the mullions' shadows
                float bars = 1.0 - (0.55 * (1.0 - away)) * exp(-bar * bar);
                float fall = smoothstep(0.0, 0.05, away) * pow(1.0 - away, 1.4);
                half3 light = side * bars * fall;
                if (_Pictured > 0.5) light = SAMPLE_TEXTURE2D(_Shape, sampler_Shape, i.uv).rgb;
                half3 c = _Color.rgb * light * _Strength * Ground(i.at);
                c = MixFogColor(c, half3(0, 0, 0), i.fog);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
}
