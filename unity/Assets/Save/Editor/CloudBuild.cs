using System;
using UnityEditor;
using UnityEngine;

namespace Saves.EditorTools
{
    /// <summary>
    /// Ties every build to the Unity Cloud project behind the cloud profiles (B1703), as the Services window would on a
    /// computer with the editor: the project ID in the player settings, and the settings file of Unity Player Accounts,
    /// from which Unity's package also adds the return address to the iPhone and Android apps.
    /// </summary>
    public static class CloudBuild
    {
        const string Folder = "Assets/Save/Resources", File = Folder + "/UnityPlayerAccountSettings.asset";

        public static void Configure()
        {
            var all = AssetDatabase.LoadAllAssetsAtPath("ProjectSettings/ProjectSettings.asset");
            if (all == null || all.Length == 0) throw new Exception("[Cloud] no player settings to put the project ID in");
            var player = new SerializedObject(all[0]);
            Need(player, "cloudProjectId").stringValue = UnityCloudBox.ProjectId;
            // No hardware statistics to Unity from the players' devices.
            Need(player, "submitAnalytics").boolValue = false;
            player.ApplyModifiedPropertiesWithoutUndo();

            // Unity keeps this class internal, so it is made by name.
            var settings = ScriptableObject.CreateInstance("UnityPlayerAccountSettings");
            if (settings == null) throw new Exception("[Cloud] the sign-in package has no UnityPlayerAccountSettings");
            var so = new SerializedObject(settings);
            Need(so, "clientId").stringValue = UnityCloudBox.ClientId;
            Need(so, "scopeMask").intValue = 1;             // who it is (openid), and not the email address
            so.ApplyModifiedPropertiesWithoutUndo();
            if (!AssetDatabase.IsValidFolder(Folder)) AssetDatabase.CreateFolder("Assets/Save", "Resources");
            AssetDatabase.DeleteAsset(File);
            AssetDatabase.CreateAsset(settings, File);
            AssetDatabase.SaveAssets();
            if (Application.cloudProjectId != UnityCloudBox.ProjectId)
                throw new Exception("[Cloud] the project ID did not take: \"" + Application.cloudProjectId + "\"");
            Debug.Log("[Cloud] build tied to Unity Cloud project " + Application.cloudProjectId);
        }

        static SerializedProperty Need(SerializedObject so, string name)
        {
            var p = so.FindProperty(name);
            if (p == null) throw new Exception("[Cloud] no setting called " + name);
            return p;
        }
    }
}
