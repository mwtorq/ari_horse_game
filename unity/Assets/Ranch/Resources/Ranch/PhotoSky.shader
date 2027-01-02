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
        _Night ("Night", Range(0, 1)) = 0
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
            half _Night;        // 0 by day to 1 after dark: set by the day clock (Ranch.RanchClock)
            float4 _MainLightPosition;      // set by the render pipeline: the way to the sun, or after dark to the moon
            half4 _MainLightColor;
            half _Overcast;     // 0 clear to 1 gray, while rain or snow falls: set by the day clock for both skies
            half _CityGlow;     // 1 on the city's streets after dark (B2432): set by the day clock for both skies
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

            float Hash(float3 p)
            {
                p = frac(p * float3(0.1031, 0.1030, 0.0973));
                p += dot(p, p.yzx + 33.33);
                return frac((p.x + p.y) * p.z);
            }

            float Noise(float3 p)
            {
                float3 i = floor(p), f = frac(p);
                f = f * f * (3.0 - 2.0 * f);
                float4 a = float4(Hash(i), Hash(i + float3(1, 0, 0)), Hash(i + float3(0, 1, 0)), Hash(i + float3(1, 1, 0)));
                float4 b = float4(Hash(i + float3(0, 0, 1)), Hash(i + float3(1, 0, 1)), Hash(i + float3(0, 1, 1)), Hash(i + float3(1, 1, 1)));
                float4 c = lerp(a, b, f.z);
                float2 e = lerp(c.xz, c.yw, f.x);
                return lerp(e.x, e.y, f.y);
            }

            // One size of star: a grid of little boxes, and where the sky's sphere passes close to a box's star it shows.
            // Few are bright and most are faint, as in a real sky, and none sit on a visible grid.
            half Stars(float3 d, float cells, float share, float size)
            {
                float3 p = d * cells, cell = floor(p);
                float pick = Hash(cell + 11.0);
                if (pick > share) return 0.0;
                float3 at = cell + 0.25 + 0.5 * float3(Hash(cell + 3.0), Hash(cell + 57.0), Hash(cell + 91.0));
                float3 star = normalize(at);
                float away = length(star - d) / size;
                float power = Hash(cell + 29.0);
                return saturate(1.0 - away * away) * (0.06 + 0.94 * power * power * power * power);
            }

            // After dark (build 3769, the first night in true color): the day's picture turned down to almost nothing left a
            // black sky with its brightest clouds cut out of it. The night has its own colors now: a deep blue that lightens
            // toward the horizon, the picture's clouds as soft gray shapes that the moon lights, stars, and the moon itself.
            half3 NightSky(float3 d, half3 photo)
            {
                half up = saturate(d.y);
                half3 sky = lerp(half3(0.0135, 0.0185, 0.034), half3(0.0042, 0.0064, 0.0150), smoothstep(0.0, 0.65, up));
                half high = max(photo.r, max(photo.g, photo.b)), low = min(photo.r, min(photo.g, photo.b));
                half white = low / max(high, 0.001);                    // blue sky is far from white, a cloud is near it
                half cloud = smoothstep(0.52, 0.92, white) * smoothstep(0.16, 0.5, high);
                float3 moon = _MainLightPosition.xyz;
                half risen = saturate(max(_MainLightColor.r, _MainLightColor.b) / 0.08);       // no moon between sunset and its rise
                half toMoon = saturate(dot(d, moon));
                half shade = saturate(sqrt(high * 0.45));
                half3 cloudy = lerp(half3(0.0075, 0.0098, 0.0165), half3(0.0235, 0.0275, 0.038), shade) * (1.0 + 2.2 * risen * pow(toMoon, 14.0));
                half star = Stars(d, 46.0, 0.30, 0.0017) + 0.55 * Stars(d.zxy + 0.37, 90.0, 0.22, 0.0013);
                // Over the city its own lights hang in the haze: a warm glow low down and under the clouds, and only the brightest stars.
                half3 lit = half3(0.024, 0.0148, 0.0070) * _CityGlow;
                sky += lit * exp(-max(d.y, 0.0) / 0.24);
                cloudy += lit * lerp(1.15, 0.6, up);
                star *= 1.0 - 0.78 * _CityGlow;
                sky += half3(0.80, 0.88, 1.0) * (star * (1.0 - cloud) * smoothstep(0.02, 0.22, d.y) * 0.75);
                sky += half3(0.55, 0.66, 0.90) * (risen * (0.030 * pow(toMoon, 60.0) + 0.05 * pow(toMoon, 900.0)));
                float disc = acos(min(toMoon, 1.0)) / 0.0075;            // a little larger than the real one, which looks tiny on a phone
                half face = 0.55 + 0.45 * smoothstep(0.35, 0.62, Noise(d * 330.0) * 0.65 + Noise(d * 760.0) * 0.35);
                sky = lerp(sky, half3(1.0, 0.97, 0.88) * (face * 0.85), (1.0 - smoothstep(0.90, 1.0, disc)) * risen);
                // A little grain, finer than a pixel's step of color: a sky this dark showed rings where one blue met the next.
                sky += (Hash(d * 9173.0) - 0.5) * 0.0009;
                return max(lerp(sky, cloudy, cloud * 0.85), 0.0);
            }

            // A gray sky (B2336): one sheet of cloud over everything, lighter low down and toward the hidden sun, with long soft
            // folds that lie flat overhead and close up toward the horizon.
            half3 GraySky(float3 d)
            {
                float2 lie = d.xz / (max(d.y, 0.0) + 0.16);
                half folds = Noise(float3(lie * 0.9, 3.0)) * 0.55 + Noise(float3(lie * 2.3 + 7.0, 9.0)) * 0.30 + Noise(float3(lie * 5.9, 21.0)) * 0.15;
                folds = lerp(0.5, folds, smoothstep(0.0, 0.18, d.y));
                half toSun = saturate(dot(d, _MainLightPosition.xyz));
                half3 gray = lerp(half3(0.33, 0.37, 0.42), half3(0.60, 0.64, 0.69), smoothstep(0.25, 0.75, folds));
                return gray * (1.0 + 0.25 * toSun * toSun * toSun) * lerp(1.06, 0.88, saturate(d.y));
            }

            fixed4 frag(v2f i) : SV_Target
            {
                // Always the full picture: where two faces of the cube meet, the step between pixels jumps and a small mip was
                // read, a thin upright line in the clouds (build 3765, world-ridge-vineyard-over).
                half4 tex = texCUBElod(_Tex, float4(i.texcoord, 0));
                half3 c = DecodeHDR(tex, _Tex_HDR);
                c = c * _Tint.rgb * unity_ColorSpaceDouble.rgb;
                half3 photo = c;
                c *= _Exposure;
                // Without HDR all over 1 is cut off, so the clouds on the sun's side (1.5 to 4) came out as one flat gray
                // sheet (B1984, build 3756). There the top of the range is rolled off instead, each color keeping its hue.
                half m = max(max(c.r, c.g), max(c.b, 0.0001));
                half k = m < 0.55 ? m : 0.55 + 0.42 * (1.0 - exp(-(m - 0.55) / 0.9));
                c *= lerp(1.0, k / m, _SkyNoHDR);
                float3 d = normalize(i.texcoord);
                float up = d.y;
                if (_Overcast > 0.01) c = lerp(c, GraySky(d) * lerp(1.0, 0.03, _Night), _Overcast * 0.95);
                if (_Night > 0.01) c += NightSky(d, photo) * smoothstep(0.35, 1.0, _Night) * (1.0 - 0.9 * _Overcast);
                // Haze is thickest at the horizon and thins out upward without an end. It used to stop 4 degrees up, and from a hilltop
                // it stood there as a flat gray wall with the clouds cut off along its top (build 3770, world-new-northwest-air).
                half haze = exp(-max(up, 0.0) / 0.042);
                c = lerp(c, unity_FogColor.rgb, haze);
                return half4(c, 1);
            }
            ENDCG
        }
    }
    Fallback "Skybox/Cubemap"
}
