// The traffic far down the city's streets, past where the real cars are (B2514, CityLifeBuild.FarTraffic). The pool of real
// cars reaches about 200 m; from there on every avenue was empty, by day and at night. Here each car is a card with its
// picture from the sheet of the parked cars (Far_Cars.png, see CityLife/FarCars) and, after dark, one more card with the
// glare of its two headlights or tail lights. No script moves them: the place of each car comes from the time alone, in step
// with the signals. A group of cars starts at each green, drives one block, and waits for the next crossing's green.
// The mesh: position = the street's first crossing; uv = the corner, which way the street runs (0 north, 1 east, 2 south,
// 3 west as quarter turns from +z), and how busy it must be for this car to be out (0 to 1); uv1 = blocks in the street,
// seconds from one crossing's green to the next one's, when the car passes the first crossing, and how long until it does so
// again; uv2 = how far back in its group it stands (m), its row on the sheet, 1 for a car that only strong devices draw,
// and 1 for the glare's card; uv3 = its paint. One material draws the cards (_Part 0), one the glare (_Part 1).
Shader "CityLife/FarTraffic"
{
    Properties
    {
        _BaseMap ("Sheet", 2D) = "black" {}
        _Part ("Cars 0, lamps 1", Float) = 0
        _From ("From here on (m)", Float) = 200
        [Enum(UnityEngine.Rendering.BlendMode)] _Dst ("Behind it", Float) = 0
        _Deep ("Writes depth", Float) = 1
    }
    SubShader
    {
        Tags { "RenderType" = "TransparentCutout" "Queue" = "AlphaTest" "RenderPipeline" = "UniversalPipeline" "IgnoreProjector" = "True" "DisableBatching" = "True" }
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull Off
            Blend One [_Dst]
            ZWrite [_Deep]

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.5
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
            float4 _BaseMap_TexelSize;
            float _CityEveryOther;           // set by CityLife.CityParking
            float _CitySignalTime;           // set by CityLife: the signals' clock
            float _CityTraffic;              // set by CityLife: 1 = no cars, 2 = all; 0 (the stills) = all
            float _CityNight;                // set by World.WorldLamps

            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
                float _Part;
                float _From;
                float _Dst;
                float _Deep;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float4 uv : TEXCOORD0; float4 way : TEXCOORD1; float4 car : TEXCOORD2; float4 paint : TEXCOORD3; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float4 uv : TEXCOORD0;           // cars: the place on the sheet; lamps: meters across and up, half their distance apart, the halo's width
                half4 paint : TEXCOORD1;         // its color, or the lamps' light; and fog
                half3 light : TEXCOORD2;
            };

            static const float Turns[11] = { 0.0, 8.0, 20.0, 40.0, 65.0, 90.0, 115.0, 140.0, 160.0, 172.0, 180.0 };
            static const float2 Cell = float2(170.0, 93.0), Sheet = float2(2048.0, 1024.0);      // pixels (bake_far_cars.py)
            static const float Wide = 6.0;                                                       // meters across a picture
            static const float Block = 74.0, StopBack = 11.0, LaneOff = 2.4;                     // as CityLifeBuild.Cell and CityLife have them

            half3 SkyLight(half3 n)
            {
                half3 side = unity_AmbientEquator.rgb;
                half3 sky = n.y > 0 ? lerp(side, unity_AmbientSky.rgb, n.y) : lerp(side, unity_AmbientGround.rgb, -n.y);
                return max(SampleSH(n), sky);
            }

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = float4(2.0, 2.0, 2.0, 1.0);                       // nothing drawn
                o.uv = 0.0; o.paint = 0.0; o.light = 0.0;
                float busy = _CityTraffic < 0.5 ? 1.0 : _CityTraffic - 1.0;
                if (v.car.w != _Part || v.uv.w > busy || (v.car.z > 0.5 && _CityEveryOther > 0.5) || (_Part > 0.5 && _CityNight < 0.02)) return o;

                // Where it is now: so many blocks on, and how far into the block.
                float since = max(_CitySignalTime, 0.0) - v.way.z;
                since -= floor(since / v.way.w) * v.way.w;
                float block = floor(since / v.way.y), into = since - block * v.way.y;
                float drive = min(v.way.y, 11.5), part = saturate(into / drive);
                // Pulls away, drives and brakes; where the next light turns green just in time it drives straight on.
                float moved = drive < 9.0 ? part : part * part * (3.0 - 2.0 * part);
                float along = (block + moved) * Block - StopBack - v.car.x;
                float2 nose = v.uv.z < 0.5 ? float2(0.0, 1.0) : v.uv.z < 1.5 ? float2(1.0, 0.0) : v.uv.z < 2.5 ? float2(0.0, -1.0) : float2(-1.0, 0.0);
                float3 mid = TransformObjectToWorld(v.positionOS.xyz);
                mid.xz += nose * along + float2(nose.y, -nose.x) * LaneOff;
                mid.y += 0.75;
                float3 to = _WorldSpaceCameraPos - mid;
                float away = max(length(to), 0.5), flat1 = max(length(to.xz), 0.01);
                if (along < 4.0 || along > v.way.x * Block - 4.0 || away < _From || away > 2400.0) return o;
                float3 eye = to / away;
                float2 d = to.xz / flat1;
                float ahead = dot(nose, d), right = dot(float2(nose.y, -nose.x), d);

                if (_Part > 0.5)
                {
                    // the same light as the near cars' (CityLife/LampGlare): a narrow white beam, a red glow seen from farther to the side
                    float red = ahead < 0.0 ? 1.0 : 0.0, facing = abs(ahead);
                    float much = red > 0.5 ? 0.55 * smoothstep(0.05, 0.9, facing) : 0.10 * smoothstep(0.05, 0.6, facing) + 0.90 * pow(facing, 10.0);
                    // smaller and fainter with the distance, and coming up over the first 30 m, so no lamp pops on
                    float halo = sqrt(away * 200.0) * (red > 0.5 ? 0.006 : 0.011) * lerp(0.6, 1.0, much);
                    much *= pow(_From / away, 0.6) * smoothstep(_From, _From + 30.0, away);
                    float apart = 0.62 * facing;
                    float3 lamp = mid + float3(nose.x, 0.0, nose.y) * (red > 0.5 ? -2.25 : 2.15) + float3(0.0, red > 0.5 ? 0.10 : -0.05, 0.0);
                    float3 side = float3(-d.y, 0.0, d.x), up = float3(0.0, 1.0, 0.0);
                    float2 at = (v.uv.xy * 2.0 - 1.0) * float2(halo + apart, halo);
                    o.positionCS = TransformWorldToHClip(lamp + side * at.x + up * at.y + eye * 1.5);
                    o.uv = float4(at, apart, halo);
                    half3 tint = red > 0.5 ? half3(1.0, 0.07, 0.035) : half3(1.0, 0.93, 0.80);
                    o.paint = half4(tint * (much * saturate(_CityNight)), ComputeFogFactor(o.positionCS.z));
                    return o;
                }

                float turn = degrees(acos(clamp(ahead, -1.0, 1.0)));
                int side1 = 0;
                float least = 999.0;
                for (int k = 0; k < 11; k++) { float off = abs(turn - Turns[k]); if (off < least) { least = off; side1 = k; } }
                float n = v.car.y * 22.0 + (eye.y > 0.19 ? 11.0 : 0.0) + side1;
                float2 cell = float2(fmod(n, 12.0), floor(n / 12.0));
                float2 corner = float2(right < 0.0 ? 1.0 - v.uv.x : v.uv.x, v.uv.y);
                corner = lerp(1.0 / Cell, 1.0 - 1.0 / Cell, corner);
                o.uv.xy = float2((cell.x + corner.x) * Cell.x, Sheet.y - (cell.y + 1.0 - corner.y) * Cell.y) / Sheet;
                float3 across = float3(-d.y, 0.0, d.x), up1 = cross(eye, across);
                up1 *= up1.y < 0.0 ? -1.0 : 1.0;
                float2 span = float2(Wide, Wide * Cell.y / Cell.x) * (0.5 * (1.0 - 2.0 / Cell));
                float3 p = mid + across * ((v.uv.x * 2.0 - 1.0) * span.x) + up1 * ((v.uv.y * 2.0 - 1.0) * span.y);
                p = lerp(p, _WorldSpaceCameraPos, 2.6 / away);                   // a little nearer, at the same size, so the road does not cut its foot off
                o.positionCS = TransformWorldToHClip(p);
                o.paint = half4(v.paint.rgb, ComputeFogFactor(o.positionCS.z));
                Light sun = GetMainLight();
                half3 toward = normalize(half3(eye.x, 1.1, eye.z));
                o.light = sun.color * (saturate(dot(toward, sun.direction)) * 0.85) + SkyLight(half3(0.0, 1.0, 0.0));
                return o;
            }

            half Glow(float2 at, float halo)
            {
                float r2 = dot(at, at) / max(halo * halo, 1e-4), edge = saturate(1.0 - r2);
                return (half)(0.95 * exp(-r2 * 42.0) + 0.20 * exp(-r2 * 9.0) * edge + 0.050 * edge * edge * edge);
            }

            half4 frag(Varyings i) : SV_Target
            {
                float2 px = i.uv.xy * _BaseMap_TexelSize.zw, sx = ddx(px), sy = ddy(px);
                if (_Part > 0.5)
                {
                    half3 c1 = i.paint.rgb * (Glow(i.uv.xy - float2(i.uv.z, 0.0), i.uv.w) + Glow(i.uv.xy + float2(i.uv.z, 0.0), i.uv.w));
                    return half4(lerp(c1, MixFogColor(c1, half3(0.0, 0.0, 0.0), i.paint.w), 0.5), 0.0);      // lamps come through the haze
                }
                float level = clamp(0.5 * log2(max(max(dot(sx, sx), dot(sy, sy)), 1.0)) - 0.5, 0.0, 4.0);
                half4 c = SAMPLE_TEXTURE2D_LOD(_BaseMap, sampler_BaseMap, i.uv.xy, level);
                clip(c.a - 0.45);
                half3 col = c.r * half3(0.96, 1.0, 1.04) + c.g * i.paint.rgb + c.b * half3(1.5, 0.1, 0.08);
                return half4(MixFog(col * i.light, i.paint.w), 1.0h);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
