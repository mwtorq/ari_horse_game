// The rooms behind the city's painted windows after dark (B2116). The towers' and apartment houses' windows are part of a wall
// picture (city_facade_*.jpg, Tools/world/build_town_art.py facade_textures), so at night every one of them stayed black. This
// works out which window a point of the wall is in, picks whether somebody is home, and looks into a simple lit room
// behind the pane: back wall, sides, ceiling and floor, with curtains or a blind in some.
// Plain math only, so the preview page can run the same lines (no textures, no Unity names).

float RoomHash(float3 p)
{
    p = frac(p * float3(0.1031, 0.1030, 0.0973));
    p += dot(p, p.yzx + float3(33.33, 33.33, 33.33));
    return frac((p.x + p.y) * p.z);
}

// wall: bays across and floors up, a whole number at each edge. win: window width and height as a part of the bay, gap above it,
// and the number of bars. ray: the line of sight, x across the wall the way the bays count, y up, z into the room.
// seed: the building. share: how many windows are lit. office: 0 homes, 1 offices. px: size of a pixel in bays. wide: bays to a
// story's height, so people and shelves keep their shape in a narrow bay (B2406).
float3 RoomLight(float2 wall, float4 win, float3 ray, float seed, float share, float office, float2 px, float wide)
{
    float2 cell = floor(wall);
    float2 at = wall - cell;                                            // 0 to 1 across the bay, 0 to 1 up the floor
    float2 lo = float2(0.5 - win.x * 0.5, 1.0 - win.z - win.y), hi = float2(0.5 + win.x * 0.5, 1.0 - win.z);
    float2 soft = max(px, float2(0.002, 0.002));
    float2 in2 = saturate((at - lo) / soft + 0.5) * saturate((hi - at) / soft + 0.5);
    float pane = in2.x * in2.y;
    float h = RoomHash(float3(cell.x + 17.0, cell.y + 5.0, seed));
    float floorOn = RoomHash(float3(3.0, cell.y + 41.0, seed + 7.0));   // in an office a floor works late together
    float want = share * lerp(1.0, floorOn * floorOn * 3.0, office);
    float lit = step(h, want);
    float tiny = saturate((max(px.x, px.y) - 0.25) / 0.5);               // too small to tell apart: the average, so nothing sparkles
    lit = lerp(lit, saturate(share), tiny);

    float h2 = RoomHash(float3(cell.x + 91.0, cell.y + 23.0, seed + 3.0));
    float h3 = RoomHash(float3(cell.x + 7.0, cell.y + 67.0, seed + 11.0));
    float u = (at.x - lo.x) / max(win.x, 0.01), v = (at.y - lo.y) / max(win.y, 0.01);      // 0 to 1 in the pane

    // the room: one bay wide, one floor high, and deep enough to have a back wall
    float deep = 1.1 + 0.9 * h3;
    float3 r = float3(abs(ray.x) < 0.001 ? 0.001 : ray.x, abs(ray.y) < 0.001 ? 0.001 : ray.y, max(ray.z, 0.02));
    float tx = ((r.x > 0.0 ? 1.0 : 0.0) - at.x) / r.x, ty = ((r.y > 0.0 ? 0.94 : 0.02) - at.y) / r.y, tz = deep / r.z;
    float t = min(tx, min(ty, tz));
    float3 hit = float3(at, 0.0) + r * t;
    float3 lamp = float3(0.3 + 0.4 * h2, 0.82, deep * 0.5);
    float3 off = hit - lamp;
    float fall = 1.0 / (0.55 + 2.4 * dot(off, off));
    float3 paint = lerp(float3(0.92, 0.80, 0.62), float3(0.74, 0.76, 0.70), h3);
    paint = lerp(paint, float3(0.80, 0.82, 0.80), office * 0.8);
    float3 room;
    if (t == tz)
    {
        room = paint * 0.95;                                            // the back wall, with a picture or a door, and furniture
        float door = step(abs(hit.x - 0.15 - 0.7 * h2), 0.11) * step(hit.y, 0.66);
        room *= 1.0 - 0.45 * door;
        float art = step(abs(hit.x - 0.85 + 0.7 * h2), 0.10) * step(abs(hit.y - 0.58), 0.075);
        room = lerp(room, float3(0.30, 0.26, 0.22), art);
        float low = step(hit.y, 0.24 + 0.10 * h) * step(abs(hit.x - 0.5 - 0.3 * (h2 - 0.5)), 0.30);
        room *= 1.0 - 0.62 * low;
    }
    else if (t == ty) room = r.y > 0.0 ? float3(0.95, 0.93, 0.88) : float3(0.30, 0.21, 0.14);
    else room = paint * 0.72;
    // in some offices a wall of shelves with files and binders, no two alike (B2406: near by, the walls were blank cards)
    float2 slot = float2((t == tz ? hit.x * wide : hit.z + 7.0 * step(0.5, hit.x)) * 15.0 + 3.0, hit.y * 10.0);
    float file = RoomHash(float3(floor(slot.x), floor(slot.y) + 9.0, cell.x + cell.y * 3.0 + seed));
    float shelf = (t == ty ? 0.0 : 1.0) * office * step(0.55, h2) * step(0.24, hit.y) * step(hit.y, 0.70) * (t == tz ? step(abs(hit.x - 0.5), 0.40) : step(0.3, hit.z) * step(hit.z, 1.3));
    float3 book = lerp(float3(0.58, 0.52, 0.44), float3(0.36, 0.40, 0.44), frac(file * 7.0)) * (0.50 + 0.65 * file);
    book = lerp(book, float3(0.46, 0.24, 0.18), step(0.90, frac(file * 13.0)));
    float full = step(frac(slot.y), 0.52 + 0.26 * frac(file * 5.0)) * step(0.10, frac(slot.x)) * step(0.14, file);
    book = lerp(lerp(float3(0.20, 0.17, 0.14), book, full), float3(0.33, 0.29, 0.25), saturate(px.y * 12.0));       // far off, their average
    room = lerp(room, book, shelf);
    float3 warm = lerp(float3(1.0, 0.70, 0.42), float3(1.0, 0.87, 0.68), h2);
    warm = lerp(warm, float3(0.62, 0.76, 1.0), step(0.93, RoomHash(float3(cell.x + 53.0, cell.y + 31.0, seed + 5.0))));     // only the television on
    // office tubes: from a soft white to a cool one, floor by floor (they were all the same greenish white, B2339)
    float3 tube = lerp(float3(1.0, 0.90, 0.74), float3(0.90, 0.97, 1.0), floorOn);
    float3 tone = lerp(warm, tube, office * (0.70 + 0.30 * h3));
    float3 glow = room * tone * (fall * 1.15 + 0.10);
    // ceiling lights in rows in an office
    if (office > 0.5 && t == ty && r.y > 0.0) glow += tone * step(abs(frac(hit.z * 2.2) - 0.5), 0.13) * step(abs(hit.x - 0.5), 0.32) * 1.2;

    // somebody standing a step in from the window in a few of them, dark against the lit room (B2406)
    float2 who = at + r.xy * (0.22 / r.z) - float2(0.28 + 0.44 * h, 0.02);
    who = float2(who.x * wide * 3.4, who.y * 3.4);                       // meters from where they stand
    float tall = who.y / (0.94 + 0.10 * h3);                            // 1.64 to 1.81 m
    float turned = 0.03 * sin(h * 40.0);
    float girth = tall < 0.88 ? 0.135 + 0.02 * tall : lerp(0.155, 0.215, smoothstep(0.88, 1.36, tall)) * sqrt(saturate((1.50 - tall) / 0.13));
    float body = smoothstep(0.02, -0.02, abs(who.x) - max(girth, 0.05 * step(tall, 1.58)));
    body = max(body, smoothstep(0.02, -0.02, length((float2(who.x - turned, tall - 1.62)) * float2(1.2, 0.92)) - 0.105));
    body *= step(tall, 1.76);
    float3 dress = float3(0.16, 0.15, 0.17) * (0.6 + h3);
    float near = 1.0 - tiny;
    glow = lerp(glow, dress * tone, body * near * step(0.91, RoomHash(float3(cell.x + 71.0, cell.y + 13.0, seed + 23.0))));

    // curtains at the sides in some homes, a blind part of the way down in others; both glow softly from behind
    float cloth = step(0.38, h3) * (1.0 - office);
    float side = smoothstep(0.30, 0.34, abs(u - 0.5) + 0.02 * sin(v * 9.0 + h * 20.0));
    float fold = 0.72 + 0.28 * sin(u * 70.0 + 2.0 * sin(v * 4.0));
    glow = lerp(glow, tone * float3(0.78, 0.60, 0.42) * (0.55 * fold), cloth * side);
    float drop = step(h2, lerp(0.35, 0.16, office)) * (0.25 + 1.6 * h2);                    // how far the blind is down
    float slat = 0.82 + 0.18 * sin(v * win.y * 260.0);
    // the lamp behind it shows through as a soft bright patch, and its hem is a dark line (B2406: it was one even white card)
    float2 from = float2((u - lamp.x) * 1.3, (v - 0.80) * 1.5);
    slat *= 0.42 + 0.95 * exp(-2.6 * dot(from, from));
    float hem = lerp(1.0, 0.45, step(abs(v - (1.0 - drop) - 0.012), 0.012) * near);
    glow = lerp(glow, tone * float3(0.80, 0.72, 0.58) * (0.72 * hem * lerp(slat, 0.66, saturate(px.y * 14.0))), step(1.0 - drop, v) * step(0.01, drop));

    // the bars between the panes
    float n = win.w + 1.0;
    float bar = abs(frac(u * n + 0.5) - 0.5) / n * win.x;
    float bars = win.w > 0.5 ? saturate((bar - 0.011) / soft.x + 0.5) : 1.0;
    float power = 0.62 + 0.75 * RoomHash(float3(cell.x + 29.0, cell.y + 13.0, seed + 19.0));
    // The colors above are screen values. The game draws in true color, where they came out pale and flat, every lit room the
    // same white card; to the power 2.2 they look as they were painted (B2339). Coverage stays as it is: it is an average.
    return pow(max(glow * power, float3(0.0, 0.0, 0.0)), float3(2.2, 2.2, 2.2)) * (pane * bars * lit);
}

// The lit hall behind the big panes at the foot of a glass wall, two floors high (B2466). Every pane there was cut into single
// offices, some lit and some dark, a checkerboard in one window. Now it is one room: stone on the back wall washed by lamps from
// above, lift doors, a desk, a row of columns, rows of ceiling lamps and a polished floor that mirrors them.
// wall: meters along the wall and up from the building's foot. ray: the line of sight, x along the wall, y up, z into the hall.
// px: size of a pixel in meters. awake: how late it is, the part of the other windows that are lit.
float3 HallLight(float2 wall, float3 ray, float seed, float2 px, float awake)
{
    float h = RoomHash(float3(seed, 3.0, 11.0)), h2 = RoomHash(float3(seed, 29.0, 5.0));
    float3 r = float3(ray.x, abs(ray.y) < 0.001 ? 0.001 : ray.y, max(ray.z, 0.02));
    float top = 6.55, foot = 0.3, deep = 7.0 + 3.0 * h;
    float ty = ((r.y > 0.0 ? top : foot) - wall.y) / r.y, tz = deep / r.z;
    float blur = saturate(max(px.x, px.y) * 2.5);                                     // far off: the averages, so nothing sparkles
    float3 stone = lerp(float3(0.80, 0.72, 0.60), float3(0.74, 0.74, 0.72), h2);
    float3 tone = lerp(float3(1.0, 0.80, 0.56), float3(1.0, 0.91, 0.76), h);
    float3 glow;
    if (tz < ty)
    {
        float2 p = float2(wall.x + r.x * tz, wall.y + r.y * tz);
        float bay = floor(p.x / 5.1), x = p.x - bay * 5.1 - 2.55;                    // what stands along the back wall, every 5.1 m
        float pick = RoomHash(float3(bay, seed, 7.0));
        float2 slab = float2(p.x / 1.7, p.y / 1.25);
        float vein = RoomHash(float3(floor(slab.x), floor(slab.y), seed));
        float2 joint = abs(frac(slab) - 0.5);
        glow = stone * (0.88 + 0.16 * vein) * (1.0 - 0.25 * (1.0 - blur) * step(0.492, max(joint.x, joint.y)));
        float wash = frac(p.x / 1.7) - 0.5, down = max(top - p.y, 0.05);            // each lamp's own arch of light on the stone
        float arch = exp(-wash * wash * 9.0 / (0.25 + 0.30 * down)) * saturate(down * 1.6);
        glow *= 0.42 + 0.62 * lerp(arch, 0.72, blur) * exp(-0.16 * down);
        float lift = step(abs(abs(x) - 1.05), 0.62) * step(p.y, 2.75) * step(0.45, pick);      // two lifts side by side
        float leaf = abs(abs(x) - 1.05);
        float3 bronze = float3(0.44, 0.33, 0.20) * (0.70 + 0.25 * cos(leaf * 9.0)) * (leaf < 0.012 ? 0.4 : 1.0);
        glow = lerp(glow, bronze, lift * step(leaf, 0.55) * step(p.y, 2.65));
        glow = lerp(glow, float3(0.22, 0.17, 0.12), lift * (1.0 - step(leaf, 0.55) * step(p.y, 2.65)));
        glow = lerp(glow, float3(1.0, 0.80, 0.50), step(0.45, pick) * step(abs(abs(x) - 1.05), 0.14) * step(abs(p.y - 2.95), 0.05));
        float art = step(pick, 0.45) * step(abs(x), 1.5) * step(abs(p.y - 3.0), 0.95);         // or a large picture
        float3 canvas = lerp(float3(0.42, 0.24, 0.16), float3(0.24, 0.34, 0.40), frac(pick * 9.0)) * (0.75 + 0.35 * sin(p.x * 2.3 + 1.7 * sin(p.y * 2.9 + pick * 30.0)));
        glow = lerp(glow, canvas, art * step(abs(x), 1.43) * step(abs(p.y - 3.0), 0.88));
        glow = lerp(glow, float3(0.16, 0.12, 0.08), art * (1.0 - step(abs(x), 1.43) * step(abs(p.y - 3.0), 0.88)));
    }
    else
    {
        float2 p = float2(wall.x + r.x * ty, r.z * ty);                              // on the ceiling, or its lamps in the floor
        if (r.y > 0.0)
        {
            float2 q = frac(float2(p.x / 1.7, p.y / 1.7)) - 0.5;
            float lamp = smoothstep(0.13, 0.09, length(q));
            glow = float3(0.52, 0.48, 0.42) + tone * lerp(lamp * 0.9 + 0.20 * exp(-length(q) * 7.0), 0.10, blur);
        }
        else
        {
            float2 tile = abs(frac(p / 1.2) - 0.5);
            glow = stone * 0.50 * (1.0 - 0.18 * (1.0 - blur) * step(0.488, max(tile.x, tile.y)));
            float2 m = float2(p.x + r.x / -r.y * (top - foot), p.y + r.z / -r.y * (top - foot));
            float2 q = frac(m / 1.7) - 0.5;
            glow += tone * step(m.y, deep) * lerp(0.30 * exp(-dot(q, q) * 22.0), 0.06, blur);
        }
    }
    float t = min(ty, tz);
    // the reception desk, and a row of round columns 2.6 m in
    float td = (deep - 2.0) / r.z;
    float2 d = float2(wall.x + r.x * td, wall.y + r.y * td);
    float dx = d.x - 15.3 * (floor(d.x / 15.3) + 0.5);
    if (td < t && abs(dx) < 2.1 && d.y < foot + 1.12)
    {
        glow = d.y > foot + 1.05 ? float3(0.78, 0.74, 0.66) : float3(0.33, 0.24, 0.16) * (0.78 + 0.22 * step(0.06, frac(dx * 1.6)));
        t = td;
    }
    float tc = 2.6 / r.z;
    float2 c = float2(wall.x + r.x * tc, wall.y + r.y * tc);
    float cx = (c.x / 5.1 - floor(c.x / 5.1) - 0.5) * 5.1 / 0.34;
    if (tc < t && abs(cx) < 1.0) glow = stone * (0.34 + 0.46 * sqrt(1.0 - cx * cx)) * (1.0 - 0.3 * step(c.y, foot + 0.25));
    glow *= tone * lerp(0.62, 0.98, saturate(awake * 3.0));                          // dimmed in the small hours, never off
    // the panes' thin bars, every 1.7 m, and one across at the upper floor
    float2 bar = float2(abs(frac(wall.x / 1.7 + 0.5) - 0.5) * 1.7, abs(wall.y - 3.4));
    float2 soft = max(px, float2(0.004, 0.004));
    float bars = saturate((bar.x - 0.035) / soft.x + 0.5) * saturate((bar.y - 0.045) / soft.y + 0.5);
    return pow(max(glow, float3(0.0, 0.0, 0.0)), float3(2.2, 2.2, 2.2)) * bars;
}
