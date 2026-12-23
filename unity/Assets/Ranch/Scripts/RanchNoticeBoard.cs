using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The championship notice board on the town plaza (B235). The poster's printed header comes from its
    /// texture; the lines under it (event, day and time, prize) are a small TextMesh that is refreshed every
    /// few seconds, and only drawn when the camera is close enough to read it. Walking or riding up to the
    /// board opens the full notice (RanchChampionship).
    /// </summary>
    public class RanchNoticeBoard : MonoBehaviour
    {
        public static RanchNoticeBoard Instance { get; private set; }
        public TextMesh lines;
        float refreshAt;
        MeshRenderer textRenderer;

        void Awake()
        {
            Instance = this;
            if (lines != null)
            {
                textRenderer = lines.GetComponent<MeshRenderer>();
                if (lines.font == null) lines.font = Resources.GetBuiltinResource<Font>("LegacyRuntime.ttf");
                if (lines.font != null && textRenderer != null) textRenderer.sharedMaterial = lines.font.material;
            }
        }

        /// <summary>The poster's lines: event, when, where and the first prize.</summary>
        public static string Compose()
        {
            var e = RanchChampionship.Current();
            var clock = RanchClock.Instance;
            string when = e.Open(clock != null ? clock.day : 1, clock != null ? clock.hour : 8f)
                ? "OPEN NOW until " + RanchChampionship.HourText(e.hour + RanchChampionship.OpenHours)
                : "Day " + e.day + ", " + RanchChampionship.HourText(e.hour) + " to " + RanchChampionship.HourText(e.hour + RanchChampionship.OpenHours);
            return RanchChampionship.VenueName(e.venue).ToUpperInvariant() + (e.final ? " GRAND FINAL" : "") + "\n" + when + "\nat " + RanchChampionship.VenuePlace(e.venue) + "\nPrize " + RanchChampionship.FirstPrize(e);
        }

        void OnDestroy() { if (Instance == this) Instance = null; }

        void Update()
        {
            if (lines == null || Time.time < refreshAt) return;
            refreshAt = Time.time + 2f;
            var cam = Camera.main;
            bool close = cam != null && (cam.transform.position - transform.position).sqrMagnitude < 45f * 45f;
            if (textRenderer != null) textRenderer.enabled = close;
            if (!close) return;
            string text = Compose();
            if (lines.text != text) lines.text = text;
        }
    }
}
