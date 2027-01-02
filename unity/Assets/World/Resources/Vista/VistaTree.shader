// Every tree of the far land seen from the Observation Tower (B1731): the game's own far-tree picture (one atlas for
// every kind, which the seasons and the style change), one card a tree, opened out toward the camera here.
// The mesh holds four corners at each tree's foot: position.w = the kind x 4 + the corner; color = size / 4, tone,
// height variety, mirrored or not (0 or 1; a pine that carries snow has 0.35 or 0.65). Trees nearer the tower than _Near are drawn for real, so these fold away.
Shader "World/Vista Tree"
{
    Properties
    {
        _Atlas ("Far trees", 2D) = "black" {}
        _Tint ("Tint", Color) = (1, 1, 1, 1)
        _Near ("Real ones are drawn out to (m)", Float) = 0
        _Tower ("The tower", Vector) = (0, 0, 0, 0)
    }
    SubShader
    {
        Tags { "RenderType" = "TransparentCutout" "Queue" = "AlphaTest" "RenderPipeline" = "UniversalPipeline" }
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull Off
            AlphaToMask On

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.5
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            TEXTURE2D(_Atlas); SAMPLER(sampler_Atlas);
            float4 _Atlas_TexelSize;
            float4 _Card[8];             // half width, bottom, crown radius, top (m) of each kind

            CBUFFER_START(UnityPerMaterial)
                float4 _Atlas_ST;
                half4 _Tint;
                float4 _Tower;
                float _Near;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; half4 color : COLOR; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                half3 normalWS : TEXCOORD1;
                half4 look : TEXCOORD2;          // tone, height up the card, cool or warm leaves, fog
                float3 viewWS : TEXCOORD3;
                half snow : TEXCOORD4;
            };

            Varyings vert(Attributes v)
            {
                Varyings o;
                float code = floor(v.positionOS.w + 0.5);
                float kind = floor(code / 4.0), corner = code - kind * 4.0;
                float across = fmod(corner, 2.0) * 2.0 - 1.0, up = floor(corner / 2.0);
                float4 card = _Card[(int)clamp(kind, 0.0, 7.0)];
                float size = v.color.r * 4.0, tall = size * (0.82 + 0.34 * v.color.b);      // low and broad to tall and narrow, as WorldBuilder.BuildTile plants them (B2221)
                float wide = size * (1.08 - 0.24 * v.color.b);
                float3 foot = TransformObjectToWorld(v.positionOS.xyz);
                float3 to = _WorldSpaceCameraPos - foot;
                float away = max(length(to.xz), 1.0);
                float3 flat3 = float3(to.x / away, 0.0, to.z / away);
                float3 right = float3(flat3.z, 0.0, -flat3.x);
                // seen from above, a round crown still looks round: lean the card back toward the eye
                float down = clamp(to.y / away, 0.0, 1.0) * (kind > 4.5 && kind < 6.5 ? 0.35 : 0.8);
                float3 stem = normalize(float3(0.0, 1.0, 0.0) - flat3 * down);
                float3 at = foot + right * (across * card.x * wide) + stem * (lerp(card.y, card.w, up) * tall);
                o.positionCS = TransformWorldToHClip(at);
                float col = fmod(kind, 4.0), row = floor(kind / 4.0);
                float side = across * (v.color.a > 0.5 ? -0.496 : 0.496) + 0.5;
                o.uv = float2((col + side) / 4.0, 1.0 - (row + 1.0 - lerp(0.004, 0.996, up)) / 4.0);
                // round, as the crown is: out to the sides, and up
                o.normalWS = normalize(right * across * 0.75 + float3(0.0, lerp(-0.1, 1.15, up), 0.0) + flat3 * 0.55);
                // build 3738: the Dark Forest's conifers stood as one near-black mass in the tower view; their far cards are lit a little more
                o.look = half4(v.color.g * (kind > 4.5 && kind < 6.5 ? 1.5 : 1.0), up, frac(v.color.g * 37.0 + v.color.b * 11.0), ComputeFogFactor(o.positionCS.z));
                o.viewWS = to;
                o.snow = v.color.a > 0.2 && v.color.a < 0.8 ? 1.0h : 0.0h;
                float2 gone = foot.xz - _Tower.xz;
                if (dot(gone, gone) < _Near * _Near) o.positionCS = float4(2.0, 2.0, 2.0, 1.0);        // all its corners in one point: nothing drawn
                return o;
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
                i.look = half4(max(i.look.x, 0.0h), saturate(i.look.yz), max(i.look.w, 0.0h));       // a card smaller than a pixel can run past its corners' values
                // no smaller than 12 pixels a tree, or its neighbors in the atlas would run in
                float2 px = i.uv * _Atlas_TexelSize.zw, sx = ddx(px), sy = ddy(px);
                float level = 0.5 * log2(max(max(dot(sx, sx), dot(sy, sy)), 1.0));
                float most = log2(_Atlas_TexelSize.z / 4.0 / 12.0);
                half4 c = SAMPLE_TEXTURE2D_LOD(_Atlas, sampler_Atlas, i.uv, clamp(level - 0.5, 0.0, most));
                // soft edges where several samples are drawn to a pixel, as Ranch/Leaf (B2310)
                half share = 1.0h;
                if (_AlphaToMaskAvailable > 0.5)
                {
                    half rim = saturate((c.a - 0.42h) / max(fwidth(c.a), 0.0001h) + 0.5h);
                    share = lerp(rim, saturate((c.a - 0.06h) * 1.35h), saturate(level - 0.5));
                    clip(share - 0.04h);
                }
                else clip(c.a - lerp(0.42, 0.28, saturate(level / most)));
                // the atlas holds the dark between the leaves too, which small pictures mix in: lift it back, and no two trees alike
                half3 albedo = c.rgb * _Tint.rgb * (i.look.x * 1.3h) * lerp(half3(0.86h, 0.98h, 1.02h), half3(1.2h, 1.04h, 0.82h), i.look.z);
                // snow on the boughs of the snow country's pines, in lumps that come from the picture's own light and dark (B1984)
                half lump = SAMPLE_TEXTURE2D_LOD(_Atlas, sampler_Atlas, i.uv, clamp(level + 1.0, 0.0, most)).g * 9.0h + sin(i.uv.x * 210.0 + 5.0 * sin(i.uv.y * 160.0)) * 0.25h;
                albedo = lerp(albedo, half3(0.74h, 0.78h, 0.85h), i.snow * 0.9h * smoothstep(0.35h, 0.75h, lump));
                half3 n = normalize(i.normalWS);
                Light sun = GetMainLight();
                half wrap = saturate((dot(n, sun.direction) + 0.45h) / 1.45h);
                half deep = lerp(0.62h, 1.0h, smoothstep(0.25h, 0.8h, i.look.y));        // the lower crown stands in its own shade
                half through = pow(saturate(dot(normalize(i.viewWS), -sun.direction)), 3.0) * 0.4h;
                half3 col = albedo * (sun.color * ((wrap + through) * deep) + SkyLight(n) * deep);
                return half4(MixFog(col, i.look.w), share);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
