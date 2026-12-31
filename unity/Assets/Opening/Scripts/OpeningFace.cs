using System.Collections.Generic;
using UnityEngine;

namespace Opening
{
    /// <summary>
    /// The couch rider's face through the call (B333, B693): moods blended from the rider's face shapes (Face_Sad,
    /// Face_Smile, Face_Surprise, Face_BrowsUp, Face_EyesClosed, Face_MouthOpen, Face_Cry, made by the people
    /// thread on Rider_F/M: skin, eyebrows and eyelashes). Every shape glides to its new weight with no jump at
    /// either end (SmoothDamp), so one mood melts into the next. She blinks now and then (more when upset) and
    /// her mouth moves while she talks. Crying: brows pinched up, lids lowered, mouth corners down with a small
    /// tremble, wet shining eyes, and a tear that wells at each lower lid and runs down the cheek, the second a
    /// little after the first. Does nothing on a rider without the shapes.
    /// </summary>
    public class OpeningFace
    {
        public enum Mood { Calm, Nostalgic, Curious, Worried, Shock, Sad, Cry, Moved, Amazed, Smile, Resolve }

        static readonly string[] Names = { "Face_Sad", "Face_Smile", "Face_Surprise", "Face_BrowsUp", "Face_EyesClosed", "Face_MouthOpen", "Face_Cry" };
        const int Sad = 0, Smile = 1, Surprise = 2, Brows = 3, Closed = 4, Mouth = 5, Cry = 6;

        readonly List<(SkinnedMeshRenderer r, int[] idx)> parts = new List<(SkinnedMeshRenderer, int[])>();
        readonly float[] now = new float[Names.Length], want = new float[Names.Length], vel = new float[Names.Length];
        float nextBlink = 2f, blinkAt = -1f, ease = 1.2f;
        float mouthNow, mouthVel;
        Mood mood = Mood.Calm;
        public bool talking;
        public bool Has => parts.Count > 0;

        // Tears and wet eyes.
        float upset;                      // 0..1: how much she is crying now (eases in and out)
        float wetEyes;                    // 0..1: shine on the eyes
        readonly Tear[] tears = new Tear[2];
        Renderer eyes;
        MaterialPropertyBlock eyeBlock;
        float eyeSmooth0 = -1f;
        // Crying flushes the skin a little (nose, cheeks, eye rims): a warm tint on the skin materials only.
        readonly List<(Renderer r, int index, Color color)> skin = new List<(Renderer, int, Color)>();
        MaterialPropertyBlock skinBlock;
        float flushShown = -1f;
        static readonly Color Flush = new Color(1f, 0.92f, 0.90f, 1f);

        public OpeningFace(GameObject rider)
        {
            if (rider == null) return;
            foreach (var r in rider.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                var m = r.sharedMesh;
                if (r.name == "Eyes") eyes = r;
                if (m == null || m.blendShapeCount == 0) continue;
                var idx = new int[Names.Length];
                bool any = false;
                for (int i = 0; i < Names.Length; i++) { idx[i] = m.GetBlendShapeIndex(Names[i]); any |= idx[i] >= 0; }
                if (any) parts.Add((r, idx));
                if (any)
                {
                    var ms = r.sharedMaterials;
                    for (int k = 0; k < ms.Length; k++)
                    {
                        if (ms[k] == null || !ms[k].HasProperty("_BaseColor")) continue;
                        string n = ms[k].name.ToLowerInvariant();
                        if (n.Contains("skin") || n.Contains("body") || n.Contains("head") || n.Contains("face")) skin.Add((r, k, ms[k].GetColor("_BaseColor")));
                    }
                }
            }
            if (parts.Count == 0) Debug.Log("[Opening] rider has no face shapes; the face stays still");
            else Debug.Log($"[Opening] face shapes on {parts.Count} meshes: " + string.Join(", ", parts.ConvertAll(p => p.r.name)));
            SetUpTears(rider);
            Set(Mood.Calm, 0f);
        }

        /// <summary>Moves toward a mood over about `secs` seconds (0: at once).</summary>
        public void Set(Mood m, float secs = 1.2f)
        {
            mood = m;
            for (int i = 0; i < want.Length; i++) want[i] = 0f;
            switch (m)
            {
                case Mood.Calm: want[Smile] = 12f; want[Closed] = 9f; break;      // lids at rest sit a little down: wide-open eyes read as a stare (B1985)
                case Mood.Nostalgic: want[Smile] = 50f; want[Brows] = 18f; break;
                case Mood.Curious: want[Brows] = 28f; want[Smile] = 10f; want[Closed] = 5f; break;
                case Mood.Worried: want[Brows] = 50f; want[Sad] = 22f; break;
                case Mood.Shock: want[Surprise] = 42f; want[Brows] = 40f; break;      // lips only just parted: an open mouth shows the flat inner lip
                case Mood.Sad: want[Sad] = 40f; want[Brows] = 46f; want[Closed] = 18f; break;      // a gentler mouth: at 60 the corners pulled down hard and showed the inner lip (B1985)
                // Crying: inner brows up and pinched (Cry + Sad + Brows), lids well down, corners of the mouth down.
                case Mood.Cry: want[Cry] = 30f; want[Sad] = 18f; want[Brows] = 50f; want[Closed] = 42f; break;      // the brows and lids carry it; a deep frown read as a mask
                // Moved: still tearful, a small smile coming through.
                case Mood.Moved: want[Sad] = 24f; want[Cry] = 14f; want[Smile] = 34f; want[Brows] = 34f; want[Closed] = 16f; break;
                case Mood.Amazed: want[Surprise] = 44f; want[Smile] = 52f; want[Brows] = 30f; break;
                case Mood.Smile: want[Smile] = 85f; want[Brows] = 10f; break;
                case Mood.Resolve: want[Smile] = 55f; want[Brows] = 8f; break;
            }
            ease = Mathf.Max(0.01f, secs);
            if (secs <= 0f)
            {
                System.Array.Copy(want, now, now.Length);
                System.Array.Clear(vel, 0, vel.Length);
                upset = m == Mood.Cry ? 1f : 0f;
                wetEyes = m == Mood.Cry ? 1f : m == Mood.Moved ? 0.7f : 0f;
                foreach (var t in tears) if (t != null) t.Jump(m == Mood.Cry ? 1f : 0f);
                Apply(0f, 0f, 0f);
            }
        }

        public void Update(float t, float dt)
        {
            if (parts.Count == 0) return;
            dt = Mathf.Min(dt, 0.1f);
            // Each shape glides to its target: slow away, slow in (no snap at either end of a change of mood).
            for (int i = 0; i < now.Length; i++) now[i] = Mathf.SmoothDamp(now[i], want[i], ref vel[i], ease * 0.45f, 400f, dt);

            // How upset she is: crying builds over a couple of seconds and takes longer to pass.
            bool crying = mood == Mood.Cry;
            upset = Mathf.MoveTowards(upset, crying ? 1f : 0f, dt / (crying ? 2.2f : 5f));
            float wetWant = crying ? 1f : mood == Mood.Moved || mood == Mood.Sad ? 0.7f : mood == Mood.Amazed ? 0.4f : 0f;
            wetEyes = Mathf.MoveTowards(wetEyes, wetWant, dt / 3f);

            // A blink every few seconds (quick down, a little slower up), on top of the mood; more often when upset.
            if (t > nextBlink) { blinkAt = t; nextBlink = t + Random.Range(2.4f, 5.2f) * Mathf.Lerp(1f, 0.45f, upset); }
            float b = blinkAt < 0f ? 0f : t - blinkAt;
            float blink = b < 0.07f ? Mathf.SmoothStep(0f, 1f, b / 0.07f) : b < 0.22f ? 1f - Mathf.SmoothStep(0f, 1f, (b - 0.07f) / 0.15f) : 0f;

            // Talking: the mouth opens and closes with the syllables, eased so it never pops.
            float syll = 0.5f + 0.5f * Mathf.Sin(t * 10.5f);
            float mouthWant = talking ? 10f + 30f * syll * syll * (0.6f + 0.4f * Mathf.Sin(t * 3.1f + 1f)) : 0f;
            mouthNow = Mathf.SmoothDamp(mouthNow, mouthWant, ref mouthVel, 0.045f, 600f, dt);

            Apply(t, blink, dt);
            foreach (var tear in tears) if (tear != null) tear.Update(t, dt, crying, upset);
        }

        void Apply(float t, float blink, float dt)
        {
            // The tremble of a mouth trying not to cry: small, quick and uneven, only while upset.
            float tremble = upset * (Mathf.Sin(t * 23f) * 0.6f + Mathf.Sin(t * 37f + 1.3f) * 0.4f) * (0.55f + 0.45f * Mathf.Sin(t * 2.1f));
            foreach (var (r, idx) in parts)
            {
                if (r == null) continue;
                for (int i = 0; i < Names.Length; i++)
                {
                    if (idx[i] < 0) continue;
                    float w = now[i];
                    if (i == Closed) w = Mathf.Max(w, blink * 100f);
                    if (i == Mouth) w = Mathf.Max(w, mouthNow) + Mathf.Max(0f, tremble) * 5f;
                    if (i == Sad) w += tremble * 7f;
                    if (i == Cry) w += tremble * 4f;
                    r.SetBlendShapeWeight(idx[i], Mathf.Clamp(w, 0f, 100f));
                }
            }
            if (skin.Count > 0 && Mathf.Abs(upset - flushShown) > 0.01f)
            {
                flushShown = upset;
                if (skinBlock == null) skinBlock = new MaterialPropertyBlock();
                foreach (var (r, index, color) in skin)
                {
                    if (r == null) continue;
                    r.GetPropertyBlock(skinBlock, index);
                    skinBlock.SetColor("_BaseColor", Color.Lerp(color, color * Flush, upset));
                    r.SetPropertyBlock(skinBlock, index);
                }
            }
            // Wet eyes catch the light.
            if (eyes != null && eyes.sharedMaterial != null && eyes.sharedMaterial.HasProperty("_Smoothness"))
            {
                if (eyeSmooth0 < 0f) { eyeSmooth0 = eyes.sharedMaterial.GetFloat("_Smoothness"); eyeBlock = new MaterialPropertyBlock(); }
                eyes.GetPropertyBlock(eyeBlock);
                eyeBlock.SetFloat("_Smoothness", Mathf.Lerp(eyeSmooth0, Mathf.Max(eyeSmooth0, 0.97f), wetEyes));
                eyes.SetPropertyBlock(eyeBlock);
            }
        }

        // ------------------------------------------------------------------ tears

        void SetUpTears(GameObject rider)
        {
            var anim = rider.GetComponentInChildren<Animator>(true);
            var head = anim != null && anim.isHuman ? anim.GetBoneTransform(HumanBodyBones.Head) : null;
            string key = anim != null && anim.avatar != null ? anim.avatar.name : "";
            var data = head != null && key.Length > 0 ? Resources.Load<OpeningTearData>(OpeningTearData.ResourcePrefix + key) : null;
            if (data == null || data.wet == null) { Debug.Log($"[Opening] no tear tracks for '{key}'; she cries without tears"); return; }
            if (data.leftPoints != null && data.leftPoints.Length >= 4) tears[0] = new Tear(head, data.leftPoints, data.leftNormals, data.wet, 0f, rider.layer);
            if (data.rightPoints != null && data.rightPoints.Length >= 4) tears[1] = new Tear(head, data.rightPoints, data.rightNormals, data.wet, 1.9f, rider.layer);
            Debug.Log($"[Opening] tear tracks for '{key}': {(tears[0] != null ? data.leftPoints.Length : 0)} + {(tears[1] != null ? data.rightPoints.Length : 0)} points");
        }

        /// <summary>One tear: it wells at the lower lid, breaks and runs down the cheek leaving a thin wet track
        /// with a bead at its head; when the crying passes the track dries (fades) over a few seconds.</summary>
        sealed class Tear
        {
            readonly Vector3[] p, n;
            readonly float[] dist;
            readonly float length, delay;
            readonly Mesh mesh;
            readonly MeshRenderer rend;
            readonly Material mat;
            readonly Color baseColor;
            readonly List<Vector3> verts = new List<Vector3>(), norms = new List<Vector3>();
            readonly List<int> tris = new List<int>();
            float run = -1f, shown = -1f, fade = 1f, since;
            const float Well = 1.4f, Speed = 0.011f;     // seconds welling at the lid; metres a second down the cheek

            public Tear(Transform head, Vector3[] points, Vector3[] normals, Material wet, float delaySecs, int layer)
            {
                p = points; n = normals; delay = delaySecs;
                dist = new float[p.Length];
                for (int i = 1; i < p.Length; i++) dist[i] = dist[i - 1] + Vector3.Distance(p[i], p[i - 1]);
                length = dist[p.Length - 1];
                var go = new GameObject("Tear") { layer = layer };
                go.transform.SetParent(head, false);
                mesh = new Mesh { name = "Tear" };
                mesh.MarkDynamic();
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                rend = go.AddComponent<MeshRenderer>();
                mat = new Material(wet);
                baseColor = mat.HasProperty("_BaseColor") ? mat.GetColor("_BaseColor") : Color.white;
                rend.sharedMaterial = mat;
                rend.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                rend.receiveShadows = false;
                rend.enabled = false;
            }

            public void Jump(float amount)
            {
                run = amount > 0f ? length * 0.78f * amount : -1f;
                since = amount > 0f ? 99f : 0f;
                fade = 1f;
                Build();
            }

            public void Update(float t, float dt, bool crying, float upset)
            {
                if (crying) { since += dt; fade = Mathf.MoveTowards(fade, 1f, dt * 2f); }
                else if (run >= 0f) fade = Mathf.MoveTowards(fade, 0f, dt / 7f);
                if (crying && since > delay && run < 0f) run = 0f;                       // it wells
                if (run >= 0f && since > delay + Well && fade > 0.02f)
                {
                    // Runs quicker on the open cheek, slows near the jaw, with small hesitations.
                    float u = run / length;
                    float speed = Speed * Mathf.Lerp(1.25f, 0.45f, u) * (0.75f + 0.25f * Mathf.Sin(t * 3.3f + delay));
                    run = Mathf.Min(length * 0.92f, run + speed * dt);
                }
                if (run >= 0f && fade <= 0.001f && !crying) { run = -1f; since = 0f; }
                if (!Mathf.Approximately(run, shown)) Build();
                if (rend.enabled && mat.HasProperty("_BaseColor"))
                {
                    var c = baseColor; c.a *= fade;
                    mat.SetColor("_BaseColor", c);
                    if (mat.HasProperty("_Smoothness")) mat.SetFloat("_Smoothness", Mathf.Lerp(0.5f, 0.96f, fade));
                }
            }

            Vector3 At(float d, out Vector3 normal, out Vector3 along)
            {
                int i = 1;
                while (i < p.Length - 1 && dist[i] < d) i++;
                float u = Mathf.InverseLerp(dist[i - 1], dist[i], d);
                normal = Vector3.Slerp(n[i - 1], n[i], u).normalized;
                along = (p[i] - p[i - 1]).normalized;
                return Vector3.Lerp(p[i - 1], p[i], u);
            }

            void Build()
            {
                shown = run;
                if (run < 0f) { rend.enabled = false; return; }
                rend.enabled = true;
                verts.Clear(); norms.Clear(); tris.Clear();
                // From the lid down to the bead: a thin track, widening into the bead at its head.
                float tip = Mathf.Max(run, 0.0035f);
                const int Steps = 48;
                for (int k = 0; k <= Steps; k++)
                {
                    float d = tip * k / Steps;
                    Vector3 c = At(d, out var nn, out var al);
                    Vector3 side = Vector3.Cross(nn, al).normalized;
                    float fromTip = tip - d;
                    float bead = Mathf.Exp(-(fromTip * fromTip) / (0.0016f * 0.0016f));           // the drop at the head
                    float atLid = Mathf.Exp(-(d * d) / (0.0045f * 0.0045f));                      // a wet rim pooled at the lid
                    // A real tear wanders: it follows the skin, hesitates and thins out, never a ruled line (B1985).
                    float free = 1f - atLid;                                                     // no wander where it leaves the lid
                    float wander = (Mathf.Sin(d * 520f + delay * 3.1f) * 0.0011f + Mathf.Sin(d * 1270f + delay * 7.7f) * 0.0004f
                                    + (d / Mathf.Max(length, 0.001f)) * 0.0022f * (delay > 0.5f ? 1f : -1f)) * free;   // and drifts out toward the cheek as it falls
                    c += side * wander;
                    float film = 0.72f + 0.28f * Mathf.Sin(d * 900f + delay * 5.3f);              // the wet film is thicker in places
                    float w = 0.0010f * Mathf.Lerp(1f, film, free) + 0.0015f * bead + 0.0024f * atLid;     // wide enough to read from the story camera, not only in a close-up
                    if (k == Steps) w *= 0.35f;                                                 // rounded end
                    float lift = 0.0003f + 0.0009f * bead;
                    verts.Add(c + nn * lift - side * w); verts.Add(c + nn * lift + side * w);
                    norms.Add((nn - side * 0.6f).normalized); norms.Add((nn + side * 0.6f).normalized);
                    if (k > 0) { int a = (k - 1) * 2; tris.Add(a); tris.Add(a + 2); tris.Add(a + 1); tris.Add(a + 1); tris.Add(a + 2); tris.Add(a + 3); }
                }
                mesh.Clear();
                mesh.SetVertices(verts); mesh.SetNormals(norms); mesh.SetTriangles(tris, 0);
                mesh.RecalculateBounds();
            }
        }
    }
}
