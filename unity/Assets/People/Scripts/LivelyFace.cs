using UnityEngine;

namespace People
{
    /// <summary>
    /// A living face for the Rocketbox background people (B2509). Their heads have no face shapes and the clips leave the
    /// mouth alone, so everyone wore the same stern stare: children on the swings, friends at a cafe table, a crowd. The
    /// heads do have face bones (mouth corners, cheeks, lips, lower lids, jaw); this moves them a few millimeters after
    /// animation. Everyone has a small resting smile of their own; whoever talks moves their mouth, whoever listens smiles;
    /// other scripts set <see cref="smile"/> and <see cref="laugh"/> for the rest. The moves were set by eye in Blender on all four children and four
    /// grown-ups. Added by PeopleBuilder to every Background_* prefab; the blink is in <see cref="RestingEyelids"/>.
    /// </summary>
    [DisallowMultipleComponent]
    public class LivelyFace : MonoBehaviour
    {
        [Tooltip("0 stern, 1 a broad smile with the mouth closed. Below 0: this person's own resting smile.")]
        [Range(-1f, 1f)] public float smile = -1f;
        [Tooltip("0 mouth closed, 1 a laugh with the mouth open.")]
        [Range(0f, 1f)] public float laugh;
        [Tooltip("Nothing is done beyond this distance from the main camera: the mouth is too small to see.")]
        public float activeDistance = 25f;

        static readonly int TalkingId = Animator.StringToHash("Talking"), TalkVarId = Animator.StringToHash("TalkVar");

        // Moves in centimeters on a child's face with eyes 4.8 cm apart (out to the side, forward, up): smile, then laugh.
        static readonly (string bone, Vector3 smile, Vector3 laugh)[] Moves =
        {
            ("MouthCorner", new Vector3(0.55f, -0.35f, 0.75f), new Vector3(0.70f, -0.45f, 0.95f)),
            ("Cheek", new Vector3(0.15f, 0.25f, 0.45f), new Vector3(0.20f, 0.35f, 0.65f)),
            ("Caninus", new Vector3(0.20f, -0.05f, 0.25f), new Vector3(0.25f, -0.05f, 0.40f)),
            ("Upperlip", Vector3.zero, new Vector3(0.05f, 0f, 0.25f)),
            ("EyeBlinkBottom", new Vector3(0f, 0f, 0.12f), new Vector3(0f, 0f, 0.20f)),
        };
        const float EyesApart = 4.8f, JawOpen = 4.5f;          // degrees the jaw drops in a laugh
        static readonly Vector3 MiddleLip = new Vector3(0f, 0f, 0.22f);

        struct Part
        {
            public Transform bone;
            public Vector3 smile, laugh;                        // in the head bone's own space
            public Vector3 basePos, setPos;
        }

        Part[] parts;
        Transform jaw;
        Vector3 jawAxis;
        Quaternion jawBase, jawSet;
        bool applied;
        Animator anim;
        bool canTalk, canTalkVar;
        float own, seed, s, l, j;

        void Start()
        {
            Init();
            if (SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200) activeDistance = Mathf.Min(activeDistance, 12f);      // the 9th gen iPad (B2042)
        }

        void Init()
        {
            if (parts != null) return;
            parts = new Part[0];
            anim = GetComponentInChildren<Animator>();
            if (anim != null && anim.runtimeAnimatorController != null)
                foreach (var p in anim.parameters) { canTalk |= p.nameHash == TalkingId; canTalkVar |= p.nameHash == TalkVarId; }
            // Some people look merrier at rest than others, and each always the same.
            uint h = 2166136261u;
            foreach (char c in name) h = (h ^ c) * 16777619u;
            own = 0.10f + 0.30f * ((h >> 8) % 1000u / 999f);
            seed = h % 977u;
            var found = new System.Collections.Generic.Dictionary<string, Transform>();
            foreach (var t in GetComponentsInChildren<Transform>(true))
            {
                int space = t.name.LastIndexOf(' ');
                if (space > 0 && t.name.StartsWith("Bip")) found[t.name.Substring(space + 1)] = t;
            }
            if (!found.TryGetValue("Head", out var head) || !found.TryGetValue("LEye", out var lEye) || !found.TryGetValue("REye", out var rEye)
                || !found.TryGetValue("MUpperLip", out var lip) || !found.TryGetValue("MNose", out var nose)) { enabled = false; return; }
            // The face's own directions in the head bone's space, from where the eyes, lip and nose are. The line from the lip up to
            // the eyes leans back 27 degrees.
            Vector3 le = head.InverseTransformPoint(lEye.position), re = head.InverseTransformPoint(rEye.position), eyes = (le + re) * 0.5f;
            Vector3 left = (le - re).normalized, rise = eyes - head.InverseTransformPoint(lip.position);
            rise = (rise - left * Vector3.Dot(rise, left)).normalized;
            Vector3 ahead = Vector3.Cross(left, rise);
            if (Vector3.Dot(ahead, head.InverseTransformPoint(nose.position) - eyes) < 0f) ahead = -ahead;
            Vector3 up = rise * 0.894f + ahead * 0.447f, forward = ahead * 0.894f - rise * 0.447f;
            float cm = (le - re).magnitude / EyesApart;
            var list = new System.Collections.Generic.List<Part>();
            void Add(string bone, Vector3 a, Vector3 b, float side)
            {
                if (!found.TryGetValue(bone, out var t) || t.parent != head) return;
                Vector3 In(Vector3 v) => (left * (v.x * side) + forward * v.y + up * v.z) * cm;
                list.Add(new Part { bone = t, smile = In(a), laugh = In(b), basePos = t.localPosition });
            }
            foreach (var m in Moves) { Add("L" + m.bone, m.smile, m.laugh, 1f); Add("R" + m.bone, m.smile, m.laugh, -1f); }
            Add("MUpperLip", Vector3.zero, MiddleLip, 0f);
            parts = list.ToArray();
            if (found.TryGetValue("MJaw", out jaw) && jaw.parent == head) { jawAxis = Vector3.Cross(forward, -up).normalized; jawBase = jaw.localRotation; }
            else jaw = null;
        }

        /// <summary>Sets the face once now, at any distance (editor stills have no player loop). Call after posing the animator.</summary>
        public void ApplyNow()
        {
            Init();
            Want(seed, out s, out l, out j);
            Move();
        }

        void Want(float t, out float smiling, out float laughing, out float talking)
        {
            smiling = smile >= 0f ? smile : own;
            laughing = laugh;
            talking = 0f;
            if (!canTalk || !anim.isActiveAndEnabled || !anim.GetBool(TalkingId)) return;
            float slow = Mathf.PerlinNoise(t * 0.45f, seed);
            if (canTalkVar && anim.GetInteger(TalkVarId) == 1) { smiling = Mathf.Max(smiling, 0.35f + 0.5f * slow); return; }     // the one who listens
            // Syllables, about five a second, with pauses between the sentences.
            talking = Mathf.Abs(Mathf.Sin(t * 15f + 2.5f * Mathf.PerlinNoise(t * 2.1f, seed + 7f))) * Mathf.SmoothStep(0f, 1f, (Mathf.PerlinNoise(t * 0.9f, seed + 3f) - 0.3f) * 5f);
            smiling = Mathf.Max(smiling * 0.7f, 0.5f * slow);
        }

        void LateUpdate()
        {
            if (parts == null || parts.Length == 0) return;
            var cam = Camera.main;
            if (cam != null)
            {
                Vector3 to = transform.position - cam.transform.position;
                float d = to.sqrMagnitude;
                if (d > activeDistance * activeDistance || d > 9f && Vector3.Dot(to, cam.transform.forward) < 0f) return;       // too far off, or behind the camera
            }
            Want(Time.time + seed, out float ws, out float wl, out float wj);
            s = Mathf.MoveTowards(s, ws, 1.6f * Time.deltaTime);
            l = Mathf.MoveTowards(l, wl, 3.5f * Time.deltaTime);
            j = Mathf.MoveTowards(j, wj, 14f * Time.deltaTime);
            Move();
        }

        void Move()
        {
            for (int i = 0; i < parts.Length; i++)
            {
                var b = parts[i].bone;
                // Still holding what was set last frame: the animator did not write this frame, so keep the old base.
                if (!applied || b.localPosition != parts[i].setPos) parts[i].basePos = b.localPosition;
                b.localPosition = parts[i].basePos + Vector3.LerpUnclamped(parts[i].smile * s, parts[i].laugh, l);
                parts[i].setPos = b.localPosition;
            }
            if (jaw != null)
            {
                if (!applied || jaw.localRotation != jawSet) jawBase = jaw.localRotation;
                jaw.localRotation = Quaternion.AngleAxis(Mathf.Max(JawOpen * l, 2.6f * j), jawAxis) * jawBase;
                jawSet = jaw.localRotation;
            }
            applied = true;
        }
    }
}
