using System.Collections;
using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.Rendering;

namespace World
{
    /// <summary>
    /// The top of the Observation Tower (B1520; user, Dec 25, 2026: "Need to be able to go to top of observation tower
    /// and see much of the world from up there", "Vague looks of the whole world"). The lift in the ticket hall carries
    /// you to the open deck 212 m up, over every other building in the game, and back down.
    ///
    /// Only the land and buildings near the player are in memory (RanchMemory), so from the deck the far ones are
    /// drawn from a light copy of the whole world, made by the build (WorldVistaData): all the land in its season's
    /// colors, the woods, and simple shapes of the buildings, softened by distance haze. It is loaded when you reach
    /// the deck and let go when you leave. Wherever the game draws the real land, trees or buildings, the copy is hidden.
    /// </summary>
    public class WorldLookout : MonoBehaviour
    {
        /// <summary>Where the lift lets you out (feet), which way you then look, and its doors in the ticket hall.</summary>
        public Vector3 deckSpot, hallSpot, hallDoor;
        public float deckYaw, hallYaw;
        /// <summary>The tower's middle at the height of the deck floor, and the deck's radius.</summary>
        public Vector3 deck;
        public float deckRadius = 11f;

        public const float FarClip = 22000f;
        const float HazeFrom = 700f, HazeTo = 13000f;
        const string Asset = "WorldVista/Vista";
        const float DoorReach = 3f;

        RanchPlayer player;
        float findAt, lookAt, stripAt, fade;
        float airStart, airEnd;                 // the usual haze
        bool riding, loading;
        Rect button;
        bool buttonShown;
        GUIStyle style;

        // the far world while it is up
        WorldVistaData data;
        GameObject root;
        MeshRenderer[] ground, trees;
        Terrain[] groundLand, treeLand;
        Material groundMat, treeNearMat, treeFarMat, buildingMat, stripMat;
        RenderTexture strip;
        Camera cam;
        float camFar;
        Light[] lamps;
        Rider.Seasons.Season stillSeason = Rider.Seasons.Season.Spring;

        /// <summary>True while the far world is drawn.</summary>
        public bool Up => root != null;

        void Awake()
        {
            airStart = RenderSettings.fogStartDistance;
            airEnd = RenderSettings.fogEndDistance;
        }

        void OnEnable() { RanchPlayer.ExtraOver += Over; }
        void OnDisable()
        {
            RanchPlayer.ExtraOver -= Over;
            StopAllCoroutines();                 // a ride or a load cut short must not leave its flag or the black screen behind
            riding = loading = false;
            fade = 0f;
            if (Up) { Hide(); ResetAir(); }
        }

        bool Over(Vector2 gui) => buttonShown && button.Contains(gui);

        bool OnDeck(Vector3 p)
        {
            float dx = p.x - deck.x, dz = p.z - deck.z;
            return dx * dx + dz * dz < (deckRadius + 1f) * (deckRadius + 1f) && p.y > deck.y - 1.5f && p.y < deck.y + 5f;
        }

        /// <summary>In the air beside or under the deck: the glass keeps everyone in, and this catches whatever gets by it.</summary>
        bool OffTheEdge(Vector3 p)
        {
            float dx = p.x - deck.x, dz = p.z - deck.z;
            return player.Mount == null && dx * dx + dz * dz < 60f * 60f && p.y > hallSpot.y + 10f && p.y < deck.y + 12f;
        }

        void Update()
        {
            if (player == null)
            {
                if (Time.unscaledTime < findAt) return;
                findAt = Time.unscaledTime + 1f;
                player = FindFirstObjectByType<RanchPlayer>();
                if (player == null) return;
            }
            // However you got there or left (the lift, a loaded game, map travel), the far world goes with the deck.
            bool on = player.Mount == null && OnDeck(player.transform.position);
            if (!on && Up && !riding && OffTheEdge(player.transform.position))       // nobody falls from up here (B1590)
            {
                Carry(true);
                on = true;
            }
            if (on && !Up && !loading) StartCoroutine(Load());
            else if (!on && Up && !riding) { Hide(); ResetAir(); }
            if (!Up || Time.unscaledTime < lookAt) return;
            lookAt = Time.unscaledTime + 0.3f;
            Refresh(RanchMemory.PlaceReach);
            if (Time.unscaledTime > stripAt) { stripAt = Time.unscaledTime + 4f; PaintStrip(); }
        }

        // After the clock and the seasons, before the drawn style (StyleLook, order 1000), which scales the haze it finds.
        void LateUpdate()
        {
            if (!Up) return;
            Air();
            float night = RanchClock.Instance != null ? 1f - RanchClock.Instance.Daylight : 0f;
            Shader.SetGlobalFloat("_VistaNight", night);
            if (lamps != null) foreach (var l in lamps) if (l != null) { l.intensity = 2.2f * night; l.enabled = night > 0.02f; }
        }

        // ------------------------------------------------------------------ the lift
        /// <summary>What the lift's button offers someone standing here: 1 up, -1 down, 0 no button. The build's lift
        /// check (WorldLiftCheck) asks the same, and rides with the same <see cref="SetDown"/>.</summary>
        public int LiftAt(Vector3 feet) => (feet - hallDoor).sqrMagnitude < DoorReach * DoorReach ? 1 : OnDeck(feet) ? -1 : 0;

        /// <summary>Stands a body where the lift lets out, at the top or in the ticket hall.</summary>
        public void SetDown(Transform who, CharacterController body, bool up)
        {
            if (body != null) body.enabled = false;             // a CharacterController ignores position changes while on
            who.SetPositionAndRotation((up ? deckSpot : hallSpot) + Vector3.up * 0.05f, Quaternion.Euler(0f, up ? deckYaw : hallYaw, 0f));
            if (body != null) body.enabled = true;
            Physics.SyncTransforms();
        }

        void OnGUI()
        {
            buttonShown = false;
            if (player == null) return;
            int way = player.Mount == null ? LiftAt(player.transform.position) : 0;
            bool up = way > 0, down = way < 0;
            if ((up || down) && !riding && !WorldPanels.AnyOpen)
            {
                if (style == null) style = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = false };
                string label = up ? "Take the elevator to the top" : "Take the elevator down";
                button = WorldPanels.EveningButton(0, label, style);
                buttonShown = true;
                GUI.color = new Color(1f, 1f, 1f, 0.92f);
                if (RanchHud.Button(button, label, style)) StartCoroutine(Ride(up));
                GUI.color = Color.white;
            }
            if (fade > 0.001f)
            {
                GUI.depth = -40;
                GUI.color = new Color(0f, 0f, 0f, fade);
                GUI.DrawTexture(new Rect(0f, 0f, GameScreen.width, GameScreen.height), Texture2D.whiteTexture);
                GUI.color = Color.white;
            }
        }

        IEnumerator Ride(bool up)
        {
            riding = true;
            for (float t = 0f; t < 1f; t += Time.unscaledDeltaTime / 0.6f) { fade = t; yield return null; }
            fade = 1f;
            Carry(up);
            if (up)
            {
                // the far world is in before the doors open; a slow device opens them anyway after a few seconds
                float until = Time.unscaledTime + 6f;
                yield return null;
                if (!Up && !loading) StartCoroutine(Load());
                while (!Up && Time.unscaledTime < until) yield return null;
            }
            else if (Up) { Hide(); ResetAir(); }
            yield return new WaitForSecondsRealtime(0.5f);
            riding = false;
            for (float t = 1f; t > 0f; t -= Time.unscaledDeltaTime / 0.8f) { fade = t; yield return null; }
            fade = 0f;
        }

        void Carry(bool up)
        {
            SetDown(player.transform, player.GetComponent<CharacterController>(), up);
            player.SetSafeSpot(up ? deckSpot : hallSpot);        // the drop is more than the safety net allows (see WorldPortal)
            player.FaceArrival(up ? deckYaw : hallYaw);
        }

        // ------------------------------------------------------------------ the far world
        IEnumerator Load()
        {
            loading = true;
            var ask = Resources.LoadAsync<WorldVistaData>(Asset);
            yield return ask;
            loading = false;
            if (player != null && OnDeck(player.transform.position)) Show(ask.asset as WorldVistaData, Camera.main, RanchMemory.PlaceReach);
        }

        /// <summary>The build's stills: the far world at once, for this camera, with buildings drawn out to a distance.</summary>
        public bool StillShow(Camera c, float placeReach)
        {
            Show(Resources.Load<WorldVistaData>(Asset), c, placeReach);
            Shader.SetGlobalFloat("_VistaNight", 0f);
            if (Up) Air();
            return Up;
        }

        /// <summary>The build's stills: the far land in this season, with this much night.</summary>
        public void StillPaint(Rider.Seasons.Season season, float night)
        {
            stillSeason = season;
            if (Up) PaintStrip();
            Shader.SetGlobalFloat("_VistaNight", night);
            if (lamps != null) foreach (var l in lamps) if (l != null) { l.intensity = 2.2f * night; l.enabled = night > 0.02f; }
        }

        public void StillHide() { Hide(); }

        void Show(WorldVistaData set, Camera c, float placeReach)
        {
            if (Up) return;
            if (set == null || c == null) { if (set == null) Debug.LogWarning("[World] the tower's far view is missing: " + Asset); return; }
            var gs = Resources.Load<Shader>("Vista/VistaGround");
            var ss = Resources.Load<Shader>("Vista/VistaSolid");
            var ps = Resources.Load<Shader>("Vista/VistaStrip");
            if (gs == null || ss == null || ps == null) { Debug.LogWarning("[World] the tower's far view has no shader"); return; }
            data = set;
            cam = c;
            strip = new RenderTexture(10, 1, 0, RenderTextureFormat.ARGBHalf, RenderTextureReadWrite.Linear)
                { name = "Vista layers", filterMode = FilterMode.Point, wrapMode = TextureWrapMode.Clamp, hideFlags = HideFlags.HideAndDontSave };
            stripMat = Made(ps);
            groundMat = Made(gs);
            groundMat.SetTexture("_LayersA", set.layersA);
            groundMat.SetTexture("_LayersB", set.layersB);
            groundMat.SetTexture("_Strip", strip);
            treeNearMat = Made(ss);
            treeFarMat = Made(ss);
            buildingMat = Made(ss);
            PaintStrip();
            stripAt = Time.unscaledTime + 4f;

            root = new GameObject("World Vista") { hideFlags = HideFlags.DontSave };
            var land = new Dictionary<string, Terrain>();
            foreach (var t in FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                if (t.name.StartsWith("World Tile", System.StringComparison.Ordinal)) land[t.name] = t;
                else if (t.GetComponentInParent<WorldGrass>() == null) land[""] = t;          // the home ranch
            ground = new MeshRenderer[set.ground.Length];
            groundLand = new Terrain[ground.Length];
            for (int i = 0; i < ground.Length; i++)
            {
                ground[i] = Piece("Land", set.ground[i], groundMat);
                land.TryGetValue(set.groundTile[i], out groundLand[i]);
            }
            trees = new MeshRenderer[set.trees.Length];
            treeLand = new Terrain[trees.Length];
            for (int i = 0; i < trees.Length; i++)
            {
                trees[i] = Piece("Woods", set.trees[i], treeFarMat);
                land.TryGetValue(set.treeTile[i], out treeLand[i]);
            }
            foreach (var m in set.beyond) Piece("Beyond", m, groundMat);
            foreach (var m in set.beyondTrees) Piece("Beyond woods", m, treeFarMat);
            foreach (var m in set.buildings) Piece("Buildings", m, buildingMat);
            lamps = new Light[2];
            for (int i = 0; i < lamps.Length; i++)
            {
                var g = new GameObject("Deck light") { hideFlags = HideFlags.DontSave };
                g.transform.SetParent(root.transform, false);
                g.transform.position = deck + new Vector3(i == 0 ? -6.5f : 6.5f, 4.2f, i == 0 ? -3f : 3f);
                var l = lamps[i] = g.AddComponent<Light>();
                l.type = LightType.Point;
                l.range = 13f;
                l.color = new Color(1f, 0.86f, 0.62f);
                l.shadows = LightShadows.None;
                l.enabled = false;
            }
            camFar = cam.farClipPlane;
            cam.farClipPlane = FarClip;
            Refresh(placeReach);
            Debug.Log($"[World] tower view up: {ground.Length} land pieces, {trees.Length} woods, {set.buildings.Length} groups of buildings");
        }

        static Material Made(Shader s) => new Material(s) { hideFlags = HideFlags.HideAndDontSave };

        MeshRenderer Piece(string what, Mesh mesh, Material mat)
        {
            var g = new GameObject(what) { hideFlags = HideFlags.DontSave };
            g.transform.SetParent(root.transform, false);
            g.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = g.AddComponent<MeshRenderer>();
            r.sharedMaterial = mat;
            r.shadowCastingMode = ShadowCastingMode.Off;
            r.receiveShadows = false;
            r.lightProbeUsage = LightProbeUsage.BlendProbes;
            r.reflectionProbeUsage = ReflectionProbeUsage.Off;
            return r;
        }

        static bool Drawn(Terrain t) => t != null && t.isActiveAndEnabled && t.terrainData != null;

        /// <summary>Hides the copy wherever the real thing is drawn: land by the piece, trees and buildings by distance.</summary>
        void Refresh(float placeReach)
        {
            float treeReach = 0f;
            for (int i = 0; i < ground.Length; i++)
            {
                bool real = Drawn(groundLand[i]);
                if (ground[i].enabled == real) ground[i].enabled = !real;
                if (real) treeReach = Mathf.Max(treeReach, groundLand[i].treeDistance);
            }
            for (int i = 0; i < trees.Length; i++)
            {
                var want = Drawn(treeLand[i]) ? treeNearMat : treeFarMat;
                if (trees[i].sharedMaterial != want) trees[i].sharedMaterial = want;
            }
            treeNearMat.SetFloat("_Near", treeReach);
            treeFarMat.SetFloat("_Near", 0f);
            buildingMat.SetFloat("_Near", placeReach);
        }

        /// <summary>The haze of a clear day from high up. The drawn style shortens whatever haze it finds, so it is
        /// given that much more.</summary>
        void Air()
        {
            if (RenderSettings.fogMode != FogMode.Linear) return;
            bool drawn = Application.isPlaying && Style.StyleLook.On;
            RenderSettings.fogStartDistance = drawn ? HazeFrom / Style.StyleLook.HazeStart : HazeFrom;
            RenderSettings.fogEndDistance = drawn ? HazeTo / Style.StyleLook.HazeEnd : HazeTo;
        }

        void ResetAir()
        {
            if (airEnd <= 0f) return;
            RenderSettings.fogStartDistance = airStart;
            RenderSettings.fogEndDistance = airEnd;
        }

        void Hide()
        {
            if (cam != null) cam.farClipPlane = camFar;
            Gone(root);
            Gone(groundMat); Gone(treeNearMat); Gone(treeFarMat); Gone(buildingMat); Gone(stripMat);
            if (strip != null) { strip.Release(); Gone(strip); }
            root = null; strip = null; data = null; cam = null; lamps = null;
            ground = trees = null; groundLand = treeLand = null;
            groundMat = treeNearMat = treeFarMat = buildingMat = stripMat = null;
            if (Application.isPlaying) Resources.UnloadUnusedAssets();        // the copy of the world goes back out of memory
        }

        static void Gone(Object o)
        {
            if (o == null) return;
            if (Application.isPlaying) Destroy(o); else DestroyImmediate(o);
        }

        // ------------------------------------------------------------------ colors
        static readonly int[] LayerTex = System.Array.ConvertAll(new[] { 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 }, i => Shader.PropertyToID("_L" + i));

        /// <summary>The plain color of each ground layer as the game shows it now, so the far land wears the same season
        /// and style as the land round the tower; and the season's leaves for the far woods.</summary>
        void PaintStrip()
        {
            var season = Application.isPlaying ? Rider.Seasons.Now : stillSeason;
            var now = new Dictionary<string, Texture>();
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                foreach (var l in t.terrainData.terrainLayers)
                    if (l != null && l.diffuseTexture != null) now[l.name] = l.diffuseTexture;
            }
            var plain = new Vector4[10];
            for (int k = 0; k < 10; k++)
            {
                string name = k < data.layerNames.Length ? data.layerNames[k] : "";
                Color c = k < data.layerColors.Length ? data.layerColors[k].linear : Color.gray;
                if (!now.TryGetValue(name, out Texture tex) && season != Rider.Seasons.Season.Spring)
                    tex = Resources.Load<Texture2D>("Seasons/world_" + name + "_" + season.ToString().ToLowerInvariant());
                stripMat.SetTexture(LayerTex[k], tex != null ? tex : Texture2D.whiteTexture);
                plain[k] = new Vector4(c.r, c.g, c.b, tex != null ? 0f : 1f);
            }
            stripMat.SetVectorArray("_Plain", plain);
            var was = RenderTexture.active;
            Graphics.Blit(Texture2D.whiteTexture, strip, stripMat, 0);
            RenderTexture.active = was;

            // tree kinds in world.json's order: TreeA, TreeB, TreeC, TreeFarA, TreeFarB, PineA, PineB, AutumnA
            Color green = new Color(0.33f, 0.41f, 0.19f), pine = new Color(0.22f, 0.31f, 0.18f), gold = new Color(0.66f, 0.47f, 0.18f);
            Color rust = new Color(0.62f, 0.36f, 0.16f), red = new Color(0.60f, 0.25f, 0.15f), late = new Color(0.42f, 0.42f, 0.2f);
            Color blossom = new Color(0.60f, 0.58f, 0.46f), bare = new Color(0.60f, 0.56f, 0.52f), snowPine = new Color(0.36f, 0.42f, 0.37f);
            Color[] leaf;
            switch (season)
            {
                case Rider.Seasons.Season.Fall: leaf = new[] { red, gold, late, red, gold, pine, pine, rust }; break;
                case Rider.Seasons.Season.Winter: leaf = new[] { bare, bare, bare, bare, bare, snowPine, snowPine, bare }; break;
                case Rider.Seasons.Season.Spring: leaf = new[] { green, blossom, green, green, blossom, pine, pine, rust }; break;
                default: leaf = new[] { green, green, green, green, green, pine, pine, rust }; break;
            }
            Shader.SetGlobalVectorArray("_VistaLeaf", System.Array.ConvertAll(leaf, c => { var v = c.linear; return new Vector4(v.r, v.g, v.b, 1f); }));
        }
    }
}
