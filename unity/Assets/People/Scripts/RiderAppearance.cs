using System;
using System.Collections.Generic;
using UnityEngine;

namespace People
{
    [Serializable] public class OutfitOption { public string category, id, material; public string[] meshes, materialOn; }
    [Serializable] public class BodyPiece { public string name; public string[] hiders; }
    [Serializable] public class ConditionalHide { public string mesh; public string[] by; }
    [Serializable] public class NamedMaterial { public string id; public Material material; }
    [Serializable] public class NamedColor { public string id; public Color color; }

    /// <summary>
    /// Player look: shirt, pants, shoes, hair, hair colour and skin from the onboarding options
    /// (docs/build-handoff.md section 2). Every option is a child mesh of the rider model; this turns the
    /// worn ones on, hides skin that clothes cover, and sets the materials. Everything is unlocked.
    /// </summary>
    public class RiderAppearance : MonoBehaviour
    {
        public string shirt = "redPlaid", pants = "westernJeans", shoes = "longWesternBoots";
        public string hair = "ponytail", hairColor = "brown", skin = "white";

        [HideInInspector] public OutfitOption[] options = new OutfitOption[0];
        [HideInInspector] public BodyPiece[] bodyPieces = new BodyPiece[0];
        [HideInInspector] public ConditionalHide[] conditionalHide = new ConditionalHide[0];
        [HideInInspector] public NamedMaterial[] materials = new NamedMaterial[0];
        [HideInInspector] public NamedMaterial[] skins = new NamedMaterial[0];
        [HideInInspector] public NamedColor[] hairColors = new NamedColor[0];

        static readonly int BaseColor = Shader.PropertyToID("_BaseColor");
        Dictionary<string, Renderer> parts;
        MaterialPropertyBlock block;

        void Awake() => Apply();
        void OnValidate() { if (Application.isPlaying) Apply(); }

        /// <summary>The ids available for "shirt", "pants", "shoes" or "hair".</summary>
        public List<string> Choices(string category)
        {
            var list = new List<string>();
            foreach (var o in options) if (o.category == category) list.Add(o.id);
            return list;
        }

        public void Set(string category, string id)
        {
            switch (category)
            {
                case "shirt": shirt = id; break;
                case "pants": pants = id; break;
                case "shoes": shoes = id; break;
                case "hair": hair = id; break;
                case "hairColor": hairColor = id; break;
                case "skin": skin = id; break;
            }
            Apply();
        }

        void Index()
        {
            parts = new Dictionary<string, Renderer>();
            foreach (var r in GetComponentsInChildren<Renderer>(true))
                if (!parts.ContainsKey(r.gameObject.name)) parts[r.gameObject.name] = r;
        }

        Material Mat(string id)
        {
            foreach (var m in materials) if (m.id == id) return m.material;
            return null;
        }

        public void Apply()
        {
            if (parts == null) Index();
            if (block == null) block = new MaterialPropertyBlock();
            var worn = new Dictionary<string, string>();   // mesh -> material id (null keeps its own)
            var hairMeshes = new HashSet<string>();
            foreach (var o in options)
            {
                string pick = o.category == "shirt" ? shirt : o.category == "pants" ? pants :
                              o.category == "shoes" ? shoes : o.category == "hair" ? hair : null;
                if (o.id != pick) continue;
                foreach (var mesh in o.meshes)
                {
                    worn[mesh] = Array.IndexOf(o.materialOn, mesh) >= 0 ? o.material : null;
                    if (o.category == "hair") hairMeshes.Add(mesh);
                }
            }
            foreach (var c in conditionalHide)
            {
                if (!worn.ContainsKey(c.mesh)) continue;
                foreach (var b in c.by) if (worn.ContainsKey(b)) { worn.Remove(c.mesh); break; }
            }
            // option meshes: on only when worn
            foreach (var o in options)
                foreach (var mesh in o.meshes)
                    if (parts.TryGetValue(mesh, out var r)) r.gameObject.SetActive(worn.ContainsKey(mesh));
            foreach (var kv in worn)
            {
                if (kv.Value == null || !parts.TryGetValue(kv.Key, out var r)) continue;
                var m = Mat(kv.Value);
                if (m != null) r.sharedMaterial = m;
            }
            // skin pieces: hidden when anything worn covers them
            Material skinMat = null;
            foreach (var s in skins) if (s.id == skin) skinMat = s.material;
            foreach (var p in bodyPieces)
            {
                if (!parts.TryGetValue(p.name, out var r)) continue;
                bool covered = false;
                foreach (var h in p.hiders) if (worn.ContainsKey(h)) { covered = true; break; }
                r.gameObject.SetActive(!covered);
                if (skinMat != null) r.sharedMaterial = skinMat;
            }
            // hair colour is a tint on the hair material
            Color tint = Color.white;
            foreach (var c in hairColors) if (c.id == hairColor) tint = c.color;
            foreach (var mesh in hairMeshes)
            {
                if (!parts.TryGetValue(mesh, out var r)) continue;
                r.GetPropertyBlock(block);
                block.SetColor(BaseColor, tint);
                r.SetPropertyBlock(block);
            }
        }
    }
}
