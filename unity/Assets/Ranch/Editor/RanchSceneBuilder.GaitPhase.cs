using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    public static partial class RanchSceneBuilder
    {
        /// <summary>Gait changes (B648). The gait clips all start on a different footfall: the Paint's walk begins with
        /// the right fore and left hind down, its trot with the other diagonal. The blend tree plays every gait at the
        /// same point of its stride, so in a change of gait the two clips were mixed with the legs half a stride apart
        /// and each leg swung through the other's place (a shuffle, a scissor of the legs) for a moment. Here each
        /// clip's hooves are sampled round its stride, and each gait is started at the point where the same feet are
        /// on the ground as in the gait below it, so a walk rolls into a trot and a trot into a canter on the feet it
        /// already stands on. Returns the cycle offsets, walk first (0).</summary>
        static float[] GaitPhases(string model, AnimationClip[] gaits)
        {
            var offsets = new float[gaits.Length];
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{Art}/Models/{model}.fbx");
            if (prefab == null) return offsets;
            var go = Object.Instantiate(prefab);
            go.hideFlags = HideFlags.HideAndDontSave;
            try
            {
                var hooves = new System.Collections.Generic.List<Transform>();
                foreach (var t in go.GetComponentsInChildren<Transform>(true))
                {
                    var p = t.parent;
                    if (p == null || p.parent == null || p.parent.parent == null) continue;
                    string n = t.name, pn = p.name;
                    if (n.IndexOf("end", System.StringComparison.OrdinalIgnoreCase) >= 0) continue;
                    bool akhal = n.IndexOf("hoof", System.StringComparison.OrdinalIgnoreCase) >= 0 &&
                                 pn.IndexOf("pastern", System.StringComparison.OrdinalIgnoreCase) >= 0;
                    bool paint = n.IndexOf("Toe", System.StringComparison.Ordinal) >= 0 &&
                                 (pn.IndexOf("Hand", System.StringComparison.Ordinal) >= 0 || pn.IndexOf("Foot", System.StringComparison.Ordinal) >= 0);
                    if (akhal || paint) hooves.Add(t);
                }
                if (hooves.Count != 4) { Debug.LogWarning($"[Ranch] gait phases: {model} has {hooves.Count} hooves, left as they are"); return offsets; }
                const int N = 48;
                var down = new bool[gaits.Length][,];
                for (int g = 0; g < gaits.Length; g++)
                {
                    var clip = gaits[g];
                    if (clip == null) continue;
                    var y = new float[4, N];
                    var low = new float[] { float.MaxValue, float.MaxValue, float.MaxValue, float.MaxValue };
                    for (int k = 0; k < N; k++)
                    {
                        clip.SampleAnimation(go, clip.length * k / N);
                        for (int f = 0; f < 4; f++) { y[f, k] = hooves[f].position.y; low[f] = Mathf.Min(low[f], y[f, k]); }
                    }
                    down[g] = new bool[4, N];
                    for (int f = 0; f < 4; f++)
                        for (int k = 0; k < N; k++) down[g][f, k] = y[f, k] < low[f] + 0.025f;
                }
                for (int g = 1; g < gaits.Length; g++)
                {
                    if (down[g] == null || down[g - 1] == null) { offsets[g] = offsets[g - 1]; continue; }
                    int best = 0, bestScore = -1, still = 0;
                    for (int o = 0; o < N; o++)
                    {
                        int score = 0;
                        for (int f = 0; f < 4; f++)
                            for (int k = 0; k < N; k++)
                                if (down[g - 1][f, k] == down[g][f, (k + o) % N]) score++;
                        if (o == 0) still = score;
                        if (score > bestScore) { bestScore = score; best = o; }
                    }
                    offsets[g] = Mathf.Repeat(offsets[g - 1] + best / (float)N, 1f);
                    Debug.Log($"[Ranch] gait phases: {model} {gaits[g].name} starts {offsets[g]:0.00} of a stride on (feet matching {bestScore}/{4 * N}, was {still})");
                }
            }
            finally { Object.DestroyImmediate(go); }
            return offsets;
        }
    }
}
