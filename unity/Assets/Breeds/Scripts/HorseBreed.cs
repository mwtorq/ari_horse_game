using UnityEngine;

namespace Breeds
{
    /// <summary>
    /// Gives a horse its breed's build on top of the shared horse model and its animations: neck and head carriage,
    /// tail carriage and bone lengths, applied after the Animator every frame, plus the body blend shapes (wider,
    /// deeper barrel, thicker neck and legs) that Editor/BreedSetup bakes into a copy of the model's meshes.
    /// Set up by BreedSetup.Apply when the scene is built; the same numbers drive Tools/blender/breed_preview.py.
    /// </summary>
    [DefaultExecutionOrder(-100)]   // before RanchRider and the hoof sounds read the bones in LateUpdate
    public class HorseBreed : MonoBehaviour
    {
        [Tooltip("Breed name, as in Resources/Breeds/breeds.json.")]
        public string breed = "";
        [Tooltip("Pivot whose right axis is the horse's side-to-side axis (the RanchHorse model pivot).")]
        public Transform axis;
        public Transform[] bones = new Transform[0];
        [Tooltip("Degrees about the horse's side axis; negative raises a bone that points forward.")]
        public float[] pitch = new float[0];
        [Tooltip("Uniform scale of the bone and everything below it.")]
        public float[] scale = new float[0];
        [Tooltip("A gaited breed: the second gait is the rack (a fast, smooth four-beat gait) instead of the trot.")]
        public bool rack;
        [Tooltip("The mane and tail of this model, and the cut they wear while the horse is a young foal (Backlog.FoalBuild).")]
        public SkinnedMeshRenderer hairSkin;
        public Mesh foalHair;
        [HideInInspector] public Mesh grownHair;

        /// <summary>A young foal has short upright tufts for a mane and a narrow little tail (B1984); a grown horse its
        /// breed's own hair. Both are cuts of one mesh, so the bones and the breed shapes carry over.</summary>
        public void WearFoalHair(bool foal)
        {
            if (hairSkin == null || foalHair == null) return;
            var now = hairSkin.sharedMesh;
            if (now == null) return;
            if (now != foalHair) grownHair = now;
            var want = foal ? foalHair : grownHair;
            if (want == null || want == now) return;
            int n = Mathf.Min(now.blendShapeCount, want.blendShapeCount);
            var keep = new float[n];
            for (int i = 0; i < n; i++) keep[i] = hairSkin.GetBlendShapeWeight(i);
            hairSkin.sharedMesh = want;
            for (int i = 0; i < n; i++) hairSkin.SetBlendShapeWeight(i, keep[i]);
        }

        /// <summary>True when this horse racks instead of trotting (the rider sits it, no posting).</summary>
        public static bool Racks(Component horse)
        {
            var hb = horse != null ? horse.GetComponent<HorseBreed>() : null;
            return hb != null && hb.rack;
        }

        /// <summary>The name of a gait for this horse: "Rack" in place of "Trot" for a gaited breed.</summary>
        public static string GaitName(Component horse, int gait, string[] names)
        {
            if (names == null || gait < 0 || gait >= names.Length) return "";
            return gait == 2 && Racks(horse) ? "Rack" : names[gait];
        }

        // Kept serialized so that a copy made with Instantiate while the game runs (the horses on show in the sale
        // pens, Economy.RosaPen.MakeDisplay) takes the original's rest scales. Read fresh from the copy's bones,
        // which already carry the breed's scale, the edit was applied twice: a Falabella for sale at the City Horse
        // Market had a head 1.44 x 1.44 its size (user, Dec 24: "falabella stallion body is small, head is gigantic").
        [SerializeField, HideInInspector] Vector3[] restScale;
        Quaternion[] written, before;
        bool[] inherits;

        void Awake()
        {
            written = new Quaternion[bones.Length];
            before = new Quaternion[bones.Length];
            inherits = new bool[bones.Length];
            if (restScale == null || restScale.Length != bones.Length)
            {
                restScale = new Vector3[bones.Length];
                for (int i = 0; i < bones.Length; i++)
                    if (bones[i] != null) restScale[i] = bones[i].localScale;
            }
            // One edit can match a whole chain (BN_Hair_0 matches BN_Hair_00, 01 and 02, each the next one's
            // parent). Scale only the top of each chain: the bones below already grow with it. Scaling each one
            // stacked the scale three times down a mane strand and threw the mane out sideways (user, Dec 23).
            for (int i = 0; i < bones.Length; i++)
            {
                if (bones[i] == null) continue;
                float s = i < scale.Length ? scale[i] : 1f;
                for (int j = 0; j < bones.Length && !inherits[i]; j++)
                    if (j != i && bones[j] != null && (j < scale.Length ? scale[j] : 1f) == s && bones[i].IsChildOf(bones[j])) inherits[i] = true;
            }
        }

        /// <summary>Moves this build part of the way to another breed's (a foal between its parents, B1514): t = 0 keeps
        /// this one, 1 takes the other. The other breed's edits are given bone by bone. Called on a copy before it is
        /// switched on; it writes the new bone scales at once, so whatever measures the copy next sees the blended build.
        /// share gives t bone by bone (B1532: a foal may have one parent's neck and the other's legs).</summary>
        public void Blend(Transform[] others, float[] otherPitch, float[] otherScale, System.Func<Transform, float> share)
        {
            var order = new System.Collections.Generic.List<Transform>();
            var mine = new System.Collections.Generic.Dictionary<Transform, Vector2>();      // x pitch, y scale
            var theirs = new System.Collections.Generic.Dictionary<Transform, Vector2>();
            var rests = new System.Collections.Generic.Dictionary<Transform, Vector3>();
            bool kept = restScale != null && restScale.Length == bones.Length;
            void Take(Transform[] list, float[] ps, float[] ss, System.Collections.Generic.Dictionary<Transform, Vector2> into)
            {
                for (int i = 0; i < list.Length; i++)
                {
                    if (list[i] == null) continue;
                    if (!into.TryGetValue(list[i], out var v)) v = new Vector2(0f, 1f);
                    v.x += i < ps.Length ? ps[i] : 0f;
                    if (i < ss.Length && ss[i] != 1f && ss[i] > 0f) v.y = ss[i];
                    into[list[i]] = v;
                    if (!order.Contains(list[i])) order.Add(list[i]);
                }
            }
            Take(bones, pitch, scale, mine);
            for (int i = 0; i < bones.Length; i++)
                if (bones[i] != null && !rests.ContainsKey(bones[i])) rests[bones[i]] = kept ? restScale[i] : bones[i].localScale;
            Take(others, otherPitch, otherScale, theirs);
            int n = order.Count;
            bones = order.ToArray();
            pitch = new float[n];
            scale = new float[n];
            restScale = new Vector3[n];
            for (int i = 0; i < n; i++)
            {
                var a = mine.TryGetValue(bones[i], out var va) ? va : new Vector2(0f, 1f);
                var b = theirs.TryGetValue(bones[i], out var vb) ? vb : new Vector2(0f, 1f);
                float t = share(bones[i]);
                pitch[i] = Mathf.Lerp(a.x, b.x, t);
                scale[i] = Mathf.Lerp(a.y, b.y, t);
                restScale[i] = rests.TryGetValue(bones[i], out var r) ? r : bones[i].localScale;
            }
            Awake();
            for (int i = 0; i < n; i++) bones[i].localScale = inherits[i] ? restScale[i] : restScale[i] * scale[i];
        }

        /// <summary>Turns this horse into another breed while the game runs (the profile creator's starter, B1313). The
        /// old breed's bone edits are taken off first: the creator stops the clock, and then the Animator may not
        /// write the bones again by itself.</summary>
        public void Become(string name, Transform[] newBones, float[] newPitch, float[] newScale)
        {
            if (before != null && restScale != null && restScale.Length == bones.Length)
                for (int i = bones.Length - 1; i >= 0; i--)
                {
                    if (bones[i] == null) continue;
                    bones[i].localScale = restScale[i];
                    Quaternion q = bones[i].localRotation, w = written[i];
                    if ((i < pitch.Length ? pitch[i] : 0f) != 0f && q.x == w.x && q.y == w.y && q.z == w.z && q.w == w.w) bones[i].localRotation = before[i];
                }
            breed = name;
            bones = newBones;
            pitch = newPitch;
            scale = newScale;
            restScale = null;
            Awake();
        }

        /// <summary>Called last in the frame (Ranch.RanchHoofIK): the pose as every script left it. Next frame,
        /// a bone still in that pose was not rewritten by the Animator, so its pitch is already in place. Taken
        /// only right after this script's own edit, a later script's edit (the neck straightening) looked like a
        /// fresh Animator pose and the pitch was added again every frame: heads wrenched up and twisted.</summary>
        public void NoteFinal()
        {
            if (written == null) return;
            for (int i = 0; i < bones.Length && i < written.Length; i++)
                if (bones[i] != null && (i < pitch.Length ? pitch[i] : 0f) != 0f) written[i] = bones[i].localRotation;
        }

        /// <summary>Applies the breed's bone edits right now. For editor stills, where no frame runs (the
        /// mer-horse still, Dec 23).</summary>
        public void PoseNow()
        {
            if (written == null || written.Length != bones.Length || restScale == null || restScale.Length != bones.Length) Awake();
            LateUpdate();
        }

        void LateUpdate()
        {
            if (axis == null) axis = transform;
            Vector3 side = axis.right;
            for (int i = 0; i < bones.Length; i++)
            {
                var b = bones[i];
                if (b == null) continue;
                float s = i < scale.Length ? scale[i] : 1f;
                if (s != 1f) b.localScale = inherits != null && i < inherits.Length && inherits[i] ? restScale[i] : restScale[i] * s;
                float p = i < pitch.Length ? pitch[i] : 0f;
                if (p == 0f) continue;
                // The Animator rewrites the rotations of animated bones each frame. When it has not (the horse is
                // off screen and culled, or the bone has no curve), the edit from last frame is still in place.
                // Compared exactly: Quaternion == treats rotations under about 0.2 degrees apart as equal.
                Quaternion q = b.localRotation, w = written[i];
                if (q.x == w.x && q.y == w.y && q.z == w.z && q.w == w.w) continue;
                before[i] = q;
                b.rotation = Quaternion.AngleAxis(p, side) * b.rotation;
                written[i] = b.localRotation;
            }
        }
    }
}
