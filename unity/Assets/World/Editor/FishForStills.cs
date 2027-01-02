using System;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>Puts the schools of fish (WorldFish) in the water while stills are taken in the editor, where nothing runs, and
    /// takes them out again, so the pictures show the sea as players see it (B1984).</summary>
    public sealed class FishForStills : IDisposable
    {
        readonly WorldFish[] schools;

        public FishForStills()
        {
            schools = UnityEngine.Object.FindObjectsByType<WorldFish>(FindObjectsSortMode.None);
            foreach (var s in schools) s.Still(7f);
        }

        public void Dispose()
        {
            foreach (var s in schools) if (s != null) s.StillDone();
        }
    }
}
