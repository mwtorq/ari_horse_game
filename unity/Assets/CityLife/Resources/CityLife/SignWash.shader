// Lamplight on the name boards over the city's shop windows after dark (B2443). Three small lamps on curved arms hang over each
// board and shine down and back on it; the boards were nearly black, so a street of shops had no names at night. One flat
// patch stands 8 cm off the wall before each board and makes what is behind it brighter by as much light as falls there, so the
// board keeps its own paint and lettering and the stone beside the window its own grain. Worked out from the lamps' places
// (uv: meters along the wall from the window's middle, and meters over the building's foot), so it needs no picture.
// CityLife.nightGlows switches it on from dusk to dawn.
Shader "CityLife/SignWash"
{
    Properties
    {
        _Color ("Light", Color) = (1, 0.86, 0.66, 1)
        _Strength ("Times as bright right under a lamp", Float) = 10
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-60" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "Wash"
            Tags { "LightMode" = "UniversalForward" }
            Blend DstColor One
            ZWrite Off
            ZTest LEqual
            Cull Back

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half4 _Color;
                half _Strength;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; float fog : TEXCOORD1; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = v.uv;
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            // Light on the wall from one lamp, 1 at its brightest. The lamp hangs 42 cm out and 3.50 m up (CityLifeBuild.SignLamps).
            float Lamp(float2 at, float along)
            {
                float3 d = float3(at.x - along, at.y - 3.50, -0.42);          // from the lamp to the wall
                float r = length(d);
                float aim = dot(d / r, float3(0, -0.857, -0.515));             // the shade points down and back at the board
                float cone = smoothstep(0.30, 0.86, aim);
                return cone * (0.42 / r) * 0.34 / (r * r);
            }

            half4 frag(Varyings i) : SV_Target
            {
                float light = Lamp(i.uv, -1.65) + Lamp(i.uv, 0.0) + Lamp(i.uv, 1.65);
                // The window itself is set back under the board and has its own light.
                float pane = smoothstep(2.62, 2.50, abs(i.uv.x)) * smoothstep(2.89, 2.83, i.uv.y);
                float ends = smoothstep(3.4, 3.0, abs(i.uv.x)) * smoothstep(1.3, 2.2, i.uv.y);
                half3 c = _Color.rgb * (light * ends * (1.0 - pane) * _Strength);
                c = MixFogColor(c, half3(0, 0, 0), i.fog);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
}
