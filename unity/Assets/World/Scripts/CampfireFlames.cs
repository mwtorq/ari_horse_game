using UnityEngine;

namespace World
{
    /// <summary>
    /// Makes a campfire's flames move (B1101): each of the model's flame tongues (objects "Flame0".."Flame4", pivot at
    /// the root) stretches, narrows and leans on its own, quickly and unevenly, like a real fire. WorldTown adds this
    /// to the Campfire prop, so your own camp, the travelers' camps and the fires out in the world all get it.
    /// It also lets a soft trail of smoke rise (flat cards "Smoke0".."Smoke5" with a fuzzy puff texture, turned to face
    /// the camera and faded as they climb) and flings up sparks ("Spark0".."Spark7"). Only transforms and one color per
    /// smoke card change, so it costs next to nothing on phones and tablets.
    /// </summary>
    public class CampfireFlames : MonoBehaviour
    {
        Transform[] tongues;
        Vector3[] baseScale;
        Quaternion[] baseRot;
        float seed;

        void Start() => Find();

        /// <summary>Editor stills: the fire as the player sees it, with the smoke turned to this camera (nothing runs there).</summary>
        public void PoseFor(Camera view, float time)
        {
            look = view;
            if (tongues == null) Find();
            Step(time);
            look = null;
        }

        Camera look;

        void Find()
        {
            var list = new System.Collections.Generic.List<Transform>();
            foreach (var t in GetComponentsInChildren<Transform>(true))
                if (t != transform && t.name.StartsWith("Flame")) list.Add(t);
            tongues = list.ToArray();
            baseScale = new Vector3[tongues.Length];
            baseRot = new Quaternion[tongues.Length];
            for (int i = 0; i < tongues.Length; i++)
            {
                baseScale[i] = tongues[i].localScale;
                baseRot[i] = tongues[i].localRotation;
            }
            seed = Random.value * 100f;
            var sl = new System.Collections.Generic.List<Transform>();
            foreach (var t in GetComponentsInChildren<Transform>(true))
                if (t != transform && t.name.StartsWith("Smoke")) sl.Add(t);
            smoke = sl.ToArray();
            smokeScale = new Vector3[smoke.Length];
            smokeFace = new Quaternion[smoke.Length];
            smokeRend = new Renderer[smoke.Length];
            smokeSpin = new float[smoke.Length];
            for (int i = 0; i < smoke.Length; i++)
            {
                smokeScale[i] = smoke[i].localScale / (1f + 0.3f * i);
                // each card is flat: find the way its face points in its own space, so it can be turned to the camera
                // (read at build time by Bake: a phone build can't read the mesh, which is not kept readable)
                var n = smokeNormals != null && i < smokeNormals.Length ? smokeNormals[i] : Vector3.back;
                smokeFace[i] = Quaternion.FromToRotation(n, Vector3.forward);
                smokeRend[i] = smoke[i].GetComponent<Renderer>();
                smokeSpin[i] = Random.Range(0f, 360f);
            }
            smokeTint = smokeRend.Length > 0 && smokeRend[0] != null && smokeRend[0].sharedMaterial != null &&
                        smokeRend[0].sharedMaterial.HasProperty(BaseColor) ? smokeRend[0].sharedMaterial.GetColor(BaseColor) : new Color(0.86f, 0.89f, 0.95f, 0.5f);
            var kl = new System.Collections.Generic.List<Transform>();
            foreach (var t in GetComponentsInChildren<Transform>(true))
                if (t != transform && t.name.StartsWith("Spark")) kl.Add(t);
            sparks = kl.ToArray();
            sparkScale = new Vector3[sparks.Length];
            sparkFrom = new Vector2[sparks.Length];
            for (int i = 0; i < sparks.Length; i++) { sparkScale[i] = sparks[i].localScale; NewSpark(i); }
        }

        Transform[] sparks;
        Vector3[] sparkScale;
        Vector2[] sparkFrom;

        void NewSpark(int i) => sparkFrom[i] = Random.insideUnitCircle * 0.1f;

        // sparks: each one shoots up out of the embers, wanders sideways, and shrinks away about a meter up,
        // then starts over from a new spot; they are staggered so a few are always in the air
        void Sparks(float t)
        {
            if (sparks == null) return;
            for (int i = 0; i < sparks.Length; i++)
            {
                var tr = sparks[i];
                if (tr == null) continue;
                float life = 1.1f + 0.35f * (i % 3);
                float ph = Mathf.Repeat(t / life + i * 0.37f + seed, 1f);
                if (ph < 0.03f) NewSpark(i);
                var f = sparkFrom[i];
                float wob = 0.06f * Mathf.Sin(t * 9f + i * 2.1f) * ph;
                tr.position = transform.position + new Vector3(f.x + wob, 0.15f + ph * (0.9f + 0.1f * (i % 4)), f.y + wob * 0.6f);
                tr.localScale = sparkScale[i] * (0.4f * Mathf.Max(0.001f, 1f - ph * ph));      // sparks, not nuggets (B2111)
            }
        }

        [SerializeField, HideInInspector] Vector3[] smokeNormals;

#if UNITY_EDITOR
        /// Called by World.Editor.WorldTown when it makes the campfire prefab: stores the way each smoke card faces.
        public void Bake()
        {
            var list = new System.Collections.Generic.List<Vector3>();
            foreach (var t in GetComponentsInChildren<Transform>(true))
            {
                if (t == transform || !t.name.StartsWith("Smoke")) continue;
                var mf = t.GetComponent<MeshFilter>();
                var me = mf != null ? mf.sharedMesh : null;
                list.Add(me != null && me.triangles.Length > 0 && me.normals.Length > 0 ? me.normals[me.triangles[0]] : Vector3.back);
            }
            smokeNormals = list.ToArray();
        }
#endif

        Transform[] smoke;
        Vector3[] smokeScale;
        Quaternion[] smokeFace;
        Renderer[] smokeRend;
        float[] smokeSpin;
        Color smokeTint;
        MaterialPropertyBlock smokeBlock;
        static readonly int BaseColor = Shader.PropertyToID("_BaseColor");
        const float SmokeTime = 3.2f;                       // seconds for one puff to rise and thin out

        // each puff rises about a meter from just above the flames, swells, drifts a little with the air and fades
        // away at the top, then starts again at the bottom; the puffs take turns, so a soft trail keeps rising
        void Smoke(float t)
        {
            if (smoke == null) return;
            for (int i = 0; i < smoke.Length; i++)
            {
                var tr = smoke[i];
                if (tr == null) continue;
                float ph = Mathf.Repeat(t / SmokeTime + (float)i / smoke.Length + seed, 1f);
                // the air leans the whole trail one way, slowly changing, more the higher it gets, and each puff curls
                // round in a small widening loop as it climbs, so the trail bends and curls instead of standing straight
                var wind = new Vector3(Mathf.PerlinNoise(t * 0.12f, seed) - 0.5f, 0f, Mathf.PerlinNoise(t * 0.12f, seed + 9f) - 0.5f) * 2f;
                float lean = 0.6f * Mathf.Pow(ph, 1.4f);
                float ca = t * 1.3f + i * 1.7f;
                var curl = new Vector3(Mathf.Cos(ca), 0f, Mathf.Sin(ca)) * (0.08f * ph);
                tr.position = transform.position + Vector3.up * (0.4f + ph * 1.1f) + wind * lean + curl;
                // the puff keeps swelling as it rises and fades out instead of shrinking, like real smoke
                float size = Mathf.Lerp(0.6f, 2.3f, ph);
                tr.localScale = smokeScale[i] * size;
                var cam = look != null ? look : Camera.main;
                if (cam != null)
                {
                    var to = cam.transform.position - tr.position;
                    if (to.sqrMagnitude > 1e-4f)
                        tr.rotation = Quaternion.LookRotation(to.normalized, Vector3.up) *
                                      Quaternion.AngleAxis(smokeSpin[i] + 20f * ph, Vector3.forward) * smokeFace[i];
                }
                var r = smokeRend[i];
                if (r != null)
                {
                    if (smokeBlock == null) smokeBlock = new MaterialPropertyBlock();
                    var c = smokeTint;
                    c.a *= Mathf.Clamp01(ph * 6f) * (1f - ph) * (1f - ph);      // in fast at the bottom, out slowly at the top
                    r.GetPropertyBlock(smokeBlock);
                    smokeBlock.SetColor(BaseColor, c);
                    r.SetPropertyBlock(smokeBlock);
                }
            }
        }

        void Update()
        {
            if (tongues == null) return;
            Step(Time.time);
        }

        void Step(float t)
        {
            Smoke(t);
            Sparks(t);
            for (int i = 0; i < tongues.Length; i++)
            {
                var tr = tongues[i];
                if (tr == null) continue;
                float s = seed + i * 3.7f, sp = 7f + i * 1.3f;
                float h = 0.7f + 0.45f * Mathf.PerlinNoise(t * sp, s) + 0.1f * Mathf.PerlinNoise(t * sp * 2.6f, s + 5f);
                float w = 1.12f - 0.25f * (h - 0.7f);                 // a taller tongue is a thinner one
                float lx = 9f * (Mathf.PerlinNoise(t * 2.4f, s + 23f) - 0.5f);
                float lz = 9f * (Mathf.PerlinNoise(t * 2.1f, s + 41f) - 0.5f);
                var b = baseScale[i];
                // the model is Z-up from Blender, turned upright on import: scale each axis alike except "up"
                tr.localScale = new Vector3(b.x * w, b.y * w, b.z * w) + UpScale(tr, b, h - w);
                var pr = tr.parent != null ? tr.parent.rotation : Quaternion.identity;
                tr.rotation = Quaternion.Euler(lx, 0f, lz) * (pr * baseRot[i]);      // lean in the world, not the model's axes
            }
        }

        // adds the extra stretch along whichever local axis points up in the world
        static Vector3 UpScale(Transform tr, Vector3 b, float extra)
        {
            Vector3 up = tr.InverseTransformDirection(Vector3.up);
            float ax = Mathf.Abs(up.x), ay = Mathf.Abs(up.y), az = Mathf.Abs(up.z);
            if (ax >= ay && ax >= az) return new Vector3(b.x * extra, 0f, 0f);
            if (ay >= az) return new Vector3(0f, b.y * extra, 0f);
            return new Vector3(0f, 0f, b.z * extra);
        }
    }
}
