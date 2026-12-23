using System.IO;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Last step before the iOS build (B540): every world land piece ("World Tile ...") gives up its TerrainData
    /// reference. The data moves into Resources/WorldTiles, the piece gets a RanchTileData naming it and is left
    /// switched off, so the game starts with no far land in memory and RanchMemory loads only what is near.
    /// Runs after all stills, which need the land in place.
    /// </summary>
    public static class RanchTileStream
    {
        const string Folder = "Assets/Resources/WorldTiles";

        public static void Prepare(string scenePath)
        {
            EditorSceneManager.OpenScene(scenePath, OpenSceneMode.Single);
            if (!AssetDatabase.IsValidFolder("Assets/Resources")) AssetDatabase.CreateFolder("Assets", "Resources");
            if (!AssetDatabase.IsValidFolder(Folder)) AssetDatabase.CreateFolder("Assets/Resources", "WorldTiles");
            int moved = 0, kept = 0;
            foreach (var t in Object.FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (t == null || !t.name.StartsWith("World Tile")) continue;
                var td = t.terrainData;
                if (td == null) continue;
                string path = AssetDatabase.GetAssetPath(td);
                if (string.IsNullOrEmpty(path)) { kept++; continue; }
                string name = Path.GetFileNameWithoutExtension(path);
                string to = Folder + "/" + name + ".asset";
                if (path != to)
                {
                    string err = AssetDatabase.MoveAsset(path, to);
                    if (!string.IsNullOrEmpty(err)) { Debug.LogWarning("[Ranch] land piece not moved: " + path + ": " + err); kept++; continue; }
                }
                var tile = t.GetComponent<Ranch.RanchTileData>() ?? t.gameObject.AddComponent<Ranch.RanchTileData>();
                tile.resource = "WorldTiles/" + name;
                tile.size = td.size;
                var col = t.GetComponent<TerrainCollider>();
                if (col != null) col.terrainData = null;
                t.terrainData = null;
                t.gameObject.SetActive(false);
                EditorUtility.SetDirty(t.gameObject);
                moved++;
            }
            AssetDatabase.SaveAssets();
            var scene = EditorSceneManager.GetActiveScene();
            EditorSceneManager.MarkSceneDirty(scene);
            EditorSceneManager.SaveScene(scene);
            Debug.Log($"[Ranch] streamed land: {moved} pieces load near the player only, {kept} stay in the scene");
        }
    }
}
