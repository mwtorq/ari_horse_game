using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Live words painted on a board or a plate (a TextMesh). The font's own material is made for the screen and draws
    /// over everything, so the words showed through whoever stood in front of them. These use the plate letters'
    /// shader, which keeps them behind what is nearer.
    /// </summary>
    public static class SignLetters
    {
        static Material letters;

        /// <summary>Gives the words that material. Call it again now and then: the font replaces its letter texture as it grows.</summary>
        public static void Dress(TextMesh line)
        {
            if (line == null || !line.font) return;
            if (letters == null)
            {
                var shader = Resources.Load<Shader>("Ranch/PlateLetters");
                if (shader != null) letters = new Material(shader) { name = "Sign letters", hideFlags = HideFlags.DontSave };
            }
            var r = line.GetComponent<MeshRenderer>();
            if (r == null) return;
            if (letters == null) { r.sharedMaterial = line.font.material; return; }
            letters.mainTexture = line.font.material.mainTexture;
            if (r.sharedMaterial != letters) r.sharedMaterial = letters;
        }
    }
}
