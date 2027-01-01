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
                float rise : TEXCOORD4;              // height over the building's own foot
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
                o.rise = o.positionWS.y - home.y;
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
                    if (i.positionWS.w > 0.5 && i.rise > 6.0)
                    {
                        // a building's roof (B2041): air conditioners, vents and water tanks here and there, some darker,
                        // some pale, fading out where they get smaller than a pixel
                        float2 q = p / 6.5;
                        float2 cell = floor(q), at = frac(q) - 0.5;
                        float2 r2 = frac(sin(float2(dot(cell, float2(27.1, 61.7)), dot(cell, float2(57.3, 13.9)))) * 43758.5453);
                        half fadeR = saturate(1.6 - 2.2 * max(fwidth(q).x, fwidth(q).y));
                        half unit = step(r2.x, 0.4) * step(abs(at.x), 0.12 + 0.1 * r2.y) * step(abs(at.y), 0.1 + 0.08 * r2.x);
                        c = lerp(c, c * lerp(0.55h, 1.35h, half(r2.y)), unit * fadeR);
                    }
                }
                half3 lit = 0.0h, refl = 0.0h;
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
                    // Build 3743: from the tower the panes were under a pixel across but the floors still a few pixels
                    // tall, so the walls read flat. Each way fades on its own: where only the floors still show, the
                    // wall keeps dark bands of glass, one to each floor.
                    half fadeX = saturate(1.6 - 2.2 * w.x), fadeY = saturate(1.6 - 2.2 * w.y);
                    half band = step(f.y, 0.3h);
                    half cover = lerp(0.33h, lerp(band * 0.56h, pane, fadeX), fadeY);
                    // Glass, not paint (B2040, tower view 84%: far blocks read as flat color): dark panes that catch the
                    // sky more at a slant, each window a little different (blinds, lights, reflections), and a pale band
                    // at each floor line, so the stories still read where the panes get small.
                    half pick = half(frac(sin(dot(floor(g), float2(12.9898, 78.233))) * 43758.5453));
                    half even = lerp(0.5h, pick, fade);                 // no sparkle where the panes get smaller than a pixel
                    half3 toEye = normalize(GetWorldSpaceViewDir(i.positionWS.xyz));
                    half slant = pow(1.0h - saturate(dot(n, toEye)), 3.0h);
                    half3 glass = c * half3(0.32h, 0.38h, 0.48h) * (0.75h + 0.5h * even);
                    refl = SkyLight(half3(0, 1, 0)) * ((0.04h + 0.25h * slant) * (0.7h + 0.6h * even) * cover);
                    half3 wall = c * (1.0h + 0.1h * step(f.y, 0.5h) * step(0.42h, f.y));
                    c = lerp(wall, glass, cover);
                    half some = step(0.45, pick);
                    lit = half3(0.9h, 0.62h, 0.3h) * (lerp(0.55h, some, fade) * cover * _VistaNight * 0.8h);
                }
                // walls darker toward the street, where the buildings shade each other and the grime collects
                if (n.y < 0.7h) c *= 0.72h + 0.28h * saturate(i.rise / 14.0);
                Light sun = GetMainLight();
                half3 col = c * (sun.color * saturate(dot(n, sun.direction)) + SkyLight(n)) + lit + refl * (1.0h - _VistaNight * 0.8h);
                return half4(MixFog(col, i.fogFactor), 1.0h);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
