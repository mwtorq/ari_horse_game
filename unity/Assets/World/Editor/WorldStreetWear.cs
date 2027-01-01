using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace World.EditorTools
{
    /// <summary>Wheel tracks, hoof prints and footprints worn into the small towns' dirt streets, and footprints through
    /// the snow of Winter Village (B2099). Each town gets one thin strip mesh laid on the ground along its streets; the
    /// lines and the picture come from Tools/world/street_wear.py. Nothing here has a collider or a script.</summary>
    static class WorldStreetWear
    {
        [Serializable] class Line { public float[] from, to; public bool snow; public float y; }   // y: a street laid above the ground (the desert village); 0 = on the ground
        [Serializable] class Street { public string town; public Line[] lines; }
        [Serializable] class Plan { public Street[] streets; }

        const string DataFile = "Assets/World/Data/town_streets.json", Picture = "Assets/World/Art/Textures/street_wear.png";
        const float Along = 16f, Lift = 0.025f, EndFade = 5f;

        public static void Build(Transform holder, string gen)
        {
            var shader = Shader.Find("World/StreetWear");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(Picture);
            var plan = File.Exists(DataFile) ? JsonUtility.FromJson<Plan>(File.ReadAllText(DataFile)) : null;
            if (shader == null || picture == null || plan == null || plan.streets == null || plan.streets.Length == 0)
            {
                Debug.LogError($"[World] street wear FAIL: shader {shader != null}, picture {picture != null}, plan {plan != null}");
                return;
            }
            var mat = new Material(shader) { name = "StreetWear" };
            mat.SetTexture("_BaseMap", picture);
            AssetDatabase.CreateAsset(mat, gen + "/Materials/StreetWear.mat");

            var root = new GameObject("StreetWear").transform;
            root.SetParent(holder, false);
            int lines = 0, tris = 0;
            foreach (var s in plan.streets)
            {
                var mesh = Strips(s);
                if (mesh == null) continue;
                AssetDatabase.CreateAsset(mesh, $"{gen}/StreetWear_{s.town}.asset");
                var go = new GameObject("StreetWear_" + s.town);
                go.transform.SetParent(root, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var r = go.AddComponent<MeshRenderer>();
                r.sharedMaterial = mat;
                r.shadowCastingMode = ShadowCastingMode.Off;
                r.receiveShadows = false;
                r.lightProbeUsage = LightProbeUsage.Off;
                r.reflectionProbeUsage = ReflectionProbeUsage.Off;
                lines += s.lines.Length;
                tris += (int)mesh.GetIndexCount(0) / 3;
            }
            Debug.Log($"[World] street wear: {lines} streets and trails in {root.childCount} towns, {tris} triangles");
        }

        static Mesh Strips(Street s)
        {
            var v = new List<Vector3>();
            var uv = new List<Vector2>();
            var col = new List<Color>();
            var t = new List<int>();
            foreach (var l in s.lines ?? new Line[0])
            {
                Vector2 a = new Vector2(l.from[0], l.from[1]), b = new Vector2(l.to[0], l.to[1]);
                float len = (b - a).magnitude, width = l.snow ? 1.2f : 6.4f;
                if (len < 4f) continue;
                Vector2 d = (b - a) / len, right = new Vector2(d.y, -d.x);
                int rows = Mathf.CeilToInt(len / 1.17f), cols = l.snow ? 1 : 4;
                // Prints in snow are blue in their shade; prints in dirt are the dirt's own color, darker.
                Color gain = l.snow ? new Color(0.62f, 0.5f, 0.36f) : new Color(0.5f, 0.5f, 0.5f);
                int first = v.Count;
                for (int r = 0; r <= rows; r++)
                {
                    float at = len * r / rows;
                    gain.a = Mathf.Clamp01(at / EndFade) * Mathf.Clamp01((len - at) / EndFade);
                    for (int c = 0; c <= cols; c++)
                    {
                        float across = (float)c / cols;
                        // a trail through snow bends a little; a street's tracks wander in the picture itself
                        float bend = l.snow ? Mathf.Sin(at * 0.21f + a.x) * 0.9f * Mathf.Sin(Mathf.PI * at / len) : 0f;
                        Vector2 p = a + d * at + right * ((across - 0.5f) * width + bend);
                        v.Add(new Vector3(p.x, l.y > 0f ? l.y : WorldBuilder.GroundAt(p.x, p.y) + Lift, p.y));
                        uv.Add(new Vector2((l.snow ? 0.5f : 0f) + across * 0.5f, at / Along));
                        col.Add(gain);
                    }
                }
                for (int r = 0; r < rows; r++)
                    for (int c = 0; c < cols; c++)
                    {
                        int k = first + r * (cols + 1) + c, up = k + cols + 1;
                        t.Add(k); t.Add(up); t.Add(k + 1);                 // seen from above
                        t.Add(k + 1); t.Add(up); t.Add(up + 1);
                    }
            }
            if (t.Count == 0) return null;
            var mesh = new Mesh { name = "StreetWear_" + s.town };
            mesh.SetVertices(v); mesh.SetUVs(0, uv); mesh.SetColors(col); mesh.SetTriangles(t, 0);
            mesh.RecalculateBounds();
            return mesh;
        }
    }
}
