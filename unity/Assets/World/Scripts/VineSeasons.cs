using UnityEngine;

namespace World
{
    /// <summary>
    /// Ridge Vineyard through the year (B1685): small bright leaves in spring, full green rows with dark bunches in
    /// summer, gold and rust leaves with the last bunches in fall, and bare trunks and wires in winter. Works on the
    /// three materials the vine rows and the farm shop's arbor share (World/Editor/WorldTown puts them here). Runs in the
    /// player and, for the CI stills, in the editor, where Restore() puts the saved materials back.
    /// </summary>
    public class VineSeasons : MonoBehaviour
    {
        public Material leaf, core, grape;
        public Material coreFar;              // the middle of the rows' far copies, as light as the leaves it stands for
        public Material fallen;               // fallen leaves in the alleys: there only in fall
        public Texture2D fallLeaf;
        public Material grapeLeaf, bunch;     // the vine rows' own lobed leaves and hanging bunches (B2452); `leaf` is the creepers and bushes
        public Texture2D grapeFall;
        public Material bloom;                // the lavender field and the roses at the row ends (B2560): in flower in summer,
        public Texture2D bloomGreen, bloomBare;   // clipped and green in spring and fall, gray and bare in winter

        static readonly int BaseMap = Shader.PropertyToID("_BaseMap");
        static readonly int BaseColor = Shader.PropertyToID("_BaseColor");
        static readonly int Cutoff = Shader.PropertyToID("_Cutoff");
        const float Hidden = 1.1f;              // over any alpha: every pixel is clipped

        bool kept;
        Texture leafMap, grapeMap, bloomMap;
        Color grapeColor, leafColor, coreColor, coreFarColor;
        float leafCut, grapeCut, bunchCut, wanted;
        int shown = -1;
        float checkAt;

        void Update()
        {
            if (Time.unscaledTime < checkAt || leaf == null) return;
            checkAt = Time.unscaledTime + 2f;
            int now = (int)Rider.Seasons.Now;
            // The style switch puts materials back as it found them: dress the vines again when that undid a season.
            if (now == shown && Mathf.Abs(leaf.GetFloat(Cutoff) - wanted) < 0.01f) return;
            Show(Rider.Seasons.Now);
        }

        void OnDestroy() { Restore(); }

        /// <summary>Dresses the vines for a season.</summary>
        public void Show(Rider.Seasons.Season s)
        {
            if (leaf == null || core == null || grape == null) return;
            if (!kept)
            {
                kept = true;
                leafMap = leaf.GetTexture(BaseMap);
                leafColor = leaf.GetColor(BaseColor);
                leafCut = leaf.GetFloat(Cutoff);
                coreColor = core.GetColor(BaseColor);
                if (grapeLeaf != null) { grapeMap = grapeLeaf.GetTexture(BaseMap); grapeColor = grapeLeaf.GetColor(BaseColor); grapeCut = grapeLeaf.GetFloat(Cutoff); }
                if (bloom != null) bloomMap = bloom.GetTexture(BaseMap);
                if (bunch != null) bunchCut = bunch.GetFloat(Cutoff);
                if (coreFar != null) coreFarColor = coreFar.GetColor(BaseColor);
            }
            shown = (int)s;
            bool spring = s == Rider.Seasons.Season.Spring, fall = s == Rider.Seasons.Season.Fall, winter = s == Rider.Seasons.Season.Winter;
            leaf.SetTexture(BaseMap, fall && fallLeaf != null ? fallLeaf : leafMap);
            leaf.SetColor(BaseColor, spring ? leafColor * new Color(1.14f, 1.175f, 0.95f) : fall ? Color.white : leafColor);
            wanted = winter ? Hidden : spring ? 0.7f : leafCut;                         // young leaves are smaller
            leaf.SetFloat(Cutoff, wanted);
            if (grapeLeaf != null)
            {
                grapeLeaf.SetTexture(BaseMap, fall && grapeFall != null ? grapeFall : grapeMap);
                grapeLeaf.SetColor(BaseColor, spring ? grapeColor * new Color(1.14f, 1.175f, 0.95f) : fall ? Color.white : grapeColor);
                grapeLeaf.SetFloat(Cutoff, winter ? Hidden : spring ? 0.7f : grapeCut);
            }
            if (bunch != null) bunch.SetFloat(Cutoff, spring || winter ? Hidden : bunchCut);
            if (bloom != null)
                bloom.SetTexture(BaseMap, winter && bloomBare != null ? bloomBare : (spring || fall) && bloomGreen != null ? bloomGreen : bloomMap);
            core.SetColor(BaseColor, fall ? new Color(0.27f, 0.17f, 0.05f) : coreColor);
            core.SetFloat(Cutoff, winter || spring ? Hidden : 0f);               // young vines are still thin: no dark middle
            if (coreFar != null)
            {
                coreFar.SetColor(BaseColor, fall ? new Color(0.45f, 0.29f, 0.09f) : spring ? coreFarColor * new Color(1.14f, 1.175f, 0.95f) : coreFarColor);
                coreFar.SetFloat(Cutoff, winter || spring ? Hidden : 0f);
            }
            grape.SetFloat(Cutoff, spring || winter ? Hidden : 0f);
            if (fallen != null) fallen.SetFloat(Cutoff, fall ? 0.45f : Hidden);
        }

        /// <summary>Puts the materials back as they were saved.</summary>
        public void Restore()
        {
            if (!kept) return;
            kept = false;
            shown = -1;
            if (leaf != null) { leaf.SetTexture(BaseMap, leafMap); leaf.SetColor(BaseColor, leafColor); leaf.SetFloat(Cutoff, leafCut); }
            if (grapeLeaf != null) { grapeLeaf.SetTexture(BaseMap, grapeMap); grapeLeaf.SetColor(BaseColor, grapeColor); grapeLeaf.SetFloat(Cutoff, grapeCut); }
            if (bunch != null) bunch.SetFloat(Cutoff, bunchCut);
            if (bloom != null) bloom.SetTexture(BaseMap, bloomMap);
            if (core != null) { core.SetColor(BaseColor, coreColor); core.SetFloat(Cutoff, 0f); }
            if (coreFar != null) { coreFar.SetColor(BaseColor, coreFarColor); coreFar.SetFloat(Cutoff, 0f); }
            if (grape != null) grape.SetFloat(Cutoff, 0f);
            if (fallen != null) fallen.SetFloat(Cutoff, Hidden);
        }
    }
}
