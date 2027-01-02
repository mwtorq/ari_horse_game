// Leaf cards for the classic look (B1984; user's 85% bar covers both looks). Plain sunlight and sky light as URP Lit
// gave them, so trees seen from the ground look as before, plus the two things the air views needed: crown tops seen
// from above are lighter and warmer (a real canopy's sunlit top is about two thirds as light as the grass), and crowns
// drift in color from one to the next across a wood. Same base property names as URP Lit, so StyleLook can swap its own
// leaf shader on and off (its tuning values have their own _C names here, so the style's settings never stay behind), and the seasons tint _BaseColor as before. Built from Style/Leaf.shader (keep them alike).
Shader "Ranch/Leaf"
{
    Properties
    {
        _BaseMap ("Leaves", 2D) = "white" {}
        _BaseColor ("Color", Color) = (1, 1, 1, 1)
        _Cutoff ("Alpha cutoff", Range(0, 1)) = 0.38
        _Cull ("Cull", Float) = 0
        // A crown's shaded side, seen from the ground with the sun behind it, drew near black (28, 45, 16 beside shaded
        // grass at 60, 80, 40: build 3756, world-ridge-lane). Leaves pass light on: these four let some through.
        _CWrap ("Light wrap", Range(0, 1)) = 0.15
        _CTopTint ("Top tint", Color) = (1, 1, 1, 1)
        _CShadeTint ("Underside tint", Color) = (1.3, 1.25, 1.1, 1)
        _CGlow ("Back light glow", Range(0, 2)) = 0.7
        _CShadowSoft ("Shadow strength inside the crown", Range(0, 1)) = 0.8
        _CPuff ("Push leaves outward (m)", Range(-0.5, 0.5)) = 0
        _CFlat ("Even leaf shade (1 for the solid crown core)", Range(0, 1)) = 0
        // _CTopLift has its own name: a value saved under a name Style/Leaf shares would stay on the material when the
        // style swaps its shader in (the style lifts far less). _LiftScale is shared on purpose.
        _CTopLift ("Crown tops seen from above: lift", Range(0, 3)) = 0.8
        _CNeedle ("Needles: light let in from the ground", Range(0, 1)) = 0
        _LiftScale ("Share of the lift this material takes (far-tree cards take less)", Range(0, 1)) = 1
        _Snowy ("Snow on top of the boughs (the snow country's pines)", Float) = 0
    }
    SubShader
    {
        Tags { "RenderType" = "TransparentCutout" "Queue" = "AlphaTest" "RenderPipeline" = "UniversalPipeline" }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

        TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);

        CBUFFER_START(UnityPerMaterial)
            float4 _BaseMap_ST;
            half4 _BaseColor;
            half4 _CTopTint;
            half4 _CShadeTint;
            half _Cutoff;
            half _Cull;
            half _CWrap;
            half _CGlow;
            half _CTopLift;
            half _LiftScale;
            half _CShadowSoft;
            half _CPuff;
            half _CFlat;
            half _Snowy;
            half _CNeedle;
        CBUFFER_END

        // Leaf clusters sit a little further out along their rounded normals, so each mass reads fuller.
        // Done in world space, so it is the same distance whatever scale the model was imported at.
        float3 PuffedWS(float3 positionOS, float3 normalOS)
        {
            return TransformObjectToWorld(positionOS) + TransformObjectToWorldNormal(normalOS) * _CPuff;
        }

        // Riding camera cut-away (B1407): leaves inside a cone from the camera to the rider are not drawn, with a
        // dithered edge, so low branches in a wood don't hide the rider. Set each frame by CameraView.ViewCut
        // (_ViewCutA.xyz camera, .w 1 when on; _ViewCutB.xyz rider, .w radius at the rider). A few math ops a pixel.
        float4 _ViewCutA;
        float4 _ViewCutB;

        void ViewCut(float3 positionWS, float4 positionCS)
        {
            if (_ViewCutA.w < 0.5) return;
            float3 ab = _ViewCutB.xyz - _ViewCutA.xyz;
            // On past the rider too (to 1.8 x), so the way ahead shows (B1507: the camera no longer goes low for it).
            float t = clamp(dot(positionWS - _ViewCutA.xyz, ab) / max(dot(ab, ab), 1e-4), 0.0, 1.8);
            float d = distance(positionWS, _ViewCutA.xyz + ab * t);
            float r = _ViewCutB.w * lerp(0.6, 1.0, saturate(t));
            float inside = saturate((r - d) / (0.4 * r));
            float n = frac(52.9829189 * frac(dot(positionCS.xy, float2(0.06711056, 0.00583715))));
            clip(n - inside);
        }

        // A leaf card seen nearly edge on squeezes its whole picture into a few pixels: the crowns near the eye were
        // streaked with long green blades (B1984, build 3756: the ridge lane, Hilltop Lookout, the fall forest). Such a
        // card loses its leaves a few at a time and is gone before it turns to a blade; the cards behind it face the eye and fill
        // the crown. Only near the eye (a far card is a few pixels anyway) and never on the solid core.
        // `fromEye` is the way from the camera to this point, passed on from the corners: the world position's own steps
        // are too coarse 3 km out from the middle of the map to tell a card's slope from.
        // Leaves go a cluster at a time, in patches as large as a leaf on the picture itself: thinned by screen dots, a card
        // hung in the sky as a patch of wire mesh (build 3766, style-yard).
        float LeafPatch(float2 uv)
        {
            float2 p = uv * 30.0, i = floor(p), f = p - i;
            f = f * f * (3.0 - 2.0 * f);
            float4 h = frac(sin(float4(dot(i, float2(12.99, 78.23)), dot(i + float2(1.0, 0.0), float2(12.99, 78.23)),
                                       dot(i + float2(0.0, 1.0), float2(12.99, 78.23)), dot(i + float2(1.0, 1.0), float2(12.99, 78.23)))) * 437.58);
            float2 v = lerp(h.xz, h.yw, f.x);
            return saturate((lerp(v.x, v.y, f.y) - 0.5) * 1.5 + 0.5);
        }

        void EdgeOn(float3 fromEye, float2 uv)
        {
            float away = length(fromEye);
            float3 face = cross(ddx(fromEye), ddy(fromEye));
            float facing = abs(dot(face, fromEye)) / max(length(face) * away, 1e-12);
            // A card seen exactly from its edge is a sliver one or two pixels wide, where that slope comes out as noise and left an
            // orange thread across the picture (build 3766, style-fall-cave). There one pixel spans far more of the card than it
            // would square on, so the span decides.
            float span = max(length(ddx(fromEye)), length(ddy(fromEye)));
            facing = min(facing, away * 2.0 / (_ScaledScreenParams.y * abs(UNITY_MATRIX_P._m11)) / max(span, 1e-9));
            float least = lerp(0.34, 0.18, saturate(away / 14.0));       // stricter right at the eye: a card there still drew as a long streak (build 3765, style-fall-cave)
            float keep = max(smoothstep(least + 0.04, least + 0.18, facing), saturate(away / 25.0 - 2.0));
            float n = LeafPatch(uv);
            clip(max(keep, step(0.5, _CFlat)) - 0.98 * n - 0.01);
        }

        // Snow lies on a bough, not under it (B1984, build 3769: the snowy pines drew as gray specks all over). Seen from
        // below, a snowy card shows its needles; `white` comes back as the share of this spot that is snow.
        half3 SnowOnTop(half3 albedo, float3 fromEye, out half white)
        {
            // On a snowy pine any light gray is snow and needles drawn in one spot, as far pines are: with the leaves' tints on it
            // they stood gray-beige on white ground (build 3770, world-village-winter-air).
            half pale = min(albedo.r, min(albedo.g, albedo.b));
            white = _Snowy < 0.1h ? smoothstep(0.5h, 0.72h, pale) : smoothstep(0.06h, 0.42h, pale);
            if (_Snowy < 0.5h) return albedo;
            float3 face = cross(ddx(fromEye), ddy(fromEye));
            face *= dot(face, fromEye) > 0.0 ? -1.0 : 1.0;                   // toward the eye
            half under = smoothstep(0.30h, -0.10h, (half)(face.y / max(length(face), 1e-12))) * white;
            white -= under;
            return lerp(albedo, half3(0.028h, 0.058h, 0.030h), under);
        }

        half4 LeafSample(float2 uv)
        {
            // One step sharper than the card's size on screen asks for (B2280). A card turned from the eye takes the small copy
            // its narrow side needs, so from about 40 m a spray of leaves was one solid blob with a round edge, and the
            // trees looked dabbed on with a brush (build 3766, world-new-hills).
            half4 c = SAMPLE_TEXTURE2D_BIAS(_BaseMap, sampler_BaseMap, uv, -1.0);
            clip(c.a * _BaseColor.a - _Cutoff);
            return c;
        }

        // Soft edges (B2310). Every leaf and twig was cut out whole pixel by whole pixel, so a bare tree far off broke up into
        // specks (build 3769, winter). Where the picture is drawn with several samples to a pixel, as phones and tablets with
        // 4 GB and up do, the leaf now covers its true share of them: a thin twig is a faint line and a leaf's rim is smooth.
        // Once the card is smaller on screen than its picture, the picture's own average is the share. Elsewhere: as before.
        half4 LeafSoft(float2 uv, out half share)
        {
            half4 c = SAMPLE_TEXTURE2D_BIAS(_BaseMap, sampler_BaseMap, uv, -1.0);
            half a = c.a * _BaseColor.a;
            share = 1.0h;
            if (_AlphaToMaskAvailable < 0.5) { clip(a - _Cutoff); return c; }
            uint wide, high;
            _BaseMap.GetDimensions(wide, high);
            float2 px = uv * float2(wide, high), sx = ddx(px), sy = ddy(px);
            half small = saturate(0.5 * log2(max(max(dot(sx, sx), dot(sy, sy)), 1.0)) - 0.5);
            half rim = saturate((a - _Cutoff) / max(fwidth(a), 0.0001h) + 0.5h);
            share = lerp(rim, saturate((a - 0.06h) * 1.35h), small);
            clip(share - 0.04h);
            return c;
        }
        ENDHLSL

        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull [_Cull]
            ZWrite On
            AlphaToMask On

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #pragma multi_compile_fog
            #pragma multi_compile_instancing

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 positionWS : TEXCOORD1;
                // centroid: where several samples are drawn to a pixel, a corner of a tiny far leaf card can cover one without its
                // middle, and these were then carried on past the card's edge: sky light many times too strong, glowing white
                // squares among far crowns by day (B2400, build 3770, world-ridge-air-style).
                centroid half3 normalWS : TEXCOORD2;
                centroid half fogFactor : TEXCOORD3;
                centroid half4 skyPatch : TEXCOORD4;      // rgb sky light, a crown patch: both change slowly, so once per corner
                float3 fromEye : TEXCOORD5;
                centroid half mass : TEXCOORD6;           // light and dark from one bough to the next
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            float DabHash(float3 p)
            {
                p = frac(p * 0.1031);
                p += dot(p, p.yzx + 33.33);
                return frac((p.x + p.y) * p.z);
            }

            // Smooth tree-sized patches (about 8 m) across a wood, from four hashes (cheap enough for phones): one
            // crown a shade lighter and yellower, the next darker and bluer, as real mixed woods look from above.
            half Patch(float2 p)
            {
                float2 c = floor(p), f = frac(p);
                f = f * f * (3.0 - 2.0 * f);
                float a = lerp(DabHash(float3(c, 7.0)), DabHash(float3(c + float2(1, 0), 7.0)), f.x);
                float b = lerp(DabHash(float3(c + float2(0, 1), 7.0)), DabHash(float3(c + float2(1, 1), 7.0)), f.x);
                return lerp(a, b, f.y);
            }

            // Leaf-sized patches of lighter and darker green in world space, with crisp edges: painted on the
            // solid crown core, so it reads as leaf masses in shade rather than one flat green slab.
            half Dabs(float3 p)
            {
                float3 c = floor(p), f = frac(p);
                f = f * f * (3.0 - 2.0 * f);
                float a0 = lerp(DabHash(c), DabHash(c + float3(1, 0, 0)), f.x);
                float a1 = lerp(DabHash(c + float3(0, 1, 0)), DabHash(c + float3(1, 1, 0)), f.x);
                float b0 = lerp(DabHash(c + float3(0, 0, 1)), DabHash(c + float3(1, 0, 1)), f.x);
                float b1 = lerp(DabHash(c + float3(0, 1, 1)), DabHash(c + float3(1, 1, 1)), f.x);
                return lerp(lerp(a0, a1, f.y), lerp(b0, b1, f.y), f.z);
            }

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input, o);
                o.positionWS = PuffedWS(input.positionOS.xyz, input.normalOS);
                o.positionCS = TransformWorldToHClip(o.positionWS);
                o.fromEye = o.positionWS - _WorldSpaceCameraPos;
                o.normalWS = TransformObjectToWorldNormal(input.normalOS);
                o.uv = TRANSFORM_TEX(input.uv, _BaseMap);
                o.fogFactor = ComputeFogFactor(o.positionCS.z);
                // Worked out here and not for every pixel (B2042): leaf cards lie many deep over each other, so a
                // crown's pixels are shaded several times each. The patches are 8 m wide and the normals are rounded.
                half3 N = normalize(lerp(normalize(o.normalWS), half3(0.0h, 1.0h, 0.0h), _CFlat));
                // Half of it is the tree's own (B2221), so two crowns side by side differ and the edge between them shows.
                float3 foot = TransformObjectToWorld(float3(0.0, 0.0, 0.0));
                o.skyPatch = half4(SampleSH(N), lerp(Patch(o.positionWS.xz * 0.12), DabHash(floor(foot * 2.0) * 0.37), 0.5));
                // Boughs (B1984, build 3769): in true color the sunny side of a crown was one even light, like a ball of felt. A
                // real crown is masses of leaves about a meter and a half across, each with shade beneath it. Worked out per
                // corner, as above; not on a far tree's two cards, whose corners are too far apart.
                float3 b = (o.positionWS - foot) * 0.7 + foot * 0.13;
                o.mass = lerp(1.0h, lerp(0.72h, 1.2h, smoothstep(0.32h, 0.68h, Dabs(b))), step(0.9h, _LiftScale) * (1.0h - _CFlat));
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(i);
                // A leaf smaller than a pixel can be drawn from a point off its own edge, where what its corners hand on runs past
                // its range: below zero, the tone curve further down turned it into a glowing dot (build 3770, style-lane).
                i.mass = clamp(i.mass, 0.7h, 1.25h);
                i.skyPatch = half4(max(i.skyPatch.rgb, 0.0h), saturate(i.skyPatch.a));
                i.fogFactor = max(i.fogFactor, 0.0h);
                ViewCut(i.positionWS, i.positionCS);
                EdgeOn(i.fromEye, i.uv);
                half share;
                half white;
                half3 albedo = SnowOnTop(LeafSoft(i.uv, share).rgb * _BaseColor.rgb * i.mass, i.fromEye, white);      // snow takes none of the leaves' colors below
                // Crown color variety (B1984): brightness and hue drift from crown to crown across a wood. Less green than
                // before (B2221): real leaves at a distance are olive and blue-green, and far woods read as one lime.
                half pv = i.skyPatch.a;
                albedo *= lerp(lerp(half3(0.82h, 0.84h, 0.98h), half3(1.08h, 0.96h, 0.90h), pv), half3(1.0h, 1.0h, 1.0h), white);      // narrow since build 3748: the light end made cream-colored crowns
                if (_CFlat > 0.5h)
                {
                    // Crown gaps (B1984, build 3756): the core was URP Lit in its own shade and showed between the leaves
                    // as hard-edged black holes. It is drawn as leaves in light shade: leaf-sized dabs inside leaf masses.
                    // Its color was picked near black for the old light, so it is lifted to about 0.6 of the leaves' own.
                    half dab = 0.45h * Dabs(i.positionWS * 4.5) + 0.55h * Dabs(i.positionWS * 13.0);
                    albedo *= dab < 0.40h ? 1.3h : dab < 0.50h ? 2.4h : dab < 0.60h ? 3.2h : 3.8h;
                }
                // The mesh normals are the rounded normals of each leaf mass, the same on both faces of a card.
                // The solid core of a crown is lit evenly as leaf shade (its own facets would show otherwise).
                half3 N = normalize(lerp(normalize(i.normalWS), half3(0.0h, 1.0h, 0.0h), _CFlat));
                float3 V = normalize(_WorldSpaceCameraPos - i.positionWS);

                float4 shadowCoord = TransformWorldToShadowCoord(i.positionWS);
                Light sun = GetMainLight(shadowCoord, i.positionWS, half4(1, 1, 1, 1));
                half ndl = dot(N, sun.direction);
                half wrap = saturate((ndl + _CWrap) / (1.0h + _CWrap));
                half shade = lerp(lerp(1.0h, sun.shadowAttenuation, _CShadowSoft), 0.22h, _CFlat);     // the core: a little sun gets in, its own shadow never shows

                half up = saturate(N.y * 0.5h + 0.5h);
                half3 tint = lerp(_CShadeTint.rgb, _CTopTint.rgb, up * up * (3.0h - 2.0h * up));
                tint = lerp(tint, half3(1.0h, 1.02h, 1.06h), white);
                half3 ambient = i.skyPatch.rgb;
                half3 lit = albedo * tint * (sun.color * (wrap * shade) + ambient);

                // Sun shining through the leaves toward the eye.
                half through = pow(saturate(dot(V, -sun.direction)), 3.0h) * saturate(0.6h - ndl * 0.6h) * (1.0h - _CFlat);
                lit += albedo * half3(1.0h, 1.05h, 0.55h) * sun.color * (through * _CGlow * shade * (1.0h - white));

                // Crown tops seen from above (a lookout tower, the air, a hilltop): a real canopy's sunlit top is
                // bright and warm, about two thirds as light as the grass round it. Lit only by the wrap and the sky
                // probe, the tops came out at a third of the grass, so forests read as dark stickers from the air.
                // The lift grows with how far up the leaves face and how far down you look, so crowns seen from the
                // ground keep their shade (B1984; coordinator's reading of build 3743's air stills).
                // Build 3748's stills: a steep look down lifted the crowns, but a level look from high up (a ridge, a
                // tower) left woods and pine forests dark, so being well above the leaves counts as much as looking
                // down at them. From the ground neither holds, and the crowns keep their shade.
                half high = saturate((_WorldSpaceCameraPos.y - i.positionWS.y - 6.0) / 40.0);
                half seen = max(saturate(V.y * 1.6h - 0.1h), high);
                // from 0.3: the crowns' sides too, so a wood's edge is no dark rim on the grass
                half fromAbove = seen * smoothstep(0.3h, 1.0h, up) * (1.0h - _CFlat) * _LiftScale;
                lit *= 1.0h + _CTopLift * fromAbove * lerp(0.6h, 1.0h, shade);
                lit *= lerp(half3(1.0h, 1.0h, 1.0h), half3(1.04h, 1.0h, 0.86h), fromAbove * (1.0h - white));
                // Looked down on, a gap between the leaves is the dark inside of the crown: the core shone through there as
                // mint and bright yellow splashes (build 3765, season-overlook-summer and -fall).
                lit *= 1.0h - 0.5h * seen * _CFlat;

                // Leaves in full sun (build 3765): with the whole brightness range in the picture they came out neon, lime in
                // summer and pure orange in fall. A real leaf has a waxy gray shine in the sun and never gets that light:
                // the brighter it is the more it is held back, and a tenth of its color goes to a warm gray. Shade barely changes.
                half bright = dot(lit, half3(0.2126h, 0.7152h, 0.0722h));
                // The same color in shade too: the first stills in true (linear) color, build 3769, drew crowns with a
                // quarter as much blue as green, lime beside the pines and pure orange in fall. Leaves have about 0.45.
                lit = lerp(bright * half3(1.05h, 1.0h, 0.8h), lit, 0.87h + 0.13h * white);
                // Snow on a pine's boughs is as white as the snow on the ground: only leaves are held back.
                half leaf = 1.0h - 0.85h * white;
                half sunny = saturate(bright * 4.0h);
                lit = lerp(lit, bright * half3(1.05h, 1.0h, 0.7h), 0.1h * sunny * leaf) / (1.0h + 0.8h * bright * leaf);

                // A pine wood from above: sunlit boughs stand out yellow-green over deep green shade. Needles and the far
                // pines' pictures are a third as light as leaves (`deep` is 1 on them, 0 on leaves), and lit like the
                // leaves they came out near black: build 3748's forests read as rows of dark cutouts (B1984).
                half dark = saturate(2.0h - dot(albedo, half3(0.2126h, 0.7152h, 0.0722h)) * 30.0h) * (1.0h - _CFlat), deep = dark * high;     // not on a crown's core: its darkest gaps would turn the lightest
                // A far tree's picture already holds its own light and shade, so the sun's side counts less there.
                half even = lerp(0.9h, 0.45h, saturate(_LiftScale * 2.0h - 1.0h));
                lit *= lerp(half3(1.0h, 1.0h, 1.0h), half3(4.6h, 3.3h, 2.3h), deep * lerp(wrap * shade, 1.0h, even));
                // From the ground too, by half as much and in their own green: build 3769's quarry had pines at (17, 29, 14)
                // beside leafy trees at (50, 73, 21). Spruce is darker than birch, but not black.
                lit *= lerp(half3(1.0h, 1.0h, 1.0h), half3(2.1h, 1.95h, 1.9h), dark * (1.0h - high) * _CNeedle);

                // By moonlight (its light is bluer than red; no other is) an eye sees hardly any color: crowns stood leaf green and
                // near black over gray, lighter grass (B2415, build 3770, season-yard-summer-night).
                half moon = saturate((sun.color.b - sun.color.r) * 8.0h);
                lit = lerp(lit, dot(lit, half3(0.2126h, 0.7152h, 0.0722h)) * half3(0.90h, 1.0h, 1.15h), 0.45h * moon) * (1.0h + 0.7h * moon);

                lit = MixFog(lit, i.fogFactor);
                return half4(lit, share);
            }
            ENDHLSL
        }

        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode" = "ShadowCaster" }
            Cull [_Cull]
            ZWrite On
            ZTest LEqual
            ColorMask 0

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW

            float3 _LightDirection;
            float3 _LightPosition;

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input, o);
                float3 positionWS = PuffedWS(input.positionOS.xyz, input.normalOS);
                float3 normalWS = TransformObjectToWorldNormal(input.normalOS);
            #if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
                float3 lightDirectionWS = normalize(_LightPosition - positionWS);
            #else
                float3 lightDirectionWS = _LightDirection;
            #endif
                float4 positionCS = TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, lightDirectionWS));
            #if UNITY_REVERSED_Z
                positionCS.z = min(positionCS.z, UNITY_NEAR_CLIP_VALUE);
            #else
                positionCS.z = max(positionCS.z, UNITY_NEAR_CLIP_VALUE);
            #endif
                o.positionCS = positionCS;
                o.uv = TRANSFORM_TEX(input.uv, _BaseMap);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(i);
                LeafSample(i.uv);
                return 0;
            }
            ENDHLSL
        }

        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode" = "DepthOnly" }
            Cull [_Cull]
            ZWrite On
            ColorMask R

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 positionWS : TEXCOORD1;
                float3 fromEye : TEXCOORD2;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input, o);
                o.positionWS = PuffedWS(input.positionOS.xyz, input.normalOS);
                o.positionCS = TransformWorldToHClip(o.positionWS);
                o.fromEye = o.positionWS - _WorldSpaceCameraPos;
                o.uv = TRANSFORM_TEX(input.uv, _BaseMap);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(i);
                ViewCut(i.positionWS, i.positionCS);
                EdgeOn(i.fromEye, i.uv);
                LeafSample(i.uv);
                return i.positionCS.z;
            }
            ENDHLSL
        }
    }
    FallBack Off
}
