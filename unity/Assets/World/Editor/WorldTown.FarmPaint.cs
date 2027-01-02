using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Each of the big farms has its own paint (B1984): all six stood with the player's own white house, green shutters and red barn.
    /// The boards, their joints and their wear stay the same; only the paint on them changes. The ranch's own house and barn keep theirs.
    /// </summary>
    public static partial class WorldTown
    {
        /// <summary>Siding, shutters, barn and the barn's trim for the farms in the order they stand in the world data: Heather's, Arianna's,
        /// Liz's, Willow's, Maxenne's and Alexis'. White leaves the paint as it is.</summary>
        static readonly (Color siding, Color shutters, Color barn, Color barnTrim)[] FarmPaints =
        {
            (Color.white, Color.white, Color.white, Color.white),                                                         // white, green shutters, red barn
            (C(1f, 0.90f, 0.66f), Color.white, C(1.26f, 1.34f, 1.38f), C(0.24f, 0.40f, 0.27f)),                           // butter yellow, green shutters, white barn with green trim
            (C(0.60f, 0.70f, 0.78f), C(1.26f, 1.34f, 1.38f), Color.white, Color.white),                                   // slate blue, white shutters, red barn
            (C(0.72f, 0.78f, 0.64f), C(0.42f, 0.30f, 0.22f), C(0.78f, 0.66f, 0.55f), Color.white),                        // sage, brown shutters, a barn of oiled boards
            (C(0.62f, 0.25f, 0.20f), C(0.24f, 0.25f, 0.27f), C(1.22f, 1.28f, 1.26f), C(0.52f, 0.17f, 0.14f)),             // brick red, black shutters, cream barn with red trim
            (C(0.82f, 0.83f, 0.82f), C(0.25f, 0.34f, 0.50f), C(0.36f, 0.49f, 0.40f), Color.white),                        // pale gray, navy shutters, green barn
        };
        const string BoardPaint = "Assets/Ranch/Art/Textures/planks_white_diff.jpg";      // the same boards as the red barn's, in a pale paint that takes any color

        static void PaintFarm(Transform building, Prop p, Prop[] props)
        {
            var homes = props.Where(q => q.m == "ranch:House").ToArray();
            int farm = -1;
            float best = 90f * 90f;
            for (int i = 0; i < homes.Length; i++)
            {
                float d = (homes[i].x - p.x) * (homes[i].x - p.x) + (homes[i].z - p.z) * (homes[i].z - p.z);
                if (d < best) { best = d; farm = i; }
            }
            if (farm <= 0) return;
            var (siding, shutters, barn, barnTrim) = FarmPaints[farm % FarmPaints.Length];
            foreach (var r in building.GetComponentsInChildren<Renderer>(true))
            {
                var mats = r.sharedMaterials;
                bool any = false;
                for (int i = 0; i < mats.Length; i++)
                {
                    if (mats[i] == null) continue;
                    Color tint = mats[i].name == "house_siding" ? siding : mats[i].name == "shutter_green" ? shutters : mats[i].name == "barn_red" ? barn : mats[i].name == "trim_white" && p.m == "ranch:Barn" ? barnTrim : Color.white;
                    if (tint == Color.white) continue;
                    mats[i] = Painted(mats[i], farm % FarmPaints.Length, tint);
                    any = true;
                }
                if (any) r.sharedMaterials = mats;
            }
        }

        static Material Painted(Material from, int farm, Color tint)
        {
            string key = $"{from.name}_farm{farm}";
            if (Mats.TryGetValue(key, out var m) && m != null) return m;
            m = new Material(from) { name = key };
            m.SetColor("_BaseColor", tint);
            if (from.name == "barn_red")
            {
                var boards = AssetDatabase.LoadAssetAtPath<Texture2D>(BoardPaint);
                if (boards != null) m.SetTexture("_BaseMap", boards);
                else { Debug.LogWarning("[World] farm paint: the pale boards are missing, the barn stays red"); m.SetColor("_BaseColor", Color.white); }
            }
            AssetDatabase.CreateAsset(m, $"{Gen}/Materials/{m.name}.mat");
            return Mats[key] = m;
        }
    }
}
