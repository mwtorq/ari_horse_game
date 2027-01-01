// Sea surface for the bright style prototype (B444). A copy of World/Water with the same property names, so
// Style.StyleLook can put it on the sea material while the style is on and take it off again. Added: lines of
// surf that roll in over the shallows, a lace of foam at the waterline and a paler, clearer shallow band.
Shader "Style/Water"
{
    Properties
    {
        _RippleTex ("Ripple normals (raw)", 2D) = "bump" {}
        _DepthTex ("Sea depth (R, 0..40 m)", 2D) = "white" {}
        _Shallow ("Shallow color", Color) = (0.22, 0.62, 0.62, 1)
        _Deep ("Deep color", Color) = (0.02, 0.16, 0.30, 1)
        _WorldRect ("World rect x0, z0, size", Vector) = (-3900, -3900, 7800, 0)
        _Tiling ("Ripple tiling (1/m)", Float) = 0.03
        _Speed ("Ripple speed", Float) = 0.015
        _Glint ("Sun glint", Float) = 2.5
        _Fresh ("Fresh water: depth from the mesh (uv0.x, m)", Float) = 0
        _Foam ("Foam color", Color) = (0.97, 0.99, 1.0, 1)
        _Surf ("Surf strength", Range(0, 1)) = 0.8
    }
    SubShader
    {
        Tags { "RenderType" = "Transparent" "Queue" = "Transparent-10" "RenderPipeline" = "UniversalPipeline" }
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
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            TEXTURE2D(_RippleTex); SAMPLER(sampler_RippleTex);
            TEXTURE2D(_DepthTex); SAMPLER(sampler_DepthTex);

            CBUFFER_START(UnityPerMaterial)
                float4 _RippleTex_ST;
                float4 _DepthTex_ST;
                half4 _Shallow;
                half4 _Deep;
                float4 _WorldRect;
                float _Tiling;
                float _Speed;
                float _Glint;
                float _Fresh;
                half4 _Foam;
                half _Surf;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; float2 uv2 : TEXCOORD1; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 positionWS : TEXCOORD0;
                half fogFactor : TEXCOORD1;
                float freshDepth : TEXCOORD2;
                float2 flow : TEXCOORD3;             // meters down a brook (0 on still water) and across it (B1686)
            };

            Varyings vert(Attributes input)
            {
                Varyings o;
                VertexPositionInputs p = GetVertexPositionInputs(input.positionOS.xyz);
                o.positionCS = p.positionCS;
                o.positionWS = p.positionWS;
                o.fogFactor = ComputeFogFactor(p.positionCS.z);
                o.freshDepth = input.uv.x;
                o.flow = float2(input.uv.y, input.uv2.x);
                return o;
            }

            half3 Ripple(float2 uv)
            {
                half3 c = SAMPLE_TEXTURE2D(_RippleTex, sampler_RippleTex, uv).xyz;
                return c * 2.0h - 1.0h;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float2 uvw = (i.positionWS.xz - _WorldRect.xy) / _WorldRect.z;
                float inside = step(0.0, uvw.x) * step(uvw.x, 1.0) * step(0.0, uvw.y) * step(uvw.y, 1.0);
                float depth = lerp(40.0, SAMPLE_TEXTURE2D(_DepthTex, sampler_DepthTex, saturate(uvw)).r * 40.0, inside);
                // Ponds, lakes and rivers (B1202) carry their own depth on the mesh, smooth from bank to middle; the
                // world's sea-depth map is 9 m a texel, too coarse for them, and left them blotchy.
                depth = lerp(depth, i.freshDepth, step(0.5, _Fresh));

                float t = _Time.y * _Speed;
                float2 xz = i.positionWS.xz * _Tiling;
                half3 n1 = Ripple(xz + float2(t, t * 0.6));
                half3 n2 = Ripple(xz * 2.3 + float2(-t * 0.8, t * 1.1));
                // gentler ripples than World/Water: a calm, clear sea rather than a choppy dark one
                half3 nt = normalize(half3((n1.xy + n2.xy) * 0.4h, n1.z * n2.z));

                float3 toCam = _WorldSpaceCameraPos - i.positionWS;
                float dist = length(toCam);
                float3 V = toCam / max(dist, 1e-3);
                // Far ripples average out; flatten them so the horizon does not shimmer.
                half flat = saturate(dist / 2500.0);
                float3 N = normalize(lerp(float3(nt.x, nt.z, nt.y), float3(0, 1, 0), flat * 0.8));

                Light sun = GetMainLight();
                half ndv = saturate(dot(N, V));
                half fres = 0.03h + 0.97h * pow(1.0h - ndv, 5.0h);
                float3 R = reflect(-V, N);
                R.y = max(R.y, 0.08);                         // never mirror the dark below the horizon
                half3 refl = GlossyEnvironmentReflection(normalize(R), 0.08h, 1.0h);
                half3 ambient = SampleSH(float3(0, 1, 0));
                half3 lightIn = ambient + sun.color * saturate(sun.direction.y) * 0.6h;
                // Painted water (B449): the color steps from shallow to deep in three soft-edged bands, as in the
                // reference games, instead of fading evenly. Only a hint of them: from the air three plain bands read as a drawing.
                half d01 = saturate(depth / lerp(16.0, 2.5, step(0.5, _Fresh)));      // a brook is deep at 2.5 m
                half stepped = (smoothstep(0.10h, 0.16h, d01) + smoothstep(0.40h, 0.48h, d01) + smoothstep(0.78h, 0.86h, d01)) / 3.0h;
                half3 body = lerp(_Shallow.rgb, _Deep.rgb, lerp(d01, stepped, 0.3h)) * lightIn;
                half3 H = normalize(sun.direction + V);
                half3 glint = sun.color * pow(saturate(dot(N, H)), 350.0h) * _Glint;

                half3 col = lerp(body, refl, fres * 0.4h) + glint;     // mostly its own flat color, only a little mirror
                // clear shallows: the sand shows through as a pale aqua band
                half shore = 1.0h - saturate(depth / 1.2);
                col = lerp(col, lerp(half3(0.72h, 0.90h, 0.82h), half3(0.40h, 0.42h, 0.30h), step(0.5h, _Fresh)) * lightIn, shore * 0.45h);
                // surf: crests that roll in toward the shore, broken up by the ripples, and a lace at the waterline
                half noise = saturate(0.5h + (n1.x + n2.y) * 0.9h);
                // (n1 and n2 are the raw ripple samples, so the foam keeps its broken edge)
                half crest = sin(depth * 3.6 + _Time.y * 0.9 + noise * 1.6);
                half surf = smoothstep(0.3h, 0.85h, crest) * saturate(1.0h - depth / 4.5) * saturate(depth * 4.0);
                half lace = (1.0h - saturate(depth / 1.0)) * (0.85h + noise * 0.5h);
                half foam = saturate(surf * (0.8h + noise * 0.6h) * (1.0h - step(0.5h, _Fresh)) + lace * (1.0h - 0.7h * step(0.5h, _Fresh))) * _Surf * (1.0h - flat);   // no surf on a pond
                col = lerp(col, _Foam.rgb * (ambient + sun.color * saturate(sun.direction.y) * 0.8h), foam);
                half alpha = saturate(0.45h + depth / 3.0h);
                alpha = max(alpha, max(fres, foam));
                alpha *= saturate(depth * 9.0);
                // From below (swimming, diving, the sea city): the surface overhead glows bright with a moving net of
                // light and a soft sun spot, instead of a dark lid (B449).
                if (toCam.y < 0.0)
                {
                    half3 murk = unity_FogColor.rgb;
                    half net = pow(saturate(1.0h - abs(n1.x + n2.y) * 1.2h), 3.0h);
                    net *= saturate(1.0h - dist / 140.0h);              // far ripples would only flicker
                    half spot = pow(saturate(dot(-V, sun.direction)), 40.0h);
                    col = murk * 1.9h + half3(0.10h, 0.22h, 0.22h) * net + sun.color * spot * 0.6h;
                    alpha = 1.0h;
                }
                // Running water (B1686): pale streaks drawn out along a brook, carried down it at walking pace, in two
                // layers of different speeds so they never repeat in step.
                half runs = step(0.5, i.flow.x) * step(0.5, _Fresh) * saturate(1.0h - dist / 90.0h);
                float2 fl = float2(i.flow.y * 0.55, i.flow.x * 0.11);
                half s1 = Ripple(fl - float2(0.0, _Time.y * 0.12)).x, s2 = Ripple(fl * float2(1.7, 1.9) + float2(0.37, -_Time.y * 0.29)).y;
                half streak = smoothstep(0.35h, 0.80h, s1 + s2) * runs * saturate(depth * 5.0);
                col = lerp(col, half3(0.86h, 0.94h, 0.95h) * lightIn, streak * 0.5h);
                alpha = max(alpha, streak * 0.55h);
                col = MixFog(col, i.fogFactor);
                return half4(col, alpha);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
