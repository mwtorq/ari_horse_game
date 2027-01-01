// Drawn style (B449): under the sea, sunlight through the waves draws a moving net of bright lines (caustics)
// on everything that faces up. Style.StyleLook sets _StyleUnder to 1 while the camera is under the sea.
#ifndef STYLE_UNDER_INCLUDED
#define STYLE_UNDER_INCLUDED

half _StyleUnder;
half _StyleLDR;     // 1 on devices that draw without HDR (3 GB tier): set by Style.StyleLook

// Without HDR a color past 1 is cut off, so the drawn style's bright ground, sand and white walls burned out to
// flat white on those devices (the editor stills have HDR and a tonemap, so they never showed it). There the
// brightest part of the range is rolled off softly instead, keeping each color's hue.
half3 StyleKnee(half3 c)
{
    if (_StyleLDR < 0.5h) return c;
    half m = max(max(c.r, c.g), max(c.b, 0.0001h));
    half k = m < 0.62h ? m : 0.62h + 0.36h * (1.0h - exp(-(m - 0.62h) / 0.36h));
    return c * (k / m);
}

half StyleNet(float2 q, float t)
{
    q += 0.6 * float2(sin(q.y * 1.2 + t * 0.9), cos(q.x * 1.1 - t * 0.8));
    q += 0.6 * float2(sin(q.y * 1.2 + 1.9 - t * 0.7), cos(q.x * 1.1 + 2.3 + t * 0.6));
    half a = abs(sin(q.x * 1.4) + sin(q.y * 1.4));
    half l = saturate(1.0h - a);
    return l * l * l;
}

// B1984 (realism to 85%): the net was one layer of meter-wide white loops, which read as painted road lines on
// the sea floor. Sunlight through waves makes a fine, soft web: two layers of different size cross each other,
// about half as bright.
half StyleCaustic(float3 positionWS, half3 normalWS)
{
    if (_StyleUnder < 0.01h) return 0.0h;
    float t = _Time.y;
    half lines = StyleNet(positionWS.xz * 0.9 + float2(t * 0.11, t * 0.07), t) * 0.6h
        + StyleNet(-positionWS.zx * 1.7 + float2(t * 0.09, -t * 0.13), t) * 0.4h;
    half up = saturate(normalWS.y * 0.6h + 0.5h);                   // tops catch the most, walls and kelp about half
    return _StyleUnder * lines * up * 0.55h;
}

// Sand ripples on the sea floor: soft parallel ridges that bend with the current, lighter on their crests.
half StyleRipple(float3 positionWS)
{
    if (_StyleUnder < 0.01h || positionWS.y > -1.5) return 1.0h;
    float2 p = positionWS.xz;
    float bend = sin(p.x * 0.11 + sin(p.y * 0.07) * 2.0) * 2.2;
    float r = sin(dot(p, float2(0.82, 0.57)) * 2.1 + bend);
    return 1.0h + _StyleUnder * (0.13h * (half)r - 0.03h);
}

#endif
