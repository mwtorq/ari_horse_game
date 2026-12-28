using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Backlog
{
    /// <summary>
    /// Mowing (backlog B245, older asks B64 and D1): buy the push reel mower at Mark's Equipment for 10 coins, then
    /// on foot on the ranch pick Mow on the three-dot list (B1509) and walk. The tall grass and wildflowers under the mower are cut down to lawn,
    /// and grow back three game days later. Mowed ground is saved per profile in 9 m blocks (a bit per 2.3 m patch).
    /// The mower model (Resources/Backlog/ReelMower, from Tools/blender/build_mower.py) is loaded only when mowing.
    /// Adds itself to the player when the ranch scene loads.
    /// </summary>
    public class Mowing : MonoBehaviour
    {
        public const string ItemId = "mower";
        /// <summary>Row on the three-dot list (the user, Dec 25: "mow button should be under ellipses", B1509).</summary>
        public const int MenuRow = 15;
        public const int RegrowDays = 3;
        const int Patch = 4, Block = 4;             // detail cells per patch, patches per block side
        const string ListKey = "mow_list", BitsKey = "mow_bits_", DayKey = "mow_day_";

        RanchPlayer player;
        Terrain terrain;
        int lawn = -1, tall = -1, flowers = -1;
        bool mowing;
        Transform mower;
        float tickAt, regrowAt;
        int seenDay = -1, cut, cutToday;
        GUIStyle button;
        readonly Dictionary<int, int[][,]> originals = new Dictionary<int, int[][,]>();   // patch -> layers
        readonly Dictionary<int, int> bits = new Dictionary<int, int>();                   // block -> 16 patch bits

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<Mowing>() != null) return;
            p.gameObject.AddComponent<Mowing>().player = p;
        }

        void Awake() { RanchPlayer.ExtraOver += Over; }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; }

        void Start()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                var protos = t.terrainData.detailPrototypes;
                int l = -1, g = -1, f = -1;
                for (int i = 0; i < protos.Length; i++)
                {
                    string n = protos[i].prototype != null ? protos[i].prototype.name : "";
                    if (n.Contains("GrassLawn")) l = i;
                    else if (n.Contains("GrassTall")) g = i;
                    else if (n.Contains("Wildflower")) f = i;
                }
                if (g < 0) continue;
                terrain = t; lawn = l; tall = g; flowers = f;
                if (t.name == "Terrain") break;                // the ranch tile, built by RanchSceneBuilder
            }
            seenDay = Day;
            try { Load(); }
            catch (System.Exception e) { Debug.LogWarning("[Mowing] could not restore mowed ground: " + e.Message); }
        }

        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));
        int Res => terrain.terrainData.detailResolution;
        int BlocksPerSide => Res / (Patch * Block);

        // ------------------------------------------------------------------ saved blocks

        void Load()
        {
            if (terrain == null) return;
            int n = RanchStore.GetInt(ListKey + "_n", 0);
            var live = new List<int>();
            for (int i = 0; i < n; i++)
            {
                int id = RanchStore.GetInt(ListKey + "_" + i, -1);
                if (id < 0 || live.Contains(id)) continue;
                int b = RanchStore.GetInt(BitsKey + id, 0);
                if (b == 0) continue;
                if (Day - RanchStore.GetInt(DayKey + id, Day) >= RegrowDays) { RanchStore.SetInt(BitsKey + id, 0); continue; }
                live.Add(id);
                bits[id] = b;
                for (int k = 0; k < Block * Block; k++) if ((b & (1 << k)) != 0) CutPatch(PatchOf(id, k));
            }
            for (int i = 0; i < live.Count; i++) RanchStore.SetInt(ListKey + "_" + i, live[i]);
            RanchStore.SetInt(ListKey + "_n", live.Count);
        }

        int PatchOf(int block, int k)
        {
            int bps = BlocksPerSide, pps = bps * Block;
            int bx = block % bps, by = block / bps;
            return (by * Block + k / Block) * pps + bx * Block + k % Block;
        }

        void Remember(int patch)
        {
            int bps = BlocksPerSide, pps = bps * Block;
            int px = patch % pps, py = patch / pps;
            int id = (py / Block) * bps + px / Block, k = (py % Block) * Block + px % Block;
            bits.TryGetValue(id, out int b);
            if (b == 0)
            {
                int n = RanchStore.GetInt(ListKey + "_n", 0);
                RanchStore.SetInt(ListKey + "_" + n, id);
                RanchStore.SetInt(ListKey + "_n", n + 1);
            }
            b |= 1 << k;
            bits[id] = b;
            RanchStore.SetInt(BitsKey + id, b);
            RanchStore.SetInt(DayKey + id, Day);                // the whole block regrows together
        }

        /// <summary>A game day passed: blocks mowed three days ago grow back.</summary>
        void Regrow()
        {
            var done = new List<int>();
            foreach (var kv in bits)
            {
                if (Day - RanchStore.GetInt(DayKey + kv.Key, Day) < RegrowDays) continue;
                for (int k = 0; k < Block * Block; k++) if ((kv.Value & (1 << k)) != 0) GrowPatch(PatchOf(kv.Key, k));
                RanchStore.SetInt(BitsKey + kv.Key, 0);
                done.Add(kv.Key);
            }
            foreach (int id in done) bits.Remove(id);
        }

        // ------------------------------------------------------------------ grass

        bool PatchAt(Vector3 world, out int patch)
        {
            patch = -1;
            if (terrain == null) return false;
            var td = terrain.terrainData;
            Vector3 local = world - terrain.transform.position;
            float u = local.x / td.size.x, v = local.z / td.size.z;
            if (u < 0f || v < 0f || u >= 1f || v >= 1f) return false;
            int pps = BlocksPerSide * Block;
            int px = Mathf.Clamp((int)(u * Res) / Patch, 0, pps - 1), py = Mathf.Clamp((int)(v * Res) / Patch, 0, pps - 1);
            patch = py * pps + px;
            return true;
        }

        bool IsCut(int patch)
        {
            int bps = BlocksPerSide, pps = bps * Block;
            int px = patch % pps, py = patch / pps;
            bits.TryGetValue((py / Block) * bps + px / Block, out int b);
            return (b & (1 << ((py % Block) * Block + px % Block))) != 0;
        }

        void CutPatch(int patch)
        {
            if (originals.ContainsKey(patch)) return;
            var td = terrain.terrainData;
            int pps = BlocksPerSide * Block, x = (patch % pps) * Patch, y = (patch / pps) * Patch;
            int layers = td.detailPrototypes.Length;
            var keep = new int[layers][,];
            for (int l = 0; l < layers; l++) keep[l] = td.GetDetailLayer(x, y, Patch, Patch, l);
            originals[patch] = keep;
            // Tall grass and flowers go; the cut stems leave a little more short lawn in their place.
            if (lawn >= 0)
            {
                var lw = (int[,])keep[lawn].Clone();
                for (int i = 0; i < Patch; i++)
                    for (int j = 0; j < Patch; j++)
                        lw[i, j] = Mathf.Min(lw[i, j] + keep[tall][i, j] / 3, 255);
                td.SetDetailLayer(x, y, lawn, lw);
            }
            var none = new int[Patch, Patch];
            td.SetDetailLayer(x, y, tall, none);
            if (flowers >= 0) td.SetDetailLayer(x, y, flowers, none);
        }

        void GrowPatch(int patch)
        {
            if (!originals.TryGetValue(patch, out var keep)) return;
            var td = terrain.terrainData;
            int pps = BlocksPerSide * Block, x = (patch % pps) * Patch, y = (patch / pps) * Patch;
            for (int l = 0; l < keep.Length; l++) td.SetDetailLayer(x, y, l, keep[l]);
            originals.Remove(patch);
        }

        // ------------------------------------------------------------------ mowing

        bool CanMow => player != null && !player.Riding && RanchWallet.Count(ItemId) > 0 && terrain != null
                       && !HorseDealer.IsOpen && !RanchMap.IsOpen && RanchClock.Indoor <= 0f && player.AtOwnRanch;

        // Mow is offered only while you stand on grass (user, Dec 28, 2026: "Mow should only show when you're on grass",
        // B1837): not on a path, a floor, the barn's straw or the road. Once you mow, crossing a path does not stop you.
        bool OnGrass
        {
            get
            {
                if (Time.unscaledTime < grassAt) return onGrass;
                grassAt = Time.unscaledTime + 0.3f;
                var under = GameSound.SurfaceProbe.At(player.transform.position);
                return onGrass = under == GameSound.Surface.Grass || under == GameSound.Surface.DryGrass;
            }
        }
        float grassAt;
        bool onGrass;
        bool Offered => mowing || (CanMow && OnGrass);

        void Update()
        {
            if (terrain == null) return;
            if (Time.time > regrowAt)
            {
                regrowAt = Time.time + 10f;
                if (Day != seenDay) { seenDay = Day; cutToday = 0; Regrow(); }
            }
            if (mowing && !CanMow) Stop();
            if (!mowing) return;
            PlaceMower();
            if (Time.time < tickAt) return;
            tickAt = Time.time + 0.12f;
            // The reel is 46 cm wide: cut under its middle and both ends.
            Vector3 c = mower.position, side = mower.right * 0.22f;
            int fresh = 0;
            foreach (var p in new[] { c, c - side, c + side })
            {
                if (!PatchAt(p, out int patch) || IsCut(patch)) continue;
                CutPatch(patch);
                Remember(patch);
                fresh++;
            }
            if (fresh == 0) return;
            cut += fresh;
            cutToday += fresh;
            if (cut >= 25)
            {
                cut -= 25;
                RanchWallet.Earn(0, 1);
                RanchWallet.Add("cut_grass", 1);      // clippings for the backpack: Mark buys them (Economy.Goods, B80)
            }
            if (cutToday == 40) player.Did("mow");
        }

        void PlaceMower()
        {
            Vector3 fwd = player.transform.forward;      // the way you face, not the camera (B1526)
            fwd.y = 0f;
            if (fwd.sqrMagnitude < 0.01f) fwd = transform.forward;
            fwd.Normalize();
            Vector3 at = transform.position + fwd * 1.4f;
            float ground = transform.position.y - 0.9f;
            if (Physics.Raycast(at + Vector3.up * 1.5f, Vector3.down, out var hit, 4f, ~0, QueryTriggerInteraction.Ignore)
                && hit.collider.GetComponentInParent<RanchPlayer>() == null)
                ground = hit.point.y;
            else ground = terrain.SampleHeight(at) + terrain.transform.position.y;
            mower.SetPositionAndRotation(new Vector3(at.x, ground, at.z), Quaternion.LookRotation(fwd, Vector3.up));
            player.HoldAt(mower.TransformPoint(new Vector3(-0.21f, 1f, -1.02f)), mower.TransformPoint(new Vector3(0.21f, 1f, -1.02f)));
        }

        void StartMowing()
        {
            if (mower == null)
            {
                var prefab = Resources.Load<GameObject>("Backlog/ReelMower");
                if (prefab == null) { Debug.LogWarning("[Mowing] ReelMower missing from Resources"); return; }
                mower = Instantiate(prefab).transform;
                mower.name = "ReelMower";
                foreach (var col in mower.GetComponentsInChildren<Collider>(true)) Destroy(col);
            }
            mower.gameObject.SetActive(true);
            mowing = true;
            PlaceMower();
        }

        void Stop()
        {
            mowing = false;
            if (mower != null) mower.gameObject.SetActive(false);
        }

        // ------------------------------------------------------------------ button

        bool Over(Vector2 gui) => Ranch.RanchHud.MenuOpen && Offered && Ranch.RanchHud.MenuSlot(MenuRow).Contains(gui);

        void OnGUI()
        {
            if (!Ranch.RanchHud.MenuOpen || !Offered) return;
            if (button == null) button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            button.fontSize = Mathf.Max(12, Ranch.RanchHud.FontBase / 38);
            GUI.color = new Color(1f, 1f, 1f, 0.92f);
            if (Ranch.RanchHud.Button(Ranch.RanchHud.MenuSlot(MenuRow), mowing ? "Stop mowing" : "Mow", button))
            {
                Ranch.RanchHud.MenuOpen = false;
                if (mowing) Stop(); else StartMowing();
            }
            GUI.color = Color.white;
        }
    }
}
