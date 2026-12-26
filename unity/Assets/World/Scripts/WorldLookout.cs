using System.Collections;
using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.Rendering;

namespace World
{
    /// <summary>
    /// The top of the Observation Tower (B1520; user, Dec 25, 2026: "Need to be able to go to top of observation tower
    /// and see much of the world from up there"). The lift in the ticket hall carries you to the open deck 212 m up, over
    /// every other building in the game, and back down.
    ///
    /// Only the land and buildings near the player are in memory (RanchMemory), so from the deck the far ones are
    /// drawn from a copy of the whole world, made by the build (WorldVistaData). It shows the countryside in fine detail
    /// (B1731; user, Dec 26, 2026: "more detail of the surrounding countryside from the Observation Tower", "finer
    /// detail - not the limited view detail previously instructed"): every road, field and fold of the land in the
    /// season's own ground textures, every tree, and the farms and buildings in their real shapes and colors.
    /// It is loaded when you reach the deck and let go when you leave. Wherever the game draws the real
    /// buildings, the copy is hidden. The real land and trees are drawn only right round the tower: they are made to be
    /// seen from a horse, and from up here the copy shows more of them, in one look all the way out.
    /// </summary>
    public class WorldLookout : MonoBehaviour
    {
        /// <summary>Where the lift lets you out (feet), which way you then look, and its doors in the ticket hall.</summary>
        public Vector3 deckSpot, hallSpot, hallDoor;
        public float deckYaw, hallYaw;
        /// <summary>The exhibit floor half way up (B1717): its middle, where the elevator lets out and which way you then
        /// look, the elevator's doors, and the stairs between it and the ticket hall (where they let out, and which way).</summary>
        public Vector3 exhibit, exhibitSpot, exhibitDoor, exhibitStairs, hallStairs;
        public float exhibitYaw, exhibitStairsYaw, hallStairsYaw, exhibitRadius = 11.5f;
        /// <summary>The tower's middle at the height of the deck floor, and the deck's radius.</summary>
        public Vector3 deck;
        public float deckRadius = 11f;

        public const float FarClip = 22000f;
        const float HazeFrom = 2200f, HazeTo = 26000f;
        const string Asset = "WorldVista/Vista", Paint = "WorldVista/Paint", PaintSmall = "WorldVista/PaintSmall";
        const float DoorReach = 3f, StairReach = 1.7f;

        /// <summary>The elevator's stops.</summary>
        public const int None = -1, Hall = 0, Exhibit = 1, Deck = 2;
        static readonly string[] StopNames = { "Elevator: ticket hall", "Elevator: exhibit floor", "Elevator: observation deck" };

        RanchPlayer player;
        float findAt, lookAt, paintAt, fade;
        float airStart, airEnd;                 // the usual haze
        bool riding, loading;
        readonly Rect[] buttons = new Rect[2];
        int buttonsShown;
        WorldExhibit show;
        GUIStyle style;

        // the far world while it is up
        WorldVistaData data;
        WorldVistaPaint paint;
        GameObject root;
        MeshRenderer[] ground, trees, copies;
        float[] copyAway;
        readonly HashSet<Terrain> undrawn = new HashSet<Terrain>();        // real land the copy stands in for
        Terrain[] groundLand, treeLand;
        Material groundMat, treeNearMat, treeFarMat, buildingMat, copyMat;
        RenderTexture art;                      // the ten ground textures as the game shows them now
        readonly Texture[] artFrom = new Texture[10];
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

        void Start() { show = GetComponent<WorldExhibit>(); }

        void OnEnable() { RanchPlayer.ExtraOver += Over; }
        void OnDisable()
        {
            RanchPlayer.ExtraOver -= Over;
            StopAllCoroutines();                 // a ride or a load cut short must not leave its flag or the black screen behind
            riding = loading = false;
            fade = 0f;
            if (Up) { Hide(); ResetAir(); }
        }

        bool Over(Vector2 gui) => (buttonsShown > 0 && buttons[0].Contains(gui)) || (buttonsShown > 1 && buttons[1].Contains(gui));

        bool OnDeck(Vector3 p)
        {
            float dx = p.x - deck.x, dz = p.z - deck.z;
            return dx * dx + dz * dz < (deckRadius + 1f) * (deckRadius + 1f) && p.y > deck.y - 1.5f && p.y < deck.y + 5f;
        }

        /// <summary>On the exhibit floor (B1717), inside its walls.</summary>
        public bool InExhibit(Vector3 p)
        {
            float dx = p.x - exhibit.x, dz = p.z - exhibit.z;
            return exhibit.y > 0f && dx * dx + dz * dz < (exhibitRadius + 0.8f) * (exhibitRadius + 0.8f) && p.y > exhibit.y - 1.5f && p.y < exhibit.y + 5f;
        }

        /// <summary>Whether someone here (feet) sees the far world: it is loaded there and let go anywhere else.
        /// The exhibit floor has it in its tall windows (B1717).</summary>
        bool FarViewFrom(Vector3 p) => OnDeck(p) || InExhibit(p);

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
            bool on = player.Mount == null && FarViewFrom(player.transform.position);
            if (!on && Up && !riding && OffTheEdge(player.transform.position))       // nobody falls from up here (B1590)
            {
                Carry(Deck);
                on = true;
            }
            if (on && !Up && !loading) StartCoroutine(Load());
            else if (!on && Up && !riding) { Hide(); ResetAir(); }
            if (!Up || Time.unscaledTime < lookAt) return;
            lookAt = Time.unscaledTime + 0.3f;
            Refresh(RanchMemory.PlaceReach);
            if (Time.unscaledTime > paintAt) { paintAt = Time.unscaledTime + 4f; PaintNow(); }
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
        /// <summary>Which floor's elevator someone standing here can call: in front of its doors in the ticket hall and on
        /// the exhibit floor, anywhere on the deck. Its buttons go to the other two floors (B1717; user, Dec 26, 2026: "when
        /// taking the elevator, you choose if you want to go to the exhibit floor or the observation deck"). The build's
        /// lift check (WorldLiftCheck) asks the same, and rides with the same <see cref="SetDown"/>.</summary>
        public int LiftAt(Vector3 feet) => (feet - hallDoor).sqrMagnitude < DoorReach * DoorReach ? Hall
            : InExhibit(feet) && (feet - exhibitDoor).sqrMagnitude < DoorReach * DoorReach ? Exhibit : OnDeck(feet) ? Deck : None;

        /// <summary>Which floor's stair door someone stands at: the ticket hall's, the exhibit's, or none.</summary>
        public int StairsAt(Vector3 feet) => (feet - hallStairs).sqrMagnitude < StairReach * StairReach ? Hall
            : InExhibit(feet) && (feet - exhibitStairs).sqrMagnitude < StairReach * StairReach ? Exhibit : None;

        /// <summary>Where the elevator, or the stairs, let out on a floor.</summary>
        public Vector3 SpotOn(int floor, bool stairs = false) => floor == Deck ? deckSpot : floor == Exhibit ? (stairs ? exhibitStairs : exhibitSpot) : stairs ? hallStairs : hallSpot;
        float YawOn(int floor, bool stairs) => floor == Deck ? deckYaw : floor == Exhibit ? (stairs ? exhibitStairsYaw : exhibitYaw) : stairs ? hallStairsYaw : hallYaw;

        /// <summary>Stands a body where the elevator or the stairs let out on a floor.</summary>
        public void SetDown(Transform who, CharacterController body, int floor, bool stairs = false)
        {
            if (body != null) body.enabled = false;             // a CharacterController ignores position changes while on
            who.SetPositionAndRotation(SpotOn(floor, stairs) + Vector3.up * 0.05f, Quaternion.Euler(0f, YawOn(floor, stairs), 0f));
            if (body != null) body.enabled = true;
            Physics.SyncTransforms();
        }

        void OnGUI()
        {
            buttonsShown = 0;
            if (StillLift) { Offer(StopNames[Hall]); Offer(StopNames[Deck]); }
            if (player == null) return;
            if (player.Mount == null && !riding && !WorldPanels.AnyOpen)
            {
                Vector3 feet = player.transform.position;
                int at = LiftAt(feet), stairs = at == None ? StairsAt(feet) : None;
                if (at != None)
                {
                    // the higher of the two floors on top, as on an elevator's own panel
                    int low = at == Hall ? Exhibit : Hall, high = at == Deck ? Exhibit : Deck;
                    if (Offer(StopNames[low])) StartCoroutine(Ride(low, false));
                    else if (Offer(StopNames[high])) StartCoroutine(Ride(high, false));
                }
                else if (stairs != None && Offer(stairs == Hall ? "Stairs up to the exhibit" : "Stairs down to the hall"))
                    StartCoroutine(Ride(stairs == Hall ? Exhibit : Hall, true));
            }
            if (fade > 0.001f)
            {
                GUI.depth = -40;
                GUI.color = new Color(0f, 0f, 0f, fade);
                GUI.DrawTexture(new Rect(0f, 0f, GameScreen.width, GameScreen.height), Texture2D.whiteTexture);
                GUI.color = Color.white;
            }
        }

        /// <summary>The build's HUD stills: the elevator's two buttons as on the exhibit floor.</summary>
        public static bool StillLift;

        bool Offer(string label)
        {
            if (style == null) style = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = false };
            int row = buttonsShown++;
            buttons[row] = WorldPanels.EveningButton(row, label, style);
            GUI.color = new Color(1f, 1f, 1f, 0.92f);
            bool hit = RanchHud.Button(buttons[row], label, style);
            GUI.color = Color.white;
            return hit;
        }

        IEnumerator Ride(int floor, bool stairs)
        {
            riding = true;
            for (float t = 0f; t < 1f; t += Time.unscaledDeltaTime / 0.6f) { fade = t; yield return null; }
            fade = 1f;
            Carry(floor, stairs);
            if (floor != Hall)
            {
                // the far world is in before the doors open; a slow device opens them anyway after a few seconds
                float until = Time.unscaledTime + 6f;
                yield return null;
                if (!Up && !loading) StartCoroutine(Load());
                while ((!Up || (floor == Exhibit && show != null && !show.Ready)) && Time.unscaledTime < until) yield return null;
            }
            else if (Up) { Hide(); ResetAir(); }
            yield return new WaitForSecondsRealtime(0.5f);
            riding = false;
            for (float t = 1f; t > 0f; t -= Time.unscaledDeltaTime / 0.8f) { fade = t; yield return null; }
            fade = 0f;
        }

        void Carry(int floor, bool stairs = false)
        {
            SetDown(player.transform, player.GetComponent<CharacterController>(), floor, stairs);
            player.SetSafeSpot(SpotOn(floor, stairs));           // the drop is more than the safety net allows (see WorldPortal)
            player.FaceArrival(YawOn(floor, stairs));
        }

        // ------------------------------------------------------------------ the far world
        IEnumerator Load()
        {
            loading = true;
            var ask = Resources.LoadAsync<WorldVistaData>(Asset);
            yield return ask;
            var colors = Resources.LoadAsync<WorldVistaPaint>(RanchMemory.Tiny ? PaintSmall : Paint);
            yield return colors;
            loading = false;
            if (player != null && FarViewFrom(player.transform.position)) Show(ask.asset as WorldVistaData, colors.asset as WorldVistaPaint, Camera.main, RanchMemory.PlaceReach);
        }

        /// <summary>The build's stills: the far world at once, for this camera, with buildings drawn out to a distance.</summary>
        public bool StillShow(Camera c, float placeReach, bool small = false)
        {
            Show(Resources.Load<WorldVistaData>(Asset), Resources.Load<WorldVistaPaint>(small ? PaintSmall : Paint), c, placeReach);
            Shader.SetGlobalFloat("_VistaNight", 0f);
            if (Up) Air();
            return Up;
        }

        /// <summary>The build's stills: the far land in this season, with this much night.</summary>
        public void StillPaint(Rider.Seasons.Season season, float night)
        {
            stillSeason = season;
            if (Up) PaintNow();
            Shader.SetGlobalFloat("_VistaNight", night);
            if (lamps != null) foreach (var l in lamps) if (l != null) { l.intensity = 2.2f * night; l.enabled = night > 0.02f; }
        }

        public void StillHide() { Hide(); }

        void Show(WorldVistaData set, WorldVistaPaint colors, Camera c, float placeReach)
        {
            if (Up) return;
            if (set == null || colors == null || c == null) { if (c != null) Debug.LogWarning("[World] the tower's far view is missing: " + (set == null ? Asset : Paint)); return; }
            var gs = Resources.Load<Shader>("Vista/VistaGround");
            var ss = Resources.Load<Shader>("Vista/VistaSolid");
            var ts = Resources.Load<Shader>("Vista/VistaTree");
            if (gs == null || ss == null || ts == null) { Debug.LogWarning("[World] the tower's far view has no shader"); return; }
            data = set;
            paint = colors;
            cam = c;
            int size = RanchMemory.Tiny ? 256 : 512;
            art = new RenderTexture(size, size, 0, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB)
            {
                name = "Vista ground", dimension = TextureDimension.Tex2DArray, volumeDepth = 10, useMipMap = true, autoGenerateMips = false,
                filterMode = FilterMode.Trilinear, wrapMode = TextureWrapMode.Repeat, anisoLevel = 4, hideFlags = HideFlags.HideAndDontSave,
            };
            art.Create();
            System.Array.Clear(artFrom, 0, artFrom.Length);
            groundMat = Made(gs);
            groundMat.SetTexture("_LayersA", colors.layersA);
            groundMat.SetTexture("_LayersB", colors.layersB);
            groundMat.SetTexture("_Relief", colors.relief);
            groundMat.SetTexture("_Art", art);
            groundMat.SetFloat("_Half", set.half);
            treeNearMat = Made(ts);
            treeFarMat = Made(ts);
            foreach (var m in new[] { treeNearMat, treeFarMat })
            {
                m.SetVectorArray("_Card", set.cards);
                m.SetVector("_Tower", deck);
            }
            buildingMat = Made(ss);
            copyMat = Made(ss);
            copyMat.SetFloat("_Cull", (float)CullMode.Back);        // a thin wall's two faces lie in one place
            PaintNow();
            paintAt = Time.unscaledTime + 4f;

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
                trees[i] = Piece("Woods", set.trees[i], treeFarMat, set.treeAt[i]);
                land.TryGetValue(set.treeTile[i], out treeLand[i]);
            }
            foreach (var m in set.beyond) Piece("Beyond", m, groundMat);
            for (int i = 0; i < set.beyondTrees.Length; i++) Piece("Beyond woods", set.beyondTrees[i], treeFarMat, set.beyondTreeAt[i]);
            foreach (var m in set.buildings) Piece("Buildings", m, buildingMat);
            copies = new MeshRenderer[set.placedModel.Length];
            copyAway = new float[copies.Length];
            for (int i = 0; i < copies.Length; i++)
            {
                copies[i] = Piece("Building", set.copies[set.placedModel[i]], copyMat, set.placedAt[i]);
                copies[i].transform.rotation = set.placedTurn[i];
                copies[i].transform.localScale = set.placedSize[i];
                copyAway[i] = new Vector2(set.placedAt[i].x - deck.x, set.placedAt[i].z - deck.z).magnitude;
            }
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
            Debug.Log($"[World] tower view up: {ground.Length} land pieces, {trees.Length} woods, {copies.Length} buildings");
        }

        static Material Made(Shader s) => new Material(s) { hideFlags = HideFlags.HideAndDontSave };

        MeshRenderer Piece(string what, Mesh mesh, Material mat, Vector3 at = default)
        {
            var g = new GameObject(what) { hideFlags = HideFlags.DontSave };
            g.transform.SetParent(root.transform, false);
            g.transform.localPosition = at;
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

        /// <summary>The copied land stands in for all the real land, which lies too close under the city's streets to tell
        /// apart from up here. The tower's own piece keeps its real trees; copied trees and buildings start where the real ones end.</summary>
        void Refresh(float placeReach)
        {
            float treeReach = 0f;
            for (int i = 0; i < ground.Length; i++)
            {
                var t = groundLand[i];
                if (!Drawn(t)) continue;
                bool under = Gap(t) <= 0f;
                if (under) treeReach = Mathf.Max(treeReach, t.treeDistance);
                if (!t.drawHeightmap) continue;
                t.drawHeightmap = false;
                t.drawTreesAndFoliage = under;
                undrawn.Add(t);
            }
            for (int i = 0; i < trees.Length; i++)
            {
                var want = Drawn(treeLand[i]) && Gap(treeLand[i]) <= 0f ? treeNearMat : treeFarMat;
                if (trees[i].sharedMaterial != want) trees[i].sharedMaterial = want;
            }
            treeNearMat.SetFloat("_Near", treeReach);
            treeFarMat.SetFloat("_Near", 0f);
            buildingMat.SetFloat("_Near", placeReach);
            for (int i = 0; i < copies.Length; i++)
            {
                bool far = copyAway[i] > placeReach;
                if (copies[i].enabled != far) copies[i].enabled = far;
            }
        }

        /// <summary>How far a piece of land is from the tower (0 under it).</summary>
        float Gap(Terrain t)
        {
            Vector3 o = t.transform.position, size = t.terrainData.size;
            float dx = Mathf.Max(0f, Mathf.Max(o.x - deck.x, deck.x - (o.x + size.x))), dz = Mathf.Max(0f, Mathf.Max(o.z - deck.z, deck.z - (o.z + size.z)));
            return Mathf.Sqrt(dx * dx + dz * dz);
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
            foreach (var t in undrawn) if (t != null) t.drawHeightmap = t.drawTreesAndFoliage = true;
            undrawn.Clear();
            Gone(root);
            Gone(groundMat); Gone(treeNearMat); Gone(treeFarMat); Gone(buildingMat); Gone(copyMat);
            if (art != null) { art.Release(); Gone(art); }
            root = null; art = null; data = null; paint = null; cam = null; lamps = null;
            ground = trees = copies = null; groundLand = treeLand = null; copyAway = null;
            groundMat = treeNearMat = treeFarMat = buildingMat = copyMat = null;
            System.Array.Clear(artFrom, 0, artFrom.Length);
            if (Application.isPlaying) Resources.UnloadUnusedAssets();        // the copy of the world goes back out of memory
        }

        static void Gone(Object o)
        {
            if (o == null) return;
            if (Application.isPlaying) Destroy(o); else DestroyImmediate(o);
        }

        // ------------------------------------------------------------------ colors
        static readonly int TreeAtlas = Shader.PropertyToID("_Atlas"), TreeTint = Shader.PropertyToID("_Tint"),
            BaseMap = Shader.PropertyToID("_BaseMap"), BaseColor = Shader.PropertyToID("_BaseColor");

        /// <summary>The ground textures and the far-tree pictures as the game shows them now, so the far land wears the
        /// same season and style as the land round the tower.</summary>
        void PaintNow()
        {
            var season = Application.isPlaying ? Rider.Seasons.Now : stillSeason;
            var now = new Dictionary<string, Texture>();
            Material leaves = null;
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                foreach (var l in t.terrainData.terrainLayers)
                    if (l != null && l.diffuseTexture != null) now[l.name] = l.diffuseTexture;
                if (leaves == null && t.name.StartsWith("World Tile", System.StringComparison.Ordinal)) leaves = FarLeaves(t.terrainData);
            }
            bool changed = false;
            var was = RenderTexture.active;
            for (int k = 0; k < 10; k++)
            {
                string name = k < data.layerNames.Length ? data.layerNames[k] : "";
                if (!now.TryGetValue(name, out Texture tex) && season != Rider.Seasons.Season.Spring)
                    tex = Resources.Load<Texture2D>("Seasons/world_" + name + "_" + season.ToString().ToLowerInvariant());
                if (tex == null) tex = k < paint.art.Length && paint.art[k] != null ? paint.art[k] : Texture2D.grayTexture;
                if (tex == artFrom[k] && art.IsCreated()) continue;
                Graphics.Blit(tex, art, 0, k);
                artFrom[k] = tex;
                changed = true;
            }
            RenderTexture.active = was;
            if (changed) art.GenerateMips();

            var map = leaves != null && leaves.HasProperty(BaseMap) ? leaves.GetTexture(BaseMap) : null;
            Color tint = leaves != null && leaves.HasProperty(BaseColor) ? leaves.GetColor(BaseColor) : Color.white;
            foreach (var m in new[] { treeNearMat, treeFarMat })
            {
                if (map != null) m.SetTexture(TreeAtlas, map);
                m.SetColor(TreeTint, tint);
            }
            if (map == null) Debug.LogWarning("[World] the tower's far view found no far-tree pictures");
        }

        /// <summary>The material of the game's own far trees (one for every kind), which the seasons and the style dress.</summary>
        static Material FarLeaves(TerrainData land)
        {
            foreach (var p in land.treePrototypes)
            {
                var far = p.prefab != null ? p.prefab.transform.Find("LOD1") : null;
                var r = far != null ? far.GetComponentInChildren<MeshRenderer>(true) : null;
                if (r != null && r.sharedMaterial != null) return r.sharedMaterial;
            }
            return null;
        }
    }
}
