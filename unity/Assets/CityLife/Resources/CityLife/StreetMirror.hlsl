// What a shiny thing in a city street mirrors: the two rows of buildings, worked out where the mirrored ray meets them, so they stay
// in their place as the car or the camera moves (B2502). The streets lie on one 74 m grid, with the buildings 13 m from their
// middles. Used by CityLife/CarPaint and CityLife/WetStreet.
#ifndef CITY_STREET_MIRROR
#define CITY_STREET_MIRROR

float Toss(float2 k) { return frac(sin(dot(k, float2(12.9898, 78.233))) * 43758.5453); }

// Where the ray r from p meets the buildings: how far along the street and how high over the road (foot is the road's height).
// Gives the height of the roof there, 0 where a side street opens; with blur 1 (rough wet stone) neither shows an edge.
float StreetWall(float3 r, float3 p, float foot, half blur, out float along, out float up, out float house, out float side)
{
    const float2 mid = float2(2599.0, 3461.0);              // where two streets cross
    float2 q = (frac((p.xz - mid) / 74.0 + 0.5) - 0.5) * 74.0;
    // On a street that runs north and south, or in a crossing and looking out of it that way.
    float2 out_ = (13.0 - q * sign(r.xz)) / max(abs(r.xz), 0.001);
    bool north = abs(q.x) < 13.0 && (abs(q.y) >= 13.0 || out_.y < out_.x);
    float across = north ? q.x : q.y;
    float2 d = north ? r.xz : r.zx;
    side = d.x < 0.0 ? -1.0 : 1.0;
    float t = clamp((side * 13.0 - across) / (side * max(abs(d.x), 0.01)), 0.0, 400.0);
    along = (north ? p.z - mid.y : p.x - mid.x) + d.y * t;
    // Into a side street: on to the wall it meets there.
    float into = (frac(along / 74.0 + 0.5) - 0.5) * 74.0;
    if (abs(into) < 13.0)
    {
        float on = d.y < 0.0 ? -1.0 : 1.0;
        t = clamp(t + (on * 13.0 - into) / (on * max(abs(d.y), 0.01)), 0.0, 400.0);
        along = (north ? p.x - mid.x : p.z - mid.y) + d.x * t;
        side = on * 2.0;
    }
    up = p.y - foot + r.y * t;
    house = floor(along / 12.3333);
    float open = abs(frac(along / 74.0 + 0.5) - 0.5) * 74.0;
    return lerp(17.0 + 30.0 * Toss(float2(house, side * 5.0 + 1.0)), 30.0, blur) * lerp(step(13.0, open), smoothstep(6.0, 20.0, open), blur);
}

// After dark: the lit windows and shops of that wall, and the wall itself in the light of the street lamps. Windows finer than a pixel turn into their average; soft blurs them along the
// street and up and down, in shares of a window's place. With blur 1 all runs together and the shops' light is drawn out.
half3 LitWall(float along, float up, float house, float side, half2 soft, half blur)
{
    float2 cell = float2(along / 3.0833, (up - 4.4) / 3.5), id = floor(cell), f = abs(cell - id - 0.5);
    float2 wide = max(fwidth(float2(along / 3.0833, up / 3.5)) * 1.5, 0.02) + soft * 2.0;
    float2 pane = smoothstep(0.0, 1.0, saturate((float2(0.27, 0.30) - f) / wide + 0.5));
    half fine = saturate(max(wide.x, wide.y) * 1.5 - 0.5);
    half kind = lerp(step(0.5, Toss(float2(house, side * 3.0))), 0.5h, blur);
    fine = max(fine, blur);
    half3 glow = lerp(half3(0.24h, 0.14h, 0.06h), half3(0.20h, 0.20h, 0.175h), kind);
    half rooms = lerp(step(0.52, Toss(id + side * 17.0)) * pane.x * pane.y, 0.16h, fine) * smoothstep(-0.05, 0.05, cell.y);
    half shops = smoothstep(0.4, 0.8, up) * smoothstep(3.7, 3.3, up) * lerp(saturate((0.43 - abs(frac(along / 6.1667) - 0.5)) / max(wide.x * 0.5, 0.02) + 0.5), 0.86h, fine);
    shops = lerp(shops, 0.45h * exp(-up * 0.16), blur);
    return (glow * rooms + half3(0.20h, 0.115h, 0.055h) * shops + half3(0.060h, 0.048h, 0.034h) * exp(-max(up, 0.0) * 0.09) + 0.005h) * smoothstep(-0.1, 0.1, up);
}

half3 LitStreet(float3 r, float3 p, float foot, half2 soft)
{
    float along, up, house, side, top = StreetWall(r, p, foot, 0.0h, along, up, house, side);
    return LitWall(along, up, house, side, soft, 0.0h) * step(up, top);
}

// By day: the same houses, each in its own brick or stone, with dark panes that catch a little of the sky and shop fronts at the
// foot (B2548). light is what falls on the walls, sky what shows over the roofs and where a side street opens.
half3 DayStreet(float3 r, float3 p, float foot, half2 soft, half3 light, half3 sky)
{
    float along, up, house, side, top = StreetWall(r, p, foot, 0.0h, along, up, house, side);
    float pick = Toss(float2(house, side * 7.0 + 2.0));
    half3 wall = lerp(half3(0.27h, 0.145h, 0.10h), half3(0.45h, 0.39h, 0.30h), step(0.4, pick)) * (half)(0.8 + 0.4 * frac(pick * 9.0));
    float2 cell = float2(along / 3.0833, (up - 4.4) / 3.5), f = abs(cell - floor(cell) - 0.5);
    float2 wide = max(fwidth(float2(along / 3.0833, up / 3.5)) * 1.5, 0.02) + soft * 2.0;
    float2 pane = smoothstep(0.0, 1.0, saturate((float2(0.27, 0.30) - f) / wide + 0.5));
    half fine = saturate(max(wide.x, wide.y) * 1.5 - 0.5), storefronts = smoothstep(4.3, 3.9, up);
    half rooms = lerp(pane.x * pane.y, 0.32h, fine);
    half shops = smoothstep(0.4, 0.8, up) * smoothstep(3.7, 3.3, up) * lerp(saturate((0.43 - abs(frac(along / 6.1667) - 0.5)) / max(wide.x * 0.5, 0.02) + 0.5), 0.86h, fine);
    half3 seen = lerp(wall * light, 0.04h * light + 0.10h * sky, lerp(rooms, shops, storefronts));
    float edge = max(fwidth(up), 0.1) + soft.y * 12.0;
    return lerp(seen, sky, smoothstep(-edge, edge, up - top));
}

#endif
