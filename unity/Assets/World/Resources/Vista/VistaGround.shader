// The far land seen from the Observation Tower (B1520, in fine detail since B1731): the season's own ground textures laid
// by the game's full-size ground paint, each fold of the land lit, the trees' shade on the ground, sky light and haze.
Shader "World/Vista Ground"
{
    Properties
    {
        _LayersA ("Grass, meadow, path, field", 2D) = "black" {}
        _LayersB ("Forest, sand, rock, snow", 2D) = "black" {}
        _Relief ("Slope, tree shade, open sky", 2D) = "gray" {}
        _Art ("Ground textures", 2DArray) = "" {}
        _Half ("Half the map (m)", Float) = 4500
    }
    SubShader
    {
        Tags { "RenderType" = "Opaque" "Queue" = "Geometry+50" "RenderPipeline" = "UniversalPipeline" }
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

            TEXTURE2D(_LayersA); SAMPLER(sampler_LayersA);
            TEXTURE2D(_LayersB);
            TEXTURE2D(_Relief);
            TEXTURE2D_ARRAY(_Art); SAMPLER(sampler_Art);

            CBUFFER_START(UnityPerMaterial)
                float4 _LayersA_ST;
                float4 _LayersB_ST;
                float4 _Relief_ST;
                float _Half;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 positionWS : TEXCOORD0;
                float3 normalWS : TEXCOORD1;
                half fogFactor : TEXCOORD2;
            };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionWS = TransformObjectToWorld(v.positionOS.xyz);
                o.positionCS = TransformWorldToHClip(o.positionWS);
                o.normalWS = TransformObjectToWorldNormal(v.normalOS);
                o.fogFactor = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            float Bump(float2 p)                                        // smooth noise, 0 to 1
            {
                float2 c = floor(p), f = p - c;
                f = f * f * (3.0 - 2.0 * f);
                float4 h = frac(sin(float4(dot(c, float2(12.99, 78.23)), dot(c + float2(1, 0), float2(12.99, 78.23)),
                    dot(c + float2(0, 1), float2(12.99, 78.23)), dot(c + float2(1, 1), float2(12.99, 78.23)))) * 4375.85);
                return lerp(lerp(h.x, h.y, f.x), lerp(h.z, h.w, f.x), f.y);
            }

            // One ground texture, where it covers any of this spot. Its small grain is gone at this distance, so it is laid
            // twice, large and larger, and the two multiply round its plain color: the same stuff, with patches to see.
            half3 Layer(int k, half much, float2 p, float2 dx, float2 dy)
            {
                if (much < 0.02h) return half3(0.0h, 0.0h, 0.0h);
                half3 plain = SAMPLE_TEXTURE2D_ARRAY_LOD(_Art, sampler_Art, float2(0.5, 0.5), k, 12.0).rgb;
                float2 q = float2(p.x * 0.8 - p.y * 0.6, p.x * 0.6 + p.y * 0.8);
                float2 qx = float2(dx.x * 0.8 - dx.y * 0.6, dx.x * 0.6 + dx.y * 0.8), qy = float2(dy.x * 0.8 - dy.y * 0.6, dy.x * 0.6 + dy.y * 0.8);
                half3 close = SAMPLE_TEXTURE2D_ARRAY_GRAD(_Art, sampler_Art, p / 34.0, k, dx / 34.0, dy / 34.0).rgb;
                half3 wide = SAMPLE_TEXTURE2D_ARRAY_GRAD(_Art, sampler_Art, q / 210.0, k, qx / 210.0, qy / 210.0).rgb;
                return much * close * lerp(half3(1.0h, 1.0h, 1.0h), min(wide / max(plain, 0.01h), 2.5h), 0.75h);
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
                float2 uv = (i.positionWS.xz + _Half) / (2.0 * _Half);
                half4 a = SAMPLE_TEXTURE2D(_LayersA, sampler_LayersA, uv);
                half4 b = SAMPLE_TEXTURE2D(_LayersB, sampler_LayersA, uv);
                half4 lay = SAMPLE_TEXTURE2D(_Relief, sampler_LayersA, uv);
                // Past the map's edge the land is the map mirrored, and the city stands at the edge: its bare ground came
                // back as a wide gray belt with no buildings on it (B1984, build 3712). Out there that ground is pasture.
                float2 out2 = max(abs(uv - 0.5) - 0.5, 0.0);
                half past = saturate(dot(out2, 1.0) * 60.0);
                a.xy += a.z * past * half2(0.6h, 0.4h);
                a.z *= 1.0h - past;
                half red = saturate(1.0h - dot(a, half4(1, 1, 1, 1)) - dot(b, half4(1, 1, 1, 1)));
                red *= step(0.05h, red);                                // rounding, not red rock

                // past the edge the map is mirrored, and its slopes with it
                float2 turn = 1.0 - 2.0 * abs(fmod(floor(uv), 2.0));
                float2 lean = lay.rg * 2.0 - 1.0;
                lean = lean * abs(lean) * turn;
                float3 folds = float3(lean.x, sqrt(max(0.05, 1.0 - dot(lean, lean))), lean.y);
                float3 n = normalize(lerp(folds, normalize(i.normalWS), past));      // out there the land is bent to fit

                // rock faces: the texture runs down the slope instead of smearing along it
                float2 p = i.positionWS.xz, steep = p + n.xz * i.positionWS.y * 0.8;
                float2 dx = ddx(p), dy = ddy(p), sx = ddx(steep), sy = ddy(steep);
                half3 c = Layer(0, a.x, p, dx, dy) + Layer(1, a.y, p, dx, dy) + Layer(2, a.z, p, dx, dy) + Layer(3, a.w, p, dx, dy)
                        + Layer(4, b.x, p, dx, dy) + Layer(5, b.y, p, dx, dy) + Layer(7, b.z, steep, sx, sy) + Layer(8, b.w, p, dx, dy)
                        + Layer(9, red, steep, sx, sy);
                c /= max(0.2h, dot(step(0.02h, a) * a, half4(1, 1, 1, 1)) + dot(step(0.02h, b) * b, half4(1, 1, 1, 1)) + red);

                // pasture is never one green: drier rises, lusher hollows, and patches of both
                half green = saturate(a.x + a.y);
                float patches = Bump(p / 260.0) * 0.4 + Bump(p / 83.0) * 0.35 + Bump(p / 24.0) * 0.25;
                half dry = saturate((patches - 0.36) * 3.2 + (lay.a - 0.7h) * 1.2h);
                c *= lerp(half3(1.0h, 1.0h, 1.0h), lerp(half3(0.56h, 0.70h, 0.52h), half3(1.12h, 1.0h, 0.86h), dry), green);
                c *= 1.0h + half(patches - 0.5) * 0.35h * (1.0h - green);
                // from this high, grass is a dull olive, never lime (B1984): pull pasture toward its own gray, a little warm
                half gray = dot(c, half3(0.3h, 0.59h, 0.11h));
                c = lerp(c, gray * half3(1.04h, 1.0h, 0.84h), 0.42h * green);

                Light sun = GetMainLight();
                // the trees' shade: under each one, and where its crown stands between the ground and the sun
                float low = max(0.12, sun.direction.y);
                float2 toward = sun.direction.xz / low * 7.0;
                toward *= min(1.0, 45.0 / max(length(toward), 0.001));
                half shaded = SAMPLE_TEXTURE2D(_Relief, sampler_LayersA, uv + toward / (2.0 * _Half)).b;
                half bright = saturate(dot(n, sun.direction)) * (1.0h - 0.75h * shaded);
                half open = lerp(0.55h, 1.1h, lay.a) * (1.0h - 0.45h * lay.b);
                half3 col = c * (sun.color * bright + SkyLight(n) * open);
                return half4(MixFog(col, i.fogFactor), 1.0h);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
