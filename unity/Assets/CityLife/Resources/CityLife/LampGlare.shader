// The glare around a city car's or bus's lamps after dark (B2408): an eye or a camera sees a headlight coming toward it as a
// bright burst with a soft halo, not as a flat white disk. Each lamp is four points in one place (the normal: the way the lamp
// shines; uv: the corner; uv2: half the halo's width in meters, and 0 for a white lamp, 1 for a red one, 2 or 3 for
// a bus's small amber or red marker lamps, B2477, 4 for a cab's lit roof sign, B2486, 5 for the red
// warning lamps on the tall roofs, B2494, seen from all around and slowly blinking), spread out toward
// the camera here. It is strongest from straight ahead and gone from the side; far off it keeps a smallest size, so cars down
// the avenue are points of light. It lives under the car's Lamps, so it is on from dusk to dawn.
Shader "CityLife/LampGlare"
{
    Properties
    {
        _Head ("Headlight", Color) = (1, 0.93, 0.80, 1)
        _Tail ("Tail light", Color) = (1, 0.07, 0.035, 1)
        _Marker ("Marker light", Color) = (1, 0.42, 0.03, 1)
        _Cab ("Cab's roof sign", Color) = (1, 0.80, 0.48, 1)
        _Strength ("Strength", Float) = 1
        _Sheen ("Shine on the road", Float) = 0.07
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent+20" "RenderType" = "Transparent" "IgnoreProjector" = "True" "DisableBatching" = "True" }
        Pass
        {
            Name "Glare"
            Tags { "LightMode" = "UniversalForward" }
            Blend One One
            ZWrite Off
            ZTest LEqual
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half4 _Head;
                half4 _Tail;
                half4 _Marker;
                half4 _Cab;
                float _Strength;
                float _Sheen;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; float2 kind : TEXCOORD1; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; half3 color : TEXCOORD1; float fog : TEXCOORD2; half heart : TEXCOORD3; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                float3 lamp = TransformObjectToWorld(v.positionOS.xyz);
                float3 shines = normalize(TransformObjectToWorldDir(v.normalOS));
                float3 away = _WorldSpaceCameraPos - lamp;
                float far = max(length(away), 0.1);
                away /= far;
                float facing = saturate(dot(shines, away));
                float red = min(v.kind.y, 1.0), marker = step(1.5, v.kind.y);
                // a headlight's beam is narrow; a tail light is seen from well to the side
                float much = lerp(0.10 * smoothstep(0.05, 0.6, facing) + 0.90 * pow(facing, 10.0), 0.55 * smoothstep(0.05, 0.9, facing), red) * (1.0 - 0.45 * marker);
                float wide = max(v.kind.x, far * lerp(0.011, 0.006 - 0.0025 * marker, red)) * lerp(0.6, 1.0, much);
                if (v.kind.y > 4.5)
                {
                    float beat = frac(_Time.y / 2.4 + dot(floor(lamp.xz / 60.0), float2(0.37, 0.61)));          // each roof in its own time
                    much = 0.25 + 0.75 * smoothstep(0.0, 0.12, beat) * (1.0 - smoothstep(0.38, 0.62, beat));
                    wide = max(v.kind.x, far * 0.0065);
                }
                // across the view, and a little toward the eye so the lamp's own rim doesn't cut it
                float3 right = normalize(float3(UNITY_MATRIX_V[0][0], UNITY_MATRIX_V[0][1], UNITY_MATRIX_V[0][2]));
                float3 up = normalize(float3(UNITY_MATRIX_V[1][0], UNITY_MATRIX_V[1][1], UNITY_MATRIX_V[1][2]));
                float3 at = lamp + away * min(0.35, far * 0.3) + (right * v.uv.x + up * v.uv.y) * wide;
                o.positionCS = TransformWorldToHClip(at);
                o.uv = v.uv;
                o.heart = abs(v.kind.y - 4.0) < 0.5 ? 0.0h : 1.0h;                                  // the sign's words stay readable
                half3 color = abs(v.kind.y - 2.0) < 0.5 ? _Marker.rgb : lerp(_Head.rgb, _Tail.rgb, red);
                if (abs(v.kind.y - 4.0) < 0.5) { color = _Cab.rgb; much *= 0.55; }                 // broad and soft, not a point
                o.color = (half3)(color * (_Strength * much));
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float r2 = dot(i.uv, i.uv);
                // a small bright heart, a halo around it, and nothing at the quad's edge
                float edge = saturate(1.0 - r2);
                float glow = 0.95 * i.heart * exp(-r2 * 42.0) + 0.20 * exp(-r2 * 9.0) * edge + 0.050 * edge * edge * edge;
                half3 c = i.color * glow;
                c = MixFogColor(c, half3(0, 0, 0), i.fog);
                return half4(c, 1.0);
            }
            ENDHLSL
        }

        // The lamp's shine on the asphalt: a long soft streak on the road from under the lamp toward you.
        Pass
        {
            Name "Sheen"
            Tags { "LightMode" = "SRPDefaultUnlit" }
            Blend One One
            ZWrite Off
            ZTest LEqual
            Cull Off
            Offset -1, -1

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half4 _Head;
                half4 _Tail;
                half4 _Marker;
                half4 _Cab;
                float _Strength;
                float _Sheen;
            CBUFFER_END


            float _Overcast;               // 1 in rain and snow (Ranch.RanchClock): a wet street shines more

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; float2 kind : TEXCOORD1; };
            struct Varyings { float4 positionCS : SV_POSITION; float4 streak : TEXCOORD0; half3 color : TEXCOORD1; float3 ground : TEXCOORD2; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                float3 lamp = TransformObjectToWorld(v.positionOS.xyz);
                float3 shines = normalize(TransformObjectToWorldDir(v.normalOS));
                float road = TransformObjectToWorld(float3(0.0, 0.0, 0.0)).y;     // a car stands on its own origin
                float3 away = normalize(_WorldSpaceCameraPos - lamp);
                float facing = saturate(dot(shines, away)), red = min(v.kind.y, 1.0);
                float much = _Sheen * (1.0 + 2.5 * saturate(_Overcast)) * lerp(0.15 * smoothstep(0.05, 0.6, facing) + 0.85 * pow(facing, 6.0), 0.7 * smoothstep(0.05, 0.9, facing), red);
                half3 color = (half3)lerp(_Head.rgb, _Tail.rgb, red);
                // Where a mirror would show the lamp, and how the rough stones draw that out along the line of sight (B2428).
                float high = max(lamp.y - road, 0.1), eye = max(_WorldSpaceCameraPos.y - road, 0.1);
                float2 to = _WorldSpaceCameraPos.xz - lamp.xz;
                float far = max(length(to), 0.1);
                to /= far;
                float mirror = far * high / (high + eye);
                float run = min(far * 0.92, mirror * 3.5);
                float along = v.uv.y * 0.5 + 0.5, out_ = run * along;
                float wide = 0.10 + (far - out_) * 0.016 * (1.0 + 1.5 * along);   // rough stones spread it more the nearer it comes (B2547)
                float2 at = lamp.xz + to * out_ + float2(-to.y, to.x) * (v.uv.x * wide);
                // asphalt shines only at a low angle
                float low = 1.0 - saturate((high + eye) / sqrt(far * far + (high + eye) * (high + eye)) * 1.6);
                much *= low * low * saturate((90.0 - far) / 30.0) * step(v.kind.y, 1.5);      // the small marker lamps don't reach the road
                o.ground = float3(at, 0.0);
                float3 p = float3(at.x, road + 0.035, at.y);
                o.positionCS = much > 0.0005 ? TransformWorldToHClip(p) : float4(2.0, 2.0, 2.0, 1.0);
                o.ground.z = ComputeFogFactor(o.positionCS.z);
                o.streak = float4(v.uv.x * wide, wide, out_ / mirror, along);
                o.color = color * (half)much;
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float across = i.streak.x / max(i.streak.y, 1e-4);
                float l = log(max(i.streak.z, 0.02));
                float edge = saturate(1.0 - across * across);
                float shape = exp(-across * across * 3.0) * edge * edge / (1.0 + 1.5 * i.streak.w) * exp(-l * l * 1.1) * saturate((1.0 - i.streak.w) * 5.0);
                // no road is equally smooth all over: the shine comes and goes along it (B2547)
                float2 g = i.ground.xy;
                shape *= 0.62 + 0.76 * (0.5 + 0.5 * sin(g.x * 1.7 + 1.4 * sin(g.y * 0.9)) * sin(g.y * 0.55 + 1.2 * sin(g.x * 1.1)));
                // the stones catch it one by one close by, and melt together farther off
                float2 cell = i.ground.xy * 55.0;
                float2 id = floor(cell);
                float stone = frac(sin(dot(id - 512.0 * floor(id / 512.0), float2(12.9898, 78.233))) * 43758.5453);
                float fine = saturate(1.4 - 1.6 * max(fwidth(cell.x), fwidth(cell.y)));
                shape *= lerp(1.0, 0.35 + 1.9 * stone * stone, fine);
                half3 c = i.color * (half)shape;
                c = MixFogColor(c, half3(0, 0, 0), i.ground.z);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
}
