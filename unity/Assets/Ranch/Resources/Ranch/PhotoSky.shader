// The everyday sky: Unity's own Skybox/Cubemap (same settings, same look), with the sky picture fading into the haze at
// the horizon. The view ends 1,500 m out, so from a hill or over the sea the lower half of the picture showed as a
// gray-brown band between the water and the clouds (B1984, build 3748). Below the horizon it is now the haze itself, the
// same color the far land and sea fade into, by day and night. Plain CG like Unity's own: as a URP shader the drawn sky
// (Style/Sky.shader) came out blank.
Shader "Ranch/Skybox/Cubemap"
{
    Properties
    {
        _Tint ("Tint Color", Color) = (0.5, 0.5, 0.5, 0.5)
        [Gamma] _Exposure ("Exposure", Range(0, 8)) = 1.0
        _Rotation ("Rotation", Range(0, 360)) = 0
        [NoScaleOffset] _Tex ("Cubemap   (HDR)", Cube) = "grey" {}
    }
    SubShader
    {
        Tags { "Queue" = "Background" "RenderType" = "Background" "PreviewType" = "Skybox" }
        Cull Off
        ZWrite Off

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0
            #include "UnityCG.cginc"

            samplerCUBE _Tex;
            half4 _Tex_HDR;
            half4 _Tint;
            half _Exposure;
            float _Rotation;
            half _SkyNoHDR;     // 1 on devices that draw without HDR (3 GB phones and tablets): set by World.WorldFarGround

            struct appdata_t
            {
                float4 vertex : POSITION;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            struct v2f
            {
                float4 vertex : SV_POSITION;
                float3 texcoord : TEXCOORD0;
                UNITY_VERTEX_OUTPUT_STEREO
            };

            float3 RotateAroundYInDegrees(float3 v, float degrees)
            {
                float alpha = degrees * UNITY_PI / 180.0;
                float sina, cosa;
                sincos(alpha, sina, cosa);
                float2x2 m = float2x2(cosa, -sina, sina, cosa);
                return float3(mul(m, v.xz), v.y).xzy;
            }

            v2f vert(appdata_t v)
            {
                v2f o;
                UNITY_SETUP_INSTANCE_ID(v);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);
                o.vertex = UnityObjectToClipPos(RotateAroundYInDegrees(v.vertex.xyz, _Rotation));
                o.texcoord = v.vertex.xyz;
                return o;
            }

            fixed4 frag(v2f i) : SV_Target
            {
                // Always the full picture: where two faces of the cube meet, the step between pixels jumps and a small mip was
                // read, a thin upright line in the clouds (build 3765, world-ridge-vineyard-over).
                half4 tex = texCUBElod(_Tex, float4(i.texcoord, 0));
                half3 c = DecodeHDR(tex, _Tex_HDR);
                c = c * _Tint.rgb * unity_ColorSpaceDouble.rgb;
                c *= _Exposure;
                // Without HDR all over 1 is cut off, so the clouds on the sun's side (1.5 to 4) came out as one flat gray
                // sheet (B1984, build 3756). There the top of the range is rolled off instead, each color keeping its hue.
                half m = max(max(c.r, c.g), max(c.b, 0.0001));
                half k = m < 0.55 ? m : 0.55 + 0.42 * (1.0 - exp(-(m - 0.55) / 0.9));
                c *= lerp(1.0, k / m, _SkyNoHDR);
                float up = normalize(i.texcoord).y;
                half haze = 1.0 - smoothstep(-0.006, 0.075, up);
                c = lerp(c, unity_FogColor.rgb, haze);
                return half4(c, 1);
            }
            ENDCG
        }
    }
    Fallback "Skybox/Cubemap"
}
