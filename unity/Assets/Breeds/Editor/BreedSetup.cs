using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.Animations;
using UnityEngine;

namespace Breeds.EditorTools
{
    /// <summary>
    /// Turns a horse built by RanchSceneBuilder into one of the breeds in Resources/Breeds/breeds.json: body
    /// blend shapes, bone carriage (HorseBreed), height, coats and name. Called from RanchSceneBuilder.BuildHerds.
    /// </summary>
    public static class BreedSetup
    {
        const string Gen = "Assets/Breeds/Generated";
        // A blend shape at full weight is this much wider (or thicker); breeds set weights from their factors.
        // The blend shapes hold half a step of change at full weight, so breeds up to 1.5 (the stocky Shetland, Dec 23)
        // stay under 100: Unity may clamp weights above 100, which capped every breed at 1.25 before.
        const float ShapeStep = 0.5f;
        static readonly string[] Shapes = { "BreedWide", "BreedDeep", "BreedNeck", "BreedLegs" };
        static readonly Dictionary<string, Mesh> Meshes = new Dictionary<string, Mesh>();

        /// <summary>Breed of each wild horse, by herd and place in the herd. Every breed is on the Paint body now (B481).</summary>
        static readonly string[][] Herds =
        {
            // Every breed in breeds.json has at least one herd horse: the horse dealers, the breeding barn and the
            // show pen copy a herd horse of the breed (B487, B490). Slots 3 and 4 of a herd are the young ones.
            new[] { "Mustang", "Appaloosa", "Saddlebred", "Knabstrupper", "Mustang" },
            new[] { "Quarter Horse", "Paint", "Arabian", "Haflinger", "Gypsy Vanner", "Thoroughbred", "Shetland pony" },
            new[] { "Friesian", "Clydesdale", "Morgan", "Percheron", "Andalusian", "Akhal-Teke" },
            // Herds 4 and 5 (Dec 23): the breeds added from the user's breed chart. Slots 3 and 4 stay young.
            new[] { "Shire", "Belgian Draft", "Suffolk Punch", "Mustang", "Paint", "Fjord", "Icelandic", "Tennessee Walking Horse", "Welsh pony", "Falabella" },
            new[] { "Missouri Fox Trotter", "Hanoverian", "Dutch Warmblood", "Quarter Horse", "Morgan", "Lipizzaner", "Paso Fino", "Connemara", "Rocky Mountain Horse", "Standardbred" },
        };

        /// <summary>How many horses each wild herd has (one per Herds row).</summary>
        public static readonly int[] HerdSizes = { 5, 7, 6, 10, 10 };

        /// <summary>The breed for wild horse <paramref name="i"/> of herd <paramref name="k"/>; "" keeps the plain model (a Paint).</summary>
        public static string WildBreed(int k, int i) =>
            k >= 0 && k < Herds.Length && i >= 0 && i < Herds[k].Length ? Herds[k][i] : "";

        /// <summary>The model a breed is built on, or null for an unknown or empty breed.</summary>
        public static string ModelFor(string breed) => BreedCatalog.Find(breed ?? "")?.model;

        /// <summary>The neck bones a mane was given; its bone lines are still measured without them.</summary>
        static readonly HashSet<string> Added = new HashSet<string>();

        /// <summary>
        /// The model's mane came without one of the neck bones, which carries up to half of the skin there, so as the neck moved
        /// the hair stood off it or sank in (B1984). The hair's mesh gets that bone, with no weight on it yet: the mane cuts give
        /// it some. Safe to call again. Same as in hair_style of Tools/blender/breed_preview.py.
        /// </summary>
        static void NeckBones(Transform inst)
        {
            var skins = inst.GetComponentsInChildren<SkinnedMeshRenderer>(true);
            var coat = skins.FirstOrDefault(r => r.sharedMaterial != null && r.sharedMaterial.name.ToLowerInvariant().Contains("coat") && r.name != "Feathers");
            if (coat == null || coat.sharedMesh == null) return;
            var coatBones = coat.bones; var coatBind = coat.sharedMesh.bindposes;
            foreach (var smr in skins)
            {
                var src = smr.sharedMesh;
                if (src == null || smr.sharedMaterial == null || !smr.sharedMaterial.name.ToLowerInvariant().Contains("hair")) continue;
                var bones = smr.bones; var bind = src.bindposes;
                if (bind.Length != bones.Length || coatBind.Length != coatBones.Length) continue;
                var missing = Enumerable.Range(0, coatBones.Length).Where(i => coatBones[i] != null && coatBones[i].name.Contains("Neck") && System.Array.IndexOf(bones, coatBones[i]) < 0).ToArray();
                int both = System.Array.FindIndex(coatBones, t => t != null && System.Array.IndexOf(bones, t) >= 0);
                if (missing.Length == 0 || both < 0) continue;
                foreach (int i in missing) Added.Add(coatBones[i].name);
                // From the hair mesh's space to the coat's, through a bone both are skinned to.
                Matrix4x4 over = coatBind[both].inverse * bind[System.Array.IndexOf(bones, coatBones[both])];
                string key = src.name + "_neck";
                if (!Meshes.TryGetValue(key, out var mesh) || mesh == null)
                {
                    mesh = Object.Instantiate(src);
                    mesh.name = src.name;
                    mesh.bindposes = bind.Concat(missing.Select(i => coatBind[i] * over)).ToArray();
                    Directory.CreateDirectory(Path.GetFullPath(Gen));
                    string path = $"{Gen}/{Sanitize(key)}.asset";
                    AssetDatabase.DeleteAsset(path);
                    AssetDatabase.CreateAsset(mesh, path);
                    Meshes[key] = mesh;
                    Debug.Log($"[Breeds] mane neck bones: {string.Join(", ", missing.Select(i => coatBones[i].name))} added to {src.name}");
                }
                smr.sharedMesh = mesh;
                smr.bones = bones.Concat(missing.Select(i => coatBones[i])).ToArray();
            }
        }

        /// <summary>Gives a horse with no breed (the plain Paint) the same meshes as every breed, in the plain shape. Its saddle then
        /// has the belly straps fitted to the coat (B1984, build 3766: the front strap still sank in on these horses only).</summary>
        public static void Plain(Ranch.RanchHorse horse)
        {
            if (horse == null || horse.model == null || horse.model.childCount == 0) return;
            var inst = horse.model.GetChild(0);
            string body = BodyOf(inst);
            var rig = body == "PaintHorse" ? BreedCatalog.RigFor(body) : null;
            if (rig == null) return;
            NeckBones(inst);
            var skins = inst.GetComponentsInChildren<SkinnedMeshRenderer>(true);
            var skin = skins.FirstOrDefault(r => r.sharedMaterial != null && r.sharedMaterial.name.ToLowerInvariant().Contains("coat") && r.name != "Feathers");
            foreach (var smr in skins)
            {
                var mesh = BreedMesh(smr, rig, horse.model, skin);
                if (mesh != null && skin != null) mesh = HairStyle(mesh, smr, horse.model, LongMane, skin, BreedMesh(skin, rig, horse.model));
                if (mesh != null) smr.sharedMesh = mesh;
            }
        }

        /// <summary>Makes the horse that breed. Call after the horse has its final scale, coat arrays and kind.</summary>
        public static bool Apply(Ranch.RanchHorse horse, string breedName)
        {
            if (horse == null || horse.model == null || horse.model.childCount == 0) return false;
            var tilt = horse.model;
            var inst = tilt.GetChild(0);
            // The shape for the body this horse really has (breeds moved to the Paint body on Dec 22, 2026, B481;
            // the creator's starter keeps the Akhal-Teke body and its starter-only Morgan entry).
            string body = BodyOf(inst);
            var b = BreedCatalog.FindFor(breedName ?? "", body);
            if (b == null) return false;
            var rig = BreedCatalog.RigFor(b.model);
            if (rig == null || (body != null && body != b.model)) { Debug.LogWarning($"[Breeds] cannot shape {horse.name} ({body}) as {breedName} ({b.model})"); return false; }

            NeckBones(inst);
            // Body: blend shapes on copies of the model's meshes, shared by every horse of that model.
            float W(float k) => Mathf.Max(0f, (k - 1f) / ShapeStep * 100f);
            SkinnedMeshRenderer hairSkin = null;
            Mesh foalHair = null;
            var skin = inst.GetComponentsInChildren<SkinnedMeshRenderer>(true)
                .FirstOrDefault(r => r.sharedMaterial != null && r.sharedMaterial.name.ToLowerInvariant().Contains("coat") && r.name != "Feathers");
            foreach (var smr in inst.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                var mesh = BreedMesh(smr, rig, tilt, skin);
                if (mesh == null) continue;
                // The cut a young foal of any breed wears (B1984). Its tufts use the Paint model's hair picture.
                if (skin != null && smr.sharedMaterial != null && smr.sharedMaterial.name.StartsWith("horse_hair"))
                {
                    var young = HairStyle(mesh, smr, tilt, FoalCut, skin, BreedMesh(skin, rig, tilt));
                    if (young != mesh) { hairSkin = smr; foalHair = young; }
                }
                mesh = HairStyle(mesh, smr, tilt, b, skin, skin != null ? BreedMesh(skin, rig, tilt) : null);
                smr.sharedMesh = mesh;
                smr.SetBlendShapeWeight(mesh.GetBlendShapeIndex("BreedWide"), W(b.wide));
                smr.SetBlendShapeWeight(mesh.GetBlendShapeIndex("BreedDeep"), W(b.deep));
                smr.SetBlendShapeWeight(mesh.GetBlendShapeIndex("BreedNeck"), W(b.neck));
                smr.SetBlendShapeWeight(mesh.GetBlendShapeIndex("BreedLegs"), W(b.legs));
            }

            // Feathering on the heavy breeds' lower legs (B481).
            if (b.feather > 0f && rig.feather != null && rig.feather.Length > 0)
            {
                var coatSmr = inst.GetComponentsInChildren<SkinnedMeshRenderer>(true)
                    .FirstOrDefault(r => r.sharedMaterial != null && r.sharedMaterial.name.ToLowerInvariant().Contains("coat") && r.name != "Feathers");
                if (coatSmr != null) Feathers(coatSmr, rig, tilt, b);
            }

            // Carriage and bone lengths, applied after the Animator each frame.
            var all = inst.GetComponentsInChildren<Transform>(true);
            Transform[] Match(string role) { string key = rig.Bone(role); return all.Where(t => t.name.Contains(key)).ToArray(); }
            var bones = new List<Transform>();
            var pitch = new List<float>();
            var scale = new List<float>();
            foreach (var e in b.edits ?? new BreedCatalog.Edit[0])
                foreach (var t in Match(e.bone)) { bones.Add(t); pitch.Add(e.pitch); scale.Add(e.scale <= 0f ? 1f : e.scale); }
            float lift = 0f;
            if (Mathf.Abs(b.legLength - 1f) > 0.001f)
            {
                // Longer legs from the elbow and stifle down; the body rises by what the legs gained.
                float ground = all.Min(t => tilt.InverseTransformPoint(t.position).y);
                var legs = Match("fore").Concat(Match("hind")).ToArray();
                if (legs.Length > 0)
                {
                    lift = (b.legLength - 1f) * legs.Average(t => tilt.InverseTransformPoint(t.position).y - ground);
                    foreach (var t in legs) { bones.Add(t); pitch.Add(0f); scale.Add(b.legLength); }
                }
            }
            var hb = horse.GetComponent<HorseBreed>();
            if (hb == null) hb = horse.gameObject.AddComponent<HorseBreed>();
            hb.breed = b.name;
            hb.axis = tilt;
            hb.bones = bones.ToArray();
            hb.pitch = pitch.ToArray();
            hb.scale = scale.ToArray();
            hb.hairSkin = hairSkin;
            hb.foalHair = foalHair;
            hb.grownHair = hairSkin != null ? hairSkin.sharedMesh : null;
            hb.rack = b.rack && GiveRack(horse, inst, b.name);
            inst.localPosition += Vector3.up * lift;
            if (horse.seat != null) horse.seat.localPosition += Vector3.up * lift;

            horse.transform.localScale *= b.size;
            horse.riderLegSpread *= Mathf.Lerp(1f, b.wide, 1.5f);

            // Coats: this breed's own, named with the breed ("Saddlebred chestnut").
            var coats = b.coats ?? new BreedCatalog.Coat[0];
            if (coats.Length > 0)
            {
                horse.coatTextures = coats.Select(c => string.IsNullOrEmpty(c.texture) ? null : AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/" + c.texture)).ToArray();
                horse.coatTints = coats.Select(c => c.Tint).ToArray();
                horse.hairTints = coats.Select(c => c.Hair).ToArray();
                horse.coatNames = coats.Select(c => (b.name + " " + c.name.ToLowerInvariant()).Trim()).ToArray();
                if (horse.coatIndex >= coats.Length || horse.coatIndex < 0) horse.coatIndex = 0;
                for (int i = 0; i < coats.Length; i++)
                    if (!string.IsNullOrEmpty(coats[i].texture) && horse.coatTextures[i] == null)
                        Debug.LogWarning($"[Breeds] missing coat texture Assets/{coats[i].texture}");
            }
            var needs = horse.GetComponent<Ranch.HorseNeeds>();
            if (needs != null && horse.coatNames != null && horse.coatNames.Length > 0)
                needs.displayName = (horse.coatNames[Mathf.Clamp(horse.coatIndex, 0, horse.coatNames.Length - 1)] + " " + horse.kind).Trim();
            return true;
        }

        /// <summary>Each of these breeds as a build the starter can take while the game runs (Breeds.StarterBuild): the
        /// breed is put on the horse, what changed is noted, and the horse goes back to the plain model.</summary>
        public static StarterBuild[] StarterBuilds(Ranch.RanchHorse horse, string[] breeds)
        {
            if (horse == null || horse.model == null || horse.model.childCount == 0) return new StarterBuild[0];
            var inst = horse.model.GetChild(0);
            NeckBones(inst);          // before the plain meshes are noted, so they fit the bones afterward
            var skins = inst.GetComponentsInChildren<SkinnedMeshRenderer>(true);
            var meshes = skins.Select(r => r.sharedMesh).ToArray();
            var needs = horse.GetComponent<Ranch.HorseNeeds>();
            Vector3 body = inst.localPosition, seat = horse.seat != null ? horse.seat.localPosition : Vector3.zero, size = horse.transform.localScale;
            float spread = horse.riderLegSpread;
            var (tex, tints, hairs, names, index, called) = (horse.coatTextures, horse.coatTints, horse.hairTints, horse.coatNames, horse.coatIndex, needs != null ? needs.displayName : null);
            var list = new List<StarterBuild>();
            foreach (string name in breeds)
            {
                if (Apply(horse, name))
                {
                    var hb = horse.GetComponent<HorseBreed>();
                    var hair = skins.FirstOrDefault(r => r.sharedMaterial != null && r.sharedMaterial.name.ToLowerInvariant().Contains("hair"));
                    var shaped = skins.First(r => r.sharedMesh.GetBlendShapeIndex("BreedWide") >= 0);
                    list.Add(new StarterBuild
                    {
                        breed = hb.breed,
                        shapes = StarterBuild.ShapeNames.Select(s => shaped.GetBlendShapeWeight(shaped.sharedMesh.GetBlendShapeIndex(s))).ToArray(),
                        hair = hair, hairMesh = hair != null ? hair.sharedMesh : null,
                        bones = hb.bones, pitch = hb.pitch, scale = hb.scale,
                        body = inst.localPosition, seat = horse.seat != null ? horse.seat.localPosition : Vector3.zero, legSpread = horse.riderLegSpread,
                        coatTextures = horse.coatTextures, coatTints = horse.coatTints, hairTints = horse.hairTints,
                        coats = BreedCatalog.Find(name).coats.Select(c => c.name).ToArray(),
                    });
                }
                else Debug.LogError("[Breeds] no starter build for " + name);
                for (int i = 0; i < skins.Length; i++) skins[i].sharedMesh = meshes[i];
                inst.localPosition = body;
                if (horse.seat != null) horse.seat.localPosition = seat;
                horse.transform.localScale = size;
                horse.riderLegSpread = spread;
                (horse.coatTextures, horse.coatTints, horse.hairTints, horse.coatNames, horse.coatIndex) = (tex, tints, hairs, names, index);
                if (needs != null) needs.displayName = called;
            }
            return list.ToArray();
        }

        /// <summary>Which rigged model this is, found by its head bone's name; null when neither matches.</summary>
        static string BodyOf(Transform inst)
        {
            var names = inst.GetComponentsInChildren<Transform>(true).Select(t => t.name).ToArray();
            foreach (string model in new[] { "PaintHorse", "AkhalTekeHorse" })
            {
                var rig = BreedCatalog.RigFor(model);
                if (rig != null && names.Any(n => n.Contains(rig.Bone("head")))) return model;
            }
            return null;
        }

        static readonly Dictionary<string, AnimatorOverrideController> Racks = new Dictionary<string, AnimatorOverrideController>();

        /// <summary>
        /// The rack: the Saddlebred's fast, smooth four-beat gait, in the trot's place. Its footfalls are the
        /// walk's (left hind, left fore, right hind, right fore, evenly spaced), so it is the walk clip with its
        /// time compressed until, at the trot slot's pace, it covers the trot's ground speed: no hoof slide.
        /// </summary>
        static bool GiveRack(Ranch.RanchHorse horse, Transform inst, string breed)
        {
            var animator = inst.GetComponent<Animator>();
            var ctrl = animator != null ? animator.runtimeAnimatorController as AnimatorController : null;
            if (ctrl == null) return false;
            if (!Racks.TryGetValue(breed, out var over) || over == null)
            {
                var tree = ctrl.layers[0].stateMachine.states.Select(s => s.state.motion).OfType<BlendTree>().FirstOrDefault(t => t.name == "Move" || t.blendParameter == "Speed");
                if (tree == null || tree.children.Length < 3) return false;
                var kids = tree.children;
                var walk = kids[1].motion as AnimationClip;
                var trot = kids[2].motion as AnimationClip;
                if (walk == null || trot == null || walk == trot || kids[1].threshold <= 0f) return false;
                // Walk clip pace that covers the trot speed, over the pace the trot slot plays at.
                float pace = kids[2].threshold * kids[1].timeScale / kids[1].threshold;
                float squeeze = pace / Mathf.Max(0.1f, kids[2].timeScale);
                var rack = new AnimationClip { name = "Rack", frameRate = walk.frameRate };
                foreach (var bind in AnimationUtility.GetCurveBindings(walk))
                {
                    var c = AnimationUtility.GetEditorCurve(walk, bind);
                    var keys = c.keys;
                    for (int i = 0; i < keys.Length; i++) { keys[i].time /= squeeze; keys[i].inTangent *= squeeze; keys[i].outTangent *= squeeze; }
                    AnimationUtility.SetEditorCurve(rack, bind, new AnimationCurve(keys));
                }
                rack.EnsureQuaternionContinuity();
                var settings = AnimationUtility.GetAnimationClipSettings(walk);
                settings.loopTime = true;
                AnimationUtility.SetAnimationClipSettings(rack, settings);
                Directory.CreateDirectory(Path.GetFullPath(Gen));
                string clipPath = $"{Gen}/{Sanitize(breed)}_Rack.anim", ctrlPath = $"{Gen}/{Sanitize(breed)}.overrideController";
                AssetDatabase.DeleteAsset(clipPath);
                AssetDatabase.CreateAsset(rack, clipPath);
                over = new AnimatorOverrideController(ctrl) { name = breed };
                over[trot] = rack;
                AssetDatabase.DeleteAsset(ctrlPath);
                AssetDatabase.CreateAsset(over, ctrlPath);
                Racks[breed] = over;
                Debug.Log($"[Breeds] {breed} rack: walk clip x{squeeze:0.00} faster in the trot slot ({kids[2].threshold:0.0} m/s)");
            }
            animator.runtimeAnimatorController = over;
            return true;
        }

        const float OutFlap = 0.2f;

        /// <summary>Gives every point of a piece of tack the move of the coat nearest to it, for each breed shape.</summary>
        static void FollowHide(SkinnedMeshRenderer smr, Vector3[] verts, SkinnedMeshRenderer hide, Mesh coat, Vector3[] wide, Vector3[] deep, Vector3[] neck, Vector3[] legs, Vector3[] foal, bool[] only = null)
        {
            if (coat == null || coat.GetBlendShapeIndex("BreedWide") < 0) return;
            var into = smr.transform.worldToLocalMatrix * hide.transform.localToWorldMatrix;
            // Both are bound to the same bones, so a bone they share gives the turn, wherever the two renderers stand.
            for (int i = 0; i < smr.bones.Length; i++)
            {
                int k = smr.bones[i] == null ? -1 : System.Array.IndexOf(hide.bones, smr.bones[i]);
                if (k < 0) continue;
                into = smr.sharedMesh.bindposes[i].inverse * coat.bindposes[k];
                break;
            }
            var at = coat.vertices;
            for (int i = 0; i < at.Length; i++) at[i] = into.MultiplyPoint3x4(at[i]);
            var names = new[] { "BreedWide", "BreedDeep", "BreedNeck", "BreedLegs", FoalShape.Name };
            var to = new[] { wide, deep, neck, legs, foal };
            var from = new Vector3[names.Length][];
            for (int s = 0; s < names.Length; s++)
            {
                from[s] = new Vector3[at.Length];
                int shape = coat.GetBlendShapeIndex(names[s]);
                if (shape >= 0) coat.GetBlendShapeFrameVertices(shape, 0, from[s], new Vector3[at.Length], new Vector3[at.Length]);
            }
            // The saddle's stirrup flaps go out a little farther than the coat, or a wide barrel comes through them (B1984).
            var loose = smr.bones.Select(t => t != null && t.name.Contains("Stirrup") ? OutFlap : 0f).ToArray();
            var held = smr.sharedMesh.boneWeights;
            const int Near = 6;
            var best = new int[Near];
            var dist = new float[Near];
            for (int v = 0; v < verts.Length; v++)
            {
                if (only != null && !only[v]) continue;
                for (int k = 0; k < Near; k++) { best[k] = -1; dist[k] = float.MaxValue; }
                for (int i = 0; i < at.Length; i++)
                {
                    float d = (at[i] - verts[v]).sqrMagnitude;
                    if (d >= dist[Near - 1]) continue;
                    int k = Near - 1;
                    while (k > 0 && dist[k - 1] > d) { dist[k] = dist[k - 1]; best[k] = best[k - 1]; k--; }
                    dist[k] = d; best[k] = i;
                }
                if (best[Near - 1] < 0) continue;
                float least = dist[0] * 0.05f + 1e-10f, more = 1f;
                if (held.Length == verts.Length)
                    more += loose[held[v].boneIndex0] * held[v].weight0 + loose[held[v].boneIndex1] * held[v].weight1 + loose[held[v].boneIndex2] * held[v].weight2 + loose[held[v].boneIndex3] * held[v].weight3;
                for (int s = 0; s < names.Length; s++)
                {
                    Vector3 sum = Vector3.zero;
                    float all = 0f;
                    for (int k = 0; k < Near; k++) { float w = 1f / (dist[k] + least); sum += from[s][best[k]] * w; all += w; }
                    to[s][v] = into.MultiplyVector(sum / all) * more;
                }
            }
            if (only == null && smr.name.Contains("Harness")) EvenMoves(verts, at, to);
        }

        /// <summary>How far along a harness the breed's moves are evened out, as a share of the coat's longest side.</summary>
        const float Even = 0.058f;

        /// <summary>
        /// A harness strap crosses from the barrel to the thigh and the chest, which grow by different amounts in a heavy breed:
        /// each point alone made a step in the strap (B1984). Here its points move together with those around them.
        /// </summary>
        static void EvenMoves(Vector3[] verts, Vector3[] coat, Vector3[][] to)
        {
            Vector3 lo = coat[0], hi = coat[0];
            foreach (var p in coat) { lo = Vector3.Min(lo, p); hi = Vector3.Max(hi, p); }
            float far = Mathf.Max(hi.x - lo.x, hi.y - lo.y, hi.z - lo.z) * Even, near = far * far, fall = 4f / near;
            var sum = new Vector3[to.Length];
            var even = new Vector3[to.Length][];
            for (int s = 0; s < to.Length; s++) even[s] = new Vector3[verts.Length];
            for (int v = 0; v < verts.Length; v++)
            {
                float all = 0f;
                for (int s = 0; s < to.Length; s++) sum[s] = Vector3.zero;
                for (int i = 0; i < verts.Length; i++)
                {
                    float d = (verts[i] - verts[v]).sqrMagnitude;
                    if (d >= near) continue;
                    float w = Mathf.Exp(-d * fall);
                    all += w;
                    for (int s = 0; s < to.Length; s++) sum[s] += to[s][i] * w;
                }
                for (int s = 0; s < to.Length; s++) even[s][v] = sum[s] / all;
            }
            for (int s = 0; s < to.Length; s++) System.Array.Copy(even[s], to[s], verts.Length);
        }

        [System.Serializable] class StrapFile { public float[] min, max, sample, from, to, w; public string[] bones; public int[] b; }

        /// <summary>
        /// The belly straps of the Paint model's Western saddle, fitted to the coat (B1984, build 3765: the front one sank into
        /// the coat behind the elbow, most of all with the one or two bones a point that small phones and the stills use).
        /// Made in Blender by Tools/blender/fit_western_straps.py: a new rest place and new weights for each strap point.
        /// The stirrup flaps are in the file too: the blanket under the saddle cut through the back edge of the right one.
        /// </summary>
        static void FitStraps(SkinnedMeshRenderer smr, Vector3[] verts, BoneWeight[] weights)
        {
            const string data = "Assets/Ranch/Data/western_straps.json";
            if (!File.Exists(Path.GetFullPath(data))) { Debug.LogWarning("[Breeds] no " + data); return; }
            var file = JsonUtility.FromJson<StrapFile>(File.ReadAllText(Path.GetFullPath(data)));
            Vector3 At(float[] a, int i) => new Vector3(a[i * 3], a[i * 3 + 1], a[i * 3 + 2]);
            Vector3 lo = verts[0], hi = verts[0];
            foreach (var p in verts) { lo = Vector3.Min(lo, p); hi = Vector3.Max(hi, p); }
            Vector3 mid = (lo + hi) / 2f, size = hi - lo, fMid = (At(file.min, 0) + At(file.max, 0)) / 2f, fSize = At(file.max, 0) - At(file.min, 0);
            float scale = size.magnitude / fSize.magnitude, best = float.MaxValue;
            System.Func<Vector3, Vector3> map = null;
            // Blender's axes to the imported mesh's, whichever turn lays the file's sample of saddle points on the saddle.
            foreach (var ax in new[] { new[] { 0, 1, 2 }, new[] { 0, 2, 1 }, new[] { 1, 0, 2 }, new[] { 1, 2, 0 }, new[] { 2, 0, 1 }, new[] { 2, 1, 0 } })
                for (int bits = 0; bits < 8; bits++)
                {
                    int a0 = ax[0], a1 = ax[1], a2 = ax[2];
                    var sg = new Vector3((bits & 1) != 0 ? -1f : 1f, (bits & 2) != 0 ? -1f : 1f, (bits & 4) != 0 ? -1f : 1f);
                    bool even = (a0 == 0 && a1 == 1) || (a0 == 1 && a1 == 2) || (a0 == 2 && a1 == 0);
                    if ((even ? 1f : -1f) * sg.x * sg.y * sg.z > 0f) continue;       // Unity's axes are mirrored: never the left strap on the right
                    System.Func<Vector3, Vector3> f = p => { var d = p - fMid; return mid + new Vector3(sg.x * d[a0], sg.y * d[a1], sg.z * d[a2]) * scale; };
                    float err = 0f;
                    int count = file.sample.Length / 3;
                    for (int i = 0; i < count; i++)
                    {
                        var q = f(At(file.sample, i));
                        float near = float.MaxValue;
                        foreach (var p in verts) near = Mathf.Min(near, (p - q).sqrMagnitude);
                        err += Mathf.Sqrt(near);
                    }
                    err /= count * size.magnitude;
                    if (err < best) { best = err; map = f; }
                }
            if (best > 0.001f) { Debug.LogWarning($"[Breeds] western straps: {smr.name} is another saddle (off by {best:0.0000} of its size)"); return; }
            var bone = file.bones.Select(n => System.Array.FindIndex(smr.bones, t => t != null && t.name == n)).ToArray();
            for (int i = 0; i < bone.Length; i++)
                if (bone[i] < 0) { Debug.LogWarning("[Breeds] western straps: the saddle has no bone " + file.bones[i]); return; }
            int points = file.from.Length / 3, done = 0;
            var from = new Vector3[points];
            for (int i = 0; i < points; i++) from[i] = map(At(file.from, i));
            float same = size.magnitude * 1e-4f;
            for (int v = 0; v < verts.Length; v++)
            {
                int at = -1;
                float near = same * same;
                for (int i = 0; i < points; i++)
                {
                    float d = (from[i] - verts[v]).sqrMagnitude;
                    if (d < near) { near = d; at = i; }
                }
                if (at < 0) continue;
                verts[v] = map(At(file.to, at));
                weights[v] = new BoneWeight
                {
                    boneIndex0 = bone[file.b[at * 4]], weight0 = file.w[at * 4], boneIndex1 = bone[file.b[at * 4 + 1]], weight1 = file.w[at * 4 + 1],
                    boneIndex2 = bone[file.b[at * 4 + 2]], weight2 = file.w[at * 4 + 2], boneIndex3 = bone[file.b[at * 4 + 3]], weight3 = file.w[at * 4 + 3],
                };
                done++;
            }
            Debug.Log($"[Breeds] western straps fitted to the coat: {done} strap and flap points of {smr.name} ({points} in the file, off by {best:0.00000} of its size)");
        }

        /// <summary>Points of the eye's glass by their place in its picture, and how much deeper each lies, as a share of the eye's size.</summary>
        static readonly Vector3[] EyeDeep =
        {
            new Vector3(0.9326f, 0.1453f, 0.15f),
            new Vector3(0.9412f, 0.1421f, 0.2f), new Vector3(0.9251f, 0.1506f, 0.18f), new Vector3(0.9404f, 0.1384f, 0.17f),
            new Vector3(0.9307f, 0.1419f, 0.2f), new Vector3(0.9192f, 0.1578f, 0.118f), new Vector3(0.9208f, 0.1463f, 0.118f),
            new Vector3(0.9223f, 0.1479f, 0.118f), new Vector3(0.9158f, 0.1559f, 0.118f), new Vector3(0.9138f, 0.1547f, 0.118f),
            new Vector3(0.9505f, 0.1376f, 0.118f), new Vector3(0.9507f, 0.1354f, 0.118f), new Vector3(0.9297f, 0.14f, 0.118f),
            new Vector3(0.9399f, 0.1363f, 0.118f),
        };

        /// <summary>The glass of each eye is a whole ball, and as the eye turned in the horse's moves its upper front edge came out
        /// through the brow as a brown patch (B1984). The points there, which never show between the lids, lie a little deeper.
        /// Same as seat_eyes in Tools/blender/breed_preview.py.</summary>
        static void SeatEyes(Mesh src, SkinnedMeshRenderer smr, Vector3[] verts, BoneWeight[] weights)
        {
            var uv = src.uv;
            if (uv.Length != verts.Length) return;
            int moved = 0;
            foreach (var eye in Enumerable.Range(0, verts.Length).GroupBy(v => weights[v].boneIndex0).ToArray())
            {
                // The middle of the ball from its different places: the importer splits points at seams.
                var spots = eye.Select(v => verts[v]).Distinct().ToArray();
                Vector3 mid = Vector3.zero;
                foreach (var p in spots) mid += p / spots.Length;
                float size = spots.Average(p => (p - mid).magnitude);
                foreach (int v in eye)
                    foreach (var d in EyeDeep)
                        if (Mathf.Abs(uv[v].x - d.x) < 2e-4f && Mathf.Abs(uv[v].y - d.y) < 2e-4f) { verts[v] -= (verts[v] - mid).normalized * (d.z * size); moved++; break; }
            }
            Debug.Log($"[Breeds] eyes under the brow: {moved} points on {smr.name}");
            if (moved < 2 * EyeDeep.Length) Debug.LogWarning("[Breeds] eyes under the brow: some points were not found");
        }

        /// <summary>The model's file keeps hard creases at some 430 points (down the throat, over the hocks and knees, round the
        /// brow, cheek and nostrils), which drew a sharp line of shade across a round horse (B1984). Every point gets one normal, the
        /// middle of those that meet there, except the edge of the sole. Sides that face away from each other, such as the two faces
        /// of an ear's rim, stay apart. Same as soft_normals in Tools/blender/breed_preview.py.</summary>
        static void SoftCreases(Mesh mesh, Transform[] bones, BoneWeight[] weights)
        {
            var verts = mesh.vertices; var normals = mesh.normals; var tangents = mesh.tangents;
            if (normals.Length != verts.Length || weights.Length != verts.Length) return;
            float same = mesh.bounds.size.magnitude * 2e-5f;
            var soft = (Vector3[])normals.Clone();
            int made = 0;
            foreach (var spot in Enumerable.Range(0, verts.Length).GroupBy(v => (Mathf.RoundToInt(verts[v].x / same), Mathf.RoundToInt(verts[v].y / same), Mathf.RoundToInt(verts[v].z / same))))
            {
                var at = spot.ToArray();
                int bone = weights[at[0]].boneIndex0;
                if (at.Length < 2 || bone < 0 || bone >= bones.Length || bones[bone] == null || bones[bone].name.Contains("_Toe_")) continue;
                var own = new List<Vector3>();
                foreach (int v in at) if (!own.Any(m => Vector3.Dot(m, normals[v]) > 0.999f)) own.Add(normals[v].normalized);
                if (own.Count < 2) continue;
                made++;
                foreach (int v in at)
                {
                    Vector3 mid = Vector3.zero;
                    foreach (var m in own) if (Vector3.Dot(m, normals[v]) > -0.17f) mid += m;
                    if (mid.sqrMagnitude > 1e-6f) soft[v] = mid.normalized;
                }
            }
            mesh.normals = soft;
            if (tangents.Length == verts.Length)
            {
                for (int v = 0; v < verts.Length; v++)
                {
                    Vector3 t = tangents[v];
                    t -= Vector3.Dot(t, soft[v]) * soft[v];
                    if (t.sqrMagnitude < 1e-6f) continue;
                    t.Normalize();
                    tangents[v] = new Vector4(t.x, t.y, t.z, tangents[v].w);
                }
                mesh.tangents = tangents;
            }
            Debug.Log($"[Breeds] soft creases: {made} points of {mesh.name}");
        }

        [System.Serializable] class FaceHair { public float[] corners; public int root; public float[] points; public float half; }
        [System.Serializable] class FaceHairFile { public int steps; public float[] dark; public FaceHair[] hairs; }

        /// <summary>Eyelashes on the upper lids, and the long feeler hairs on the lips, chin and nostrils (B1984), which the model
        /// lacks. They are part of the coat's own mesh, so they cost no draw call, blink with the lid and take every breed's shape.
        /// Made by Tools/blender/make_face_hairs.py: each hair names the three corners of the coat triangle it grows from by their
        /// places in the coat picture, and its points by how far they lie along and off that triangle, which holds whatever way the
        /// importer turns the model. Same as face_hairs in Tools/blender/breed_preview.py.</summary>
        static bool FaceHairs(Mesh mesh)
        {
            const string data = "Assets/Ranch/Data/horse_face_hairs.json";
            if (!File.Exists(Path.GetFullPath(data))) { Debug.LogWarning("[Breeds] no " + data); return false; }
            var file = JsonUtility.FromJson<FaceHairFile>(File.ReadAllText(Path.GetFullPath(data)));
            var verts = mesh.vertices.ToList(); var normals = mesh.normals.ToList(); var tangents = mesh.tangents.ToList();
            var uv = mesh.uv.ToList(); var weights = mesh.boneWeights.ToList();
            int n = verts.Count, steps = file.steps, grown = 0;
            if (normals.Count != n || uv.Count != n || weights.Count != n) return false;
            bool bent = tangents.Count == n;
            var tris = mesh.GetTriangles(0).ToList();
            int Corner(float u, float v)
            {
                int best = -1; float near = 3e-4f * 3e-4f;
                for (int i = 0; i < n; i++)
                {
                    float du = uv[i].x - u, dv = uv[i].y - v, d = du * du + dv * dv;
                    if (d < near) { near = d; best = i; }
                }
                return best;
            }
            float[] taper = { 1f, 0.95f, 0.7f, 0.12f };
            var dark = new Vector2(file.dark[0], file.dark[1]);
            foreach (var h in file.hairs)
            {
                var at = new[] { Corner(h.corners[0], h.corners[1]), Corner(h.corners[2], h.corners[3]), Corner(h.corners[4], h.corners[5]) };
                if (at.Any(i => i < 0)) continue;
                Vector3 a = verts[at[0]], e1 = verts[at[1]] - a, e2 = verts[at[2]] - a;
                float unit = e1.magnitude;                                 // a lid's triangles are too small to multiply out as they are
                if (unit <= 0f) continue;
                Vector3 face = Vector3.Cross(e1 / unit, e2 / unit);
                float size = Mathf.Sqrt(face.magnitude) * unit;
                if (size <= 0f) continue;
                face.Normalize();
                if (Vector3.Dot(face, normals[at[0]] + normals[at[1]] + normals[at[2]]) < 0f) face = -face;      // the importer mirrors the model
                var line = new Vector3[steps];
                for (int s = 0; s < steps; s++) line[s] = a + e1 * h.points[s * 3] + e2 * h.points[s * 3 + 1] + face * (h.points[s * 3 + 2] * size);
                int first = verts.Count;
                // Lit as if they faced the way they stand out. Lit as the lid's own skin, the lashes caught the sky and looked white.
                Vector3 facing = ((line[steps - 1] - line[0]) / size).normalized, flat = e1 / size;
                flat = (flat - Vector3.Dot(flat, facing) * facing).normalized;
                for (int s = 0; s < steps; s++)
                {
                    Vector3 d = (line[Mathf.Min(steps - 1, s + 1)] - line[Mathf.Max(0, s - 1)]) / size;
                    d.Normalize();
                    Vector3 w = Vector3.Cross(d, face);
                    if (w.magnitude < 0.05f) w = Vector3.Cross(d, e1 / size);
                    w = w.normalized * (h.half * size * taper[Mathf.Min(s, taper.Length - 1)]);
                    for (int k = -1; k <= 1; k += 2)
                    {
                        verts.Add(line[s] + w * k);
                        normals.Add(facing);
                        if (bent) tangents.Add(new Vector4(flat.x, flat.y, flat.z, 1f));
                        uv.Add(dark);
                        weights.Add(weights[at[h.root]]);
                    }
                    if (s == 0) continue;
                    int q = first + 2 * s - 2;
                    tris.AddRange(new[] { q, q + 1, q + 3, q, q + 3, q + 2, q, q + 3, q + 1, q, q + 2, q + 3 });      // seen from both sides
                }
                grown++;
            }
            if (grown < file.hairs.Length) Debug.LogWarning($"[Breeds] face hairs: {file.hairs.Length - grown} of {file.hairs.Length} found no place on {mesh.name}");
            if (grown == 0) return false;
            mesh.SetVertices(verts);
            mesh.SetNormals(normals);
            if (bent) mesh.SetTangents(tangents);
            mesh.SetUVs(0, uv);
            mesh.boneWeights = weights.ToArray();
            mesh.SetTriangles(tris, 0);
            Debug.Log($"[Breeds] face hairs: {grown} lashes and feelers on {mesh.name}, {verts.Count - n} points");
            return true;
        }

        /// <summary>A copy of the skinned mesh with the four breed blend shapes, made once per model mesh.</summary>
        static Mesh BreedMesh(SkinnedMeshRenderer smr, BreedCatalog.Rig rig, Transform tilt, SkinnedMeshRenderer hide = null)
        {
            var src = smr.sharedMesh;
            if (src == null || smr.bones == null || smr.bones.Length == 0) return null;
            if (src.GetBlendShapeIndex("BreedWide") >= 0) return src;
            string key = rig.model + "_" + smr.name + "_" + src.name;
            if (Meshes.TryGetValue(key, out var made) && made != null) return made;

            var mesh = Object.Instantiate(src);
            mesh.name = src.name + "_breeds";
            var verts = src.vertices;
            var weights = src.boneWeights;
            var bind = src.bindposes;
            var bones = smr.bones;
            int n = verts.Length;
            if (weights.Length != n || bind.Length != bones.Length) return null;
            if (rig.model == "PaintHorse" && n > 4000 && smr.sharedMaterial != null && smr.sharedMaterial.name.StartsWith("horse_tack"))
            {
                FitStraps(smr, verts, weights);
                mesh.vertices = verts;
                mesh.boneWeights = weights;
            }
            if (rig.model == "PaintHorse" && smr.sharedMaterial != null && smr.sharedMaterial.name.StartsWith("horse_eye"))
            {
                SeatEyes(src, smr, verts, weights);
                mesh.vertices = verts;
            }

            if (rig.model == "PaintHorse" && smr.sharedMaterial != null && smr.sharedMaterial.name.StartsWith("horse_coat"))
            {
                SoftCreases(mesh, bones, weights);
                if (FaceHairs(mesh))
                {
                    verts = mesh.vertices;
                    weights = mesh.boneWeights;
                    n = verts.Length;
                }
            }

            // Bone segments in mesh space: from the bone to its first skinned child (or on along its parent's line).
            var head = new Vector3[bones.Length];
            for (int i = 0; i < bones.Length; i++) head[i] = bind[i].inverse.MultiplyPoint3x4(Vector3.zero);
            var index = new Dictionary<Transform, int>();
            bool hair = smr.sharedMaterial != null && smr.sharedMaterial.name.ToLowerInvariant().Contains("hair");
            for (int i = 0; i < bones.Length; i++) if (bones[i] != null && !index.ContainsKey(bones[i]) && !(hair && Added.Contains(bones[i].name))) index[bones[i]] = i;
            var tail = new Vector3[bones.Length];
            var cat = new int[bones.Length];   // 0 none, 1 body, 2 neck, 3 legs
            for (int i = 0; i < bones.Length; i++)
            {
                var t = bones[i];
                int child = -1;
                if (t != null) for (int c = 0; c < t.childCount && child < 0; c++) if (index.TryGetValue(t.GetChild(c), out int ci)) child = ci;
                if (child >= 0 && (head[child] - head[i]).sqrMagnitude > 1e-8f) tail[i] = head[child];
                else if (t != null && t.parent != null && index.TryGetValue(t.parent, out int pi)) tail[i] = head[i] + (head[i] - head[pi]) * 0.5f;
                else tail[i] = head[i] + Vector3.up * 0.01f;
                string nm = t != null ? t.name : "";
                cat[i] = rig.body.Any(k => nm.Contains(k)) ? 1 : rig.neck.Any(k => nm.Contains(k)) ? 2 : rig.legs.Any(k => nm.Contains(k)) ? 3 : 0;
            }
            // The horse's side and up axes in mesh space (the horse stands upright when the scene is built).
            Vector3 side = smr.transform.InverseTransformDirection(tilt.right).normalized;
            Vector3 up = smr.transform.InverseTransformDirection(tilt.up).normalized;
            var spineHeads = Enumerable.Range(0, bones.Length).Where(i => bones[i] != null && bones[i].name.Contains(rig.body[0])).Select(i => Vector3.Dot(head[i], up)).ToArray();
            float spineUp = spineHeads.Length > 0 ? spineHeads.Average() : 0f;

            // Rounded barrel (user, Dec 23: "most chests are too square"). Widening is strongest at mid-body height and
            // eases off toward the back and the brisket; deepening is strongest on the centerline and eases off toward
            // the sides. Pushing every point out by the same share made flat sides and a boxy chest.
            Vector3 ahead = smr.transform.InverseTransformDirection(tilt.forward).normalized;
            float lowBody = float.MaxValue, maxSide = 1e-4f, rearBody = float.MaxValue, frontBody = float.MinValue;
            for (int v = 0; v < n; v++)
            {
                int b0 = weights[v].boneIndex0;
                if (b0 < 0 || b0 >= bones.Length || cat[b0] != 1 || weights[v].weight0 < 0.5f) continue;
                lowBody = Mathf.Min(lowBody, Vector3.Dot(verts[v], up));
                maxSide = Mathf.Max(maxSide, Mathf.Abs(Vector3.Dot(verts[v], side)));
                float along = Vector3.Dot(verts[v], ahead);
                rearBody = Mathf.Min(rearBody, along); frontBody = Mathf.Max(frontBody, along);
            }
            float bodyLen = Mathf.Max(1e-4f, frontBody - rearBody);
            if (lowBody == float.MaxValue || lowBody >= spineUp) lowBody = spineUp - 0.3f;
            float midBody = 0.5f * (spineUp + lowBody), halfBody = Mathf.Max(1e-4f, 0.5f * (spineUp - lowBody));
            var dWide = new Vector3[n]; var dDeep = new Vector3[n]; var dNeck = new Vector3[n]; var dLegs = new Vector3[n];
            for (int v = 0; v < n; v++)
            {
                var p = verts[v];
                var bw = weights[v];
                void Add(int bi, float w)
                {
                    if (w < 1e-3f || bi < 0 || bi >= bones.Length || cat[bi] == 0) return;
                    Vector3 h = head[bi], ax = tail[bi] - h;
                    float L = Mathf.Max(ax.sqrMagnitude, 1e-9f);
                    float u = Mathf.Clamp01(Vector3.Dot(p - h, ax) / L);
                    Vector3 off = p - (h + ax * u);
                    off -= Vector3.Dot(off, ax) / L * ax;
                    switch (cat[bi])
                    {
                        case 1:
                            float tz = Mathf.Clamp((Vector3.Dot(p, up) - midBody) / halfBody, -1f, 1f);
                            float tx = Mathf.Clamp01(Mathf.Abs(Vector3.Dot(p, side)) / maxSide);
                            float ty = Mathf.Clamp01((Vector3.Dot(p, ahead) - rearBody) / bodyLen);
                            dWide[v] += w * ShapeStep * (1f - 0.65f * tz * tz) * (1f - 0.3f * Mathf.SmoothStep(0f, 1f, (0.35f - ty) / 0.3f)) * Vector3.Dot(off, side) * side;
                            // ... and eases off toward the breast and the flank, so the chest curves into the belly.
                            float ends = 1f - 0.7f * Mathf.SmoothStep(0f, 1f, (ty - 0.6f) / 0.4f) - 0.4f * Mathf.SmoothStep(0f, 1f, (0.25f - ty) / 0.25f);
                            dDeep[v] += w * ShapeStep * (1f - 0.55f * tx * tx) * ends * Mathf.Min(0f, Vector3.Dot(p, up) - spineUp) * up;
                            break;
                        case 2: dNeck[v] += w * ShapeStep * off; break;
                        case 3:
                            // A wide breed is wide through the thigh as well, easing out toward the hock (B1984): with only the
                            // barrel widened, the hips of a Clydesdale stood out as a corner over narrow thighs.
                            var (hip, flat) = Haunch(bones[bi].name, u);
                            dLegs[v] += w * ShapeStep * (off - flat * Vector3.Dot(off, side) * side);
                            if (hip > 0f)
                            {
                                float across = Vector3.Dot(p, side), outer = Mathf.Sign(across) * (across - Vector3.Dot(h + ax * u, side));
                                dWide[v] += w * ShapeStep * hip * Mathf.SmoothStep(0f, 1f, outer / (0.2f * maxSide)) * across * side;
                            }
                            break;
                    }
                }
                Add(bw.boneIndex0, bw.weight0); Add(bw.boneIndex1, bw.weight1); Add(bw.boneIndex2, bw.weight2); Add(bw.boneIndex3, bw.weight3);
            }
            if (frontBody <= rearBody) { rearBody = -1f; frontBody = 1f; }          // a mesh with no body of its own (hair)
            var dFoal = FoalShape.Make(smr, rig, verts, weights, head, tail, cat, side, up, ahead, spineUp, rearBody, frontBody, maxSide);
            // Saddle and bridle go where the coat under them goes (B1984). Shaped by their own outline, they widened less than
            // the barrel did, and on a Quarter Horse or a draft horse the coat came through the saddle's fenders.
            if (hide != null && hide != smr && smr.sharedMaterial != null && smr.sharedMaterial.name.ToLowerInvariant().Contains("tack"))
                FollowHide(smr, verts, hide, BreedMesh(hide, rig, tilt), dWide, dDeep, dNeck, dLegs, dFoal);
            mesh.AddBlendShapeFrame("BreedWide", 100f, dWide, null, null);
            mesh.AddBlendShapeFrame("BreedDeep", 100f, dDeep, null, null);
            mesh.AddBlendShapeFrame("BreedNeck", 100f, dNeck, null, null);
            mesh.AddBlendShapeFrame("BreedLegs", 100f, dLegs, null, null);
            mesh.AddBlendShapeFrame(FoalShape.Name, 100f, dFoal, null, null);

            Directory.CreateDirectory(Path.GetFullPath(Gen));
            string path = $"{Gen}/{Sanitize(key)}.asset";
            AssetDatabase.DeleteAsset(path);
            AssetDatabase.CreateAsset(mesh, path);
            Meshes[key] = mesh;
            Debug.Log($"[Breeds] {path}: {n} vertices, blend shapes {string.Join(", ", Shapes)}");
            return mesh;
        }

        /// <summary>How much of the breed's width the outer side of a hind leg takes at <paramref name="u"/> along the bone, and
        /// how much of the thick legs' own sideways growth it gives up for that. Same numbers as breed_preview.py.</summary>
        static (float hip, float flat) Haunch(string bone, float u)
        {
            if (bone.Contains("Thing")) return (Mathf.Lerp(0.5f, 0.75f, u), 1f);      // the Paint model's name for the thigh
            if (!bone.Contains("Calf")) return (0f, 0f);
            float left = 1f - Mathf.SmoothStep(0f, 1f, u / 0.8f);
            return (0.75f * left, left);
        }

        static readonly BreedCatalog.Breed LongMane = new BreedCatalog.Breed { name = "No breed" };
        static readonly BreedCatalog.Breed FoalCut = new BreedCatalog.Breed { name = "Young foal", mane = "foal", tail = "foal" };

        /// <summary>
        /// The breed's mane and tail cut (Dec 24), as a copy of the hair mesh with its rest-pose vertices moved; the
        /// blend shapes and skin weights stay as they are. Same maths as Tools/blender/breed_preview.py hair_style.
        /// The rest pose grazes, so the mane is measured from its neck bones: the crest is "up" from the bone line.
        /// Returns the mesh unchanged for any other mesh, or for a breed with no cut.
        /// </summary>
        static Mesh HairStyle(Mesh src, SkinnedMeshRenderer smr, Transform tilt, BreedCatalog.Breed b, SkinnedMeshRenderer coat = null, Mesh coatMesh = null)
        {
            string mane = b.mane ?? "", tailCut = b.tail ?? "";
            // A mane left long runs out at the withers too, so it does not bury the front of the saddle (B1984).
            bool grown = mane == "" && smr.sharedMaterial != null && smr.sharedMaterial.name.StartsWith("horse_hair");
            if (grown) mane = "grown";
            bool pulled = mane == "pulled", roached = mane == "roached", brush = mane == "brush", banged = tailCut == "banged", thin = tailCut == "thin";
            bool foal = mane == "foal" && coat != null && coatMesh != null;
            brush &= coat != null && coatMesh != null;
            if (!(pulled || grown || roached || brush || banged || thin || foal)) return src;
            if (smr.sharedMaterial == null || !smr.sharedMaterial.name.ToLowerInvariant().Contains("hair")) return src;
            string key = src.name + "_" + mane + "_" + tailCut;
            if (Meshes.TryGetValue(key, out var made) && made != null) return made;
            var bones = smr.bones;
            var bind = src.bindposes;
            var verts = src.vertices;
            var weights = src.boneWeights;
            int n = verts.Length;
            if (bones == null || weights.Length != n || bind.Length != bones.Length) return src;

            bool Has(string name, string k) => name.IndexOf(k, System.StringComparison.OrdinalIgnoreCase) >= 0;
            var cls = new int[n];      // 0 other (the forelock), 1 mane, 2 tail
            var dom = new int[n];
            for (int v = 0; v < n; v++)
            {
                var w = weights[v];
                int bi = w.boneIndex0; float bw = w.weight0;
                if (w.weight1 > bw) { bi = w.boneIndex1; bw = w.weight1; }
                if (w.weight2 > bw) { bi = w.boneIndex2; bw = w.weight2; }
                if (w.weight3 > bw) { bi = w.boneIndex3; }
                dom[v] = bi;
                string nm = bi >= 0 && bi < bones.Length && bones[bi] != null ? bones[bi].name : "";
                cls[v] = Has(nm, "Tail") ? 2 : Has(nm, "Neck") || Has(nm, "Hair") || Has(nm, "Spine") ? 1 : 0;
            }
            Vector3 up = smr.transform.InverseTransformDirection(tilt.up).normalized;
            Vector3 side = smr.transform.InverseTransformDirection(tilt.right).normalized;

            var comb = new Comb();
            bool[] maned = null;        // the points of a mane cut lock by lock
            var crest = new List<int>(); var crestN = new List<Vector3>(); var orig = (Vector3[])verts.Clone();
            if (pulled || grown || roached || brush || foal)
            {
                // Bone segments of the bones the mane hangs from (not its own strand bones), in mesh space.
                var index = new Dictionary<Transform, int>();
                for (int i = 0; i < bones.Length; i++) if (bones[i] != null && !index.ContainsKey(bones[i]) && !Added.Contains(bones[i].name)) index[bones[i]] = i;
                var segH = new List<Vector3>(); var segA = new List<Vector3>(); var segN = new List<Vector3>();
                var used = new HashSet<int>();
                for (int v = 0; v < n; v++)
                    if (cls[v] == 1 && dom[v] >= 0 && dom[v] < bones.Length && bones[dom[v]] != null && !Has(bones[dom[v]].name, "Hair")) used.Add(dom[v]);
                foreach (int i in used)
                {
                    Vector3 h = bind[i].inverse.MultiplyPoint3x4(Vector3.zero), t = h;
                    var tr = bones[i];
                    for (int c = 0; c < tr.childCount; c++)
                        if (index.TryGetValue(tr.GetChild(c), out int ci)) { t = bind[ci].inverse.MultiplyPoint3x4(Vector3.zero); break; }
                    Vector3 ax = t - h;
                    if (ax.sqrMagnitude < 1e-10f) continue;
                    Vector3 nrm = (up - Vector3.Dot(up, ax) / ax.sqrMagnitude * ax).normalized;
                    segH.Add(h); segA.Add(ax); segN.Add(nrm);
                }
                if (segH.Count > 0)
                {
                    var hn = new float[n]; var hs = new float[n]; var sg = new int[n]; var bin = new int[n];
                    var top = new Dictionary<int, Vector2>(); var topAt = new Dictionary<int, int>();
                    for (int v = 0; v < n; v++)
                    {
                        if (cls[v] != 1) continue;
                        float best = float.MaxValue; int k = 0; float bu = 0f; Vector3 bq = Vector3.zero;
                        for (int s = 0; s < segH.Count; s++)
                        {
                            float L = segA[s].sqrMagnitude;
                            float u = Mathf.Clamp01(Vector3.Dot(verts[v] - segH[s], segA[s]) / L);
                            Vector3 q = verts[v] - (segH[s] + segA[s] * u);
                            if (q.sqrMagnitude < best) { best = q.sqrMagnitude; k = s; bu = u; bq = q; }
                        }
                        sg[v] = k; hn[v] = Vector3.Dot(bq, segN[k]); hs[v] = Vector3.Dot(bq, side);
                        bin[v] = k * 12 + Mathf.Min(11, (int)(bu * 12f));
                        // A foal's crest, and the Fjord's, is read from hair on the neck's own bones, not from the grown mane's loose strands.
                        bool loose = (foal || brush) && Has(bones[dom[v]] != null ? bones[dom[v]].name : "", "Hair") && topAt.TryGetValue(bin[v], out int held) && !Has(bones[dom[held]] != null ? bones[dom[held]].name : "", "Hair");
                        if (!top.TryGetValue(bin[v], out var tp) || hn[v] > tp.x && !loose) { top[bin[v]] = new Vector2(hn[v], hs[v]); topAt[bin[v]] = v; }
                    }
                    foreach (var kv in topAt) { crest.Add(kv.Value); crestN.Add(segN[sg[kv.Value]]); }
                    float keep = 0.3f;
                    if (pulled || grown) maned = PullMane(src, smr, verts, weights, coat, coatMesh, v => dom[v] >= 0 && dom[v] < bones.Length && bones[dom[v]] != null ? bones[dom[v]].name : "", segH, segA, segN, side, pulled ? 0.55f : 1f, comb);
                    for (int v = 0; v < n && roached; v++)
                    {
                        if (cls[v] != 1) continue;
                        var tp = top[bin[v]];
                        float n2 = tp.x + (hn[v] - tp.x) * keep, s2 = tp.y + (hs[v] - tp.y) * keep;
                        verts[v] += (n2 - hn[v]) * segN[sg[v]] + (s2 - hs[v]) * side;
                    }
                }
            }

            if (banged || thin || foal)
            {
                float h1 = float.MinValue, h0 = float.MaxValue;
                for (int v = 0; v < n; v++) if (cls[v] == 2) { float h = Vector3.Dot(verts[v], up); h1 = Mathf.Max(h1, h); h0 = Mathf.Min(h0, h); }
                float span = Mathf.Max(1e-6f, h1 - h0);
                if (h1 > h0 && banged)
                {
                    float cut = h1 - span * 0.5f;
                    for (int v = 0; v < n; v++)
                    {
                        if (cls[v] != 2) continue;
                        float h = Vector3.Dot(verts[v], up);
                        if (h < cut) verts[v] += ((cut + (h - cut) * 0.1f) - h) * up;
                    }
                }
                else if (h1 > h0 && (thin || foal))
                {
                    const int NB = 24;
                    var sum = new Vector3[NB]; var cnt = new int[NB]; var bi = new int[n];
                    for (int v = 0; v < n; v++)
                    {
                        if (cls[v] != 2) continue;
                        bi[v] = Mathf.Clamp((int)((h1 - Vector3.Dot(verts[v], up)) / span * NB), 0, NB - 1);
                        sum[bi[v]] += verts[v]; cnt[bi[v]]++;
                    }
                    for (int v = 0; v < n; v++)
                    {
                        if (cls[v] != 2) continue;
                        Vector3 c = sum[bi[v]] / Mathf.Max(1, cnt[bi[v]]);
                        Vector3 off = verts[v] - c;
                        Vector3 flat = off - Vector3.Dot(off, up) * up;      // squeeze across the tail, keep the height
                        float f = 1f - (foal ? 0.35f : 0.55f) * Mathf.SmoothStep(0f, 1f, Mathf.Clamp01((h1 - Vector3.Dot(verts[v], up)) / span / 0.3f));
                        verts[v] -= flat * (1f - f);
                    }
                }
            }

            if ((foal || brush) && crest.Count <= 2) return src;
            var mesh = foal || brush ? FoalFuzz(src, verts, orig, cls, crest, crestN, side, smr, coat, coatMesh, brush) : Object.Instantiate(src);
            if (mesh == null) return src;
            mesh.name = src.name + "_" + mane + "_" + tailCut;
            if (maned != null && comb.at.Count > 0)
            {
                // The forelock joins the mesh: the coat's own bones under it, in the hair's bone list.
                int all = n + comb.at.Count;
                T[] Join<T>(T[] old, System.Func<int, T> add) { var made2 = new T[all]; System.Array.Copy(old, made2, n); for (int i = n; i < all; i++) made2[i] = add(i - n); return made2; }
                var toHair = coat.bones.Select(t => t == null ? -1 : System.Array.IndexOf(bones, t)).ToArray();
                var coatWeights = coatMesh.boneWeights;
                var normals = mesh.normals; var tangents = mesh.tangents; var uv = mesh.uv; var colors = mesh.colors32;
                verts = Join(verts, i => comb.at[i]);
                weights = Join(weights, i =>
                {
                    var own = Held(comb.coat[i], coatWeights, toHair);
                    return own.Count > 0 ? Most(own) : weights[System.Array.IndexOf(maned, true)];
                });
                if (all > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
                mesh.ClearBlendShapes();
                mesh.vertices = verts;
                if (normals.Length == n) mesh.normals = Join(normals, i => comb.lit[i]);
                if (tangents.Length == n) mesh.tangents = Join(tangents, i => { Vector3 c = Vector3.Cross(comb.lit[i], side).normalized; return new Vector4(c.x, c.y, c.z, 1f); });
                if (uv.Length == n) mesh.uv = Join(uv, i => comb.uv[i]);
                if (colors.Length == n) mesh.colors32 = Join(colors, i => new Color32(255, 255, 255, 255));
                var tris = new List<int>(mesh.GetTriangles(0));
                foreach (int i in comb.tri) tris.Add(n + i);
                mesh.SetTriangles(tris, 0);
                maned = Join(maned, i => true);
            }
            else if (!foal && !brush) mesh.vertices = verts;
            if (maned != null)
            {
                mesh.boneWeights = weights;
                // In a breed's shape the mane goes where the coat under it goes, so a thick neck does not come through it.
                var shapes = new[] { "BreedWide", "BreedDeep", "BreedNeck", "BreedLegs", FoalShape.Name };
                var moves = new Vector3[shapes.Length][];
                for (int i = 0; i < shapes.Length; i++)
                {
                    var own = new Vector3[n];
                    int at = src.GetBlendShapeIndex(shapes[i]);
                    if (at >= 0) src.GetBlendShapeFrameVertices(at, 0, own, new Vector3[n], new Vector3[n]);
                    moves[i] = new Vector3[verts.Length];
                    own.CopyTo(moves[i], 0);
                }
                if (coat != null && coatMesh != null) FollowHide(smr, verts, coat, coatMesh, moves[0], moves[1], moves[2], moves[3], moves[4], maned);
                mesh.ClearBlendShapes();
                for (int i = 0; i < shapes.Length; i++) mesh.AddBlendShapeFrame(shapes[i], 100f, moves[i], null, null);
            }
            mesh.RecalculateBounds();
            Directory.CreateDirectory(Path.GetFullPath(Gen));
            string path = $"{Gen}/{Sanitize(key)}.asset";
            AssetDatabase.DeleteAsset(path);
            AssetDatabase.CreateAsset(mesh, path);
            Meshes[key] = mesh;
            Debug.Log($"[Breeds] {b.name} hair cut: mane '{mane}', tail '{tailCut}' -> {path}");
            return mesh;
        }

        /// <summary>
        /// A pulled mane, or (keep 1) one left long (B1984): each lock is shortened as one piece toward its own root, and toward the withers the locks get
        /// shorter still and lie close, so the mane runs out there. Shortened point by point, the locks behind the ears,
        /// which hang partly from the head, were torn into a loose tuft, and the mane ended in a lump. Same maths as
        /// pull_mane in Tools/blender/breed_preview.py.
        /// </summary>
        static bool[] PullMane(Mesh src, SkinnedMeshRenderer smr, Vector3[] verts, BoneWeight[] weights, SkinnedMeshRenderer coat, Mesh coatMesh, System.Func<int, string> bone, List<Vector3> segH, List<Vector3> segA, List<Vector3> segN, Vector3 side, float keep, Comb comb)
        {
            int n = verts.Length;
            // The locks: points joined by triangles, or lying on the same spot (the importer splits points at seams).
            var par = new int[n];
            for (int i = 0; i < n; i++) par[i] = i;
            int Top(int a) { while (par[a] != a) { par[a] = par[par[a]]; a = par[a]; } return a; }
            var at = new Dictionary<Vector3, int>();
            for (int i = 0; i < n; i++)
                if (at.TryGetValue(verts[i], out int same)) par[Top(i)] = Top(same); else at[verts[i]] = i;
            for (int m = 0; m < src.subMeshCount; m++)
            {
                var tri = src.GetTriangles(m);
                for (int i = 0; i + 2 < tri.Length; i += 3) { par[Top(tri[i])] = Top(tri[i + 1]); par[Top(tri[i + 1])] = Top(tri[i + 2]); }
            }
            var groups = new Dictionary<int, List<int>>();
            for (int i = 0; i < n; i++)
            {
                int t = Top(i);
                if (!groups.TryGetValue(t, out var g)) groups[t] = g = new List<int>();
                g.Add(i);
            }
            bool Is(string name, string k) => name.IndexOf(k, System.StringComparison.OrdinalIgnoreCase) >= 0;
            var locks = new List<(List<int> v, Vector3 nrm, Vector3 root, bool neck, bool spine, float wide, Vector3 mid, int[] top)>();
            foreach (var g in groups.Values)
            {
                bool tail = false, neck = false, spine = false;
                Vector3 nrm = Vector3.zero, mid = Vector3.zero;
                float lo = float.MaxValue, hi = float.MinValue;
                foreach (int v in g)
                {
                    string nm = bone(v);
                    tail |= Is(nm, "Tail"); spine |= Is(nm, "Spine"); neck |= Is(nm, "Neck") || Is(nm, "Spine") || Is(nm, "Hair");
                    float best = float.MaxValue; int k = 0;
                    for (int s = 0; s < segH.Count; s++)
                    {
                        float u = Mathf.Clamp01(Vector3.Dot(verts[v] - segH[s], segA[s]) / segA[s].sqrMagnitude);
                        float d = (verts[v] - (segH[s] + segA[s] * u)).sqrMagnitude;
                        if (d < best) { best = d; k = s; }
                    }
                    nrm += segN[k];
                    mid += verts[v];
                    float x = Vector3.Dot(verts[v], side);
                    lo = Mathf.Min(lo, x); hi = Mathf.Max(hi, x);
                }
                if (tail) continue;
                nrm.Normalize();
                var order = new List<int>(g);
                order.Sort((a, b) => Vector3.Dot(verts[b], nrm).CompareTo(Vector3.Dot(verts[a], nrm)));
                Vector3 root = Vector3.zero;
                int few = Mathf.Max(1, g.Count / 6);
                for (int i = 0; i < few; i++) root += verts[order[i]];
                locks.Add((g, nrm, root / few, neck, spine, hi - lo, mid / g.Count, order.Take(few).ToArray()));
            }
            // Along the crest, from the poll to the withers.
            Vector3 poll = Vector3.zero, end = Vector3.zero;
            int polls = 0, ends = 0, necks = 0;
            float middle = 0f;
            foreach (var l in locks)
            {
                if (l.spine) { end += l.root; ends++; } else if (!l.neck) { poll += l.root; polls++; }
                if (l.neck) { middle += Vector3.Dot(l.root, side); necks++; }
            }
            if (polls == 0 || ends == 0) { Debug.LogWarning("[Breeds] pulled mane: no poll or no withers on " + src.name); return null; }
            middle /= necks;
            Vector3 way = (end / ends - poll / polls).normalized;
            float last = float.MinValue, first = float.MaxValue;
            foreach (var l in locks) { float p = Vector3.Dot(l.root, way); last = Mathf.Max(last, p); first = Mathf.Min(first, p); }
            float L = last - first, falls = 0f;
            var whole = new List<(Vector3 nrm, Vector3 root, Vector3[] at)>();
            foreach (var l in locks)
                if (l.wide >= (l.neck ? 0.07f : 0.1f) * L)
                {
                    whole.Add((l.nrm, l.root, l.v.ConvertAll(v => verts[v]).ToArray()));
                    falls += Vector3.Dot(l.mid - l.root, side);
                }
            float fall = Mathf.Sign(falls);             // the side the mane hangs on
            // The coat's points and how they face, in the hair's space (both are bound to the same bones).
            Vector3[] skinAt = null, skinN = null;
            if (coat != null && coatMesh != null)
                for (int i = 0; i < smr.bones.Length && skinAt == null; i++)
                {
                    int k = smr.bones[i] == null ? -1 : System.Array.IndexOf(coat.bones, smr.bones[i]);
                    if (k < 0) continue;
                    var into = src.bindposes[i].inverse * coatMesh.bindposes[k];
                    skinAt = System.Array.ConvertAll(coatMesh.vertices, p => into.MultiplyPoint3x4(p));
                    skinN = System.Array.ConvertAll(coatMesh.normals, p => into.MultiplyVector(p).normalized);
                }
            if (skinAt != null && skinN.Length != skinAt.Length) skinAt = null;
            if (skinAt == null) Debug.LogWarning("[Breeds] pulled mane: no coat under " + src.name);
            var maned = new bool[n];
            foreach (var l in locks) foreach (int v in l.v) maned[v] = true;
            int nth = -1, lifted = 0;
            foreach (var l in locks)
            {
                nth++;
                Vector3 nrm = l.nrm, root = l.root;
                bool fringe = false;
                if (l.wide < (l.neck ? 0.07f : 0.1f) * L)
                {
                    if ((Vector3.Dot(l.mid, side) - middle) * fall < 0.03f * L) fringe = true;      // the short fringe along the crest, or the forelock
                    // A loose piece of a lock goes with the lock it lies on.
                    float best = float.MaxValue;
                    if (!fringe) foreach (var w in whole)
                        foreach (var p in w.at)
                            if ((p - l.mid).sqrMagnitude < best) { best = (p - l.mid).sqrMagnitude; nrm = w.nrm; root = w.root; }
                }
                float x = (last - Vector3.Dot(root, way)) / L, t = Mathf.SmoothStep(0f, 1f, x / (keep < 1f ? 0.28f : 0.75f)), k = Mathf.Clamp01((x - 0.06f) / 0.1f);
                float down = 1f - Mathf.SmoothStep(0f, 1f, x / 0.55f);
                float across = keep * (0.35f + 0.65f * t) * k, along = (0.3f + 0.7f * t) * k;
                if (!fringe) foreach (int v in l.v)
                {
                    Vector3 d = verts[v] - root, flat = Vector3.Dot(d, nrm) * nrm + Vector3.Dot(d, side) * side;
                    verts[v] = root - nrm * (0.035f * L * down) + flat * across + (d - flat) * along;     // near the withers, down onto the skin
                }
                // The loose strand bones carry a lock's end a hand's width from its root. The shorter a lock, the more all of
                // it goes with the bones its root hangs on.
                float loose = Mathf.SmoothStep(0f, 1f, x / 0.75f);
                loose *= loose * keep;
                if (!fringe && loose < 0.999f)
                {
                    var held = new Dictionary<int, float>();
                    foreach (int v in l.top) Share(weights[v], 1f, held, i => !Is(smr.bones[i] != null ? smr.bones[i].name : "", "Hair"));
                    float all = held.Values.Sum();
                    if (all > 0f)
                        foreach (int v in l.v)
                        {
                            var mix = new Dictionary<int, float>();
                            foreach (var h in held) mix[h.Key] = h.Value / all * (1f - loose);
                            Share(weights[v], loose, mix, i => true);
                            weights[v] = Most(mix);
                        }
                }
                // A shortened lock can cut through the neck: every point of it stays outside the coat.
                if (skinAt == null) continue;
                float clear = (0.004f + 0.0008f * (nth * 7 % 11)) * L;
                foreach (int v in l.v)
                {
                    // The fringe ran on past the last lock and stood up on the withers as a loose curl (B1984, build 3769):
                    // over its last hand's width it sinks into the coat.
                    float stands = fringe ? Mathf.Clamp01(((last - Vector3.Dot(verts[v], way)) / L - 0.10f) / 0.08f) : 1f;
                    if (fringe && stands >= 1f) continue;
                    const int Near = 4;
                    var best = new int[Near]; var dist = new float[Near];
                    for (int i = 0; i < Near; i++) dist[i] = float.MaxValue;
                    for (int i = 0; i < skinAt.Length; i++)
                    {
                        float d = (skinAt[i] - verts[v]).sqrMagnitude;
                        if (d >= dist[Near - 1]) continue;
                        int q = Near - 1;
                        while (q > 0 && dist[q - 1] > d) { dist[q] = dist[q - 1]; best[q] = best[q - 1]; q--; }
                        dist[q] = d; best[q] = i;
                    }
                    Vector3 face = Vector3.zero;
                    float sum = 0f, over = 0f, least = 1e-8f * L * L;
                    for (int i = 0; i < Near; i++) { float w = 1f / (dist[i] + least); face += skinN[best[i]] * w; sum += w; }
                    face.Normalize();
                    for (int i = 0; i < Near; i++) over += Vector3.Dot(verts[v] - skinAt[best[i]], face) / (dist[i] + least);
                    over /= sum;
                    if (fringe) verts[v] += face * ((1f - stands) * (-0.03f * L - Mathf.Max(over, 0f)));
                    else if (over < clear) { verts[v] += face * (clear - over); lifted++; }
                }
            }
            if (skinAt != null && comb != null)
            {
                // Each coat point's strongest bone, and whether the hair has the bones it hangs on (not so for the ears).
                var most = new string[skinAt.Length]; var hold = new bool[skinAt.Length];
                var known = coat.bones.Select(t => t != null && System.Array.IndexOf(smr.bones, t) >= 0).ToArray();
                var coatWeights = coatMesh.boneWeights;
                for (int i = 0; i < most.Length; i++)
                {
                    var mix = new Dictionary<int, float>();
                    Share(coatWeights[i], 1f, mix, b => b < known.Length);
                    int top = -1; float held = 0f;
                    foreach (var w in mix) { if (top < 0 || w.Value > mix[top]) top = w.Key; if (known[w.Key]) held += w.Value; }
                    most[i] = top >= 0 && coat.bones[top] != null ? coat.bones[top].name : ""; hold[i] = held > 0.5f;
                }
                CombOver(comb, verts, locks.Select(l => l.v.ToArray()).ToList(), locks.Select(l => l.neck).ToArray(), locks.Where(l => l.neck).Select(l => l.root).ToArray(), skinAt, skinN, most, hold, segH, segA, segN, side, way, last, L, middle, fall, keep, weights, coatWeights, coat.bones.Select(t => t == null ? -1 : System.Array.IndexOf(smr.bones, t)).ToArray());
            }
            Debug.Log($"[Breeds] pulled mane: {whole.Count} locks shortened of {locks.Count} pieces, {lifted} points lifted off the coat on {src.name}");
            return maned;
        }

        /// <summary>The forelock, grown anew: its points, and the coat point each one moves with.</summary>
        class Comb
        {
            public readonly List<Vector3> at = new List<Vector3>(), lit = new List<Vector3>();
            public readonly List<Vector2> uv = new List<Vector2>();
            public readonly List<Hold> coat = new List<Hold>();
            public readonly List<int> tri = new List<int>();
        }

        /// <summary>The four points of the coat nearest to a hair, and how much each one counts.</summary>
        struct Hold { public int[] at; public float[] near; }

        /// <summary>The bones a hair moves with: those of the coat around it, as the hair's own bone numbers. On the nearest point's
        /// alone, hair sank into the neck or stood off it as it moved.</summary>
        static Dictionary<int, float> Held(Hold k, BoneWeight[] coatWeights, int[] toHair)
        {
            var mix = new Dictionary<int, float>(); var own = new Dictionary<int, float>();
            for (int i = 0; i < k.at.Length; i++) Share(coatWeights[k.at[i]], k.near[i], mix, b => b < toHair.Length && toHair[b] >= 0);
            float all = 0f;
            var four = mix.OrderByDescending(m => m.Value).ThenBy(m => m.Key).Take(4).ToArray();
            foreach (var w in mix) all += w.Value;
            foreach (var w in four) own[toHair[w.Key]] = w.Value / all;
            return own;
        }

        /// <summary>
        /// The top of the mane (B1984): from the side the mane does not hang on, the crest was a row of blunt slabs, the
        /// tops of its locks. They are brought down to one even, rounded line. Strands laid over them looked like a
        /// flat strip from the saddle, so there are none. Then the forelock. Same maths
        /// as comb_over in Tools/blender/breed_preview.py.
        /// </summary>
        static void CombOver(Comb comb, Vector3[] verts, List<int[]> locks, bool[] neck, Vector3[] roots, Vector3[] skinAt, Vector3[] skinN, string[] most, bool[] hold, List<Vector3> segH, List<Vector3> segA, List<Vector3> segN, Vector3 side, Vector3 way, float last, float L, float middle, float fall, float keep, BoneWeight[] weights, BoneWeight[] coatWeights, int[] toHair)
        {
            const int S = 60;
            var hair = locks.SelectMany(l => l).ToArray();
            Vector3 Up(Vector3 p)
            {
                float best = float.MaxValue; int k = 0;
                for (int s = 0; s < segH.Count; s++)
                {
                    float u = Mathf.Clamp01(Vector3.Dot(p - segH[s], segA[s]) / segA[s].sqrMagnitude), d = (p - segH[s] - segA[s] * u).sqrMagnitude;
                    if (d < best) { best = d; k = s; }
                }
                return segN[k];
            }
            // The skin under the crest, withers to poll.
            var skin = new Vector3[S + 1]; var ups = new Vector3[S + 1];
            for (int q = 0; q <= S; q++)
            {
                float x = 0.08f + 0.92f * q / S;
                var near = roots.OrderBy(p => Mathf.Abs((last - Vector3.Dot(p, way)) / L - x)).Take(8).ToArray();
                Vector3 b = Vector3.zero;
                foreach (var p in near) b += p;
                b /= near.Length;
                b += way * (last - x * L - Vector3.Dot(b, way)); b += side * (middle - Vector3.Dot(b, side));
                Vector3 nrm = Up(b), a = (way - nrm * Vector3.Dot(way, nrm)).normalized;
                skin[q] = b; ups[q] = nrm;
                foreach (float r in new[] { 0.03f, 0.05f, 0.08f })
                {
                    float top = float.MinValue;
                    for (int i = 0; i < skinAt.Length; i++)
                    {
                        if (!hold[i]) continue;
                        Vector3 d = skinAt[i] - b;
                        if (Mathf.Abs(Vector3.Dot(d, a)) >= r * L || Mathf.Abs(Vector3.Dot(d, side)) >= r * L) continue;
                        float h = Vector3.Dot(d, nrm);
                        if (Mathf.Abs(h) < 0.2f * L) top = Mathf.Max(top, h);
                    }
                    if (top > float.MinValue) { skin[q] = b + nrm * top; break; }
                }
            }
            void Even(Vector3[] v, int times)
            {
                for (int i = 0; i < times; i++)
                {
                    var was = (Vector3[])v.Clone();
                    for (int q = 1; q < v.Length - 1; q++) v[q] = (was[q - 1] + was[q] + was[q + 1]) / 3f;
                }
            }
            Even(skin, 4); Even(ups, 6);
            for (int q = 0; q <= S; q++) ups[q].Normalize();
            // The even line, from how high the hair stands along the crest, and what stands over it comes down.
            int m = hair.Length;
            var at = new float[m]; var high = new float[m]; var wide = new float[m];
            Vector3 On(Vector3[] v, float f) { int q = Mathf.Min(S - 1, (int)f); return Vector3.LerpUnclamped(v[q], v[q + 1], f - q); }
            for (int i = 0; i < m; i++)
            {
                Vector3 p = verts[hair[i]];
                at[i] = Mathf.Clamp(((last - Vector3.Dot(p, way)) / L - 0.08f) / 0.92f * S, 0f, S - 1e-3f);
                Vector3 d = p - On(skin, at[i]);
                high[i] = Vector3.Dot(d, On(ups, at[i])); wide[i] = Vector3.Dot(d, side) * fall;        // + on the side the mane hangs on
            }
            var line = new Vector3[S + 1];          // the height is x, so the same smoothing serves
            for (int q = 0; q <= S; q++)
            {
                var on = new List<float>();
                for (int i = 0; i < m; i++) if (Mathf.Abs(at[i] - q) < 2.5f && Mathf.Abs(wide[i]) < 0.05f * L) on.Add(high[i]);
                on.Sort();
                float f = 0.7f * (on.Count - 1); int k = (int)f;
                line[q].x = on.Count == 0 ? 0.01f * L : on.Count == 1 ? on[0] : Mathf.Lerp(on[k], on[Mathf.Min(on.Count - 1, k + 1)], f - k);
            }
            Even(line, 12);
            for (int q = 0; q <= S; q++) line[q].x = Mathf.Min(line[q].x, 0.05f * L);
            // The top is round, like the crest under it: flat, it was a strip of square ends to a rider looking down on it.
            // Over the withers the mane lies out flat, so there only the far side rounds off.
            for (int i = 0; i < m; i++)
            {
                float w = Mathf.Clamp(wide[i], -0.05f * L, 0.035f * L), flat = Mathf.SmoothStep(0f, 1f, (at[i] / S - 0.05f) / 0.3f);
                float top = On(line, at[i]).x - w * w / L * (w > 0f ? 20f * flat : 45f);
                verts[hair[i]] -= On(ups, at[i]) * (0.9f * Mathf.Max(0f, high[i] - top));
            }

            // How far a point stands off the coat, which way the coat faces there, and its nearest point.
            float Off(Vector3 p, out Vector3 face, out Hold nearest)
            {
                const int Near = 4;
                var best = new int[Near]; var dist = new float[Near];
                for (int i = 0; i < Near; i++) dist[i] = float.MaxValue;
                for (int i = 0; i < skinAt.Length; i++)
                {
                    float d = (skinAt[i] - p).sqrMagnitude;
                    if (!hold[i] || d >= dist[Near - 1]) continue;
                    int q = Near - 1;
                    while (q > 0 && dist[q - 1] > d) { dist[q] = dist[q - 1]; best[q] = best[q - 1]; q--; }
                    dist[q] = d; best[q] = i;
                }
                face = Vector3.zero; nearest = new Hold { at = best, near = new float[Near] };
                float sum = 0f, over = 0f, least = 1e-8f * L * L;
                for (int i = 0; i < Near; i++) { float w = 1f / (dist[i] + least); face += skinN[best[i]] * w; sum += w; nearest.near[i] = w * L * L; }
                face.Normalize();
                for (int i = 0; i < Near; i++) over += Vector3.Dot(p - skinAt[best[i]], face) / (dist[i] + least);
                return over / sum;
            }
            int seed = 11;
            float Rnd() { seed = unchecked(seed * 1103515245 + 12345) & 0x7FFFFFFF; return (seed >> 8) % 10000 / 10000f; }
            // The forelock: the scraps between the ears go under the skin, and long hair from the poll falls over the forehead.
            for (int l = 0; l < locks.Count; l++)
            {
                Vector3 mean = Vector3.zero;
                foreach (int v in locks[l]) mean += verts[v];
                if (neck[l] && (last - Vector3.Dot(mean / locks[l].Length, way)) / L < 0.93f) continue;
                foreach (int v in locks[l]) { float off = Off(verts[v], out var face, out _); verts[v] += face * (-0.02f * L - Mathf.Max(off, 0f)); }
            }
            // The head is turned in the rest pose, so its middle comes from its own ears and eyes.
            Vector3 Mean(string key, ref bool all)
            {
                Vector3 sum = Vector3.zero; int count = 0;
                for (int i = 0; i < most.Length; i++) if (most[i].IndexOf(key, System.StringComparison.OrdinalIgnoreCase) >= 0) { sum += skinAt[i]; count++; }
                all &= count > 0;
                return sum / Mathf.Max(1, count);
            }
            bool head = true;
            Vector3 earL = Mean("L_Ear", ref head), earR = Mean("R_Ear", ref head), eyeL = Mean("L_Eye", ref head), eyeR = Mean("R_Eye", ref head);
            if (!head) { Debug.LogWarning("[Breeds] forelock: no ears or eyes on the coat"); return; }
            const int Steps = 7, Forelock = 18;
            Vector3 wayAcross = (earR - earL).normalized, mid = (earL + earR) / 2f, go = (eyeL + eyeR) / 2f - mid, at0 = mid - go.normalized * (0.05f * L);
            var line2 = new Vector3[Steps + 1]; var faces = new Vector3[Steps + 1];
            float longest = keep >= 1f ? 0.33f : 0.25f;
            for (int c = 0; c <= Steps; c++)
            {
                float off = Off(at0, out var face, out _);
                at0 += face * (0.006f * L - off); at0 += wayAcross * Vector3.Dot(mid - at0, wayAcross);
                line2[c] = at0; faces[c] = face;
                go = (go - face * Vector3.Dot(go, face)).normalized;
                at0 += go * (longest * L / Steps);
            }
            for (int j = 0; j < Forelock; j++)
            {
                float s0 = 2f * (j + Rnd()) / Forelock - 1f, size = (0.55f + 0.45f * Rnd()) * (1f - 0.25f * Mathf.Abs(s0)), half = 0.011f * L * (0.7f + 0.6f * Rnd());
                float bend = (Rnd() - 0.5f) * 0.045f - 0.018f * s0, loft = 0.004f + 0.012f * Rnd(), strip = Rnd() < 0.5f ? 0.43f : 0.012f;
                int first = comb.at.Count;
                for (int c = 0; c <= Steps; c++)
                {
                    float u = (float)c / Steps, f = u * size * Steps; int q = Mathf.Min(Steps - 1, (int)f);
                    float s = s0 * (0.014f + 0.020f * Mathf.Sin(Mathf.PI * Mathf.Min(1f, u * 1.1f))) + bend * u * u;
                    Vector3 p = Vector3.Lerp(line2[q], line2[q + 1], f - q) + wayAcross * (s * L);
                    float off = Off(p, out var face, out var k);
                    float arch = Mathf.Sin(Mathf.PI * Mathf.Min(1f, u * 1.1f));
                    p += face * ((c == 0 ? -0.012f : loft * (0.1f + arch * arch) + 0.002f) * L - off);        // its root is under the skin
                    Vector3 lit = (face + wayAcross * (s * 12f)).normalized;
                    for (int e = -1; e <= 1; e += 2)
                    {
                        comb.at.Add(p + wayAcross * (half * (1f - 0.35f * u) * e)); comb.lit.Add(lit); comb.coat.Add(k);
                        comb.uv.Add(new Vector2(strip + 0.375f * u, e < 0 ? 0.702f : 0.818f));
                    }
                    if (c == 0) continue;
                    int i0 = first + 2 * c - 2;
                    // The bright look turns the light around on a card seen from behind, so its front faces out.
                    Vector3 o = comb.at[i0];
                    bool outward = Vector3.Dot(Vector3.Cross(comb.at[i0 + 1] - o, comb.at[i0 + 3] - o), lit) > 0f;
                    comb.tri.AddRange(outward ? new[] { i0, i0 + 1, i0 + 3, i0, i0 + 3, i0 + 2 } : new[] { i0, i0 + 3, i0 + 1, i0, i0 + 2, i0 + 3 });
                }
            }

            // The undercoat of the mane: close to the neck, under the locks, so no bare skin shows where two locks part. It is
            // as long as the mane is there, and runs out at the withers with it.
            var deep = new Vector3[S + 1]; var found = new float[S + 1];          // the length is x
            var low = new float[m];
            for (int i = 0; i < m; i++) low[i] = -Vector3.Dot(verts[hair[i]] - On(skin, at[i]), On(ups, at[i]));
            for (int q = 0; q <= S; q++)
            {
                var on = new List<float>();
                for (int i = 0; i < m; i++) if (Mathf.Abs(at[i] - q) < 3f && Vector3.Dot(verts[hair[i]] - On(skin, at[i]), side) * fall > 0f) on.Add(low[i]);
                if (on.Count == 0) continue;
                on.Sort();
                float f = 0.85f * (on.Count - 1); int k = (int)f;
                found[q] = Mathf.Clamp(Mathf.Lerp(on[k], on[Mathf.Min(on.Count - 1, k + 1)], f - k), 0f, 0.3f * L);
            }
            for (int q = 0; q <= S; q++) for (int i = Mathf.Max(0, q - 5); i <= Mathf.Min(S, q + 5); i++) deep[q].x = Mathf.Max(deep[q].x, found[i]);
            Even(deep, 14);
            float fullest = deep.Max(v => v.x);
            for (int q = 0; q <= S; q++) deep[q].x = Mathf.Max(deep[q].x, 0.85f * fullest * Mathf.SmoothStep(0f, 1f, (float)q / S / 0.6f));
            const int Under = 46, Fill = 60;          // then fine strands between the last locks, toward the withers
            for (int j = 0; j < Under + Fill; j++)
            {
                bool fine = j >= Under;
                float x = (fine ? 0.13f + 0.36f * (j - Under + 1.6f * Rnd()) / Fill : 0.20f + 0.72f * (j + Rnd()) / Under) * S;
                float size = On(deep, x).x * ((keep >= 1f ? 1.15f : 0.75f) + 0.40f * Rnd()) * (fine ? Mathf.Min(1f, 0.35f + 4f * (x / S - 0.14f)) : 1f), half = 0.020f * L * (0.75f + 0.5f * Rnd());
                float lean = (Rnd() - 0.5f) * (fine ? 0.5f : 0.10f), high0 = 0.002f + 0.0025f * Rnd(), strip = Rnd() < 0.5f ? 0.43f : 0.012f;
                if (size < 0.02f * L) continue;
                Vector3 p = On(skin, x), up = On(ups, x), down = (side * fall + way * lean).normalized;
                if (fine) { p += side * (fall * (0.014f * Rnd() - 0.008f) * L); high0 += 0.003f; }
                int first = comb.at.Count;
                for (int c = 0; c <= Steps; c++)
                {
                    float u = (float)c / Steps, off = Off(p, out var face, out var k);
                    p += face * ((c == 0 ? -0.008f : high0) * L - off);
                    down += way * (lean * 0.2f) - up * 0.25f; down = (down - face * Vector3.Dot(down, face)).normalized;
                    Vector3 over = Vector3.Cross(face, down) * (half * (1f - 0.25f * u) * (!fine ? 1f : c == 0 ? 0.05f : c == 1 ? 0.25f : 0.45f));
                    for (int e = -1; e <= 1; e += 2)
                    {
                        comb.at.Add(p + over * e); comb.lit.Add(face); comb.coat.Add(k);
                        comb.uv.Add(new Vector2(strip + 0.375f * u, e < 0 ? 0.702f : 0.818f));
                    }
                    p += down * (size / Steps);
                    if (c == 0) continue;
                    int i0 = first + 2 * c - 2;
                    Vector3 o = comb.at[i0];
                    bool outward = Vector3.Dot(Vector3.Cross(comb.at[i0 + 1] - o, comb.at[i0 + 3] - o), face) > 0f;
                    comb.tri.AddRange(outward ? new[] { i0, i0 + 1, i0 + 3, i0, i0 + 3, i0 + 2 } : new[] { i0, i0 + 3, i0 + 1, i0, i0 + 2, i0 + 3 });
                }
            }

            // Toward the withers the locks lay out flat, loose slabs off the neck in front of the saddle. There they are laid
            // down on the coat, closer the nearer the mane is to its end, and their square tops go under the skin.
            int own = 0;
            for (int l = 0; l < locks.Count; own += locks[l].Length, l++)
            {
                if (!neck[l]) continue;
                Vector3 mean = Vector3.zero;
                foreach (int v in locks[l]) mean += verts[v];
                mean /= locks[l].Length;
                float from = (last - Vector3.Dot(mean, way)) / L;
                if (from >= 0.93f) continue;
                bool stray = (from - 0.08f) / 0.92f < 0.15f || (Vector3.Dot(mean, side) - middle) * fall < -0.03f * L;
                for (int i = own; i < own + locks[l].Length; i++)
                {
                    int v = hair[i];
                    float z = Mathf.SmoothStep(0f, 1f, at[i] / S), off = Off(verts[v], out var face, out var k);
                    float s = Vector3.Dot(verts[v] - On(skin, at[i]), side) * fall / L, under = Mathf.SmoothStep(0f, 1f, (0.010f - s) / 0.018f) * (1f - z * z * z * z);
                    float want = Mathf.Min(Mathf.Max(off, 0.004f * L) * (0.45f + 0.55f * z), (0.016f + 0.04f * z) * L) * (1f - under) - 0.012f * L * under;
                    verts[v] += face * ((stray ? -0.02f * L : want) - off);
                    // And the hair moves with the skin under it: all of it at the withers, farther up its top, while the ends swing.
                    float loose = z * Mathf.SmoothStep(0f, 1f, (0.01f - Vector3.Dot(verts[v] - On(skin, at[i]), On(ups, at[i])) / L) / 0.09f);
                    var skinned = Held(k, coatWeights, toHair);
                    if (skinned.Count == 0) continue;
                    var mix = new Dictionary<int, float>();
                    Share(weights[v], loose, mix, b => true);
                    foreach (var w in skinned) { mix.TryGetValue(w.Key, out float had); mix[w.Key] = had + w.Value * (1f - loose); }
                    weights[v] = Most(mix);
                }
            }
        }

        /// <summary>Adds a point's bone weights, times a factor, to a list by bone.</summary>
        static void Share(BoneWeight w, float times, Dictionary<int, float> into, System.Func<int, bool> take)
        {
            void Add(int bone, float weight)
            {
                if (weight <= 0f || times <= 0f || !take(bone)) return;
                into.TryGetValue(bone, out float had);
                into[bone] = had + weight * times;
            }
            Add(w.boneIndex0, w.weight0); Add(w.boneIndex1, w.weight1); Add(w.boneIndex2, w.weight2); Add(w.boneIndex3, w.weight3);
        }

        /// <summary>The four heaviest bones of a list, as a point's weights.</summary>
        static BoneWeight Most(Dictionary<int, float> mix)
        {
            var four = mix.OrderByDescending(m => m.Value).ThenBy(m => m.Key).Take(4).ToArray();
            float all = four.Sum(m => m.Value);
            var w = new BoneWeight();
            if (four.Length > 0) { w.boneIndex0 = four[0].Key; w.weight0 = four[0].Value / all; }
            if (four.Length > 1) { w.boneIndex1 = four[1].Key; w.weight1 = four[1].Value / all; }
            if (four.Length > 2) { w.boneIndex2 = four[2].Key; w.weight2 = four[2].Value / all; }
            if (four.Length > 3) { w.boneIndex3 = four[3].Key; w.weight3 = four[3].Value / all; }
            return w;
        }

        /// <summary>
        /// A young foal's mane (B1984): no long hair yet, only soft short tufts standing up along the crest, uneven and
        /// leaning every way. The grown mane and forelock are taken off, and the tufts run on between the ears. The tufts grow
        /// from the top of the coat under the crest, with that skin's own weights and breed shapes, because the hair's
        /// own crest sits above the skin and short hair rooted there shows daylight under it. Cards use the hair
        /// picture's block of short tufts (roots at u 0.985, tips at u 0.815, v 0.65 to 0.95). Same maths as
        /// Tools/blender/breed_preview.py foal_fuzz(). `standing` is the Fjord's grown mane, cut to stand: the same tufts,
        /// taller, thicker and nearly straight up, with the long forelock left on. Returns a new mesh, or null when the coat can't be matched.
        /// </summary>
        static Mesh FoalFuzz(Mesh src, Vector3[] verts, Vector3[] orig, int[] cls, List<int> crest, List<Vector3> crestN, Vector3 side, SkinnedMeshRenderer hair, SkinnedMeshRenderer coat, Mesh coatMesh, bool standing = false)
        {
            int n = verts.Length;
            // The crest line, poll to withers or withers to poll, smoothed.
            Vector3 mean = Vector3.zero;
            foreach (int i in crest) mean += orig[i];
            mean /= crest.Count;
            Vector3 dir = Vector3.one.normalized;
            for (int it = 0; it < 30; it++)
            {
                Vector3 nd = Vector3.zero;
                foreach (int i in crest) { Vector3 d = orig[i] - mean; nd += d * Vector3.Dot(d, dir); }
                if (nd.sqrMagnitude < 1e-12f) break;
                dir = nd.normalized;
            }
            var order = Enumerable.Range(0, crest.Count).OrderBy(k => Vector3.Dot(orig[crest[k]] - mean, dir)).ToArray();
            var pts = order.Select(k => orig[crest[k]]).ToArray();
            var nrms = order.Select(k => crestN[k]).ToArray();
            int m = pts.Length;
            var sm = (Vector3[])pts.Clone();
            for (int i = 1; i < m - 1; i++) sm[i] = (pts[i - 1] + pts[i] + pts[i + 1]) / 3f;
            if (standing)
            {
                // The crest wanders from side to side with the old mane's locks: a cut mane stands in one line, and starts at the poll.
                for (int pass = 0; pass < 40; pass++)
                {
                    var was = (Vector3[])sm.Clone(); var up = (Vector3[])nrms.Clone();
                    for (int i = 1; i < m - 1; i++) { sm[i] += side * Vector3.Dot((was[i - 1] + was[i + 1]) * 0.5f - was[i], side); nrms[i] = (up[i - 1] + up[i] + up[i + 1]).normalized; }
                }
            }
            // Start at the poll: a little ahead of the old crest, and for a foal on between the ears, in place of a forelock.
            Vector3 front = Vector3.zero; int fore = 0;
            for (int v = 0; v < n; v++) if (cls[v] == 0) { front += orig[v]; fore++; }
            front = fore > 0 ? front / fore : sm[0];
            bool pollFirst = (sm[0] - front).sqrMagnitude < (sm[m - 1] - front).sqrMagnitude;
            int pollAt = pollFirst ? 0 : m - 1, behind = pollFirst ? m / 5 : m - 1 - m / 5;
            sm[pollAt] += (sm[pollAt] - sm[behind]).normalized * ((standing ? 0.1f : 0.14f) * (sm[0] - sm[m - 1]).magnitude);
            var cum = new float[m];
            for (int i = 1; i < m; i++) cum[i] = cum[i - 1] + (sm[i] - sm[i - 1]).magnitude;
            float L = Mathf.Max(1e-5f, cum[m - 1]);
            Vector3 Line(float t)
            {
                int k = 0;
                while (k < m - 2 && cum[k + 1] < t) k++;
                return Vector3.Lerp(sm[k], sm[k + 1], Mathf.Clamp01((t - cum[k]) / Mathf.Max(1e-6f, cum[k + 1] - cum[k])));
            }
            Vector3 Along(float t) => (Line(Mathf.Min(L, t + 0.03f * L)) - Line(Mathf.Max(0f, t - 0.03f * L))).normalized;
            Vector3 Up(float t)
            {
                int best = 0; float bd = float.MaxValue;
                for (int q = 0; q < m; q++) { float d = Mathf.Abs(cum[q] - t); if (d < bd) { bd = d; best = q; } }
                return nrms[best];
            }

            // The coat in the hair mesh's space, through a bone both meshes are skinned to.
            var hairBones = hair.bones; var coatBones = coat.bones;
            var hairIndex = new Dictionary<Transform, int>();
            for (int i = 0; i < hairBones.Length; i++) if (hairBones[i] != null && !hairIndex.ContainsKey(hairBones[i])) hairIndex[hairBones[i]] = i;
            var toHair = new int[coatBones.Length]; int shared = -1;
            for (int i = 0; i < coatBones.Length; i++)
            {
                toHair[i] = coatBones[i] != null && hairIndex.TryGetValue(coatBones[i], out int hi) ? hi : -1;
                if (toHair[i] >= 0 && shared < 0) shared = i;
            }
            var coatVerts = coatMesh.vertices; var coatWeights = coatMesh.boneWeights; var coatBind = coatMesh.bindposes;
            if (shared < 0 || coatBind.Length != coatBones.Length || coatWeights.Length != coatVerts.Length) { Debug.LogWarning("[Breeds] foal mane: the hair and the coat share no bone"); return null; }
            Matrix4x4 over = src.bindposes[toHair[shared]].inverse * coatBind[shared];
            for (int i = 0; i < coatVerts.Length; i++) coatVerts[i] = over.MultiplyPoint3x4(coatVerts[i]);

            const int Steps = 60;
            int Tufts = standing ? 150 : 120, Sheets = standing ? 7 : 5;
            var skinAt = new Vector3[Steps + 1]; var who = new int[Steps + 1];
            for (int q = 0; q <= Steps; q++)
            {
                float t = L * q / Steps;
                Vector3 b = Line(t), a = Along(t), nrm = Up(t);
                who[q] = -1; skinAt[q] = b;
                foreach (float r in new[] { 0.03f, 0.05f, 0.08f })
                {
                    float top = float.MinValue;
                    for (int v = 0; v < coatVerts.Length; v++)
                    {
                        Vector3 d = coatVerts[v] - b;
                        if (Mathf.Abs(Vector3.Dot(d, a)) >= r * L || Mathf.Abs(Vector3.Dot(d, side)) >= r * L) continue;
                        float h = Vector3.Dot(d, nrm);
                        if (Mathf.Abs(h) < 0.2f * L && h > top) { top = h; who[q] = v; }
                    }
                    if (who[q] >= 0) { skinAt[q] = b + nrm * top; break; }
                }
            }
            for (int pass = 0; pass < 3; pass++)
            {
                var was = (Vector3[])skinAt.Clone();
                for (int q = 1; q < Steps; q++) skinAt[q] = (was[q - 1] + was[q] + was[q + 1]) / 3f;
            }

            int seed = 7;
            float Rnd() { seed = unchecked(seed * 1103515245 + 12345) & 0x7FFFFFFF; return (seed >> 8) % 10000 / 10000f; }
            float H = (standing ? 0.11f : 0.062f) * L, W = (standing ? 0.03f : 0.024f) * L;
            // A foal's mane runs out to nothing at the withers (u 0) and is short between the ears (u 1).
            float Fade(float u) => (0.22f + 0.78f * Mathf.SmoothStep(0f, 1f, u / 0.45f)) * (1f - 0.62f * Mathf.Pow(Mathf.Max(0f, (u - 0.6f) / 0.4f), 1.5f));
            var nv = new List<Vector3>(verts); var nn = new List<Vector3>(); var from = new List<int>(); var uvs = new List<Vector2>(); var tri = new List<int>();
            for (int j = 0; j < Tufts; j++)
                for (int sheet = 0; sheet < Sheets; sheet++)
                {
                    float t = (j + Rnd()) / Tufts, f = t * Steps;
                    int q = Mathf.Min(Steps - 1, (int)f);
                    Vector3 b = skinAt[q] + (skinAt[q + 1] - skinAt[q]) * (f - q);
                    int k = who[Mathf.Min(Steps, (int)(f + 0.5f))];
                    if (k < 0) continue;
                    Vector3 nrm = Up(t * L), a = Along(t * L);
                    float s = (sheet - (Sheets - 1) * 0.5f) / ((Sheets - 1) * 0.5f);
                    float bow = Mathf.Sin(Mathf.PI * t);
                    float h = standing ? H * (0.5f + 0.5f * Mathf.Sqrt(bow)) * (0.9f + 0.2f * Rnd()) : H * Fade(pollFirst ? 1f - t : t) * (0.75f + 0.5f * Rnd());
                    // The poll falls away between the ears, so the roots go deeper there.
                    float deep = standing ? 0.3f * h : 0.3f * H + 0.03f * L * Mathf.Max(0f, ((pollFirst ? 1f - t : t) - 0.7f) / 0.3f);
                    Vector3 root = b - nrm * (deep + 0.006f * L * Mathf.Abs(s)) + side * (s * (standing ? 0.02f : 0.014f) * L);
                    float loose = standing ? 0.25f : 0.7f, lean = (Rnd() - 0.5f) * loose, ahead = (Rnd() - 0.5f) * loose;
                    Vector3 tip = b + nrm * (h * (1f - 0.25f * Mathf.Abs(s))) + side * (h * ((standing ? 0.12f : 0.55f) * s + 0.5f * lean)) + a * (h * 0.9f * ahead);
                    float wide = 0.7f + 0.6f * Rnd(), turn = Rnd() - 0.5f;
                    Vector3 w = a * (W * 0.5f * wide) + side * (W * 0.3f * turn);
                    float v0 = 0.65f + 0.23f * Rnd();
                    int i0 = nv.Count;
                    nv.Add(root - w); nv.Add(root + w); nv.Add(tip + w * 0.7f); nv.Add(tip - w * 0.7f);
                    uvs.Add(new Vector2(0.985f, v0)); uvs.Add(new Vector2(0.985f, v0 + 0.07f)); uvs.Add(new Vector2(0.815f, v0 + 0.07f)); uvs.Add(new Vector2(0.815f, v0));
                    // Lit like the crest they stand on, not as flat cards.
                    Vector3 lit = (nrm + side * (s + lean)).normalized;
                    for (int c = 0; c < 4; c++) { from.Add(k); nn.Add(lit); }
                    tri.AddRange(new[] { i0, i0 + 1, i0 + 2, i0, i0 + 2, i0 + 3 });      // the hair material shows both sides
                }
            if (tri.Count == 0) { Debug.LogWarning("[Breeds] foal mane: no coat under the crest"); return null; }

            // A standing mane's forelock, drawn in a little toward the poll. A foal has none.
            var lockV = Enumerable.Range(0, n).Where(v => cls[v] == 0).ToArray();
            if (standing && lockV.Length > 0)
            {
                Vector3 mid = Vector3.zero;
                foreach (int v in lockV) mid += orig[v];
                mid /= lockV.Length;
                Vector3 poll = (sm[0] - mid).sqrMagnitude < (sm[m - 1] - mid).sqrMagnitude ? sm[0] : sm[m - 1];
                var near = lockV.OrderBy(v => (orig[v] - poll).sqrMagnitude).Take(Mathf.Max(1, lockV.Length / 10)).ToArray();
                Vector3 at = Vector3.zero;
                foreach (int v in near) at += orig[v];
                at /= near.Length;
                foreach (int v in lockV) nv[v] = at + (orig[v] - at) * 0.9f;
            }

            int total = nv.Count, extra = total - n;
            T[] Grow<T>(T[] old, System.Func<int, T> add) { if (old == null || old.Length != n) return null; var r = new T[total]; old.CopyTo(r, 0); for (int i = 0; i < extra; i++) r[n + i] = add(i); return r; }
            BoneWeight Weigh(int k)
            {
                // The skin's weights on the hair's own bone list (the neck bones are on both), made whole again.
                var w = coatWeights[k]; var r = new BoneWeight();
                int a0 = Map(w.boneIndex0), a1 = Map(w.boneIndex1), a2 = Map(w.boneIndex2), a3 = Map(w.boneIndex3);
                float w0 = a0 < 0 ? 0f : w.weight0, w1 = a1 < 0 ? 0f : w.weight1, w2 = a2 < 0 ? 0f : w.weight2, w3 = a3 < 0 ? 0f : w.weight3;
                float sum = w0 + w1 + w2 + w3;
                if (sum < 1e-4f) { r.boneIndex0 = toHair[shared]; r.weight0 = 1f; return r; }
                r.boneIndex0 = Mathf.Max(0, a0); r.boneIndex1 = Mathf.Max(0, a1); r.boneIndex2 = Mathf.Max(0, a2); r.boneIndex3 = Mathf.Max(0, a3);
                r.weight0 = w0 / sum; r.weight1 = w1 / sum; r.weight2 = w2 / sum; r.weight3 = w3 / sum;
                return r;
            }
            int Map(int bone) => bone >= 0 && bone < toHair.Length ? toHair[bone] : -1;
            var mesh = new Mesh { indexFormat = total > 65000 ? UnityEngine.Rendering.IndexFormat.UInt32 : UnityEngine.Rendering.IndexFormat.UInt16 };
            mesh.vertices = nv.ToArray();
            var normals = Grow(src.normals, i => nn[i]); if (normals != null) mesh.normals = normals;
            var tangents = Grow(src.tangents, i => { Vector3 c = Vector3.Cross(nn[i], side).normalized; return new Vector4(c.x, c.y, c.z, 1f); }); if (tangents != null) mesh.tangents = tangents;
            var uv = Grow(src.uv, i => uvs[i]); if (uv != null) mesh.uv = uv;
            var colors = Grow(src.colors, i => Color.white); if (colors != null) mesh.colors = colors;
            mesh.boneWeights = Grow(src.boneWeights, i => Weigh(from[i]));
            mesh.bindposes = src.bindposes;
            mesh.subMeshCount = Mathf.Max(1, src.subMeshCount);
            for (int part = 0; part < src.subMeshCount; part++)
            {
                // Everything but the grown mane, and a foal's forelock.
                bool Off(int v) => cls[v] == 1 || (!standing && cls[v] == 0);
                var old = src.GetTriangles(part); var kept = new List<int>(old.Length);
                for (int i = 0; i + 2 < old.Length; i += 3)
                    if (!Off(old[i]) && !Off(old[i + 1]) && !Off(old[i + 2])) { kept.Add(old[i]); kept.Add(old[i + 1]); kept.Add(old[i + 2]); }
                if (part == 0) kept.AddRange(tri);
                mesh.SetTriangles(kept, part);
            }
            // The breed shapes: the hair's own for what is left of it, the skin's for the tufts.
            var dv = new Vector3[n]; var cv = new Vector3[coatMesh.vertexCount];
            for (int b = 0; b < src.blendShapeCount; b++)
            {
                string shape = src.GetBlendShapeName(b);
                int cs = coatMesh.GetBlendShapeIndex(shape);
                for (int f = 0; f < src.GetBlendShapeFrameCount(b); f++)
                {
                    src.GetBlendShapeFrameVertices(b, f, dv, null, null);
                    if (cs >= 0 && f < coatMesh.GetBlendShapeFrameCount(cs)) coatMesh.GetBlendShapeFrameVertices(cs, f, cv, null, null);
                    else System.Array.Clear(cv, 0, cv.Length);
                    mesh.AddBlendShapeFrame(shape, src.GetBlendShapeFrameWeight(b, f), Grow(dv, i => over.MultiplyVector(cv[from[i]])), null, null);
                }
            }
            Debug.Log($"[Breeds] {(standing ? "standing" : "foal")} mane: {tri.Count / 6} tufts on {src.name}");
            return mesh;
        }

        static Material featherMat;

        /// <summary>Feather strands to a square unit of leg, on a horse 1.6 units tall.</summary>
        const float FeatherDensity = 8640f;

        /// <summary>
        /// Feathering: hair cards that hang from the coat around and behind the fetlocks down over the hooves, skinned
        /// like the coat under them and colored from the coat texture at their root (white socks, white feathers).
        /// Same maths as Tools/blender/breed_preview.py feathers(). One mesh per breed, shared by its horses.
        /// </summary>
        static void Feathers(SkinnedMeshRenderer coat, BreedCatalog.Rig rig, Transform tilt, BreedCatalog.Breed b)
        {
            var src = coat.sharedMesh;
            var bones = coat.bones;
            if (src == null || bones == null || bones.Length == 0) return;
            string key = rig.model + "_feathers_" + Sanitize(b.name);
            if (!Meshes.TryGetValue(key, out var mesh) || mesh == null)
            {
                var verts = src.vertices; var normals = src.normals; var uv = src.uv; var weights = src.boneWeights;
                int n = verts.Length;
                if (normals.Length != n || uv.Length != n || weights.Length != n) return;
                Vector3 up = coat.transform.InverseTransformDirection(tilt.up).normalized;
                float lo = float.MaxValue, hi = float.MinValue;
                foreach (var v in verts) { float h = Vector3.Dot(v, up); lo = Mathf.Min(lo, h); hi = Mathf.Max(hi, h); }
                // Sizes below are for a horse 1.6 units tall, as in the Blender preview (feathers in breed_preview.py).
                // Jan 1 (B1984): fine strands rooted all over the back and sides of the cannon and fetlock. They fall down over
                // the joint to the top of the hoof without going into the leg and draw together into locks. The wide cards before them
                // looked like cut paper, and a draft horse's thick legs had swallowed half of them: the strands are laid on the
                // leg in the breed's own shape, and carry that shape's moves.
                float k = (hi - lo) / 1.6f, f = b.feather;
                float top = (0.12f + 0.20f * f) * k, length = (0.075f + 0.105f * f) * k, floorH = 0.05f * k;
                Vector3 back = coat.transform.InverseTransformDirection(-tilt.forward).normalized;
                Vector3 across = coat.transform.InverseTransformDirection(tilt.right).normalized;
                bool Lower(int bi) => bi >= 0 && bi < bones.Length && bones[bi] != null && rig.feather.Any(x => bones[bi].name.Contains(x));
                int kinds = src.blendShapeCount;
                var moves = new Vector3[kinds][]; var much = new float[kinds];
                var at = (Vector3[])verts.Clone();
                for (int c = 0; c < kinds; c++)
                {
                    moves[c] = new Vector3[n];
                    src.GetBlendShapeFrameVertices(c, 0, moves[c], null, null);
                    much[c] = coat.GetBlendShapeWeight(c) / 100f;
                    for (int v = 0; v < n; v++) at[v] += moves[c][v] * much[c];
                }
                var rng = new System.Random(7);
                float Rnd() => (float)rng.NextDouble();
                float Ease(float x) => Mathf.SmoothStep(0f, 1f, x);
                var low = new bool[n]; var leg = new int[n]; var onLeg = new List<int>[4];
                for (int c = 0; c < 4; c++) onLeg[c] = new List<int>();
                float backMin = float.MaxValue, backMax = float.MinValue;
                for (int v = 0; v < n; v++)
                {
                    low[v] = Lower(weights[v].boneIndex0) && Vector3.Dot(at[v], up) - lo < top + 0.08f * k;      // weights come sorted, heaviest first
                    if (!low[v]) continue;
                    backMin = Mathf.Min(backMin, Vector3.Dot(at[v], back)); backMax = Mathf.Max(backMax, Vector3.Dot(at[v], back));
                }
                for (int v = 0; v < n; v++)
                {
                    if (!low[v]) continue;
                    leg[v] = (Vector3.Dot(at[v], across) > 0f ? 2 : 0) + (Vector3.Dot(at[v], back) > 0.5f * (backMin + backMax) ? 1 : 0);
                    onLeg[leg[v]].Add(v);
                }
                const int Steps = 4;
                float[] outward = { 0.34f, 0.20f, 0.05f, -0.02f }, pull = { 0f, 0f, 0.10f, 0.28f, 0.50f }, wide = { 0.15f, 0.9f, 1f, 0.7f, 0.08f }, mixed = { 0f, 0.15f, 0.35f, 0.5f, 0.5f };
                var lines = new List<(Vector3[] line, int[] near, Vector3 n)>();
                var ofLeg = new List<int>[4];
                for (int c = 0; c < 4; c++) ofLeg[c] = new List<int>();
                var tris = src.triangles;
                for (int q = 0; q < tris.Length; q += 3)
                {
                    int i0 = tris[q], i1 = tris[q + 1], i2 = tris[q + 2];
                    if (!low[i0] || !low[i1] || !low[i2]) continue;
                    Vector3 e1 = at[i1] - at[i0], e2 = at[i2] - at[i0];
                    Vector3 nh = normals[i0] + normals[i1] + normals[i2];
                    nh -= Vector3.Dot(nh, up) * up;
                    if (nh.magnitude < 0.3f) continue;
                    nh.Normalize();
                    float behind = Vector3.Dot(nh, back);
                    float want = 0.5f * Vector3.Cross(e1, e2).magnitude / (k * k) * FeatherDensity * Ease((behind + 0.30f) / 0.9f);
                    for (int c = Mathf.FloorToInt(want + Rnd()); c > 0; c--)
                    {
                        float u = Rnd(), w = Rnd();
                        if (u + w > 1f) { u = 1f - u; w = 1f - w; }
                        Vector3 r = at[i0] + u * e1 + w * e2;
                        float h = Vector3.Dot(r, up) - lo;
                        int root = rng.Next(3) switch { 0 => i0, 1 => i1, _ => i2 };
                        if (h < 0.075f * k || h > top - 0.05f * k * f * Rnd()) continue;
                        float fall = length * (0.50f + 0.65f * Rnd()) * (0.5f + 0.5f * Ease((behind + 0.6f) / 1.2f)) / Steps;
                        fall = Mathf.Min(fall, (h - floorH * (0.8f + 0.5f * Rnd())) / Steps);        // the hooves stay clear (user, B493)
                        Vector3 sway = Vector3.Cross(nh, up) * (Rnd() - 0.5f) * 0.22f;
                        var line = new Vector3[Steps + 1]; var near = new int[Steps + 1];
                        Vector3 p = r - nh * 0.002f * k;
                        line[0] = p; near[0] = root;
                        for (int s = 1; s <= Steps; s++)
                        {
                            p += (nh * (outward[s - 1] * (0.6f + 0.5f * Mathf.Max(0f, behind))) + sway - up).normalized * fall;
                            float ph = Vector3.Dot(p, up) - lo;
                            if (ph < floorH) p += up * (0.85f * (floorH - ph));
                            int close = root; float best = float.MaxValue;
                            foreach (int o in onLeg[leg[i0]]) { float d = (at[o] - p).sqrMagnitude; if (d < best) { best = d; close = o; } }
                            float gap = Vector3.Dot(p - at[close], normals[close]), need = (0.003f + 0.002f * s * (0.4f + 0.6f * Mathf.Max(0f, behind))) * k;
                            if (gap < need) p += normals[close] * (need - gap);
                            line[s] = p; near[s] = close;
                        }
                        ofLeg[leg[i0]].Add(lines.Count);
                        lines.Add((line, near, nh));
                    }
                }
                // Each strand leans toward the lock it belongs to: the nearest of every eighth strand.
                foreach (var mine in ofLeg)
                {
                    if (mine.Count == 0) continue;
                    var heads = mine.OrderBy(_ => rng.Next()).Take(Mathf.Max(1, mine.Count / 8)).ToArray();
                    foreach (int i in mine)
                    {
                        int head = heads[0]; float best = float.MaxValue;
                        foreach (int o in heads) { float d = (lines[o].line[0] - lines[i].line[0]).sqrMagnitude; if (d < best) { best = d; head = o; } }
                        if (head == i) continue;
                        for (int s = 2; s <= Steps; s++)
                        {
                            Vector3 g = lines[head].line[s] - lines[i].line[s];
                            g -= 0.75f * Vector3.Dot(g, up) * up;
                            lines[i].line[s] += g * pull[s];
                        }
                    }
                }
                var cv = new List<Vector3>(); var cn = new List<Vector3>(); var cu = new List<Vector2>(); var cw = new List<BoneWeight>(); var tri = new List<int>();
                var like = new List<int>();       // the coat point each strand point moves with
                var mix = new Dictionary<int, float>();
                foreach (var (line, near, nh) in lines)
                {
                    Vector3 t = Vector3.Cross(nh, up).normalized;
                    float w = 0.0017f * k * (0.7f + 0.6f * Rnd());
                    Vector3 lean = (nh + t * ((Rnd() - 0.5f) * 0.9f)).normalized;      // the light breaks up over the hair
                    int i = cv.Count;
                    for (int s = 0; s <= Steps; s++)
                    {
                        Vector3 rest = line[s];
                        for (int c = 0; c < kinds; c++) rest -= moves[c][near[s]] * much[c];
                        mix.Clear();
                        Share(weights[near[0]], 1f - mixed[s], mix, _ => true); Share(weights[near[s]], mixed[s], mix, _ => true);
                        var bw = Most(mix);
                        for (int e = -1; e <= 1; e += 2)
                        {
                            cv.Add(rest + t * (e * w * wide[s])); cn.Add(lean); cu.Add(uv[near[0]]); cw.Add(bw); like.Add(near[s]);
                        }
                        if (s > 0) { int j = i + 2 * s; tri.AddRange(new[] { j - 2, j - 1, j + 1, j - 2, j + 1, j }); }
                    }
                }
                if (cv.Count == 0) return;
                mesh = new Mesh { name = key };
                if (cv.Count > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
                mesh.SetVertices(cv); mesh.SetNormals(cn); mesh.SetUVs(0, cu); mesh.boneWeights = cw.ToArray(); mesh.SetTriangles(tri, 0);
                mesh.bindposes = src.bindposes;
                for (int c = 0; c < kinds; c++)
                {
                    var moved = like.Select(v => moves[c][v]).ToArray();
                    if (moved.Any(m => m.sqrMagnitude > 1e-12f)) mesh.AddBlendShapeFrame(src.GetBlendShapeName(c), 100f, moved, null, null);      // the neck's shape moves no leg
                }
                mesh.RecalculateBounds();
                Directory.CreateDirectory(Path.GetFullPath(Gen));
                string path = $"{Gen}/{key}.asset";
                AssetDatabase.DeleteAsset(path);
                AssetDatabase.CreateAsset(mesh, path);
                Meshes[key] = mesh;
                Debug.Log($"[Breeds] {b.name} feathering: {lines.Count} strands, {tri.Count / 3} triangles");
            }
            if (featherMat == null)
            {
                // The coat's own material, drawn from both sides (a card has no back); "coat" in its name, so
                // RanchHorse.ApplyCoat gives it the horse's coat texture and tint.
                featherMat = new Material(coat.sharedMaterial) { name = "horse_coat_feathers" };
                featherMat.SetFloat("_Cull", (float)UnityEngine.Rendering.CullMode.Off);
                featherMat.doubleSidedGI = true;
                featherMat.SetFloat("_OcclusionStrength", 0f);        // the shade map is for the hide, and all strands take one point of it
                Directory.CreateDirectory(Path.GetFullPath(Gen));
                string mp = $"{Gen}/horse_coat_feathers.mat";
                AssetDatabase.DeleteAsset(mp);
                AssetDatabase.CreateAsset(featherMat, mp);
            }
            var go = new GameObject("Feathers");
            go.transform.SetParent(coat.transform.parent, false);
            go.transform.localPosition = coat.transform.localPosition;
            go.transform.localRotation = coat.transform.localRotation;
            go.transform.localScale = coat.transform.localScale;
            var fr = go.AddComponent<SkinnedMeshRenderer>();
            fr.sharedMesh = mesh;
            fr.bones = bones;
            fr.rootBone = coat.rootBone;
            fr.sharedMaterial = featherMat;
            for (int c = 0; c < mesh.blendShapeCount; c++) fr.SetBlendShapeWeight(c, coat.GetBlendShapeWeight(coat.sharedMesh.GetBlendShapeIndex(mesh.GetBlendShapeName(c))));
            fr.localBounds = coat.localBounds;
            fr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.On;
        }

        static string Sanitize(string s) => new string(s.Select(c => char.IsLetterOrDigit(c) || c == '_' ? c : '_').ToArray());
    }
}
