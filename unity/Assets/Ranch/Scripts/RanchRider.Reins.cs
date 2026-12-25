using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The reins (B647): the bridle models end at the bit, so the rider's closed hands held nothing. Each rein now
    /// runs from its bit ring, along the outside of the neck, into the rider's fist, and the two join in one loop
    /// (the bight) that hangs over the withers on the right, as a rider carries them. They are drawn as thin
    /// leather strips that follow the head and hands every frame, with a little slack that droops at a halt and
    /// comes up into contact at speed or when the horse stretches its head.
    /// The bit rings are found on the bridle shown (the model's western bridle, the English one or the halter) as
    /// the lowest points of the front of the headpiece on each side, and kept in the head bone's space.
    /// </summary>
    public partial class RanchRider
    {
        Renderer bridle;
        Transform bitBoneL, bitBoneR;
        Vector3 bitLocalL, bitLocalR;
        float reinLength, bridleAt;
        LineRenderer reinL, reinR, bight;
        Material reinMat;
        static readonly Vector3[] reinPts = new Vector3[16];
        const int ReinPts = 16;

        Renderer FindBridle()
        {
            Renderer best = null;
            float bestAhead = float.MinValue;
            Transform h = horse.transform;
            Renderer seatTack = saddle != null ? saddle : FindSaddle();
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
            int li = -1, ri = -1;
            for (int i = 0; i < local.Length; i++)
            {
                Vector3 p = local[i];
                if (p.z < front - 0.14f || Mathf.Abs(p.x) < 0.035f) continue;
                if (p.x < 0f) { if (li < 0 || p.y < local[li].y) li = i; }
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

        LineRenderer MakeRein(string n)
        {
            var go = new GameObject(n);
            go.hideFlags = HideFlags.DontSave;
            go.transform.SetParent(transform, false);
            var lr = go.AddComponent<LineRenderer>();
            lr.useWorldSpace = true;
            lr.alignment = LineAlignment.View;
            lr.numCapVertices = 2;
            lr.numCornerVertices = 1;
            lr.generateLightingData = true;
            lr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            lr.receiveShadows = true;
            lr.widthMultiplier = 0.017f;
            return lr;
        }

        void ReinLook()
        {
            if (bridle == null) return;
            var src = bridle.sharedMaterial;
            if (src == null) return;
            if (reinMat == null)
            {
                reinMat = new Material(src) { name = "Reins", hideFlags = HideFlags.DontSave };
                if (reinMat.HasProperty("_BaseMap")) reinMat.SetTexture("_BaseMap", null);
                if (reinMat.HasProperty("_BumpMap")) reinMat.SetTexture("_BumpMap", null);
                reinMat.DisableKeyword("_NORMALMAP");
                reinMat.mainTexture = null;
                if (reinMat.HasProperty("_Smoothness")) reinMat.SetFloat("_Smoothness", 0.35f);
            }
            // Black for the English bridle, oiled brown for the western one and the halter's lead.
            Color c = bridle.gameObject.name == "Tack_BridleEnglish" ? new Color(0.07f, 0.06f, 0.055f) : new Color(0.25f, 0.15f, 0.085f);
            if (reinMat.HasProperty("_BaseColor")) reinMat.SetColor("_BaseColor", c);
            reinMat.color = c;
            foreach (var lr in new[] { reinL, reinR, bight })
                if (lr != null) lr.sharedMaterial = reinMat;
        }

        void ShowReins(bool on)
        {
            if (reinL != null) reinL.enabled = on;
            if (reinR != null) reinR.enabled = on;
            if (bight != null) bight.enabled = on;
        }

        /// <summary>
        /// Drops the last horse's bit and rein length (B1212): the bit rings were kept from the horse ridden before, so
        /// after changing horses the reins still ran to the first horse's mouth, as if the rider were leading it.
        /// </summary>
        void ForgetReins()
        {
            bridle = null;
            bitBoneL = bitBoneR = null;
            reinLength = 0f;
            if (reinMat != null) Destroy(reinMat);
            reinMat = null;
            bridleAt = 0f;
            ShowReins(false);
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
                if (bridle != was) reinMat = null;
            }
            if (bitBoneL == null) { ShowReins(false); return; }
            if (reinL == null) { reinL = MakeRein("Rein_L"); reinR = MakeRein("Rein_R"); bight = MakeRein("Rein_Bight"); reinMat = null; }
            if (reinMat == null) ReinLook();
            ShowReins(true);

            Transform h = horse.transform;
            // The rein lies in the fist between the knuckles and the heel of the hand.
            Vector3 fistL = Vector3.Lerp(handL.position, middleL.position, 0.6f);
            Vector3 fistR = Vector3.Lerp(handR.position, middleR.position, 0.6f);
            Vector3 bitL = bitBoneL.TransformPoint(bitLocalL), bitR = bitBoneR.TransformPoint(bitLocalR);
            float dL = Vector3.Distance(bitL, fistL), dR = Vector3.Distance(bitR, fistR);
            // The rein's length is set on the first frame: a little slack at a halt (a few centimeters of droop). Faster, the rider shortens up
            // into a light contact; between the two the slack shows as a shallow droop.
            if (reinLength <= 0f) reinLength = Mathf.Max(dL, dR) * 1.012f;
            float pace = Mathf.InverseLerp(horse.gaitSpeeds[1], horse.gaitSpeeds[horse.gaitSpeeds.Length - 1], horse.Speed);
            float length = reinLength * Mathf.Lerp(1f, 0.975f, pace);
            Side(reinL, bitL, fistL, -h.right, length);
            Side(reinR, bitR, fistR, h.right, length);

            // The bight: the joined ends, from one fist to the other, hanging over the withers on the right side.
            Vector3 mid = (fistL + fistR) * 0.5f + h.right * 0.2f - h.up * 0.12f + h.forward * 0.08f;
            Vector3 ctrl = mid * 2f - (fistL + fistR) * 0.5f;
            for (int i = 0; i < ReinPts; i++)
            {
                float t = i / (ReinPts - 1f), u = 1f - t;
                reinPts[i] = u * u * fistL + 2f * u * t * ctrl + t * t * fistR;
            }
            bight.positionCount = ReinPts;
            bight.SetPositions(reinPts);
        }

        /// <summary>One rein: bit to fist, bowed out round the neck (widest a little behind the middle, where the
        /// neck is thickest), with whatever slack the length leaves hanging below the line.</summary>
        void Side(LineRenderer lr, Vector3 bit, Vector3 fist, Vector3 outward, float length)
        {
            Vector3 dir = fist - bit;
            float d = dir.magnitude;
            if (d < 0.05f) return;
            dir /= d;
            Vector3 o = outward - dir * Vector3.Dot(outward, dir);
            if (o.sqrMagnitude < 1e-6f) o = outward;
            o.Normalize();
            Vector3 down = Vector3.down - dir * Vector3.Dot(Vector3.down, dir);
            down = down.sqrMagnitude > 1e-6f ? down.normalized : Vector3.down;
            // Arc length of a shallow sag s over span d is about d + 8 s^2 / (3 d).
            float slack = Mathf.Max(0f, length - d);
            float sag = Mathf.Min(0.12f, Mathf.Sqrt(3f * d * slack / 8f));
            float bow = 0.125f * Mathf.Clamp(d / 1.3f, 0.3f, 1.4f);      // a bigger horse has a wider neck
            for (int i = 0; i < ReinPts; i++)
            {
                float t = i / (ReinPts - 1f);
                float wide = Mathf.Sin(Mathf.PI * Mathf.Pow(t, 1.25f));
                reinPts[i] = bit + dir * (d * t) + o * (bow * wide) + down * (sag * Mathf.Sin(Mathf.PI * t));
            }
            lr.positionCount = ReinPts;
            lr.SetPositions(reinPts);
        }
    }
}
