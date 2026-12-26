// Paints one foal's own coat (B1532; user, Dec 26, 2026: "Foals should look different each breeding - even repeat
// breedings"): a solid coat of the game in the foal's own shade, with white socks, stockings, star, stripe, blaze or
// snip, pinto patches or Appaloosa spots of its own. Drawn once into a texture by Scripts/FoalMarks.cs; never in the
// scene. _Map says where each spot of the texture sits on the horse (Tools/blender/horse_mark_map.py), so the marks
// run across the texture's seams without a break.
Shader "Hidden/Backlog/FoalCoat"
{
    Properties { _MainTex ("Coat", 2D) = "white" {} }
    SubShader
    {
        Cull Off ZWrite Off ZTest Always
        Pass
        {
            CGPROGRAM
            #pragma vertex vert_img
            #pragma fragment frag
            #pragma target 3.0
            #include "UnityCG.cginc"

            sampler2D _MainTex;
            sampler2D_float _Map;       // meters: left, forward, up
            sampler2D_float _Part;      // the same, read without smoothing: which part of the horse
            float4 _Legs;               // top of the white on each leg, in meters above the ground; 0 none
            float4 _Face;               // star radius, stripe half width, stripe length (1 = to the nostrils), snip radius
            float4 _Seed;               // xyz, w: how crooked the stripe runs
            float4 _Shade;              // rgb
            float4 _Patch;              // x kind: 1 pinto, 2 blanket, 3 leopard; y how much white; z 1 = take the coat's own markings off
            float4 _LegFill;            // lower-leg color under markings taken off; w 0: a little darker than the body

            #define WHITE float3(0.838, 0.791, 0.701)
            #define PINK float3(0.604, 0.319, 0.263)
            #define TOP float2(1.2028, 0.7004)
            #define NOSE float2(0.9722, 0.3837)
            #define MIDDLE -0.052

            float hash(float3 p)
            {
                p = frac(p * 0.1031);
                p += dot(p, p.zyx + 31.32);
                return frac((p.x + p.y) * p.z);
            }

            float vnoise(float3 p)
            {
                float3 i = floor(p), f = p - i;
                f = f * f * (3 - 2 * f);
                return lerp(lerp(lerp(hash(i), hash(i + float3(1, 0, 0)), f.x), lerp(hash(i + float3(0, 1, 0)), hash(i + float3(1, 1, 0)), f.x), f.y),
                            lerp(lerp(hash(i + float3(0, 0, 1)), hash(i + float3(1, 0, 1)), f.x), lerp(hash(i + float3(0, 1, 1)), hash(i + float3(1, 1, 1)), f.x), f.y), f.z);
            }

            float lum(float3 c) { return (c.r + c.g + c.b) / 3; }

            float4 frag(v2f_img v) : SV_Target
            {
                float3 c = tex2Dlod(_MainTex, float4(v.uv, 0, 0)).rgb;
                float3 p = tex2Dlod(_Map, float4(v.uv, 0, 0)).xyz;
                float part = round(tex2Dlod(_Part, float4(v.uv, 0, 0)).a);
                float leg = part > 0.5 && part < 4.5, face = part > 4.5 && part < 5.5, head = part > 4.5;
                float3 blur = tex2Dbias(_MainTex, float4(v.uv, 0, 4)).rgb;
                float detail = clamp((lum(c) + 0.02) / (lum(blur) + 0.02), 0.7, 1.3);        // the hair, without the color

                // The coat's own socks and blaze come off first.
                if (_Patch.z > 0.5)
                {
                    float3 body = tex2Dlod(_MainTex, float4(0.5, 0.5, 0, 6)).rgb;       // the barrel, from a tiny copy
                    float b = body.b, soft = tex2Dbias(_MainTex, float4(v.uv, 0, 3)).b;
                    float w = max(smoothstep(b * 1.6 + 0.02, b * 2 + 0.08, c.b), smoothstep(b * 1.5 + 0.02, b * 1.8 + 0.05, soft)) * max(leg, head);
                    c = lerp(c, (leg < 0.5 ? body * 0.85 : _LegFill.w > 0.5 ? _LegFill.rgb : body * float3(0.7, 0.65, 0.6)) * detail, w);
                }
                c *= _Shade.rgb;

                float3 s = _Seed.xyz;
                float n1 = vnoise(p * float3(34, 34, 14) + s) - 0.5, n2 = vnoise(p * 70 + s * 3) - 0.5;
                float white = 0;

                // Socks and stockings; the hoof keeps its color.
                float top = part < 1.5 ? _Legs.x : part < 2.5 ? _Legs.y : part < 3.5 ? _Legs.z : _Legs.w;
                if (leg > 0.5 && top > 0) white = smoothstep(-0.008, 0.008, top - p.z - n1 * 0.06 - n2 * 0.02) * smoothstep(0.055, 0.065, p.z);

                // The face, measured down the line from the forehead (0) to the nostrils (1).
                float2 down = NOSE - TOP;
                float len = length(down), t = dot(p.yz - TOP, down) / (len * len);
                float side = p.x - MIDDLE - _Seed.w * (t - 0.1) * 0.03, rag = n1 * 0.014 + n2 * 0.008, d = -1;
                if (_Face.x > 0) d = max(d, _Face.x - length(float2(side, (t - 0.02) * len * 0.7)));
                if (_Face.y > 0) d = max(d, min(_Face.y * (0.75 + 0.5 * t) - abs(side), min(t + 0.12, _Face.z - t) * len));
                if (_Face.w > 0) d = max(d, _Face.w - length(float2(side, (t - 1) * len)));
                white = max(white, face * smoothstep(-0.004, 0.004, d + rag));

                if (_Patch.x > 0.5 && _Patch.x < 1.5)
                {
                    // Pinto: big patches that cross the back, a colored head.
                    float n = vnoise(p * float3(2.1, 3.0, 1.5) + s) * 0.72 + vnoise(p * float3(5, 6, 4) + s * 2) * 0.28 + (n1 + n2) * 0.02;
                    float high = 1 - leg * (1 - smoothstep(0.5, 0.56, p.z));
                    white = max(white, (1 - head) * high * smoothstep(-0.008, 0.008, n - 0.68 + 0.36 * _Patch.y));
                }
                else if (_Patch.x > 1.5)
                {
                    // Appaloosa: white over the hips (2) or all over (3), with dark spots.
                    float whole = _Patch.x > 2.5;
                    float edge = _Patch.y * 0.55 - 0.05 - p.y + n1 * 0.12 + (vnoise(p * 7 + s) - 0.5) * 0.5;
                    float low = p.z + (vnoise(p * 9 + s) - 0.5) * 0.2 + n1 * 0.08;
                    float cover = whole > 0.5 ? 1 : (1 - head) * smoothstep(-0.03, 0.03, edge) * smoothstep(0.76, 0.81, low);
                    white = max(white, cover);
                    // Uneven spots, crowded here and sparse there, with a roan rim where dark and white hairs mix.
                    float3 bend = float3(vnoise(p * 17 + s + 5), vnoise(p * 17 + s + 31), vnoise(p * 17 + s + 57)) - 0.5;
                    float3 q = p * 13 + s + bend * 0.75, cell = floor(q);
                    float gap = 9;
                    for (int x = -1; x <= 1; x++) for (int y = -1; y <= 1; y++) for (int z = -1; z <= 1; z++)
                    {
                        float3 k = cell + float3(x, y, z);
                        if (hash(k + 23.3) >= 0.25 + 0.6 * vnoise(k * 0.35 + s * 0.1)) continue;
                        float3 o = float3(hash(k + 7.1), hash(k + 3.7), hash(k + 11.3));
                        float3 squash = 0.7 + 0.7 * float3(hash(k + 29.3), hash(k + 31.7), hash(k + 37.9));
                        float big = hash(k + 19.9);
                        gap = min(gap, length((k + o - q) * squash) - 0.07 - 0.42 * big * big);
                    }
                    gap += (vnoise(p * 48 + s * 2) - 0.5) * 0.16 + n1 * 0.1 - 0.05;
                    float where = max(whole, 1 - leg), spot = (1 - smoothstep(-0.05, 0.05, gap)) * where, rim = (1 - smoothstep(0.03, 0.17, gap)) * where;
                    c *= 1 - 0.45 * spot * step(0.5, white);
                    white *= (1 - spot) * (1 - 0.28 * rim);
                }

                float3 hair = WHITE * pow(detail, 0.6);
                if (face > 0.5 && t > 1) hair = lerp(hair, PINK, 0.4);          // pink skin under a white nose
                return float4(lerp(c, hair, white), 1);
            }
            ENDCG
        }
    }
}
