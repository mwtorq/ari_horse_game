// The light a city bus throws on the street after dark (B2477): from its lit windows a soft band on each side, a step away from
// the bus because the sills hide the ground close by, and from the glass doors on the curb side two brighter patches right at
// the step. Added over the ground as light is, and it shows the ground's own stones: the paving of the city's blocks by place,
// as in CityLife/ShopSpill (one 74 m grid, the curb's face 30 m from a block's middle), and the asphalt outside them. The
// mesh lies flat on the road; points over a sidewalk are lifted by the curb's 15 cm. It lives under the bus's Lamps, so it is
// on from dusk to dawn. uv: meters out from the bus's side, and meters along it from its middle; uv2.x: 1 on the door side.
Shader "CityLife/BusSpill"
{
    Properties
    {
        _Color ("Light", Color) = (1, 0.93, 0.79, 1)
        _Windows ("Strength from the windows", Float) = 0.20
        _Doors ("Strength from the doors", Float) = 0.62
        _Brick ("Brick inside the blocks", 2D) = "gray" {}
        _Pave ("Sidewalk squares", 2D) = "gray" {}
        _Road ("Asphalt", 2D) = "gray" {}
        _Block ("Middle of a block: x, z", Vector) = (2562, 3424, 0, 0)
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-60" "RenderType" = "Transparent" "IgnoreProjector" = "True" "DisableBatching" = "True" }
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
                float _Windows;
                float _Doors;
                float4 _Block;
            CBUFFER_END
            TEXTURE2D(_Brick); SAMPLER(sampler_Brick);
            TEXTURE2D(_Pave); SAMPLER(sampler_Pave);
            TEXTURE2D(_Road); SAMPLER(sampler_Road);

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; float2 side : TEXCOORD1; };
            struct Varyings { float4 positionCS : SV_POSITION; float3 uv : TEXCOORD0; float fog : TEXCOORD1; float2 at : TEXCOORD2; float2 road : TEXCOORD3; };

            float2 InBlock(float2 at) { return at - 74.0 * floor(at / 74.0 + 0.5); }

            Varyings vert(Attributes v)
            {
                Varyings o;
                float3 p = TransformObjectToWorld(v.positionOS.xyz);
                o.at = p.xz - _Block.xy;
                o.road = p.xz * 0.1667;                          // 6 m a picture, as on the street
                float2 q = abs(InBlock(o.at));
                p.y += max(q.x, q.y) < 30.1 ? 0.15 : 0.0;        // up on the sidewalk
                o.positionCS = TransformWorldToHClip(p);
                o.uv = float3(v.uv, v.side.x);
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half3 Ground(float2 at, float2 road)
            {
                float2 dx = ddx(at), dy = ddy(at);
                float2 q = InBlock(at);
                float far = max(abs(q.x), abs(q.y));
                half3 brick = SAMPLE_TEXTURE2D_GRAD(_Brick, sampler_Brick, -q / 6.0, dx / 6.0, dy / 6.0).rgb;
                half3 pave = SAMPLE_TEXTURE2D_GRAD(_Pave, sampler_Pave, -q / 4.0, dx / 4.0, dy / 4.0).rgb;
                half3 asphalt = SAMPLE_TEXTURE2D(_Road, sampler_Road, road).rgb;
                return far < 24.2 ? brick : far < 28.5 ? pave : far < 30.0 ? half3(0.20, 0.19, 0.17) : asphalt;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float out_ = max(i.uv.x, 0.0), along = i.uv.y;
                // through the windows: nothing under the sill, most two meters out, gone by five; its ends blur with distance
                float ends = 1.0 - smoothstep(4.9, 5.7 + 0.28 * out_, abs(along));
                float windows = smoothstep(0.25, 1.9, out_) * (1.0 - smoothstep(1.9, 4.9, out_)) * ends;
                // through the doors, whose glass reaches the step
                float blur = 0.10 + 0.30 * out_;
                float2 off = abs(along - float2(4.9, -0.4));
                float2 open = 1.0 - smoothstep(0.62 - blur * 0.5, 0.62 + blur, off);
                float doors = (open.x + open.y) * pow(saturate(1.0 - out_ / 3.4), 1.6) * i.uv.z;
                half3 c = _Color.rgb * (half)(_Windows * windows + _Doors * doors) * Ground(i.at, i.road);
                c = MixFogColor(c, half3(0, 0, 0), i.fog);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
}
