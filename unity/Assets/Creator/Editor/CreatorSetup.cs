using System.IO;
using Ranch;
using UnityEditor;
using UnityEngine;

namespace Creator.EditorTools
{
    /// <summary>
    /// Scene-build step for the character creator (B225): adds the boy rider figure next to the girl one and
    /// puts PlayerLook on the player with the starter Morgan's coats (textures from Tools/blender/coat_variants.py).
    /// Called from RanchSceneBuilder.BuildPeople once the rider figure exists.
    /// </summary>
    public static class CreatorSetup
    {
        const string ResDir = "Assets/Creator/Resources";
        const string Tex = "Assets/Ranch/Art/Textures/", MorganTex = "Assets/Breeds/Art/Textures/";

        // Same order as CreatorLook.Coats: chestnut, bay, gray, black, dun, buckskin, palomino, appaloosa, pinto,
        // brown, white (B770). All photo textures of the Paint body; the same ones the herd breeds wear.
        // (texture, coat tint, mane and tail tint). A mane tint is never exactly white, so a change back
        // always overwrites the last one.
        static readonly (string tex, Color tint, Color hair)[] Coats =
        {
            // On the Paint body since Dec 22, 2026 (B481): the same full-mane horse as the herd Morgans.
            (MorganTex + "horse_coat_morgan_paint_chestnut.jpg", Color.white, new Color(0.85f, 0.6f, 0.45f)),
            (MorganTex + "horse_coat_bay_points.jpg", Color.white, new Color(0.3f, 0.28f, 0.27f)),                       // bay: black mane and tail
            (MorganTex + "horse_coat_dapplegray.jpg", Color.white, new Color(0.9f, 0.9f, 0.88f)),
            (MorganTex + "horse_coat_morgan_paint_black.jpg", Color.white, new Color(0.22f, 0.22f, 0.22f)),
            (MorganTex + "horse_coat_dun.jpg", Color.white, new Color(0.2f, 0.17f, 0.15f)),                  // dorsal stripe, dark legs
            (MorganTex + "horse_coat_buckskin_points.jpg", Color.white, new Color(0.16f, 0.14f, 0.13f)), // black mane, tail and legs
            (Tex + "horse_coat_palomino.jpg", Color.white, new Color(0.99f, 0.97f, 0.92f)),
            (MorganTex + "horse_coat_knabstrupper_leopard.jpg", Color.white, new Color(0.85f, 0.83f, 0.8f)), // leopard spots
            (Tex + "horse_coat_diff.jpg", Color.white, new Color(0.99f, 0.98f, 0.96f)),                      // the Paint's own pinto
            (MorganTex + "horse_coat_bay_points.jpg", new Color(0.66f, 0.6f, 0.58f), new Color(0.25f, 0.24f, 0.24f)),     // brown: dark bay
            (MorganTex + "horse_coat_gray.jpg", new Color(1.08f, 1.08f, 1.06f), new Color(0.95f, 0.95f, 0.95f)), // white
        };

        public static void Install(RanchPlayer player, GameObject riderF)
        {
            if (player == null) { Debug.LogWarning("[Creator] no player"); return; }
            // The boy figure lives in Resources (git-ignored copy) and is loaded only when picked, so a game
            // with the girl does not hold both figures in memory (B233, 3 GB iPad).
            bool boy = false;
            string src = People.EditorTools.PeopleBuilder.PrefabDir + "/Rider_M.prefab";
            if (AssetDatabase.LoadAssetAtPath<GameObject>(src) != null)
            {
                if (!AssetDatabase.IsValidFolder(ResDir)) AssetDatabase.CreateFolder("Assets/Creator", "Resources");
                AssetDatabase.DeleteAsset(ResDir + "/CreatorRider_M.prefab");
                boy = AssetDatabase.CopyAsset(src, ResDir + "/CreatorRider_M.prefab");
                AssetDatabase.SaveAssets();
            }
            if (!boy) Debug.LogWarning("[Creator] Rider_M prefab missing or not copied");
            GameObject riderM = null;

            var look = player.GetComponent<PlayerLook>();
            if (look == null) look = player.gameObject.AddComponent<PlayerLook>();
            look.riderF = riderF;
            look.riderM = riderM;
            int n = Coats.Length;
            look.coatTextures = new Texture2D[n];
            look.coatTints = new Color[n];
            look.hairTints = new Color[n];
            int found = 0;
            for (int i = 0; i < n; i++)
            {
                string path = Coats[i].tex;
                look.coatTextures[i] = File.Exists(Path.GetFullPath(path)) ? AssetDatabase.LoadAssetAtPath<Texture2D>(path) : null;
                if (look.coatTextures[i] != null) found++;
                look.coatTints[i] = Coats[i].tint;
                look.hairTints[i] = Coats[i].hair;
            }
            foreach (var h in Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                if (!h.wild && h.gameObject.name == look.starterObjectName) look.starter = h;
            // The starter is a Morgan (user, Nov 10): the breeds thread's Morgan shape, on the Paint body (B481).
            // PlayerLook puts the creator's coats back at run time. Full-size holder so the rider stays full size.
            if (look.starter != null)
            {
                Vector3 keep = look.starter.transform.localScale;
                look.builds = Breeds.EditorTools.BreedSetup.StarterBuilds(look.starter, CreatorLook.Breeds);      // the six to pick from (B1313)
                if (Breeds.EditorTools.BreedSetup.Apply(look.starter, "Morgan")) look.starter.transform.localScale = keep;
            }
            Debug.Log($"[Creator] installed: boy rider in Resources {(boy ? "yes" : "no")}, coats {found}/{n}, {(look.builds != null ? look.builds.Length : 0)} starter breeds, starter {(look.starter != null ? look.starter.name : "found at run time")}");
        }
    }
}
