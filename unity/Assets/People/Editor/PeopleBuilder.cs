using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.Animations;
using UnityEngine;
using UnityEngine.Rendering;

namespace People.EditorTools
{
    /// <summary>
    /// Builds URP materials, animator controllers and prefabs for the people from Data/people_unity.json.
    /// Call <see cref="EnsureBuilt"/> before loading Assets/People/Prefabs/*.prefab (CI generates them;
    /// Prefabs/ and Generated/ are git-ignored).
    ///   Prefabs/Rider.prefab (female default), Rider_F.prefab, Rider_M.prefab
    ///   Prefabs/Townsfolk_&lt;Name&gt;.prefab (shopkeepers Frank, Rosa, Juan, Mary, Gary, Ray, Mark; farm owners Heather,
    ///   Arianna, Liz; show hosts Bob, Abby, Hilary, Olivia; stablehands Danny, Joe, Addie, Caroline)
    ///   Prefabs/Background_&lt;Name&gt;.prefab (Rocketbox, with RestingEyelids for a calm resting look)
    ///   Prefabs/Mer_&lt;Name&gt;.prefab (Marina, Nereus, Coralyn: Generic rig, states Idle and Swim, float Speed, MerWander)
    /// Riders face +Z, 1 unit = 1 m, root at the feet. Child "SeatAnchor" is the seat contact point in the
    /// RideSit pose. Animator states Idle, Walk, RideSit; parameters Speed (float) and Riding (bool).
    /// Townsfolk: Idle, Walk, Talk; parameters Speed (float) and Talking (bool). Each has a PersonWander (idle, then
    /// short strolls within its radius of where it is placed; stands still while Talking).
    /// </summary>
    public static class PeopleBuilder
    {
        public const string Root = "Assets/People";
        public const string Art = Root + "/Art";
        const string Gen = Root + "/Generated";
        public const string PrefabDir = Root + "/Prefabs";

        [Serializable] class Variant { public string id, baseMap; }
        [Serializable] class MatSpec
        {
            public string model, name, baseMap, normalMap;
            public float[] color;
            public float smoothness, alphaClip;
            public bool doubleSided, transparent, hairTint;
            public Variant[] variants;
        }
        [Serializable] class KV { public string key, value; }
        [Serializable] class Opt { public string category, id, material; public string[] meshes, materialOn; }
        [Serializable] class Piece { public string name; public string[] hiders; }
        [Serializable] class Cond { public string mesh; public string[] by; }
        [Serializable] class Rider
        {
            public string model, sex;
            public float[] seatAnchor;
            public KV[] defaults;
            public Opt[] options;
            public Piece[] bodyPieces;
            public Cond[] conditionalHide;
        }
        [Serializable] class Person { public string name, role, sex, model, place, look; public float wander; }
        [Serializable] class Anim { public string id, model; }
        [Serializable] class HairColor { public string id; public float[] color; }
        [Serializable] class Data
        {
            public HairColor[] hairColors;
            public MatSpec[] materials;
            public Rider[] riders;
            public Person[] townsfolk, background, merfolk;
            public Anim[] animations;
        }

        [MenuItem("People/Rebuild Prefabs")]
        public static void RebuildMenu() => EnsureBuilt(true);

        /// <summary>Builds the people prefabs if they are missing (or always, with force).</summary>
        public static void EnsureBuilt(bool force = false)
        {
            if (!force && File.Exists(PrefabDir + "/Rider.prefab")) return;
            var json = File.ReadAllText(Root + "/Data/people_unity.json");
            var data = JsonUtility.FromJson<Data>(json);
            npcCtrls.Clear();
            Folder(Root, "Generated"); Folder(Gen, "Materials"); Folder(Root, "Prefabs");

            var mats = new Dictionary<string, Material>();
            var variants = new Dictionary<string, Material>();
            foreach (var s in data.materials)
            {
                mats[s.model + "|" + s.name] = CreateMaterial(s, s.baseMap, $"{s.model}__{s.name}");
                if (s.variants != null)
                    foreach (var v in s.variants)
                        variants[s.model + "|" + s.name + "|" + v.id] = CreateMaterial(s, v.baseMap, $"{s.model}__{s.name}__{v.id}");
            }

            foreach (var r in data.riders)
            {
                string tag = r.sex == "female" ? "F" : "M";
                var ctrl = RiderController(r.model, tag);
                var go = Instantiate(r.model, mats);
                RiderClothes.Fix(go, Gen);             // loose pigtails, knee-length jean shorts, a clean tee (B1592, B1598)
                var app = go.AddComponent<RiderAppearance>();
                app.options = r.options.Select(o => new OutfitOption
                    { category = o.category, id = o.id, material = o.material, meshes = o.meshes, materialOn = o.materialOn }).ToArray();
                RiderClothes.WearTrim(go, app);        // collar and buttons on the boy's shirts
                app.bodyPieces = r.bodyPieces.Select(p => new BodyPiece { name = p.name, hiders = p.hiders }).ToArray();
                try { RiderClothes.SplitSkin(go, app, Gen); }   // no skin through sweaters and breeches
                catch (Exception e) { Debug.LogError($"[People] rider skin under clothes FAIL on {go.name}: {e}"); }
                try { RiderClothes.Waist(go, Gen); }            // tops stay over the waistband, also in the saddle (B2164)
                catch (Exception e) { Debug.LogError($"[People] rider waist FAIL on {go.name}: {e}"); }
                app.conditionalHide = (r.conditionalHide ?? new Cond[0]).Select(c => new ConditionalHide { mesh = c.mesh, by = c.by }).ToArray();
                app.materials = data.materials.Where(m => m.model == r.model && !RiderClothes.Retired(m.name))
                    .Select(m => new NamedMaterial { id = m.name, material = mats[m.model + "|" + m.name] }).ToArray();
                var skin = data.materials.FirstOrDefault(m => m.model == r.model && m.name == "M_Skin");
                app.skins = skin == null ? new NamedMaterial[0] : skin.variants
                    .Select(v => new NamedMaterial { id = v.id, material = variants[r.model + "|M_Skin|" + v.id] }).ToArray();
                app.hairColors = data.hairColors.Select(h => new NamedColor { id = h.id, color = ToColor(h.color) }).ToArray();
                foreach (var kv in r.defaults)
                {
                    switch (kv.key)
                    {
                        case "shirt": app.shirt = kv.value; break;
                        case "pants": app.pants = kv.value; break;
                        case "shoes": app.shoes = kv.value; break;
                        case "hair": app.hair = kv.value; break;
                        case "hairColor": app.hairColor = kv.value; break;
                        case "skin": app.skin = kv.value; break;
                    }
                }
                app.Apply();
                var seat = new GameObject("SeatAnchor").transform;
                seat.SetParent(go.transform, false);
                if (r.seatAnchor != null && r.seatAnchor.Length == 3)
                    seat.localPosition = new Vector3(r.seatAnchor[0], r.seatAnchor[1], r.seatAnchor[2]);
                SetAnimator(go, ctrl);
                var path = $"{PrefabDir}/{r.model}.prefab";
                PrefabUtility.SaveAsPrefabAsset(go, path);
                if (tag == "F") PrefabUtility.SaveAsPrefabAsset(go, PrefabDir + "/Rider.prefab");
                UnityEngine.Object.DestroyImmediate(go);
            }

            foreach (var p in data.townsfolk.Concat(data.background))
            {
                bool bg = p.role == "background";
                // The named townsfolk stand on Rocketbox bodies too since Dec 31, 2026 (B1984), each on a body no passer-by wears.
                bool rb = p.model.StartsWith("RB_");
                var go = Instantiate(p.model, mats);
                if (!bg && !rb) RiderClothes.FixTown(go, Gen);   // no skin through the cloth, shirts hang over the pants (B1641)
                if (!bg && rb) HideExtras(go, Gen);              // no hard hat, tool belt or stethoscope on a ranch-town person
                RiderClothes.Seasonal(go, p.model, Gen, Art);    // a jacket for fall, a coat for winter, long pants over shorts (B1914)
                var info = go.AddComponent<PersonInfo>();
                info.displayName = bg ? "" : p.name;
                info.role = p.role;
                info.place = p.place;
                // Idle and short strolls around where the scene puts them (radius from people_unity.json).
                var wander = go.AddComponent<PersonWander>();
                wander.radius = p.wander;
                // Rocketbox walk clips, measured in Blender (Tools/people/fix_rb_clips.py): ground speed and hip height.
                bool fem = p.sex == "female";
                wander.strideSpeed = fem ? 1.222f : 1.012f;
                wander.strideHip = fem ? 0.923f : 0.895f;
                // Measured in Blender on the Rocketbox clips: stroll and brisk walk speed over the usual walk.
                wander.strollSpeed = fem ? 0.769f : 0.673f;
                wander.briskSpeed = fem ? 1.066f : 1.337f;
                SetAnimator(go, NpcController(p.sex == "female" ? "F" : "M", p.model, !bg));
                // Rocketbox upper lids rest wide open (a startled stare in daylight): lowered 8 degrees after animation.
                if (rb) go.AddComponent<RestingEyelids>();
                if (rb) go.AddComponent<LivelyFace>();          // a small smile, and a mouth that moves when they talk (B2509)
                // Relaxed hands (loose curl, thumb alongside), arms hanging close, no side-tipped head: after
                // animation, from a finger pose built here on the bind pose. Women's arms hang closer (Blender: 4 vs 8 degrees).
                if (rb)
                {
                    var relax = go.AddComponent<RelaxedPose>();
                    relax.maxArmSplay = fem ? 6f : 9f;
                    relax.Capture();
                }
                else
                {
                    // Named townsfolk (MakeHuman): their clips keep their own hands, but the head and neck side tilt
                    // is capped the same way (B1436, "weird head tilts").
                    var relax = go.AddComponent<RelaxedPose>();
                    relax.relaxFingers = false;
                    relax.Capture();
                }
                // Strand cards on the named townsfolk's hair shells (B1450) are off: the user found them unnatural ("Hair does
                // not look natural now", Dec 25, 2026): they read as stray spikes past the outline and over the ears.
                // HairCards.cs stays for a later, closer-fitting pass. if (!bg) HairCards.Add(go, Gen, Art);
                CullWhenSmall(go);
                PrefabUtility.SaveAsPrefabAsset(go, $"{PrefabDir}/{(bg ? "Background_" : "Townsfolk_")}{p.name}.prefab");
                UnityEngine.Object.DestroyImmediate(go);
            }
            // Merfolk (hidden underwater city): Generic rig, their own Idle/Swim clips, MerWander instead of PersonWander.
            var merControllers = new Dictionary<string, AnimatorController>();
            foreach (var p in data.merfolk ?? new Person[0])
            {
                // A look is the same body with other hair, top and tail (B1574, Tools/people/build_merfolk.py LOOKS).
                var go = Instantiate(p.model, mats, p.look);
                var info = go.AddComponent<PersonInfo>();
                info.displayName = p.name;
                info.role = p.role;
                info.place = p.place;
                if (!merControllers.TryGetValue(p.model, out var merController)) merControllers[p.model] = merController = MerController(p.model);
                SetAnimator(go, merController);
                CullWhenSmall(go);
                var w = go.AddComponent<MerWander>();
                go.AddComponent<MerFace>().Rest();
                if (p.wander > 0f) w.radius = p.wander;
                PrefabUtility.SaveAsPrefabAsset(go, $"{PrefabDir}/Mer_{p.name}.prefab");
                UnityEngine.Object.DestroyImmediate(go);
            }
            AssetDatabase.SaveAssets();
            Debug.Log($"[People] built {data.riders.Length} riders, {data.townsfolk.Length} townsfolk, {data.background.Length} background people, {(data.merfolk ?? new Person[0]).Length} merfolk");
        }

        static void Folder(string parent, string name)
        {
            if (!AssetDatabase.IsValidFolder(parent + "/" + name)) AssetDatabase.CreateFolder(parent, name);
        }

        static Color ToColor(float[] c) =>
            c == null || c.Length < 3 ? Color.white : new Color(c[0], c[1], c[2], c.Length > 3 ? c[3] : 1f);

        static Texture2D Tex(string file) =>
            string.IsNullOrEmpty(file) ? null : AssetDatabase.LoadAssetAtPath<Texture2D>($"{Art}/Textures/{file}");

        static Material CreateMaterial(MatSpec s, string baseMap, string assetName)
        {
            var m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = assetName };
            var col = ToColor(s.color);
            if (s.hairTint) col = new Color(0.33f, 0.21f, 0.13f, 1f); // brown until RiderAppearance tints it
            // Blue water takes the red out of the light, so deep brown skin read as black in the sea city (B1574): the
            // merfolk who have it are given that light back.
            if (s.model.StartsWith("Mer_") && s.name.EndsWith("_Skin") && baseMap != null && baseMap.Contains("african")) col *= new Color(1.75f, 1.40f, 1.27f, 1f);
            // Fair skin went the gray of a drowned face in the same light (B2050, build 3770): some of its red back too.
            else if (s.model.StartsWith("Mer_") && s.name.EndsWith("_Skin")) col *= new Color(1.15f, 1f, 0.96f, 1f);
            // The lids shade an eye, and its white is never white: under water the merfolk's shone pale blue out of their faces
            // like lamps (B2050, build 3769).
            if (s.model.StartsWith("Mer_") && s.name == "M_NPC_Eyes") col *= new Color(0.84f, 0.72f, 0.66f, 1f);
            // A white cornea laid a pale veil over brown irises, so the whole eye read as blind and gray (build 3770).
            if (s.model.StartsWith("Mer_") && s.name == "M_NPC_Cornea") col = new Color(0f, 0f, 0f, col.a);
            m.SetColor("_BaseColor", col);
            var t = Tex(baseMap);
            if (t) m.SetTexture("_BaseMap", t);
            var n = Tex(s.normalMap);
            // The townsfolk's hair: strand relief from Tools/people/hair_strands.py (B1475), on the shell itself, so
            // single strands catch the light with nothing past the hair's outline.
            if (n == null && baseMap != null && PeopleImportRules.IsStrandHair(System.IO.Path.GetFileNameWithoutExtension(baseMap)))
                n = Tex(baseMap.Replace("_col.png", "_nor.png"));
            if (n)
            {
                m.SetTexture("_BumpMap", n);
                m.SetFloat("_BumpScale", 1f);
                m.EnableKeyword("_NORMALMAP");
            }
            m.SetFloat("_Metallic", 0f);
            float matte = Matte(s);
            m.SetFloat("_Smoothness", matte);
            if (matte < s.smoothness) WasSmoothness[m] = s.smoothness;
            // Townsfolk eyes and corneas mirrored the bright sky over the iris, so outdoors the eyes read pale and
            // lifeless (B1450): no sky reflection on them, only the sun's small highlight.
            // The merfolk the same from head to fin (B2050): under water there is no sky to mirror, only the blue around them.
            // It left their eyes pale and drew a thin white line around every cheek, arm and tail.
            if (s.model.StartsWith("Townsfolk_") && s.smoothness >= 0.8f || s.model.StartsWith("Mer_"))
            {
                m.SetFloat("_EnvironmentReflections", 0f);
                m.EnableKeyword("_ENVIRONMENTREFLECTIONS_OFF");
            }
            if (s.doubleSided)
            {
                m.SetFloat("_Cull", (float)CullMode.Off);
                m.doubleSidedGI = true;
            }
            if (s.alphaClip > 0f)
            {
                m.SetFloat("_AlphaClip", 1f);
                m.SetFloat("_Cutoff", s.alphaClip);
                m.EnableKeyword("_ALPHATEST_ON");
                m.renderQueue = (int)RenderQueue.AlphaTest;
                // Soft stroke edges with MSAA (alpha to coverage) on brows, lashes (B642) and Rocketbox hair cards, instead of hard cut lines.
                if (baseMap != null && (baseMap.Contains("Eyebrow") || baseMap.Contains("Eyelash")
                        || (baseMap.StartsWith("RB_") && baseMap.Contains("_opacity_col") && !baseMap.Contains("glasses"))
                        || PeopleImportRules.IsStrandHair(System.IO.Path.GetFileNameWithoutExtension(baseMap)))
                    && m.HasProperty("_AlphaToMask"))
                    m.SetFloat("_AlphaToMask", 1f);
            }
            if (s.transparent)
            {
                m.SetFloat("_Surface", 1f);
                m.SetFloat("_Blend", 0f);
                m.SetFloat("_SrcBlend", (float)BlendMode.SrcAlpha);
                m.SetFloat("_DstBlend", (float)BlendMode.OneMinusSrcAlpha);
                m.SetFloat("_ZWrite", 0f);
                m.SetFloat("_BlendModePreserveSpecular", 0f);   // the cornea's shine fades with its alpha: no pale glassy sheen
                m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
                m.SetOverrideTag("RenderType", "Transparent");
                m.renderQueue = (int)RenderQueue.Transparent;
            }
            // The named townsfolk's, the rider's and the merfolk's hair takes its own matte strand shader (B1475), in the
            // classic and the bright style. Every such hair texture has a flow map beside it.
            var flow = s.name.Contains("_Hair") && baseMap != null && PeopleImportRules.IsStrandHair(System.IO.Path.GetFileNameWithoutExtension(baseMap)) ? Tex(baseMap.Replace("_col.png", "_flow.png")) : null;
            if (flow != null) StrandHair(m, flow);
            AssetDatabase.CreateAsset(m, $"{Gen}/Materials/{assetName}.mat");
            return m;
        }

        /// <summary>The townsfolk's hair materials as they were on URP Lit (for the before/after stills only).</summary>
        public static readonly Dictionary<Material, Material> HairOnLit = new Dictionary<Material, Material>();

        static void StrandHair(Material m, Texture2D flow)
        {
            var sh = AssetDatabase.LoadAssetAtPath<Shader>(Art + "/Hair.shader");
            if (sh == null || ShaderUtil.ShaderHasError(sh))
            {
                // Say why, and keep the hair on Lit: people without the new hair are better than no people.
                string why = "";
                if (sh != null)
                    foreach (var e in ShaderUtil.GetShaderMessages(sh)) why += $"\n  {e.severity} {e.file}({e.line}): {e.message} (on {e.platform})";
                Debug.LogError($"[People] Hair.shader FAIL on {m.name}: {(sh == null ? "not found" : "does not compile")}{why}");
                return;
            }
            HairOnLit[m] = new Material(m) { hideFlags = HideFlags.HideAndDontSave };
            WasSmoothness.Remove(m);            // no smoothness on this shader
            int queue = m.renderQueue;
            m.shader = sh;                      // same property names as Lit, so color, cutoff and relief carry over
            m.renderQueue = queue;
            m.SetTexture("_FlowMap", flow);
            m.SetFloat("_Sheen", 0.6f);
            m.SetFloat("_RootDark", 0.35f);
            m.SetFloat("_BumpScale", 0.8f);
            m.SetFloat("_LockDepth", 0.25f);
            // Gaps between the locks at the hair's outline (realism pass, Dec 30): full on hair that hangs clear of
            // the head, less on short hair, which lies close to the scalp.
            string hair = flow.name.ToLowerInvariant();       // the hairstyle, from its texture name
            bool hangs = hair.Contains("long") || hair.Contains("bob") || hair.Contains("ponytail") || hair.Contains("braid") || hair.Contains("pigtails") || hair.Contains("culturalibre");
            // Light: at 1 the gaps tore black notches into the crown and sides (build 3711).
            m.SetFloat("_EdgeThin", hangs && !hair.Contains("shortponytail") ? 0.35f : 0.2f);
            m.SetFloat("_GapShade", 0.6f);
            // The strand-by-strand hairline is off: in build 3710 the skin it uncovered showed as pale flecks along the
            // rider's hairline (the opening's close-up), not as fine hairs.
            m.SetFloat("_Hairline", 0f);
        }

        /// <summary>The townsfolk and cityfolk materials made matte by <see cref="Matte"/>, with their old smoothness
        /// (for the before/after stills only).</summary>
        public static readonly Dictionary<Material, float> WasSmoothness = new Dictionary<Material, float>();

        /// <summary>
        /// Townsfolk and cityfolk read wet and plastic in daylight on a phone (user photo, Dec 25, 2026, B1450): the sky
        /// shone off skin, hair cards and shirts. Matte skin, hair and cloth; eyes and corneas (0.8 and up) keep their shine.
        /// The player's rider is matte too (B1757: a shirt in the classic style looked wet on a PC), with leather boots
        /// keeping a little polish. The merfolk keep their own values.
        /// </summary>
        static float Matte(MatSpec s)
        {
            bool rb = s.model.StartsWith("RB_"), town = s.model.StartsWith("Townsfolk_");
            string n = s.name;
            if (s.model.StartsWith("Rider_") && s.smoothness < 0.8f)
            {
                if (n == "M_Skin") return Mathf.Min(s.smoothness, 0.22f);
                if (n.Contains("Shoes") || n.Contains("Boots")) return Mathf.Min(s.smoothness, 0.32f);
                return Mathf.Min(s.smoothness, n.Contains("Hair") ? 0.12f : 0.08f);
            }
            if ((!rb && !town) || s.smoothness >= 0.8f) return s.smoothness;
            if (n.EndsWith("_head") || n.EndsWith("_Skin")) return Mathf.Min(s.smoothness, 0.18f);
            if (n.EndsWith("_opacity") || n.EndsWith("_Hair")) return Mathf.Min(s.smoothness, 0.12f);
            return Mathf.Min(s.smoothness, 0.08f);
        }

        static GameObject Instantiate(string model, Dictionary<string, Material> mats, string look = null)
        {
            var src = AssetDatabase.LoadAssetAtPath<GameObject>($"{Art}/Models/{model}.fbx");
            if (src == null) throw new Exception("[People] missing model " + model);
            var go = (GameObject)PrefabUtility.InstantiatePrefab(src);
            PrefabUtility.UnpackPrefabInstance(go, PrefabUnpackMode.OutermostRoot, InteractionMode.AutomatedAction);
            go.name = model;
            foreach (var r in go.GetComponentsInChildren<Renderer>(true))
            {
                var shared = r.sharedMaterials;
                for (int i = 0; i < shared.Length; i++)
                {
                    string key = model + "|" + (shared[i] ? shared[i].name : "");
                    if (!string.IsNullOrEmpty(look) && shared[i] && mats.TryGetValue(look + "|" + shared[i].name, out var own)) shared[i] = own;
                    else if (mats.TryGetValue(key, out var mat)) shared[i] = mat;
                    else Debug.LogWarning($"[People] no material spec for '{key}'");
                }
                r.sharedMaterials = shared;
                if (r is SkinnedMeshRenderer smr) smr.updateWhenOffscreen = false;
                // The thin face parts (eyebrow and eyelash cards, the glassy cornea shell) cast no shadows: their cards
                // reach out to the temples, and in sunlight their shadow drew pale "lens" bands round the eyes.
                r.shadowCastingMode = FacePart(r.name) ? ShadowCastingMode.Off : ShadowCastingMode.On;
            }
            return go;
        }

        static bool Extra(string material)
        {
            string n = material.ToLowerInvariant();
            return n.Contains("helmet") || n.Contains("tools") || n.Contains("stetos") || n.EndsWith("_hat") || n.Contains("pistol");
        }

        /// <summary>Takes the work gear off a Rocketbox body used for a named townsperson (B1984): the meshes drawn with a
        /// helmet, tool belt, stethoscope, cap or holster material. A mesh that is only gear loses its renderer; a mesh
        /// that shares gear with the body gets a copy with those parts emptied.</summary>
        static void HideExtras(GameObject go, string folder)
        {
            foreach (var r in go.GetComponentsInChildren<Renderer>(true))
            {
                var shared = r.sharedMaterials;
                var extra = shared.Select(m => m != null && Extra(m.name)).ToArray();
                if (!extra.Any(e => e)) continue;
                if (extra.All(e => e)) { Debug.Log($"[People] {go.name}: gear mesh '{r.name}' removed"); UnityEngine.Object.DestroyImmediate(r); continue; }
                try
                {
                    var smr = r as SkinnedMeshRenderer;
                    var mf = r.GetComponent<MeshFilter>();
                    var src = smr != null ? smr.sharedMesh : mf != null ? mf.sharedMesh : null;
                    if (src == null) continue;
                    var mesh = UnityEngine.Object.Instantiate(src);
                    mesh.name = src.name + "_plain";
                    var keep = shared.First(m => m != null && !Extra(m.name));
                    for (int i = 0; i < shared.Length; i++)
                    {
                        if (!extra[i]) continue;
                        if (i < mesh.subMeshCount) mesh.SetTriangles(new int[0], i);
                        shared[i] = keep;
                    }
                    AssetDatabase.CreateAsset(mesh, $"{folder}/{go.name}_{r.name}_plain.asset");
                    if (smr != null) smr.sharedMesh = mesh; else mf.sharedMesh = mesh;
                    r.sharedMaterials = shared;
                    Debug.Log($"[People] {go.name}: gear parts of '{r.name}' emptied");
                }
                catch (Exception e) { Debug.LogError($"[People] gear FAIL on {go.name}/{r.name}: {e}"); }
            }
        }

        public static bool FacePart(string meshName) =>
            meshName.Contains("Eyebrow") || meshName.Contains("Eyelash") || meshName.Contains("Cornea");

        static AnimationClip Clip(string fbxModel, string suffix, string folder = "Models")
        {
            var clips = AssetDatabase.LoadAllAssetsAtPath($"{Art}/{folder}/{fbxModel}.fbx").OfType<AnimationClip>()
                .Where(c => !c.name.StartsWith("__preview__")).ToArray();
            var c = suffix == null ? clips.FirstOrDefault() : clips.FirstOrDefault(x => x.name.EndsWith(suffix));
            if (c == null) Debug.LogWarning($"[People] no clip '{suffix}' in {fbxModel} (has: {string.Join(", ", clips.Select(x => x.name))})");
            return c;
        }

        static AnimationClip RB(string id) => Clip("RB_" + id, null, "Animations");
        // The Rocketbox clips retargeted in Blender onto a MakeHuman skeleton (Tools/people/retarget_mh.py). MakeHuman
        // people play these: their rest pose has bent elbows and knees, and Unity's Humanoid retargeting from the
        // straight Rocketbox rest turned that into a crouch with arms pushed forward.
        static AnimationClip MH(string id) => Clip("MH_" + id, null, "Animations");
        static AnimationClip NpcClip(string model, string id) => model.StartsWith("RB_") ? RB(id) : MH(id);

        static AnimatorController RiderController(string model, string tag)
        {
            var path = $"{Gen}/{model}.controller";
            AssetDatabase.DeleteAsset(path);
            var ctrl = AnimatorController.CreateAnimatorControllerAtPath(path);
            ctrl.AddParameter("Speed", AnimatorControllerParameterType.Float);
            ctrl.AddParameter("Riding", AnimatorControllerParameterType.Bool);
            var sm = ctrl.layers[0].stateMachine;
            var idle = sm.AddState("Idle"); idle.motion = Clip(model, "Idle");
            var walk = sm.AddState("Walk"); walk.motion = MH(tag + "_Walk");
            var ride = sm.AddState("RideSit"); ride.motion = Clip(model, "RideSit");
            sm.defaultState = idle;
            WalkTransitions(idle, walk);
            var toRide = sm.AddAnyStateTransition(ride);
            toRide.AddCondition(AnimatorConditionMode.If, 0f, "Riding");
            toRide.canTransitionToSelf = false; toRide.duration = 0.25f; toRide.hasExitTime = false;
            var off = ride.AddTransition(idle);
            off.AddCondition(AnimatorConditionMode.IfNot, 0f, "Riding");
            off.duration = 0.25f; off.hasExitTime = false;
            OnFootStates(ctrl, sm, idle, tag);
            return ctrl;
        }

        /// <summary>The player on foot, seen from behind (B1526; driven by Ranch.WalkFigure): Move blends walk, run and
        /// fast run by Pace (the clips' own ground speeds, measured in Blender, m/s) and plays at MoveRate; ChairSit is
        /// sitting on a chair or bench. Only while OnFoot or Seated is set, so the creator, the opening, the jobs and
        /// the travelers, who share this controller, are as before.</summary>
        static void OnFootStates(AnimatorController ctrl, AnimatorStateMachine sm, AnimatorState idle, string tag)
        {
            ctrl.AddParameter("Pace", AnimatorControllerParameterType.Float);
            ctrl.AddParameter(new AnimatorControllerParameter { name = "MoveRate", type = AnimatorControllerParameterType.Float, defaultFloat = 1f });
            ctrl.AddParameter("OnFoot", AnimatorControllerParameterType.Bool);
            ctrl.AddParameter("Seated", AnimatorControllerParameterType.Bool);
            var tree = new BlendTree { name = "Move", blendType = BlendTreeType.Simple1D, blendParameter = "Pace", useAutomaticThresholds = false, hideFlags = HideFlags.HideInHierarchy };
            AssetDatabase.AddObjectToAsset(tree, ctrl);
            // The three clips step with the same foot at the same point of the cycle, so they blend cleanly.
            bool girl = tag == "F";
            tree.AddChild(MH(tag + "_RunWalk"), girl ? 1.02f : 0.95f);
            tree.AddChild(MH(tag + "_Run"), 2.72f);
            tree.AddChild(MH(tag + "_RunFast"), 5.6f);
            var move = sm.AddState("Move"); move.motion = tree;
            move.speedParameter = "MoveRate"; move.speedParameterActive = true;
            move.iKOnFeet = true;    // The feet go exactly where the clip puts them, as for the townsfolk. Without it Unity's own guess
                                     // from the joint angles swung the shins out and turned the feet (B1589, "legs going everywhere").
            var go = idle.AddTransition(move);
            go.AddCondition(AnimatorConditionMode.If, 0f, "OnFoot"); go.AddCondition(AnimatorConditionMode.Greater, 0.1f, "Pace");
            go.duration = 0.15f; go.hasExitTime = false;
            var stop = move.AddTransition(idle);
            stop.AddCondition(AnimatorConditionMode.Less, 0.1f, "Pace"); stop.duration = 0.2f; stop.hasExitTime = false;
            var leave = move.AddTransition(idle);
            leave.AddCondition(AnimatorConditionMode.IfNot, 0f, "OnFoot"); leave.duration = 0.1f; leave.hasExitTime = false;
            var sit = sm.AddState("ChairSit"); sit.motion = MH(tag + "_Sit");
            var down = sm.AddAnyStateTransition(sit);
            down.AddCondition(AnimatorConditionMode.If, 0f, "Seated");
            down.canTransitionToSelf = false; down.duration = 0.35f; down.hasExitTime = false;
            var up = sit.AddTransition(idle);
            up.AddCondition(AnimatorConditionMode.IfNot, 0f, "Seated"); up.duration = 0.3f; up.hasExitTime = false;
        }

        static readonly Dictionary<string, AnimatorController> npcCtrls = new Dictionary<string, AnimatorController>();
        /// <summary>The clip each calmed state played before B1436 ("controller path|state"), for the before stills.</summary>
        internal static readonly Dictionary<string, Motion> CalmedFrom = new Dictionary<string, Motion>();

        static AnimatorController NpcController(string tag, string model, bool named)
        {
            var path = $"{Gen}/Npc_{(model.StartsWith("RB_") ? "RB" : "MH")}_{tag}.controller";
            if (npcCtrls.TryGetValue(path, out var cached) && cached != null) return cached;
            AssetDatabase.DeleteAsset(path);
            var ctrl = AnimatorController.CreateAnimatorControllerAtPath(path);
            ctrl.AddParameter("Speed", AnimatorControllerParameterType.Float);
            ctrl.AddParameter("Talking", AnimatorControllerParameterType.Bool);
            // Variety (B303): PersonWander picks an idle every few seconds, a walk style per person, and switches
            // between talking and listening while in a conversation. TalkOffset starts the talk clip at a random point.
            foreach (var n in new[] { "IdleVar", "WalkVar", "TalkVar" }) ctrl.AddParameter(n, AnimatorControllerParameterType.Int);
            ctrl.AddParameter("TalkOffset", AnimatorControllerParameterType.Float);
            var sm = ctrl.layers[0].stateMachine;
            AnimatorState State(string name, string clip)
            {
                var st = sm.AddState(name); st.motion = NpcClip(model, tag + "_" + clip);
                st.iKOnFeet = true;   // plant the feet where the clip puts them
                return st;
            }
            var idles = new[] { State("Idle", "Idle"), State("Idle2", "Idle2"), State("Idle3", "Idle3") };
            var walks = new[] { State("Walk", "Walk"), State("Walk2", "Walk2"), State("Walk3", "Walk3") };
            var talk = State("Talk", "Talk"); talk.cycleOffsetParameter = "TalkOffset"; talk.cycleOffsetParameterActive = true;
            var listen = State("Listen", "Listen"); listen.cycleOffsetParameter = "TalkOffset"; listen.cycleOffsetParameterActive = true;
            // Calm across the board (B1436, user Dec 25: "Characters still doing weird head tilts / Still have awkward
            // hand motions / Calm all that down across the board"): the look-around idles and the talk and listen clips
            // tilt and bob the head and wave the hands, so every one of those states plays the plain standing idle.
            // People still turn to look at whoever they talk to (look-at IK) and shift their stance now and then.
            // The states stay, so every script that sets IdleVar, TalkVar or Talking keeps working.
            foreach (var st in new[] { idles[1], idles[2], talk, listen })
            {
                CalmedFrom[path + "|" + st.name] = st.motion;
                st.motion = idles[0].motion;
            }
            // Look-at IK for PersonWander (heads follow the player nearby).
            var layers = ctrl.layers; layers[0].iKPass = true; ctrl.layers = layers;
            sm.defaultState = idles[0];
            AnimatorStateTransition Any(AnimatorState to, float dur)
            {
                var t = sm.AddAnyStateTransition(to);
                t.canTransitionToSelf = false; t.hasExitTime = false; t.duration = dur;
                return t;
            }
            var tk = Any(talk, 0.4f); tk.AddCondition(AnimatorConditionMode.If, 0f, "Talking"); tk.AddCondition(AnimatorConditionMode.Equals, 0f, "TalkVar");
            var ls = Any(listen, 0.6f); ls.AddCondition(AnimatorConditionMode.If, 0f, "Talking"); ls.AddCondition(AnimatorConditionMode.Equals, 1f, "TalkVar");
            for (int k = 0; k < walks.Length; k++)
            {
                var t = Any(walks[k], 0.25f);
                t.AddCondition(AnimatorConditionMode.IfNot, 0f, "Talking");
                t.AddCondition(AnimatorConditionMode.Greater, 0.1f, "Speed");
                t.AddCondition(AnimatorConditionMode.Equals, k, "WalkVar");
            }
            for (int k = 0; k < idles.Length; k++)
            {
                var t = Any(idles[k], 0.6f);
                t.AddCondition(AnimatorConditionMode.IfNot, 0f, "Talking");
                t.AddCondition(AnimatorConditionMode.Less, 0.1f, "Speed");
                t.AddCondition(AnimatorConditionMode.Equals, k, "IdleVar");
            }
            // Calm arms: an arms-only layer holding the standing idle. PersonWander raises its weight while talking,
            // so the Rocketbox talk gestures (up to 68 cm of hand travel) come out at a normal conversational size.
            var mask = new AvatarMask();
            for (int i = 0; i < (int)AvatarMaskBodyPart.LastBodyPart; i++) mask.SetHumanoidBodyPartActive((AvatarMaskBodyPart)i, false);
            foreach (var bp in new[] { AvatarMaskBodyPart.LeftArm, AvatarMaskBodyPart.RightArm, AvatarMaskBodyPart.LeftFingers, AvatarMaskBodyPart.RightFingers })
                mask.SetHumanoidBodyPartActive(bp, true);
            mask.name = "Arms";
            AssetDatabase.AddObjectToAsset(mask, ctrl);
            ctrl.AddLayer("Calm");
            layers = ctrl.layers;
            layers[1].avatarMask = mask; layers[1].defaultWeight = 0f; layers[1].blendingMode = AnimatorLayerBlendingMode.Override;
            ctrl.layers = layers;
            var calm = layers[1].stateMachine.AddState("Idle"); calm.motion = idles[0].motion;
            npcCtrls[path] = ctrl;
            return ctrl;
        }

        /// <summary>
        /// One-level LOD group: the person stops rendering below 1.5% of screen height (about 100 m away on a phone),
        /// so a busy town costs nothing from across the map. The player rider never gets one.
        /// </summary>
        static void CullWhenSmall(GameObject go)
        {
            var lg = go.AddComponent<LODGroup>();
            lg.SetLODs(new[] { new LOD(0.015f, go.GetComponentsInChildren<Renderer>(true)) });
            lg.RecalculateBounds();
        }

        static AnimatorController MerController(string model)
        {
            var path = $"{Gen}/{model}.controller";
            AssetDatabase.DeleteAsset(path);
            var ctrl = AnimatorController.CreateAnimatorControllerAtPath(path);
            ctrl.AddParameter("Speed", AnimatorControllerParameterType.Float);
            var sm = ctrl.layers[0].stateMachine;
            var idle = sm.AddState("Idle"); idle.motion = Clip(model, "Idle");
            var swim = sm.AddState("Swim"); swim.motion = Clip(model, "Swim");
            sm.defaultState = idle;
            var a = idle.AddTransition(swim);
            a.AddCondition(AnimatorConditionMode.Greater, 0.2f, "Speed"); a.duration = 0.6f; a.hasExitTime = false;
            var b = swim.AddTransition(idle);
            b.AddCondition(AnimatorConditionMode.Less, 0.2f, "Speed"); b.duration = 0.8f; b.hasExitTime = false;
            return ctrl;
        }

        static void WalkTransitions(AnimatorState idle, AnimatorState walk)
        {
            var a = idle.AddTransition(walk);
            a.AddCondition(AnimatorConditionMode.Greater, 0.1f, "Speed"); a.duration = 0.2f; a.hasExitTime = false;
            var b = walk.AddTransition(idle);
            b.AddCondition(AnimatorConditionMode.Less, 0.1f, "Speed"); b.duration = 0.2f; b.hasExitTime = false;
        }

        static void SetAnimator(GameObject go, RuntimeAnimatorController ctrl)
        {
            var animator = go.GetComponent<Animator>();
            if (animator == null) animator = go.AddComponent<Animator>();
            animator.runtimeAnimatorController = ctrl;
            animator.applyRootMotion = false;
            animator.cullingMode = AnimatorCullingMode.CullUpdateTransforms;
        }
    }
}
