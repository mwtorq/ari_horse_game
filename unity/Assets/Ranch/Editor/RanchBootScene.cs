using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Makes the build's first scene: a camera and the loading screen that loads the world in the background (B1400).
    /// The world scene follows it in the build list, so it is build index 1.
    /// </summary>
    public static class RanchBootScene
    {
        public const string Path = "Assets/Ranch/Generated/Boot.unity";

        public static string Make()
        {
            if (!AssetDatabase.IsValidFolder("Assets/Ranch/Generated")) AssetDatabase.CreateFolder("Assets/Ranch", "Generated");
            var scene = EditorSceneManager.NewScene(NewSceneSetup.EmptyScene, NewSceneMode.Single);
            var cam = new GameObject("Boot camera").AddComponent<Camera>();
            cam.clearFlags = CameraClearFlags.SolidColor;
            cam.backgroundColor = new Color(0.11f, 0.09f, 0.07f);
            cam.cullingMask = 0;
            cam.useOcclusionCulling = false;
            new GameObject("Boot").AddComponent<RanchBootLoader>().worldIndex = 1;
            RenderSettings.skybox = null;
            RenderSettings.fog = false;
            EditorSceneManager.SaveScene(scene, Path);
            EditorSceneManager.NewScene(NewSceneSetup.EmptyScene, NewSceneMode.Single);
            Debug.Log("[Boot] loading scene saved: " + Path);
            return Path;
        }
    }
}
