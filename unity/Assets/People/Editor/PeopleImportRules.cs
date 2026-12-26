using System.IO;
using UnityEditor;
using UnityEngine;

namespace People.EditorTools
{
    /// <summary>Import settings for everything under Assets/People/Art (Tools/people output).</summary>
    public class PeopleImportRules : AssetPostprocessor
    {
        const string ArtRoot = "Assets/People/Art/";

        // Bump when these rules change so a cached Library reimports the people art.
        public override uint GetVersion() => 12;

        void OnPreprocessTexture()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var ti = (TextureImporter)assetImporter;
            string file = Path.GetFileNameWithoutExtension(assetPath);
            ti.mipmapEnabled = true;
            ti.anisoLevel = 2;
            ti.textureCompression = TextureImporterCompression.Compressed;
            // Memory caps: the whole cast loads with the one scene, and 2048 maps closed the app
            // at launch on iPad (build 50459208362). Color 1024, normal 512, small face parts 512.
            ti.maxTextureSize = SmallPart(file) ? 512 : 1024;
            ti.ignoreMipmapLimit = IsRiderColor(assetPath);
            if (file.EndsWith("_nor"))
            {
                ti.textureType = TextureImporterType.NormalMap;
                ti.maxTextureSize = 512;
                return;
            }
            if (file.EndsWith("_flow"))
            {
                // Strand directions, roots and locks for Hair.shader: plain numbers, not color, and alpha is data too.
                ti.sRGBTexture = false;
                ti.alphaSource = TextureImporterAlphaSource.FromInput;
                ti.alphaIsTransparency = false;
                ti.maxTextureSize = 256;
                return;
            }
            if (assetPath.EndsWith(".png"))
            {
                ti.alphaSource = TextureImporterAlphaSource.FromInput;
                ti.alphaIsTransparency = true;
                // Brows and lashes are alpha-cut hair strokes: keep their coverage in the smaller mips, or at a few
                // metres only the densest strokes pass the cut and the brows read as thin drawn lines (B642).
                // Rocketbox hair cards (RB_*_opacity) too: without it the hair thins to loose wisps a few metres away.
                // The townsfolk's hair (strand-cut ends, B1450) too, at its 0.4 cutoff.
                if (file.Contains("Eyebrow") || file.Contains("Eyelash") || IsRbHair(file) || IsStrandHair(file))
                {
                    ti.mipMapsPreserveCoverage = true;
                    ti.alphaTestReferenceValue = IsRbHair(file) || IsStrandHair(file) ? 0.4f : 0.3f;   // the cutoff each material uses
                }
            }
            if (file.StartsWith("Print_")) ti.wrapMode = TextureWrapMode.Clamp;
        }

        /// <summary>The player's own skin, hair and clothes colors (B1152): always on screen, so the low-memory texture
        /// limit leaves them alone (it turned the plaid shirt into a smear). They still stream, so clothes nobody
        /// wears stay small in memory.</summary>
        public static bool IsRiderColor(string path)
        {
            string file = Path.GetFileNameWithoutExtension(path);
            return path.StartsWith(ArtRoot) && file.EndsWith("_col") && (file.StartsWith("RiderF_") || file.StartsWith("RiderM_"));
        }

        /// <summary>The townsfolk's MakeHuman hair (Tools/people/hair_strands.py): Cast_Hair_* and Name_Hair_col.</summary>
        public static bool IsTownHair(string file) => file.StartsWith("Cast_Hair_") || file == "Town_HairCards_col" || (file.EndsWith("_Hair_col") && !file.StartsWith("Rider"));

        /// <summary>Hair lit by Hair.shader: the townsfolk's and merfolk's, and the rider's (RiderF_Hair_*, RiderM_Hair_*).</summary>
        public static bool IsStrandHair(string file) => IsTownHair(file) || (file.StartsWith("Rider") && file.Contains("_Hair_") && file.EndsWith("_col"));

        static bool IsRbHair(string file) => file.StartsWith("RB_") && file.EndsWith("_opacity_col") && !file.Contains("glasses");

        static bool SmallPart(string file) =>
            file.Contains("Eyebrow") || file.Contains("Eyelash") || file.Contains("_Eyes") || file.Contains("Teeth") || file.Contains("Tongue");

        void OnPreprocessModel()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var mi = (ModelImporter)assetImporter;
            string file = Path.GetFileNameWithoutExtension(assetPath);
            mi.importCameras = false;
            mi.importLights = false;
            // Riders carry the seven Face_* expression shapes (B305, driven by the opening story); merfolk a smile and closed eyes (MerFace).
            mi.importBlendShapes = file.StartsWith("Rider_") || file.StartsWith("Mer_");
            mi.isReadable = false;
            mi.materialImportMode = ModelImporterMaterialImportMode.ImportViaMaterialDescription;
            mi.materialLocation = ModelImporterMaterialLocation.InPrefab;
            // Merfolk have a tail instead of legs, so no Humanoid avatar: Generic, with their own Idle and Swim clips.
            bool mer = file.StartsWith("Mer_");
            mi.animationType = mer ? ModelImporterAnimationType.Generic : ModelImporterAnimationType.Human;
            mi.avatarSetup = ModelImporterAvatarSetup.CreateFromThisModel;
            bool hasClips = mer || file.StartsWith("Rider_") || file.StartsWith("Townsfolk_") || assetPath.Contains("/Animations/") || assetPath.Contains("/Before/");
            mi.importAnimation = hasClips;
            mi.resampleCurves = true;
            mi.animationCompression = ModelImporterAnimationCompression.Optimal;
        }

        void OnPreprocessAnimation()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var mi = (ModelImporter)assetImporter;
            var clips = mi.defaultClipAnimations;
            string file = Path.GetFileNameWithoutExtension(assetPath);
            // The walk clips carry their forward travel on the root. Baking it into the pose made people stride ahead
            // and snap back every cycle; left as root motion it is dropped (applyRootMotion is off) and PersonWander moves them.
            bool travels = file.Contains("_Walk") || file.Contains("_Run");   // _Walk, _Walk2 (stroll), _Walk3 (brisk), the player's _Run and _RunFast
            bool sit = file.EndsWith("_Sit");                 // the first five seconds of a longer clip: its ends are blended to loop
            bool feet = assetPath.Contains("/Animations/");   // the shared MH_/RB_ idle, walk and talk clips
            // Art/Before/ holds the Dec 19 clips with the Dec 19 settings, only for the before/after stills (PeopleShots).
            foreach (var c in clips)
            {
                // Blender takes arrive as "Rider|Rider|Idle"; keep the last part
                int bar = c.name.LastIndexOf('|');
                if (bar >= 0) c.name = c.name.Substring(bar + 1);
                c.loopTime = true;
                c.loopPose = sit;
                c.lockRootRotation = true;
                c.lockRootHeightY = true;
                c.lockRootPositionXZ = !travels;
                c.keepOriginalOrientation = true;
                // Root height from the feet, not the clip's original hips height: retargeted onto people with other
                // leg lengths, the hips-based height pushed feet into the ground (user, Dec 20). Rider clips keep the
                // original height (the seated pose has no feet on the ground).
                // The player's jog and run start in the air, and the height from the feet then sank every footfall
                // (B1623): they keep their own height, and WalkFigure lifts a foot that would still go under.
                bool own = !feet || file.Contains("_Run");
                c.keepOriginalPositionY = own;
                c.heightFromFeet = !own;
                // Every MH_ and RB_ clip file starts with one frame of the rest pose, which Unity makes the clip's avatar from (B1623, B1641;
                // Tools/people/rest_first.py). The clip itself starts after it.
                if (feet) c.firstFrame += 1f;
                c.keepOriginalPositionXZ = true;
            }
            mi.clipAnimations = clips;
        }

        // The Blender FBX exporter bakes every shape key's value into every clip. Left in, the rider's Idle and
        // RideSit would hold all faces at 0 every frame and override a script that sets them.
        void OnPostprocessAnimation(GameObject root, AnimationClip clip)
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            foreach (var b in AnimationUtility.GetCurveBindings(clip))
                if (b.propertyName.StartsWith("blendShape.")) AnimationUtility.SetEditorCurve(clip, b, null);
        }
    }
}
