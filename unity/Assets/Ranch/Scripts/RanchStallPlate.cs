using UnityEngine;
using UnityEngine.Rendering;

namespace Ranch
{
    /// <summary>
    /// The brass name plate on the front of a stall in the ranch barn (user, Dec 26, 2026, B1759: "Put horse names on
    /// stable stalls"). It reads the name of the horse whose stall this is, whether the horse is in or out, with a young
    /// foal's name under its mother's, and the stall's number while nobody lives there. It is on the fixed part of the
    /// front, beside the gate, so it can be read with the gate open. Looked at again twice a second while you are near,
    /// so a move, a sale, a birth or a new name shows at once. The board and brass are StallPlate.fbx; the letters are
    /// made here.
    /// </summary>
    public class RanchStallPlate : MonoBehaviour
    {
        public int number = 1;

        const float ReadRange = 26f, Every = 0.5f;
        const float Wide = 0.52f;                               // room for letters between the screws, meters
        const int FontSize = 72;
        static readonly Color Ink = new Color(0.075f, 0.05f, 0.03f);

        static Material letters;
        static RanchHorse[] horses;
        static int roster = -1;

        TextMesh name1, name2;
        string shown1, shown2;
        float lookAt;

        void Start() { Refresh(); }

        void Update()
        {
            if (Time.unscaledTime < lookAt) return;
            lookAt = Time.unscaledTime + Every;
            var cam = Camera.main;
            bool near = cam != null && (cam.transform.position - transform.position).sqrMagnitude < ReadRange * ReadRange;
            if (name1 != null && name1.gameObject.activeSelf != near) name1.gameObject.SetActive(near);
            if (name2 != null && name2.gameObject.activeSelf != near) name2.gameObject.SetActive(near);
            if (near) Refresh();
        }

        void Refresh()
        {
            if (horses == null || horses.Length == 0 || horses[0] == null || roster != RanchHorse.Roster)
            {
                roster = RanchHorse.Roster;
                horses = FindObjectsByType<RanchHorse>(FindObjectsInactive.Include, FindObjectsSortMode.None);
            }
            string own = null, foal = null;
            foreach (var h in horses)
            {
                if (h == null || h.Needs == null || !h.Tamed || !h.AtRanch) continue;
                bool mine = h.StallNumber == number, young = h.StallNumber == 0 && Backlog.Breeding.MothersStall(h) == number;
                if ((!mine && !young) || Market.HorseLedger.Sold(h.gameObject.name)) continue;
                if (mine) own = h.Needs.displayName; else foal = h.Needs.displayName;
            }
            if (own == null) { own = foal; foal = null; }
            Show(own ?? "Stall " + number, foal);
        }

        /// <summary>Writes the plate: a name, and a smaller one under it (null for none). Also used by the stills.</summary>
        public void Show(string first, string second = null)
        {
            if (name1 == null) name1 = Line("Name");
            if (name2 == null) name2 = Line("Foal");
            // The font keeps its letters in one texture that it may replace as it grows.
            if (letters != null && name1.font != null) letters.mainTexture = name1.font.material.mainTexture;
            second = string.IsNullOrEmpty(second) ? "" : second;
            if (first == shown1 && second == shown2) return;
            shown1 = first;
            shown2 = second;
            bool two = second.Length > 0;
            Write(name1, first, two ? 0.082f : 0.115f, two ? 0.027f : 0f);
            Write(name2, second, 0.058f, -0.04f);
        }

        /// <summary>One line, at most this tall (the font's full height, meters) and never wider than the brass.</summary>
        static void Write(TextMesh line, string text, float tall, float up)
        {
            line.text = text;
            line.transform.localPosition = new Vector3(0f, up, 0.0275f);
            if (text.Length == 0 || line.font == null) return;
            line.font.RequestCharactersInTexture(text, FontSize);
            float wide = 0f;
            foreach (char c in text)
                if (line.font.GetCharacterInfo(c, out var info, FontSize)) wide += info.advance;
            float size = tall / FontSize;                       // meters a font pixel
            if (wide * size > Wide) size = Wide / wide;
            line.characterSize = size * 10f;                    // a TextMesh pixel is a tenth of its character size
        }

        TextMesh Line(string what)
        {
            var go = new GameObject(what);
            go.transform.SetParent(transform, false);
            go.transform.localRotation = Quaternion.Euler(0f, 180f, 0f);
            var tm = go.AddComponent<TextMesh>();
            tm.font = HorseChapter.Fonts.GameFont.Regular;
            tm.fontSize = FontSize;
            tm.anchor = TextAnchor.MiddleCenter;
            tm.alignment = TextAlignment.Center;
            tm.color = Ink;
            if (letters == null)
            {
                var shader = Resources.Load<Shader>("Ranch/PlateLetters");
                if (shader != null) letters = new Material(shader) { name = "Plate letters" };
                else if (tm.font != null) letters = tm.font.material;
            }
            var r = go.GetComponent<MeshRenderer>();
            r.sharedMaterial = letters;
            r.shadowCastingMode = ShadowCastingMode.Off;
            r.receiveShadows = false;
            return tm;
        }
    }
}
