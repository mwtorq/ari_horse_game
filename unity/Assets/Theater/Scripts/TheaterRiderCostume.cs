using System.Collections.Generic;
using UnityEngine;

namespace Theater
{
    /// <summary>
    /// What the rider wears for an act at the Grand Theater (show or rehearsal): a fitted show coat in spangled deep
    /// red with gold braid down the lapels and front and gold buttons, and a black silk top hat with a red band edged
    /// in gold. Put on when the act starts and taken off when it ends; nothing is saved, so the player's own look
    /// comes back exactly as it was. One code path for iOS and Android.
    ///
    /// The coat is the rider's own show coat garment (Shirt_Button, chosen through RiderAppearance.Set, which only
    /// changes the figure, never the saved look) with the theater's own texture on a copy of its material
    /// (Tools/theater/make_rider_showcoat.py, from the wardrobe's tailoring masks, so the braid and buttons sit on the
    /// coat's own lapels and closure). The top hat is built in code and hung on the head bone where Headwear fits a
    /// Western hat, so it sits on any rider's head; the rider's hair is pressed under it as under that hat, and their
    /// own hat, if any, is hidden for the act. Undress puts back the materials, the shirt and the hat Headwear shows.
    /// </summary>
    public class TheaterRiderCostume : MonoBehaviour
    {
        const string HatObject = "TheaterTopHat", HeadwearObject = "Headwear";
        static readonly string[] CoatIds = { "navyShowCoat", "blackShowCoat", "hunterShowCoat", "burgundyShowCoat", "charcoalShowCoat" };

        static GameObject dressed;                  // the figure in the costume
        static string shirtWas;
        static readonly List<(Renderer r, Material m)> materialsWas = new List<(Renderer, Material)>();
        static readonly List<Material> made = new List<Material>();
        static GameObject hat;
        static Mesh hatMesh;
        static Material silk, band, gilt;

        GameObject keepHidden;                      // the player's own hat, while the top hat is on

        void LateUpdate()
        {
            // Headwear may put the rider's own hat back (a hair or hat change mid-act): keep it off under the top hat.
            if (keepHidden != null && keepHidden.activeSelf) keepHidden.SetActive(false);
        }

        /// <summary>Puts the show coat and top hat on this rider figure (nothing happens if it already wears them).</summary>
        public static void Dress(GameObject rider)
        {
            if (rider == null) return;
            if (dressed == rider && hat != null) return;
            Undress();
            dressed = rider;
            var app = rider.GetComponent<People.RiderAppearance>();
            if (app != null) DressCoat(rider, app);
            PutHat(rider);
        }

        /// <summary>Takes the costume off again and puts back what the rider wore.</summary>
        public static void Undress()
        {
            if (hat != null) { if (Application.isPlaying) Destroy(hat); else DestroyImmediate(hat); }
            hat = null;
            foreach (var (r, m) in materialsWas) if (r != null) r.sharedMaterial = m;
            materialsWas.Clear();
            foreach (var m in made) if (m != null) { if (Application.isPlaying) Destroy(m); else DestroyImmediate(m); }
            made.Clear();
            var rider = dressed;
            dressed = null;
            if (rider == null) { shirtWas = null; return; }
            var app = rider.GetComponent<People.RiderAppearance>();
            if (app != null && !string.IsNullOrEmpty(shirtWas)) app.Set("shirt", shirtWas);
            shirtWas = null;
            // The hat Headwear shows (as its LateUpdate picks it), with the hair and bun to match.
            string id = Rider.Wardrobe.HatNow();
            var it = Rider.Wardrobe.Find(id);
            string kind = it != null && it.cat == "hat" ? it.icon : "";
            Rider.Headwear.Put(rider, kind, it != null ? it.color : Color.white, Rider.Wardrobe.Trim(it),
                               it != null && it.icon == "helmet" ? 0.16f : 0.08f);
        }

        // ------------------------------------------------------------------ the coat

        static void DressCoat(GameObject rider, People.RiderAppearance app)
        {
            string coat = null;
            var shirts = app.Choices("shirt");
            foreach (var id in CoatIds) if (shirts.Contains(id)) { coat = id; break; }
            if (coat == null)
                foreach (var o in app.options)
                    if (o.category == "shirt" && o.meshes != null && System.Array.IndexOf(o.meshes, "Shirt_Button") >= 0) { coat = o.id; break; }
            if (coat == null) return;
            string[] meshes = null;
            foreach (var o in app.options) if (o.category == "shirt" && o.id == coat) { meshes = o.meshes; break; }
            if (meshes == null) return;
            var renderers = new List<Renderer>();
            foreach (var r in rider.GetComponentsInChildren<Renderer>(true))
                if (System.Array.IndexOf(meshes, r.gameObject.name) >= 0 && !r.gameObject.name.StartsWith("Trim_")) { renderers.Add(r); materialsWas.Add((r, r.sharedMaterial)); }
            shirtWas = app.shirt;
            app.Set("shirt", coat);
            // The costume's braid and gold buttons are in its own texture, so the show coat's sewn-on lapels and dark
            // buttons come off for the act (the next RiderAppearance.Apply puts them back).
            foreach (var r in rider.GetComponentsInChildren<Renderer>(true))
                if (r.gameObject.name.StartsWith("Trim_Coat")) r.gameObject.SetActive(false);
            var tex = Resources.Load<Texture2D>("Theater/rider_showcoat_" + (Rider.Headwear.IsBoy(rider) ? "M" : "F") + "_col");
            if (tex == null) return;
            foreach (var r in renderers)
            {
                var src = r.sharedMaterial;
                if (src == null || !r.gameObject.activeSelf) continue;
                var m = new Material(src) { name = "Theater show coat", hideFlags = HideFlags.DontSave };
                if (m.HasProperty("_BaseMap")) m.SetTexture("_BaseMap", tex);
                if (m.HasProperty("_MainTex")) m.SetTexture("_MainTex", tex);
                if (m.HasProperty("_BaseColor")) m.SetColor("_BaseColor", Color.white);
                if (m.HasProperty("_Color")) m.SetColor("_Color", Color.white);
                // Spangles and braid have a sheen wool doesn't.
                if (m.HasProperty("_Smoothness")) m.SetFloat("_Smoothness", 0.42f);
                if (m.HasProperty("_Glossiness")) m.SetFloat("_Glossiness", 0.42f);
                r.sharedMaterial = m;
                made.Add(m);
            }
        }

        // ------------------------------------------------------------------ the top hat

        static void PutHat(GameObject rider)
        {
            if (!FindHead(rider, out var skin, out int headIndex)) return;
            Transform head = skin.bones[headIndex];
            Matrix4x4 toBone = skin.sharedMesh.bindposes[headIndex];
            // Up and forward in the head bone's bind space, from the figure's own axes.
            Vector3 up = toBone.MultiplyVector(skin.transform.InverseTransformDirection(rider.transform.up)).normalized;
            Vector3 fwd = toBone.MultiplyVector(skin.transform.InverseTransformDirection(rider.transform.forward));
            fwd = Vector3.ProjectOnPlane(fwd, up).normalized;
            if (fwd.sqrMagnitude < 0.5f) fwd = Vector3.Cross(Vector3.right, up).normalized;
            float unit = Mathf.Max(1e-4f, head.lossyScale.x);   // bone units per meter is 1 / unit

            // Where Headwear fits a Western hat (it presses the hair for it and lets a bun down): the crown's foot.
            Rider.Headwear.Put(rider, "western", Color.black, Color.black, 0.08f);
            var western = head.Find(HeadwearObject);
            Vector3 at;
            if (!CrownFoot(western, up, out at)) at = up * (0.115f / unit);
            if (western != null) western.gameObject.SetActive(false);

            Materials(skin.sharedMaterial);
            hat = new GameObject(HatObject);
            hat.layer = skin.gameObject.layer;
            hat.transform.SetParent(head, false);
            hat.transform.localPosition = at - up * (0.004f / unit);
            hat.transform.localRotation = Quaternion.LookRotation(fwd, up);
            hat.transform.localScale = Vector3.one / unit;
            hat.AddComponent<MeshFilter>().sharedMesh = HatMesh();
            var mr = hat.AddComponent<MeshRenderer>();
            mr.sharedMaterials = new[] { silk, band, gilt };
            mr.shadowCastingMode = skin.shadowCastingMode;
            var keep = hat.AddComponent<TheaterRiderCostume>();
            keep.keepHidden = western != null ? western.gameObject : null;
        }

        /// <summary>The middle of the foot of the Western hat's crown, in the head bone's space.</summary>
        static bool CrownFoot(Transform western, Vector3 up, out Vector3 at)
        {
            at = Vector3.zero;
            var mf = western != null ? western.GetComponent<MeshFilter>() : null;
            var mesh = mf != null ? mf.sharedMesh : null;
            if (mesh == null || !mesh.isReadable || mesh.vertexCount < 8) return false;
            var v = mesh.vertices;
            Vector3 c = mesh.bounds.center;
            float maxR = 0f;
            foreach (var p in v) maxR = Mathf.Max(maxR, Vector3.ProjectOnPlane(p - c, up).magnitude);
            if (maxR <= 0f) return false;
            // The crown: the points well inside the brim. Its lowest ring is where the hat meets the head.
            Vector3 sum = Vector3.zero;
            int n = 0;
            float low = float.MaxValue;
            foreach (var p in v)
            {
                if (Vector3.ProjectOnPlane(p - c, up).magnitude > 0.55f * maxR) continue;
                sum += p; n++;
                low = Mathf.Min(low, Vector3.Dot(p, up));
            }
            if (n < 4) return false;
            Vector3 mid = sum / n;
            at = Vector3.ProjectOnPlane(mid, up) + up * low;
            return true;
        }

        static bool FindHead(GameObject rider, out SkinnedMeshRenderer skin, out int headIndex)
        {
            skin = null; headIndex = -1;
            foreach (var smr in rider.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (smr.name.StartsWith("Hair_") || smr.sharedMesh == null) continue;
                var bones = smr.bones;
                for (int i = 0; i < bones.Length; i++)
                    if (bones[i] != null && bones[i].name == "head" && i < smr.sharedMesh.bindposes.Length)
                    { skin = smr; headIndex = i; return true; }
            }
            return false;
        }

        static void Materials(Material template)
        {
            if (silk != null && band != null && gilt != null) return;
            silk = NewMat(template, "Top hat silk", new Color(0.035f, 0.033f, 0.038f), 0.58f, 0f);
            band = NewMat(template, "Top hat band", new Color(0.36f, 0.03f, 0.045f), 0.5f, 0f);
            gilt = NewMat(template, "Top hat gilt", new Color(0.86f, 0.66f, 0.27f), 0.6f, 0.7f);
            // The hats' own felt (Rider/Resources/Headwear), so the silk has a nap at arm's length.
            var col = Resources.Load<Texture2D>("Headwear/felt_col");
            var nor = Resources.Load<Texture2D>("Headwear/felt_n");
            foreach (var m in new[] { silk, band })
            {
                if (col != null) { if (m.HasProperty("_BaseMap")) m.SetTexture("_BaseMap", col); if (m.HasProperty("_MainTex")) m.SetTexture("_MainTex", col); }
                if (nor != null && m.HasProperty("_BumpMap"))
                {
                    m.SetTexture("_BumpMap", nor);
                    if (m.HasProperty("_BumpScale")) m.SetFloat("_BumpScale", 0.6f);
                    m.EnableKeyword("_NORMALMAP");
                }
            }
        }

        /// <summary>A plain Lit material (as TheaterCostume.NewMat and Rider/Headwear.NewMat make them).</summary>
        static Material NewMat(Material template, string name, Color color, float smooth, float metal)
        {
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var m = lit != null ? new Material(lit) : template != null ? new Material(template) : new Material(Shader.Find("Standard"));
            m.name = name;
            m.hideFlags = HideFlags.DontSave;
            foreach (var t in new[] { "_BaseMap", "_MainTex", "_BumpMap", "_MetallicGlossMap", "_SpecGlossMap", "_OcclusionMap",
                                      "_ParallaxMap", "_EmissionMap", "_DetailMask", "_DetailAlbedoMap", "_DetailNormalMap" })
                if (m.HasProperty(t)) m.SetTexture(t, null);
            foreach (var kw in new[] { "_NORMALMAP", "_METALLICSPECGLOSSMAP", "_SPECGLOSSMAP", "_OCCLUSIONMAP", "_PARALLAXMAP",
                                       "_EMISSION", "_DETAIL_MULX2", "_DETAIL_SCALED", "_SMOOTHNESS_TEXTURE_ALBEDO_CHANNEL_A" })
                m.DisableKeyword(kw);
            if (m.HasProperty("_BaseColor")) m.SetColor("_BaseColor", color);
            if (m.HasProperty("_Color")) m.SetColor("_Color", color);
            if (m.HasProperty("_Smoothness")) m.SetFloat("_Smoothness", smooth);
            if (m.HasProperty("_Glossiness")) m.SetFloat("_Glossiness", smooth);
            if (m.HasProperty("_SmoothnessTextureChannel")) m.SetFloat("_SmoothnessTextureChannel", 0f);
            if (m.HasProperty("_Metallic")) m.SetFloat("_Metallic", metal);
            if (m.HasProperty("_EnvironmentReflections")) m.SetFloat("_EnvironmentReflections", metal > 0f ? 1f : 0f);
            if (metal > 0f) m.DisableKeyword("_ENVIRONMENTREFLECTIONS_OFF"); else m.EnableKeyword("_ENVIRONMENTREFLECTIONS_OFF");
            return m;
        }

        // ------------------------------------------------------------------ the hat's mesh

        // Meters. The crown is an oval a little longer than wide, as heads are; the brim curls up at the sides and
        // dips a touch over the brow and the back, as a top hat's does.
        const int Seg = 48;
        const float CrownR = 0.098f, Oval = 0.9f, CrownH = 0.165f, Flare = 0.07f, BrimR = 0.162f, BrimT = 0.0035f;
        const float BandLo = 0.006f, BandHi = 0.042f, Edge = 0.004f;

        static Vector3 Around(float a, float r, float y) => new Vector3(Mathf.Sin(a) * r * Oval, y, Mathf.Cos(a) * r);

        static float CrownAt(float y)
        {
            float t = Mathf.Clamp01(y / CrownH);
            return CrownR * (1f + Flare * t * t - 0.025f * Mathf.Sin(Mathf.PI * t));    // a slight waist, flared to the top
        }

        static float BrimLift(float a, float t)
        {
            float side = Mathf.Sin(a) * Mathf.Sin(a);
            return t * t * (0.026f * side - 0.006f * (1f - side));
        }

        /// <summary>Adds a sheet seen from both sides: rows[i, j] with i around the hat (the last row repeats the
        /// first, for the texture seam) and j along the profile. UVs in meters, for the felt's grain.</summary>
        static void Sheet(List<Vector3> v, List<Vector2> uv, List<int> tris, Vector3[,] rows)
        {
            int ni = rows.GetLength(0), nj = rows.GetLength(1);
            for (int face = 0; face < 2; face++)
            {
                int o = v.Count;
                for (int i = 0; i < ni; i++)
                {
                    float acc = 0f;
                    for (int j = 0; j < nj; j++)
                    {
                        if (j > 0) acc += (rows[i, j] - rows[i, j - 1]).magnitude;
                        v.Add(rows[i, j]);
                        uv.Add(new Vector2(i / (float)(ni - 1) * 2f * Mathf.PI * CrownR * 4f, acc * 4f));
                    }
                }
                for (int i = 0; i + 1 < ni; i++)
                    for (int j = 0; j + 1 < nj; j++)
                    {
                        int a = o + i * nj + j, b = a + 1, c = a + nj + 1, d = a + nj;
                        if (face == 0) { tris.Add(a); tris.Add(b); tris.Add(c); tris.Add(a); tris.Add(c); tris.Add(d); }
                        else { tris.Add(a); tris.Add(c); tris.Add(b); tris.Add(a); tris.Add(d); tris.Add(c); }
                    }
            }
        }

        delegate Vector3 Profile(float a, float t);

        static void Turn(List<Vector3> v, List<Vector2> uv, List<int> tris, int steps, Profile p)
        {
            var rows = new Vector3[Seg + 1, steps + 1];
            for (int i = 0; i <= Seg; i++)
            {
                float a = (i % Seg) * Mathf.PI * 2f / Seg;
                for (int j = 0; j <= steps; j++) rows[i, j] = p(a, j / (float)steps);
            }
            Sheet(v, uv, tris, rows);
        }

        /// <summary>Black silk crown and brim (submesh 0), a red band (1) and its gold edges (2). Origin at the foot of
        /// the crown, +y up, +z toward the rider's face.</summary>
        static Mesh HatMesh()
        {
            if (hatMesh != null) return hatMesh;
            var v = new List<Vector3>();
            var uv = new List<Vector2>();
            var silkT = new List<int>();
            var bandT = new List<int>();
            var giltT = new List<int>();
            // Crown wall, above the band, and its flat top with a soft rolled edge.
            Turn(v, uv, silkT, 14, (a, t) => { float y = Mathf.Lerp(BandHi, CrownH, t); return Around(a, CrownAt(y), y); });
            Turn(v, uv, silkT, 4, (a, t) =>
            {
                float ang = t * Mathf.PI * 0.5f, roll = 0.006f;
                float r = CrownAt(CrownH) - roll + Mathf.Cos(ang) * roll;
                return Around(a, r, CrownH + Mathf.Sin(ang) * roll * 0.6f);
            });
            Turn(v, uv, silkT, 6, (a, t) => Around(a, (CrownAt(CrownH) - 0.006f) * (1f - t), CrownH + 0.0036f));
            // Inside of the crown, a little in from the wall, from the foot up to the top (dark: the lining).
            Turn(v, uv, silkT, 6, (a, t) => { float y = Mathf.Lerp(0f, CrownH, t); return Around(a, CrownAt(y) - 0.003f, y); });
            // The band: red, standing a hair proud of the crown, with gold edges top and bottom.
            const float proud = 0.0015f;
            Turn(v, uv, bandT, 6, (a, t) => { float y = Mathf.Lerp(BandLo + Edge, BandHi - Edge, t); return Around(a, CrownAt(y) + proud, y); });
            Turn(v, uv, giltT, 2, (a, t) => { float y = Mathf.Lerp(BandHi - Edge, BandHi, t); return Around(a, CrownAt(y) + proud * (1.4f - 0.8f * t), y); });
            Turn(v, uv, giltT, 2, (a, t) => { float y = Mathf.Lerp(BandLo, BandLo + Edge, t); return Around(a, CrownAt(y) + proud * (0.6f + 0.8f * t), y); });
            // Below the band, the crown down to the brim.
            Turn(v, uv, silkT, 2, (a, t) => { float y = Mathf.Lerp(0f, BandLo, t); return Around(a, CrownAt(y), y); });
            // The brim: top and underside, joined by a rolled edge.
            const int brimSteps = 10;
            Turn(v, uv, silkT, brimSteps, (a, t) => Around(a, Mathf.Lerp(CrownR, BrimR, t), BrimLift(a, t) + BrimT * 0.5f));
            Turn(v, uv, silkT, brimSteps, (a, t) => Around(a, Mathf.Lerp(CrownR - 0.003f, BrimR, t), BrimLift(a, t) - BrimT * 0.5f));
            Turn(v, uv, silkT, 4, (a, t) =>
            {
                float ang = Mathf.Lerp(-Mathf.PI * 0.5f, Mathf.PI * 0.5f, t);
                return Around(a, BrimR + Mathf.Cos(ang) * 0.003f, BrimLift(a, 1f) + Mathf.Sin(ang) * BrimT * 0.9f);
            });
            var m = new Mesh { name = "Theater top hat", hideFlags = HideFlags.DontSave };
            m.SetVertices(v);
            m.SetUVs(0, uv);
            m.subMeshCount = 3;
            m.SetTriangles(silkT, 0);
            m.SetTriangles(bandT, 1);
            m.SetTriangles(giltT, 2);
            m.RecalculateNormals();
            m.RecalculateTangents();
            m.RecalculateBounds();
            hatMesh = m;
            return m;
        }
    }
}
