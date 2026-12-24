// Drawn style (B449): under the sea, sunlight through the waves draws a moving net of bright lines (caustics)
// on everything that faces up. Style.StyleLook sets _StyleUnder to 1 while the camera is under the sea.
#ifndef STYLE_UNDER_INCLUDED
#define STYLE_UNDER_INCLUDED

half _StyleUnder;

half StyleCaustic(float3 positionWS, half3 normalWS)
{
    if (_StyleUnder < 0.01h) return 0.0h;
    float t = _Time.y;
    // Floors take the net from above; walls take it on their face (across and up), finer, so a thin column or a
    // dome's side shows moving lines instead of turning bright or dark all at once.
    float2 floorQ = positionWS.xz * 0.42;
    float2 wallQ = float2(positionWS.x + positionWS.z, positionWS.y * 1.6) * 0.75;
    float2 q = lerp(wallQ, floorQ, saturate(abs(normalWS.y) * 1.6h)) + float2(t * 0.11, t * 0.07);
    q += 0.8 * float2(sin(q.y * 1.2 + t * 0.9), cos(q.x * 1.1 - t * 0.8));
    q += 0.8 * float2(sin(q.y * 1.2 + 1.9 - t * 0.7), cos(q.x * 1.1 + 2.3 + t * 0.6));
    half a = abs(sin(q.x * 1.4) + sin(q.y * 1.4));
    half lines = pow(saturate(1.0h - a * 0.9h), 4.0h);
    half up = saturate(normalWS.y * 0.6h + 0.5h);                   // tops catch the most, walls and kelp about half
    return _StyleUnder * lines * up;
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
