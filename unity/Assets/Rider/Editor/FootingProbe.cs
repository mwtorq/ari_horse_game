using System;
using System.Reflection;
using Ranch;
using UnityEngine;

namespace Rider.EditorTools
{
    /// <summary>
    /// Build-time checks, written to the log, for water inland (B1222), ice (B1221) and jumping on foot (B1220):
    /// the depth a walker gets in a few rivers, creeks and ponds; grip on a frozen pond; and whether Jump finds a
    /// way over a knee-high rail, a fence-high rail and a wall. Lines start "[Footing]".
    /// </summary>
    public static class FootingProbe
    {
        public static void Run(RanchPlayer player)
        {
            try { Water(); } catch (Exception e) { Debug.LogWarning("[Footing] water probe failed: " + e.Message); }
            try { Ice(); } catch (Exception e) { Debug.LogWarning("[Footing] ice probe failed: " + e.Message); }
            try { Hop(player); } catch (Exception e) { Debug.LogWarning("[Footing] jump probe failed: " + e.Message); }
            try { HorseJump(player); } catch (Exception e) { Debug.LogWarning("[Footing] horse jump probe failed: " + e.Message); }
        }

        static void Water()
        {
            var sea = UnityEngine.Object.FindFirstObjectByType<World.WorldSea>();
            if (sea == null || sea.river == null) { Debug.Log("[Footing] no world water here"); return; }
            Physics.SyncTransforms();
            int n = 0, wet = 0, swim = 0;
            for (int i = 0; i < sea.river.Length; i += Mathf.Max(1, sea.river.Length / 60))
            {
                var r = sea.river[i];
                if (r.y < 0.5f) continue;
                Vector3 p = new Vector3(r.x, 0f, r.z);
                p.y = World.WorldSea.GroundAt(p);
                float d = RanchWater.SurfaceDepth(p);
                n++;
                if (d > 0.05f) wet++;
                if (d > RanchWater.SwimDepth) swim++;
                if (n <= 8) Debug.Log($"[Footing] water at ({r.x:F0}, {r.z:F0}): surface {RanchWater.Surface(p):F2} m, ground {p.y:F2} m, depth {d:F2} m");
            }
            Debug.Log($"[Footing] inland water points: {n}, wading or deeper at {wet}, swimming depth at {swim}");
        }

        static void Ice()
        {
            var ponds = UnityEngine.Object.FindObjectsByType<World.WorldIce>(FindObjectsInactive.Exclude, FindObjectsSortMode.None);
            if (ponds.Length == 0) { Debug.Log("[Footing] no ponds that freeze here"); return; }
            World.WorldIce.SetAll(true);
            Physics.SyncTransforms();
            int on = 0, tried = 0;
            foreach (var w in ponds)
            {
                var mf = w.GetComponent<MeshFilter>();
                if (mf == null || mf.sharedMesh == null) continue;
                Vector3 c = w.GetComponent<Renderer>().bounds.center;
                Vector3 feet = new Vector3(c.x, w.GetComponent<Renderer>().bounds.max.y + 0.02f, c.z);
                tried++;
                if (Rider.Footing.OnIce(feet, null)) on++;
                if (tried == 1) Debug.Log($"[Footing] frozen pond '{w.name}': depth on the ice {RanchWater.SurfaceDepth(feet):F2} m, grip {Rider.Footing.Grip(feet, null):F2}");
            }
            Debug.Log($"[Footing] frozen ponds with ice underfoot: {on} of {tried}");
            World.WorldIce.SetAll(false);
            foreach (var w in ponds)                      // leave the scene as it was: the sheets come back in winter
                foreach (var mc in w.GetComponents<MeshCollider>()) UnityEngine.Object.DestroyImmediate(mc);
            Physics.SyncTransforms();
        }

        // B1223: a ridden horse jumps a log, a fence-high rail, but not a wall, out on the land.
        static void HorseJump(RanchPlayer player)
        {
            var horse = UnityEngine.Object.FindFirstObjectByType<RanchHorse>();
            if (horse == null || player == null) return;
            // Stand the horse where the player starts (open ground), facing the same way.
            var ht = horse.transform;
            Vector3 keepPos = ht.position;
            Quaternion keepRot = ht.rotation;
            var cc = horse.GetComponent<CharacterController>();
            bool ccOn = cc != null && cc.enabled;
            if (cc != null) cc.enabled = false;
            ht.SetPositionAndRotation(player.transform.position + player.transform.right * 3f, Quaternion.LookRotation(Vector3.ProjectOnPlane(player.transform.forward, Vector3.up)));
            var mask = typeof(RanchHorse).GetField("layerMask", BindingFlags.NonPublic | BindingFlags.Instance);
            object keepMask = mask != null ? mask.GetValue(horse) : null;
            if (mask != null) mask.SetValue(horse, ~0);
            var t = horse.transform;
            Vector3 fwd = t.forward; fwd.y = 0f; fwd.Normalize();
            float at = horse.JumpDistance;
            foreach (var (name, h, thick) in new[] { ("log", 0.5f, 0.5f), ("fence", 1.2f, 0.15f), ("wall", 2.4f, 0.3f) })
            {
                var box = GameObject.CreatePrimitive(PrimitiveType.Cube);
                box.name = "FootingProbe_horse_" + name;
                Vector3 c = t.position + fwd * at;
                c.y = World.WorldSea.GroundAt(c) + h * 0.5f;
                box.transform.position = c;
                box.transform.rotation = Quaternion.LookRotation(fwd);
                box.transform.localScale = new Vector3(3f, h, thick);
                Physics.SyncTransforms();
                bool ok = horse.FindWildJump(out float top);
                Debug.Log($"[Footing] horse jump over a {h:F2} m {name} {at:F1} m ahead: {(ok ? "yes, height " + top.ToString("F2") + " m" : "no")}");
                UnityEngine.Object.DestroyImmediate(box);
            }
            if (mask != null) mask.SetValue(horse, keepMask);
            ht.SetPositionAndRotation(keepPos, keepRot);
            if (cc != null) cc.enabled = ccOn;
            Physics.SyncTransforms();
        }

        static void Hop(RanchPlayer player)
        {
            if (player == null) return;
            var find = typeof(RanchPlayer).GetMethod("FindHop", BindingFlags.NonPublic | BindingFlags.Instance);
            if (find == null) { Debug.LogWarning("[Footing] FindHop missing"); return; }
            var t = player.transform;
            Vector3 keep = t.position;
            Quaternion keepRot = t.rotation;
            Vector3 fwd = t.forward; fwd.y = 0f; fwd.Normalize();
            foreach (var (name, h, thick) in new[] { ("log", 0.45f, 0.5f), ("rail", 1.1f, 0.12f), ("wall", 2.2f, 0.3f) })
            {
                var box = GameObject.CreatePrimitive(PrimitiveType.Cube);
                box.name = "FootingProbe_" + name;
                box.transform.position = keep + fwd * 1.3f + Vector3.up * (h * 0.5f);
                box.transform.rotation = Quaternion.LookRotation(fwd);
                box.transform.localScale = new Vector3(2.5f, h, thick);
                Physics.SyncTransforms();
                object[] args = { Vector3.zero, 0f };
                bool ok = (bool)find.Invoke(player, args);
                Debug.Log($"[Footing] jump over a {h:F2} m {name}: {(ok ? "yes, height " + ((float)args[1]).ToString("F2") + " m, lands " + Vector3.Distance(keep, (Vector3)args[0]).ToString("F2") + " m on" : "no")}");
                UnityEngine.Object.DestroyImmediate(box);
            }
            t.position = keep;
            t.rotation = keepRot;
            Physics.SyncTransforms();
        }
    }
}
