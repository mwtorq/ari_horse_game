using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Travelers on horseback (B790): a small pool of tacked horses, each with a girl and a boy rider figure, parked
    /// out of sight and switched off. Travelers.TravelerRoads brings one or two of them out onto the country roads
    /// at a time. The horses are built like every other horse (BuildHorse, breeds, English tack, short stirrups) and
    /// then turned into Travelers.TravelerHorse, so no system that lists your horses ever finds them.
    /// </summary>
    public static partial class RanchSceneBuilder
    {
        /// <summary>How many traveler horses are built: five for the tour guide's group (Jobs.JobTourists, B1813) and one to spare.
        /// At most TravelerRoads.MaxOut travelers are out at once. They share their meshes, so a spare one costs little.</summary>
        const int TravelerPool = 6;
        static readonly string[] TravelerBreeds = { "Quarter Horse", "Morgan", "Mustang", "Arabian", "Paint", "Tennessee Walking Horse", "Haflinger", "Thoroughbred", "Appaloosa", "Fjord" };
        static readonly List<RanchHorse> travelerHorses = new List<RanchHorse>();
        static Transform travelerRoot;

        /// <summary>Step 1, beside the wild herds: the horses, still RanchHorses so the tack and stirrup steps fit them.</summary>
        static void BuildTravelers(Layout layout)
        {
            travelerHorses.Clear();
            var specs = (layout.horses ?? new HorseSpec[0])
                .Where(h => h.pos != null && File.Exists(Path.GetFullPath($"{Art}/Models/{h.model}.fbx"))).ToArray();
            if (specs.Length == 0) { Debug.LogWarning("[Travelers] no horse models"); return; }
            travelerRoot = new GameObject("Travelers").transform;
            travelerRoot.position = new Vector3(0f, -60f, 0f);          // parked below the ranch, switched off
            var rng = new System.Random(7901);
            var breeds = TravelerBreeds.Where(b => Breeds.EditorTools.BreedSetup.ModelFor(b) != null).OrderBy(_ => rng.Next()).ToList();
            for (int i = 0; i < TravelerPool; i++)
            {
                string breed = breeds.Count > 0 ? breeds[i % breeds.Count] : "";
                var src = specs.FirstOrDefault(s => s.model == Breeds.EditorTools.BreedSetup.ModelFor(breed)) ?? specs[0];
                bool akhal = src.model.Contains("Akhal");
                var coats = akhal ? AkhalCoats : PaintCoats;
                var spec = new HorseSpec { model = src.model, data = src.data, seatY = src.seatY, legSpread = src.legSpread, name = "Traveler's horse", pos = new[] { 0f, 0f }, rot = 0f };
                var horse = BuildHorse(spec, travelerRoot);
                horse.gameObject.name = $"Traveler{i + 1}";
                horse.wild = false;
                horse.coatTextures = coats.Select(c => Tex(c.tex)).ToArray();
                horse.coatTints = coats.Select(c => c.tint).ToArray();
                horse.hairTints = coats.Select(c => c.hair).ToArray();
                horse.coatNames = coats.Select(c => c.name).ToArray();
                horse.coatIndex = rng.Next(coats.Length);
                horse.SetTack(true);
                Breeds.EditorTools.BreedSetup.Apply(horse, breed);
                TravelerMarks(horse);
                horse.transform.localPosition = new Vector3(i * 6f, 0f, 0f);
                travelerHorses.Add(horse);
            }
            Debug.Log($"[Travelers] {travelerHorses.Count} traveler horses built: {string.Join(", ", travelerHorses.Select(h => h.GetComponent<Breeds.HorseBreed>()?.breed ?? "plain"))}");
        }

        /// <summary>Plain coats that travelers' horses may also wear with white on the face and legs, painted by
        /// Tools/blender/traveler_marks.py: the plain coat's file, the marked copy (in Breeds/Art/Textures) and how it reads.
        /// Your own horses and the breed shop keep breeds.json's coats; these are added to the traveler's choice only.</summary>
        static readonly (string plain, string marked, string named)[] TravelerMarkedCoats =
        {
            ("horse_coat_bay_points.jpg", "horse_coat_traveler_bay_star.jpg", "with a star and strip"),
            ("horse_coat_palomino.jpg", "horse_coat_traveler_palomino_blaze.jpg", "with a blaze"),
            ("horse_coat_black.jpg", "horse_coat_traveler_black_star.jpg", "with a star"),
            ("horse_coat_haflinger_chestnut.jpg", "horse_coat_traveler_haflinger_blaze.jpg", "with a blaze"),
        };

        /// <summary>For each of the breed's coats that has a marked copy, a second choice of that coat with its white
        /// face and leg markings (same tint and mane), so some travelers' horses wear a star, strip, blaze or socks.</summary>
        static void TravelerMarks(RanchHorse horse)
        {
            if (horse.coatTextures == null || horse.coatNames == null) return;
            int n = Mathf.Min(horse.coatTextures.Length, horse.coatNames.Length);
            var tex = horse.coatTextures.Take(n).ToList();
            var tints = Enumerable.Range(0, n).Select(i => horse.coatTints != null && i < horse.coatTints.Length ? horse.coatTints[i] : Color.white).ToList();
            var hair = Enumerable.Range(0, n).Select(i => horse.hairTints != null && i < horse.hairTints.Length ? horse.hairTints[i] : Color.white).ToList();
            var names = horse.coatNames.Take(n).ToList();
            for (int i = 0; i < n; i++)
            {
                if (tex[i] == null) continue;
                string file = Path.GetFileName(AssetDatabase.GetAssetPath(tex[i]));
                foreach (var m in TravelerMarkedCoats)
                {
                    if (m.plain != file) continue;
                    var t = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Breeds/Art/Textures/" + m.marked);
                    if (t == null) { Debug.LogWarning("[Travelers] missing marked coat " + m.marked); continue; }
                    tex.Add(t);
                    tints.Add(tints[i]);
                    hair.Add(hair[i]);
                    names.Add(names[i] + " " + m.named);
                }
            }
            horse.coatTextures = tex.ToArray();
            horse.coatTints = tints.ToArray();
            horse.hairTints = hair.ToArray();
            horse.coatNames = names.ToArray();
        }

        /// <summary>Step 2, after the tack and stirrups: each horse becomes a TravelerHorse with two rider figures.</summary>
        static void FinishTravelers()
        {
            if (travelerRoot == null || travelerHorses.Count == 0) return;
            People.EditorTools.PeopleBuilder.EnsureBuilt();
            Travelers.EditorTools.TravelerFaces.Reset();
            string dir = People.EditorTools.PeopleBuilder.PrefabDir;
            var girl = AssetDatabase.LoadAssetAtPath<GameObject>(dir + "/Rider_F.prefab");
            var boy = AssetDatabase.LoadAssetAtPath<GameObject>(dir + "/Rider_M.prefab");
            var slots = new List<Travelers.TravelerHorse>();
            foreach (var h in travelerHorses)
            {
                if (h == null) continue;
                var go = h.gameObject;
                var th = go.AddComponent<Travelers.TravelerHorse>();
                th.model = h.model;
                th.seatPoint = h.seat;
                th.back = h.backBone;
                th.legSpread = h.riderLegSpread;
                th.gaits = h.gaitSpeeds;
                th.coatTextures = h.coatTextures;
                th.coatTints = h.coatTints;
                th.hairTints = h.hairTints;
                th.coatNames = h.coatNames;
                th.breed = go.GetComponent<Breeds.HorseBreed>()?.breed ?? "";
                // Saddles and bridles as the tack room finds them (Backlog.BarnChores.Tack).
                Renderer best = null, second = null;
                int bestVerts = 0, secondVerts = 0;
                var pads = new List<GameObject>();
                foreach (var r in go.GetComponentsInChildren<Renderer>(true))
                {
                    string n = r.gameObject.name;
                    if (n == "Martingale") { th.martingale = r.gameObject; continue; }
                    if (n == "Tack_SaddleEnglish") { th.englishSaddle = r.gameObject; continue; }
                    if (n == "Tack_BridleEnglish") { th.englishBridle = r.gameObject; continue; }
                    if (n == "Tack_BridleEnglishBands") { th.englishBands = r.gameObject; continue; }
                    if (n == "Tack_Halter") { th.halter = r.gameObject; continue; }
                    if (n == "Tack_Blanket") { th.blanket = r.gameObject; continue; }
                    if (n == "Tack_BootsEnglish") { th.boots = r.gameObject; continue; }
                    if (n.StartsWith("Tack_Pad_")) { pads.Add(r.gameObject); continue; }
                    if (n.StartsWith("Tack_")) continue;
                    var mats = r.sharedMaterials;
                    if (mats.Length == 0 || mats.Any(m => m == null || !m.name.ToLowerInvariant().Contains("tack") || m.name.ToLowerInvariant().Contains("shoe") || m.name.ToLowerInvariant().Contains("martingale"))) continue;
                    var smr = r as SkinnedMeshRenderer;
                    var mf = r.GetComponent<MeshFilter>();
                    var mesh = smr != null ? smr.sharedMesh : mf != null ? mf.sharedMesh : null;
                    int v = mesh != null ? mesh.vertexCount : 0;
                    if (v > bestVerts) { second = best; secondVerts = bestVerts; best = r; bestVerts = v; }
                    else if (v > secondVerts) { second = r; secondVerts = v; }
                }
                th.westernSaddle = best != null ? best.gameObject : null;
                th.westernBridle = second != null ? second.gameObject : null;
                th.pads = pads.ToArray();
                try { BuildPack(th, go.transform); }
                catch (System.Exception e) { Debug.LogWarning("[Travelers] pack failed: " + e.Message); }
                // Nothing of the player's horse is left: no needs, no controller, no RanchHorse.
                foreach (var mb in go.GetComponents<MonoBehaviour>())
                    if (!(mb is Travelers.TravelerHorse) && !(mb is Breeds.HorseBreed)) UnityEngine.Object.DestroyImmediate(mb);
                var cc = go.GetComponent<CharacterController>();
                if (cc != null) UnityEngine.Object.DestroyImmediate(cc);
                // A solid body so you cannot walk or ride through the traveler; on Ignore Raycast so its own ground
                // probe does not land on it.
                var box = go.AddComponent<BoxCollider>();
                box.center = new Vector3(0f, 1.15f, 0.1f);
                box.size = new Vector3(0.75f, 1.6f, 2.3f);
                var rb = go.AddComponent<Rigidbody>();
                rb.isKinematic = true;
                rb.useGravity = false;
                go.layer = 2;
                foreach (var an in go.GetComponentsInChildren<Animator>(true)) an.cullingMode = AnimatorCullingMode.CullUpdateTransforms;
                foreach (var smr in go.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.updateWhenOffscreen = false;
                // The two rider figures; TravelerRoads seats one of them and dresses it for each traveler.
                th.riderGirl = Figure(girl, go.transform, "TravelerRider_F");
                th.riderBoy = Figure(boy, go.transform, "TravelerRider_M");
                slots.Add(th);
                go.SetActive(false);
            }
            var roads = travelerRoot.gameObject.AddComponent<Travelers.TravelerRoads>();
            roads.pool = slots.ToArray();
            travelerRoot.gameObject.AddComponent<Travelers.TravelerTalk>();
            Debug.Log($"[Travelers] pool ready: {slots.Count} horses, riders {(girl != null ? "F" : "-")}{(boy != null ? "M" : "-")}");
        }

        static Material packCloth, packRoll, packLeather, packStrap, packBrass;

        /// <summary>A bedroll tied behind the saddle and a pair of leather saddlebags (B790): simple shapes from
        /// Unity's own primitives on the horse's back, switched on and colored for each traveler (TravelerHorse.Pack).</summary>
        static void BuildPack(Travelers.TravelerHorse th, Transform horse)
        {
            if (th.seatPoint == null) return;
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            if (lit == null) return;
            if (packCloth == null)
            {
                packCloth = new Material(lit) { name = "Traveler_PackCloth" };
                packCloth.SetFloat("_Smoothness", 0.05f);
                // Wool with stripe bands near the ends (Tools/travelers/pack_blanket.py), tinted per traveler.
                var wool = UnityEditor.AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Travelers/Art/pack_blanket.png");
                if (wool != null) packCloth.SetTexture("_BaseMap", wool);
                // The same wool with the rolled-up spiral of its layers on both ends (pack_blanket.py --roll).
                packRoll = new Material(packCloth) { name = "Traveler_PackRoll" };
                var rolled = UnityEditor.AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Travelers/Art/pack_roll.png");
                if (rolled != null) packRoll.SetTexture("_BaseMap", rolled);
                packLeather = new Material(lit) { name = "Traveler_PackLeather" };
                packLeather.SetFloat("_Smoothness", 0.28f);
                // Worn grain, scuffs and stitching along the bag's edges (Tools/travelers/pack_leather.py), tinted per traveler.
                var grain = UnityEditor.AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Travelers/Art/pack_leather.png");
                packStrap = new Material(packLeather) { name = "Traveler_PackStrap" };
                packBrass = new Material(lit) { name = "Traveler_PackBrass", color = new Color(0.72f, 0.56f, 0.24f) };
                packBrass.SetFloat("_Metallic", 0.9f);
                packBrass.SetFloat("_Smoothness", 0.55f);
                if (grain != null) packLeather.SetTexture("_BaseMap", grain);
                else Debug.LogWarning("[Travelers] no pack_leather.png; bags stay plain");
            }
            Transform parent = th.back != null ? th.back : (th.model != null ? th.model : horse);
            Vector3 seat = th.seatPoint.position, f = horse.forward, up = horse.up, right = horse.right;
            GameObject Part(PrimitiveType type, string name, Transform under, Vector3 at, Quaternion rot, Vector3 size, Material m)
            {
                var g = GameObject.CreatePrimitive(type);
                g.name = name;
                var col = g.GetComponent<Collider>();
                if (col != null) UnityEngine.Object.DestroyImmediate(col);
                g.transform.SetParent(under, true);
                g.transform.SetPositionAndRotation(at, rot);
                SetWorldScale(g.transform, size);
                g.GetComponent<Renderer>().sharedMaterial = m;
                g.layer = 2;
                return g;
            }
            // Bedroll: a rolled blanket across the horse behind the cantle, with two straps.
            var roll = new GameObject("Traveler_Bedroll");
            roll.transform.SetParent(parent, true);
            Vector3 rollAt = seat - f * 0.34f - up * 0.085f;       // resting on the back, against the cantle
            roll.transform.SetPositionAndRotation(rollAt, horse.rotation);
            Quaternion across = horse.rotation * Quaternion.Euler(0f, 0f, 90f);
            var rollBody = Part(PrimitiveType.Capsule, "Roll", roll.transform, rollAt, across, new Vector3(0.15f, 0.46f, 0.18f), packRoll);   // B2053: as wide as the horse, so the bag hangers tie under its ends   // a little flattened by its own weight and the straps
            Travelers.SoftShapes.Rolled(rollBody);    // flat ends with a soft rim, the coil lying flat on them
            foreach (float side in new[] { -0.16f, 0.16f })
                Part(PrimitiveType.Cylinder, "Strap", roll.transform, rollAt + right * side, across, new Vector3(0.156f, 0.012f, 0.187f), packStrap);
            th.bedroll = roll;
            th.flatBlanket = packCloth;
            CampGear(th, lit);
            // Saddlebags: a pouch each side behind the rider's leg, flap over the top, joined over the back.
            var bags = new GameObject("Traveler_Saddlebags");
            bags.transform.SetParent(parent, true);
            bags.transform.SetPositionAndRotation(seat, horse.rotation);
            foreach (float side in new[] { -1f, 1f })
            {
                // Rounded leather pouches hanging down the flank behind the rider's leg, with a rounded flap over the top.
                Quaternion lean = horse.rotation * Quaternion.Euler(-4f, 0f, -9f * side);
                // Out on the flank where the whole bag shows: at 0.285 the pouch was inside the horse and only the flap and
                // straps stuck out, as a dark U (B1984, build 3708).
                Vector3 at = seat - f * 0.38f + right * (0.335f * side) - up * 0.31f;   // hung from behind the cantle, not down on the thigh
                // A soft leather bag: flat faces with rounded edges, a flap over its top half and two dark buckle straps.
                var pouch = Part(PrimitiveType.Capsule, "Pouch", bags.transform, at, lean, new Vector3(0.1f, 0.15f, 0.27f), packLeather);
                Travelers.SoftShapes.Soften(pouch, 0.42f);      // a filled soft bag, not a box
                var flap = Part(PrimitiveType.Capsule, "Flap", bags.transform, at + up * 0.07f + right * (0.05f * side), lean, new Vector3(0.034f, 0.085f, 0.285f), packLeather);
                Travelers.SoftShapes.Soften(flap, 0.25f);
                foreach (float along in new[] { -0.075f, 0.075f })
                {
                    Part(PrimitiveType.Cube, "Strap", bags.transform, at + up * 0.01f + right * (0.064f * side) + f * along, lean, new Vector3(0.008f, 0.17f, 0.022f), packStrap);
                    // A brass buckle on each strap, just under the flap's edge.
                    // a brass frame round the strap, not a solid block: two bars across it, the strap showing between (B2053)
                    foreach (float bar in new[] { -0.011f, 0.011f })
                        Part(PrimitiveType.Cube, "Buckle", bags.transform, at - up * (0.035f + bar) + right * (0.069f * side) + f * along, lean, new Vector3(0.007f, 0.005f, 0.032f), packBrass);
                    foreach (float bar in new[] { -0.0145f, 0.0145f })
                        Part(PrimitiveType.Cube, "Buckle", bags.transform, at - up * 0.035f + right * (0.069f * side) + f * (along + bar), lean, new Vector3(0.007f, 0.027f, 0.004f), packBrass);
                }
                // Hangers: the bag hangs from the yoke under the bedroll, so two short straps run from the flap up
                // the flank to the roll's end; without them the bag read as stuck on the horse's side (B1984, build 3713).
                // They run from the bag's top edge up and in over the flank to the roll's end and under it, so they are
                // tied to something: in build 3713's side still the rear one stood up behind the roll on its own (B2053).
                foreach (float along in new[] { -0.055f, 0.055f })
                {
                    Vector3 from = at + up * 0.07f + right * (0.02f * side) + f * along;
                    Vector3 to = rollAt + right * (0.2f * side) - up * 0.06f + f * (along * 0.8f);        // up the flank to just under the roll's end
                    Vector3 run = to - from;
                    var hang = Quaternion.LookRotation(f, run.normalized);     // the strap's long side (its y) along the run, its face outward
                    Part(PrimitiveType.Cube, "Strap", bags.transform, (from + to) * 0.5f, hang, new Vector3(0.008f, run.magnitude + 0.02f, 0.026f), packStrap);
                }
                // The gusset: a darker band around the pouch's edge, so the bag reads as stitched leather, not one block.
                var gusset = Part(PrimitiveType.Capsule, "Strap", bags.transform, at - right * (0.012f * side), lean, new Vector3(0.085f, 0.155f, 0.285f), packStrap);
                Travelers.SoftShapes.Soften(gusset, 0.42f);
            }
            th.bags = bags;
            roll.SetActive(false);
            bags.SetActive(false);
        }

        static Material campLook, campCloth, campEarth;

        /// <summary>The evening camp's blanket, pot, mug, firewood and the ground under its fire (B2111).</summary>
        static void CampGear(Travelers.TravelerHorse th, Shader lit)
        {
            const string art = "Assets/Travelers/Art/";
            Material Look(string name, string picture, float smooth)
            {
                var m = new Material(lit) { name = name };
                m.SetFloat("_Smoothness", smooth);
                var t = UnityEditor.AssetDatabase.LoadAssetAtPath<Texture2D>(art + picture);
                if (t != null) m.SetTexture("_BaseMap", t);
                else Debug.LogWarning("[Travelers] camp gear FAIL: no " + picture);
                return m;
            }
            if (campLook == null)
            {
                campLook = Look("Traveler_CampGear", "Camp_Gear_col.jpg", 0.3f);
                campCloth = Look("Traveler_CampBlanket", "Camp_Blanket.png", 0.05f);
                campEarth = Look("Traveler_CampGround", "Camp_Ground.png", 0f);
                campEarth.SetFloat("_Surface", 1f);
                campEarth.SetFloat("_Blend", 0f);
                campEarth.SetFloat("_SrcBlend", (float)UnityEngine.Rendering.BlendMode.SrcAlpha);
                campEarth.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
                campEarth.SetFloat("_ZWrite", 0f);
                campEarth.SetFloat("_SpecularHighlights", 0f);
                campEarth.EnableKeyword("_SPECULARHIGHLIGHTS_OFF");
                campEarth.SetOverrideTag("RenderType", "Transparent");
                campEarth.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
                campEarth.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent - 60;      // under the flames and smoke
            }
            th.campGear = UnityEditor.AssetDatabase.LoadAssetAtPath<GameObject>(art + "Camp_Gear.fbx");
            if (th.campGear == null) Debug.LogWarning("[Travelers] camp gear FAIL: no Camp_Gear.fbx, the flat pad is used");
            th.campGearLook = campLook;
            th.campBlanket = campCloth;
            th.campGround = campEarth;
        }

        static void SetWorldScale(Transform t, Vector3 size)
        {
            t.localScale = Vector3.one;
            Vector3 l = t.lossyScale;
            t.localScale = new Vector3(size.x / Mathf.Max(1e-6f, l.x), size.y / Mathf.Max(1e-6f, l.y), size.z / Mathf.Max(1e-6f, l.z));
        }

        static Transform Figure(GameObject prefab, Transform parent, string name)
        {
            if (prefab == null) return null;
            var rider = (GameObject)PrefabUtility.InstantiatePrefab(prefab);
            rider.name = name;
            // Their own face shapes (copies of the head meshes; the player's rider is not changed).
            try { Travelers.EditorTools.TravelerFaces.Add(rider, name.EndsWith("_F")); }
            catch (System.Exception e) { Debug.LogWarning("[Travelers] faces failed: " + e.Message); }
            rider.transform.SetParent(parent, false);
            foreach (var smr in rider.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.updateWhenOffscreen = false;
            rider.SetActive(false);
            return rider.transform;
        }
    }
}
