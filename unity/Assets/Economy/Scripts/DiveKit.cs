using UnityEngine;

namespace Economy
{
    /// <summary>
    /// The scuba set on the rider's own body (B1524): mask and regulator, air tank with its harness and weight belt, and
    /// fins. Tools/blender/build_divekit.py fitted the parts to each rider in the rider's rest coordinates; here four
    /// bones tie those coordinates to the imported model, as Rider.Headwear does for hats, and each part hangs on its bone
    /// in its bind pose, so it follows every stroke. The hose from tank to regulator is drawn afresh each frame, because
    /// the head turns and the back does not. A plain class that DiveGear and the build's stills both use.
    /// </summary>
    public sealed class DiveKit
    {
        /// <summary>Where four bones rest and where the hose starts and ends, printed by build_divekit.py.</summary>
        class Fit { public Vector3 pelvis, head, armL, armR, tankPort, maskPort; }
        static readonly Fit Girl = new Fit
        {
            pelvis = new Vector3(0f, 0.9702f, 0.0177f), head = new Vector3(0f, 1.602f, 0.0377f),
            armL = new Vector3(-0.1581f, 1.3878f, 0.0196f), armR = new Vector3(0.1581f, 1.3878f, 0.0196f),
            tankPort = new Vector3(0.030f, 1.401f, -0.1383f), maskPort = new Vector3(0.036f, 1.5475f, 0.1613f),
        };
        static readonly Fit Boy = new Fit
        {
            pelvis = new Vector3(0f, 1.0272f, 0.0071f), head = new Vector3(0f, 1.6856f, 0.0475f),
            armL = new Vector3(-0.2112f, 1.4754f, 0.0208f), armR = new Vector3(0.2112f, 1.4754f, 0.0208f),
            tankPort = new Vector3(0.030f, 1.501f, -0.1626f), maskPort = new Vector3(0.036f, 1.6398f, 0.1806f),
        };
        static readonly string[] Parts = { "Mask", "Tank", "FinL", "FinR" }, Bones = { "head", "spine_03", "foot_l", "foot_r" };
        const int HosePoints = 18;

        Transform fig;
        Fit fit;
        readonly Transform[] parts = new Transform[4];
        LineRenderer hose;
        Renderer hat;
        People.RiderAppearance clothes;
        string shirt, pants;
        readonly System.Collections.Generic.List<(Renderer r, Material m)> dry = new System.Collections.Generic.List<(Renderer, Material)>();
        Transform armL, armR, foreL, foreR, handL, handR, calfL, calfR, footL, footR;
        bool missing;

        public bool On => fig != null && parts[0] != null;
        public Transform Head => On ? parts[0].parent : null;
        /// <summary>The regulator, where the bubbles come out.</summary>
        public Vector3 Mouth => parts[0].TransformPoint(fit.maskPort - new Vector3(fit.maskPort.x, 0.03f, 0f));
        public Vector3 Side => parts[0].right;

        /// <summary>Puts the set on this figure. False when it can't be worn (the reason is logged once).</summary>
        public bool Wear(Transform figure)
        {
            if (figure == null || missing) return false;
            if (fig == figure && parts[0] != null) return true;
            Off();
            bool boy = Rider.Headwear.IsBoy(figure.gameObject);
            var model = Resources.Load<GameObject>("Dive/DiveKit" + (boy ? "M" : "F"));
            var skin = Skin(figure);
            if (model == null || skin == null)
            {
                missing = true;
                Debug.LogWarning("[Economy] scuba set not shown on the rider: " + (model == null ? "no model" : "no body with the bones it needs"));
                return false;
            }
            fig = figure;
            fit = boy ? Boy : Girl;
            var bind = skin.sharedMesh.bindposes;
            Vector3 Rest(string bone) => bind[Index(skin, bone)].inverse.GetColumn(3);
            Vector3 gPelvis = Rest("pelvis"), gHead = Rest("head");
            Quaternion turn = Frame(gHead - gPelvis, Rest("upperarm_r") - Rest("upperarm_l")) * Quaternion.Inverse(Frame(fit.head - fit.pelvis, fit.armR - fit.armL));
            float scale = (gHead - gPelvis).magnitude / (fit.head - fit.pelvis).magnitude;
            Matrix4x4 toMesh = Matrix4x4.TRS(gHead - turn * fit.head * scale, turn, Vector3.one * scale);
            for (int i = 0; i < Parts.Length; i++)
            {
                int b = Index(skin, Bones[i]);
                Matrix4x4 m = bind[b] * toMesh;
                var hold = new GameObject("Dive " + Parts[i]).transform;
                hold.SetParent(skin.bones[b], false);
                hold.localPosition = m.GetColumn(3);
                hold.localRotation = m.rotation;
                hold.localScale = m.lossyScale;
                parts[i] = hold;
                foreach (Transform t in model.transform)
                {
                    if (t.name != Parts[i]) continue;
                    var go = Object.Instantiate(t.gameObject, hold, false);
                    go.name = Parts[i];
                    foreach (var r in go.GetComponentsInChildren<Renderer>(true)) r.gameObject.layer = skin.gameObject.layer;
                }
            }
            var h = new GameObject("Dive hose");
            h.layer = skin.gameObject.layer;
            h.transform.SetParent(parts[1], false);
            hose = h.AddComponent<LineRenderer>();
            hose.useWorldSpace = true;
            hose.positionCount = HosePoints;
            hose.widthMultiplier = 0.017f;
            hose.numCapVertices = 2;
            hose.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            foreach (var r in parts[0].GetComponentsInChildren<Renderer>(true))
                foreach (var mat in r.sharedMaterials) if (mat != null && mat.name.StartsWith("kit_rubber")) hose.sharedMaterial = mat;
            // No riding helmet under a dive mask.
            var worn = parts[0].parent.Find("Headwear");
            hat = worn != null ? worn.GetComponent<Renderer>() : null;
            if (hat != null) hat.enabled = false;
            Suit(figure);
            armL = Bone(skin, "upperarm_l"); armR = Bone(skin, "upperarm_r"); foreL = Bone(skin, "lowerarm_l"); foreR = Bone(skin, "lowerarm_r");
            handL = Bone(skin, "hand_l"); handR = Bone(skin, "hand_r"); calfL = Bone(skin, "calf_l"); calfR = Bone(skin, "calf_r");
            footL = Bone(skin, "foot_l"); footR = Bone(skin, "foot_r");
            return true;
        }

        public void Off()
        {
            for (int i = 0; i < parts.Length; i++)
            {
                if (parts[i] != null) Remove(parts[i].gameObject);
                parts[i] = null;
            }
            if (hat != null) hat.enabled = true;
            foreach (var d in dry) if (d.r != null) d.r.sharedMaterial = d.m;
            dry.Clear();
            if (clothes != null)
            {
                clothes.shirt = shirt;
                clothes.pants = pants;
                clothes.Apply();
            }
            clothes = null;
            hat = null;
            hose = null;
            fig = null;
        }

        /// <summary>A wetsuit in place of the clothes: the two closest-fitting ones, in neoprene. The picks in the closet
        /// are not touched, and Off puts the clothes back.</summary>
        void Suit(Transform figure)
        {
            clothes = figure.GetComponentInChildren<People.RiderAppearance>(true);
            Material neoprene = null;
            foreach (var r in parts[1].GetComponentsInChildren<Renderer>(true))
                foreach (var m in r.sharedMaterials)
                    if (m != null && m.name.StartsWith("kit_suit")) neoprene = m;
            if (clothes == null || neoprene == null || !clothes.Choices("shirt").Contains("horseSweater") || !clothes.Choices("pants").Contains("englishJods")) { clothes = null; return; }
            shirt = clothes.shirt;
            pants = clothes.pants;
            clothes.shirt = "horseSweater";
            clothes.pants = "englishJods";
            clothes.Apply();
            foreach (var r in figure.GetComponentsInChildren<Renderer>(true))
            {
                string n = r.gameObject.name;
                if (n != "Shirt_Sweater" && n != "Pants_Jods" && n != "Print_Sweater") continue;
                dry.Add((r, r.sharedMaterial));
                r.sharedMaterial = neoprene;
            }
        }

        static void Remove(GameObject go)
        {
            if (Application.isPlaying) Object.Destroy(go); else Object.DestroyImmediate(go);
        }

        /// <summary>After the figure is posed for this frame: a diver swims with the fins, hands folded in front and toes
        /// pointed (by weight tuck, 0 leaves the arms to the swimmer), and the hose follows the head.</summary>
        public void Step(float tuck)
        {
            if (!On) return;
            Vector3 right = parts[1].right, up = parts[1].up, front = parts[1].forward;
            if (tuck > 0.001f && armL != null && foreL != null && handL != null && armR != null && foreR != null && handR != null)
            {
                Fold(armL, foreL, handL, -right, up, front, tuck);
                Fold(armR, foreR, handR, right, up, front, tuck);
            }
            Point(calfL, footL, parts[2]);
            Point(calfR, footR, parts[3]);
            Vector3 a = parts[1].TransformPoint(fit.tankPort), d = parts[0].TransformPoint(fit.maskPort);
            float s = parts[1].lossyScale.x;
            Vector3 b = a + (right * 0.15f + up * 0.08f) * s, c = d + (parts[0].right * 0.15f - parts[0].up * 0.05f) * s;
            for (int i = 0; i < HosePoints; i++)
            {
                float t = i / (HosePoints - 1f), k = 1f - t;
                hose.SetPosition(i, a * (k * k * k) + b * (3f * k * k * t) + c * (3f * k * t * t) + d * (t * t * t));
            }
        }

        static void Fold(Transform arm, Transform fore, Transform hand, Vector3 outward, Vector3 up, Vector3 front, float w)
        {
            Aim(arm, fore.position, (-up * 0.80f + front * 0.42f + outward * 0.34f).normalized, w);
            Aim(fore, hand.position, (front * 0.50f - outward * 0.72f - up * 0.30f).normalized, w);
        }

        /// <summary>A fin trails nearly in line with the shin.</summary>
        static void Point(Transform calf, Transform foot, Transform fin)
        {
            if (calf == null || foot == null) return;
            Vector3 shin = (foot.position - calf.position).normalized;
            Aim(foot, foot.position + fin.forward, Vector3.Slerp(fin.forward, shin, 0.82f), 1f);
        }

        static void Aim(Transform bone, Vector3 child, Vector3 dir, float w)
        {
            Vector3 now = child - bone.position;
            if (now.sqrMagnitude < 1e-8f || dir.sqrMagnitude < 1e-8f) return;
            bone.rotation = Quaternion.Slerp(Quaternion.identity, Quaternion.FromToRotation(now, dir), w) * bone.rotation;
        }

        static Quaternion Frame(Vector3 up, Vector3 right) => Quaternion.LookRotation(Vector3.Cross(right, up), up);

        static SkinnedMeshRenderer Skin(Transform figure)
        {
            foreach (var s in figure.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (s.sharedMesh == null || s.sharedMesh.bindposes.Length != s.bones.Length) continue;
                bool all = Index(s, "pelvis") >= 0 && Index(s, "upperarm_l") >= 0 && Index(s, "upperarm_r") >= 0;
                foreach (var b in Bones) all &= Index(s, b) >= 0;
                if (all) return s;
            }
            return null;
        }

        static int Index(SkinnedMeshRenderer s, string bone)
        {
            var bones = s.bones;
            for (int i = 0; i < bones.Length; i++) if (bones[i] != null && bones[i].name == bone) return i;
            return -1;
        }

        static Transform Bone(SkinnedMeshRenderer s, string bone)
        {
            int i = Index(s, bone);
            return i >= 0 ? s.bones[i] : null;
        }
    }
}
