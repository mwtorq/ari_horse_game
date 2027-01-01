using UnityEngine;

namespace World
{
    /// <summary>
    /// The apples of Eastfield Orchard (B2220), with the picking crates and ladders: there in summer and fall, away in winter and
    /// in spring, when the trees are bare or in blossom. Built by World/Editor/WorldOrchard.cs.
    /// </summary>
    public class OrchardHarvest : MonoBehaviour
    {
        public GameObject harvest;
        float checkAt;

        void Update()
        {
            if (Time.unscaledTime < checkAt || harvest == null) return;
            checkAt = Time.unscaledTime + 3f;
            var now = Rider.Seasons.Now;
            bool ripe = now == Rider.Seasons.Season.Summer || now == Rider.Seasons.Season.Fall;
            if (harvest.activeSelf != ripe) harvest.SetActive(ripe);
        }
    }
}
