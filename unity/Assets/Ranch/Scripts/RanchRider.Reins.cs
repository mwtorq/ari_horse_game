using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The reins (B647): the bridle models end at the bit, so the rider's closed hands held nothing. Each rein now
    /// runs from its bit ring, along the outside of the neck, into the rider's fist, and the two join in one loop
    /// (the bight) that hangs over the withers on the right, as a rider carries them. They are drawn as one thin
    /// leather mesh in the rider's own space that follows the head and hands every frame, with a little slack that droops at a halt and
    /// comes up into contact at speed or when the horse stretches its head.
    /// The bit rings are found on the bridle shown (the model's western bridle, the English one or the halter) as
    /// the lowest points of the front of the headpiece on each side, and kept in the head bone's space.
    /// With a running martingale on, each rein passes through the martingale's ring on that side of the neck, as it does
    /// on a real one (B1788), and an English rein is ridden in a light, even contact instead of a droop.
    /// They were three LineRenderers with points in the world, and a loop of them hung in the air behind the saddle in turns
    /// and stayed, bright pink, after getting off (B1859). Now they move with the rider whatever happens, the mesh is emptied
    /// when they come off, and their leather is never deleted while the rider is there.
    /// </summary>
    public partial class RanchRider
    {
        Renderer bridle;
        Transform bitBoneL, bitBoneR;
        Vector3 bitLocalL, bitLocalR;
        float reinLength, bridleAt;
        MeshRenderer reinSkin;
        Mesh reinMesh;
        Material reinMat;
        bool reinDressed;
        SkinnedMeshRenderer martingale;
        Transform ringBoneL, ringBoneR;
        Vector3 ringLocalL, ringLocalR;
        static readonly Vector3[] reinPts = new Vector3[16];
        const int ReinPts = 16, ReinSides = 6, ReinRing = ReinPts * ReinSides;
        const float ReinHalfWide = 0.0085f, ReinHalfThick = 0.005f;
        static int[] reinTris;
        readonly Vector3[] reinVerts = new Vector3[ReinRing * 3], reinNormals = new Vector3[ReinRing * 3];

        Renderer FindBridle()
        {
            Renderer best = null;
            float bestAhead = float.MinValue;
            Transform h = horse.transform;
            // In harness the saddle is off, and the biggest tack left is the bridle itself (B1812).
            Renderer seatTack = cart != null ? null : saddle != null ? saddle : FindSaddle();
            foreach (var r in horse.GetComponentsInChildren<SkinnedMeshRenderer>(false))
            {
                if (!r.enabled || r.sharedMesh == null || r == seatTack) continue;
                string n = r.gameObject.name;
                bool named = n == "Tack_BridleEnglish" || n == "Tack_Halter";
                if (!named)
                {
                    if (n.StartsWith("Tack_") || n == "Martingale") continue;
                    var mats = r.sharedMaterials;
                    bool tack = mats.Length > 0;
                    foreach (var m in mats)
                    {
                        string mn = m != null ? m.name.ToLowerInvariant() : "";
                        if (!mn.Contains("tack") || mn.Contains("shoe") || mn.Contains("martingale")) { tack = false; break; }
                    }
                    if (!tack) continue;
                }
                // The headpiece is the tack farthest forward.
                float ahead = Vector3.Dot(r.bounds.center - h.position, h.forward);
                if (ahead > bestAhead) { bestAhead = ahead; best = r; }
            }
            return best;
        }

        void FindBit()
        {
            bitBoneL = bitBoneR = null;
            bridle = FindBridle();
            var smr = bridle as SkinnedMeshRenderer;
            if (smr == null) return;
            Vector3[] world = DrawnPoints(smr, horse.name);
            if (world == null || world.Length == 0) { Debug.Log($"[Ranch] reins on {horse.name}: bridle {bridle.name} not found where drawn"); return; }
            Transform h = horse.transform;
            float front = float.MinValue;
            var local = new Vector3[world.Length];
            for (int i = 0; i < world.Length; i++)
            {
                local[i] = h.InverseTransformPoint(world[i]);
                front = Mathf.Max(front, local[i].z);
            }
            // The bit sits at the corners of the mouth: the lowest part of the front of the bridle, on each side.
            // Left and right are told from the middle of the muzzle, not of the horse: the head hangs a few centimeters to
            // one side in some poses, and then one ring was missed and there were no reins at all (B1812's stills).
            float lo = float.MaxValue, hi = float.MinValue;
            foreach (var p in local) if (p.z >= front - 0.14f) { lo = Mathf.Min(lo, p.x); hi = Mathf.Max(hi, p.x); }
            float mid = (lo + hi) * 0.5f;
            int li = -1, ri = -1;
            for (int i = 0; i < local.Length; i++)
            {
                Vector3 p = local[i];
                if (p.z < front - 0.14f || Mathf.Abs(p.x - mid) < 0.035f) continue;
                if (p.x < mid) { if (li < 0 || p.y < local[li].y) li = i; }
                else if (ri < 0 || p.y < local[ri].y) ri = i;
            }
            if (li < 0 || ri < 0) { Debug.Log($"[Ranch] reins on {horse.name}: no bit rings on {bridle.name}"); return; }
            // Held by the head bone nearest each ring (the build's meshes can't be read for their skin weights).
            // Only bones of the horse ridden, and rings on its own head: a bridle skinned to another horse's bones (a
            // copied horse) or rings found metres away would tie the reins to that other horse (B1212).
            float reach = (world[li] - h.position).magnitude;
            if (reach > 4f) { Debug.Log($"[Ranch] reins on {horse.name}: bit rings {reach:0.0} m away, not on this horse"); return; }
            bitBoneL = HeadBone(smr.bones, world[li], h);
            bitBoneR = HeadBone(smr.bones, world[ri], h);
            if (bitBoneL == null || bitBoneR == null) { bitBoneL = bitBoneR = null; return; }
            bitLocalL = bitBoneL.InverseTransformPoint(world[li]);
            bitLocalR = bitBoneR.InverseTransformPoint(world[ri]);
            reinLength = 0f;
            Debug.Log($"[Ranch] reins on {horse.name}: bridle {bridle.name}, bit rings {local[li]} and {local[ri]} (horse space)");
        }

        /// <summary>The martingale the horse wears, and its two rings, each kept on the bone it is skinned to.</summary>
        void FindRings()
        {
            ringBoneL = ringBoneR = null;
            martingale = null;
            if (cart != null) { FindTerrets(); return; }
            foreach (var r in horse.GetComponentsInChildren<SkinnedMeshRenderer>(false))
                if (r.enabled && r.gameObject.name == "Martingale") { martingale = r; break; }
            var mesh = martingale != null ? martingale.sharedMesh : null;
            if (mesh == null || !mesh.isReadable || mesh.subMeshCount < 2) return;
            Vector3[] world = DrawnPoints(martingale, horse.name);
            if (world == null) return;
            Transform h = horse.transform;
            Vector3 sumL = Vector3.zero, sumR = Vector3.zero;
            int nL = 0, nR = 0, atL = 0, atR = 0;
            foreach (int i in mesh.GetIndices(1))
            {
                if (h.InverseTransformPoint(world[i]).x < 0f) { sumL += world[i]; nL++; atL = i; }
                else { sumR += world[i]; nR++; atR = i; }
            }
            if (nL == 0 || nR == 0) return;
            var weights = mesh.boneWeights;
            var bones = martingale.bones;
            ringBoneL = bones[weights[atL].boneIndex0];
            ringBoneR = bones[weights[atR].boneIndex0];
            if (ringBoneL == null || ringBoneR == null) { ringBoneL = ringBoneR = null; return; }
            ringLocalL = ringBoneL.InverseTransformPoint(sumL / nL);
            ringLocalR = ringBoneR.InverseTransformPoint(sumR / nR);
        }

        /// <summary>In harness the reins run through the two rings on top of the back pad (B1812): its highest points, a hand to
        /// each side of the middle.</summary>
        void FindTerrets()
        {
            foreach (var r in horse.GetComponentsInChildren<SkinnedMeshRenderer>(false))
                if (r.enabled && r.gameObject.name == "Tack_Harness") { martingale = r; break; }
            var world = martingale != null ? DrawnPoints(martingale, horse.name) : null;
            if (world == null || world.Length == 0 || back == null) return;
            Transform h = horse.transform;
            float top = float.MinValue, lo = float.MaxValue, hi = float.MinValue;
            var at = new Vector3[world.Length];
            for (int i = 0; i < world.Length; i++)
            {
                at[i] = h.InverseTransformPoint(world[i]);
                top = Mathf.Max(top, at[i].y);
                lo = Mathf.Min(lo, at[i].x);
                hi = Mathf.Max(hi, at[i].x);
            }
            float mid = (lo + hi) * 0.5f;
            Vector3 sumL = Vector3.zero, sumR = Vector3.zero;
            int nL = 0, nR = 0;
            for (int i = 0; i < at.Length; i++)
            {
                if (at[i].y < top - 0.05f || Mathf.Abs(at[i].x - mid) < 0.03f) continue;
                if (at[i].x < mid) { sumL += world[i]; nL++; } else { sumR += world[i]; nR++; }
            }
            if (nL == 0 || nR == 0) return;
            ringBoneL = ringBoneR = back;
            ringLocalL = back.InverseTransformPoint(sumL / nL);
            ringLocalR = back.InverseTransformPoint(sumR / nR);
        }

        static Transform HeadBone(Transform[] bones, Vector3 at, Transform owner)
        {
            Transform best = null, any = null;
            float bd = float.MaxValue, ad = float.MaxValue;
            foreach (var t in bones)
            {
                if (t == null || !t.IsChildOf(owner)) continue;
                float d = (t.position - at).sqrMagnitude;
                if (d < ad) { ad = d; any = t; }
                if (t.name.IndexOf("head", System.StringComparison.OrdinalIgnoreCase) >= 0 && d < bd) { bd = d; best = t; }
            }
            return best != null ? best : any;
        }

        void MakeReins()
        {
            var go = new GameObject("Reins") { hideFlags = HideFlags.DontSave, layer = gameObject.layer };
            go.transform.SetParent(transform, false);
            reinMesh = new Mesh { name = "Reins", hideFlags = HideFlags.DontSave };
            reinMesh.MarkDynamic();
            go.AddComponent<MeshFilter>().sharedMesh = reinMesh;
            reinSkin = go.AddComponent<MeshRenderer>();
            reinSkin.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            reinSkin.receiveShadows = true;
            reinDressed = false;
            if (reinTris != null) return;
            var tris = new int[3 * (ReinPts - 1) * ReinSides * 6];
            int n = 0;
            for (int strap = 0; strap < 3; strap++)
                for (int i = 0; i < ReinPts - 1; i++)
                    for (int k = 0; k < ReinSides; k++)
                    {
                        int a = strap * ReinRing + i * ReinSides, c = a + ReinSides, k1 = (k + 1) % ReinSides;
                        tris[n++] = a + k; tris[n++] = c + k; tris[n++] = a + k1;
                        tris[n++] = a + k1; tris[n++] = c + k; tris[n++] = c + k1;
                    }
            reinTris = tris;
        }

        /// <summary>Puts one strap (0 left, 1 right, 2 the loop) into the mesh along reinPts, in the rider's own space.</summary>
        void Strap(int strap)
        {
            Transform to = reinSkin.transform;
            // The broad side starts upright and is carried along the strap, so it never twists or flips.
            Vector3 up = horse.transform.up;
            for (int i = 0; i < ReinPts; i++)
            {
                Vector3 along = (reinPts[Mathf.Min(i + 1, ReinPts - 1)] - reinPts[Mathf.Max(i - 1, 0)]).normalized;
                Vector3 u = up - along * Vector3.Dot(up, along);
                if (u.sqrMagnitude < 1e-6f) u = Vector3.Cross(along, Mathf.Abs(along.y) < 0.9f ? Vector3.up : Vector3.right);
                up = u.normalized;
                Vector3 side = Vector3.Cross(up, along);
                for (int k = 0; k < ReinSides; k++)
                {
                    float a = k * 2f * Mathf.PI / ReinSides, c = Mathf.Cos(a), n = Mathf.Sin(a);
                    int v = strap * ReinRing + i * ReinSides + k;
                    reinVerts[v] = to.InverseTransformPoint(reinPts[i] + up * (c * ReinHalfWide) + side * (n * ReinHalfThick));
                    reinNormals[v] = to.InverseTransformDirection((up * (c * ReinHalfThick) + side * (n * ReinHalfWide)).normalized);
                }
            }
        }

        void ReinLook()
        {
            if (bridle == null) return;
            var src = bridle.sharedMaterial;
            if (src == null) return;
            if (reinMat == null) reinMat = new Material(src) { name = "Reins", hideFlags = HideFlags.DontSave };
            else { reinMat.shader = src.shader; reinMat.CopyPropertiesFromMaterial(src); }
            if (reinMat.HasProperty("_BaseMap")) reinMat.SetTexture("_BaseMap", null);
            if (reinMat.HasProperty("_BumpMap")) reinMat.SetTexture("_BumpMap", null);
            reinMat.DisableKeyword("_NORMALMAP");
            reinMat.mainTexture = null;
            if (reinMat.HasProperty("_Smoothness")) reinMat.SetFloat("_Smoothness", 0.35f);
            // Black for the English bridle, oiled brown for the western one and the halter's lead.
            Color c = bridle.gameObject.name == "Tack_BridleEnglish" ? new Color(0.07f, 0.06f, 0.055f) : new Color(0.25f, 0.15f, 0.085f);
            if (reinMat.HasProperty("_BaseColor")) reinMat.SetColor("_BaseColor", c);
            reinMat.color = c;
            reinSkin.sharedMaterial = reinMat;
            reinDressed = true;
        }

        void ShowReins(bool on)
        {
            if (reinSkin == null) return;
            if (reinSkin.enabled != on) reinSkin.enabled = on;
            // Emptied too: whatever switches a horse's or a rider's parts back on finds nothing to draw.
            if (!on && reinMesh != null && reinMesh.vertexCount > 0) reinMesh.Clear();
        }

        /// <summary>
        /// Drops the last horse's bit and rein length (B1212): the bit rings were kept from the horse ridden before, so
        /// after changing horses the reins still ran to the first horse's mouth, as if the rider were leading it.
        /// </summary>
        void ForgetReins()
        {
            bridle = null;
            bitBoneL = bitBoneR = null;
            martingale = null;
            ringBoneL = ringBoneR = null;
            reinLength = 0f;
            reinDressed = false;
            bridleAt = 0f;
            ShowReins(false);
        }

        void OnDestroy()
        {
            if (!Application.isPlaying) return;
            if (reinSkin != null) Destroy(reinSkin.gameObject);
            if (reinMesh != null) Destroy(reinMesh);
            if (reinMat != null) Destroy(reinMat);
        }

        /// <summary>Called after the hands are placed (Hands), so the reins end in the fists drawn this frame.</summary>
        void Reins()
        {
            if (horse == null || handL == null || handR == null || middleL == null || middleR == null) { ShowReins(false); return; }
            bool bridleGone = bridle == null || !bridle.gameObject.activeInHierarchy || !bridle.enabled
                || !bridle.transform.IsChildOf(horse.transform) || (bitBoneL != null && !bitBoneL.IsChildOf(horse.transform));
            if (bridleGone || bitBoneL == null || Time.time > bridleAt || !Application.isPlaying)
            {
                var was = bridle;
                if (bridleGone || bitBoneL == null || !Application.isPlaying) FindBit();
                bridleAt = Time.time + 2f;
                bool ringsGone = martingale == null || !martingale.gameObject.activeInHierarchy || !martingale.transform.IsChildOf(horse.transform);
                if (ringsGone || !Application.isPlaying) FindRings();
                if (bridle != was) reinDressed = false;
            }
            if (bitBoneL == null) { ShowReins(false); return; }
            Transform h = horse.transform;
            // The rein lies in the fist between the knuckles and the heel of the hand.
            Vector3 fistL = Vector3.Lerp(handL.position, middleL.position, 0.6f);
            Vector3 fistR = Vector3.Lerp(handR.position, middleR.position, 0.6f);
            Vector3 bitL = bitBoneL.TransformPoint(bitLocalL), bitR = bitBoneR.TransformPoint(bitLocalR);
            float dL = Vector3.Distance(bitL, fistL), dR = Vector3.Distance(bitR, fistR);
            // Reins only run from a mouth in front of the rider to hands in front of the rider's hips. Anything else is a pose
            // caught half way (getting on or off, a horse just put somewhere else): no reins for that frame.
            if (!InHand(h, fistL, bitL, dL) || !InHand(h, fistR, bitR, dR)) { ShowReins(false); return; }
            if (reinSkin == null) MakeReins();
            if (!reinDressed) ReinLook();
            if (!reinDressed) { ShowReins(false); return; }
            // The rein's length is set on the first frame: a little slack at a halt (a few centimeters of droop). Faster, the rider shortens up
            // into a light contact; between the two the slack shows as a shallow droop.
            if (reinLength <= 0f) reinLength = Mathf.Max(dL, dR) * 1.012f;
            float pace = Mathf.InverseLerp(horse.gaitSpeeds[1], horse.gaitSpeeds[horse.gaitSpeeds.Length - 1], horse.Speed);
            float length = reinLength * Mathf.Lerp(1f, 0.975f, pace);
            float droop = cart != null || bridle != null && bridle.gameObject.name == "Tack_BridleEnglish" ? 0.03f : 0.12f;       // driving reins run level over the horse's back
            Side(0, bitL, fistL, -h.right, length, droop, ringBoneL, ringLocalL);
            Side(1, bitR, fistR, h.right, length, droop, ringBoneR, ringLocalR);

            // The bight: the joined ends, from one fist to the other, hanging over the withers on the right side.
            Vector3 mid = (fistL + fistR) * 0.5f + h.right * 0.2f - h.up * 0.12f + h.forward * 0.08f;
            Vector3 ctrl = mid * 2f - (fistL + fistR) * 0.5f;
            for (int i = 0; i < ReinPts; i++)
            {
                float t = i / (ReinPts - 1f), u = 1f - t;
                reinPts[i] = u * u * fistL + 2f * u * t * ctrl + t * t * fistR;
            }
            Strap(2);
            bool empty = reinMesh.vertexCount == 0;
            reinMesh.SetVertices(reinVerts);
            reinMesh.SetNormals(reinNormals);
            if (empty) reinMesh.SetTriangles(reinTris, 0);
            reinMesh.RecalculateBounds();
            ShowReins(true);
        }

        bool InHand(Transform h, Vector3 fist, Vector3 bit, float d) =>
            d > 0.05f && d < (cart != null ? 8f : 4f) && Vector3.Dot(bit - fist, h.forward) > 0f
            && (fist - pelvis.position).sqrMagnitude < 1.1f * 1.1f && Vector3.Dot(fist - pelvis.position, h.forward) > -0.1f;

        /// <summary>One rein: bit to fist, bowed out round the neck (widest two thirds of the way back, where the
        /// neck is thickest), with whatever slack the length leaves hanging below the line, droop
        /// meters at most, and through the martingale's ring if there is one (ring: its bone, or null).</summary>
        void Side(int strap, Vector3 bit, Vector3 fist, Vector3 outward, float length, float droop, Transform ring, Vector3 ringLocal)
        {
            Vector3 dir = fist - bit;
            float d = dir.magnitude;
            dir /= d;
            Vector3 o = outward - dir * Vector3.Dot(outward, dir);
            if (o.sqrMagnitude < 1e-6f) o = outward;
            o.Normalize();
            Vector3 down = Vector3.down - dir * Vector3.Dot(Vector3.down, dir);
            down = down.sqrMagnitude > 1e-6f ? down.normalized : Vector3.down;
            // Arc length of a shallow sag s over span d is about d + 8 s^2 / (3 d).
            float slack = Mathf.Max(0f, length - d);
            float sag = Mathf.Min(droop, Mathf.Sqrt(3f * d * slack / 8f));
            float bow = 0.125f * Mathf.Clamp(d / 1.3f, 0.3f, 1.4f);      // a bigger horse has a wider neck
            Vector3 Free(float t) => bit + dir * (d * t) + o * (bow * Mathf.Sin(Mathf.PI * Mathf.Pow(t, 1.6f))) + down * (sag * Mathf.Sin(Mathf.PI * t));
            // Through the ring: the whole rein is drawn over to it, most at the ring and not at all at the bit and the hand.
            float at = -1f;
            Vector3 pull = Vector3.zero;
            if (ring != null)
            {
                Vector3 through = ring.TransformPoint(ringLocal);
                at = Vector3.Dot(through - bit, dir) / d;
                if (at > 0.15f && at < 0.85f)
                {
                    at = Mathf.Round(at * (ReinPts - 1f)) / (ReinPts - 1f);          // a point of the line lies in the ring
                    pull = through - Free(at);
                }
                pull *= Mathf.InverseLerp(0.45f, 0.25f, pull.magnitude);            // let go of when the horse reaches down past it
            }
            for (int i = 0; i < ReinPts; i++)
            {
                float t = i / (ReinPts - 1f);
                reinPts[i] = Free(t) + (pull == Vector3.zero ? Vector3.zero : pull * (t < at ? t / at : (1f - t) / (1f - at)));
            }
            Strap(strap);
        }
    }
}
