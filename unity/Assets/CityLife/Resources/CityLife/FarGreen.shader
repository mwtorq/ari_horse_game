// The city's lot gardens and street trees from where the real ones stop being drawn (B2194, CityLifeBuild.FarGreen): one
// picture for the whole city, which Rider.Seasons changes with the season. uv1 = the point its distance is measured from, and the
// sort (0 garden, 1 garden that only strong devices get, 2 street tree, 3 a landmark's planted bed, 4 one that only strong devices get); uv2 = a tree card's corner across and up from its foot (m),
// its tone, and 1 for a card, which turns to face the camera here. Light as on the far trees of World/Vista Tree.
Shader "CityLife/FarGreen"
{
    Properties
    {
        _BaseMap ("Picture", 2D) = "black" {}
        _RealTo ("Real gardens, real street trees, real planted beds are drawn to (m)", Vector) = (90, 120, 60, 0)
    }
    SubShader
    {
        Tags { "RenderType" = "TransparentCutout" "Queue" = "AlphaTest" "RenderPipeline" = "UniversalPipeline" }
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull Off
            Offset -1, -1

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.5
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
            float4 _BaseMap_TexelSize;
            float _CityLodBias, _CityEveryOther;           // set by CityLife.CityParking

            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
                float4 _RealTo;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; float4 pivot : TEXCOORD1; float4 card : TEXCOORD2; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                half3 normalWS : TEXCOORD1;
                half4 look : TEXCOORD2;          // tone, height up the card, a tree or not, fog
                float3 viewWS : TEXCOORD3;
            };

            Varyings vert(Attributes v)
            {
                Varyings o;
                float3 at = TransformObjectToWorld(v.positionOS.xyz), from = TransformObjectToWorld(v.pivot.xyz);
                float3 to = _WorldSpaceCameraPos - at;
                half3 n = TransformObjectToWorldNormal(v.normalOS);
                float up = 0.0;
                if (v.card.w > 0.5)
                {
                    float away = max(length(to.xz), 1.0);
                    float3 flat3 = float3(to.x / away, 0.0, to.z / away);
                    float3 right = float3(flat3.z, 0.0, -flat3.x);
                    // seen from above, a crown still looks round: lean the card back toward the eye
                    float3 stem = normalize(float3(0.0, 1.0, 0.0) - flat3 * (clamp(to.y / away, 0.0, 1.0) * 0.7));
                    at += right * v.card.x + stem * v.card.y;
                    up = v.card.y / 7.3;
                    n = normalize(right * (v.card.x * 0.2) + float3(0.0, lerp(-0.1, 1.15, up), 0.0) + flat3 * 0.55);
                }
                o.positionCS = TransformWorldToHClip(at);
                o.uv = v.uv;
                o.normalWS = n;
                o.look = half4(v.card.z, up, v.card.w, ComputeFogFactor(o.positionCS.z));
                o.viewWS = to;
                // The same distance at which the real one's LOD group stops: farther with a narrow view and a high LOD bias.
                // A garden's stops at 95 m whatever they are, as CityParking brings none farther out.
                float stretch = abs(UNITY_MATRIX_P._m11) / 1.7320508 * (_CityLodBias > 0.0 ? _CityLodBias : 1.0);
                float shown = (v.pivot.w > 1.5 && v.pivot.w < 2.5 ? _RealTo.y * stretch : min((v.pivot.w > 2.5 ? _RealTo.z : _RealTo.x) * stretch, 95.0)) - 1.0;
                float3 d = _WorldSpaceCameraPos - from;
                bool none = ((v.pivot.w > 0.5 && v.pivot.w < 1.5) || v.pivot.w > 3.5) && _CityEveryOther > 0.5;
                if (none || dot(d, d) < shown * shown) o.positionCS = float4(2.0, 2.0, 2.0, 1.0);        // all its corners in one point: nothing drawn
                return o;
            }

            // The sky's fill light as RenderSettings has it, never less than its light probe says: see World/Vista Solid.
            half3 SkyLight(half3 n)
            {
                half3 side = unity_AmbientEquator.rgb;
                half3 sky = n.y > 0 ? lerp(side, unity_AmbientSky.rgb, n.y) : lerp(side, unity_AmbientGround.rgb, -n.y);
                return max(SampleSH(n), sky);
            }

            half4 frag(Varyings i) : SV_Target
            {
                // not so small that the pictures on the sheet run into one another
                float2 px = i.uv * _BaseMap_TexelSize.zw, sx = ddx(px), sy = ddy(px);
                float level = clamp(0.5 * log2(max(min(max(dot(sx, sx), dot(sy, sy)), 16.0 * min(dot(sx, sx), dot(sy, sy)) + 1.0), 1.0)) - 0.5, 0.0, 5.0);
                half4 c = SAMPLE_TEXTURE2D_LOD(_BaseMap, sampler_BaseMap, i.uv, level);
                clip(c.a - lerp(0.42, 0.28, saturate(level / 5.0)));
                half3 n = normalize(i.normalWS);
                Light sun = GetMainLight();
                half leafy = i.look.z;
                half3 albedo = c.rgb * (i.look.x * lerp(1.0h, 1.2h, leafy));
                half wrap = lerp(saturate(dot(n, sun.direction)), saturate((dot(n, sun.direction) + 0.45h) / 1.45h), leafy);
                half deep = lerp(1.0h, lerp(0.62h, 1.0h, smoothstep(0.25h, 0.8h, i.look.y)), leafy);      // the lower crown stands in its own shade
                half through = pow(saturate(dot(normalize(i.viewWS), -sun.direction)), 3.0) * 0.4h * leafy;
                half3 col = albedo * (sun.color * ((wrap + through) * deep) + SkyLight(n) * deep);
                return half4(MixFog(col, i.look.w), 1.0h);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
