using System.Collections;
using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace World
{
    /// <summary>
    /// What stands on the Observation Tower's exhibit floor (B1717; user, Dec 26, 2026: "create a middle floor on the
    /// Observation Tower that explains how this game was made"): wall panels, a timeline round the elevator, a relief model
    /// of the world, a horse from bones to finished coat, a frozen gallop, a desk and the devices that run the game.
    ///
    /// The stone room itself is part of the tower and always there. The exhibits are one prefab, made by the build
    /// (WorldExhibitBuilder), which is loaded when you reach the floor and let go when you leave, so it costs nothing
    /// elsewhere. Near a panel, "Read" opens it over the whole screen.
    /// </summary>
    public class WorldExhibit : MonoBehaviour
    {
        const string Asset = "WorldExhibit/Exhibit";
        const float ReadReach = 2.6f;
        /// <summary>Its picture quads in the prefab are named this and the panel's id; a quad's forward goes into the wall.</summary>
        public const string PanelName = "Panel ";

        /// <summary>The tower's place and heading at the height of the exhibit's floor.</summary>
        public Vector3 floor;
        public Quaternion turn = Quaternion.identity;

        static WorldExhibit instance;
        /// <summary>True while a panel fills the screen.</summary>
        public static bool IsOpen => instance != null && instance.open != null;
        /// <summary>The exhibits are in place.</summary>
        public bool Ready => root != null;

        struct Panel { public string name; public Vector3 at, front; public Texture picture; }
        readonly List<Panel> panels = new List<Panel>();
        GameObject root;
        WorldLookout look;
        RanchPlayer player;
        bool loading;
        float findAt;
        int near = -1;
        Texture open;
        Rect button;
        bool buttonShown;
        GUIStyle style;

        void Awake() { instance = this; look = GetComponent<WorldLookout>(); }
        void OnEnable() { instance = this; RanchPlayer.ExtraOver += Over; }
        void OnDisable()
        {
            RanchPlayer.ExtraOver -= Over;
            StopAllCoroutines();
            loading = false;
            Leave();
        }

        bool Over(Vector2 gui) => open != null || (buttonShown && button.Contains(gui));

        void Update()
        {
            if (look == null) return;
            if (player == null)
            {
                if (Time.unscaledTime < findAt) return;
                findAt = Time.unscaledTime + 1f;
                player = FindFirstObjectByType<RanchPlayer>();
                if (player == null) return;
            }
            // However you got there or left (the elevator, the stairs, a loaded game, map travel), the exhibits go with the floor.
            bool here = look.InExhibit(player.transform.position);
            if (here && root == null && !loading) StartCoroutine(Load());
            else if (!here && root != null) { Leave(); Resources.UnloadUnusedAssets(); }
            near = here && root != null && player.Mount == null ? Nearest(player.transform.position) : -1;
        }

        IEnumerator Load()
        {
            loading = true;
            var ask = Resources.LoadAsync<GameObject>(Asset);
            yield return ask;
            loading = false;
            if (player == null || !look.InExhibit(player.transform.position)) yield break;
            if (Put(ask.asset as GameObject) == null)
            {
                Debug.LogWarning("[World] the tower's exhibit is missing: " + Asset);
                enabled = false;                                   // the floor stays an empty lookout; don't ask again every frame
            }
        }

        GameObject Put(GameObject prefab)
        {
            if (prefab == null) return null;
            root = Instantiate(prefab, floor, turn);
            root.name = prefab.name;
            panels.Clear();
            foreach (var r in root.GetComponentsInChildren<MeshRenderer>(true))
                if (r.name.StartsWith(PanelName, System.StringComparison.Ordinal) && r.sharedMaterial != null)
                    panels.Add(new Panel { name = r.name, at = r.transform.position, front = -r.transform.forward, picture = r.sharedMaterial.GetTexture("_BaseMap") });
            return root;
        }

        /// <summary>The build's stills and checks: the exhibits in place at once.</summary>
        public GameObject StillShow() => root != null ? root : Put(Resources.Load<GameObject>(Asset));
        public void StillHide() { if (root != null) DestroyImmediate(root); root = null; panels.Clear(); }
        public int PanelCount => panels.Count;

        /// <summary>The build's check: the panels nobody can read. walked says whether any spot people can walk to passes a test.</summary>
        public List<string> PanelsOutOfReach(System.Func<System.Predicate<Vector3>, bool> walked)
        {
            var bad = new List<string>();
            foreach (var p in panels)
            {
                Vector3 front = new Vector3(p.front.x, 0f, p.front.z);
                if (!walked(spot =>
                {
                    Vector3 to = p.at - spot;
                    to.y = 0f;
                    return to.magnitude <= ReadReach && Vector3.Dot(front, to) < 0f;
                })) bad.Add(p.name);
            }
            return bad;
        }

        void Leave()
        {
            open = null;
            near = -1;
            panels.Clear();
            if (root != null) Destroy(root);
            root = null;
        }

        /// <summary>The panel to read from here: close by, seen from its front, and the one you look at when two are as near.</summary>
        int Nearest(Vector3 feet)
        {
            int best = -1;
            float least = float.MaxValue;
            var cam = Camera.main;
            Vector3 gaze = cam != null ? cam.transform.forward : player.transform.forward;
            gaze.y = 0f;
            gaze.Normalize();
            for (int i = 0; i < panels.Count; i++)
            {
                Vector3 to = panels[i].at - feet;
                to.y = 0f;
                float far = to.magnitude;
                Vector3 front = panels[i].front;
                front.y = 0f;
                if (far > ReadReach || Vector3.Dot(front, to) >= 0f) continue;
                float score = far - 1.4f * Vector3.Dot(gaze, to / Mathf.Max(0.01f, far));
                if (score < least) { least = score; best = i; }
            }
            return best;
        }

        void OnGUI()
        {
            buttonShown = false;
            if (style == null) style = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = false };
            if (open != null) { Page(); return; }
            if (StillRead) RanchHud.Button(WorldPanels.EveningButton(2, "Read", style), "Read", style);
            if (near < 0 || near >= panels.Count || panels[near].picture == null || WorldPanels.AnyOpen) return;
            button = WorldPanels.EveningButton(2, "Read", style);          // over the elevator's two (WorldLookout)
            buttonShown = true;
            GUI.color = new Color(1f, 1f, 1f, 0.92f);
            if (RanchHud.Button(button, "Read", style)) open = panels[near].picture;
            GUI.color = Color.white;
        }

        /// <summary>The build's HUD stills: the Read button, and a panel open over the whole screen.</summary>
        public static bool StillRead;
        public void StillPage(Texture2D picture) { open = picture; instance = picture != null ? this : null; }

        /// <summary>The panel as large as the screen allows, with Close under it, or beside it on a wide screen.</summary>
        void Page()
        {
            GUI.depth = -16;
            float wide = GameScreen.width, tall = GameScreen.height;
            GUI.color = new Color(0.08f, 0.07f, 0.06f, 1f);
            // The page itself, as the open panel. HudSpace takes a box over the whole screen for a fade, so the picture alone
            // counted as the panel, and Close, which stands outside the picture, was hidden with the rest of the screen (B1752).
            RanchHud.Shape(new Rect(wide * 0.01f, tall * 0.01f, wide * 0.98f, tall * 0.98f), Texture2D.whiteTexture);
            RanchHud.Shape(new Rect(0f, 0f, wide, tall), Texture2D.whiteTexture);     // after it, or the screen's rim stays bare
            GUI.color = Color.white;
            Layout(open.width / (float)open.height, out Rect picture, out Rect close);
            RanchHud.Shape(picture, open, ScaleMode.StretchToFill, false);
            style.fontSize = Mathf.Max(13, RanchHud.FontBase / 32);
            if (RanchHud.Button(close, "Close", style)) open = null;
        }

        static void Layout(float aspect, out Rect picture, out Rect close)
        {
            Rect s = GameScreen.safeArea;
            s.y = GameScreen.height - s.yMax;                               // from the screen's bottom-up to the GUI's top-down
            float u = Mathf.Max(36f, RanchHud.ButtonBase * 0.075f), pad = u * 0.25f, wide = u * 3f;
            float under = Mathf.Min(s.width - 2f * pad, (s.height - u - 3f * pad) * aspect);
            float beside = Mathf.Min(s.width - 2f * wide - 4f * pad, (s.height - 2f * pad) * aspect);
            float w = Mathf.Max(under, beside), h = w / aspect;
            if (beside > under)
            {
                picture = new Rect(s.x + (s.width - w) / 2f, s.y + (s.height - h) / 2f, w, h);
                close = new Rect(s.xMax - pad - wide, picture.y, wide, u);
            }
            else
            {
                float top = s.y + (s.height - h - pad - u) / 2f;
                picture = new Rect(s.x + (s.width - w) / 2f, top, w, h);
                close = new Rect(s.x + (s.width - wide) / 2f, picture.yMax + pad, wide, u);
            }
        }
    }
}
