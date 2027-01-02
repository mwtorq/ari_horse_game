// A street lamp's light on the ground, from dusk to dawn (B2453). Only the few lamps nearest you have a real light, and that one
// falls off so fast that the street between two lamps stayed black; the painted dot under the others was a beige haze. This patch
// makes the ground itself brighter by as much as the lamp throws on it, so paving, markings and cracks stay as they are. It works
// in the same units as the real light: under a lamp that has one it adds only what the real light leaves out farther away, so the
// ground looks the same whether a lamp's light is real or not. World.WorldLamps places the patches and sets the numbers.
Shader "CityLife/LampGround"
{
    Properties
    {
        _Color ("Light", Color) = (1, 0.83, 0.56, 1)
        _Under ("Light already on the ground", Vector) = (0.09, 0.08, 0.08, 0)
        _Lamp ("Power, height, range and share of the real light", Vector) = (16, 3.2, 24, 0)
        _Pool ("Peak, width, end, strength", Vector) = (0.9, 6, 15, 1)
        _Passes ("Passes drawn", Float) = 1
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-58" "RenderType" = "Transparent" "IgnoreProjector" = "True" }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

        CBUFFER_START(UnityPerMaterial)
            half4 _Color;
            float4 _Under;
            float4 _Lamp;
            float4 _Pool;
            half _Passes;
        CBUFFER_END

        struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; };
        struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; float fog : TEXCOORD1; };

        Varyings vert(Attributes v)
        {
            Varyings o;
            o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
            o.uv = (v.uv - 0.5) * 2.0;
            o.fog = ComputeFogFactor(o.positionCS.z);
            return o;
        }

        half4 frag(Varyings i) : SV_Target
        {
            float far = dot(i.uv, i.uv);                                       // 0 under the lamp, 1 at the patch's edge
            float end = saturate(1.0 - far * far);
            float d2 = far * _Pool.z * _Pool.z, r2 = d2 + _Lamp.y * _Lamp.y;
            // the real light as URP draws it: inverse square, the ground's tilt to it, and its soft end at the range
            float cut = r2 / (_Lamp.z * _Lamp.z);
            cut = saturate(1.0 - cut * cut);
            float point_ = _Lamp.x * _Lamp.y / (r2 * sqrt(r2)) * cut * cut;
            // a street lamp's lens throws light to the sides too
            float s = 1.0 + d2 / (_Pool.y * _Pool.y);
            float whole = max(_Pool.x / (s * sqrt(s)), point_) * end;
            float drawn = point_ * _Lamp.w;
            float3 more = _Color.rgb * (max(0.0, whole - drawn) * _Pool.w) / (_Under.rgb + _Color.rgb * drawn);
            more = min(more, 24.0);
            // An 8-bit picture (3 GB devices) can at most double what is there in one pass, so there it is drawn twice.
            if (_Passes > 1.5) more = min(sqrt(1.0 + more), 2.0) - 1.0;
            more = MixFogColor(more, half3(0, 0, 0), i.fog);
            return half4(more, 1.0);
        }
        ENDHLSL

        Blend DstColor One
        ZWrite Off
        ZTest LEqual
        Cull Off

        Pass
        {
            Name "Light"
            Tags { "LightMode" = "UniversalForward" }
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            ENDHLSL
        }
        Pass
        {
            Name "Again"
            Tags { "LightMode" = "SRPDefaultUnlit" }
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            ENDHLSL
        }
    }
}
