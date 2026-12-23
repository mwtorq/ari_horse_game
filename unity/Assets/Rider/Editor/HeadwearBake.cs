using System.IO;
using UnityEditor;
using UnityEditor.Build;
using UnityEditor.Build.Reporting;
using UnityEngine;

namespace Rider.EditorTools
{
    /// <summary>
    /// Before each player build, presses every rider hairstyle down under each kind of hat (Rider.Headwear's
    /// hug shapes) and saves the meshes to Rider/Resources/HeadwearHair, because the rider meshes are not
    /// readable on a device; also the breeches tucked into tall boots (Rider.TallBoots). Generated, git-ignored;
    /// the game loads only the one in use.
    /// </summary>
    public class HeadwearBake : IPreprocessBuildWithReport
    {
        public int callbackOrder => 0;
        const string Dir = "Assets/Rider/Resources/" + Headwear.HairResources;
        const string TuckDir = "Assets/Rider/Resources/" + TallBoots.Resources;

        public void OnPreprocessBuild(BuildReport report) => Bake();

        [MenuItem("A Horse Chapter/Bake hair under hats")]
        public static void Bake()
        {
            // Winter track prints (B436): a saved material keeps its transparent shader variant in the build.
            const string printPath = "Assets/Rider/Resources/" + SnowTracks.MaterialResource + ".mat";
            var print = SnowTracks.MakeMaterial();
            if (print != null)
            {
                var mask = print.GetTexture("_BaseMap");
                AssetDatabase.DeleteAsset(printPath);
                AssetDatabase.CreateAsset(print, printPath);
                if (mask != null) AssetDatabase.AddObjectToAsset(mask, printPath);
            }
            Directory.CreateDirectory(Dir);
            int made = 0;
            foreach (var model in new[] { "Rider_F", "Rider_M" })
            {
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"Assets/People/Prefabs/{model}.prefab");
                if (prefab == null) { Debug.LogWarning("[Headwear] no prefab " + model); continue; }
                SkinnedMeshRenderer pants = null, shaft = null;
                foreach (var r in prefab.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                {
                    if (r.name == TallBoots.Pants) pants = r;
                    else if (r.name == TallBoots.Shaft) shaft = r;
                }
                if (pants != null && shaft != null)
                {
                    string tag = model == "Rider_M" ? "M" : "F";
                    Directory.CreateDirectory(TuckDir);
                    var english = TallBoots.EnglishShaft(shaft, shaft.sharedMesh, tag, TallBoots.ShaftKey(tag));
                    foreach (var m in new[] {
                        TallBoots.Tuck(pants, pants.sharedMesh, shaft, shaft.sharedMesh, TallBoots.Key(pants.sharedMesh.name, tag), 0.01f),
                        english,
                        english != null ? TallBoots.Tuck(pants, pants.sharedMesh, shaft, english, TallBoots.Key(pants.sharedMesh.name, tag, true), 0.008f) : null })
                    {
                        if (m == null) continue;
                        string tp = $"{TuckDir}/{m.name}.asset";
                        AssetDatabase.DeleteAsset(tp);
                        AssetDatabase.CreateAsset(m, tp);
                        made++;
                    }
                }
                foreach (var hair in Headwear.HairOf(prefab))
                    foreach (var kind in new[] { "helmet", "western" })
                    {
                        var m = Headwear.SquashedHair(prefab, hair, hair.sharedMesh, kind);
                        if (m == null) continue;
                        string path = $"{Dir}/{m.name}.asset";
                        AssetDatabase.DeleteAsset(path);
                        AssetDatabase.CreateAsset(m, path);
                        made++;
                    }
            }
            AssetDatabase.SaveAssets();
            Debug.Log($"[Headwear] baked {made} hair meshes for hats and tucked breeches");
        }
    }
}
