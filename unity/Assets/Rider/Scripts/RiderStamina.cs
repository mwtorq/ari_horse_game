using Ranch;
using UnityEngine;

namespace Rider
{
    /// <summary>
    /// Rider stamina on foot (backlog B77): running drains it, walking and standing bring it back. There is no
    /// separate human energy. The stick only walks (a full push is a brisk walk); the Run button, left of the
    /// action buttons, toggles a run, which is what costs breath (B271: walking used to drain it, because a long
    /// drag of the floating stick was a run). When it runs out the run stops and you walk until you have got
    /// some breath back. A trail snack halves the drain while it lasts. The bar under the Run button shows
    /// while stamina is not full. Seasons adds this to the player.
    /// </summary>
    public class RiderStamina : MonoBehaviour
    {
        /// <summary>Seconds of flat-out running from full, and seconds to refill standing still or walking.</summary>
        public float runSeconds = 120f, restSeconds = 8f, walkRefillSeconds = 15f;   // B431: "shouldn't need lots of energy to run"
        /// <summary>Below this you are winded: no running until stamina is back up to <see cref="recoverAt"/>.</summary>
        public float recoverAt = 0.2f;
        /// <summary>A full push of the stick without Run: a brisk walk, as a multiple of the walk speed.</summary>
        public float briskWalk = 1.12f;

        public static RiderStamina Instance { get; private set; }
        public float Stamina { get; private set; } = 1f;
        public bool Winded { get; private set; }
        /// <summary>The Run toggle (left Shift held in the editor).</summary>
        public bool RunOn { get; private set; }

        RanchPlayer player;
        CharacterController body;
        float baseRun = -1f, shown = 1f, noteUntil, stillFor;
        GUIStyle label, button;

        void Awake() { Instance = this; RanchPlayer.ExtraOver += Over; }
        void OnDestroy()
        {
            RanchPlayer.ExtraOver -= Over;
            if (Instance == this) Instance = null;
            if (player != null && baseRun > 0f) player.runSpeed = baseRun;
        }

        // No Run button: the person always runs at a full push of the stick (user, Dec 22, 2026: "person should
        // always run"; on foot the only fixed buttons are Menu, the three dots and Bag; B483).
        bool ShowButton => !NoEnergy && player != null && player.enabled && !player.Riding && !player.Swimming && !RanchMap.IsOpen;
        bool Over(Vector2 gui) => ShowButton && RunRect().Contains(gui);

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
            if (player.Riding || player.Swimming) RunOn = false;
            if (player.Riding) { Refill(dt / restSeconds); Apply(); return; }
            Vector3 v = body.velocity;
            v.y = 0f;
            float pace = v.magnitude;
            float walk = player.walkSpeed * (Time.time < RanchWallet.BoostUntil ? 1.2f : 1f);   // a trail snack speeds the walk too
            // Only the Run toggle runs: the stick tops out at a brisk walk, which never costs breath.
            bool shift = Input.GetKey(KeyCode.LeftShift);
            bool running = (RunOn || shift) && !player.Swimming && pace > walk * (briskWalk + 0.05f);
            // Standing still for a moment ends the run, so the next walk is a walk.
            stillFor = pace < 0.3f ? stillFor + dt : 0f;
            if (RunOn && stillFor > 1.5f) RunOn = false;
            // People use no energy (user, Dec 22, 2026; B461): running never tires, and no bar is shown.
            if (NoEnergy) { Stamina = 1f; Winded = false; Apply(); return; }
            if (running)
            {
                // Harder the faster you go: full speed drains in runSeconds.
                float effort = Mathf.InverseLerp(walk, baseRun, pace);
                float drain = dt / runSeconds * Mathf.Lerp(0.4f, 1f, effort);
                if (Time.time < RanchWallet.BoostUntil) drain *= 0.5f;
                Stamina = Mathf.Max(0f, Stamina - drain);
                if (Stamina <= 0f && !Winded) { Winded = true; RunOn = false; noteUntil = Time.time + 3f; }
            }
            else Refill(dt / (pace > 0.3f ? walkRefillSeconds : restSeconds));
            if (Winded && Stamina >= recoverAt) Winded = false;
            Apply();
        }

        static readonly bool NoEnergy = true;

        void Refill(float amount) => Stamina = Mathf.Min(1f, Stamina + amount);
        /// <summary>Gives breath back (Economy.Kit: an apple or pink lemonade from Mary's Treats).</summary>
        public void Restore(float amount) => Refill(amount);

        void Apply()
        {
            // Walking (no Run, or winded): a full push is a brisk walk. Running: near empty the run eases off on its own.
            bool run = NoEnergy || ((RunOn || Input.GetKey(KeyCode.LeftShift)) && !Winded);
            float top = !run ? player.walkSpeed * briskWalk : Mathf.Lerp(player.walkSpeed * 1.6f, baseRun, Mathf.InverseLerp(0f, 0.25f, Stamina));
            player.runSpeed = Mathf.MoveTowards(player.runSpeed, top, Time.deltaTime * 6f);
        }

        /// <summary>Left of the right-hand action column, on its bottom row.</summary>
        static Rect RunRect()
        {
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            float w = h * 1.9f;
            return new Rect(GameScreen.width - h * 2.8f - h * 0.3f - w, GameScreen.height - h * 1.25f - h * 0.3f, w, h);
        }

        void OnGUI()
        {
            if (!ShowButton) return;
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            if (button == null) button = new GUIStyle(GUI.skin.button) { fontStyle = FontStyle.Bold };
            button.fontSize = Mathf.Max(14, (int)(h * 0.34f));
            Rect r = RunRect();
            GUI.color = Winded ? new Color(1f, 1f, 1f, 0.55f) : Color.white;
            if (Ranch.RanchHud.Button(r, RunOn ? "Walk" : "Run", button))
            {
                if (RunOn) RunOn = false;
                else if (Winded) noteUntil = Time.time + 3f;
                else RunOn = true;
            }
            GUI.color = Color.white;

            if (NoEnergy) return;
            shown = Mathf.MoveTowards(shown, Stamina >= 0.999f && !RunOn ? 0f : 1f, Time.deltaTime * 2f);
            if (shown <= 0.01f && Time.time >= noteUntil) return;
            if (label == null) label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.LowerCenter, fontStyle = FontStyle.Bold, wordWrap = false };
            label.fontSize = Mathf.Max(12, Ranch.RanchHud.FontBase / 40);
            var bar = new Rect(r.x, r.yMax + 2f, r.width, Mathf.Max(5f, r.height * 0.1f));
            GUI.color = new Color(0f, 0f, 0f, 0.45f * shown);
            Ranch.RanchHud.Shape(new Rect(bar.x - 1f, bar.y - 1f, bar.width + 2f, bar.height + 2f), Texture2D.whiteTexture);
            Color fill = Winded ? new Color(0.86f, 0.33f, 0.24f) : Stamina < 0.25f ? new Color(0.93f, 0.66f, 0.28f) : new Color(0.55f, 0.8f, 0.42f);
            fill.a = 0.95f * shown;
            GUI.color = fill;
            Ranch.RanchHud.Shape(new Rect(bar.x, bar.y, bar.width * Stamina, bar.height), Texture2D.whiteTexture);
            if (Time.time < noteUntil)
            {
                const string text = "Out of breath: walk for a bit";
                var lr = new Rect(r.center.x - h * 4f, r.y - h * 0.7f, h * 8f, h * 0.6f);
                GUI.color = new Color(0f, 0f, 0f, 0.6f);
                Ranch.RanchHud.Label(new Rect(lr.x + 1.5f, lr.y + 1.5f, lr.width, lr.height), text, label);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(lr, text, label);
            }
            GUI.color = Color.white;
        }
    }
}
