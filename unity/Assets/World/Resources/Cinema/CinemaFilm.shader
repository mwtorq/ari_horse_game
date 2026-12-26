// The picture on a cinema screen (B1715): the film's cut-out pieces drawn one over the other, each corner carrying its
// piece's tint and see-through, cut off at the screen's edge. It glows by itself like a projected picture, whatever the
// light in the hall. World.CinemaScreen builds the mesh; x and y are the picture's own units, 16 x 9 from the middle.
Shader "World/CinemaFilm"
{
    Properties { _MainTex ("Pieces", 2D) = "white" {} }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-50" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "Film"
            Tags { "LightMode" = "UniversalForward" }
            Blend SrcAlpha OneMinusSrcAlpha, Zero One
            ZWrite Off
            ZTest LEqual
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            TEXTURE2D(_MainTex);
            SAMPLER(sampler_MainTex);

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; half4 color : COLOR; };
            struct Varyings { float4 positionCS : SV_POSITION; float4 at : TEXCOORD0; half4 color : COLOR; };

            // A color picked on screen as a linear number (the usual close curve; Core.hlsl has no SRGBToLinear of its own).
            half3 Linear(half3 c) { return c * (c * (c * 0.305306011 + 0.682171111) + 0.012522878); }

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.at = float4(v.uv, v.positionOS.xy);
                // tints are picked by eye on a screen, like the pictures; the game mixes light in linear numbers
                o.color = half4(Linear(v.color.rgb), v.color.a);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                clip(min(8.0 - abs(i.at.z), 4.5 - abs(i.at.w)));
                return SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, i.at.xy) * i.color;
            }
            ENDHLSL
        }
    }
}
