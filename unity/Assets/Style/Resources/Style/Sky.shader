// Drawn sky for the new graphics style (B449 step 4). Put on the scene's sky material by Style.StyleLook while the
// style is on (the photo sky cubemap stays for classic). A clean gradient from a deep blue overhead to a pale
// horizon, with drawn cumulus clouds (rows of round white puffs on flat bases with soft lilac undersides), a warm
// glow round the sun, and a slow drift. _Exposure and _Tint mean what they mean on Skybox/Cubemap, so the game's
// clock keeps dimming and tinting the sky through the day and night.
Shader "Style/Sky"
{
    Properties
    {
        _Tint ("Tint", Color) = (0.5, 0.5, 0.5, 0.5)
        _Exposure ("Exposure", Range(0, 8)) = 1
        _Zenith ("Overhead", Color) = (0.20, 0.55, 0.92, 1)
        _Mid ("Middle", Color) = (0.40, 0.74, 0.96, 1)
        _Horizon ("Horizon", Color) = (0.74, 0.91, 0.98, 1)
        _CloudTop ("Cloud tops", Color) = (1.0, 1.0, 1.0, 1)
        _CloudBase ("Cloud bases", Color) = (0.74, 0.79, 0.87, 1)
        _Cover ("Cloud cover", Range(0, 1)) = 0.38
        _Scale ("Cloud size (unused)", Float) = 3.0
        _Drift ("Drift speed", Float) = 0.004
    }
    SubShader
    {
        // Written the way Unity's own Skybox/Cubemap is (plain CG, no pipeline tag): the first build, written as a
        // URP shader, drew a blank pale sky.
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

                half4 _Tint;
                half _Exposure;
                half4 _Zenith;
                half4 _Mid;
                half4 _Horizon;
                half4 _CloudTop;
                half4 _CloudBase;
                half _Cover;
                half _StyleLDR;                 // 1 where the picture is cut off at 1 (3 GB devices): set by Style.StyleLook
                float _Scale;
                float _Drift;
                half _Overcast;                 // 0 clear to 1 gray, while rain or snow falls (RanchClock.CloudOver)
                half _CityGlow;     // 1 on the city's streets after dark (B2432): set by the day clock
                float _AuroraOut;               // 0 to 1 while the northern lights are out (World.WorldAurora, B1689)
                float4 _MainLightPosition;      // set by the render pipeline: direction to the sun
                half4 _MainLightColor;          // and its color (the game's clock turns it orange at sunset, blue at night)

            struct Attributes { float4 positionOS : POSITION; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 dir : TEXCOORD0;
            };

            Varyings vert(Attributes input)
            {
                Varyings o;
                o.positionCS = UnityObjectToClipPos(input.positionOS);
                o.dir = input.positionOS.xyz;
                return o;
            }

            float Hash(float2 p)
            {
                p = frac(p * float2(0.1031, 0.1030));
                p += dot(p, p.yx + 33.33);
                return frac((p.x + p.y) * p.x);
            }

            float Noise(float2 p)
            {
                float2 i = floor(p), f = frac(p);
                float2 u = f * f * (3.0 - 2.0 * f);
                return lerp(lerp(Hash(i), Hash(i + float2(1, 0)), u.x),
                            lerp(Hash(i + float2(0, 1)), Hash(i + float2(1, 1)), u.x), u.y);
            }

            float Hash2(float a, float b) { return Hash(float2(a * 17.0 + 3.1, b * 29.0 + 7.7)); }

            // One layer of drawn cumulus clouds, laid out round the horizon by compass direction and height above
            // the horizon (so they sit upright on screen, like painted clouds on a backdrop). Each cloud is a row
            // of round puffs, big in the middle, standing on a flat base. Returns how far inside a cloud the
            // point is (below 0: clear sky) and, in `height`, 0 at the cloud's base to 1 at its top.
            // Compass angle of a direction, written out by hand. The built-in atan2 left a one-pixel line in the
            // sky straight to the northwest, where |x| equals |z| and its two halves meet.
            float Compass(float x, float z)
            {
                float ax = abs(x), az = abs(z);
                float t = min(ax, az) / max(max(ax, az), 1e-6), t2 = t * t;
                float a = t * (0.99997726 + t2 * (-0.33262347 + t2 * (0.19354346 + t2 * (-0.11643287 + t2 * (0.05265332 - 0.01172120 * t2)))));
                if (ax > az) a = 1.57079633 - a;
                if (z < 0.0) a = 3.14159265 - a;
                return x < 0.0 ? -a : a;
            }

            // Rounded lobes inside lobes, as the top of a cumulus has: 1 in the middle of a lobe, 0 in the creases.
            float Billow(float2 p)
            {
                float s = 0.0, a = 0.55;
                for (int k = 0; k < 4; k++)
                {
                    s += a * abs(2.0 * Noise(p) - 1.0);
                    p = float2(p.x * 2.13 + p.y * 0.31 + 5.2, p.y * 2.13 - p.x * 0.31 + 1.3);
                    a *= 0.5;
                }
                return 1.0 - s / 1.03;
            }

            // Build 3748: the clouds were one flat white inside a saw-toothed outline, like paper cut-outs. The puffs now
            // melt into each other, their outline and their inside follow the same lobes of noise, edges are wispy, and
            // `lit` (0 to 1) is how much light a spot catches: bright on the upper, sunny side of each puff, gray-blue
            // in the creases and underneath.
            float Cumulus(float az, float el, float cells, float baseEl, float size, float seed, out float height, out float lit)
            {
                height = 0.0;
                lit = 0.0;
                if (el < baseEl - 0.10 * size || el > baseEl + 0.37 * size) return -1.0;       // most of the sky: no cloud to work out
                float cw = 6.2831853 / cells;                       // a whole number of clouds: no seam behind you
                float x = (az + 3.14159265) / cw + _Time.y * _Drift * (0.6 + seed * 0.05);
                float ci = floor(x), fx = x - ci;
                float best = -1.0;
                for (int nb = -1; nb <= 1; nb++)
                {
                    float c = ci + nb;
                    c -= cells * floor(c / cells);
                    float r0 = Hash2(c, seed + 1.0), r1 = Hash2(c, seed + 2.0), r2 = Hash2(c, seed + 3.0);
                    if (r2 < 1.0 - _Cover * 1.8) continue;         // some places stay clear
                    float cx = nb + 0.5 + (r0 - 0.5) * 0.5;
                    float foot = baseEl + (r1 - 0.5) * 0.10 * size;
                    float u = (fx - cx) * cw / size, v = (el - foot) / size;
                    if (v < -0.03 || v > 0.31 || abs(u) > 0.40) continue;
                    // Each cloud has its own piece of the noise, which drifts along with it: no seam behind you.
                    float2 at = float2(u + c * 3.7 + seed, v + seed);
                    float bl = Billow(at * float2(9.0, 11.0));
                    float2 warp = float2(Noise(at * 17.0), Noise(at * float2(15.0, 19.0) + 40.0)) - 0.5;
                    u += warp.x * 0.05;
                    v += warp.y * 0.026;
                    float d = -1.0, light = 0.0;
                    for (int k = 0; k < 7; k++)
                    {
                        float rk = Hash2(c * 7.0 + k, seed + 9.0), rh = Hash2(c * 5.0 + k, seed + 17.0);
                        float ox = (k - 3) * 0.052 * (0.8 + 0.4 * r0) + (rh - 0.5) * 0.03;
                        float rad = 0.08 - 0.014 * abs(k - 3.0) + 0.04 * rk;
                        float2 q = float2(u - ox, (v - rad * (0.35 + 0.45 * rh)) * 1.1) / rad;
                        float s = 1.0 - length(q), t = saturate(0.5 + (s - d) / 0.36);
                        d += (s - d) * t + 0.18 * t * (1.0 - t);
                        light += (clamp(q.y, -1.0, 1.0) * 0.75 - clamp(q.x, -1.0, 1.0) * 0.25 - light) * t;
                    }
                    d += (bl - 0.58) * 0.85;
                    d = min(d, (v + 0.022 * (bl - 0.5)) / 0.045);  // the base: nearly flat, never a ruled line
                    if (d > best)
                    {
                        best = d;
                        height = saturate(v / 0.16);
                        lit = saturate(0.52 + 0.42 * light + (bl - 0.6) * 0.95);
                    }
                }
                return best;
            }

            float Hash3(float3 p)
            {
                p = frac(p * float3(0.1031, 0.1030, 0.0973));
                p += dot(p, p.yzx + 33.33);
                return frac((p.x + p.y) * p.z);
            }

            // One size of star: a grid of little boxes, and where the sky's sphere passes close to a box's star it shows.
            // Few are bright and most are faint, as in a real sky, and none sit on a visible grid.
            half Stars(float3 d, float cells, float share, float size)
            {
                float3 p = d * cells, cell = floor(p);
                float pick = Hash3(cell + 11.0);
                if (pick > share) return 0.0;
                float3 at = cell + 0.25 + 0.5 * float3(Hash3(cell + 3.0), Hash3(cell + 57.0), Hash3(cell + 91.0));
                float3 star = normalize(at);
                float away = length(star - d) / size;
                float power = Hash3(cell + 29.0);
                return saturate(1.0 - away * away) * (0.06 + 0.94 * power * power * power * power);
            }

            float Noise3(float3 p)
            {
                float3 i = floor(p), f = frac(p);
                f = f * f * (3.0 - 2.0 * f);
                float4 a = float4(Hash3(i), Hash3(i + float3(1, 0, 0)), Hash3(i + float3(0, 1, 0)), Hash3(i + float3(1, 1, 0)));
                return lerp(lerp(a.x, a.y, f.x), lerp(a.z, a.w, f.x), f.y);
            }

            // A gray sky, as the everyday look has it (PhotoSky, B2336).
            half3 GraySky(float3 d)
            {
                float2 lie = d.xz / (max(d.y, 0.0) + 0.16);
                half folds = Noise3(float3(lie * 0.9, 3.0)) * 0.55 + Noise3(float3(lie * 2.3 + 7.0, 9.0)) * 0.30 + Noise3(float3(lie * 5.9, 21.0)) * 0.15;
                folds = lerp(0.5, folds, smoothstep(0.0, 0.18, d.y));
                half toSun = saturate(dot(d, _MainLightPosition.xyz));
                half3 gray = lerp(half3(0.36, 0.40, 0.46), half3(0.64, 0.68, 0.74), smoothstep(0.25, 0.75, folds));
                return gray * (1.0 + 0.25 * toSun * toSun * toSun) * lerp(1.06, 0.88, saturate(d.y));
            }

            half4 frag(Varyings i) : SV_Target
            {
                float3 d = normalize(i.dir);
                half up = saturate(d.y);
                half3 sky = lerp(_Horizon.rgb, _Mid.rgb, smoothstep(0.0, 0.28, up));
                sky = lerp(sky, _Zenith.rgb, smoothstep(0.22, 0.95, up));

                // Sunset: when the sun's light turns orange, the low sky goes peach and pink, as drawn skies do
                // (the share of blue as a picture holds it: in linear light plain daylight counted as a third of a sunset, and noon clouds blushed)
                float blue = saturate(_MainLightColor.b / max(_MainLightColor.r, 1e-3));
            #ifndef UNITY_COLORSPACE_GAMMA
                blue = pow(blue, 0.4545);
            #endif
                half warm = saturate((0.88 - blue) * 1.6);   // daylight is a little warm already
                half low = 1.0 - smoothstep(0.0, 0.45, up);
                sky = lerp(sky, lerp(half3(0.62, 0.62, 0.86), half3(1.0, 0.70, 0.56), low), warm * (0.35 + 0.5 * low));

                float3 sunDir = _MainLightPosition.xyz;
                half toSun = saturate(dot(d, sunDir));
                sky += half3(1.0, 0.92, 0.72) * (pow(toSun, 18.0) * 0.22 + pow(toSun, 600.0) * 2.0);

                // Drawn cumulus as in the reference games: white puffs on flat bases with a soft gray-lilac
                // underside, a big row higher up and a smaller, paler row near the horizon.
                float az = Compass(d.x, d.z), el = asin(clamp(d.y, -1.0, 1.0));
                float h1, h2, l1, l2;
                float c1 = Cumulus(az, el, 12.0, 0.19, 0.82, 0.0, h1, l1);
                float c2 = Cumulus(az, el, 19.0, 0.08, 0.48, 13.0, h2, l2);
                half e1 = smoothstep(0.0, 0.24, c1), e2 = smoothstep(0.0, 0.28, c2) * 0.95;
                e1 *= 1.0 - _AuroraOut;                                   // the northern lights need a clear sky
                e2 *= 1.0 - _AuroraOut;
                // Build 3756: everything a little over white came out the same light gray (213 of 255), so a cloud had no
                // light side. The tone curve draws 1.0 as light gray, and near white needs about 2: the sunny side now
                // gets that and the underside stays near 0.55, so each puff shows its round shape. Less so at sunset.
                half3 under = _CloudBase.rgb * 0.95, top = _CloudTop.rgb * lerp(half3(1.95, 1.99, 2.06), half3(1.35, 1.35, 1.35), warm);
                top = lerp(top, _CloudTop.rgb, _StyleLDR);                // there white is as far as it goes
                half t1 = saturate((smoothstep(0.0, 0.9, h1) * 0.5 + 0.5) * smoothstep(0.12, 1.05, l1));
                half t2 = saturate((smoothstep(0.0, 0.9, h2) * 0.5 + 0.5) * smoothstep(0.12, 1.05, l2));
                half3 cloud1 = lerp(under, top, pow(t1, 1.25));
                half3 cloud2 = lerp(lerp(under, top * 0.8, pow(t2, 1.25)), _Horizon.rgb, 0.3);
                half3 pink = half3(1.0, 0.80, 0.78);                      // clouds blush at sunset
                cloud1 = lerp(cloud1, cloud1 * pink + half3(0.06, 0.02, 0.04), warm);
                cloud2 = lerp(cloud2, cloud2 * pink + half3(0.06, 0.02, 0.04), warm);
                sky = lerp(sky, cloud2, e2);
                sky = lerp(sky, cloud1, e1);

                // Below the horizon: the haze color, so no hard line shows behind far hills.
                sky = lerp(_Horizon.rgb, sky, smoothstep(-0.06, 0.0, d.y));

                sky = clamp(sky, 0.0, 2.3) * _Tint.rgb * unity_ColorSpaceDouble.rgb * _Exposure;        // as Skybox/Cubemap does

                // Night: when the light is the blue moon, small drawn stars come out in the clear sky
                half night = saturate((_MainLightColor.b - _MainLightColor.r) / max(_MainLightColor.b, 1e-3) * 3.0);
                // a deep blue night sky, lighter toward the horizon, with clouds as soft blue-gray shapes
                half3 nightSky = lerp(half3(0.07, 0.11, 0.22), half3(0.025, 0.045, 0.12), smoothstep(0.0, 0.6, up));
                nightSky = lerp(nightSky, lerp(half3(0.055, 0.075, 0.14), half3(0.12, 0.15, 0.24), t2), e2 * 0.7);
                nightSky = lerp(nightSky, lerp(half3(0.055, 0.075, 0.14), half3(0.13, 0.16, 0.26), t1), e1);
                // the city's lights in the haze over its streets (B2432, as in PhotoSky)
                nightSky += half3(0.060, 0.038, 0.012) * (_CityGlow * exp(-max(d.y, 0.0) / 0.24));
                // the northern lights' own haze, green and low in the north
                float band = (d.y - 0.32) / 0.30;
                nightSky += half3(0.008, 0.085, 0.045) * (_AuroraOut * smoothstep(-0.4, 1.0, d.z) * exp(-band * band));
                sky = lerp(sky, max(sky, nightSky), night * smoothstep(-0.02, 0.02, d.y));
                if (night > 0.01 && d.y > 0.02)
                {
                    // Build 3769: one star to a square of a grid read as rows of even dots. The same stars as the everyday sky now.
                    half star = Stars(d, 46.0, 0.30, 0.0019) + 0.55 * Stars(d.zxy + 0.37, 90.0, 0.22, 0.0014);
                    sky += half3(0.85, 0.90, 1.0) * (star * night * (1.0 - max(e1, e2)) * 1.1 * (1.0 - 0.78 * _CityGlow));
                }
                if (_Overcast > 0.01) sky = lerp(sky, GraySky(d) * lerp(1.0, 0.09, night), _Overcast * 0.95);
                // The land and sea fade into the haze, so the sky does too at the horizon: it stayed pale cream behind blue
                // haze, a hard line right across every wide view (build 3756). Same fall-off as the everyday sky (PhotoSky).
                sky = lerp(sky, unity_FogColor.rgb, exp(-max(d.y, 0.0) / 0.046));
                return half4(sky, 1.0);
            }
            ENDCG
        }
    }
    FallBack Off
}
