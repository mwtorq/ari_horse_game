// Which way the ground faces, worked out from the land's own heights (B1984, build 3765). The ground's shaders read it
// from a picture Unity makes of each terrain's slopes, and in the build's stills that picture comes back as one plain
// color: every meadow and hill within 220 m took the sun as if it faced one way, so no slope was lighter or darker than
// the next, and every test for "level ground" failed (the clumps past the last tuft, the light shared with the tufts).
// The corner heights are read anyway; four more of them give the slope, passed to the pixels as the corner's normal.
// Where Unity's picture is good it is still used, since it holds more detail than the corners do.
// Include after TerrainLitInput.hlsl and before anything that uses it.
#ifndef WORLD_GROUND_NORMAL_INCLUDED
#define WORLD_GROUND_NORMAL_INCLUDED

#ifdef ENABLE_TERRAIN_PERPIXEL_NORMAL

// For the vertex stage: uv is the terrain's own, 0 to 1 across the tile.
float3 WorldCornerNormal(float2 uv)
{
    int2 at = int2(uv / _TerrainHeightmapRecipSize.zw + 0.5);
    int2 last = int2(1.0 / _TerrainHeightmapRecipSize.xy - 0.5);
    int2 low = max(at - 1, int2(0, 0)), high = min(at + 1, last);
    float west = UnpackHeightmap(_TerrainHeightmapTexture.Load(int3(low.x, at.y, 0)));
    float east = UnpackHeightmap(_TerrainHeightmapTexture.Load(int3(high.x, at.y, 0)));
    float south = UnpackHeightmap(_TerrainHeightmapTexture.Load(int3(at.x, low.y, 0)));
    float north = UnpackHeightmap(_TerrainHeightmapTexture.Load(int3(at.x, high.y, 0)));
    float2 run = float2(max(high - low, int2(1, 1))) * _TerrainHeightmapScale.xz;
    return normalize(float3((west - east) * _TerrainHeightmapScale.y / run.x, 1.0, (south - north) * _TerrainHeightmapScale.y / run.y));
}

// For the pixel stage: the slope to light by, from the corners' normal and the terrain's own coordinates.
half3 WorldGroundNormal(float2 uv, half3 corner)
{
    corner = normalize(corner);
    float2 at = (uv / _TerrainHeightmapRecipSize.zw + 0.5f) * _TerrainHeightmapRecipSize.xy;
    half3 raw = SAMPLE_TEXTURE2D(_TerrainNormalmapTexture, sampler_TerrainNormalmapTexture, at).rgb * 2.0h - 1.0h;
    // A plain picture (black, gray or white) has three equal parts, and a real slope's length is near 1 and points up.
    half len = length(raw);
    half3 seen = raw / max(len, 0.001h);
    half good = step(0.8h, len) * step(len, 1.25h) * step(0.02h, seen.y) * step(0.5h, dot(seen, corner));
    return good > 0.5h ? seen : corner;
}

// The light's normal with the layers' small relief on it.
half3 WorldGroundNormal(float2 uv, half3 corner, half3 normalTS)
{
    half3 n = TransformObjectToWorldNormal(WorldGroundNormal(uv, corner));
    half3 t = cross(half3(GetObjectToWorldMatrix()._13_23_33), n);
    return normalize(half3(TransformTangentToWorld(normalTS, half3x3(-t, cross(n, t), n))));
}

#endif
#endif
