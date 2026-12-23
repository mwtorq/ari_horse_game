// Drawn style (B449): under the sea, sunlight through the waves draws a moving net of bright lines (caustics)
// on everything that faces up. Style.StyleLook sets _StyleUnder to 1 while the camera is under the sea.
#ifndef STYLE_UNDER_INCLUDED
#define STYLE_UNDER_INCLUDED

half _StyleUnder;

half StyleCaustic(float3 positionWS, half3 normalWS)
{
    if (_StyleUnder < 0.01h) return 0.0h;
    float t = _Time.y;
    float2 q = positionWS.xz * 0.42 + float2(t * 0.11, t * 0.07);
    q += 0.8 * float2(sin(q.y * 1.2 + t * 0.9), cos(q.x * 1.1 - t * 0.8));
    q += 0.8 * float2(sin(q.y * 1.2 + 1.9 - t * 0.7), cos(q.x * 1.1 + 2.3 + t * 0.6));
    half a = abs(sin(q.x * 1.4) + sin(q.y * 1.4));
    half lines = pow(saturate(1.0h - a * 0.9h), 4.0h);
    half up = saturate(normalWS.y * 0.75h + 0.3h);                  // tops catch the most, walls a little
    return _StyleUnder * lines * up;
}

#endif
