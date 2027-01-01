// The city's parked cars from where the real ones stop being drawn (B2195, CityLifeBuild.FarCars): one card a car, turned to
// the camera here, with the picture of that car from the nearest of eleven sides and two heights (Far_Cars.png,
// Tools/city/bake_far_cars.py). The sheet: red = everything but the paint, green = the paint's share and light, blue = the red tail
// lights, alpha = the outline. The mesh has four points at each car's middle: uv = the corner, uv1 = the way the car faces
// (radians), its row on the sheet, and 1 for a place that only strong devices fill, uv2 = its paint (linear color).
Shader "CityLife/FarCars"
{
    Properties
    {
        _BaseMap ("Sheet", 2D) = "black" {}
        _RealTo ("Real cars are drawn to (m)", Float) = 45
    }
    SubShader
    {
        Tags { "RenderType" = "TransparentCutout" "Queue" = "AlphaTest" "RenderPipeline" = "UniversalPipeline" }
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull Off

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
                float _RealTo;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; float4 car : TEXCOORD1; float4 paint : TEXCOORD2; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                half4 paint : TEXCOORD1;         // its color, and fog
                half3 light : TEXCOORD2;
            };

            static const float Turns[11] = { 0.0, 8.0, 20.0, 40.0, 65.0, 90.0, 115.0, 140.0, 160.0, 172.0, 180.0 };
            static const float2 Cell = float2(170.0, 93.0), Sheet = float2(2048.0, 1024.0);      // pixels (bake_far_cars.py)
            static const float Wide = 6.0;                                                       // meters across a picture

            // The sky's fill light as RenderSettings has it, never less than its light probe says: see World/Vista Solid.
            half3 SkyLight(half3 n)
            {
                half3 side = unity_AmbientEquator.rgb;
                half3 sky = n.y > 0 ? lerp(side, unity_AmbientSky.rgb, n.y) : lerp(side, unity_AmbientGround.rgb, -n.y);
                return max(SampleSH(n), sky);
            }

            Varyings vert(Attributes v)
            {
                Varyings o;
                float3 mid = TransformObjectToWorld(v.positionOS.xyz), to = _WorldSpaceCameraPos - mid;
                float away = max(length(to), 0.5), flat1 = max(length(to.xz), 0.01);
                float3 eye = to / away;
                // The side the car is seen from: the angle from its nose to the camera, the left side as the right one mirrored.
                float2 nose = float2(sin(v.car.x), cos(v.car.x)), d = to.xz / flat1;
                float turn = degrees(acos(clamp(dot(nose, d), -1.0, 1.0)));
                float right = dot(float2(nose.y, -nose.x), d);                     // over 0: the camera is on the car's right
                int side = 0;
                float least = 999.0;
                for (int k = 0; k < 11; k++) { float off = abs(turn - Turns[k]); if (off < least) { least = off; side = k; } }
                float n = v.car.y * 22.0 + (eye.y > 0.19 ? 11.0 : 0.0) + side;    // from above once the eye looks down more than 11 degrees
                float2 cell = float2(fmod(n, 12.0), floor(n / 12.0));
                float2 corner = float2(right < 0.0 ? 1.0 - v.uv.x : v.uv.x, v.uv.y);
                corner = lerp(1.0 / Cell, 1.0 - 1.0 / Cell, corner);
                o.uv = float2((cell.x + corner.x) * Cell.x, Sheet.y - (cell.y + 1.0 - corner.y) * Cell.y) / Sheet;
                // The card faces the eye, and stands 2.6 m nearer to it at the same size on the screen, so that the road does not cut its foot off.
                float3 across = float3(-d.y, 0.0, d.x), up = cross(eye, across);
                up *= up.y < 0.0 ? -1.0 : 1.0;
                float2 span = float2(Wide, Wide * Cell.y / Cell.x) * (0.5 * (1.0 - 2.0 / Cell));
                float3 at = mid + across * ((v.uv.x * 2.0 - 1.0) * span.x) + up * ((v.uv.y * 2.0 - 1.0) * span.y);
                at = lerp(at, _WorldSpaceCameraPos, 2.6 / max(away, 3.0));
                o.positionCS = TransformWorldToHClip(at);
                o.paint = half4(v.paint.rgb, ComputeFogFactor(o.positionCS.z));
                // The pictures are lit by an even sky: here only how bright the day is, a little more on the side toward the sun.
                Light sun = GetMainLight();
                half3 toward = normalize(half3(eye.x, 1.1, eye.z));
                o.light = sun.color * (saturate(dot(toward, sun.direction)) * 0.85) + SkyLight(half3(0.0, 1.0, 0.0));
                // The same distance at which the real one's LOD group stops, within the limits CityParking keeps to.
                float stretch = abs(UNITY_MATRIX_P._m11) / 1.7320508 * (_CityLodBias > 0.0 ? _CityLodBias : 1.0);
                float shown = clamp(_RealTo * stretch, 20.0, 95.0) - 0.5;
                if ((v.car.z > 0.5 && _CityEveryOther > 0.5) || away < shown) o.positionCS = float4(2.0, 2.0, 2.0, 1.0);        // nothing drawn
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                // not so small that the pictures on the sheet run into one another
                float2 px = i.uv * _BaseMap_TexelSize.zw, sx = ddx(px), sy = ddy(px);
                float level = clamp(0.5 * log2(max(max(dot(sx, sx), dot(sy, sy)), 1.0)) - 0.5, 0.0, 4.0);
                half4 c = SAMPLE_TEXTURE2D_LOD(_BaseMap, sampler_BaseMap, i.uv, level);
                clip(c.a - 0.45);
                half3 col = c.r * half3(0.96, 1.0, 1.04) + c.g * i.paint.rgb + c.b * half3(1.5, 0.1, 0.08);
                return half4(MixFog(col * i.light, i.paint.w), 1.0h);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
