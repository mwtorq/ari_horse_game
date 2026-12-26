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
        const string Template = "Arabian";
        static readonly string[] Kinds = { "mare", "stallion", "mare" };
        static readonly string[] CoatNames = { "Sea-green mer-horse", "Silver-blue mer-horse", "Pearl mer-horse" };
        // Sea colors over the dapple gray coat, light enough for the deep sea light (Dec 23), with darker manes and fins.
        static readonly Color[] CoatTints = { new Color(0.86f, 0.98f, 0.94f), new Color(0.80f, 0.88f, 1.06f), new Color(1.06f, 1.06f, 1.04f) };
        static readonly Color[] HairTints = { new Color(0.20f, 0.55f, 0.55f), new Color(0.22f, 0.32f, 0.66f), new Color(0.50f, 0.70f, 0.80f) };
        static readonly Color[] FinTints = { new Color(0.16f, 0.60f, 0.56f), new Color(0.26f, 0.40f, 0.90f), new Color(0.62f, 0.80f, 0.95f) };

        RanchPlayer player;
        readonly List<RanchHorse> horses = new List<RanchHorse>();
        readonly List<Vector3> kelpBeds = new List<Vector3>();
        RanchHorse near;
        bool nearKelp;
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

        void Awake() { RanchPlayer.ExtraOver += Over; RanchPlayer.RefuseFood += Refuse; }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; RanchPlayer.RefuseFood -= Refuse; }

        static string Refuse(RanchHorse h) =>
            IsMerHorse(h) ? "Mer-horses won't eat land food. Pick kelp from the kelp beds here in the sea city." : null;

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
                var h = Make(src, i, spot, Random.Range(0f, 360f));
                if (h != null) horses.Add(h);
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
            int head = -1, neck = -1, dock = -1, dock2 = -1, hair = -1;
            for (int i = 0; i < bones.Length && i < binds.Length; i++)
            {
                if (bones[i] == null) continue;
                string n = bones[i].name;
                // Akhal-Teke rig, or the Paint rig the Arabian is built on since Dec 22, 2026 (B481). The Paint rig
                // has no neck bone at the Akhal one's spot, so its size comes from the horse's scale.
                if (n.StartsWith("DEF-head") || n.StartsWith("BN_Head_00")) head = i;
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
            Vector3 hornAt = headP + fwd * (0.07f * k) + up * (0.075f * k) - axis * (0.025f * k);
            var horn = Part("MerHorn", HornMesh(0.40f * k, 0.040f * k), Mat(baseMat, null, new Color(0.93f, 0.88f, 0.78f), 0.62f, 0.28f));
            Fix(horn, bones[head], headW, Matrix4x4.TRS(hornAt, Quaternion.FromToRotation(Vector3.up, axis), Vector3.one));
            // Fluke: from the end of the dock, back along the tail and flaring into two lobes.
            // Carried out behind and a little down, like a fish's tail. (The Paint rig's tail bones hang straight
            // down, so following them left the fluke dangling flat against the hocks: user, Dec 23.)
            Vector3 along = (-fwd * 0.95f - up * 0.28f).normalized;
            if (hair >= 0 && !Application.isPlaying) Debug.Log("[Backlog] mer fluke carried back, tail bones hang " + Vector3.Angle(((Vector3)BindWorld(hair).GetColumn(3) - dockP), -up).ToString("0") + " deg from down");
            // Laid flat like a whale's (Dec 23): the blades spread to the horse's left and right, so the fluke reads
            // wide from behind and above; the tips curl up.
            var fluke = Part("MerFluke", FlukeMesh(0.86f * k, 1.18f * k), Mat(baseMat, FinTexture(), fin, 0.55f, 0.5f));
            Fix(fluke, bones[dock], dockW, Matrix4x4.TRS(dockP, Quaternion.LookRotation(along, Vector3.Cross(along, h.transform.right).normalized), Vector3.one));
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

        static Texture2D finTex;

        /// <summary>Fin rays fanning back along the fluke, darker at the rays and toward the trailing edge.</summary>
        static Texture2D FinTexture()
        {
            if (finTex != null) return finTex;
            const int W = 128, H = 256;
            finTex = new Texture2D(W, H, TextureFormat.RGBA32, true) { name = "mer_fin", wrapMode = TextureWrapMode.Clamp };
            var px = new Color32[W * H];
            for (int y = 0; y < H; y++)
                for (int x = 0; x < W; x++)
                {
                    float u = x / (W - 1f) * 2f - 1f, v = y / (H - 1f);
                    float ray = Mathf.Abs(Mathf.Sin((u * (0.35f + v * 1.4f)) * 18f));
                    // Overlapping fish scales on the stalk, fading into fin rays toward the blade tips (Dec 23).
                    const float Cell = 9f;
                    float row = Mathf.Floor(y / Cell), cx = x / Cell + (row % 2f) * 0.5f;
                    float fx = cx - Mathf.Floor(cx) - 0.5f, fy = y / Cell - row;   // inside one scale: fy 0 at its free edge
                    float edge = Mathf.Clamp01((Mathf.Sqrt(fx * fx * 4f + fy * fy) - 0.72f) * 3.5f);   // dark rim of each scale
                    float scaleShade = 0.95f - 0.18f * fy - 0.25f * edge;
                    float scaled = 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.30f, 0.62f, v));
                    float finShade = 0.80f + 0.18f * Mathf.Pow(ray, 6f) - 0.22f * v * v;
                    float shade = Mathf.Lerp(finShade, scaleShade, scaled);
                    byte s = (byte)Mathf.Clamp(255f * shade, 0f, 255f);
                    px[y * W + x] = new Color32(s, s, s, 255);
                }
            finTex.SetPixels32(px);
            finTex.Apply(true, true);
            return finTex;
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

        /// <summary>A mermaid fluke along +z from the origin: a narrow tail stock that flares into two lobes with a
        /// notch in the middle of the trailing edge, thick at the root, thin at the edges, curling a little down.</summary>
        static Mesh FlukeMesh(float length, float span)
        {
            const int Across = 16, Along = 18;
            var v = new List<Vector3>();
            var uv = new List<Vector2>();
            var t = new List<int>();
            for (int side = 0; side < 2; side++)
            {
                int start = v.Count;
                for (int j = 0; j <= Along; j++)
                {
                    float s = j / (float)Along;
                    float flare = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.28f, 1f, s));
                    float half = Mathf.Lerp(0.13f * length * (1f - 0.45f * Mathf.SmoothStep(0f, 1f, s / 0.3f)), span * 0.5f, Mathf.Pow(flare, 0.8f));   // a thick stalk at the croup, narrowing before the blades (Dec 23)
                    for (int i = 0; i <= Across; i++)
                    {
                        float u = i / (float)Across * 2f - 1f;
                        float notch = 0.3f * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.55f, 1f, s)) * Mathf.Pow(1f - Mathf.Abs(u), 1.5f);
                        float z = s * length * (1f - notch);
                        // The stock leaves the tail round and thick, then thins into the blades by a third of the way.
                        float stock = 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0f, 0.38f, s));
                        float round = Mathf.Sqrt(Mathf.Max(0f, 1f - u * u));
                        float fin = (0.035f * Mathf.Pow(1f - s, 1.2f) * (1f - u * u) + 0.003f) * length / 0.62f;
                        float th = Mathf.Lerp(fin, 0.11f * length * round, stock);
                        // The blade tips curl up a little, so the fluke shows its shape from behind as well as above.
                        float curl = 0.26f * span * u * u * flare;   // more curl so the fluke reads from behind, not as a thin line (Dec 23)
                        float y = (side == 0 ? th : -th) - 0.08f * length * s * s + curl;
                        v.Add(new Vector3(u * half, y, z));
                        uv.Add(new Vector2(u * 0.5f + 0.5f, s));
                    }
                }
                for (int j = 0; j < Along; j++)
                    for (int i = 0; i < Across; i++)
                    {
                        int a = start + j * (Across + 1) + i, b = a + 1, c = a + Across + 1, d = c + 1;
                        if (side == 0) t.AddRange(new[] { a, c, b, b, c, d });
                        else t.AddRange(new[] { a, b, c, b, d, c });
                    }
            }
            var m = new Mesh { name = "MerFluke" };
            m.SetVertices(v);
            m.SetUVs(0, uv);
            m.SetTriangles(t, 0);
            m.RecalculateNormals();
            m.RecalculateBounds();
            return m;
        }

        // ------------------------------------------------------------------ play

        void Start()
        {
            // Kelp beds: the sea city's kelp (WorldTown material m_kelp).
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

        void Say(string s) { said = s; saidUntil = Time.time + 5f; }

        void Update()
        {
            if (horses.Count == 0) return;
            if (Time.time > careAt)
            {
                careAt = Time.time + 1f;
                foreach (var h in horses)
                {
                    if (h == null) continue;
                    if (h.Needs != null) h.Needs.thirst = 1f;               // they live in the sea
                    if (h.Tamed && RanchStore.GetInt(OwnedKey, 0) != 1)
                    {
                        RanchStore.SetInt(OwnedKey, 1);
                        RanchStore.Flush();
                        Say((h.Needs != null ? h.Needs.displayName : "The mer-horse") + " is yours. It lives here in the sea. Mary's Treats now sells mer treats.");
                    }
                    if (!WorldSea.InMerCity(h.transform.position)) SendBack(h);
                }
            }
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.25f;
            near = null;
            nearKelp = false;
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
            if (near == null)
                foreach (var k in kelpBeds)
                    if ((k - me).sqrMagnitude < 2.6f * 2.6f) { nearKelp = true; break; }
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
                h.Befriend(treat ? 0.6f : 0.34f, 1f);
                if (h.Trust >= 0.999f && !was) Say(who + " nuzzles your hand. It will let you ride.  " + RanchWallet.Earn(60, 40));
                else Say(who + (treat ? " loves the mer treat." : " nibbles the kelp.") + (h.Trust >= 0.999f ? "" : " Give it some more."));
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
        static Rect Slot(int col) => new Rect(Hgt * 0.5f + col * Hgt * 2.9f, GameScreen.height * 0.42f + Hgt * 2.5f, Hgt * 2.7f, Hgt);

        bool Over(Vector2 gui) => (near != null || nearKelp) && (Slot(0).Contains(gui) || Slot(1).Contains(gui));

        void OnGUI()
        {
            if (RanchMap.IsOpen) return;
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
                if (near != null)
                {
                    int col = 0;
                    if (kelp > 0 && Ranch.RanchHud.Button(Slot(col++), $"Give kelp ({kelp})", button)) Give(near, Kelp);
                    if (treats > 0 && Ranch.RanchHud.Button(Slot(col), $"Mer treat ({treats})", button)) Give(near, MerTreat);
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
                GUI.color = new Color(0f, 0f, 0f, 0.55f);
                Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(r, said, note);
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
            return go;
        }
    }
}
