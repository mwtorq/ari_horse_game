using System.Collections.Generic;
using UnityEngine;

namespace Opening
{
    /// <summary>
    /// The family car for the drive to the farm at the end of the opening (B205): a sage-green SUV built by
    /// Opening.EditorTools.OpeningSetBuilder from Tools/opening/build_car.py. Faces +Z, wheels on y = 0.
    /// Lives only while the drive plays.
    /// </summary>
    public class OpeningCar : MonoBehaviour
    {
        public const string ResourcePath = "OpeningGen/Car";

        public Transform[] wheels = new Transform[0];   // front ones first (names Wheel_F*, Wheel_R*)
        public bool[] front = new bool[0];
        public float wheelRadius = 0.376f, wheelbase = 2.73f, track = 1.7f;
        Quaternion[] rest;
        float spin;
        // Dust behind the rear wheels: a small pool of camera-facing soft puffs (the project has no particle
        // module), placed in world space so they stay where the car raised them, growing and fading.
        public Material dustMat;                        // OpeningSetBuilder: URP/Unlit transparent, soft round puff
        public Vector3 dustLocal;                       // centre of the strip behind the rear tyres, car space
        public float dustWidth = 1.7f;
        public float dustPerMetre = 3f;
        public static Camera dustCam;                   // the CI shots set this; else Camera.main
        const int DustMax = 80;
        const float DustLife = 2.6f;
        Transform dustRoot;
        Mesh dustMesh;
        Transform[] puff;
        float[] age, grow, spinA;
        Vector3[] vel;
        MaterialPropertyBlock dustBlock;
        int nextPuff;
        float dustDue;

        void Awake()
        {
            rest = new Quaternion[wheels.Length];
            for (int i = 0; i < wheels.Length; i++) rest[i] = wheels[i] != null ? wheels[i].localRotation : Quaternion.identity;
        }

        // The body's lean on its springs: the nose dips under braking and rocks back as the car stops, and the
        // body rolls a little outward in the bend. Wheels (and the ground shade) stay put.
        Transform[] body; Vector3[] bodyPos; Quaternion[] bodyRot;
        float pitch, pitchV, roll, rollV;

        void FindBody()
        {
            var list = new List<Transform>();
            foreach (Transform ch in transform)
                if (!ch.name.StartsWith("Wheel_") && ch.name != "GroundShadow") list.Add(ch);
            body = list.ToArray();
            bodyPos = new Vector3[body.Length]; bodyRot = new Quaternion[body.Length];
            for (int i = 0; i < body.Length; i++) { bodyPos[i] = body[i].localPosition; bodyRot[i] = body[i].localRotation; }
        }

        /// <summary>Leans the body for the car's forward acceleration and sideways (turning, + right)
        /// acceleration, in m/s2, on an under-damped spring so it settles with a small rock.</summary>
        public void Lean(float accel, float lateral, float dt)
        {
            if (body == null) FindBody();
            if (body.Length == 0 || dt <= 0f) return;
            float wantPitch = Mathf.Clamp(-accel * 0.5f, -2.4f, 2.4f);       // braking: nose down
            float wantRoll = Mathf.Clamp(lateral * 0.55f, -2.2f, 2.2f);      // right turn: left side down
            float left = Mathf.Min(dt, 0.1f);
            while (left > 0f)
            {
                float h = Mathf.Min(left, 0.02f); left -= h;
                pitchV += ((wantPitch - pitch) * 55f - pitchV * 6.5f) * h; pitch += pitchV * h;
                rollV += ((wantRoll - roll) * 55f - rollV * 7.5f) * h; roll += rollV * h;
            }
            var q = Quaternion.Euler(pitch, 0f, roll);
            var pivot = new Vector3(0f, wheelRadius, 0f);
            for (int i = 0; i < body.Length; i++)
            {
                if (body[i] == null) continue;
                body[i].localPosition = pivot + q * (bodyPos[i] - pivot);
                body[i].localRotation = q * bodyRot[i];
            }
        }

        void MakeDust()
        {
            if (puff != null || dustMat == null) return;
            dustRoot = new GameObject("CarDust").transform;          // world space, not under the car
            puff = new Transform[DustMax]; age = new float[DustMax]; grow = new float[DustMax]; spinA = new float[DustMax];
            vel = new Vector3[DustMax];
            dustBlock = new MaterialPropertyBlock();
            // Our own unit quad, facing -Z like Unity's (no reliance on built-in resources).
            var mesh = new Mesh { name = "DustQuad" };
            mesh.vertices = new[] { new Vector3(-0.5f, -0.5f, 0f), new Vector3(0.5f, -0.5f, 0f), new Vector3(-0.5f, 0.5f, 0f), new Vector3(0.5f, 0.5f, 0f) };
            mesh.uv = new[] { new Vector2(0f, 0f), new Vector2(1f, 0f), new Vector2(0f, 1f), new Vector2(1f, 1f) };
            mesh.triangles = new[] { 0, 2, 1, 2, 3, 1 };
            mesh.RecalculateNormals(); mesh.RecalculateBounds();
            dustMesh = mesh;
            for (int i = 0; i < DustMax; i++)
            {
                var g = new GameObject("Puff");
                g.transform.SetParent(dustRoot, false);
                g.AddComponent<MeshFilter>().sharedMesh = mesh;
                var r = g.AddComponent<MeshRenderer>();
                r.sharedMaterial = dustMat;
                r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off; r.receiveShadows = false;
                g.SetActive(false);
                puff[i] = g.transform; age[i] = DustLife;
            }
        }

        void EmitDust(int k)
        {
            MakeDust();
            if (puff == null) return;
            for (int n = 0; n < k; n++)
            {
                int i = nextPuff; nextPuff = (nextPuff + 1) % DustMax;
                var local = dustLocal + new Vector3(Random.Range(-0.5f, 0.5f) * dustWidth, Random.Range(0f, 0.1f), Random.Range(-0.15f, 0.15f));
                puff[i].position = transform.TransformPoint(local);
                age[i] = 0f; grow[i] = Random.Range(0.7f, 1.3f); spinA[i] = Random.Range(0f, 360f);
                vel[i] = -transform.forward * Random.Range(0.1f, 0.5f) + Vector3.up * Random.Range(0.05f, 0.2f)
                       + transform.right * Random.Range(-0.25f, 0.25f);
                puff[i].gameObject.SetActive(true);
            }
        }

        /// <summary>Ages, grows, fades and turns the puffs to the camera.</summary>
        public void StepDust(float dt)
        {
            if (puff == null) return;
            var cam = dustCam != null ? dustCam : Camera.main;
            for (int i = 0; i < DustMax; i++)
            {
                if (!puff[i].gameObject.activeSelf) continue;
                age[i] += dt;
                if (age[i] >= DustLife) { puff[i].gameObject.SetActive(false); continue; }
                float u = age[i] / DustLife;
                puff[i].position += vel[i] * dt;
                vel[i] *= Mathf.Exp(-dt * 0.8f);
                puff[i].localScale = Vector3.one * Mathf.Lerp(0.9f, 3.4f, Mathf.Sqrt(u)) * grow[i];
                if (cam != null) puff[i].rotation = Quaternion.LookRotation(puff[i].position - cam.transform.position) * Quaternion.Euler(0f, 0f, spinA[i]);
                float a = (u < 0.12f ? u / 0.12f : 1f - (u - 0.12f) / 0.88f) * 0.55f;
                dustBlock.SetColor("_BaseColor", new Color(0.86f, 0.80f, 0.70f, a));   // lighter than the lane, as real dust reads
                puff[i].GetComponent<MeshRenderer>().SetPropertyBlock(dustBlock);
            }
        }

        void Update() { StepDust(Time.deltaTime); }

        /// <summary>CI log: how the dust stands (material, live puffs, the first live puff's place and size).</summary>
        public string DustInfo()
        {
            if (dustMat == null) return "no dust material";
            if (puff == null) return "no puffs made";
            int live = 0; string first = "";
            for (int i = 0; i < DustMax; i++)
                if (puff[i].gameObject.activeSelf) { if (live == 0) first = $" first at {puff[i].position} scale {puff[i].localScale.x:0.00} age {age[i]:0.00}"; live++; }
            int newest = (nextPuff + DustMax - 1) % DustMax;
            var cam = dustCam != null ? dustCam : Camera.main;
            string view = cam != null && puff[newest].gameObject.activeSelf ? $", newest in view at {cam.WorldToViewportPoint(puff[newest].position)}" : "";
            var mr = puff[newest].GetComponent<MeshRenderer>();
            var mf = puff[newest].GetComponent<MeshFilter>();
            string rend = $", mesh {(mf.sharedMesh != null ? mf.sharedMesh.vertexCount : -1)} verts, bounds {mr.bounds.size}, queue {dustMat.renderQueue}, pass ok {dustMat.passCount}";
            return $"{live} live puffs, layer {puff[0].gameObject.layer}, shader {dustMat.shader.name}{first}{view}{rend}";
        }

        public void ClearDust()
        {
            if (puff == null) return;
            for (int i = 0; i < DustMax; i++) { age[i] = DustLife; puff[i].gameObject.SetActive(false); }
            dustDue = 0f;
        }

        void OnDestroy()
        {
            if (dustRoot != null) { if (Application.isPlaying) Destroy(dustRoot.gameObject); else DestroyImmediate(dustRoot.gameObject); }
            if (dustMesh != null) { if (Application.isPlaying) Destroy(dustMesh); else DestroyImmediate(dustMesh); }
        }

        /// <summary>Turns the wheels for metres travelled, with the front pair steered by steerDeg.</summary>
        public void Roll(float metres, float steerDeg)
        {
            if (rest == null || rest.Length != wheels.Length) Awake();
            spin = Mathf.Repeat(spin + metres / Mathf.Max(0.05f, wheelRadius) * Mathf.Rad2Deg, 360f);
            // Dust for real driving only: a jump of more than 1.5 m in one call is a teleport (a cut or a still).
            float m = Mathf.Abs(metres);
            if (dustMat != null && m > 0f && m < 1.5f)
            {
                dustDue += m * dustPerMetre;
                int k = Mathf.FloorToInt(dustDue);
                if (k > 0) { EmitDust(k); dustDue -= k; }
            }
            for (int i = 0; i < wheels.Length; i++)
            {
                if (wheels[i] == null) continue;
                var steer = i < front.Length && front[i] ? Quaternion.AngleAxis(steerDeg, Vector3.up) : Quaternion.identity;
                wheels[i].localRotation = steer * Quaternion.AngleAxis(spin, Vector3.right) * rest[i];
            }
        }
    }

    /// <summary>
    /// The road the car takes: in along the dirt lane from the town road (World/Data/props.json "lanes"), round
    /// the bend onto the ranch drive (Ranch/Data/layout.json "paths"), and up to the house yard, stopping short
    /// of the picket gate. Points are Unity world x, z; heights come from the terrain.
    /// </summary>
    public static class OpeningDrive
    {
        static readonly Vector2[] Way =
        {
            // On the lane's own centre line (the props.json lane spline sampled every 12 m; the old hand points
            // drifted up to 0.7 m off it, so the car rode the lane's edge).
            new Vector2(98f, 16.49f), new Vector2(86f, 17.92f), new Vector2(74f, 19.20f), new Vector2(62f, 19.96f),
            new Vector2(50f, 19.91f), new Vector2(38f, 19.31f), new Vector2(26f, 18.40f), new Vector2(16f, 17.49f),
            new Vector2(8f, 16.70f), new Vector2(3.6f, 15.2f), new Vector2(0.4f, 11.8f),
            new Vector2(-0.3f, 6f), new Vector2(0f, 1f), new Vector2(1.2f, -4f), new Vector2(3.0f, -8.6f),
            new Vector2(4.6f, -11.4f),
        };

        public const float Cruise = 12.5f, Bend = 5.2f, Drive = 5.6f;

        static List<Vector3> pts;
        static List<float> dist;

        public static float Length { get { Build(); return dist[dist.Count - 1]; } }

        /// <summary>Where the lane meets the ranch drive, as a distance along the road.</summary>
        public static float BendAt { get { Build(); return Nearest(new Vector2(1.6f, 14.6f)); } }

        static void Build()
        {
            if (pts != null) return;
            pts = new List<Vector3>();
            dist = new List<float>();
            for (int i = 0; i < Way.Length - 1; i++)
            {
                Vector2 p0 = Way[Mathf.Max(0, i - 1)], p1 = Way[i], p2 = Way[i + 1], p3 = Way[Mathf.Min(Way.Length - 1, i + 2)];
                int n = Mathf.Max(2, Mathf.CeilToInt((p2 - p1).magnitude / 0.5f));
                for (int k = 0; k < n; k++)
                {
                    float t = k / (float)n;
                    Vector2 q = 0.5f * (2f * p1 + (-p0 + p2) * t + (2f * p0 - 5f * p1 + 4f * p2 - p3) * t * t + (-p0 + 3f * p1 - 3f * p2 + p3) * t * t * t);
                    pts.Add(new Vector3(q.x, 0f, q.y));
                }
            }
            var last = Way[Way.Length - 1];
            pts.Add(new Vector3(last.x, 0f, last.y));
            float d = 0f;
            for (int i = 0; i < pts.Count; i++)
            {
                if (i > 0) d += Vector3.Distance(pts[i], pts[i - 1]);
                dist.Add(d);
            }
        }

        static float Nearest(Vector2 xz)
        {
            float best = 1e9f, at = 0f;
            for (int i = 0; i < pts.Count; i++)
            {
                float e = (new Vector2(pts[i].x, pts[i].z) - xz).sqrMagnitude;
                if (e < best) { best = e; at = dist[i]; }
            }
            return at;
        }

        /// <summary>Flat point and heading on the road at distance s.</summary>
        public static Vector3 Flat(float s, out Vector3 fwd)
        {
            Build();
            s = Mathf.Clamp(s, 0f, dist[dist.Count - 1]);
            int i = 1;
            while (i < dist.Count - 1 && dist[i] < s) i++;
            float u = Mathf.InverseLerp(dist[i - 1], dist[i], s);
            fwd = (pts[i] - pts[i - 1]).normalized;
            return Vector3.Lerp(pts[i - 1], pts[i], u);
        }

        /// <summary>The car's pose at distance s: on the ground, pitched and rolled to it.</summary>
        public static void Pose(float s, OpeningCar car, out Vector3 pos, out Quaternion rot, out float steer)
        {
            float wb = car != null ? car.wheelbase : 2.73f, tr = car != null ? car.track : 1.7f;
            var mid = Flat(s, out var f);
            Flat(s + 2.5f, out var ahead);
            steer = Mathf.Clamp(Vector3.SignedAngle(f, ahead, Vector3.up) * 1.6f, -28f, 28f);
            var r = Vector3.Cross(Vector3.up, f);
            Vector3 fr = mid + f * wb * 0.5f, bk = mid - f * wb * 0.5f, lt = mid - r * tr * 0.5f, rt = mid + r * tr * 0.5f;
            fr.y = Ground(fr); bk.y = Ground(bk); lt.y = Ground(lt); rt.y = Ground(rt);
            var fwd = (fr - bk).normalized;
            var right = (rt - lt).normalized;
            var up = Vector3.Cross(fwd, right).normalized;
            if (up.y < 0f) up = -up;
            pos = new Vector3(mid.x, (fr.y + bk.y + lt.y + rt.y) * 0.25f, mid.z);
            rot = Quaternion.LookRotation(fwd, up);
        }

        /// <summary>Target speed at distance s: brisk on the lane, slow round the bend and up the drive, easing
        /// to a stop by the yard.</summary>
        public static float Speed(float s)
        {
            float L = Length, bend = BendAt;
            float v = s < bend - 26f ? Cruise : s < bend ? Mathf.Lerp(Cruise, Bend, Mathf.SmoothStep(0f, 1f, (s - (bend - 26f)) / 26f))
                    : Mathf.Lerp(Bend, Drive, Mathf.Clamp01((s - bend) / 8f));
            float left = L - s;
            if (left < 9f) v = Mathf.Min(v, Mathf.Max(0.07f, Drive * Mathf.Sqrt(Mathf.Max(0f, left) / 9f)));   // rolls right down to a stop (0.35 stopped with a jolt)
            return v;
        }

        /// <summary>Seconds the whole drive takes (the same steps the story takes).</summary>
        public static float Duration()
        {
            float s = 0f, t = 0f, L = Length;
            while (s < L && t < 60f) { s += Speed(s) * (1f / 60f); t += 1f / 60f; }
            return t;
        }

        /// <summary>A follow camera low behind and to the left of the car.</summary>
        public static void Chase(Vector3 carPos, Quaternion carRot, out Vector3 pos, out Quaternion rot)
        {
            var f = carRot * Vector3.forward; f.y = 0f; f.Normalize();
            var r = Vector3.Cross(Vector3.up, f);
            pos = carPos - f * 8.2f - r * 2.4f + Vector3.up * 2.3f;
            pos.y = Mathf.Max(pos.y, Ground(pos) + 1.4f);
            rot = Quaternion.LookRotation(carPos + f * 7f + Vector3.up * 0.9f - pos);
        }

        /// <summary>A fixed camera in the yard by the porch steps, watching the car come up the drive.</summary>
        public static Vector3 YardCamera()
        {
            var steps = new Vector3(8.8f, 0f, -18.6f);
            var p = steps + new Vector3(0.88f, 0f, 0.48f) * 3.6f + new Vector3(-0.48f, 0f, 0.88f) * 1.2f;
            p.y = Ground(p) + 1.7f;
            return p;
        }

        public static float Ground(Vector3 p)
        {
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                var o = t.transform.position; var sz = t.terrainData.size;
                if (p.x >= o.x && p.x <= o.x + sz.x && p.z >= o.z && p.z <= o.z + sz.z)
                    return t.SampleHeight(p) + o.y;
            }
            if (Physics.Raycast(new Vector3(p.x, p.y + 500f, p.z), Vector3.down, out RaycastHit hit, 2000f, ~0, QueryTriggerInteraction.Ignore))
                return hit.point.y;
            return p.y;
        }
    }
}
