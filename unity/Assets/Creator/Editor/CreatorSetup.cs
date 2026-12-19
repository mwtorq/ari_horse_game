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

        // Same order as CreatorLook.Coats: bay, tan, black, brown, chestnut, white.
        // (texture, coat tint, mane and tail tint). A mane tint is never exactly white, so a change back
        // always overwrites the last one.
        static readonly (string tex, Color tint, Color hair)[] Coats =
        {
            (Tex + "akhal_coat_diff.jpg", new Color(0.9f, 0.82f, 0.78f), new Color(0.32f, 0.3f, 0.29f)),   // bay: darker, black-brown mane and tail
            (Tex + "akhal_coat_palomino.jpg", new Color(0.97f, 0.9f, 0.78f), new Color(0.99f, 0.97f, 0.92f)),
            (MorganTex + "akhal_coat_morgan_black.jpg", Color.white, new Color(0.5f, 0.5f, 0.5f)),
            (Tex + "akhal_coat_diff.jpg", new Color(0.62f, 0.56f, 0.54f), new Color(0.98f, 0.98f, 0.98f)),
            (MorganTex + "akhal_coat_morgan_chestnut.jpg", Color.white, new Color(1f, 0.8f, 0.65f)),
            (Tex + "akhal_coat_gray.jpg", new Color(1.12f, 1.12f, 1.1f), new Color(0.95f, 0.95f, 0.95f)),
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
            // The starter is a Morgan (user, Nov 10): the breeds thread's Morgan shape on the Akhal-Teke body.
            // PlayerLook puts the creator's coats back at run time. Full-size holder so the rider stays full size.
            if (look.starter != null)
            {
                Vector3 keep = look.starter.transform.localScale;
                if (Breeds.EditorTools.BreedSetup.Apply(look.starter, "Morgan")) look.starter.transform.localScale = keep;
            }
            Debug.Log($"[Creator] installed: boy rider in Resources {(boy ? "yes" : "no")}, coats {found}/{n}, starter {(look.starter != null ? look.starter.name : "found at run time")}");
        }
    }
}
