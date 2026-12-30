using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// On foot near something broken on the ranch: a Repair (or Clear, or Paint) button with what it costs. Tap it and
    /// the work takes a few seconds with a progress bar; walking away stops it. A small line at the top left counts
    /// repairs and supplies until the ranch is all fixed up.
    /// </summary>
    public class RanchRepairUI : MonoBehaviour
    {
        RanchPlayer player;
        RanchRepairSpot near, working;
        Vector3 workFrom;
        float workStart, nearAt;
        string said = "";
        float saidUntil;
        GUIStyle button, label, small;
        Texture2D white;

        void Start()
        {
            player = GetComponent<RanchPlayer>();
            RanchWallet.Begin();
            RanchRepairs.Begin();
            RanchPlayer.ExtraOver += Over;
        }

        void OnDestroy() { RanchPlayer.ExtraOver -= Over; }

        void Update()
        {
            if (working != null)
            {
                bool moved = (transform.position - workFrom).sqrMagnitude > 1.2f * 1.2f || (player != null && player.Riding);
                if (moved) { working = null; Note("Stopped. Stand still to finish the job."); }
                else if (Time.time - workStart >= working.seconds)
                {
                    Note(RanchRepairs.Fix(working));
                    working = null;
                    nearAt = 0f;
                }
            }
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.25f;
            near = null;
            if (player != null && player.Riding) return;
            float best = float.MaxValue;
            foreach (var s in RanchRepairs.Spots)
            {
                if (s == null || s.Fixed) continue;
                float d = s.DistanceTo(transform.position);
                if (d < s.reach && d < best) { best = d; near = s; }
            }
        }

        void Note(string text) { said = text; saidUntil = Time.time + 4.5f; }

        /// <summary>The main task, for the Tasks list: how far the ranch repairs are, and the supplies in hand. "" when all is mended.</summary>
        public static string Summary()
        {
            int total = RanchRepairs.Spots.Count, done = RanchRepairs.FixedCount();
            if (total <= 0) return "";
            if (done >= total) return "Mend the ranch: all " + total + " repairs done.";
            return $"Mend the ranch: {done} of {total} repairs done.   Boards {RanchRepairs.Boards}, nails {RanchRepairs.Nails}, paint {RanchRepairs.Paint}";
        }

        static Rect ButtonRect()
        {
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            return Ranch.RanchHud.Side(new Rect(h * 0.5f, GameScreen.height * 0.42f, h * 4.2f, h));
        }

        /// <summary>True when a touch at this GUI point is on the repair button, so it does not move the player.</summary>
        public bool Over(Vector2 gui) => (near != null || working != null) && ButtonRect().Contains(gui);

        void OnGUI()
        {
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.UpperLeft, fontStyle = FontStyle.Bold };
                white = Texture2D.whiteTexture;
            }
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
            button.fontSize = Mathf.RoundToInt(u * 1.0f);
            label.fontSize = u;
            small.fontSize = Mathf.RoundToInt(u * 0.85f);

            // The repairs count is no longer written top left: it is in the Tasks list (three dots), see Summary (B460).

            var b = ButtonRect();
            if (working != null)
            {
                float t = Mathf.Clamp01((Time.time - workStart) / working.seconds);
                GUI.color = new Color(0f, 0f, 0f, 0.55f);
                Ranch.RanchHud.Shape(b, white);
                GUI.color = new Color(0.55f, 0.78f, 0.42f, 0.95f);
                Ranch.RanchHud.Shape(new Rect(b.x, b.y, b.width * t, b.height), white);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(b, (working.verb == "Clear" ? "Clearing..." : working.verb == "Paint" ? "Painting..." : "Working..."), label);
            }
            else if (near != null)
            {
                string missing = near.Missing();
                // The note takes the height its words need and sits just above the button (B417).
                string costText = missing == "" ? "Uses " + near.Cost() : "Needs " + near.Cost() + ". Mark's Equipment in Wild Oaks sells supplies.";
                Shadowed(RanchHud.Above(b, costText, label, u * 0.3f), costText, label);
                if (Ranch.RanchHud.Button(b, near.title, button))
                {
                    if (missing != "") Note("You still need " + missing + ".");
                    else { working = near; workStart = Time.time; workFrom = transform.position; }
                }
            }

            if (Time.time < saidUntil && said != "")
            {
                var r = new Rect(GameScreen.width * 0.15f, GameScreen.height * 0.64f, GameScreen.width * 0.7f, u * 2.6f);
                RanchHud.Notice(r, said, label);
            }
        }

        static void Shadowed(Rect r, string text, GUIStyle style)
        {
            GUI.color = new Color(0f, 0f, 0f, 0.6f);
            Ranch.RanchHud.Label(new Rect(r.x + 2f, r.y + 2f, r.width, r.height), text, style);
            GUI.color = Color.white;
            Ranch.RanchHud.Label(r, text, style);
        }
    }
}
