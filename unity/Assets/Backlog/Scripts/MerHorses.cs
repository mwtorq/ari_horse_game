using System.Collections.Generic;
using Breeds;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;
using World;

namespace Backlog
{
    /// <summary>
    /// Mer-horses in the hidden sea city (backlog B109; B110 mer treats; world-map-guide "Systems" 3, 4 and 6).
    /// A mer-horse is a horse with four equine legs, a unicorn's spiral horn and a mermaid's fluke in place of the
    /// tail hair: not a hippocampus. Three live loose in the mer-city (reached through the NW cave) and nowhere
    /// else. They won't take hay or land treats: pick kelp from the kelp beds in the city and hand it to one until it
    /// trusts you, then ride it there. A mer-horse can't leave the sea: ride it toward the cave and it turns back.
    /// Once you own one, Mary's Treats sells kelp-crunch mer treats.
    ///
    /// Each mer-horse is a copy of a herd Arabian (on the Paint rig since B481), so it shares that horse's meshes, textures
    /// and animations (little extra memory on the 3 GB iPad); its horn and fluke are small meshes made here and
    /// fixed to the head and tail bones. Taming and where it was left are kept per profile by RanchHorse (by name).
    /// Needs no scene-build step: it adds itself when the ranch scene loads.
    /// </summary>
    public class MerHorses : MonoBehaviour
    {
        public const string Kelp = "kelp", MerTreat = "mertreat", OwnedKey = "mer_owned";
        public const int KelpMax = 10, Count = 3;
        // Mer-horses for sale at the Kelp Stables, one of each color (user, Dec 25, 2026: "can buy merhorses underwater,
        // cost much more - 2000 to 2500 coins"; B1537). They are MerHorse4 to MerHorse6; a bought one is simply tamed.
        static readonly int[] Prices = { 2000, 2250, 2500 };
        const string StablesName = "Kelp Stables";
        // "require special treats to grow bond before taming them" (B1537): ten mer treats for a full bond; kelp and
        // strokes only make a start.
        const float TreatBond = 0.1f, KelpBond = 0.05f, KelpBondMax = 0.3f, StartCap = 0.2f;
        const int TreatPack = 6, TreatPrice = 30;
        // "They are very fast swimmers" (B1537): a gallop of about 17 m/s under the sea, where a land horse keeps to a trot.
        const float SwimPace = 1.5f, EdgePace = 0.33f;
        /// <summary>How far off the sea floor a mer-horse swims (user, Dec 27, 2026: "merhorses need to swim - not very
        /// high, but off the sea floor"; B1819).</summary>
        public const float SwimLift = 0.6f;
        const string Template = "Arabian";
        static readonly string[] Kinds = { "mare", "stallion", "mare" };
        static readonly string[] CoatNames = { "Sea-green mer-horse", "Silver-blue mer-horse", "Pearl mer-horse" };
        // Sea colors over the dapple gray coat, light enough for the deep sea light (Dec 23), with darker manes and fins.
        static readonly Color[] CoatTints = { new Color(0.86f, 0.98f, 0.94f), new Color(0.80f, 0.88f, 1.06f), new Color(1.06f, 1.06f, 1.04f) };
        static readonly Color[] HairTints = { new Color(0.20f, 0.55f, 0.55f), new Color(0.22f, 0.32f, 0.66f), new Color(0.50f, 0.70f, 0.80f) };
        static readonly Color[] FinTints = { new Color(0.16f, 0.60f, 0.56f), new Color(0.26f, 0.40f, 0.90f), new Color(0.62f, 0.80f, 0.95f) };

        // The skin over the croup, where the fluke grows out of it (Dec 25).
        static readonly Color[] RootTints = { new Color(0.40f, 0.62f, 0.61f), new Color(0.37f, 0.55f, 0.70f), new Color(0.84f, 0.84f, 0.81f) };

        RanchPlayer player;
        readonly List<RanchHorse> horses = new List<RanchHorse>();
        readonly List<Vector3> kelpBeds = new List<Vector3>();
        RanchHorse near, asking;             // asking: the one for sale whose Buy button was pressed once
        bool nearKelp, nearStables;
        Vector3 stables;
        bool hasStables;
        static Vector3 cityCenter;
        static float cityRadius;
        float nearAt, careAt;
        string said = "";
        float saidUntil;
        GUIStyle button, note;
        static Transform root;

        public static bool IsMerHorse(RanchHorse h) => h != null && h.gameObject.name.StartsWith("MerHorse");

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        // Before any Start, like the bought horses, so RanchHorse.Start draws a sea coat from our coat list.
        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<MerHorses>() != null) return;
            var m = p.gameObject.AddComponent<MerHorses>();
            m.player = p;
            root = null;
            try { m.SpawnAll(); }
            catch (System.Exception e) { Debug.LogError("[MerHorses] could not place the mer-horses: " + e); }
        }

        void Awake() { RanchPlayer.ExtraOver += Over; RanchPlayer.RefuseFood += Refuse; RanchPlayer.SeaStall = ToStables; }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; RanchPlayer.RefuseFood -= Refuse; if (RanchPlayer.SeaStall == ToStables) RanchPlayer.SeaStall = null; }

        /// <summary>"Send to stall" for a mer-horse of yours (user, Dec 27, 2026: "needs to go to stable in the sea";
        /// B1824): it goes to a free stall of the Kelp Stables and stays there. Returns the line to show.</summary>
        string ToStables(RanchHorse h)
        {
            string who = h.Needs != null ? h.Needs.displayName : "The mer-horse";
            if (!StableSpots(out var three, out float yaw)) return who + " stays here in the sea.";
            // The fourth stall is never used for sale; then any stall whose sale horse has been bought.
            var free = new List<Vector3> { three[2] + (three[2] - three[1]) };
            free.AddRange(three);
            foreach (var s in free)
            {
                Vector3 spot = s;
                spot.y = three[0].y;
                bool taken = false;
                foreach (var o in horses)
                    if (o != null && o != h && o.gameObject.activeInHierarchy
                        && (new Vector2(o.transform.position.x - spot.x, o.transform.position.z - spot.z).sqrMagnitude < 1.5f * 1.5f
                            || new Vector2(o.home.x - spot.x, o.home.z - spot.z).sqrMagnitude < 1f && o.homeRadius < 2f)) taken = true;
                if (taken) continue;
                h.PlaceAt(spot + Vector3.up * 0.1f, yaw);
                h.home = spot;
                h.homeRadius = 0.8f;
                h.SetSafeSpot(spot);
                Physics.SyncTransforms();
                return who + " is in a stall at the Kelp Stables now.";
            }
            return "Every stall at the Kelp Stables is taken.";
        }

        /// <summary>One of the three at the Kelp Stables that has not been bought yet.</summary>
        public static bool ForSale(RanchHorse h) => IsMerHorse(h) && !h.Tamed && Number(h) > Count;
        static int Number(RanchHorse h) => int.TryParse(h.gameObject.name.Substring("MerHorse".Length), out int n) ? n : 0;
        static int PriceOf(RanchHorse h) => Prices[Mathf.Clamp(Number(h) - Count - 1, 0, Prices.Length - 1)];

        static string BondKey(RanchHorse h) => "mer_bond_" + h.gameObject.name;
        static float Bond(RanchHorse h) => RanchStore.GetFloat(BondKey(h), 0f);

        /// <summary>The three stalls at the Kelp Stables where the mer-horses for sale stand, facing out toward the city.
        /// False when the scene has no such place.</summary>
        public static bool StableSpots(out Vector3[] spots, out float yaw)
        {
            spots = new Vector3[Prices.Length];
            yaw = 0f;
            var sea = FindFirstObjectByType<WorldSea>();
            var map = FindFirstObjectByType<WorldMap>(FindObjectsInactive.Include);
            if (sea == null || map == null || map.places == null) return false;
            WorldMap.Place at = null;
            foreach (var p in map.places) if (p != null && p.name == StablesName) at = p;
            if (at == null) return false;
            var mid = new Vector3(at.x, 0f, at.z);
            Vector3 fwd = sea.cityCenter - mid;
            fwd.y = 0f;
            if (fwd.sqrMagnitude < 1f) return false;
            fwd.Normalize();
            yaw = Mathf.Atan2(fwd.x, fwd.z) * Mathf.Rad2Deg;
            Vector3 side = Vector3.Cross(Vector3.up, fwd);
            float[] stall = { -4.95f, -1.65f, 1.65f };       // stall middles of the MerStable model; the fourth is free
            for (int i = 0; i < spots.Length; i++)
            {
                Vector3 s = mid + side * stall[i] + fwd * 0.3f;
                float floor = WorldSea.GroundAt(s);
                s.y = floor + 0.14f;                          // the stable's tiled floor
                // From under the shell roof down onto the tiles.
                if (Physics.Raycast(new Vector3(s.x, floor + 2.6f, s.z), Vector3.down, out var hit, 3f, ~0, QueryTriggerInteraction.Ignore)
                    && Mathf.Abs(hit.point.y - floor) < 0.5f) s.y = hit.point.y;
                spots[i] = s;
            }
            return true;
        }

        static string Refuse(RanchHorse h) =>
            ForSale(h) ? "This one is for sale. Buy it here at the Kelp Stables." :
            IsMerHorse(h) ? "Mer-horses won't eat land food. Mer treats from the Kelp Stables grow its bond." : null;

        // ------------------------------------------------------------------ making them

        static RanchHorse FindTemplate()
        {
            RanchHorse best = null;
            foreach (var hb in FindObjectsByType<HorseBreed>(FindObjectsInactive.Include, FindObjectsSortMode.InstanceID))
            {
                if (hb == null || hb.breed != Template) continue;
                var h = hb.GetComponent<RanchHorse>();
                if (h == null || !h.wild) continue;
                bool young = h.kind == "colt" || h.kind == "filly";
                if (best == null || (!young && (best.kind == "colt" || best.kind == "filly"))) best = h;
            }
            return best;
        }

        /// <summary>Open sea-city street ground near a point: a ray from above that lands within a meter and a half
        /// of the sea floor (not on a roof).</summary>
        public static bool Street(Vector3 at, out Vector3 spot)
        {
            float floor = WorldSea.GroundAt(at);
            spot = new Vector3(at.x, floor, at.z);
            if (Physics.Raycast(new Vector3(at.x, floor + 25f, at.z), Vector3.down, out var hit, 40f, ~0, QueryTriggerInteraction.Ignore))
            {
                if (Mathf.Abs(hit.point.y - floor) > 1.5f) return false;
                spot.y = hit.point.y;
            }
            // Room for a horse: a capsule from 0.45 m up (clear of the street itself) to head height.
            return !Physics.CheckCapsule(spot + Vector3.up * 1.05f, spot + Vector3.up * 1.7f, 0.6f, ~0, QueryTriggerInteraction.Ignore);
        }

        void SpawnAll()
        {
            var sea = FindFirstObjectByType<WorldSea>();
            if (sea == null || sea.cityRadius <= 0f) return;
            var src = FindTemplate();
            if (src == null) { Debug.LogWarning("[MerHorses] no herd Arabian to copy"); return; }
            Vector3 c = sea.cityCenter;
            cityCenter = c;
            cityRadius = sea.cityRadius;
            for (int i = 0; i < Count; i++)
            {
                Vector3 spot = Vector3.zero;
                bool found = false;
                for (int k = 0; k < 24 && !found; k++)
                {
                    float a = (i * 120f + k * 37f) * Mathf.Deg2Rad, r = sea.cityRadius * (0.25f + 0.04f * k);
                    found = Street(c + new Vector3(Mathf.Sin(a), 0f, Mathf.Cos(a)) * r, out spot);
                }
                if (!found) Street(c, out spot);
                if (Market.HorseLedger.Sold("MerHorse" + (i + 1))) continue;     // sold: gone for good (B1823)
                var h = Make(src, i, spot, Random.Range(0f, 360f));
                if (h != null) horses.Add(h);
            }
            if (StableSpots(out var stalls, out float stallYaw))
            {
                hasStables = true;
                stables = (stalls[0] + stalls[stalls.Length - 1]) * 0.5f;
                for (int i = 0; i < stalls.Length; i++)
                {
                    if (Market.HorseLedger.Sold("MerHorse" + (Count + i + 1))) continue;
                    var h = Make(src, Count + i, stalls[i], stallYaw);
                    if (h == null) continue;
                    if (ForSale(h)) h.held = true;            // stands in its stall until it is bought
                    horses.Add(h);
                }
            }
            if (horses.Count > 0) RanchHorse.Roster++;          // the player and the gates gather horses again
            Debug.Log("[MerHorses] placed " + horses.Count + " mer-horses in the sea city");
        }

        static RanchHorse Make(RanchHorse src, int i, Vector3 at, float yaw)
        {
            if (root == null) root = new GameObject("MerHorses").transform;
            // Copied under an inactive holder so Awake (which loads saved needs by name) runs after it is renamed.
            var hold = new GameObject("MerHold");
            hold.SetActive(false);
            var go = Instantiate(src.gameObject, at + Vector3.up * 0.1f, Quaternion.Euler(0f, yaw, 0f), hold.transform);
            go.name = "MerHorse" + (i + 1);
            go.SetActive(true);
            var h = go.GetComponent<RanchHorse>();
            var hb = go.GetComponent<HorseBreed>();
            if (hb != null) hb.breed = "Mer-horse";            // keeps the Arabian build, but not an Arabian to copy or sell
            LongMane(hb);
            h.wild = true;
            h.herd = null;
            h.kind = Kinds[i % Kinds.Length];
            h.home = at;
            h.homeRadius = 12f;
            Texture2D gray = null;
            if (src.coatTextures != null)
                for (int k = 0; k < src.coatTextures.Length; k++)
                    if (src.coatNames != null && k < src.coatNames.Length && src.coatNames[k].ToLowerInvariant().Contains("gray")) gray = src.coatTextures[k];
            // Dappled like light through water (Dec 23): the dapple gray coat of a herd Andalusian or Percheron.
            foreach (var other in new[] { "Andalusian", "Percheron" })
            {
                var t = HorseDealer.Template(other);
                if (t == null || t.coatTextures == null || t.coatNames == null) continue;
                for (int k = 0; k < t.coatTextures.Length && k < t.coatNames.Length; k++)
                    if (t.coatNames[k].ToLowerInvariant().Contains("dapple") && t.coatTextures[k] != null) { gray = t.coatTextures[k]; break; }
                if (gray != null && gray.name.Contains("dapple")) break;
            }
            h.coatNames = (string[])CoatNames.Clone();
            h.coatTints = (Color[])CoatTints.Clone();
            h.hairTints = (Color[])HairTints.Clone();
            // A sea-creature skin (Dec 23): blue-green, countershaded, finely scaled (Tools/blender/mer_skin.py).
            var skin = Resources.Load<Texture2D>("Backlog/mer_skin");
            if (skin != null) gray = skin;
            h.coatTextures = new[] { gray, gray, PearlSkin(gray) };
            h.coatIndex = i % CoatNames.Length;
            RanchStore.SetInt("ranch_coat_" + go.name, i % CoatNames.Length);   // one of each color
            foreach (var an in go.GetComponentsInChildren<Animator>(true)) an.enabled = true;
            foreach (var r in go.GetComponentsInChildren<Renderer>(true)) r.enabled = true;
            h.enabled = true;
            h.LoadTamed();
            if (h.AtRanch) h.SeaHome();        // one sent to a ranch stall before B1824 comes back to the sea
            h.seaOnly = true;
            h.seaPace = SwimPace;
            h.seaLift = SwimLift;
            if (!h.Tamed)
            {
                float bond = Bond(h);
                h.trustCap = Mathf.Max(StartCap, bond);
                h.Befriend(bond, 1f);                          // the bond grown in earlier games
            }
            if (h.Tamed && h.LooseSpot(out Vector3 left, out float leftYaw) && WorldSea.InMerCity(left))
            {
                left.y = WorldSea.GroundAt(left);
                if (Physics.Raycast(left + Vector3.up * 3f, Vector3.down, out var hit, 8f, ~0, QueryTriggerInteraction.Ignore)) left.y = hit.point.y;
                go.transform.SetPositionAndRotation(left + Vector3.up * 0.1f, Quaternion.Euler(0f, leftYaw, 0f));
            }
            go.transform.SetParent(root, true);
            Destroy(hold);
            Dress(h, FinTints[i % FinTints.Length]);
            return h;
        }

        const float HornLean = 44f;          // degrees from the forehead's outward direction toward the poll

        /// <summary>Swaps the tail hair for a fluke and adds the horn. Works in the editor too (CI stills).</summary>
        public static void Dress(RanchHorse h, Color fin)
        {
            SkinnedMeshRenderer coat = null;
            foreach (var smr in h.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                var m = smr.sharedMaterial;
                string n = m != null ? m.name.ToLowerInvariant() : "";
                bool tail = false;
                foreach (var b in smr.bones) if (b != null && b.name.Contains("tail_hair")) { tail = true; break; }
                if (n.Contains("hair") && tail) smr.enabled = false;
                if (n.Contains("coat") && coat == null) coat = smr;
            }
            if (coat == null || coat.sharedMesh == null) return;
            // A wet, pearly sheen on the coat (RanchHorse.ApplyCoat keeps other block values when it sets the coat).
            {
                var block = new MaterialPropertyBlock();
                var cm = coat.sharedMaterials;
                for (int i = 0; i < cm.Length; i++)
                {
                    if (cm[i] == null || !cm[i].name.ToLowerInvariant().Contains("coat")) continue;
                    coat.GetPropertyBlock(block, i);
                    block.SetFloat("_Smoothness", 0.62f);
                    coat.SetPropertyBlock(block, i);
                }
            }
            var bones = coat.bones;
            var binds = coat.sharedMesh.bindposes;
            int head = -1, nose = -1, neck = -1, dock = -1, dock2 = -1, hair = -1;
            for (int i = 0; i < bones.Length && i < binds.Length; i++)
            {
                if (bones[i] == null) continue;
                string n = bones[i].name;
                // Akhal-Teke rig, or the Paint rig the Arabian is built on since Dec 22, 2026 (B481). The Paint rig
                // has no neck bone at the Akhal one's spot, so its size comes from the horse's scale.
                if (n.StartsWith("DEF-head") || n.StartsWith("BN_Head_00")) head = i;
                else if (n.StartsWith("BN_Head_01")) nose = i;
                else if (n.StartsWith("DEF-neck_05")) neck = i;
                else if (n.StartsWith("DEF-tail_06") || n.StartsWith("BN_Tail_00")) dock = i;   // the tail root, at the croup (Dec 23)
                else if (n.StartsWith("BN_Tail_02")) dock2 = i;
                else if (n.StartsWith("DEF-tail_07") || (n.StartsWith("BN_Tail_04") && !n.Contains("end"))) hair = i;
            }
            if (dock < 0) dock = dock2;   // a coat skinned without the tail root: the old spot
            if (head < 0 || dock < 0) return;
            // On the Paint rig the tail hair is part of the mane mesh, so it can't be switched off: fold the hair
            // past the dock away instead (the fluke hangs on the dock bone, above it).
            // Every transform of the horse: the coat mesh's own bone list leaves out the bones only the hair uses.
            foreach (var t in h.GetComponentsInChildren<Transform>(true))
                if (t.name.StartsWith("BN_Tail_01")) t.localScale = Vector3.one * 0.02f;   // the whole hanging tail folds away
            // Editor stills: skin from the bones as they are now, not from the last player-loop update.
            if (!Application.isPlaying)
                foreach (var smr in h.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
            Matrix4x4 BindWorld(int i) => coat.transform.localToWorldMatrix * binds[i].inverse;
            Matrix4x4 headW = BindWorld(head), dockW = BindWorld(dock);
            Vector3 headP = headW.GetColumn(3), dockP = dockW.GetColumn(3);
            float k = neck >= 0 ? Vector3.Distance(headP, (Vector3)BindWorld(neck).GetColumn(3)) / 0.0945f : h.transform.lossyScale.y;
            if (k < 0.3f || k > 3f) k = h.transform.lossyScale.y;
            Vector3 fwd = h.transform.forward, up = h.transform.up;

            var baseMat = coat.sharedMaterial;
            // Horn: a pearly spiral, rising from the forehead and leaning forward. Ivory with a soft glow and a deep
            // groove (Dec 25): the brighter white one read as a flat cone in the stills.
            Vector3 axis = (up * Mathf.Cos(35f * Mathf.Deg2Rad) + fwd * Mathf.Sin(35f * Mathf.Deg2Rad)).normalized;
            // The model's bind pose has the head tucked down to graze, so a horn set upright there leaned far back
            // once the horse lifted its head (user, Dec 26: "Merhorse horns lean back instead of up"; B1753). It is
            // set from the face instead: between the forehead's outward direction and the line from nose to poll,
            // which stands near upright, a little forward, at the head carriage of standing, trotting and galloping.
            if (nose >= 0)
            {
                Vector3 face = (Vector3)BindWorld(nose).GetColumn(3) - headP;      // from the poll down the face
                face -= h.transform.right * Vector3.Dot(face, h.transform.right);
                if (face.sqrMagnitude > 1e-6f)
                {
                    face.Normalize();
                    Vector3 brow = Vector3.Cross(face, h.transform.right);         // out of the forehead
                    axis = (brow * Mathf.Cos(HornLean * Mathf.Deg2Rad) - face * Mathf.Sin(HornLean * Mathf.Deg2Rad)).normalized;
                }
            }
            Vector3 hornAt = headP + fwd * (0.07f * k) + up * (0.075f * k) - axis * (0.025f * k);
            var horn = Part("MerHorn", HornMesh(0.40f * k, 0.040f * k), Mat(baseMat, null, new Color(0.93f, 0.88f, 0.78f), 0.62f, 0.28f));
            Fix(horn, bones[head], headW, Matrix4x4.TRS(hornAt, Quaternion.FromToRotation(Vector3.up, axis), Vector3.one));
            // Fluke: from the end of the dock, back along the tail and flaring into two lobes.
            // Carried out behind and a little down, like a fish's tail. (The Paint rig's tail bones hang straight
            // down, so following them left the fluke dangling flat against the hocks: user, Dec 23.)
            Vector3 along = (-fwd * 0.95f - up * 0.28f).normalized;
            if (hair >= 0 && !Application.isPlaying) Debug.Log("[Backlog] mer fluke carried back, tail bones hang " + Vector3.Angle(((Vector3)BindWorld(hair).GetColumn(3) - dockP), -up).ToString("0") + " deg from down");
            // The blades spread to the horse's left and right and arch over, so from behind the whole fan shows
            // instead of its thin edge (Dec 25).
            // Its root starts a little inside the croup, so it grows out of the body and doesn't sit on it like a cap (Dec 25).
            // Cross(right, along) is up: the other order is down, and the fan then arched upward and showed only its edge (B1314).
            var fluke = Part("MerFluke", FlukeMesh(0.86f * k), FinMat(baseMat, fin));
            fluke.GetComponent<MeshRenderer>().sharedMaterials = new[] { FinMat(baseMat, fin), BladeMat(baseMat, fin) };   // the stalk is solid, the blades let light through
            Fix(fluke, bones[dock], dockW, Matrix4x4.TRS(dockP - along * (0.10f * k) - up * (0.035f * k), Quaternion.LookRotation(along, Vector3.Cross(h.transform.right, along).normalized), Vector3.one));
            if (Application.isPlaying) fluke.gameObject.AddComponent<MerFlukeSway>().body = h.transform;   // beats as it moves
            if (Application.isPlaying && h.GetComponent<MerManeDrift>() == null) h.gameObject.AddComponent<MerManeDrift>();   // mane drifts in the current
            if (h.GetComponent<MerSwimPose>() == null) h.gameObject.AddComponent<MerSwimPose>();   // legs tuck when it swims
        }

        /// <summary>A longer, flowing sea mane than the Arabian it is copied from (Dec 23). Before the copy wakes up,
        /// so HorseBreed takes it as the mane's own scale.</summary>
        static void LongMane(HorseBreed hb)
        {
            if (hb == null || hb.bones == null) return;
            if (hb.scale == null) hb.scale = new float[0];
            int had = hb.scale.Length;
            if (had < hb.bones.Length)
            {
                System.Array.Resize(ref hb.scale, hb.bones.Length);
                for (int i = had; i < hb.scale.Length; i++) hb.scale[i] = 1f;   // bones with no scale edit stay as they are
            }
            for (int i = 0; i < hb.bones.Length; i++)
                if (hb.bones[i] != null && hb.bones[i].name.StartsWith("BN_Hair_0"))
                    hb.scale[i] *= 1.35f;
            // The Arabian's high tail carriage lifted the fluke like a flag (seen once the still posed the bones,
            // Dec 23): a mer-horse trails its fluke, so the tail keeps its own angle.
            if (hb.pitch != null)
                for (int i = 0; i < hb.bones.Length && i < hb.pitch.Length; i++)
                    if (hb.bones[i] != null && hb.bones[i].name.StartsWith("BN_Tail")) hb.pitch[i] = 0f;
        }

        static Transform Part(string name, Mesh mesh, Material mat)
        {
            var go = new GameObject(name);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = go.AddComponent<MeshRenderer>();
            r.sharedMaterial = mat;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.On;
            return go.transform;
        }

        /// <summary>Hangs a part on a bone. Both poses are taken in the bind pose, so the part sits right whatever
        /// the copied horse was doing when it was copied.</summary>
        static void Fix(Transform part, Transform bone, Matrix4x4 boneBindWorld, Matrix4x4 partBindWorld)
        {
            if (bone == null) return;
            Matrix4x4 local = boneBindWorld.inverse * partBindWorld;
            part.SetParent(bone, false);
            part.localPosition = local.GetColumn(3);
            part.localRotation = Quaternion.LookRotation(local.GetColumn(2), local.GetColumn(1));
            part.localScale = local.lossyScale;      // undoes the bone's own scale: the part keeps the size it was built at
        }

        static readonly Dictionary<string, Material> mats = new Dictionary<string, Material>();

        static Material Mat(Material from, Texture2D tex, Color color, float smooth, float glow = 0f)
        {
            string key = (from != null ? from.name : "") + (tex != null ? tex.name : "") + ColorUtility.ToHtmlStringRGB(color) + glow.ToString("0.00");
            if (mats.TryGetValue(key, out var m) && m != null) return m;
            m = from != null ? new Material(from) : new Material(Shader.Find("Universal Render Pipeline/Lit"));
            m.name = "mer_part";
            m.SetTexture("_BaseMap", tex != null ? tex : Texture2D.whiteTexture);
            m.SetColor("_BaseColor", color);
            if (m.HasProperty("_BumpMap")) { m.SetTexture("_BumpMap", null); m.DisableKeyword("_NORMALMAP"); }
            if (m.HasProperty("_Smoothness")) m.SetFloat("_Smoothness", smooth);
            // A soft inner glow (Dec 23): the horn and fins catch the sea lamps' light in the dark water.
            if (glow > 0f && m.HasProperty("_EmissionColor"))
            {
                m.EnableKeyword("_EMISSION");
                m.SetColor("_EmissionColor", color * glow);
                m.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
            }
            mats[key] = m;
            return m;
        }

        /// <summary>The fluke's own material: the horse's skin color at the root, turning into the fin color along the
        /// stalk, with a glow only out in the blades. One flat glowing color made it look stuck on (Dec 25).</summary>
        static Material FinMat(Material from, Color fin)
        {
            string key = "fin" + (from != null ? from.name : "") + ColorUtility.ToHtmlStringRGB(fin);
            if (mats.TryGetValue(key, out var had) && had != null) return had;
            int which = Mathf.Max(0, System.Array.IndexOf(FinTints, fin));
            FinTextures(RootTints[which], fin, out var skin, out var glow);
            // A copy of its own: Mat keeps one material per color, and this one gets a glow picture.
            var m = new Material(Mat(from, skin, Color.white, 0.55f, 0.6f)) { name = "mer_fin" };
            m.SetTexture("_BaseMap", skin);
            if (m.HasProperty("_EmissionMap")) m.SetTexture("_EmissionMap", glow);
            mats[key] = m;
            return m;
        }

        /// <summary>The blades: the same pictures, see-through between the rays. The blend is set by values alone, with no
        /// shader keyword, because a keyword that no saved material uses is left out of the phone builds.</summary>
        static Material BladeMat(Material from, Color fin)
        {
            string key = "blade" + (from != null ? from.name : "") + ColorUtility.ToHtmlStringRGB(fin);
            if (mats.TryGetValue(key, out var had) && had != null) return had;
            var m = new Material(FinMat(from, fin)) { name = "mer_fin_blade" };
            m.DisableKeyword("_ALPHATEST_ON");
            m.SetFloat("_AlphaClip", 0f);
            m.SetFloat("_Surface", 1f);
            m.SetFloat("_SrcBlend", (float)UnityEngine.Rendering.BlendMode.SrcAlpha);
            m.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
            m.SetFloat("_ZWrite", 1f);   // the pleats hide each other, so they never sort wrong
            m.SetOverrideTag("RenderType", "Transparent");
            m.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent;
            mats[key] = m;
            return m;
        }

        /// <summary>Scales on the stalk and fin rays fanning out along the blades, with thin see-through skin
        /// between the rays (the alpha), and the matching glow picture (black at the root).</summary>
        static void FinTextures(Color root, Color fin, out Texture2D skin, out Texture2D glow)
        {
            const int W = 256, H = 256;
            string id = ColorUtility.ToHtmlStringRGB(fin);
            skin = new Texture2D(W, H, TextureFormat.RGBA32, true) { name = "mer_fin_" + id, wrapMode = TextureWrapMode.Clamp };
            glow = new Texture2D(W, H, TextureFormat.RGBA32, true) { name = "mer_fin_glow_" + id, wrapMode = TextureWrapMode.Clamp };
            var px = new Color32[W * H];
            var gx = new Color32[W * H];
            for (int y = 0; y < H; y++)
                for (int x = 0; x < W; x++)
                {
                    float u = x / (W - 1f) * 2f - 1f, v = y / (H - 1f);
                    float ray = Mathf.Pow(Mathf.Abs(Mathf.Cos(u * Pleats * Mathf.PI)), 6f);   // one ray on every fold of the blade mesh
                    // Overlapping fish scales on the stalk, fading into fin rays toward the blade tips (Dec 23).
                    const float Cell = 6f;   // near the size of the body's own scales
                    float row = Mathf.Floor(y / Cell), cx = x / (Cell * 2.67f) + (row % 2f) * 0.5f;
                    float fx = cx - Mathf.Floor(cx) - 0.5f, fy = y / Cell - row;   // inside one scale: fy 0 at its free edge
                    float edge = Mathf.Clamp01((Mathf.Sqrt(fx * fx * 4f + fy * fy) - 0.72f) * 3.5f);   // dark rim of each scale
                    float scaleShade = 1.02f - 0.10f * fy - 0.16f * edge;
                    float scaled = 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.30f, 0.62f, v));
                    float finShade = 0.78f + 0.34f * ray - 0.10f * v * v;
                    float shade = Mathf.Lerp(finShade, scaleShade, scaled);
                    float turn = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.10f, 0.55f, v));   // skin to fin
                    Color c = Color.Lerp(root, fin, turn) * shade;
                    // Solid where the blades leave the stalk, then thinner skin toward the edge; the rays stay firmer.
                    float thin = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.42f, 0.80f, v));
                    c.a = Mathf.Lerp(1f, Mathf.Lerp(0.42f, 0.92f, ray), thin);
                    px[y * W + x] = c;
                    Color g = c * turn;
                    g.a = 1f;
                    gx[y * W + x] = g;
                }
            skin.SetPixels32(px);
            skin.Apply(true, true);
            glow.SetPixels32(gx);
            glow.Apply(true, true);
        }

        /// <summary>A unicorn horn along +y from the origin: tapered, with a spiral groove.</summary>
        static Mesh HornMesh(float length, float radius)
        {
            const int Around = 24, Rings = 40;
            var v = new List<Vector3>();
            var t = new List<int>();
            for (int r = 0; r <= Rings; r++)
            {
                float s = r / (float)Rings;
                float rad = radius * Mathf.Pow(1f - s, 0.85f) + radius * 0.04f;
                for (int a = 0; a < Around; a++)
                {
                    float th = a / (float)Around * Mathf.PI * 2f;
                    float groove = 1f - 0.30f * Mathf.Pow(0.5f + 0.5f * Mathf.Cos(th - s * Mathf.PI * 2f * 4.5f), 2f);   // a deeper spiral that shows at riding distance (Dec 25)
                    v.Add(new Vector3(Mathf.Cos(th) * rad * groove, s * length, Mathf.Sin(th) * rad * groove));
                }
            }
            int tip = v.Count;
            v.Add(new Vector3(0f, length * 1.03f, 0f));
            for (int r = 0; r < Rings; r++)
                for (int a = 0; a < Around; a++)
                {
                    int a1 = (a + 1) % Around, i0 = r * Around + a, i1 = r * Around + a1, j0 = i0 + Around, j1 = i1 + Around;
                    t.AddRange(new[] { i0, j0, i1, i1, j0, j1 });
                }
            for (int a = 0; a < Around; a++) t.AddRange(new[] { Rings * Around + a, tip, Rings * Around + (a + 1) % Around });
            var m = new Mesh { name = "MerHorn" };
            m.SetVertices(v);
            m.SetTriangles(t, 0);
            m.RecalculateNormals();
            m.RecalculateBounds();
            return m;
        }

        const float Pleats = 9f;   // folds across the blades: a fin ray on each, 19 in all

        /// <summary>A mermaid fluke along +z from the origin. Submesh 0 is the stalk: round at the croup, flattening as it
        /// widens into the blades. Submesh 1 is the blades: a pleated fan of fin rays in two pointed lobes with a notch
        /// between them and a scalloped edge. The whole tail arches down toward its end, so the fan faces whoever
        /// rides behind (Dec 25).</summary>
        static Mesh FlukeMesh(float length)
        {
            const int Around = 24, Rings = 14, Across = 72, Out = 14;
            const float Hinge = 0.34f, StalkEnd = 0.50f, Arch = 46f;
            var v = new List<Vector3>();
            var uv = new List<Vector2>();
            var stalk = new List<int>();
            var blades = new List<int>();
            // Bends a point of the straight tail onto the arch: z runs along a curve that turns down, y stands off it.
            Vector3 Bend(float x, float y, float z)
            {
                const int Steps = 12;
                float cy = 0f, cz = 0f, a = 0f, step = z / Steps;
                for (int n = 0; n < Steps; n++)
                {
                    a = Arch * Mathf.Deg2Rad * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.22f, 0.93f, (n + 0.5f) * step));
                    cz += Mathf.Cos(a) * step;
                    cy -= Mathf.Sin(a) * step;
                }
                return new Vector3(x, cy + Mathf.Cos(a) * y, cz + Mathf.Sin(a) * y) * length;
            }
            for (int r = 0; r <= Rings; r++)
            {
                float s = r / (float)Rings;
                // Slim where it starts under the skin, fullest where it leaves the croup (s about 0.4, over the folded
                // tail hair), then flat into the blades: a wide open end stood up off the back like a cap (B1315).
                float swell = Mathf.SmoothStep(0f, 1f, s / 0.40f), widen = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.55f, 1f, s));
                float rx = Mathf.Lerp(0.055f, 0.095f, swell) + 0.04f * widen;
                float ry = Mathf.Lerp(0.045f, 0.088f, swell) * (1f - widen) + 0.008f * widen;
                for (int a = 0; a <= Around; a++)
                {
                    float th = (a / (float)Around - 0.25f) * Mathf.PI * 2f;   // the seam runs along the underside
                    v.Add(Bend(Mathf.Cos(th) * rx, Mathf.Sin(th) * ry, s * StalkEnd));
                    uv.Add(new Vector2(a / (float)Around, s * 0.45f));
                }
            }
            for (int r = 0; r < Rings; r++)
                for (int a = 0; a < Around; a++)
                {
                    int i0 = r * (Around + 1) + a, i1 = i0 + 1, j0 = i0 + Around + 1, j1 = j0 + 1;
                    stalk.AddRange(new[] { i0, i1, j0, i1, j1, j0 });
                }
            for (int side = 0; side < 2; side++)
            {
                int start = v.Count;
                for (int j = 0; j <= Out; j++)
                {
                    float t = j / (float)Out;
                    for (int i = 0; i <= Across; i++)
                    {
                        float u = i / (float)Across * 2f - 1f, au = Mathf.Abs(u);
                        float fold = Mathf.Cos(u * Pleats * Mathf.PI);
                        // Each ray leaves the hinge at its own angle and curves back toward the trailing edge.
                        float th = u * (74f - 26f * t) * Mathf.Deg2Rad;
                        float reach = Mathf.Lerp(0.44f, 0.80f, Mathf.SmoothStep(0f, 1f, au / 0.85f));          // the notch, out to the lobes
                        reach *= 1f - 0.16f * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.88f, 1f, au));    // the rounded leading edge
                        reach *= 1f - 0.07f * t * (1f - Mathf.Abs(fold));                                       // a scallop between rays
                        float thick = 0.026f * Mathf.Pow(1f - t, 1.4f) * (1f - au * au) + 0.0015f;
                        float y = (side == 0 ? thick : -thick) + 0.018f * fold * Mathf.Pow(t, 1.3f) + 0.13f * u * u * t * t;
                        v.Add(Bend(Mathf.Sin(th) * reach * t, y, Hinge + Mathf.Cos(th) * reach * t));
                        uv.Add(new Vector2(u * 0.5f + 0.5f, 0.30f + 0.70f * t));
                    }
                }
                for (int j = 0; j < Out; j++)
                    for (int i = 0; i < Across; i++)
                    {
                        int a = start + j * (Across + 1) + i, b = a + 1, c = a + Across + 1, d = c + 1;
                        if (side == 0) blades.AddRange(new[] { a, c, b, b, c, d });
                        else blades.AddRange(new[] { a, b, c, b, d, c });
                    }
            }
            var m = new Mesh { name = "MerFluke" };
            m.SetVertices(v);
            m.SetUVs(0, uv);
            m.subMeshCount = 2;
            m.SetTriangles(stalk, 0);
            m.SetTriangles(blades, 1);
            m.RecalculateNormals();
            m.RecalculateBounds();
            return m;
        }

        // ------------------------------------------------------------------ play

        void Start() { FindKelp(); }

        // Kelp beds: the sea city's kelp (WorldTown material m_kelp). Far places are switched off (RanchMemory), so on a
        // device there may be none to find until the player is there: Settle looks again.
        void FindKelp()
        {
            kelpBeds.Clear();
            foreach (var r in FindObjectsByType<Renderer>(FindObjectsSortMode.None))
            {
                var m = r != null ? r.sharedMaterial : null;
                if (m == null || !m.name.StartsWith("m_kelp")) continue;
                Vector3 c = r.bounds.center;
                if (!WorldSea.InMerCity(c)) continue;
                c.y = r.bounds.min.y;
                kelpBeds.Add(c);
            }
        }

        float kelpAt;
        Vector3[] spots;                     // the stalls of the ones for sale

        /// <summary>Puts every mer-horse on the sea floor once the ground there is loaded. The game starts at the ranch,
        /// with the sea city's land not loaded yet (RanchMemory), so the horses made at the start had no floor to stand
        /// on and stayed 6 m under it, out of sight (user, Dec 25: "not seeing merhorses at Kelp Stable?"; B1139).
        /// Checked every second while the player is near, so a horse that ever ends up below the floor comes back.</summary>
        void Settle()
        {
            Vector3 d = transform.position - cityCenter;
            d.y = 0f;
            float reach = cityRadius + 300f;
            if (cityRadius <= 0f || d.sqrMagnitude > reach * reach || !WorldSea.LandHeight(cityCenter.x, cityCenter.z, out _)) return;
            if (kelpBeds.Count == 0 && Time.time > kelpAt) { kelpAt = Time.time + 5f; FindKelp(); }
            // The stalls are found once more when the ground is in: at the start they were measured without it.
            if ((spots == null || spots[0].y < WorldSea.GroundAt(spots[0]) - 1f) && StableSpots(out var found, out _))
            {
                spots = found;
                stables = (spots[0] + spots[spots.Length - 1]) * 0.5f;
                hasStables = true;
            }
            bool stalls = spots != null;
            for (int i = 0; i < horses.Count; i++)
            {
                var h = horses[i];
                if (h == null || h.Ridden) continue;
                Vector3 at = h.transform.position;
                int stall = Number(h) - Count - 1;
                bool inStall = stalls && stall >= 0 && stall < spots.Length;
                if (h.home.y < WorldSea.GroundAt(h.home) - 1f)
                    h.home = inStall ? spots[stall] : OpenFloor(h.home, i);
                float under = WorldSea.GroundAt(at) - at.y;
                bool strayed = inStall && ForSale(h) && (new Vector2(at.x - spots[stall].x, at.z - spots[stall].z)).sqrMagnitude > 1f;
                if (under < 1f && !strayed) continue;
                Vector3 to = inStall && ForSale(h) ? spots[stall] : OpenFloor(at, i);
                var cc = h.GetComponent<CharacterController>();
                if (cc != null) cc.enabled = false;
                h.transform.position = to + Vector3.up * 0.1f;
                if (cc != null) cc.enabled = true;
                h.SetSafeSpot(to);
                Debug.Log($"[MerHorses] {h.gameObject.name} set on the sea floor, up {under:0.0} m");
            }
            Physics.SyncTransforms();
        }

        /// <summary>Open floor at a point, or the nearest found walking round it; the bare ground when there is none.</summary>
        static Vector3 OpenFloor(Vector3 at, int seed)
        {
            for (int k = 0; k < 24; k++)
            {
                float a = (seed * 120f + k * 137f) * Mathf.Deg2Rad, r = 2.5f * k;
                var p = at + new Vector3(Mathf.Sin(a), 0f, Mathf.Cos(a)) * r;
                if (WorldSea.InMerCity(p) && Street(p, out Vector3 spot)) return spot;
            }
            at.y = WorldSea.GroundAt(at);
            return at;
        }

        void Say(string s) { said = s; saidUntil = Time.time + 5f; }

        void Update()
        {
            if (horses.Count == 0) return;
            if (Time.time > careAt)
            {
                careAt = Time.time + 1f;
                Settle();
                foreach (var h in horses)
                {
                    if (h == null) continue;
                    if (h.Needs != null) h.Needs.thirst = 1f;               // they live in the sea
                    if (h.Tamed && RanchStore.GetInt(OwnedKey, 0) != 1)
                    {
                        RanchStore.SetInt(OwnedKey, 1);
                        RanchStore.Flush();
                        Say((h.Needs != null ? h.Needs.displayName : "The mer-horse") + " is yours. It lives here in the sea, and it swims very fast. Mary's Treats now sells mer treats too.");
                    }
                    if (!WorldSea.InMerCity(h.transform.position)) SendBack(h);
                }
            }
            var ridden = player != null ? player.Mount : null;
            if (ridden != null && IsMerHorse(ridden)) ridden.seaPace = PaceHere(ridden.transform);
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.25f;
            near = null;
            nearKelp = nearStables = false;
            if (player == null || player.Riding) return;
            Vector3 me = transform.position;
            if (!WorldSea.InMerCity(me)) return;
            float best = 3.2f * 3.2f;
            foreach (var h in horses)
            {
                if (h == null) continue;
                float d = (h.transform.position - me).sqrMagnitude;
                if (d < best) { best = d; near = h; }
            }
            if (near != asking) asking = null;
            nearStables = hasStables && (stables - me).sqrMagnitude < 9f * 9f;
            if (near == null && !nearStables)
                foreach (var k in kelpBeds)
                    if ((k - me).sqrMagnitude < 2.6f * 2.6f) { nearKelp = true; break; }
        }

        /// <summary>Full speed inside the city; heading out near its edge the mer-horse eases to a trot, so a fast swim
        /// doesn't end by being put off at the edge.</summary>
        static float PaceHere(Transform t)
        {
            if (cityRadius <= 0f) return SwimPace;
            Vector3 d = t.position - cityCenter;
            d.y = 0f;
            if (Vector3.Dot(d, t.forward) <= 0f) return SwimPace;
            return Mathf.Lerp(SwimPace, EdgePace, Mathf.InverseLerp(cityRadius - 34f, cityRadius - 12f, d.magnitude));
        }

        void Buy(RanchHorse h)
        {
            asking = null;
            int price = PriceOf(h);
            if (!ForSale(h)) return;
            if (!RanchWallet.Spend(price)) { Say($"You need {price:N0} coins. You have {RanchWallet.Coins:N0}."); return; }
            Market.HorseLedger.Record(h.gameObject.name, Market.HorseLedger.Today, price);
            h.held = false;
            h.trustCap = 1f;
            h.Tame();
            RanchHorse.Roster++;
            RanchStore.SetInt(OwnedKey, 1);
            RanchStore.Flush();
            Say((h.Needs != null ? h.Needs.displayName : "The mer-horse") + " is yours! It lives here in the sea, and it swims very fast.");
        }

        void BuyTreats()
        {
            if (!RanchWallet.Spend(TreatPrice)) { Say($"{TreatPack} mer treats cost {TreatPrice} coins."); return; }
            RanchWallet.Add(MerTreat, TreatPack);
            Say($"{TreatPack} mer treats. Feed them to a wild mer-horse to grow its bond.");
        }

        /// <summary>Ridden or wandered out of the sea city (through the cave): off it comes, and it swims home.</summary>
        void SendBack(RanchHorse h)
        {
            if (h.Ridden && player != null && player.Mount == h) player.GetOff();
            var cc = h.GetComponent<CharacterController>();
            if (cc != null) cc.enabled = false;
            h.transform.position = h.home + Vector3.up * 0.1f;
            if (cc != null) cc.enabled = true;
            Physics.SyncTransforms();
            Say((h.Needs != null ? h.Needs.displayName : "The mer-horse") + " can't leave the sea. It swims back to the city.");
        }

        void Give(RanchHorse h, string item)
        {
            RanchWallet.Add(item, -1);
            h.Eat(2.5f);
            string who = h.Needs != null ? h.Needs.displayName : "The mer-horse";
            bool treat = item == MerTreat;
            if (!h.Tamed)
            {
                bool was = h.Trust >= 0.999f;
                float bond = Bond(h);
                bond = treat ? Mathf.Min(1f, bond + TreatBond) : Mathf.Max(bond, Mathf.Min(KelpBondMax, bond + KelpBond));
                if (bond > 0.995f) bond = 1f;
                RanchStore.SetFloat(BondKey(h), bond);
                RanchStore.Flush();
                h.trustCap = Mathf.Max(StartCap, bond);
                h.Befriend(1f, Mathf.Max(bond, h.Trust));
                if (h.Trust >= 0.999f && !was) Say(who + " nuzzles your hand. It will let you ride.  " + RanchWallet.Earn(60, 40));
                else Say(who + (treat ? " loves the mer treat." : " nibbles the kelp.") + (h.Trust >= 0.999f ? "" : $" Bond {bond * 100f:0}%." + (treat ? "" : bond >= KelpBondMax - 0.001f ? " Only mer treats will grow it now." : "")));
            }
            else
            {
                if (h.Needs != null) h.Needs.Feed(treat ? 0.5f : 0.3f);
                Say(who + (treat ? " crunches the mer treat." : " munches the kelp."));
            }
            if (player != null) player.Did("treat");
        }

        // ------------------------------------------------------------------ screen

        static float Hgt => Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
        static Rect Slot(int col) => Ranch.RanchHud.Side(new Rect(Hgt * 0.5f + col * Hgt * 2.9f, GameScreen.height * 0.42f + Hgt * 2.5f, Hgt * 2.7f, Hgt));

        bool Over(Vector2 gui) => (near != null || nearKelp || nearStables) && (Slot(0).Contains(gui) || Slot(1).Contains(gui));

        // ------------------------------------------------------------------ the cards over the ones for sale

        const float CardsFrom = 14f;
        GUIStyle card;
        bool still;                          // a CI still, where no Awake has run and every horse counts as tame
        readonly List<RanchHorse> byDistance = new List<RanchHorse>();
        readonly List<Rect> cards = new List<Rect>();

        /// <summary>What a card says: kind, price and the same stats as the sale horses on land.</summary>
        static string CardText(RanchHorse h)
        {
            string coat = CoatNames[Mathf.Clamp(h.coatIndex, 0, CoatNames.Length - 1)];
            float speed = h.Needs != null ? Mathf.Clamp01(h.Needs.speed) : 0.4f, jump = h.Needs != null ? Mathf.Clamp01(h.Needs.jumping) : 0.4f;
            return $"{coat} {h.kind}\n{PriceOf(h):N0} coins, very fast swimmer\n"
                 + Breeding.Bars(speed, jump, HorseStats.Turn(h), HorseStats.Obedience(h), HorseStats.Calm(h), HorseStats.DressageSkill(h));
        }

        /// <summary>A card over each mer-horse for sale at the Kelp Stables (user, Dec 26: "show stats of merhorses at
        /// stables"; B1319), like the sale horses at Rosa's and in the city. The nearest comes first, and one that would
        /// lie over another card or over the buttons at the left waits until you step closer or turn.</summary>
        void Cards()
        {
            if (Economy.Backpack.IsOpen || HorseDealer.IsOpen || (player != null && player.Riding)) return;
            var cam = Camera.main;
            if (cam == null) return;
            Vector3 me = transform.position;
            byDistance.Clear();
            foreach (var h in horses)
                if (h != null && (still || ForSale(h)) && (h.transform.position - me).sqrMagnitude < CardsFrom * CardsFrom) byDistance.Add(h);
            if (byDistance.Count == 0) return;
            byDistance.Sort((a, b) => (a.transform.position - me).sqrMagnitude.CompareTo((b.transform.position - me).sqrMagnitude));
            if (card == null) card = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            int u = Mathf.Max(11, Ranch.RanchHud.FontBase / 40);
            card.fontSize = u;
            cards.Clear();
            Rect safe = GameScreen.safeArea;
            float topEdge = GameScreen.height - safe.yMax;
            var left = new Rect(Slot(0).x, Slot(0).y, Slot(1).xMax - Slot(0).x, Slot(0).height);
            if (Time.time < saidUntil && said.Length > 0)          // the message banner keeps its place
                cards.Add(Ranch.RanchHud.NoticeRect(new Rect(GameScreen.width * 0.2f, GameScreen.height * 0.22f, GameScreen.width * 0.6f, Mathf.Max(12, Ranch.RanchHud.FontBase / 34) * 2.6f), said, note ?? card));
            foreach (var h in byDistance)
            {
                // By share of the view, not camera pixels: the camera's own size can differ from the game screen's.
                Vector3 sp = cam.WorldToViewportPoint(h.transform.position + Vector3.up * (2.6f + h.seaLift));
                if (sp.z <= 0f || sp.x < 0f || sp.x > 1f) continue;
                if (!Ranch.RanchSight.Seen(cam, h.transform.position, 2.6f + h.seaLift)) continue;      // not through a wall (B1945)
                sp.x *= GameScreen.width;
                sp.y *= GameScreen.height;
                string text = CardText(h);
                float w = Mathf.Min(u * 17f, safe.width * 0.8f), tall = card.CalcHeight(new GUIContent(text), w - u) + u * 0.6f;
                var r = new Rect(Mathf.Clamp(sp.x - w / 2f, safe.xMin, safe.xMax - w),
                                 Mathf.Clamp(GameScreen.height - sp.y - tall, topEdge + Hgt * 1.6f, GameScreen.height * 0.8f), w, tall);
                bool free = !r.Overlaps(left);
                foreach (var other in cards) free &= !r.Overlaps(other);
                if (!free) continue;
                cards.Add(r);
                GUI.color = new Color(0f, 0f, 0f, 0.5f);
                Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(new Rect(r.x + u * 0.5f, r.y, r.width - u, r.height), text, card);
            }
        }

        /// <summary>For the CI still: stands in for the player at a point, with these horses for sale (editor only).</summary>
        public void ForStill(IEnumerable<RanchHorse> forSale)
        {
            horses.Clear();
            horses.AddRange(forSale);
            player = FindFirstObjectByType<RanchPlayer>();
            nearStables = still = true;
        }

        void OnGUI()
        {
            if (RanchMap.IsOpen) return;
            Cards();
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            int u = Mathf.Max(12, Ranch.RanchHud.FontBase / 34);
            button.fontSize = Mathf.RoundToInt(u * 0.9f);
            note.fontSize = u;
            if (player != null && !player.Riding)
            {
                int kelp = RanchWallet.Count(Kelp), treats = RanchWallet.Count(MerTreat);
                if (near != null && ForSale(near))
                {
                    if (asking == near)
                    {
                        if (Ranch.RanchHud.Button(Slot(0), $"Pay {PriceOf(near):N0}", button)) Buy(near);
                        if (Ranch.RanchHud.Button(Slot(1), "Not now", button)) asking = null;
                    }
                    else
                    {
                        if (Ranch.RanchHud.Button(Slot(0), $"Buy: {PriceOf(near):N0} coins", button)) asking = near;
                        if (Ranch.RanchHud.Button(Slot(1), $"{TreatPack} mer treats\n{TreatPrice} coins", button)) BuyTreats();
                    }
                }
                else if (near != null)
                {
                    int col = 0;
                    if (kelp > 0 && Ranch.RanchHud.Button(Slot(col++), $"Give kelp ({kelp})", button)) Give(near, Kelp);
                    if (treats > 0 && Ranch.RanchHud.Button(Slot(col), $"Mer treat ({treats})", button)) Give(near, MerTreat);
                }
                else if (nearStables)
                {
                    if (Ranch.RanchHud.Button(Slot(0), $"{TreatPack} mer treats\n{TreatPrice} coins", button)) BuyTreats();
                }
                else if (nearKelp)
                {
                    GUI.enabled = kelp < KelpMax;
                    if (Ranch.RanchHud.Button(Slot(0), $"Pick kelp\n({kelp}/{KelpMax})", button))
                    {
                        int add = Mathf.Min(3, KelpMax - kelp);
                        RanchWallet.Add(Kelp, add);
                        Say($"You pick {add} kelp fronds. Mer-horses love it.");
                    }
                    GUI.enabled = true;
                }
            }
            if (Time.time < saidUntil && said.Length > 0)
            {
                var r = new Rect(GameScreen.width * 0.2f, GameScreen.height * 0.22f, GameScreen.width * 0.6f, u * 2.6f);
                GUI.color = Color.white;
                Ranch.RanchHud.Notice(r, said, note);
            }
        }

        /// <summary>The pearl one has a near-white skin of its own (Tools/blender/mer_pearl.py): on the blue-green
        /// skin its white tint still looked green (B1135, Dec 25).</summary>
        static Texture2D PearlSkin(Texture2D otherwise)
        {
            var pearl = Resources.Load<Texture2D>("Backlog/mer_skin_pearl");
            return pearl != null ? pearl : otherwise;
        }

        /// <summary>For the CI still: a dressed mer-horse copy standing at a point (editor; the caller destroys it).</summary>
        public static GameObject MakeForShot(Vector3 at, float yaw, int color = 0)
        {
            var src = FindTemplate();
            if (src == null) return null;
            var go = Instantiate(src.gameObject, at, Quaternion.Euler(0f, yaw, 0f));
            go.name = "MerHorseShot";
            var h = go.GetComponent<RanchHorse>();
            Texture2D gray = null;
            if (src.coatTextures != null)
                for (int k = 0; k < src.coatTextures.Length; k++)
                    if (src.coatNames != null && k < src.coatNames.Length && src.coatNames[k].ToLowerInvariant().Contains("gray")) gray = src.coatTextures[k];
            // Dappled like light through water (Dec 23): the dapple gray coat of a herd Andalusian or Percheron.
            foreach (var other in new[] { "Andalusian", "Percheron" })
            {
                var t = HorseDealer.Template(other);
                if (t == null || t.coatTextures == null || t.coatNames == null) continue;
                for (int k = 0; k < t.coatTextures.Length && k < t.coatNames.Length; k++)
                    if (t.coatNames[k].ToLowerInvariant().Contains("dapple") && t.coatTextures[k] != null) { gray = t.coatTextures[k]; break; }
                if (gray != null && gray.name.Contains("dapple")) break;
            }
            h.coatNames = (string[])CoatNames.Clone();
            h.coatTints = (Color[])CoatTints.Clone();
            h.hairTints = (Color[])HairTints.Clone();
            // A sea-creature skin (Dec 23): blue-green, countershaded, finely scaled (Tools/blender/mer_skin.py).
            var skin = Resources.Load<Texture2D>("Backlog/mer_skin");
            if (skin != null) gray = skin;
            h.coatTextures = new[] { gray, gray, PearlSkin(gray) };
            h.coatIndex = color % CoatNames.Length;
            foreach (var r in go.GetComponentsInChildren<Renderer>(true)) r.enabled = true;
            h.ApplyCoat();
            h.SetTack(false);
            Dress(h, FinTints[color % FinTints.Length]);
            // The still shows the same longer mane as the game: no frame runs here, so pose the bones by hand.
            var hb = go.GetComponent<HorseBreed>();
            if (hb != null && hb.bones != null) { LongMane(hb); hb.PoseNow(); }
            // No longer an Arabian, so the next still copies a herd horse and not this one (with its horn and swim pose).
            if (hb != null) hb.breed = "Mer-horse";
            return go;
        }
    }
}
