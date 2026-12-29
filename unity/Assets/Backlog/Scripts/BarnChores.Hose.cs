using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The hose (backlog B262; older ask B48 "hose to the trough"). Take it off the reel on the back wall of the barn
    /// aisle and walk it out: it lies along the floor behind you, up to 26 m. At the aisle trough it fills the trough
    /// in one go; in a stall it fills the water bucket and the horse in there drinks its fill. Hang it back up when
    /// you are done (it also reels itself in if you get on a horse or walk too far).
    /// </summary>
    public partial class BarnChores
    {
        const float HoseLength = 26f, CrumbStep = 0.7f;
        bool hoseHeld;
        readonly List<Vector3> crumbs = new List<Vector3>();
        LineRenderer line;
        RanchStation trough;
        float hoseLookAt;
        RanchStall hoseStall;
        bool atTrough;

        bool HoseHeld => hoseHeld;

        void StartHose()
        {
            if (gear.reel == null) return;
            foreach (var st in FindObjectsByType<RanchStation>(FindObjectsSortMode.None))
                if (st != null && st.kind == RanchStation.Kind.Trough && st.transform.IsChildOf(gear.transform.parent)) trough = st;
            if (trough == null)
                foreach (var st in FindObjectsByType<RanchStation>(FindObjectsSortMode.None))
                    if (st != null && st.kind == RanchStation.Kind.Trough) { trough = st; break; }
            var go = new GameObject("HoseLine");
            line = go.AddComponent<LineRenderer>();
            line.widthMultiplier = 0.026f;
            line.numCapVertices = 2;
            line.numCornerVertices = 2;
            line.textureMode = LineTextureMode.Tile;
            line.alignment = LineAlignment.View;
            line.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            line.sharedMaterial = HoseMaterial();
            line.enabled = false;
        }

        /// <summary>The green rubber of the wash rack's hose, so the two hoses match.</summary>
        Material HoseMaterial()
        {
            foreach (var st in FindObjectsByType<RanchStation>(FindObjectsSortMode.None))
            {
                if (st == null || st.kind != RanchStation.Kind.Wash) continue;
                foreach (var r in st.GetComponentsInChildren<Renderer>(true))
                    foreach (var m in r.sharedMaterials)
                        if (m != null && m.name.StartsWith("wash_hose") && !m.name.Contains("reel")) return m;
            }
            var shader = Shader.Find("Universal Render Pipeline/Lit");
            var mat = new Material(shader != null ? shader : Shader.Find("Sprites/Default"));
            mat.color = new Color(0.15f, 0.3f, 0.14f);
            return mat;
        }

        void DropHose(string why)
        {
            if (!hoseHeld) return;
            hoseHeld = false;
            crumbs.Clear();
            if (line != null) line.enabled = false;
            if (why != null) Say(why);
        }

        void UpdateHose()
        {
            if (!hoseHeld || gear.reel == null) return;
            if (player.Riding) { DropHose("The hose reels itself back in."); return; }
            Vector3 foot = Feet;
            Vector3 last = crumbs.Count > 0 ? crumbs[crumbs.Count - 1] : gear.reel.position;
            Vector3 flat = foot - last;
            flat.y = 0f;
            if (flat.magnitude > CrumbStep)
            {
                // Walking back over the hose takes the slack up again.
                int back = -1;
                for (int i = 0; i < crumbs.Count - 2; i++)
                {
                    Vector3 d = crumbs[i] - foot;
                    d.y = 0f;
                    if (d.magnitude < CrumbStep * 0.8f) { back = i; break; }
                }
                if (back >= 0) crumbs.RemoveRange(back + 1, crumbs.Count - back - 1);
                else crumbs.Add(new Vector3(foot.x, Ground(foot, foot.y) + 0.025f, foot.z));
            }
            float used = 0f;
            Vector3 prev = gear.reel.position;
            foreach (var c in crumbs) { used += Vector3.Distance(prev, c); prev = c; }
            if (used > HoseLength) { DropHose("That's as far as the hose reaches. It reels back in."); return; }

            Vector3 fwd = player.transform.forward;      // the way you face, not the camera (B1526)
            fwd.y = 0f;
            fwd = fwd.sqrMagnitude > 0.01f ? fwd.normalized : transform.forward;
            Vector3 right = Vector3.Cross(Vector3.up, fwd);
            Vector3 hand = foot + Vector3.up * 0.95f + fwd * 0.35f + right * 0.22f;
            var pts = new List<Vector3> { gear.reel.position, gear.reel.position + Vector3.down * 0.6f + gear.reel.forward * 0.15f };
            foreach (var c in crumbs) pts.Add(c);
            pts.Add(new Vector3(foot.x, Ground(foot, foot.y) + 0.03f, foot.z) + fwd * 0.2f);
            pts.Add(hand);
            player.HoldAt(null, hand);
            line.positionCount = pts.Count;
            line.SetPositions(pts.ToArray());

            if (Time.time > hoseLookAt)
            {
                hoseLookAt = Time.time + 0.3f;
                atTrough = trough != null && (trough.transform.position - foot).sqrMagnitude < 2.6f * 2.6f;
                hoseStall = atTrough ? null : RanchStall.Near(foot, 2.4f);
                if (hoseStall != null && !InReach(hoseStall, foot)) hoseStall = null;
            }
        }

        void HoseButtons()
        {
            if (gear.reel == null) return;
            if (!hoseHeld)
            {
                if (!pushing && (gear.reel.position - Feet).sqrMagnitude < 2.2f * 2.2f)
                    Add("Take the hose", () =>
                    {
                        hoseHeld = true;
                        crumbs.Clear();
                        line.enabled = true;
                        Say("Walk the hose to the trough, or into a stall to fill its water bucket.");
                    });
                return;
            }
            if (atTrough && trough != null)
                Add("Fill the trough", () =>
                {
                    if (trough.level > 0.97f) { Say("The trough is full."); return; }
                    trough.Fill(1f);
                    busyUntil = Time.time + 2f;
                    player.Did("water");
                    Say("The hose fills the trough to the brim.");
                });
            else if (hoseStall != null)
            {
                var st = hoseStall;
                Add("Fill the bucket", () =>
                {
                    busyUntil = Time.time + 1.6f;
                    var h = HorseIn(st);
                    if (h == null || h.Needs == null) { Say("Stall " + st.number + "'s bucket is full of fresh water."); return; }
                    bool thirsty = h.Needs.thirst < 0.9f;
                    h.Needs.Drink(1f);
                    h.Eat(3f);
                    player.Did("water");
                    Say(thirsty ? NameOf(h) + " drinks deeply from the fresh bucket.  " + RanchWallet.Earn(0, 2) : NameOf(h) + "'s bucket is topped up.");
                });
            }
            Add("Hang up the hose", () => DropHose(null));
        }
    }
}
