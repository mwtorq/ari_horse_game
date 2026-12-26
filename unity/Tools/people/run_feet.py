"""How the feet are tipped through the player's walk, jog and run, written to unity/Assets/Ranch/Scripts/RunFeet.cs.

Unity gives each clip file an avatar of its own whose feet rest at the wrong angle (by 30 to 170 degrees, build 3229),
so a foot came down on its heel with the toes in the air. The game sets
both feet from this table instead (Ranch.WalkFigure.Tip). Run it again whenever the _Walk, _Run or _RunFast clips are rebuilt:

    python3 -I unity/Tools/people/run_feet.py unity/Assets/People/Art/Animations unity/Assets/Ranch/Scripts/RunFeet.cs
"""
import sys
import numpy as np
import bpy

folder, out = sys.argv[1:3]
STEPS = 24


def tips(path):
    """Degrees the toes are over (+) or under (-) where they are in a level foot, left and right, over one cycle."""
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.fbx(filepath=path)
    rig = next(o for o in bpy.data.objects if o.type == 'ARMATURE')
    first, last = rig.animation_data.action.frame_range
    if 'Run' in path: first += 1        # these files start with one frame of the rest pose (mocap_run.py)
    pitch = lambda foot, ball: np.degrees(np.arcsin((ball - foot).normalized().z))
    feet = []
    for t in 'lr':
        level = pitch(*(rig.matrix_world @ rig.data.bones[b + t].head_local for b in ('foot_', 'ball_')))
        row, high = [], []
        for i in range(STEPS):
            f = first + (last - first) * i / STEPS
            bpy.context.scene.frame_set(int(f), subframe=f - int(f))
            foot, ball = (rig.matrix_world @ rig.pose.bones[b + t].head for b in ('foot_', 'ball_'))
            row.append(pitch(foot, ball) - level); high.append(ball.z)
        if 'Walk' in path:      # the walks were fitted to other boots: what the foot has while it stands is level
            stands = np.median([v for v, z in zip(row, high) if z < min(high) + 0.012])
            row = [v - stands for v in row]
        feet.append(row)
    return feet


rows = []
for who in 'FM':
    for clip in ('Walk', 'Run', 'RunFast'):
        for side, row in zip(('left', 'right'), tips(f'{folder}/MH_{who}_{clip}.fbx')):
            rows.append('            { ' + ', '.join(f'{v:.0f}' for v in row) + f' }},      // MH_{who}_{clip}, {side}')
open(out, 'w').write(f'''namespace Ranch
{{
    /// <summary>Written by unity/Tools/people/run_feet.py from the player's walk, jog and run clips; do not edit by hand.</summary>
    static class RunFeet
    {{
        const int Steps = {STEPS};

        /// <summary>Degrees the toes are tipped up (+) or down (-) from a level foot, at even steps through one cycle.</summary>
        static readonly sbyte[,] Tips =
        {{
{chr(10).join(rows)}
        }};

        /// <summary>The tip of one foot at this point of the cycle, 0 to 1. Gait 0 is the walk, 1 the jog, 2 the run.</summary>
        public static float Tip(bool girl, int gait, bool left, float cycle)
        {{
            int row = (girl ? 0 : 6) + gait * 2 + (left ? 0 : 1);
            float at = UnityEngine.Mathf.Repeat(cycle, 1f) * Steps;
            int i = (int)at;
            return UnityEngine.Mathf.Lerp(Tips[row, i % Steps], Tips[row, (i + 1) % Steps], at - i);
        }}
    }}
}}
''')
print('RESULT', out)
