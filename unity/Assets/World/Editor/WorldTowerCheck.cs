using System;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Climbs every timber lookout tower in the finished scene (B1705) with a body of the player's size: from the ground up
    /// the six flights (c_lookout in Tools/world/build_town_art.py) to the deck, across to the bench, and back down; and
    /// runs and jumps at the deck's railing all round without getting over it. Any failure stops the build.
    /// </summary>
    public static partial class WorldBuilder
    {
        public static readonly System.Collections.Generic.List<string> TowerFailures = new System.Collections.Generic.List<string>();

        static void TowerClimbCheck()
        {
            TowerFailures.Clear();
            Physics.SyncTransforms();
            const float mid = 1.85f, deck = 12f;
            // the way up, in the model's own space as Unity has it (Blender's x and y turned round)
            var way = new[]
            {
                new Vector2(5.2f, -mid), new Vector2(mid, -mid), new Vector2(-mid, -mid), new Vector2(-mid, mid), new Vector2(mid, mid),
                new Vector2(mid, -mid), new Vector2(-mid, -mid), new Vector2(-mid, mid), new Vector2(-mid, 2.5f), new Vector2(1.4f, 2.3f), new Vector2(1.4f, -2.0f),
            };
            int towers = 0;
            foreach (var t in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (t.name != "LookoutTower" || t.GetComponentInChildren<MeshCollider>(true) == null) continue;
                if (t.parent != null && t.parent.name == "LookoutTower") continue;          // the model inside its holder
                towers++;
                string where = $"the tower at ({t.position.x:F0}, {t.position.z:F0})";
                var go = new GameObject("Tower Check") { hideFlags = HideFlags.HideAndDontSave };
                try
                {
                    var body = go.AddComponent<CharacterController>();                      // the player's own size, as in LiftCheck
                    body.radius = 0.34f;
                    body.height = 1.83f;
                    body.center = new Vector3(0f, 0.915f, 0f);
                    body.stepOffset = 0.35f;
                    body.slopeLimit = 50f;
                    body.skinWidth = 0.04f;
                    Vector3 At(Vector2 p, float y) => t.position + Quaternion.Euler(0f, t.eulerAngles.y, 0f) * new Vector3(p.x, y, p.y);
                    void Put(Vector3 p) { body.enabled = false; go.transform.position = p; body.enabled = true; Physics.SyncTransforms(); }
                    bool WalkTo(Vector2 p)
                    {
                        for (int i = 0; i < 400; i++)
                        {
                            Vector3 d = At(p, 0f) - go.transform.position;
                            d.y = 0f;
                            if (d.magnitude < 0.12f) return true;
                            body.Move(Vector3.ClampMagnitude(d, 0.05f) + Vector3.down * 0.08f);
                        }
                        return false;
                    }
                    string Now() => (go.transform.position - t.position).ToString("F2");

                    Vector3 foot = At(way[0], 0f);
                    Put(new Vector3(foot.x, GroundAt(foot.x, foot.z) + 0.1f, foot.z));
                    bool ok = true;
                    for (int i = 1; i < way.Length && ok; i++)
                        if (!WalkTo(way[i])) { TowerFail($"{where}: stuck on the way up to point {i}, at {Now()}"); ok = false; }
                    if (ok && Mathf.Abs(go.transform.position.y - t.position.y - deck) > 0.2f) { TowerFail($"{where}: the way up ends at {Now()}, not on the deck"); ok = false; }
                    for (int i = way.Length - 2; i >= 0 && ok; i--)
                        if (!WalkTo(way[i])) { TowerFail($"{where}: stuck on the way down to point {i}, at {Now()}"); ok = false; }

                    for (int a = 0; a < 360 && ok; a += 15)
                    {
                        Vector3 toward = Quaternion.Euler(0f, a, 0f) * Vector3.forward;
                        Put(At(new Vector2(0f, 1.2f), deck + 0.05f));                       // clear floor in front of the bench
                        float rise = 5.2f;                                                  // RanchPlayer.JumpUp
                        for (float s = 0f; s < 4f; s += 1f / 30f)
                        {
                            body.Move((toward * 6f + Vector3.up * rise) / 30f);
                            rise -= 18f / 30f;
                            if (body.isGrounded) rise = 5.2f;
                        }
                        Vector3 off = Quaternion.Inverse(Quaternion.Euler(0f, t.eulerAngles.y, 0f)) * (go.transform.position - t.position);
                        if (Mathf.Abs(off.x) > 3.4f || Mathf.Abs(off.z) > 3.4f) { TowerFail($"{where}: jumped off the deck toward {a} degrees, to {off:F2}"); ok = false; }
                    }
                }
                catch (Exception e) { TowerFail(where + ": " + e.Message); }
                finally { UnityEngine.Object.DestroyImmediate(go); }
            }
            if (towers == 0) TowerFail("no lookout towers in the scene");
            Debug.Log($"[World] tower check: {towers} lookout towers climbed, {TowerFailures.Count} wrong");
        }

        static void TowerFail(string why)
        {
            TowerFailures.Add(why);
            Debug.LogWarning("[World] tower FAIL: " + why);
        }
    }
}
