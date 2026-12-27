using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The practice arena beside the home pasture (B486). Its jumps and barrels are put up and taken down with two
    /// buttons shown while you are in or at the ring. The first two jumps are the ranch's own (they used to stand in
    /// the pasture); Mark's "Practice jumps" adds three more, and "Practice barrels" the three barrels. Taken down,
    /// a piece keeps its place in the scene but is not drawn and cannot be hit.
    /// </summary>
    public class RanchArena : MonoBehaviour
    {
        public Vector2 half = new Vector2(10f, 12f);
        public GameObject[] jumps = new GameObject[0];
        public GameObject[] barrels = new GameObject[0];
        const int OwnJumps = 2;
        const string JumpsKey = "ranch_arena_jumps_up", BarrelsKey = "ranch_arena_barrels_up";

        RanchPlayer player;
        bool near, jumpsUp, barrelsUp;
        int jumpsShown = -1, barrelsShown = -1;
        string note = "";
        float noteUntil;
        GUIStyle button, label;

        void OnEnable() { RanchPlayer.ExtraOver += Over; }
        void OnDisable() { RanchPlayer.ExtraOver -= Over; }

        void Start()
        {
            player = FindFirstObjectByType<RanchPlayer>();
            jumpsUp = RanchStore.GetInt(JumpsKey, 1) == 1;
            barrelsUp = RanchStore.GetInt(BarrelsKey, 0) == 1;
            Apply();
        }

        static bool Owns(string item) => RanchWallet.Count(item) > 0;
        int JumpsOwned => Mathf.Min(jumps.Length, OwnJumps + (Owns("practicejumps") ? 3 : 0));
        int BarrelsOwned => Owns("practicebarrels") ? barrels.Length : 0;

        void Apply()
        {
            int j = jumpsUp ? JumpsOwned : 0, b = barrelsUp ? BarrelsOwned : 0;
            if (j != jumpsShown) { jumpsShown = j; for (int i = 0; i < jumps.Length; i++) Show(jumps[i], i < j); }
            if (b != barrelsShown) { barrelsShown = b; for (int i = 0; i < barrels.Length; i++) Show(barrels[i], i < b); }
        }

        static void Show(GameObject go, bool on)
        {
            if (go == null) return;
            foreach (var r in go.GetComponentsInChildren<Renderer>(true)) r.enabled = on;
            foreach (var c in go.GetComponentsInChildren<Collider>(true)) c.enabled = on;
        }

        void Update()
        {
            if (player == null) return;
            Vector3 lp = transform.InverseTransformPoint(player.transform.position);
            near = Mathf.Abs(lp.x) < half.x + 4f && Mathf.Abs(lp.z) < half.y + 4f;
            if (near || jumpsShown < 0) Apply();          // a purchase shows up the next time you are here
        }

        static Rect ButtonRect(int row)
        {
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.12f);
            return new Rect(h * 0.5f, GameScreen.height * 0.42f + row * h * 1.15f, h * 3.6f, h);
        }

        bool Over(Vector2 gui) => near && (ButtonRect(0).Contains(gui) || ButtonRect(1).Contains(gui));

        void OnGUI()
        {
            if (!near || RanchMap.IsOpen) return;
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            int u = Mathf.Max(13, RanchHud.FontBase / 30);
            button.fontSize = Mathf.RoundToInt(u * 1.05f);
            label.fontSize = Mathf.RoundToInt(u * 1.2f);
            GUI.color = new Color(1f, 1f, 1f, 0.9f);
            if (RanchHud.Button(ButtonRect(0), jumpsUp ? $"Take down jumps ({JumpsOwned})" : $"Put up jumps ({JumpsOwned})", button))
            {
                jumpsUp = !jumpsUp;
                RanchStore.SetInt(JumpsKey, jumpsUp ? 1 : 0);
                Apply();
                Say(jumpsUp ? JumpsOwned + " jumps are up." + (Owns("practicejumps") ? "" : "  Mark sells three more for the arena.") : "The jumps are put away.");
            }
            bool haveBarrels = BarrelsOwned > 0;
            if (RanchHud.Button(ButtonRect(1), !haveBarrels ? "Barrels: buy at Mark's" : barrelsUp ? "Take down barrels" : "Put up barrels", button))
            {
                if (!haveBarrels) Say("Mark's Equipment sells practice barrels for this arena.");
                else
                {
                    barrelsUp = !barrelsUp;
                    RanchStore.SetInt(BarrelsKey, barrelsUp ? 1 : 0);
                    Apply();
                    Say(barrelsUp ? "Three barrels are up: ride the cloverleaf." : "The barrels are put away.");
                }
            }
            GUI.color = Color.white;
            if (Time.time < noteUntil)
                RanchHud.Notice(new Rect(GameScreen.width * 0.2f, GameScreen.height * 0.27f, GameScreen.width * 0.6f, u * 4f), note, label);
        }

        void Say(string text) { note = text; noteUntil = Time.time + 4f; }
    }
}
