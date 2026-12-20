using Ranch;
using UnityEngine;

namespace Rider
{
    /// <summary>
    /// Rider stamina on foot (backlog B77): running drains it, walking and standing bring it back. There is no
    /// separate human energy. When it runs out you can still walk (and swim), but you cannot run until you
    /// have got some breath back. A trail snack halves the drain while it lasts. A small bar shows above the
    /// bottom-left corner while it is not full. Seasons adds this to the player.
    /// </summary>
    public class RiderStamina : MonoBehaviour
    {
        /// <summary>Seconds of flat-out running from full, and seconds to refill standing still or walking.</summary>
        public float runSeconds = 30f, restSeconds = 14f, walkRefillSeconds = 30f;
        /// <summary>Below this you are winded: no running until stamina is back up to <see cref="recoverAt"/>.</summary>
        public float recoverAt = 0.35f;

        public static RiderStamina Instance { get; private set; }
        public float Stamina { get; private set; } = 1f;
        public bool Winded { get; private set; }

        RanchPlayer player;
        CharacterController body;
        float baseRun = -1f, shown = 1f, noteUntil;
        GUIStyle label;

        void Awake() { Instance = this; }
        void OnDestroy() { if (Instance == this) Instance = null; if (player != null && baseRun > 0f) player.runSpeed = baseRun; }

        void Start()
        {
            player = GetComponent<RanchPlayer>();
            body = GetComponent<CharacterController>();
            if (player != null) baseRun = player.runSpeed;
        }

        void Update()
        {
            if (player == null || body == null || baseRun <= 0f) return;
            float dt = Time.deltaTime;
            if (player.Riding) { Refill(dt / restSeconds); Apply(); return; }
            Vector3 v = body.velocity;
            v.y = 0f;
            float pace = v.magnitude;
            float walk = player.walkSpeed * (Time.time < RanchWallet.BoostUntil ? 1.2f : 1f);   // a trail snack speeds the walk too
            bool running = !player.Swimming && pace > walk * 1.12f;
            if (running)
            {
                // Harder the faster you go: full speed drains in runSeconds.
                float effort = Mathf.InverseLerp(walk, baseRun, pace);
                float drain = dt / runSeconds * Mathf.Lerp(0.4f, 1f, effort);
                if (Time.time < RanchWallet.BoostUntil) drain *= 0.5f;
                Stamina = Mathf.Max(0f, Stamina - drain);
                if (Stamina <= 0f && !Winded) { Winded = true; noteUntil = Time.time + 3f; }
            }
            else Refill(dt / (pace > 0.3f ? walkRefillSeconds : restSeconds));
            if (Winded && Stamina >= recoverAt) Winded = false;
            Apply();
        }

        void Refill(float amount) => Stamina = Mathf.Min(1f, Stamina + amount);

        void Apply()
        {
            // Winded: a walk that just tops out at a brisk walk. Near empty the run eases off on its own.
            float top = Winded ? player.walkSpeed * 1.05f : Mathf.Lerp(player.walkSpeed * 1.6f, baseRun, Mathf.InverseLerp(0f, 0.25f, Stamina));
            player.runSpeed = Mathf.MoveTowards(player.runSpeed, top, Time.deltaTime * 6f);
        }

        void OnGUI()
        {
            if (RanchMap.IsOpen || player == null || player.Riding) return;
            shown = Mathf.MoveTowards(shown, Stamina >= 0.999f ? 0f : 1f, Time.deltaTime * 2f);
            if (shown <= 0.01f && Time.time >= noteUntil) return;
            if (label == null) label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold };
            float h = Mathf.Max(30f, Screen.height * 0.075f);
            label.fontSize = Mathf.Max(12, Screen.height / 40);
            var bar = new Rect(h * 0.5f, Screen.height - h * 3.35f, h * 4.2f, h * 0.22f);
            GUI.color = new Color(0f, 0f, 0f, 0.45f * shown);
            GUI.DrawTexture(new Rect(bar.x - 2f, bar.y - 2f, bar.width + 4f, bar.height + 4f), Texture2D.whiteTexture);
            Color fill = Winded ? new Color(0.86f, 0.33f, 0.24f) : Stamina < 0.25f ? new Color(0.93f, 0.66f, 0.28f) : new Color(0.55f, 0.8f, 0.42f);
            fill.a = 0.95f * shown;
            GUI.color = fill;
            GUI.DrawTexture(new Rect(bar.x, bar.y, bar.width * Stamina, bar.height), Texture2D.whiteTexture);
            string text = Winded ? "Out of breath: walk for a bit" : "Stamina";
            GUI.color = new Color(0f, 0f, 0f, 0.6f * Mathf.Max(shown, Time.time < noteUntil ? 1f : 0f));
            GUI.Label(new Rect(bar.x + 1.5f, bar.y - h * 0.62f + 1.5f, h * 7f, h * 0.6f), text, label);
            GUI.color = new Color(1f, 1f, 1f, Mathf.Max(shown, Time.time < noteUntil ? 1f : 0f));
            GUI.Label(new Rect(bar.x, bar.y - h * 0.62f, h * 7f, h * 0.6f), text, label);
            GUI.color = Color.white;
        }
    }
}
