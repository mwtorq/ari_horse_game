using UnityEngine;

namespace Economy
{
    /// <summary>
    /// The pickaxe in the rider's hands (B1455, user: "Need pickaxe to mine"). While the player stands at a gem vein
    /// or a crystal with a pickaxe in the bag, the rider holds it in the right hand, head down. Mining swings it:
    /// both hands on the handle, raised over the right shoulder and brought down onto the rock twice, then lowered
    /// again. Drawn after the Animator each frame (two-bone reach on both arms), so it works with any walk or idle.
    /// The pickaxe model is Resources/Pickaxe (built by Tools/world/build_pickaxe.py): an ash handle along its local
    /// up, the pick's point along its local forward, origin at the butt. Its wood and steel take the mine's own
    /// timber and iron materials when they are found, so it is lit like the rest of the world.
    /// </summary>
    public class PickSwing : MonoBehaviour
    {
        public const float SwingTime = 1.7f;                // two strokes
        Animator anim;
        Transform armL, foreL, handL, armR, foreR, handR, chest, hips;
        Transform pick;
        bool holding;
        float swingStart = -99f;
        Vector3 target;

        public bool Swinging => Time.time - swingStart < SwingTime;

        /// <summary>Show the pickaxe in the right hand (or put it away).</summary>
        public void Hold(bool on) { holding = on; }

        /// <summary>Two strokes at the rock at world point at.</summary>
        public void Swing(Vector3 at)
        {
            target = at;
            swingStart = Time.time;
        }

        void Find()
        {
            anim = GetComponentInChildren<Animator>();
            if (anim == null) return;
            armL = Bone(HumanBodyBones.LeftUpperArm, "upperarm_l");
            foreL = Bone(HumanBodyBones.LeftLowerArm, "lowerarm_l");
            handL = Bone(HumanBodyBones.LeftHand, "hand_l");
            armR = Bone(HumanBodyBones.RightUpperArm, "upperarm_r");
            foreR = Bone(HumanBodyBones.RightLowerArm, "lowerarm_r");
            handR = Bone(HumanBodyBones.RightHand, "hand_r");
            chest = Bone(HumanBodyBones.Chest, "spine_03") ?? Bone(HumanBodyBones.Spine, "spine_01");
            hips = Bone(HumanBodyBones.Hips, "pelvis");
        }

        Transform Bone(HumanBodyBones id, string name)
        {
            if (anim != null && anim.isHuman)
            {
                var t = anim.GetBoneTransform(id);
                if (t != null) return t;
            }
            foreach (var t in GetComponentsInChildren<Transform>(true))
                if (t.name == name) return t;
            return null;
        }

        void MakePick()
        {
            var prefab = Resources.Load<GameObject>("Pickaxe");
            GameObject go;
            if (prefab != null) go = Instantiate(prefab);
            else
            {
                // no model: a plain handle and head, so mining still shows a pick
                go = new GameObject("Pickaxe");
                var h = GameObject.CreatePrimitive(PrimitiveType.Cube);
                h.transform.SetParent(go.transform, false);
                h.transform.localPosition = new Vector3(0f, 0.45f, 0f);
                h.transform.localScale = new Vector3(0.035f, 0.9f, 0.03f);
                var hd = GameObject.CreatePrimitive(PrimitiveType.Cube);
                hd.transform.SetParent(go.transform, false);
                hd.transform.localPosition = new Vector3(0f, 0.86f, 0f);
                hd.transform.localScale = new Vector3(0.04f, 0.05f, 0.46f);
            }
            go.name = "HeldPickaxe";
            foreach (var c in go.GetComponentsInChildren<Collider>(true))
            {
                if (Application.isPlaying) Destroy(c);
                else DestroyImmediate(c);
            }
            Material wood = null, iron = null;
            foreach (var r in FindObjectsByType<MeshRenderer>(FindObjectsSortMode.None))
            {
                if (wood != null && iron != null) break;
                foreach (var m in r.sharedMaterials)
                {
                    if (m == null) continue;
                    if (wood == null && m.name.StartsWith("t_wood_old")) wood = m;
                    else if (iron == null && m.name.StartsWith("t_iron")) iron = m;
                }
            }
            foreach (var r in go.GetComponentsInChildren<Renderer>(true))
            {
                r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                var ms = r.sharedMaterials;
                for (int i = 0; i < ms.Length; i++)
                {
                    string n = ms[i] != null ? ms[i].name : "";
                    bool steel = n.Contains("steel") || n.Contains("iron") || (prefab == null && r.transform.localScale.z > 0.3f);
                    var want = steel ? iron : wood;
                    ms[i] = want != null ? want : Plain(steel);
                }
                r.sharedMaterials = ms;
            }
            pick = go.transform;
        }

        static Material plainWood, plainSteel;
        static Material Plain(bool steel)
        {
            ref Material m = ref steel ? ref plainSteel : ref plainWood;
            if (m != null) return m;
            var sh = Shader.Find("Universal Render Pipeline/Lit");
            m = new Material(sh != null ? sh : Shader.Find("Sprites/Default"));
            m.color = steel ? new Color(0.24f, 0.24f, 0.25f) : new Color(0.55f, 0.4f, 0.24f);
            if (m.HasProperty("_Metallic")) m.SetFloat("_Metallic", steel ? 0.8f : 0f);
            if (m.HasProperty("_Smoothness")) m.SetFloat("_Smoothness", steel ? 0.45f : 0.2f);
            return m;
        }

        void LateUpdate()
        {
            bool show = holding || Swinging;
            if (!show)
            {
                if (pick != null && pick.gameObject.activeSelf) pick.gameObject.SetActive(false);
                return;
            }
            Apply(Time.time - swingStart, Mathf.Clamp01(Time.deltaTime * 8f));
        }

        /// <summary>For editor stills (RiderShots): pose the figure t seconds into a swing at the rock at, now.</summary>
        public void PoseForStill(Vector3 at, float t)
        {
            target = at;
            Apply(t, 1f);
        }

        /// <summary>Removes the pickaxe model (editor stills).</summary>
        public void PutAway()
        {
            if (pick != null) DestroyImmediate(pick.gameObject);
            pick = null;
        }

        void Apply(float t, float turn)
        {
            if (anim == null || handR == null) Find();
            if (handR == null) return;
            if (pick == null) MakePick();
            if (!pick.gameObject.activeSelf) pick.gameObject.SetActive(true);

            Vector3 up = Vector3.up;
            if (t >= SwingTime)
            {
                // resting: in the right hand by the thigh, head down and forward
                Vector3 fwdR = transform.forward;
                Vector3 dir = (-up * 0.9f + fwdR * 0.45f).normalized;      // butt to head
                Vector3 grip = handR.position;
                pick.SetPositionAndRotation(grip - dir * 0.18f, Quaternion.LookRotation(Vector3.Cross(dir, transform.right), dir));
                return;
            }

            // face the rock while swinging
            Vector3 to = target - transform.position;
            to.y = 0f;
            if (to.sqrMagnitude > 0.01f)
                transform.rotation = Quaternion.Slerp(transform.rotation, Quaternion.LookRotation(to.normalized, up), turn);
            Vector3 fwd = transform.forward, right = transform.right;
            // one stroke: raise (0-0.55), strike (0.55-0.72), hold on the rock (0.72-0.85), lift off (0.85-1)
            float u = (t % (SwingTime / 2f)) / (SwingTime / 2f);
            float a = u < 0.55f ? Mathf.SmoothStep(0f, 1f, u / 0.55f) * -1f
                    : u < 0.72f ? Mathf.Lerp(-1f, 1f, (u - 0.55f) / 0.17f)
                    : u < 0.85f ? 1f : Mathf.Lerp(1f, 0f, Mathf.SmoothStep(0f, 1f, (u - 0.85f) / 0.15f));
            // a = -1 raised over the right shoulder, 0 held across the body, 1 point on the rock
            Vector3 shoulder = (chest != null ? chest.position : transform.position + up * 1.35f) + right * 0.12f;
            Vector3 waist = (hips != null ? hips.position : transform.position + up * 0.95f);
            float ang = a < 0f ? Mathf.Lerp(35f, -35f, -a) : Mathf.Lerp(35f, 118f, a);     // handle from straight up
            Vector3 handle = (Quaternion.AngleAxis(ang, right) * up).normalized;            // butt to head
            Vector3 low = a < 0f ? Vector3.Lerp(waist + fwd * 0.32f + up * 0.12f, shoulder + up * 0.18f - fwd * 0.05f, -a)
                                 : Vector3.Lerp(waist + fwd * 0.32f + up * 0.12f, waist + fwd * 0.34f + up * 0.16f, a);
            Vector3 high = low + handle * 0.3f;
            for (int k = 0; k < 3; k++)                  // a few passes settle the reach where the rig has twist bones
            {
                Reach(armL, foreL, handL, low, -right - up * 0.3f);
                Reach(armR, foreR, handR, high, right - up * 0.3f);
            }
            if (!Application.isPlaying)                  // editor stills: say how close the hands came
                Debug.Log($"[Economy] pick swing t {t:F2}: human {anim.isHuman}, bones {Nm(armL)}/{Nm(foreL)}/{Nm(handL)} {Nm(armR)}/{Nm(foreR)}/{Nm(handR)}, " +
                          $"left hand {(handL != null ? Vector3.Distance(handL.position, low) : -1f):F2} m off, right {Vector3.Distance(handR.position, high):F2} m off, " +
                          $"arm {(armR != null && foreR != null ? Vector3.Distance(armR.position, foreR.position) : -1f):F2}+{(foreR != null ? Vector3.Distance(foreR.position, handR.position) : -1f):F2} m, " +
                          $"shoulder to grip {(armR != null ? Vector3.Distance(armR.position, high) : -1f):F2} m, root scale {transform.lossyScale.x:F2}");
            // the butt end sticks out 7 cm past the low hand
            pick.SetPositionAndRotation(low - handle * 0.07f, Quaternion.LookRotation(Vector3.Cross(right, handle), handle));
        }

        static string Nm(Transform t) => t != null ? t.name : "none";

        /// <summary>Two-bone reach: bends upper and lower so end reaches target, the elbow toward pole.</summary>
        static void Reach(Transform upper, Transform lower, Transform end, Vector3 target, Vector3 pole)
        {
            if (upper == null || lower == null || end == null) return;
            Vector3 s = upper.position;
            float a = Vector3.Distance(s, lower.position), b = Vector3.Distance(lower.position, end.position);
            if (a < 1e-4f || b < 1e-4f) return;
            Vector3 to = target - s;
            float d = Mathf.Clamp(to.magnitude, Mathf.Abs(a - b) + 1e-3f, a + b - 1e-3f);
            Vector3 dir = to.sqrMagnitude > 1e-8f ? to.normalized : upper.forward;
            float cosA = Mathf.Clamp((a * a + d * d - b * b) / (2f * a * d), -1f, 1f);
            Vector3 p = pole - dir * Vector3.Dot(pole, dir);
            if (p.sqrMagnitude < 1e-6f) p = Vector3.Cross(dir, Vector3.right);
            p.Normalize();
            Vector3 mid = s + dir * (cosA * a) + p * (Mathf.Sqrt(1f - cosA * cosA) * a);
            upper.rotation = Quaternion.FromToRotation(lower.position - s, mid - s) * upper.rotation;
            Vector3 tip = s + dir * d;
            lower.rotation = Quaternion.FromToRotation(end.position - lower.position, tip - lower.position) * lower.rotation;
        }

        void OnDestroy()
        {
            if (pick != null) Destroy(pick.gameObject);
        }
    }
}
