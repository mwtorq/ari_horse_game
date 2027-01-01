#ifndef WORLD_GROUND_WANDER_INCLUDED
#define WORLD_GROUND_WANDER_INCLUDED

// How far the picture under this spot is pushed aside, in meters. Slow waves that never line up; it stretches the
// picture by a third at the most, and the same push serves all layers and both passes.
float2 WorldGroundWander(float2 p)
{
    return float2(2.3 * sin(p.y * 0.071 + 1.3 * sin(p.x * 0.043)) + 1.3 * sin((p.x - p.y) * 0.113 + 1.0),
                  2.3 * sin(p.x * 0.067 + 1.3 * sin(p.y * 0.049 + 2.0)) + 1.3 * sin((p.x + p.y) * 0.101 + 2.0));
}

#endif
