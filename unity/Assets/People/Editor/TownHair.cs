using System.Collections.Generic;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace People.EditorTools
{
    /// <summary>
    /// Strand ribbons on a named townsfolk's hair (B1475; user: "Hair does not look natural now", nothing past the
    /// outline). Tools/people/hair_ribbons.py grows long flat ribbons of fine strands along the person's own hair shell,
    /// all ending inside its outline, and exports the rig and a &lt;Name&gt;_HairStrands mesh to
    /// Art/Models/TownHair_&lt;Name&gt;.fbx. At prefab build time this puts that mesh beside the shell on the person's own
    /// bones (the same game_engine rig, matched by bone name), with the M_&lt;Name&gt;_HairStrands material from
    /// people_unity.json (Town_HairRibbon_col.png tinted with the hair colour). A mesh named &lt;Name&gt;_Hair instead
    /// replaces the shell.
    /// </summary>
    public static class TownHair
    {
        public static bool Swap(GameObject go, string person, string art, Dictionary<string, Material> mats, string model)
        {
            var src = AssetDatabase.LoadAssetAtPath<GameObject>($"{art}/Models/TownHair_{person}.fbx");
            if (src == null) return false;
            SkinnedMeshRenderer donor = src.GetComponentInChildren<SkinnedMeshRenderer>(true);
            SkinnedMeshRenderer old = null;
            foreach (var smr in go.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                if (smr.name.EndsWith("_Hair")) old = smr;
            if (donor == null || donor.sharedMesh == null || old == null)
            {
                Debug.LogWarning($"[People] hair swap on {person}: missing {(donor == null ? "new hair" : "old hair")}");
                return false;
            }
            var byName = new Dictionary<string, Transform>();
            foreach (var t in go.GetComponentsInChildren<Transform>(true)) byName[t.name] = t;
            var bones = new Transform[donor.bones.Length];
            for (int i = 0; i < bones.Length; i++)
            {
                if (donor.bones[i] == null || !byName.TryGetValue(donor.bones[i].name, out bones[i]))
                {
                    Debug.LogWarning($"[People] hair swap on {person}: no bone {(donor.bones[i] ? donor.bones[i].name : "?")}");
                    return false;
                }
            }
            bool add = donor.sharedMesh.name.EndsWith("_HairStrands") || donor.name.EndsWith("_HairStrands");
            var holder = new GameObject(add ? person + "_HairStrands" : old.name);
            holder.transform.SetParent(old.transform.parent, false);
            holder.transform.localPosition = old.transform.localPosition;
            holder.transform.localRotation = old.transform.localRotation;
            holder.transform.localScale = old.transform.localScale;
            var hair = holder.AddComponent<SkinnedMeshRenderer>();
            hair.sharedMesh = donor.sharedMesh;
            hair.bones = bones;
            hair.rootBone = donor.rootBone != null && byName.TryGetValue(donor.rootBone.name, out var rb) ? rb : old.rootBone;
            hair.localBounds = donor.localBounds;
            hair.quality = old.quality;
            hair.updateWhenOffscreen = false;
            // Ribbons lie 1-3 mm over the shell: their own shadows drew dark stripes on it, so only the shell casts shadows.
            hair.shadowCastingMode = add ? ShadowCastingMode.Off : ShadowCastingMode.On;
            mats.TryGetValue(model + "|" + (donor.sharedMaterial ? donor.sharedMaterial.name : ""), out var mat);
            hair.sharedMaterial = mat != null ? mat : old.sharedMaterial;
            int before = old.sharedMesh ? old.sharedMesh.vertexCount : 0;
            if (add)
            {
                Debug.Log($"[People] hair ribbons on {person}: {donor.sharedMesh.vertexCount} vertices beside the {before}-vertex shell, material {(mat != null ? mat.name : "MISSING")}");
                return true;
            }
            Object.DestroyImmediate(old.gameObject);
            Debug.Log($"[People] hair swap on {person}: card hair {donor.sharedMesh.vertexCount} vertices in place of the {before}-vertex shell");
            return true;
        }
    }
}
