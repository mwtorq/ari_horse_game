// Sea surface for the world map. Shades from turquoise shallows to deep blue using a baked sea-depth map in
// world space (no camera depth texture needed), with two scrolling ripple layers, sky reflection, sun glint
// and a soft shore line. Deep water is opaque, so nothing below it shows from land.
Shader "World/Water"
{
    Properties
    {
        _RippleTex ("Ripple normals (raw)", 2D) = "bump" {}
        _DepthTex ("Sea depth (R, 0..40 m)", 2D) = "white" {}
        _Shallow ("Shallow color", Color) = (0.22, 0.62, 0.62, 1)
        _Deep ("Deep color", Color) = (0.02, 0.16, 0.30, 1)
        _WorldRect ("World rect x0, z0, size", Vector) = (-3900, -3900, 7800, 0)
        _MarshA ("Salt marsh 1: x, z, radius", Vector) = (0, 0, 0, 0)
        _MarshB ("Salt marsh 2: x, z, radius", Vector) = (0, 0, 0, 0)
        _Tiling ("Ripple tiling (1/m)", Float) = 0.03
        _Speed ("Ripple speed", Float) = 0.015
        _Glint ("Sun glint", Float) = 2.5
        _Fresh ("Fresh water: depth from the mesh (uv0.x, m)", Float) = 0
    }
    SubShader
    {
        Tags { "RenderType" = "Transparent" "Queue" = "Transparent-10" "RenderPipeline" = "UniversalPipeline" }
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            TEXTURE2D(_RippleTex); SAMPLER(sampler_RippleTex);
            TEXTURE2D(_DepthTex); SAMPLER(sampler_DepthTex);

            CBUFFER_START(UnityPerMaterial)
                float4 _RippleTex_ST;
                float4 _DepthTex_ST;
                half4 _Shallow;
                half4 _Deep;
                float4 _WorldRect;
                float4 _MarshA;
                float4 _MarshB;
                float _Tiling;
                float _Speed;
                float _Glint;
                float _Fresh;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; float3 uv2 : TEXCOORD1; float4 sky0 : TEXCOORD2; float4 sky1 : TEXCOORD3; float4 land : TEXCOORD4; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 positionWS : TEXCOORD0;
                half fogFactor : TEXCOORD1;
                float freshDepth : TEXCOORD2;
                float4 flow : TEXCOORD3;             // meters down a brook (0 on still water), across it (B1686), its half width (B1984) and the real depth
                half4 sky0 : TEXCOORD4;              // how high the treetops around it reach: north, north-east, east, south-east
                half4 sky1 : TEXCOORD5;              // and south, south-west, west, north-west (sine of the angle; WorldSkyline.cs)
                half4 land : TEXCOORD6;              // and the bare land: north, east, south, west
            };

            Varyings vert(Attributes input)
            {
                Varyings o;
                VertexPositionInputs p = GetVertexPositionInputs(input.positionOS.xyz);
                o.positionCS = p.positionCS;
                o.positionWS = p.positionWS;
                // From high up and far off the land is drawn with coarser triangles, which stood through a river's edges as a row
                // of teeth (build 3769, the view from the northwest). Fresh water then draws a few meters nearer to the eye, on
                // the same spot of the screen; its own edge thins out to nothing anyway. Seen low over the ground: as before.
                float3 eye = _WorldSpaceCameraPos - p.positionWS;
                float away = length(eye);
                float near = step(0.5, _Fresh) * saturate((away - 100.0) / 150.0) * saturate(eye.y / max(away, 1.0) * 5.0 - 0.4) * min(away * 0.01, 9.0);
                o.positionCS = TransformWorldToHClip(p.positionWS + eye / max(away, 1e-3) * near);
                o.fogFactor = ComputeFogFactor(p.positionCS.z);
                o.freshDepth = input.uv.x;
                o.flow = float4(input.uv.y, input.uv2.x, input.uv2.y, input.uv2.z);
                o.sky0 = input.sky0;
                o.sky1 = input.sky1;
                o.land = input.land;
                return o;
            }

            half3 Ripple(float2 uv)
            {
                half3 c = SAMPLE_TEXTURE2D(_RippleTex, sampler_RippleTex, uv).xyz;
                return c * 2.0h - 1.0h;
            }

            // The sea from below (B1984, build 3770: one flat dark pattern, darkest overhead). The water grows lighter toward
            // the surface, and most toward the sun. Straight up, the sky shows through the waves in a round window; outside it
            // the surface is a mirror of the water under it, rippled. All of it goes into the haze with distance.
            half3 FromBelow(float3 posWS)
            {
                float3 d = posWS - _WorldSpaceCameraPos;
                float dist = length(d);
                d /= max(dist, 1e-3);
                float up = saturate(d.y);
                float t = _Time.y * _Speed;
                float2 xz = posWS.xz * _Tiling;
                half3 n1 = Ripple(xz + float2(t, t * 0.6));
                half3 n2 = Ripple(xz * 2.3 + float2(-t * 0.8, t * 1.1));
                half3 nt = normalize(half3(n1.xy + n2.xy, n1.z * n2.z));
                float3 N = normalize(lerp(float3(nt.x, nt.z, nt.y), float3(0, 1, 0), 0.62 + 0.33 * saturate(dist / 110.0)));
                half window = smoothstep(0.60h, 0.76h, (half)saturate(dot(d, N)));       // light leaves water only within 48 degrees of straight up
                Light sun = GetMainLight();
                half3 lightIn = SampleSH(float3(0, 1, 0)) * 0.6h + sun.color * saturate(sun.direction.y) * 0.5h;
                float2 bent = sun.direction.xz / 1.33;                                   // where the sun stands seen through the surface
                float3 S = float3(bent.x, sqrt(saturate(1.0 - dot(bent, bent))), bent.y);
                half g = saturate(dot(d, S));
                half3 glow = (pow(g, 14.0h) * 0.20h + pow(g, 90.0h) * 0.5h) * half3(0.42h, 0.92h, 0.90h) * sun.color * saturate(sun.direction.y * 3.0);
                half3 haze = unity_FogColor.rgb;
                // at night there is no light from above to grow toward
                half day = saturate(dot(lightIn, half3(0.3h, 0.4h, 0.3h)) * 2.5h);
                half3 water = haze * (1.0h + 2.2h * day * pow(up, 1.15)) + glow;
                half facet = saturate(0.5h + (nt.x + nt.y) * 0.6h);
                half3 surf = lerp(haze * (0.9h + 0.9h * facet * day), half3(0.62h, 1.0h, 0.98h) * lightIn * 1.5h, window);
                return lerp(water, surf, exp2(-unity_FogParams.y * dist));               // exponential haze, as WorldSea sets it
            }

            half4 frag(Varyings i) : SV_Target
            {
                // Seen from under the sea, not from a riverbed and not from a cellar (WorldSea's haze is the exponential kind).
                #if defined(FOG_EXP)
                if (_Fresh < 0.5 && _WorldSpaceCameraPos.y < i.positionWS.y - 0.02) return half4(FromBelow(i.positionWS), 1.0h);
                #endif
                float2 uvw = (i.positionWS.xz - _WorldRect.xy) / _WorldRect.z;
                float inside = step(0.0, uvw.x) * step(uvw.x, 1.0) * step(0.0, uvw.y) * step(uvw.y, 1.0);
                float depth = lerp(40.0, SAMPLE_TEXTURE2D(_DepthTex, sampler_DepthTex, saturate(uvw)).r * 40.0, inside);
                // Ponds, lakes and rivers (B1202) carry their own depth on the mesh, smooth from bank to middle; the
                // world's sea-depth map is 9 m a texel, too coarse for them, and left them blotchy.
                depth = lerp(depth, i.freshDepth, step(0.5, _Fresh));
                // A brook (B1984, third pass) is drawn as the ponds are, which read as water: its few decimeters count as a
                // pond's meter or two, so it gets the same body color, cover and sky. Drawn thin and see-through it read
                // as a dirt road. Its very edge still thins out to nothing.
                // A brook's edge is a narrow band of wet, dark earth and stones under a film of water, not a pale fade (B1984).
                float edge = saturate(depth * lerp(6.0, lerp(16.0, 7.0, saturate((i.flow.z - 3.5) / 2.5)), step(0.5, i.flow.x) * step(0.5, _Fresh)));   // a river's bank shelves more gently
                // and the waterline wanders: a ruler-straight edge on a brook gave it away as a strip (B1984)
                half wob = SAMPLE_TEXTURE2D(_RippleTex, sampler_RippleTex, i.positionWS.xz * 0.21).x - 0.5h;
                // (and never where the depth is nothing: there the ground cuts the water, and any color left showed as a hard line)
                edge = saturate(edge + wob * 3.4h * step(0.5, i.flow.x) * step(0.5, _Fresh) * (1.0h - edge) * edge);
                depth = lerp(depth, depth * 3.0, step(0.5, i.flow.x) * step(0.5, _Fresh));      // B1984: x5 read navy; x3 keeps it green-dark

                float t = _Time.y * _Speed;
                float2 xz = i.positionWS.xz * _Tiling;
                half3 n1 = Ripple(xz + float2(t, t * 0.6));
                half3 n2 = Ripple(xz * 2.3 + float2(-t * 0.8, t * 1.1));
                half3 nt = normalize(half3(n1.xy + n2.xy, n1.z * n2.z));

                float3 toCam = _WorldSpaceCameraPos - i.positionWS;
                float dist = length(toCam);
                float3 V = toCam / max(dist, 1e-3);
                // Far ripples average out; flatten them so the horizon does not shimmer.
                half flat = saturate(dist / 2500.0);
                // Ponds and rivers are sheltered: keep their ripples soft, and softer
                // still with distance, so the surface reads calm instead of busy.
                // (B1984: 0.86 up close, was 0.6; at 0.6 every ripple facet mirrored its own bit of sky or bank, and a pond
                // read as wet gravel with white flecks)
                // A brook runs over stones, so close by it keeps a little more ripple than a pond (B1984, second pass).
                // A wide, deep reach slides along as smooth as a pond: with a brook's ripple on it, every facet mirrored its own
                // scrap of blue sky and the river at the Old Stone Bridge was all flecks (build 3748, B1984).
                half wide = saturate((i.flow.z - 3.5) / 2.5);
                half calm = step(0.5, _Fresh) * (0.86h - 0.12h * step(0.5, i.flow.x) * (1.0h - wide) + 0.1h * saturate(dist / 150.0));
                // A pond lies still: smooth as glass in the lee, with patches where a breeze roughens it that drift slowly across
                // (B1984, build 3770: the same small ripple all over read as slate roofing).
                half pond = step(0.5, _Fresh) * (1.0h - step(0.5, i.flow.x));
                float2 air = i.positionWS.xz + _Time.y * float2(0.35, 0.2);
                half breeze = smoothstep(0.44h, 0.58h, SAMPLE_TEXTURE2D_LOD(_RippleTex, sampler_RippleTex, air * float2(0.013, 0.021) + 0.31, 3).x * 0.6h
                                                    + SAMPLE_TEXTURE2D_LOD(_RippleTex, sampler_RippleTex, air * float2(0.037, 0.05) + 0.4, 2).y * 0.4h);
                calm = lerp(calm, 0.985h - 0.04h * breeze, pond);
                // A wide river glides: long smooth tongues that hold the picture of the trees, with ruffled water between them,
                // drawn out along the stream and going slowly down it (B1984, build 3770: Fern River was one even sheet of ripples).
                half glide = step(0.5, _Fresh) * step(0.5, i.flow.x) * wide;
                half ruffle = smoothstep(0.42h, 0.60h, SAMPLE_TEXTURE2D_LOD(_RippleTex, sampler_RippleTex, float2(i.flow.y * 0.055 + 0.2, i.flow.x * 0.012 - _Time.y * 0.006), 3).x * 0.6h
                                                     + SAMPLE_TEXTURE2D_LOD(_RippleTex, sampler_RippleTex, float2(i.flow.y * 0.13, i.flow.x * 0.030 + 0.4 - _Time.y * 0.018), 2).y * 0.4h);
                calm = lerp(calm, 0.968h - 0.075h * ruffle, glide);
                // Sea water a hand deep, as over the Saltmarsh, lies nearly still: with the open sea's swell on it the sky
                // came out as big pale swirls like oil (build 3738, B1984). The shallower, the calmer.
                // (second try: the marsh's near water is 2 m deep on the depth map, so calming only under 1.6 m left the swirls)
                calm = max(calm, (1.0h - step(0.5, _Fresh)) * 0.85h * (1.0h - saturate((depth - 1.5) / 4.5)));
                // A salt marsh (B1984, third pass) is not a beach: its water is still, peat-dark and thin over mud, not
                // clear teal. How far inside one of the two marshes this point lies, 0 to 1, for the sea only.
                half marsh = max(1.0h - smoothstep(0.6, 1.1, distance(i.positionWS.xz, _MarshA.xy) / max(_MarshA.z, 1.0)),
                                 1.0h - smoothstep(0.6, 1.1, distance(i.positionWS.xz, _MarshB.xy) / max(_MarshB.z, 1.0))) * (1.0h - step(0.5, _Fresh));
                calm = max(calm, marsh * 0.93h);      // 0.88 still showed broad dark swells on a marsh (build 3743)
                float3 N = normalize(lerp(float3(nt.x, nt.z, nt.y), float3(0, 1, 0), max(flat * 0.8, calm)));

                Light sun = GetMainLight();
                half ndv = saturate(dot(N, V));
                half fres = 0.03h + 0.97h * pow(1.0h - ndv, 5.0h);
                float3 R = reflect(-V, N);
                // A ripple tipped toward the camera throws its ray below the horizon, where the sky has nothing to show: those
                // facets came out as black blobs on the bright shallows of the Saltmarsh (B1984). Such a ray shows sky too.
                R.y = abs(R.y);
                half3 refl = GlossyEnvironmentReflection(R, 0.08h, 1.0h);
                // The scene's own reflection picture came out at about a tenth of the sky's real brightness (measured on build
                // 3765's stills), so every river, pond and marsh mirrored a near-black sky and read as navy asphalt (B1984).
                // The haze color is the color of the sky low down and follows the hour and the weather: water mirrors at
                // least that, a little bluer higher up. The open sea takes less of it and keeps its darker horizon.
                half3 haze = unity_FogColor.rgb * lerp(half3(1.0h, 1.0h, 1.0h), half3(0.35h, 0.60h, 0.95h), saturate(R.y));
                refl = max(refl, haze * lerp(0.38h, 0.60h, marsh));
                // Fresh water takes the sky from the haze alone (build 3769, the first in linear color): where the scene's picture
                // was the brighter of the two in red only, thin pink rings lay on the river at the Old Stone Bridge.
                refl = lerp(refl, haze * 1.05h, step(0.5h, _Fresh));
                half3 ambient = SampleSH(float3(0, 1, 0));
                half3 lightIn = ambient + sun.color * saturate(sun.direction.y) * 0.6h;
                half fresh = step(0.5, _Fresh);
                // A pond is only a meter or two deep, so it reaches its deep color much sooner than the sea.
                half3 body = lerp(_Shallow.rgb, _Deep.rgb, saturate(depth / lerp(16.0, 2.0, fresh))) * lightIn;
                body = lerp(body, half3(0.20h, 0.24h, 0.17h) * lightIn, marsh * 0.85h);
                // Looked down into, a river or a pond is olive and brown from the earth and leaves in it, not the sea's navy (build 3769).
                body = lerp(body, half3(0.045h, 0.058h, 0.036h) * lightIn, fresh * 0.6h * saturate(depth));
                // A brook (B1984): flag for the running-water terms below.
                half brook = step(0.5, i.flow.x) * fresh;
                // Ponds and rivers lie in land: a low reflected ray meets the trees and grass of the banks, not the sky. Their
                // outline rises and falls with the direction you look in, as a row of trees does, with the sky in the gaps
                // between them, and the ripples draw it out toward you (B1984, build 3769: one even sheet of navy).
                // Half of it goes by the flat surface's own ray, so it stays in soft bands and not in speckles.
                half low = lerp(R.y, (half)saturate(V.y), 0.45h);
                float2 way = R.xz / max(length(R.xz), 1e-4);
                half row = SAMPLE_TEXTURE2D_LOD(_RippleTex, sampler_RippleTex, way * 0.33 + i.positionWS.xz * 0.0011, 4).x;
                half shape = saturate((row - 0.36h) * 3.2h);
                // on a still pond the outline is sharper, crown by crown
                half crowns = SAMPLE_TEXTURE2D_LOD(_RippleTex, sampler_RippleTex, way * 1.7, 3).y;
                shape = lerp(shape, saturate(shape * 0.5h + (crowns - 0.25h)), max(pond, glide * 0.8h));
                half4 to = half4(way.y, (way.x + way.y) * 0.7071h, way.x, (way.x - way.y) * 0.7071h), a8 = saturate(to), b8 = saturate(-to);
                a8 *= a8; b8 *= b8; a8 *= a8; b8 *= b8; a8 *= a8; b8 *= b8;
                half skyline = (dot(a8, i.sky0) + dot(b8, i.sky1)) / max(dot(a8 + b8, half4(1.0h, 1.0h, 1.0h, 1.0h)), 0.01h);
                half4 c2 = saturate(half4(way.y, way.x, -way.y, -way.x));
                half rise = dot(c2 * c2, i.land);
                // The mesh knows what stands around it; water without that (a garden pond) takes a row of trees as before.
                half known = step(0.001h, skyline + rise);
                half tops = lerp(0.05h + 0.42h * shape, rise + max(skyline - rise, 0.0h) * (0.55h + 0.75h * shape), known);
                half bank = fresh * (1.0h - smoothstep(tops * lerp(0.55h, 0.8h, known), tops * lerp(1.35h, 1.2h, known) + 0.01h, low));
                // From far off a pond is a bright sliver of sky, not a dark disc (the oasis pond, B1984): the trees fade with distance.
                bank *= lerp(0.35h, 0.7h, known) + lerp(0.65h, 0.3h, known) * saturate(1.25h - dist / 160.0h);
                // Nearest the far shore lies the mirrored bank itself, grass in the light; over it the dark trees.
                half grass = known * (1.0h - smoothstep(rise * 0.7h, rise * 1.3h + 0.006h, low));
                half3 mirrored = lerp(half3(0.045h, 0.065h, 0.022h), half3(0.105h, 0.135h, 0.05h), grass) * lightIn;
                refl = lerp(refl, mirrored, bank * lerp(0.85h, 0.94h, max(pond, glide)));
                // seen along its length a brook is all low angles; give it a floor of sky so it never goes matte
                fres = max(fres, brook * lerp(0.10h, 0.07h, wide));      // 0.16 laid a blue film over the bed close by
                half3 H = normalize(sun.direction + V);
                half3 glint = sun.color * pow(saturate(dot(N, H)), lerp(350.0h, 220.0h, brook)) * _Glint;

                half3 col = lerp(body, refl, fres) + glint;
                // soft shore: a pale wet band where the water is a few centimeters deep
                half shore = 1.0h - saturate(depth / 0.5);
                col = lerp(col, lerp(half3(0.86h, 0.88h, 0.84h), half3(0.16h, 0.14h, 0.10h), max(fresh, marsh)) * lightIn, shore * lerp(0.35h, 0.55h, fresh));      // a pond too has an edge of wet, dark mud, not a pale one
                half alpha = saturate(lerp(0.45h, 0.62h, brook) + depth / 3.0h);
                alpha = lerp(alpha, saturate(0.3h + depth / 1.5h), marsh);      // the mud shows through the marsh's shallows
                alpha = max(alpha, fres);
                // Small waves wash up the sea's beaches (B1984, build 3770: the sea met the sand like a lake): a thin line of foam
                // runs in and back with lace behind it, out of step along the shore, and low rollers come in over the shallows.
                // Not in the marshes and not far off, where the lines would shimmer.
                half surf = (1.0h - fresh) * (1.0h - saturate(marsh * 3.0h)) * (1.0h - smoothstep(150.0, 420.0, dist)) * (1.0h - step(1.9, depth));
                half along = SAMPLE_TEXTURE2D_LOD(_RippleTex, sampler_RippleTex, i.positionWS.xz * 0.0061, 3).x;
                half lace = SAMPLE_TEXTURE2D(_RippleTex, sampler_RippleTex, i.positionWS.xz * 0.11 + float2(_Time.y * 0.01, 0.0)).x * 0.5h
                          + SAMPLE_TEXTURE2D(_RippleTex, sampler_RippleTex, i.positionWS.xz * 0.29 + float2(-_Time.y * 0.02, 0.3)).y * 0.5h;
                float front = 0.16 + 0.12 * sin(_Time.y * 0.6 + along * 25.0), past = depth - front;
                half wash = exp(-past * past * 400.0) * (0.35h + 0.65h * smoothstep(0.40h, 0.52h, lace));
                half trail = smoothstep(0.0, 0.04, past) * (1.0h - smoothstep(0.1, 0.75, past)) * smoothstep(0.47h, 0.62h, lace);
                float beat = frac(_Time.y * 0.06 + along * 3.0), off = (depth - 1.5 + 1.15 * beat) / (0.05 + 0.10 * beat);
                half roll = exp(-off * off) * sin(3.1416 * beat) * smoothstep(0.40h, 0.60h, lace);
                half foam = saturate(wash * 0.9h + trail * 0.45h + roll * 0.7h) * surf;
                col = lerp(col, half3(0.83h, 0.87h, 0.85h) * min(lightIn, half3(1.0h, 1.0h, 1.0h)), foam);
                alpha = max(alpha, foam);
                edge *= lerp(1.0h, smoothstep(-0.05, 0.02, past), surf);      // the water ends at the wave's front
                alpha *= edge;
                // A river ends where it meets the sea: its strip ran on under the sea's surface in the Saltmarsh and showed
                // as a second, darker sheet with a straight edge (B1984). It fades out as it comes down to sea level.
                alpha *= lerp(1.0h, saturate((i.positionWS.y - 0.05) / 0.4), step(0.5, _Fresh));
                // Running water (B1686): pale streaks drawn out along a brook, carried down it at walking pace, in two
                // layers of different speeds so they never repeat in step.
                half runs = step(0.5, i.flow.x) * step(0.5, _Fresh) * saturate(1.0h - dist / 90.0h);
                float2 fl = float2(i.flow.y * 0.55, i.flow.x * 0.045);
                half s1 = Ripple(fl - float2(0.0, _Time.y * 0.12)).x, s2 = Ripple(fl * float2(1.7, 1.9) + float2(0.37, -_Time.y * 0.29)).y;
                half streak = smoothstep(0.45h, 0.85h, s1 + s2) * runs * saturate(depth * 5.0);      // B1984: fewer and fainter, they read as chalk dashes
                col = lerp(col, half3(0.86h, 0.94h, 0.95h) * lightIn, streak * 0.08h * (1.0h - wide));      // a hint of current on a brook; on a wide river they read as lint on the water (build 3769)
                alpha = max(alpha, streak * 0.35h * (1.0h - wide));
                // A ford (B1984): where running water is shin deep from bank to bank its stony bed shows through, and it breaks white
                // over the stones in short ragged streaks that hold their place while the water runs through them.
                half ford = brook * (1.0h - smoothstep(0.33, 0.42, i.flow.w)) * (1.0h - smoothstep(0.60, 0.85, abs(i.flow.y) / max(i.flow.z, 0.1))) * smoothstep(0.02, 0.12, i.flow.w);
                float2 rf = float2(i.flow.y * 0.42, i.flow.x * 0.16);
                half hold = SAMPLE_TEXTURE2D(_RippleTex, sampler_RippleTex, rf).x, race = SAMPLE_TEXTURE2D(_RippleTex, sampler_RippleTex, rf * float2(2.3, 1.7) + float2(0.2, -_Time.y * 0.35)).y;
                half patch = smoothstep(0.50h, 0.60h, SAMPLE_TEXTURE2D_LOD(_RippleTex, sampler_RippleTex, float2(i.flow.y * 0.085 + 0.37, i.flow.x * 0.055), 4).x);      // here and there, not all over
                half white = patch * smoothstep(0.48h, 0.70h, hold) * smoothstep(0.38h, 0.62h, race) * ford * saturate(1.3h - dist / 120.0h);
                alpha *= 1.0h - 0.35h * ford * (1.0h - fres);
                col = lerp(col, half3(0.80h, 0.85h, 0.84h) * min(lightIn, half3(1.0h, 1.0h, 1.0h)), white * 0.75h);
                alpha = max(alpha, white * 0.8h * edge);
                col = MixFog(col, i.fogFactor);
                return half4(col, alpha);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
