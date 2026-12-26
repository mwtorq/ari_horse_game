"""How the feet are tipped through the player's jog and run, written to unity/Assets/Ranch/Scripts/RunFeet.cs.

Unity's Humanoid import bends the right foot of these clips up at the ankle, so the player landed on a heel. The game sets
both feet from this table instead (Ranch.WalkFigure.Tip). Run it again whenever the _Run or _RunFast clips are rebuilt:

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
    first = max(first, 1)       # frame 0 is the rest pose
    pitch = lambda foot, ball: np.degrees(np.arcsin((ball - foot).normalized().z))
    feet = []
    for t in 'lr':
        level = pitch(*(rig.matrix_world @ rig.data.bones[b + t].head_local for b in ('foot_', 'ball_')))
        row = []
        for i in range(STEPS):
            f = first + (last - first) * i / STEPS
            bpy.context.scene.frame_set(int(f), subframe=f - int(f))
            row.append(pitch(*(rig.matrix_world @ rig.pose.bones[b + t].head for b in ('foot_', 'ball_'))) - level)
        feet.append(row)
    return feet


rows = []
for who in 'FM':
    for clip in ('Run', 'RunFast'):
        for side, row in zip(('left', 'right'), tips(f'{folder}/MH_{who}_{clip}.fbx')):
            rows.append('            { ' + ', '.join(f'{v:.0f}' for v in row) + f' }},      // MH_{who}_{clip}, {side}')
open(out, 'w').write(f'''namespace Ranch
{{
    /// <summary>Written by unity/Tools/people/run_feet.py from the player's jog and run clips; do not edit by hand.</summary>
    static class RunFeet
    {{
        const int Steps = {STEPS};

        /// <summary>Degrees the toes are tipped up (+) or down (-) from a level foot, at even steps through one cycle.</summary>
        static readonly sbyte[,] Tips =
        {{
{chr(10).join(rows)}
        }};

        /// <summary>The tip of one foot at this point of the cycle, 0 to 1.</summary>
        public static float Tip(bool girl, bool run, bool left, float cycle)
        {{
            int row = (girl ? 0 : 4) + (run ? 2 : 0) + (left ? 0 : 1);
            float at = UnityEngine.Mathf.Repeat(cycle, 1f) * Steps;
            int i = (int)at;
            return UnityEngine.Mathf.Lerp(Tips[row, i % Steps], Tips[row, (i + 1) % Steps], at - i);
        }}
    }}
}}
''')
print('RESULT', out)
