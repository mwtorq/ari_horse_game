using UnityEngine;

namespace People
{
    /// <summary>
    /// Calm resting eyes for the Rocketbox background people. Their bind pose holds the upper lids wide open, so in
    /// daylight the white of the eye shows above the iris and they look startled. The heads have no blend shapes;
    /// each upper lid is a face bone ("Bip01 LEyeBlinkTop", "Bip02 ..." on the children) parented to the head, and
    /// this turns it down a few degrees about the eyeball's center every frame after animation, so the lid rests
    /// just over the top of the iris. They blink too, every few seconds (B2509). Added by PeopleBuilder to every Background_* prefab.
    /// The clips key the lid bones every frame (at their bind pose); the offset is applied on top of whatever the
    /// animator wrote, and while the animator is culled and writes nothing it is not applied twice.
    /// </summary>
    [DisallowMultipleComponent]
    public class RestingEyelids : MonoBehaviour
    {
        [Tooltip("Degrees the upper lids turn down about the eyeball's center (about 1.6 mm at the lid edge for 8). Judged in Blender on Male_Adult_02, 05, 08, 13, Female_Adult_04 and both children: 6-8 is relaxed, 11 starts to look heavy.")]
        [Range(0f, 20f)] public float lower = 8f;
        [Tooltip("Nothing is done beyond this distance from the main camera: the lids are too small to see.")]
        public float activeDistance = 30f;
        const float Shut = 46f, BlinkSeconds = 0.18f;          // degrees that close the eye (Blender, four children and four grown-ups)

        class Lid
        {
            public Transform lid, eye;
            public Vector3 basePos, setPos;
            public Quaternion baseRot, setRot;
            public bool applied;
        }

        Lid[] lids;
        Transform lEye, rEye;
        float side = 1f;
        float untilBlink, blink;

        void Start()
        {
            Init();
            untilBlink = Random.Range(0f, 5f);
            if (SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200) activeDistance = Mathf.Min(activeDistance, 15f);      // the 9th gen iPad (B2042)
        }

        /// <summary>Lowers the lids once now, at any distance (editor stills: PeopleShots poses people without the
        /// player loop, so LateUpdate never runs). Call after posing the animator.</summary>
        public void ApplyNow()
        {
            Init();
            Lower();
        }

        void Init()
        {
            if (lids != null) return;
            Transform lTop = null, rTop = null;
            foreach (var t in GetComponentsInChildren<Transform>(true))
            {
                string n = t.name;
                if (n.EndsWith(" LEyeBlinkTop")) lTop = t;
                else if (n.EndsWith(" REyeBlinkTop")) rTop = t;
                else if (n.EndsWith(" LEye")) lEye = t;
                else if (n.EndsWith(" REye")) rEye = t;
            }
            if (lTop == null || rTop == null || lEye == null || rEye == null) { lids = new Lid[0]; enabled = false; return; }
            lids = new[] { new Lid { lid = lTop, eye = lEye }, new Lid { lid = rTop, eye = rEye } };
            // The turn axis runs to the person's right (they face +Z), whichever way the importer mirrored the rig:
            // a positive turn about the right axis tips a forward-pointing lid down.
            side = Vector3.Dot(rEye.position - lEye.position, transform.right) >= 0f ? 1f : -1f;
        }

        void LateUpdate()
        {
            if (lids == null || lids.Length == 0 || lower <= 0f) return;
            var cam = Camera.main;
            if (cam != null)
            {
                Vector3 to = transform.position - cam.transform.position;
                float d = to.sqrMagnitude;
                if (d > activeDistance * activeDistance || d > 9f && Vector3.Dot(to, cam.transform.forward) < 0f) return;       // too far off, or behind the camera
            }
            untilBlink -= Time.deltaTime;
            float into = -untilBlink / BlinkSeconds;                       // 0 as the lids start down, 1 when they are open again
            if (into >= 1f) { untilBlink = Random.value < 0.15f ? 0.12f : Random.Range(2f, 6.5f); into = 0f; }      // now and then twice in a row
            blink = into <= 0f ? 0f : into < 0.35f ? into / 0.35f : (1f - into) / 0.65f;                           // quick to shut, slower to open
            Lower();
        }

        void Lower()
        {
            if (lids.Length == 0 || lower <= 0f) return;
            var axis = (rEye.position - lEye.position) * side;
            if (axis.sqrMagnitude < 1e-8f) return;
            var turn = Quaternion.AngleAxis(Mathf.Lerp(lower, Shut, blink), axis.normalized);
            foreach (var l in lids)
            {
                var t = l.lid;
                // Still holding what was set last frame: the animator did not write this frame, so keep the old base.
                bool untouched = l.applied && t.localPosition == l.setPos && t.localRotation == l.setRot;
                if (!untouched) { l.basePos = t.localPosition; l.baseRot = t.localRotation; }
                var parent = t.parent;
                Vector3 pos = parent != null ? parent.TransformPoint(l.basePos) : l.basePos;
                Quaternion rot = parent != null ? parent.rotation * l.baseRot : l.baseRot;
                Vector3 pivot = l.eye.position;
                t.SetPositionAndRotation(pivot + turn * (pos - pivot), turn * rot);
                l.setPos = t.localPosition; l.setRot = t.localRotation; l.applied = true;
            }
        }
    }
}
