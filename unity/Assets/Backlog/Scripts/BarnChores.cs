using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Backlog
{
    /// <summary>
    /// Barn chores and gear (backlog B260-B266): the wheelbarrow and mucking out stalls, the hose from the aisle reel,
    /// the tack room (saddle or bareback, martingale), and the stall auto-care machine from Mark's Equipment.
    /// One component on the player; each part lives in its own file (BarnChores.*.cs). On foot, the chore buttons
    /// that apply where you stand sit in a row at the bottom left.
    /// Adds itself to the player when the ranch scene loads; does nothing when the scene has no BarnGearRefs.
    /// </summary>
    public partial class BarnChores : MonoBehaviour
    {
        RanchPlayer player;
        BarnGearRefs gear;
        readonly List<(string text, System.Action act)> buttons = new List<(string, System.Action)>();
        int shown;
        string said = "";
        float saidUntil, busyUntil;
        GUIStyle button, note, label, title;

        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<BarnChores>() != null) return;
            p.gameObject.AddComponent<BarnChores>().player = p;
        }

        void Awake() { RanchPlayer.ExtraOver += Over; OpenMenus.Track(this, () => tackOpen); }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; RanchPlayer.RefuseRide -= RefuseRide; }

        void Start()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            gear = FindFirstObjectByType<BarnGearRefs>();
            if (gear == null) { enabled = false; return; }
            try { StartBarrow(); } catch (System.Exception e) { Debug.LogWarning("[BarnChores] barrow: " + e.Message); }
            try { StartHose(); } catch (System.Exception e) { Debug.LogWarning("[BarnChores] hose: " + e.Message); }
            try { StartTack(); } catch (System.Exception e) { Debug.LogWarning("[BarnChores] tack: " + e.Message); }
            try { StartAutoCare(); } catch (System.Exception e) { Debug.LogWarning("[BarnChores] auto-care: " + e.Message); }
        }

        void Update()
        {
            if (gear == null || player == null) return;
            UpdateBarrow();
            UpdateHose();
            UpdateTack();
            UpdateAutoCare();
        }

        void Say(string s) { said = s; saidUntil = Time.time + 5f; }

        Vector3 Feet => player.transform.position;

        /// <summary>Not through the barn's outer wall (B1907); the line runs over the stall fronts.</summary>
        static bool InReach(RanchStall st, Vector3 feet) =>
            RanchSight.Clear(feet, new Vector3(st.transform.position.x, feet.y, st.transform.position.z), 0f, 1.95f);

        // ------------------------------------------------------------------ screen

        static float H => Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);

        /// <summary>By the left edge, one under the other below the garden's row; side by side where the screen is too low for
        /// that. They were in a row to the right and lay on Lead, To pasture and Bring out (user, Dec 28, 2026: "Take the hose
        /// button overlay", B1873).</summary>
        static Rect Slot(int i)
        {
            float top = GameScreen.height * 0.42f + H * 3.75f, step = H * 1.1f;
            int rows = Mathf.Max(1, Mathf.FloorToInt((GameScreen.height - Ranch.RanchHud.BottomInset - top + H * 0.1f) / step));
            float left = GameScreen.safeArea.x + H * 0.4f;
            float pitch = rows == 1 ? Mathf.Min(H * 2.75f, (Ranch.RanchHud.ActionSlot(0, 1).x - left) / 3f) : H * 2.75f;
            return Ranch.RanchHud.SideSlot(3 + i);     // on top of the right-hand column, under the garden's row (B1967)
        }

        bool Over(Vector2 gui)
        {
            if (TackOpen && TackPanelRect().Contains(gui)) return true;
            for (int i = 0; i < shown; i++) if (Slot(i).Contains(gui)) return true;
            return false;
        }

        void Add(string text, System.Action act) { if (buttons.Count < 3) buttons.Add((text, act)); }

        void OnGUI()
        {
            GUI.depth = TackOpen ? -12 : 0;                   // an open panel is in front of the HUD, so nothing of it draws over the panel (B1431)
            if (gear == null || player == null) return;
            if (RanchMap.IsOpen || HorseDealer.IsOpen) { shown = 0; return; }
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
            }
            int u = Mathf.Max(12, Ranch.RanchHud.FontBase / 34);
            button.fontSize = Mathf.RoundToInt(u * 0.95f);
            note.fontSize = u;
            label.fontSize = u;
            title.fontSize = Mathf.RoundToInt(u * 1.25f);

            if (Event.current.type == EventType.Layout)
            {
                buttons.Clear();
                if (!player.Riding && !TackOpen)
                {
                    BarrowButtons();
                    HoseButtons();
                    TackButtons();
                }
                shown = buttons.Count;
            }
            GUI.color = new Color(1f, 1f, 1f, 0.9f);
            GUI.enabled = Time.time >= busyUntil;
            for (int i = 0; i < shown && i < buttons.Count; i++)
                if (Ranch.RanchHud.Button(Slot(i), buttons[i].text, button)) { buttons[i].act(); break; }
            GUI.enabled = true;
            GUI.color = Color.white;
            if (TackOpen) DrawTackPanel(u);
            if (Time.time < saidUntil && said.Length > 0)
            {
                var r = new Rect(GameScreen.width * 0.2f, GameScreen.height * 0.22f, GameScreen.width * 0.6f, u * 2.8f);
                GUI.color = Color.white;
                Ranch.RanchHud.Notice(r, said, note);
            }
        }

        // ------------------------------------------------------------------ shared

        /// <summary>Your horse that lives in this stall and is standing in it now, or null.</summary>
        static RanchHorse HorseIn(RanchStall st)
        {
            if (st == null) return null;
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                if (h == null || !h.Tamed || h.Ridden || h.StallNumber != st.number) continue;
                Vector3 d = h.transform.position - st.transform.position;
                d.y = 0f;
                if (d.magnitude < 3f) return h;
            }
            return null;
        }

        /// <summary>The horse that has this stall as its own (at the ranch), or null.</summary>
        static RanchHorse OwnerOf(RanchStall st, RanchHorse[] horses)
        {
            foreach (var h in horses) if (h != null && h.Tamed && h.AtRanch && h.StallNumber == st.number) return h;
            return null;
        }

        static string NameOf(RanchHorse h) => h != null && h.Needs != null ? h.Needs.displayName : "the horse";
    }
}
