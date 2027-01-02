using System;
using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Jobs
{
    /// <summary>
    /// A job stop that is really done (user, Dec 27, 2026, B1810: "you hit the button and it is done ... you need to do and
    /// they need to do the action"; here for every job, not only the riding lessons). The stop's button only starts it. Then
    /// the task goes leg by leg: walk (or ride) to a spot and do the work there with your own hands for a few seconds (fork
    /// the stall, brush the horse, hammer the shoe), carry something from one place to another, lead a tied horse out on a
    /// rope and back, or wait while the other person does their part (a fan walks up to the counter, a child rides behind
    /// your saddle, a customer takes the lunch). Walking off stops the work; coming back goes on with it.
    ///
    /// On foot the player's figure is posed after its own animation each frame (two-bone reach on the arms and a bend of
    /// the back, as Economy.PickSwing does), so no new clips are needed and it is the same on iOS and Android.
    /// The tools and loads are small models made here from plain shapes, or a copy of a crate standing nearby.
    /// </summary>
    [DefaultExecutionOrder(20)]     // after RanchPlayer has stood the player's figure where it is this frame
    public class JobTask : MonoBehaviour
    {
        /// <summary>One leg of a task: where, what you do there and for how long, and what happens when it is done.</summary>
        public class Leg
        {
            /// <summary>The spot, out from the workplace door and to its right (Place.At); with rel, from the stop's own spot.</summary>
            public float o, s;
            public bool rel;
            /// <summary>Where you look while you work (out, side), or NaN for the stop itself.</summary>
            public float lo = float.NaN, ls;
            /// <summary>Shown when the leg begins, and on the shift box while you work.</summary>
            public string say, doing;
            /// <summary>The work done with your hands (fork, brush, low, hammer, nail, counter, high, pour, scoop, give, listen), or null.</summary>
            public string move;
            /// <summary>What you carry from the end of this leg on: null keeps what you have, "" empties your hands.</summary>
            public string hold;
            /// <summary>When the leg is done: take (the tied horse comes on a lead), tie, come (the person walks up), leave,
            /// up (the child gets on behind you), down, drag (the branch comes along), drop.</summary>
            public string then;
            /// <summary>The tool in your hand for this work, when it is not the usual one for the move (a rasp, a bandage roll).</summary>
            public string tool;
            /// <summary>Seconds of work or of standing with them; the fastest you may ride on the way (m/s, 0 for any); how
            /// high your hands work over the ground.</summary>
            public float secs, pace, height = 1.1f;
            /// <summary>Keep beside the stop's person while they move (the cyclist), for secs.</summary>
            public bool beside;

            public static Leg At(float o, float s) => new Leg { o = o, s = s };
            public static Leg Here(float o = 0f, float s = 0f) => new Leg { o = o, s = s, rel = true };
            public Leg Say(string t) { say = t; return this; }
            public Leg Do(string m, float seconds, string text, float h = 1.1f) { move = m; secs = seconds; doing = text; height = h; return this; }
            public Leg Wait(float seconds, string text) { secs = seconds; doing = text; return this; }
            public Leg Beside(float seconds, string text) { beside = true; secs = seconds; doing = text; return this; }
            public Leg Hold(string p) { hold = p; return this; }
            public Leg With(string t) { tool = t; return this; }
            /// <summary>The horse here holds up his front hoof for you while you work (the farrier's hoof work).</summary>
            public Leg Hoof() { hoof = true; return this; }
            public bool hoof;
            public Leg Then(string t) { then = t; return this; }
            public Leg Pace(float v) { pace = v; return this; }
            public Leg Look(float o_, float s_) { lo = o_; ls = s_; return this; }
        }

        // ------------------------------------------------------------------ the task under way

        Leg[] legs;
        int at;
        float done;
        bool working;
        /// <summary>The leg in hand picks up what it will hold (a flake of hay, a box, a crate): it shows under your hands
        /// while you work, not only once the leg is done (the lift reached for nothing, build 3743).</summary>
        bool lifting;
        string pending, hint;
        Func<float, float, Vector3> spot;       // (out, side) to the world
        float baseO, baseS, stopReach;
        Vector3 stopPos;
        JobActor who;
        bool needRide;
        GameObject heldHoof;
        string carried = "";
        float workT;

        public bool On => legs != null;
        /// <summary>Seconds a task's work takes, for the length of the shift.</summary>
        public static float Seconds(Leg[] l) { float t = 0f; if (l != null) foreach (var g in l) t += g.secs + 4f; return t; }

        RanchPlayer player;

        /// <summary>Starts a stop's task. at maps (out, side) to the world; o and s are the stop's own spot.</summary>
        public void Begin(Leg[] l, Func<float, float, Vector3> at_, float o, float s, Vector3 pos, float reach, JobActor actor, bool riding)
        {
            legs = l; at = 0; done = 0f; working = false; hint = null;
            spot = at_; baseO = o; baseS = s; stopPos = pos; stopReach = reach; who = actor; needRide = riding;
            pending = l.Length > 0 ? l[0].say : null;
        }

        /// <summary>Ends the task (the shift ended): hands empty, the led horse goes home, nobody left on your saddle.</summary>
        public void Stop()
        {
            legs = null; working = false; hint = null;
            if (heldHoof != null) { HoofHeld.Hold(heldHoof, heldHoof.transform.position, false); heldHoof = null; }
            Carry("");
            if (led != null) Tie();
            if (who != null && who.Saddled) who.GetOff(who.transform.position - who.transform.right * 1.2f);
            if (who != null && dragging) { who.WalkTo(who.transform.position, 1f); dragging = false; }
            who = null;
        }

        Vector3 Pos(Leg g)
        {
            if (g.beside && who != null) return who.transform.position;
            var p = g.rel ? spot(baseO + g.o, baseS + g.s) : spot(g.o, g.s);
            // A leg at the stop's own spot is where the stop's person or kit really stands.
            if (g.rel && g.o == 0f && g.s == 0f) p = stopPos;
            return p;
        }

        /// <summary>Where the gold coin goes now.</summary>
        public Vector3 Coin => On ? Pos(legs[at]) : stopPos;

        /// <summary>The second line of the shift box: what you are doing and how far along, or where to go.</summary>
        public string Line2(Vector3 me)
        {
            if (!On) return "";
            var g = legs[at];
            if (working && g.secs > 0f) return $"{g.doing}  {Mathf.RoundToInt(Mathf.Clamp01(done / g.secs) * 100f)}%";
            if (hint != null) return hint;
            Vector3 d = Pos(g) - me; d.y = 0f;
            string what = g.say ?? g.doing ?? "Go on";
            return $"{what}: {CityJobs.Distance(d.magnitude)}";
        }

        /// <summary>Every frame of a task: true when its last leg is done. say is a line to show, or null.</summary>
        public bool Tick(RanchPlayer pl, out string say)
        {
            player = pl;
            say = pending; pending = null;
            if (!On) return false;
            var g = legs[at];
            bool riding = pl.Riding;
            hint = null;
            if (riding != needRide)
            {
                working = false;
                hint = needRide ? "Get back on your horse to go on." : "Get off your horse to do this.";
                return false;
            }
            Vector3 p = pl.transform.position, to = Pos(g) - p; to.y = 0f;
            float speed = riding && pl.Mount != null ? pl.Mount.Speed : 0f;
            bool here = g.rel && g.o == 0f && g.s == 0f && g.move == null;
            float reach = g.beside ? 7f : here ? stopReach : riding ? 5f : 1.8f;
            bool there = to.magnitude < reach;
            if (g.pace > 0f && speed > g.pace) { there = false; hint = "Too fast for a little rider. Slow to a walk or a trot."; }
            if (there && led != null && Flat(led.position - p).magnitude > 5.5f) { there = false; hint = "Wait for the horse to catch up."; }
            if (g.hoof) { if (heldHoof == null) heldHoof = JobHorses.Near(stopPos, 9f); HoofHeld.Hold(heldHoof, p, there); }
            if (!there) { working = false; if (g.beside) done = Mathf.Max(0f, done - Time.deltaTime); return false; }
            if (g.secs > 0f)
            {
                if (riding && !g.beside && speed > 0.3f) { working = false; hint = "Whoa. Stand still for this."; return false; }
                if (!working) { working = true; workT = 0f; if (riding && pl.Mount != null && !g.beside) pl.Mount.holdUntil = Time.time + (g.secs - done); }
                if (!string.IsNullOrEmpty(g.hold) && (g.move == "low" && done > 0f || g.move == "give" && done > g.secs * 0.5f)) { Carry(g.hold); lifting = g.move == "low"; }
                done += Time.deltaTime;
                workT += Time.deltaTime;
                if (done < g.secs) return false;
            }
            // The leg is done.
            working = false; done = 0f; lifting = false;
            if (g.hoof) { HoofHeld.Hold(heldHoof, p, false); heldHoof = null; }
            if (g.hold != null) Carry(g.hold);
            Then(g.then, pl);
            at++;
            if (at >= legs.Length) { legs = null; return true; }
            pending = legs[at].say;
            return false;
        }

        bool dragging;

        void Then(string what, RanchPlayer pl)
        {
            if (what == null) return;
            Vector3 p = pl.transform.position;
            switch (what)
            {
                case "take": Take(); break;
                case "tie": Tie(); break;
                case "come":
                    if (who != null)
                    {
                        // To your stirrup when you ride; on foot one step nearer, up to the counter between you.
                        Vector3 d = Flat(who.transform.position - p);
                        float step = pl.Riding ? d.magnitude - 1.8f : Mathf.Min(1f, d.magnitude - 1.6f);
                        if (step > 0.2f) who.WalkTo(who.transform.position - d.normalized * step, 1.5f);
                        who.Talk(3f);
                    }
                    break;
                case "leave":
                    if (who != null)
                    {
                        Vector3 d = Flat(who.transform.position - p);
                        if (d.sqrMagnitude < 0.01f) d = -pl.transform.forward;
                        who.WalkAway(who.transform.position + d.normalized * 9f);
                    }
                    break;
                case "up": if (who != null && pl.Mount != null) who.Saddle(pl.Mount.transform, pl.Mount.seat); break;
                case "down": if (who != null) { who.GetOff(stopPos); who.Talk(3f); } break;
                case "drag": if (who != null) { who.facePlayer = false; who.Follow(pl.transform, 1.3f); dragging = true; } break;
                case "drop": if (who != null) { who.WalkTo(who.transform.position, 1f); dragging = false; } break;
            }
        }

        static Vector3 Flat(Vector3 v) { v.y = 0f; return v; }

        // ------------------------------------------------------------------ a tied horse on a lead

        Transform led;
        Animator ledAnim;
        Collider ledBox;
        Vector3 ledHome;
        Quaternion ledRot;
        float ledYaw, ledSpeed;
        bool goingHome;
        readonly List<Vector3> crumbs = new List<Vector3>();
        LineRenderer rope;
        Transform ledHead;
        static readonly int SpeedId = Animator.StringToHash("Speed");

        void Take()
        {
            var h = JobHorses.Near(stopPos, 9f);
            if (h == null) { Debug.Log("[Jobs] no tied horse here to lead"); return; }
            if (led != h.transform) { ledHome = h.transform.position; ledRot = h.transform.rotation; }
            led = h.transform;
            goingHome = false;
            ledAnim = h.GetComponentInChildren<Animator>();
            ledBox = h.GetComponent<Collider>();
            if (ledBox != null) ledBox.enabled = false;       // it walks behind you; it must not push you along
            ledYaw = led.eulerAngles.y;
            crumbs.Clear();
            ledHead = null;
            foreach (var t in led.GetComponentsInChildren<Transform>())
            {
                string n = t.name.ToLowerInvariant();
                if (n.Contains("head") && !n.Contains("end") && (ledHead == null || n.Length < ledHead.name.Length)) ledHead = t;
            }
        }

        void Tie() { if (led != null) goingHome = true; }

        void LeadHorse()
        {
            if (led == null) { if (rope != null) rope.enabled = false; return; }
            float dt = Time.deltaTime;
            Vector3 me = player != null ? player.transform.position : transform.position;
            Vector3 goal;
            float want = 0f;
            if (goingHome)
            {
                Vector3 d = Flat(ledHome - led.position);
                goal = ledHome;
                // Far off or out of step (the shift ended somewhere else): it is simply back at its rail.
                if (d.magnitude > 30f || d.magnitude < 0.12f)
                {
                    bool turned = Quaternion.Angle(led.rotation, ledRot) < 2f;
                    if (d.magnitude > 30f || turned)
                    {
                        led.SetPositionAndRotation(ledHome, ledRot);
                        if (ledAnim != null && Has(ledAnim)) ledAnim.SetFloat(SpeedId, 0f);
                        if (ledBox != null) ledBox.enabled = true;
                        led = null;
                        if (rope != null) rope.enabled = false;
                        return;
                    }
                    led.rotation = Quaternion.RotateTowards(led.rotation, ledRot, 90f * dt);
                    ledYaw = led.eulerAngles.y;
                    if (ledAnim != null && Has(ledAnim)) ledAnim.SetFloat(SpeedId, 0f, 0.15f, dt);
                    DrawRope(false);
                    return;
                }
                want = Mathf.Min(1.7f, d.magnitude * 2f + 0.3f);
            }
            else
            {
                // It walks in your footsteps, a horse's length behind, so it goes around the rail as you did.
                if (crumbs.Count == 0 || Flat(crumbs[crumbs.Count - 1] - me).magnitude > 0.5f) crumbs.Add(me);
                float behind = Flat(me - led.position).magnitude;
                while (crumbs.Count > 1 && Flat(crumbs[0] - led.position).magnitude < 0.6f) crumbs.RemoveAt(0);
                goal = crumbs[0];
                if (behind > 2.2f) want = behind > 5f ? 3.4f : 1.7f;
            }
            ledSpeed = Mathf.MoveTowards(ledSpeed, want, 3f * dt);
            Vector3 way = Flat(goal - led.position);
            if (ledSpeed > 0.05f && way.sqrMagnitude > 0.0004f)
            {
                float aim = Mathf.Atan2(way.x, way.z) * Mathf.Rad2Deg;
                ledYaw = Mathf.MoveTowardsAngle(ledYaw, aim, 150f * dt);
                // It turns away from the rail first, then walks off: no stride straight ahead into it.
                float go = Mathf.Abs(Mathf.DeltaAngle(ledYaw, aim)) > 50f ? 0.2f : 1f;
                Vector3 np = led.position + Quaternion.Euler(0f, ledYaw, 0f) * Vector3.forward * Mathf.Min(ledSpeed * go * dt, way.magnitude);
                np.y = JobHorses.Ground(np);
                led.SetPositionAndRotation(np, Quaternion.Euler(0f, ledYaw, 0f));
            }
            if (ledAnim != null && Has(ledAnim)) ledAnim.SetFloat(SpeedId, ledSpeed, 0.15f, dt);
            DrawRope(!goingHome);
        }

        static bool Has(Animator an)
        {
            if (an.runtimeAnimatorController == null) return false;
            foreach (var p in an.parameters) if (p.nameHash == SpeedId) return true;
            return false;
        }

        void DrawRope(bool show)
        {
            if (!show || handR == null) { if (rope != null) rope.enabled = false; return; }
            if (rope == null)
            {
                var go = new GameObject("JobLeadRope");
                rope = go.AddComponent<LineRenderer>();
                rope.positionCount = 13;
                rope.startWidth = rope.endWidth = 0.024f;      // a lead rope is finger thick; 0.014 hardly showed
                rope.sharedMaterial = Plain("rope", new Color(0.62f, 0.52f, 0.36f), 0f);
                rope.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                rope.numCapVertices = 2;
            }
            rope.enabled = true;
            Vector3 a = handR.position;
            Vector3 b = ledHead != null ? ledHead.position - Vector3.up * 0.12f : led.position + led.forward * 1.05f + Vector3.up * 1.2f;
            float slack = Mathf.Clamp(3.2f - Vector3.Distance(a, b), 0f, 0.8f) * 0.5f;      // it hangs when you stand close
            for (int i = 0; i < 13; i++)
            {
                float t = i / 12f;
                rope.SetPosition(i, Vector3.Lerp(a, b, t) - Vector3.up * (Mathf.Sin(t * Mathf.PI) * slack));
            }
        }

        // ------------------------------------------------------------------ what is in your hands

        Transform prop;
        string propName = "";
        static readonly Dictionary<string, Material> mats = new Dictionary<string, Material>();

        static Material Plain(string key, Color c, float metal, float smooth = 0.15f)
        {
            if (mats.TryGetValue(key, out var m) && m != null) return m;
            var sh = Shader.Find("Universal Render Pipeline/Lit");
            m = new Material(sh != null ? sh : Shader.Find("Sprites/Default")) { name = "JobTask_" + key, color = c };
            if (m.HasProperty("_BaseColor")) m.SetColor("_BaseColor", c);
            if (m.HasProperty("_Metallic")) m.SetFloat("_Metallic", metal);
            if (m.HasProperty("_Smoothness")) m.SetFloat("_Smoothness", smooth);
            mats[key] = m;
            return m;
        }

        static Material Wood => Plain("wood", new Color(0.5f, 0.37f, 0.22f), 0f);
        static Material Steel => Plain("steel", new Color(0.3f, 0.3f, 0.32f), 0.8f, 0.45f);

        static void Part(Transform root, PrimitiveType kind, Vector3 pos, Vector3 size, Material m, Vector3 euler = default)
        {
            var g = GameObject.CreatePrimitive(kind);
            var c = g.GetComponent<Collider>();
            if (c != null) Destroy(c);
            g.transform.SetParent(root, false);
            g.transform.localPosition = pos;
            g.transform.localEulerAngles = euler;
            g.transform.localScale = size;
            var r = g.GetComponent<Renderer>();
            r.sharedMaterial = m;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
        }

        /// <summary>A copy of a crate or basket that stands near the workplace (its real model), sized to carry; or null.</summary>
        Transform CopyNear(string[] names, float size)
        {
            Vector3 me = transform.position;
            MeshRenderer best = null;
            float bd = 60f * 60f;
            foreach (var r in FindObjectsByType<MeshRenderer>(FindObjectsSortMode.None))
            {
                bool match = false;
                foreach (var n in names) if (r.name.StartsWith(n) || (r.transform.parent != null && r.transform.parent.name.StartsWith(n))) match = true;
                if (!match) continue;
                float d = (r.transform.position - me).sqrMagnitude;
                if (d < bd) { bd = d; best = r; }
            }
            if (best == null) return null;
            var src = best.transform.parent != null && best.transform.parent.name.StartsWith(names[0]) ? best.transform.parent.gameObject : best.gameObject;
            var go = Instantiate(src);
            foreach (var c in go.GetComponentsInChildren<Collider>(true)) Destroy(c);
            foreach (var c in go.GetComponentsInChildren<MonoBehaviour>(true)) Destroy(c);
            var holder = new GameObject("held").transform;
            go.transform.SetParent(holder, true);
            // Middle of its box at the holder, and no bigger than arms can carry.
            Bounds b = new Bounds(go.transform.position, Vector3.zero);
            foreach (var r in go.GetComponentsInChildren<Renderer>()) b.Encapsulate(r.bounds);
            float big = Mathf.Max(b.size.x, b.size.y, b.size.z);
            float k = big > 0.01f ? Mathf.Min(1f, size / big) : 1f;
            go.transform.position -= b.center - holder.position;
            holder.localScale = Vector3.one * k;
            return holder;
        }

        static readonly Dictionary<string, string> Files = new Dictionary<string, string>
        {
            { "fork", "Pitchfork" }, { "brush", "BodyBrush" }, { "hammer", "Hammer" }, { "rasp", "Rasp" }, { "bandage", "Bandage" },
            { "bucket", "Bucket" }, { "hay", "HayFlake" }, { "wad", "HayWad" }, { "bag", "LunchBag" }, { "crate", "Crate" },
        };

        /// <summary>What each part of a tool is made of, by its material's name in the model (jt_wood, jt_steel...): a matte
        /// material wearing that stuff's texture (Resources/JobTools/Tex, made by Tools/world/job_tool_textures.py), or its
        /// plain color when the picture is missing.</summary>
        static Material Stuff(string n)
        {
            n = n.ToLowerInvariant();
            if (n.Contains("wood_dark")) return Worn("wood_dark", "wood_dark", new Color(0.3f, 0.2f, 0.12f), 0f, 0.2f);
            if (n.Contains("crate")) return Worn("crate", "wood_crate", new Color(0.43f, 0.31f, 0.19f), 0f, 0.12f);
            if (n.Contains("wood")) return Worn("handle", "wood_handle", new Color(0.45f, 0.31f, 0.17f), 0f, 0.3f);
            if (n.Contains("steel")) return Worn("steel", "steel", new Color(0.32f, 0.32f, 0.34f), 0.8f, 0.45f);
            if (n.Contains("bristle")) return Worn("bristle", "bristle", new Color(0.12f, 0.09f, 0.06f), 0f, 0.05f);
            if (n.Contains("leather")) return Worn("leather", "leather", new Color(0.24f, 0.13f, 0.07f), 0f, 0.3f);
            if (n.Contains("cloth")) return Worn("cloth", "cloth", new Color(0.16f, 0.5f, 0.52f), 0f, 0.05f, new Color(0.2f, 0.62f, 0.64f));      // teal vet wrap: the white roll read as a blank nub (build 3710)
            if (n.Contains("galv")) return Worn("galv", "galv", new Color(0.6f, 0.62f, 0.64f), 0.7f, 0.45f);
            if (n.Contains("water")) return Plain("water", new Color(0.16f, 0.25f, 0.3f), 0f, 0.9f);
            if (n.Contains("hay_dark")) return Worn("hay_dark", "hay", new Color(0.5f, 0.43f, 0.2f), 0f, 0.03f, new Color(0.72f, 0.74f, 0.62f));
            if (n.Contains("hay")) return Worn("hay", "hay", new Color(0.66f, 0.55f, 0.27f), 0f, 0.03f);
            if (n.Contains("twine")) return Worn("twine", "twine", new Color(0.8f, 0.42f, 0.14f), 0f, 0.05f);
            return Worn("paper", "paper", new Color(0.62f, 0.47f, 0.31f), 0f, 0.08f);
        }

        /// <summary>A material with a texture of the tools' set on it. The picture carries the color, so the material is white
        /// (or a light shade over it); without the picture the plain color stands in.</summary>
        static Material Worn(string key, string picture, Color plain, float metal, float smooth, Color? shade = null)
        {
            key = "tool_" + key;
            if (mats.TryGetValue(key, out var have) && have != null) return have;
            var tex = Resources.Load<Texture2D>("JobTools/Tex/" + picture);
            var m = Plain(key, tex != null ? (shade ?? Color.white) : plain, metal, smooth);
            if (tex != null)
            {
                if (m.HasProperty("_BaseMap")) m.SetTexture("_BaseMap", tex);
                m.mainTexture = tex;
            }
            return m;
        }

        /// <summary>The model of a tool or load (Resources/JobTools, built by Tools/world/build_job_tools.py) under a holder at
        /// its grip, or null when it is not there. Also used by the build's still of the tools.</summary>
        public static GameObject Model(string name)
        {
            if (!Files.TryGetValue(name, out string file)) return null;
            var prefab = Resources.Load<GameObject>("JobTools/" + file);
            if (prefab == null) return null;
            var holder = new GameObject("JobHeld_" + name);
            var go = Instantiate(prefab, holder.transform);
            go.transform.localPosition = Vector3.zero;
            foreach (var c in go.GetComponentsInChildren<Collider>(true)) { if (Application.isPlaying) Destroy(c); else DestroyImmediate(c); }
            foreach (var r in go.GetComponentsInChildren<Renderer>(true))
            {
                var ms = r.sharedMaterials;
                for (int i = 0; i < ms.Length; i++) ms[i] = Stuff(ms[i] != null ? ms[i].name : "");
                r.sharedMaterials = ms;
            }
            return holder;
        }

        /// <summary>The hay a fork lifts: a small flake on its tines, shown from the lift until it flies off at the top of the
        /// toss. Without it the toss swung an empty fork (build 3738).</summary>
        static void ForkLoad(Transform fork)
        {
            // A loose forkful (HayWad: no twine, stalks standing out); the tied flake only if that model is missing.
            var hay = Model("wad");
            bool loose = hay != null;
            if (hay == null) hay = Model("hay");
            if (hay == null) return;
            hay.name = "ForkHay";
            hay.transform.SetParent(fork, false);
            hay.transform.localScale = Vector3.one * (loose ? 0.8f : 0.55f);
            hay.SetActive(false);
        }

        /// <summary>The water that leaves a tipped pail: a thin stream from its lip, shown only while it pours. Without it
        /// the pail tipped over the trough and nothing came out (build 3738).</summary>
        static void PourStream(Transform pail)
        {
            var go = GameObject.CreatePrimitive(PrimitiveType.Cylinder);
            go.name = "PourStream";
            var col = go.GetComponent<Collider>();
            if (col != null) { if (Application.isPlaying) Destroy(col); else DestroyImmediate(col); }
            var r = go.GetComponent<Renderer>();
            r.sharedMaterial = Plain("stream", new Color(0.74f, 0.85f, 0.9f), 0f, 0.92f);
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            go.transform.SetParent(pail, false);
            go.SetActive(false);
        }

        Transform MakeProp(string name)
        {
            var model = Model(name);
            if (model != null) { if (name == "fork") ForkLoad(model.transform); if (name == "bucket") PourStream(model.transform); return model.transform; }
            // No model in this build: plain stand-ins, so the task still shows something in the hands.
            var root = new GameObject("JobHeld_" + name).transform;
            switch (name)
            {
                case "fork":        // along local up: the grip end at the origin, the tines at the top
                    Part(root, PrimitiveType.Cylinder, new Vector3(0f, 0.6f, 0f), new Vector3(0.032f, 0.6f, 0.032f), Wood);
                    Part(root, PrimitiveType.Cube, new Vector3(0f, 1.2f, 0f), new Vector3(0.22f, 0.018f, 0.018f), Steel);
                    for (int i = 0; i < 4; i++) Part(root, PrimitiveType.Cylinder, new Vector3(-0.1f + i * 0.0667f, 1.32f, 0.02f), new Vector3(0.012f, 0.125f, 0.012f), Steel, new Vector3(10f, 0f, 0f));
                    break;
                case "brush":
                    Part(root, PrimitiveType.Cube, Vector3.zero, new Vector3(0.075f, 0.03f, 0.17f), Wood);
                    Part(root, PrimitiveType.Cube, new Vector3(0f, -0.028f, 0f), new Vector3(0.07f, 0.03f, 0.16f), Plain("bristle", new Color(0.2f, 0.16f, 0.1f), 0f, 0.05f));
                    break;
                case "hammer":      // the grip at the origin, the head up the handle
                    Part(root, PrimitiveType.Cylinder, new Vector3(0f, 0.13f, 0f), new Vector3(0.026f, 0.16f, 0.026f), Wood);
                    Part(root, PrimitiveType.Cube, new Vector3(0f, 0.3f, 0.01f), new Vector3(0.036f, 0.04f, 0.11f), Steel);
                    break;
                case "bucket":      // hangs from the hand at the origin
                    Part(root, PrimitiveType.Cylinder, new Vector3(0f, -0.32f, 0f), new Vector3(0.27f, 0.13f, 0.27f), Plain("pail", new Color(0.55f, 0.57f, 0.58f), 0.7f, 0.5f));
                    Part(root, PrimitiveType.Cylinder, new Vector3(0f, -0.2f, 0f), new Vector3(0.245f, 0.006f, 0.245f), Plain("water", new Color(0.2f, 0.3f, 0.36f), 0f, 0.85f));
                    Part(root, PrimitiveType.Cube, new Vector3(0.13f, -0.1f, 0f), new Vector3(0.006f, 0.2f, 0.01f), Steel, new Vector3(0f, 0f, -34f));
                    Part(root, PrimitiveType.Cube, new Vector3(-0.13f, -0.1f, 0f), new Vector3(0.006f, 0.2f, 0.01f), Steel, new Vector3(0f, 0f, 34f));
                    break;
                case "hay":
                    Part(root, PrimitiveType.Cube, Vector3.zero, new Vector3(0.5f, 0.17f, 0.36f), Plain("hay", new Color(0.78f, 0.66f, 0.34f), 0f, 0.03f));
                    Part(root, PrimitiveType.Cube, new Vector3(0.12f, 0f, 0f), new Vector3(0.012f, 0.175f, 0.365f), Plain("twine", new Color(0.85f, 0.45f, 0.15f), 0f));
                    Part(root, PrimitiveType.Cube, new Vector3(-0.12f, 0f, 0f), new Vector3(0.012f, 0.175f, 0.365f), Plain("twine", new Color(0.85f, 0.45f, 0.15f), 0f));
                    break;
                case "bag":         // a paper bag, held by its rolled top at the origin
                    Part(root, PrimitiveType.Cube, new Vector3(0f, -0.15f, 0f), new Vector3(0.2f, 0.26f, 0.12f), Plain("paper", new Color(0.72f, 0.58f, 0.4f), 0f, 0.05f));
                    break;
                default:            // a crate: the real one from the yard when there is one
                    var copy = CopyNear(new[] { "GrapeCrate", "H_wooden_crate_01" }, 0.46f);
                    if (copy != null) { Destroy(root.gameObject); copy.name = "JobHeld_" + name; return copy; }
                    Part(root, PrimitiveType.Cube, Vector3.zero, new Vector3(0.44f, 0.26f, 0.32f), Wood);
                    break;
            }
            return root;
        }

        void Carry(string name)
        {
            name = name ?? "";
            if (name == propName) return;
            if (prop != null) Destroy(prop.gameObject);
            prop = null;
            propName = name;
            carried = name;
        }

        static bool TwoHands(string p) => p == "crate" || p == "hay";

        /// <summary>The tool a kind of work is done with, or null for bare hands (or what you carry).</summary>
        static string ToolOf(string move) => move == "fork" ? "fork" : move == "brush" ? "brush" : move == "hammer" || move == "nail" ? "hammer" : null;

        // ------------------------------------------------------------------ the pose

        Transform fig, armL, foreL, handL, armR, foreR, handR, spine, chest, hips, thighL, shinL, footL, thighR, shinR, footR;
        Animator anim;
        Transform toolT;
        string toolName = "";
        float blend;

        void FindBones()
        {
            fig = player != null ? player.riderFigure : null;
            BonesOf(fig);
        }

        void BonesOf(Transform f)
        {
            fig = f;
            if (fig == null) return;
            anim = fig.GetComponentInChildren<Animator>(true);
            if (anim == null || !anim.isHuman) { handR = null; return; }
            armL = anim.GetBoneTransform(HumanBodyBones.LeftUpperArm); foreL = anim.GetBoneTransform(HumanBodyBones.LeftLowerArm); handL = anim.GetBoneTransform(HumanBodyBones.LeftHand);
            armR = anim.GetBoneTransform(HumanBodyBones.RightUpperArm); foreR = anim.GetBoneTransform(HumanBodyBones.RightLowerArm); handR = anim.GetBoneTransform(HumanBodyBones.RightHand);
            spine = anim.GetBoneTransform(HumanBodyBones.Spine);
            chest = anim.GetBoneTransform(HumanBodyBones.Chest) ?? spine;
            hips = anim.GetBoneTransform(HumanBodyBones.Hips);
            thighL = anim.GetBoneTransform(HumanBodyBones.LeftUpperLeg); shinL = anim.GetBoneTransform(HumanBodyBones.LeftLowerLeg); footL = anim.GetBoneTransform(HumanBodyBones.LeftFoot);
            thighR = anim.GetBoneTransform(HumanBodyBones.RightUpperLeg); shinR = anim.GetBoneTransform(HumanBodyBones.RightLowerLeg); footR = anim.GetBoneTransform(HumanBodyBones.RightFoot);
        }

        static readonly HumanBodyBones[][] FingersL =
        {
            new[] { HumanBodyBones.LeftIndexProximal, HumanBodyBones.LeftIndexIntermediate, HumanBodyBones.LeftIndexDistal },
            new[] { HumanBodyBones.LeftMiddleProximal, HumanBodyBones.LeftMiddleIntermediate, HumanBodyBones.LeftMiddleDistal },
            new[] { HumanBodyBones.LeftRingProximal, HumanBodyBones.LeftRingIntermediate, HumanBodyBones.LeftRingDistal },
            new[] { HumanBodyBones.LeftLittleProximal, HumanBodyBones.LeftLittleIntermediate, HumanBodyBones.LeftLittleDistal },
        };
        static readonly HumanBodyBones[][] FingersR =
        {
            new[] { HumanBodyBones.RightIndexProximal, HumanBodyBones.RightIndexIntermediate, HumanBodyBones.RightIndexDistal },
            new[] { HumanBodyBones.RightMiddleProximal, HumanBodyBones.RightMiddleIntermediate, HumanBodyBones.RightMiddleDistal },
            new[] { HumanBodyBones.RightRingProximal, HumanBodyBones.RightRingIntermediate, HumanBodyBones.RightRingDistal },
            new[] { HumanBodyBones.RightLittleProximal, HumanBodyBones.RightLittleIntermediate, HumanBodyBones.RightLittleDistal },
        };

        /// <summary>Closes a hand's fingers around what it holds (0 open to 1 a fist); the build's task stills showed flat,
        /// open hands on every handle. The palm's side is worked out from the knuckles, so it suits any human figure.</summary>
        void Grip(bool left, float amount)
        {
            if (anim == null || amount <= 0.01f) return;
            Transform hand = left ? handL : handR;
            var fingers = left ? FingersL : FingersR;
            Transform index = anim.GetBoneTransform(fingers[0][0]), little = anim.GetBoneTransform(fingers[3][0]);
            if (hand == null || index == null || little == null) return;
            // Back of the right hand is index x little; the left hand is its mirror.
            Vector3 palm = Vector3.Cross(index.position - hand.position, little.position - hand.position).normalized * (left ? 1f : -1f);
            if (palm.sqrMagnitude < 0.5f) return;
            float[] curl = { 62f, 70f, 45f };
            foreach (var f in fingers)
            {
                for (int k = 0; k < 3; k++)
                {
                    Transform b = anim.GetBoneTransform(f[k]);
                    if (b == null) continue;
                    Transform next = k < 2 ? anim.GetBoneTransform(f[k + 1]) : null;
                    Vector3 along = next != null ? next.position - b.position : b.position - b.parent.position;
                    Vector3 axis = Vector3.Cross(along, palm);
                    if (axis.sqrMagnitude < 1e-10f) continue;
                    b.rotation = Quaternion.AngleAxis(curl[k] * amount, axis.normalized) * b.rotation;
                }
            }
        }

        /// <summary>Bends the knees for low work: the hips sink (and sit back a little) while the feet stay where they stand.
        /// Without it a deep bend was all back and straight legs (seen in the build's task stills).</summary>
        /// <summary>Knees bend to lower the hips; stride sets the left foot ahead and the right foot back (work done with a
        /// swing, B1984: feet side by side under a hay fork read as a mannequin), wide spreads the feet.</summary>
        void Crouch(float down, Vector3 F, Vector3 U, float stride = 0f, float wide = 0f)
        {
            if (down <= 0.001f || hips == null || thighL == null || shinL == null || footL == null || thighR == null || shinR == null || footR == null) return;
            Vector3 fl = footL.position, fr = footR.position;
            Quaternion ql = footL.rotation, qr = footR.rotation;
            Vector3 Rt = Vector3.Cross(U, F);
            fl += F * (stride * 0.55f) - Rt * wide;
            fr += -F * (stride * 0.45f) + Rt * wide;
            hips.position += -U * down - F * (down * 0.22f);       // 0.45 back read as sitting on a chair that is not there
            for (int k = 0; k < 2; k++)
            {
                CityLife.CityPlay.IK(thighL, shinL, footL, fl, F);
                CityLife.CityPlay.IK(thighR, shinR, footR, fr, F);
            }
            footL.rotation = ql; footR.rotation = qr;
        }

        void Reach(bool left, Vector3 target, float w)
        {
            Transform arm = left ? armL : armR, fore = left ? foreL : foreR, hand = left ? handL : handR;
            if (arm == null || fore == null || hand == null) return;
            Vector3 pole = -Vector3.up * 0.7f - fig.forward * 0.35f + fig.right * (left ? -0.45f : 0.45f);
            for (int k = 0; k < 2; k++) CityLife.CityPlay.IK(arm, fore, hand, Vector3.Lerp(hand.position, target, w), pole);
        }

        void LateUpdate()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            if (player == null) return;
            if (fig == null || handR == null || player.riderFigure != fig) FindBones();
            LeadHorse();
            bool onFoot = !player.Riding && player.isActiveAndEnabled && !player.Swimming && fig != null && handR != null;
            var g = On ? legs[at] : null;
            bool work = onFoot && working && g != null && g.move != null;
            blend = Mathf.MoveTowards(blend, work ? 1f : 0f, Time.deltaTime * 4f);

            // The tool of the work in hand; otherwise what you carry.
            string tool = work ? g.tool ?? ToolOf(g.move) : null;
            if ((tool ?? "") != toolName)
            {
                if (toolT != null) Destroy(toolT.gameObject);
                toolT = null;
                toolName = tool ?? "";
            }
            if (toolName.Length > 0 && toolT == null) toolT = MakeProp(toolName);
            if (propName.Length > 0 && prop == null) prop = MakeProp(propName);
            if (prop != null) prop.gameObject.SetActive(onFoot);
            if (!onFoot) { if (toolT != null) toolT.gameObject.SetActive(false); return; }

            Vector3 P = fig.position, F = fig.forward, R = fig.right, U = Vector3.up;
            if (work && blend > 0f)
            {
                // Face what you work on.
                Vector3 look = float.IsNaN(g.lo) ? stopPos : spot(g.lo, g.ls);
                if (Flat(look - P).magnitude > 0.5f) player.TurnTo(look, Mathf.Clamp01(Time.deltaTime * 6f));
                Pose(g.move, workT, g.height, P, F, R, U);
            }
            else if (propName.Length > 0 && prop != null) HoldLoad(P, F, R, U);
            else if (led != null && !goingHome) LeadHand(P, R, U);
        }

        /// <summary>Leading a horse (B1984): the rope hand is carried at the hip, held out a little toward the horse's head,
        /// fingers closed on the rope. A hand hanging straight down with a rope out of it read as nobody holding it.</summary>
        void LeadHand(Vector3 P, Vector3 R, Vector3 U)
        {
            // Build 3710 showed the arm stuck out stiff at 0.2 m toward the horse: the hand now rides just off the hip with the
            // elbow bent, and gives only a hand's width toward the horse's head.
            Vector3 hold = P + U * 0.97f + R * 0.21f;
            Vector3 to = (ledHead != null ? ledHead.position : led.position + U * 1.4f) - hold;
            to.y = Mathf.Clamp(to.y, -0.1f, 0.25f);
            if (to.sqrMagnitude > 0.01f) hold += to.normalized * 0.09f;
            Reach(false, hold, 1f);
            Grip(false, 0.95f);
        }

        /// <summary>What you carry between spots: a crate or a flake in both arms, anything else hanging from the right hand.</summary>
        void HoldLoad(Vector3 P, Vector3 F, Vector3 R, Vector3 U)
        {
            {
                if (TwoHands(propName))
                {
                    Vector3 mid = P + U * 1.0f + F * 0.33f;
                    float half = propName == "hay" ? 0.25f : 0.22f;
                    Reach(true, mid - R * half, 1f); Reach(false, mid + R * half, 1f);
                    Grip(true, 0.45f); Grip(false, 0.45f);
                    prop.SetPositionAndRotation((handL.position + handR.position) * 0.5f + F * 0.04f, Quaternion.LookRotation(F, U));
                }
                else if (propName == "fork") { Grip(false, 0.95f); prop.SetPositionAndRotation(handR.position - U * 0.55f, Quaternion.LookRotation(F, U)); }
                else
                {
                    // A full pail pulls the shoulder down and the body leans a little away from it (B1984: you stood ramrod straight).
                    if (propName == "bucket" && spine != null) spine.rotation = Quaternion.AngleAxis(5f, F) * spine.rotation;
                    Grip(false, 0.95f); prop.SetPositionAndRotation(handR.position - U * (propName == "bucket" ? 0.02f : 0.03f), Quaternion.LookRotation(F, U));
                }
            }
        }

        /// <summary>Your hands at the work, t seconds in: a bend of the back, then both arms reach to where the work is.</summary>
        void Pose(string move, float t, float h, Vector3 P, Vector3 F, Vector3 R, Vector3 U)
        {
            float w = blend, ph = t * Mathf.PI * 2f;
            float bend = 0f;
            Vector3 l = Vector3.zero, r = Vector3.zero;
            bool useL = true, useR = true;
            Vector3 at_ = P + U * h + F * 0.45f;
            switch (move)
            {
                case "fork":
                {
                    // Scoop low in front, lift and toss to the side: one go in 1.8 s.
                    float u = (t % 1.8f) / 1.8f;
                    float lift = u < 0.45f ? 0f : u < 0.75f ? Mathf.SmoothStep(0f, 1f, (u - 0.45f) / 0.3f) : 1f - Mathf.SmoothStep(0f, 1f, (u - 0.75f) / 0.25f);
                    float push = u < 0.45f ? Mathf.Sin(u / 0.45f * Mathf.PI) : 0f;
                    bend = Mathf.Lerp(36f, 16f, lift);      // still leaning into the load at the top: upright at 8 read as holding nothing
                    // The fore hand goes low so the tines reach the ground at the scoop (build 3713: the fork lay level at the
                    // waist, over the hay), and high at the toss so the load goes up and over.
                    // (build 3729: at 1.22 m the toss held the arm out stiff at shoulder height; a toss ends at the chest)
                    // (build 3738: with both hands near chest height the fork lay level and the toss read as pointing; the fore
                    // hand now ends higher and nearer, elbow bent, and the rear hand drops to the hip, so the tines tip up and over)
                    l = P + U * Mathf.Lerp(0.56f, 1.18f, lift) + F * (Mathf.Lerp(0.6f, 0.38f, lift) + push * 0.12f) - R * Mathf.Lerp(0.05f, 0.32f, lift);
                    r = P + U * Mathf.Lerp(1.0f, 0.86f, lift) + F * (Mathf.Lerp(0.12f, 0.08f, lift) + push * 0.1f) + R * Mathf.Lerp(0.2f, 0.12f, lift);
                    break;
                }
                case "brush":
                    bend = 6f;
                    r = at_ + R * (Mathf.Sin(ph * 0.9f) * 0.24f) + U * (Mathf.Cos(ph * 0.9f) * 0.05f);
                    l = at_ - R * 0.32f + U * 0.1f;
                    break;
                case "low":         // both hands down at a hoof or a leg, one working round the other
                    bend = 58f;
                    l = at_ - R * 0.1f;
                    r = at_ + R * 0.1f + U * (Mathf.Sin(ph * 0.8f) * 0.07f) + F * (Mathf.Cos(ph * 0.8f) * 0.06f);
                    break;
                case "hammer":
                case "nail":
                {
                    bend = move == "nail" ? 56f : 18f;
                    float u = (t % 0.75f) / 0.75f;
                    float up = u < 0.6f ? Mathf.SmoothStep(0f, 1f, u / 0.6f) : 1f - (u - 0.6f) / 0.4f;      // raise, then strike
                    l = at_ - R * 0.14f + F * 0.05f - U * 0.13f;      // the near hand down on the anvil's face, holding the shoe (0.04 left it a hand's width above, build 3737)
                    r = at_ + R * 0.1f + U * (0.1f + up * (move == "nail" ? 0.22f : 0.36f)) - F * (up * 0.08f);
                    break;
                }
                case "counter":
                    bend = 8f;
                    l = at_ - R * 0.16f + F * (Mathf.Sin(ph * 0.5f) * 0.07f);
                    r = at_ + R * 0.16f + F * (Mathf.Sin(ph * 0.5f + 2f) * 0.07f) + U * (Mathf.Max(0f, Mathf.Sin(ph * 0.5f + 2f)) * 0.05f);
                    break;
                case "high":
                    l = at_ - R * 0.2f + U * (Mathf.Sin(ph * 0.45f) * 0.14f) - F * 0.1f;
                    r = at_ + R * 0.2f + U * (Mathf.Sin(ph * 0.45f + 1.4f) * 0.14f) - F * 0.1f;
                    break;
                case "pour":
                    bend = 26f;
                    // Reached out over what you fill: at 0.45 m the tipped pail's mouth stayed short of the trough (build 3737).
                    l = at_ + F * 0.2f - R * 0.17f - U * (Mathf.Clamp01(t * 0.8f) * 0.1f);
                    r = at_ + F * 0.2f + R * 0.17f + U * (Mathf.Clamp01(t * 0.8f) * 0.12f);
                    break;
                case "scoop":
                {
                    bend = 34f;
                    float u = 0.5f - 0.5f * Mathf.Cos(ph * 0.6f);
                    r = at_ + R * 0.08f - U * (u * 0.28f);
                    l = at_ - R * 0.2f + U * 0.05f;
                    break;
                }
                case "give":
                    bend = 6f;
                    l = at_ - R * 0.12f + F * 0.08f;
                    r = at_ + R * 0.12f + F * 0.08f;
                    break;
                default:            // "listen": one hand laid on the horse, quite still
                    bend = 14f;
                    r = at_ + F * 0.06f;
                    useL = false;
                    break;
            }
            // Low work is done with the knees as well as the back.
            float sink = move == "low" || move == "nail" ? Mathf.Lerp(0.3f, 0.16f, Mathf.InverseLerp(0.3f, 0.6f, h)) : move == "scoop" ? 0.12f : move == "pour" ? 0.08f : move == "fork" ? bend / 32f * 0.06f + 0.04f : 0f;      // the stride needs the hips a little lower
            Crouch(sink * w, F, U, (move == "fork" ? 0.36f : move == "pour" ? 0.24f : 0f) * w, (move == "fork" || move == "hammer" ? 0.05f : move == "low" || move == "nail" ? 0.07f : 0f) * w);
            if (spine != null && bend > 0f) spine.rotation = Quaternion.AngleAxis(bend * w, R) * spine.rotation;
            if (useL) Reach(true, l, w);
            if (useR) Reach(false, r, w);
            // Fingers close on the tool or the load; an empty hand at work is half closed, not flat.
            bool both = toolName == "fork" || prop != null && TwoHands(propName) && (move == "give" || move == "counter" || move == "pour");
            Grip(false, (toolName.Length > 0 || prop != null && move == "pour" ? 0.95f : 0.4f) * w);
            Grip(true, (both ? toolName == "fork" ? 0.95f : 0.45f : 0.35f) * w);

            // The tool lies in the hands where they ended up; a load is poured, handed over, or waits on the ground.
            if (toolT != null)
            {
                toolT.gameObject.SetActive(true);
                if (toolName == "fork")
                {
                    Vector3 along = handL.position - handR.position;
                    if (along.sqrMagnitude < 0.0004f) along = F;
                    along.Normalize();
                    toolT.SetPositionAndRotation(handR.position - along * 0.12f, Quaternion.LookRotation(Vector3.Cross(R, along), along));
                    var hay = toolT.Find("ForkHay");
                    if (hay != null)
                    {
                        // On the tines from the lift to the top of the toss, lying flat on whichever side of them faces up.
                        float u = (t % 1.8f) / 1.8f;
                        hay.gameObject.SetActive(move == "fork" && u > 0.42f && u < 0.8f);
                        bool faceUp = toolT.forward.y > 0f;
                        hay.localPosition = new Vector3(0f, 1.33f, faceUp ? 0.05f : -0.05f);
                        hay.localRotation = Quaternion.Euler(faceUp ? 90f : -90f, 0f, 0f) * Quaternion.Euler(0f, 25f, 0f);
                    }
                }
                else if (toolName == "brush") toolT.SetPositionAndRotation(handR.position + F * 0.05f, Quaternion.LookRotation(R, -F));
                else if (toolName == "rasp")
                {
                    // Across the hoof, pushed to and fro by the hand that works.
                    Vector3 blade = (F * 0.5f - R * 0.85f).normalized;
                    toolT.SetPositionAndRotation(handR.position, Quaternion.LookRotation(U, blade));
                }
                else if (toolName == "bandage") toolT.SetPositionAndRotation(handR.position + F * 0.03f - U * 0.02f, Quaternion.LookRotation(F, U));
                else
                {
                    // The hammer's handle rides the forearm's line, head toward the work.
                    Vector3 fore = (handR.position - foreR.position).normalized;
                    Vector3 handle = (fore * 0.4f + U * 0.9f - F * 0.1f).normalized;
                    toolT.SetPositionAndRotation(handR.position - handle * 0.05f, Quaternion.LookRotation(Vector3.Cross(R, handle), handle));
                }
            }
            if (prop != null)
            {
                Vector3 mid = (handL.position + handR.position) * 0.5f;
                if (move == "pour") prop.SetPositionAndRotation(TwoHands(propName) ? mid : handR.position, Quaternion.AngleAxis(Mathf.Clamp01(t * 0.8f) * 55f, R) * Quaternion.LookRotation(F, U));
                else if (move == "give" || move == "counter" && TwoHands(propName)) prop.SetPositionAndRotation(TwoHands(propName) ? mid + F * 0.04f : handR.position - U * 0.03f, Quaternion.LookRotation(F, U));
                // The pail you dip hangs from your right hand, tipped toward the water (build 3770: it stood on the ground
                // in the trough's footprint while your hands dipped nothing).
                else if (move == "scoop" && propName == "bucket") prop.SetPositionAndRotation(handR.position + F * 0.1f - U * 0.03f, Quaternion.AngleAxis(30f, R) * Quaternion.LookRotation(F, U));
                else
                {
                    // A load you are lifting lies under your hands; one you set down to work waits beside you.
                    Vector3 down = lifting ? new Vector3(mid.x, 0f, mid.z) : P + F * 0.75f + R * 0.45f;
                    down.y = P.y + (propName == "bucket" ? 0.36f : propName == "fork" ? 0.02f : 0.14f);
                    prop.SetPositionAndRotation(down, propName == "fork" ? Quaternion.LookRotation(U, F) : Quaternion.LookRotation(F, U));
                }
                var stream = prop.Find("PourStream");
                if (stream != null)
                {
                    // Straight down from the lip (the rim is 0.155 m under the grip, 0.138 m out) to about trough height.
                    bool pours = move == "pour" && t * 0.8f > 0.6f;
                    stream.gameObject.SetActive(pours);
                    if (pours)
                    {
                        Vector3 lip = prop.TransformPoint(new Vector3(0f, -0.155f, 0.136f));
                        float len = Mathf.Clamp(lip.y - (P.y + 0.34f), 0.08f, 0.8f);
                        stream.SetPositionAndRotation(lip - U * (len * 0.5f), Quaternion.identity);
                        stream.localScale = new Vector3(0.026f, len * 0.5f, 0.02f);
                    }
                }
            }
        }

        /// <summary>For the build's stills, where no game runs: stands a figure at a kind of work t seconds in (or, with no
        /// move, carrying a load) with the tool in its hands. Returns what it made, for the caller to remove.</summary>
        public static List<GameObject> StillPose(Transform figure, string move, float t, float height, string tool, string carry, bool lift = false)
        {
            var made = new List<GameObject>();
            var go = new GameObject("JobTaskStill");
            made.Add(go);
            var jt = go.AddComponent<JobTask>();
            jt.BonesOf(figure);
            if (jt.fig == null || jt.handR == null || jt.handL == null) return made;
            jt.blend = 1f;
            jt.toolName = tool ?? (move != null ? ToolOf(move) : null) ?? "";
            if (jt.toolName.Length > 0) { jt.toolT = jt.MakeProp(jt.toolName); if (jt.toolT != null) made.Add(jt.toolT.gameObject); }
            jt.propName = carry ?? "";
            jt.lifting = lift;
            if (jt.propName.Length > 0) { jt.prop = jt.MakeProp(jt.propName); if (jt.prop != null) made.Add(jt.prop.gameObject); }
            Vector3 P = figure.position, F = figure.forward, R = figure.right, U = Vector3.up;
            if (move != null) jt.Pose(move, t, height, P, F, R, U);
            else if (jt.prop != null) jt.HoldLoad(P, F, R, U);
            jt.toolT = null; jt.prop = null;        // the caller's to remove
            return made;
        }

        /// <summary>A coworker's hands at their own work (B1984: the vineyard pickers stood idle at the vines): a helper that
        /// poses another person's arms with the same reach as yours, every frame WorkNow is called. It does no task itself.</summary>
        public static JobTask Worker(Transform figure)
        {
            var go = new GameObject("JobTaskWorker") { hideFlags = HideFlags.DontSave };
            go.transform.SetParent(figure, false);
            var jt = go.AddComponent<JobTask>();
            jt.BonesOf(figure);
            jt.blend = 1f;
            jt.toolName = "";
            jt.propName = "";
            return jt.handR != null && jt.handL != null ? jt : null;
        }

        /// <summary>Poses the worker's arms at a move, t seconds in, with the hands at height h (after the animation).</summary>
        public void WorkNow(string move, float t, float h)
        {
            if (fig == null || handR == null) return;
            Pose(move, t, h, fig.position, fig.forward, fig.right, Vector3.up);
        }

        /// <summary>For the build's stills: the lead rope from a figure's right hand to a horse's head, as when you lead it.
        /// Returns what it made, for the caller to remove.</summary>
        public static List<GameObject> StillLead(Transform figure, Transform horse)
        {
            var made = new List<GameObject>();
            var go = new GameObject("JobTaskStillLead");
            made.Add(go);
            var jt = go.AddComponent<JobTask>();
            jt.BonesOf(figure);
            if (jt.handR == null || horse == null) return made;
            jt.led = horse;
            foreach (var t in horse.GetComponentsInChildren<Transform>())
            {
                string n = t.name.ToLowerInvariant();
                if (n.Contains("head") && !n.Contains("end") && (jt.ledHead == null || n.Length < jt.ledHead.name.Length)) jt.ledHead = t;
            }
            jt.LeadHand(figure.position, figure.right, Vector3.up);
            jt.DrawRope(true);
            if (jt.rope != null) made.Add(jt.rope.gameObject);
            jt.rope = null; jt.led = null;
            return made;
        }

        void OnDestroy()
        {
            if (prop != null) Destroy(prop.gameObject);
            if (toolT != null) Destroy(toolT.gameObject);
            if (rope != null) Destroy(rope.gameObject);
        }
    }
}
