// The people in the city's far streets (B2196, CityLifeBuild.FarWalkers): one card a person, turned to the camera and walked along
// the sidewalk here, by the clock. The sheet (Far_Walkers.png, Tools/city/bake_far_walkers.py) has a row for each body: five sides
// (front, half front, side, half back, back) of eight steps each. The mesh has four points at the middle of each person's block or
// stretch: uv = the corner, uv1 = half the block's width and w 1 for a loop, or the way along the stretch and its length, uv2 = speed
// (m/s, under 0 the other way round), where they start (m), how far beside the line they keep, and body + rank: the
// hour's share of the crowd (_CityFarCrowd) is out, the lowest ranks first. Each of them comes and goes at a distance of their own
// (B2353), so that no line runs across the street where people end, and stands in the shade of the buildings like everyone else.
Shader "CityLife/FarWalkers"
{
    Properties
    {
        _BaseMap ("Sheet", 2D) = "black" {}
        _Shown ("The nearest and the last to come in, out from, to (m)", Vector) = (62, 94, 440, 520)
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
            #pragma multi_compile_vertex _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
            float4 _BaseMap_TexelSize;
            float _CityFarCrowd;                           // set by CityLife.CityLife: 1 nobody, 2 everybody; 0 (not set, in the editor's stills) is everybody

            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
                float4 _Shown;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; float4 track : TEXCOORD1; float4 who : TEXCOORD2; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                half3 light : TEXCOORD1;
                float2 look : TEXCOORD2;         // how much of the person shows, and fog
            };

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
                float3 foot = TransformObjectToWorld(v.positionOS.xyz);
                float gone = _Time.y * v.who.x + v.who.y;                          // meters walked
                float2 along;                                                      // the way they face
                if (v.track.w > 0.5)
                {
                    float h = v.track.x, s = frac(gone / (8.0 * h)) * 8.0 * h, part = floor(s / (2.0 * h)), u = s - part * 2.0 * h - h;
                    along = part < 0.5 ? float2(1, 0) : part < 1.5 ? float2(0, 1) : part < 2.5 ? float2(-1, 0) : float2(0, -1);
                    foot.xz += along * u + float2(along.y, -along.x) * (h + min(v.who.z, 0.3));
                    along *= v.who.x < 0.0 ? -1.0 : 1.0;
                }
                else
                {
                    float len = max(v.track.z, 1.0), s = frac(gone / (2.0 * len)) * 2.0 * len;
                    bool back = s > len;
                    along = v.track.xy / len;
                    foot.xz += along * ((back ? 2.0 * len - s : s) - len * 0.5) + float2(along.y, -along.x) * v.who.z;
                    along *= back == (v.who.x < 0.0) ? 1.0 : -1.0;
                }
                float3 to = _WorldSpaceCameraPos - foot;
                float away = length(to);
                float2 d = to.xz / max(length(to.xz), 0.01);
                float turn = degrees(acos(clamp(dot(along, d), -1.0, 1.0)));
                float side = floor(turn / 45.0 + 0.5), step8 = floor(frac(abs(gone) / 1.36) * 8.0);
                float body = floor(v.who.w), rank = frac(v.who.w) / 0.98;
                bool left = along.y * d.x - along.x * d.y < 0.0;                    // seen from their left: the right side mirrored
                float2 corner = float2(left ? 1.0 - v.uv.x : v.uv.x, v.uv.y);
                corner = lerp(float2(0.02, 0.0125), float2(0.98, 0.9875), corner);
                o.uv = float2((side * 8.0 + step8 + corner.x) * 25.0, 1024.0 - (body + 1.0 - corner.y) * 40.0) / 1024.0;
                // 2 m high and 1.25 m across, upright, leaning back toward an eye high above so that it still sees a person.
                float3 across = float3(-d.y, 0.0, d.x);
                float3 stem = normalize(float3(0.0, 1.0, 0.0) - float3(d.x, 0.0, d.y) * (saturate(to.y / max(length(to.xz), 1.0)) * 0.6));
                float3 at = foot + across * ((v.uv.x - 0.5) * 1.25) + stem * (v.uv.y * 2.0 - 0.02);
                o.positionCS = TransformWorldToHClip(at);
                Light sun = GetMainLight();
                half shade = 1.0h;
                #if defined(_MAIN_LIGHT_SHADOWS) || defined(_MAIN_LIGHT_SHADOWS_CASCADE)
                float3 chest = foot + float3(0.0, 1.3, 0.0);
                shade = lerp(MainLightRealtimeShadow(TransformWorldToShadowCoord(chest)), 1.0h, GetMainLightShadowFade(chest));
                #endif
                o.light = sun.color * (shade * saturate(dot(normalize(half3(d.x, 1.1, d.y)), sun.direction)) * 0.8) + SkyLight(half3(0.0, 1.0, 0.0));
                o.look = float2(smoothstep(0.0, 7.0, away - lerp(_Shown.x, _Shown.y, frac(v.who.y * 0.618034))) * (1.0 - smoothstep(_Shown.z, _Shown.w, away)), ComputeFogFactor(o.positionCS.z));
                float crowd = _CityFarCrowd > 0.5 ? _CityFarCrowd - 1.0 : 1.0;
                if (o.look.x <= 0.0 || rank > crowd) o.positionCS = float4(2.0, 2.0, 2.0, 1.0);        // all its corners in one point: nothing drawn
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                // not so small that one step on the sheet runs into the next
                float2 px = i.uv * _BaseMap_TexelSize.zw, sx = ddx(px), sy = ddy(px);
                float level = clamp(0.5 * log2(max(max(dot(sx, sx), dot(sy, sy)), 1.0)) - 0.5, 0.0, 2.0);
                half4 c = SAMPLE_TEXTURE2D_LOD(_BaseMap, sampler_BaseMap, i.uv, level);
                float grain = frac(52.9829189 * frac(dot(floor(i.positionCS.xy), float2(0.06711056, 0.00583715))));     // they come and go as a fine screen of dots
                clip(min(c.a - 0.4, i.look.x - grain * 0.98 - 0.01));
                return half4(MixFog(c.rgb * i.light, i.look.y), 1.0h);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
