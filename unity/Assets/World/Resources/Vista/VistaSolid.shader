// Far streets, fences and buildings seen from the Observation Tower (B1520, in their real shapes since B1731). Vertex color
// is the paint; its alpha says what it is: 0 a plain part, 1/255 a wall whose texture has rows of windows, 2/255 a window.
// uv.x, in the meshes that have it (streets, fences), is how far the whole thing stands from the tower: nearer than
// _Near the real one is drawn, so this one folds away. Buildings are switched off one by one (World.WorldLookout).
Shader "World/Vista Solid"
{
    Properties
    {
        _Near ("Real ones are drawn out to (m)", Float) = 0
        _Cull ("Cull", Float) = 0
    }
    SubShader
    {
        Tags { "RenderType" = "Opaque" "Queue" = "Geometry" "RenderPipeline" = "UniversalPipeline" }
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull [_Cull]

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            CBUFFER_START(UnityPerMaterial)
                float _Near;
                float _Cull;
            CBUFFER_END
            float _VistaNight;           // 0 day to 1 night: windows light up

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float4 color : COLOR; float2 uv : TEXCOORD0; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                half3 color : TEXCOORD0;
                half3 normalWS : TEXCOORD1;
                float4 positionWS : TEXCOORD2;       // w: 1 on a wall with windows, 2 on a window
                half fogFactor : TEXCOORD3;
            };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionWS.xyz = TransformObjectToWorld(v.positionOS.xyz);
                o.positionCS = TransformWorldToHClip(o.positionWS.xyz);
                float kind = floor(v.color.a * 255.0 + 0.5);
                o.color = pow(abs(v.color.rgb), 2.2) * 1.4;        // as bright as the real ones beside them (build 2868)
                o.positionWS.w = kind;
                o.normalWS = TransformObjectToWorldNormal(v.normalOS);
                // no two buildings are the same shade from far off (B1984, build 3711: the city read as one dark color):
                // each copy is a little lighter or darker and a little warmer or cooler, by where it stands
                float3 home = TransformObjectToWorld(float3(0.0, 0.0, 0.0));
                float2 pick = frac(sin(float2(dot(home.xz, float2(12.9898, 78.233)), dot(home.xz, float2(39.346, 11.135)))) * 43758.5453);
                float walls = o.normalWS.y < 0.7 ? 1.0 : 0.45;
                o.color *= lerp(1.0, lerp(0.86, 1.18, pick.x), walls);
                o.color *= lerp(half3(1.0, 1.0, 1.0), lerp(half3(1.05, 1.0, 0.93), half3(0.95, 1.0, 1.06), pick.y), walls);
                o.fogFactor = ComputeFogFactor(o.positionCS.z);
                if (v.uv.x < _Near) o.positionCS = float4(2.0, 2.0, 2.0, 1.0);        // all its corners in one point: nothing drawn
                return o;
            }

            // The sky's fill light as RenderSettings has it, never less than its light probe says: walls away from the sun
            // came out black in build 2830.
            half3 SkyLight(half3 n)
            {
                half3 side = unity_AmbientEquator.rgb;
                half3 sky = n.y > 0 ? lerp(side, unity_AmbientSky.rgb, n.y) : lerp(side, unity_AmbientGround.rgb, -n.y);
                return max(SampleSH(n), sky);
            }

            float Bump(float2 p)                                        // smooth noise, 0 to 1
            {
                float2 c = floor(p), f = p - c;
                f = f * f * (3.0 - 2.0 * f);
                float4 h = frac(sin(float4(dot(c, float2(12.99, 78.23)), dot(c + float2(1, 0), float2(12.99, 78.23)),
                    dot(c + float2(0, 1), float2(12.99, 78.23)), dot(c + float2(1, 1), float2(12.99, 78.23)))) * 4375.85);
                return lerp(lerp(h.x, h.y, f.x), lerp(h.z, h.w, f.x), f.y);
            }

            half4 frag(Varyings i) : SV_Target
            {
                half3 n = normalize(i.normalWS);
                half3 c = i.color;
                // a lawn or a park seen from far off is a dull olive too, never lime (B1984)
                half lawn = saturate((c.g - max(c.r, c.b)) * 6.0h);
                c = lerp(c, dot(c, half3(0.3h, 0.59h, 0.11h)) * half3(1.04h, 1.0h, 0.84h), 0.4h * lawn);
                if (n.y > 0.7h)
                {
                    // roofs, streets and paved blocks are never one flat color (B1984): weather in patches, large and small
                    float2 p = i.positionWS.xz;
                    half wear = half(Bump(p / 130.0) * 0.4 + Bump(p / 41.0) * 0.35 + Bump(p / 9.0) * 0.25);
                    c *= 0.78h + 0.44h * wear;
                }
                half3 lit = 0.0h;
                if (i.positionWS.w > 1.5) lit = half3(0.9h, 0.62h, 0.3h) * (_VistaNight * 0.8h);
                else if (i.positionWS.w > 0.5)
                {
                    // rows of windows, fading to the wall's own color where they get smaller than a pixel
                    float along = abs(n.x) > abs(n.z) ? i.positionWS.z : i.positionWS.x;
                    float2 g = float2(along / 3.4, i.positionWS.y / 3.6);
                    float2 w = fwidth(g);
                    half2 f = abs(frac(g) - 0.5);
                    half pane = step(f.x, 0.28h) * step(f.y, 0.3h);
                    half fade = saturate(1.6 - 2.2 * max(w.x, w.y));
                    half cover = lerp(0.33h, pane, fade);
                    c = lerp(c, c * half3(0.5h, 0.58h, 0.7h), cover);
                    half some = step(0.45, frac(sin(dot(floor(g), float2(12.9898, 78.233))) * 43758.5453));
                    lit = half3(0.9h, 0.62h, 0.3h) * (lerp(0.55h, some, fade) * cover * _VistaNight * 0.8h);
                }
                Light sun = GetMainLight();
                half3 col = c * (sun.color * saturate(dot(n, sun.direction)) + SkyLight(n)) + lit;
                return half4(MixFog(col, i.fogFactor), 1.0h);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
