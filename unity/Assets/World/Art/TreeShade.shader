// The shade of a far tree (B1984: in the air view of Ridge Vineyard the trees hung over a lawn with no shadow under
// them). Real tree shadows stop at the shadow distance (90 m, 45 m on phones); past it each tree lays this one flat
// patch on the ground: the shape its crown and trunk would throw, pointing away from the sun, as dark as real shade is
// beside the sky's light, gone at night, in fog and far away. Two triangles a tree, one mesh and one material for all
// kinds, no texture and no depth read, so it costs a phone next to nothing.
//
// The mesh is a unit square. The child's scale says what stands above it (WorldBuilder.ShadeOf): x = the crown's
// radius, y = the height of its middle, z = half its height; the tree's own size comes on top through the matrix.
// Patches multiply what is under them. Where two meet, the stencil (bit 64) lets only the first darken a point.
// They are drawn after the ground and before the leaf cards (queue AlphaTest-1), so a crown always covers them.
Shader "World/TreeShade"
{
    Properties
    {
        _Depth ("How dark at most", Range(0, 1)) = 0.85
        _Far ("Gone from, to (m)", Vector) = (1300, 1700, 0, 0)
    }
    SubShader
    {
        Tags { "RenderType" = "Transparent" "Queue" = "AlphaTest-1" "RenderPipeline" = "UniversalPipeline" "IgnoreProjector" = "True" }
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Blend DstColor Zero
            ZWrite Off
            ZTest LEqual
            Cull Off
            Stencil
            {
                Ref 64
                ReadMask 64
                WriteMask 64
                Comp NotEqual
                Pass Replace
            }

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #pragma multi_compile_instancing
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            CBUFFER_START(UnityPerMaterial)
                float4 _Far;
                half _Depth;
            CBUFFER_END

            struct Attributes
            {
                float4 positionOS : POSITION;
                float2 uv : TEXCOORD0;               // x 0 at the trunk to 1 at the far end, y -1 to 1 across
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 at : TEXCOORD0;               // meters along the shadow from its middle, meters across
                nointerpolation float4 shape : TEXCOORD1;   // half length, half width, trunk's foot (along), taper
                nointerpolation half3 look : TEXCOORD2;     // strength, this tree's own number, the light here
                half fogFactor : TEXCOORD3;
            };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                float4x4 m = GetObjectToWorldMatrix();
                float3 foot = float3(m._m03, m._m13, m._m23);
                float wide = length(float3(m._m00, m._m10, m._m20));     // the crown's radius
                float high = length(float3(m._m01, m._m11, m._m21));     // its middle above the ground
                float tall = length(float3(m._m02, m._m12, m._m22));     // half its height

                float3 sun = normalize(_MainLightPosition.xyz);
                float up = max(sun.y, 0.34);                              // a low sun's shade is kept to about three heights
                float cot = sqrt(1.0 - up * up) / up;
                float2 away = -sun.xz / max(length(sun.xz), 1e-3);

                float away2eye = distance(foot, _WorldSpaceCameraPos);
                float there = GetMainLightShadowFade(foot);               // 0 where the real shadow is, 1 past it
                there *= 1.0 - smoothstep(_Far.x, _Far.y, away2eye);

                float mid = high * cot;                                   // where the crown's middle falls
                float half_ = sqrt(wide * wide + tall * tall * cot * cot);
                float from = min(-0.3, mid - half_ * 1.12), to = mid + half_ * 1.12;
                float along = lerp(from, to, input.uv.x), across = input.uv.y * wide * 1.12;
                float3 p = foot + float3(away.x * along - away.y * across, 0.06, away.y * along + away.x * across);

                // How much of the light here is the sun's: that is what shade takes away.
                half sunny = dot(_MainLightColor.rgb, half3(0.30, 0.59, 0.11)) * saturate(sun.y);
                half sky = dot(unity_AmbientSky.rgb, half3(0.30, 0.59, 0.11));
                half dark = _Depth * sunny / max(sunny + sky, 1e-3);

                float4 pos = TransformWorldToHClip(p);
                // Far ground is drawn coarser than it is, and slopes: the patch counts as a few meters nearer, so the
                // ground does not cover it. It stays where it is on screen.
                float3 closer = p + normalize(_WorldSpaceCameraPos - p) * min(2.0 + 0.008 * away2eye, 6.0);
                float4 c2 = TransformWorldToHClip(closer);
                pos.z = c2.z / c2.w * pos.w;
                o.positionCS = there * dark < 0.02 ? float4(0, 0, 0, 1) : pos;      // all four corners in one point: nothing drawn

                o.at = float2(along - mid, across);
                o.shape = float4(half_, wide, -mid, saturate(tall / max(wide, 0.01) - 1.2));
                o.look = half3(dark * there, frac(foot.x * 0.137 + foot.z * 0.071) * 6.28, sunny + sky);
                o.fogFactor = ComputeFogFactor(pos.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float a = i.at.x / i.shape.x, b = i.at.y / i.shape.y;
                float pointed = lerp(1.0, saturate(0.62 - 0.55 * a), i.shape.w);           // a pine's narrows to its tip
                b /= max(pointed, 0.05);
                // a ragged leafy edge, different for every tree
                float rag = 1.0 + 0.09 * sin(a * 6.0 + i.look.y) * sin(b * 5.0 + i.look.y * 2.0) + 0.05 * sin(a * 13.0 - b * 11.0 + i.look.y * 3.0);
                float r = sqrt(a * a + b * b) / rag;
                half shade = saturate((1.0 - r) / 0.2);
                // the trunk's own stripe, from its foot to the crown's shade
                half trunk = (i.at.x > i.shape.z && i.at.x < 0.0) ? saturate((0.055 * i.shape.y - abs(i.at.y)) / (0.03 * i.shape.y)) : 0.0;
                shade = max(shade, trunk);
                clip(shade - 0.3);                                                           // a faint edge must not claim the stencil
                half k = shade * i.look.x;
                #if defined(FOG_LINEAR) || defined(FOG_EXP) || defined(FOG_EXP2)
                    // 0 with fog switched off, so only ask when it is on. The patch darkens the mist as well as the grass behind
                    // it, so it takes only the grass's own share of the light there: under far pines the shade stood out of the
                    // haze as black dashes (B2399, build 3770, world-ridge-air).
                    half clear = ComputeFogIntensity(i.fogFactor);
                    half mist = dot(unity_FogColor.rgb, half3(0.30, 0.59, 0.11)) * (1.0 - clear);
                    half grass = 0.09 * i.look.z * clear;
                    k *= grass / max(grass + mist, 1e-4);
                #endif
                return half4(1.0 - k * half3(1.0, 0.97, 0.90), 1.0);                         // shade is a little bluer than sun
            }
            ENDHLSL
        }
    }
}
