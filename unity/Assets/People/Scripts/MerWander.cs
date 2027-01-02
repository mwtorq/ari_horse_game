using UnityEngine;

namespace People
{
    /// <summary>
    /// Merfolk behaviour (hidden underwater city): hover upright (Idle clip, tail beating slowly), then swim to a
    /// random point within <see cref="radius"/> of home and up to <see cref="heightRange"/> above or below it, and
    /// hover again. The Swim clip already lays the body horizontal, head forward, so this only turns and moves the
    /// root. Speed feeds the animator (Idle/Swim states from PeopleBuilder). Nothing runs far from the camera.
    /// </summary>
    public class MerWander : MonoBehaviour
    {
        public float radius = 12f;
        public float heightRange = 2.5f;
        public float swimSpeed = 1.6f;
        public Vector2 hoverSeconds = new Vector2(3f, 9f);
        public float activeDistance = 120f;
        [Tooltip("When the player comes this close (m, across), the merperson swims over and hovers face to face, in talk reach.")]
        public float meetDistance = 14f;

        Vector3 home, target;
        float wait;
        bool swimming;
        Animator anim;
        static readonly int SpeedId = Animator.StringToHash("Speed");
        // Model height above and below the root, measured once, so the merperson can hover with their face at the
        // player's face height and the tail clear of the sea floor (B573: they swam too high to talk to).
        float top = 1.7f, bottom = 0f;
        bool meeting;
        /// <summary>Has come over to the player to talk (MerFace smiles then).</summary>
        public bool Meeting => meeting;
        const int MeetAtOnce = 3;
        static Transform player; static float playerLookAt = -10f;
        // Every merperson in the scene, so they keep apart and share out the places around the player.
        static readonly System.Collections.Generic.List<MerWander> All = new System.Collections.Generic.List<MerWander>();
        [Tooltip("Merfolk keep at least this far apart (m), and at least this far from the camera.")]
        public float personalSpace = 1.6f;

        // Good company, never in the way (user, Dec 26: "at Kelp Stables, Proteus keeps getting in my way"; B1671): a
        // visit lasts a little while and then they leave you be, nobody greets you in front of the horses, nobody drifts
        // into the stables, and whoever is ahead of you when you swim off moves aside.
        const float VisitSeconds = 14f, RestSeconds = 60f, StableRadius = 13f;
        const string Stables = "Kelp Stables";
        float visited, restUntil;
        static bool stablesLooked; static Vector2 stables; static bool stablesKnown;
        static int moveFrame = -1; static Vector3 playerWas, playerGoes;

        static bool ByStables(Vector3 p, float reach)
        {
            if (!stablesLooked)
            {
                var map = Object.FindFirstObjectByType<World.WorldMap>(FindObjectsInactive.Include);
                stablesLooked = map != null;
                if (map != null && map.places != null)
                    foreach (var at in map.places)
                        if (at != null && at.name == Stables) { stables = new Vector2(at.x, at.z); stablesKnown = true; }
            }
            return stablesKnown && (new Vector2(p.x, p.z) - stables).sqrMagnitude < reach * reach;
        }

        /// <summary>Where the player is going, m/s across, smoothed; measured once a frame for everyone.</summary>
        static Vector3 Goes(Transform p)
        {
            if (moveFrame == Time.frameCount) return playerGoes;
            Vector3 now = p.position, v = (now - playerWas) / Mathf.Max(0.001f, Time.deltaTime);
            v.y = 0f;
            if (moveFrame != Time.frameCount - 1 || v.sqrMagnitude > 400f) v = Vector3.zero;      // the first look, or a teleport
            playerGoes = Vector3.Lerp(playerGoes, v, 1f - Mathf.Exp(-6f * Time.deltaTime));
            playerWas = now;
            moveFrame = Time.frameCount;
            return playerGoes;
        }

        /// <summary>Ahead of the player as they swim along: to the side and out of the way, looking at them. True while at it.</summary>
        bool StepAside(Transform p)
        {
            var go = Goes(p);
            float pace = go.magnitude;
            if (pace < 0.8f) return false;
            var way = go / pace;
            var rel = transform.position - p.position;
            if (Mathf.Abs(rel.y) > 3.5f) return false;
            rel.y = 0f;
            float ahead = Vector3.Dot(rel, way);
            var off = rel - way * ahead;
            if (ahead < -0.5f || ahead > 4f + pace * 1.5f || off.magnitude > 2f) return false;
            var aside = off.sqrMagnitude > 0.01f ? off.normalized : Vector3.Cross(Vector3.up, way) * (GetInstanceID() % 2 == 0 ? 1f : -1f);
            transform.position += aside * swimSpeed * 1.8f * Time.deltaTime;
            Turn(-rel, 120f);
            SetSpeed(0f);
            KeepApart();
            return true;
        }

        void Turn(Vector3 to, float degrees)
        {
            to.y = 0f;
            if (to.sqrMagnitude > 0.01f)
                transform.rotation = Quaternion.RotateTowards(transform.rotation, Quaternion.LookRotation(to.normalized, Vector3.up), degrees * Time.deltaTime);
        }

        void Leave(float rest)
        {
            if (meeting) { swimming = false; wait = Random.Range(0.5f, 2f); }
            meeting = false;
            visited = 0f;
            restUntil = Mathf.Max(restUntil, Time.time + rest);
        }

        void OnEnable() { if (!All.Contains(this)) All.Add(this); }
        void OnDisable() { All.Remove(this); }

        void Start()
        {
            anim = GetComponent<Animator>();
            // Each at their own point in the stroke and their own pace, so a group never beats its tails in step.
            if (anim != null && anim.runtimeAnimatorController != null)
            {
                anim.speed = Random.Range(0.88f, 1.12f);
                anim.Play(0, 0, Random.value);
            }
            home = transform.position;
            wait = Random.Range(0.5f, hoverSeconds.y);
            var rs = GetComponentsInChildren<Renderer>();
            if (rs.Length > 0)
            {
                var b = rs[0].bounds;
                foreach (var r in rs) b.Encapsulate(r.bounds);
                top = b.max.y - transform.position.y; bottom = transform.position.y - b.min.y;
            }
        }

        /// <summary>The player (Ranch.RanchPlayer, found by name so People does not depend on Ranch at compile time).</summary>
        static Transform Player()
        {
            if (player != null || Time.time < playerLookAt) return player;
            playerLookAt = Time.time + 3f;
            foreach (var asm in System.AppDomain.CurrentDomain.GetAssemblies())
            {
                var t = asm.GetType("Ranch.RanchPlayer");
                if (t == null) continue;
                var o = Object.FindFirstObjectByType(t) as Component;
                if (o != null) player = o.transform;
                break;
            }
            return player;
        }

        /// <summary>Swim over to the player when they are near and hover face to face, within talk reach. True while meeting.</summary>
        bool Meet()
        {
            var p = Player();
            if (p == null) return false;
            if (StepAside(p)) return true;
            var d = p.position - transform.position; d.y = 0f;
            float across = d.magnitude;
            // At the stables the horses are what you came for: nobody comes over.
            if (ByStables(p.position, StableRadius)) { Leave(0f); return false; }
            if (meeting && visited > VisitSeconds) Leave(RestSeconds);
            // Said hello already: they go on with their day, but turn to you if you come up to them.
            if (Time.time < restUntil)
            {
                if (across > 3.5f || swimming) return false;
                Turn(d, 120f);
                SetSpeed(0f);
                KeepApart();
                return true;
            }
            if (across > (meeting ? meetDistance + 4f : meetDistance))
            {
                if (meeting) { meeting = false; swimming = false; wait = Random.Range(2f, 5f); }
                return false;
            }
            // The nearest merperson takes a place beside the way ahead as the camera sees it, so they are never between the
            // camera and the player and the way on stays open (B1671); the others take places farther round either side
            // (B573 follow-up: two merfolk met the player at the same spot and swam through each other).
            int slot = 0;
            foreach (var o in All)
            {
                if (o == this || o == null || !o.meeting) continue;
                var od = p.position - o.transform.position; od.y = 0f;
                if (od.sqrMagnitude < across * across || (Mathf.Approximately(od.sqrMagnitude, across * across) && o.GetInstanceID() < GetInstanceID())) slot++;
            }
            // Three at most come over to talk; the rest go on with their day (B1574, now that many live there).
            if (slot >= MeetAtOnce)
            {
                if (meeting) { meeting = false; swimming = false; wait = Random.Range(0.5f, 2f); }
                return false;
            }
            meeting = true;
            var cam = Camera.main;
            var front = cam != null ? p.position - cam.transform.position : -p.forward;
            front.y = 0f;
            front = front.sqrMagnitude > 0.01f ? front.normalized : Vector3.forward;
            float ang = slot == 0 ? 42f : slot == 1 ? -42f : 88f;
            var side = Quaternion.Euler(0f, ang, 0f) * front;
            var spot = p.position + side * 2.4f;
            float floor = SeaFloor(new Vector3(spot.x, p.position.y + 1.5f, spot.z));
            spot.y = Mathf.Max(p.position.y + 1.65f - top + 0.1f, floor + bottom + 0.15f);
            var to = spot - transform.position;
            float dist = to.magnitude;
            var look = new Vector3(d.x, 0f, d.z);
            var flat = new Vector3(to.x, 0f, to.z);
            // Face the way while swimming over, then turn to the player and hover.
            var face = dist > 1.2f && flat.sqrMagnitude > 0.04f ? flat : look;
            if (face.sqrMagnitude > 0.01f)
                transform.rotation = Quaternion.RotateTowards(transform.rotation, Quaternion.LookRotation(face.normalized, Vector3.up), 120f * Time.deltaTime);
            float speed = dist > 0.25f ? swimSpeed * Mathf.Clamp01(dist / 1.5f + 0.2f) : 0f;
            if (dist > 0.01f) transform.position += to / dist * Mathf.Min(speed * Time.deltaTime, dist);
            SetSpeed(dist > 1.2f ? speed : 0f);
            if (dist < 1.2f) visited += Time.deltaTime;
            KeepApart();
            return true;
        }

        float SeaFloor(Vector3 at)
        {
            if (Physics.Raycast(at, Vector3.down, out var hit, 30f, ~0, QueryTriggerInteraction.Ignore)
                && hit.transform != transform && !hit.transform.IsChildOf(transform))
                return hit.point.y;
            return at.y - 50f;
        }

        float nearCheckAt;
        bool farFromCamera;

        void Update() { long t0 = DeviceFit.ScriptClock.Start(); try { TimedUpdate(); } finally { DeviceFit.ScriptClock.Stop(DeviceFit.ScriptClock.Merfolk, t0); } }      // B2042
        void TimedUpdate()
        {
            // The distance test runs twice a second, not every frame (each merperson asked for the camera every frame,
            // wherever in the world the player was).
            if (Time.time >= nearCheckAt)
            {
                nearCheckAt = Time.time + 0.4f + (GetInstanceID() & 7) * 0.02f;
                var cam = Camera.main;
                farFromCamera = cam != null && (cam.transform.position - transform.position).sqrMagnitude > activeDistance * activeDistance;
            }
            if (farFromCamera) return;
            if (Meet()) return;
            if (!swimming)
            {
                SetSpeed(0f);
                KeepApart();
                wait -= Time.deltaTime;
                if (wait > 0f) return;
                var c = Random.insideUnitCircle * radius;
                target = home + new Vector3(c.x, Random.Range(-heightRange, heightRange), c.y);
                // Not into the stables; from inside them, straight home and out.
                if (ByStables(transform.position, StableRadius)) target = home;
                else if (ByStables(target, StableRadius) || ByStables((transform.position + target) * 0.5f, StableRadius)) { wait = 0.5f; return; }
                if (Physics.Linecast(transform.position + Vector3.up * 0.8f, target + Vector3.up * 0.8f, ~0, QueryTriggerInteraction.Ignore))
                {
                    wait = 1.5f;   // something solid (reef, wall) in the way; try another spot soon
                    return;
                }
                swimming = true;
            }

            var to = target - transform.position;
            float dist = to.magnitude;
            if (dist < 0.4f)
            {
                swimming = false;
                wait = Random.Range(hoverSeconds.x, hoverSeconds.y);
                return;
            }
            var flat = new Vector3(to.x, 0f, to.z);
            if (flat.sqrMagnitude > 0.01f)
                transform.rotation = Quaternion.RotateTowards(transform.rotation, Quaternion.LookRotation(flat.normalized, Vector3.up), 90f * Time.deltaTime);
            float facing = flat.sqrMagnitude > 0.01f ? Vector3.Dot(transform.forward, flat.normalized) : 1f;
            float speed = swimSpeed * Mathf.Clamp01((facing - 0.2f) / 0.6f) * Mathf.Clamp01(dist / 1.5f + 0.3f);
            // Something solid against the front of the body (a wall, a reef): stop and pick another spot (B2015; user,
            // Dec 31, 2026: "Apply to everyone?").
            if (People.BodyAhead.Touching(transform.position + Vector3.up * 0.8f, to, 0.3f, transform))
            {
                swimming = false; wait = 1.5f; SetSpeed(0f);
                return;
            }
            transform.position += to / dist * speed * Time.deltaTime;
            SetSpeed(speed);
            KeepApart();
        }

        /// <summary>Ease away from any other merperson closer than <see cref="personalSpace"/>, and from the camera,
        /// so nobody swims through anybody and the camera never ends up inside a body.</summary>
        void KeepApart()
        {
            var push = Vector3.zero;
            var me = transform.position + Vector3.up * (top * 0.5f);
            foreach (var o in All)
            {
                if (o == this || o == null) continue;
                var d = me - (o.transform.position + Vector3.up * (o.top * 0.5f));
                float m = d.magnitude;
                if (m >= personalSpace) continue;
                if (m < 0.01f) d = Quaternion.Euler(0f, GetInstanceID() % 360, 0f) * Vector3.forward;
                push += d.normalized * (personalSpace - m);
            }
            var cam = Camera.main;
            if (cam != null)
            {
                // From the player, and from the camera behind the player.
                Vector3 eye = cam.transform.position, who = Ranch.RanchPlayer.HeadOr(eye);
                for (int k = who == eye ? 1 : 0; k < 2; k++)
                {
                    var d = me - (k == 0 ? who : eye); d.y = 0f;   // the body's whole height, not just its middle
                    float m = d.magnitude, keep = personalSpace * 0.8f;
                    if (m < keep) push += (m > 0.01f ? d / m : transform.forward) * (keep - m) * 2f;
                }
            }
            if (push.sqrMagnitude < 1e-6f) return;
            transform.position += Vector3.ClampMagnitude(push, 1f) * Mathf.Min(1f, 3f * Time.deltaTime);
        }

        void SetSpeed(float s)
        {
            if (anim != null && anim.runtimeAnimatorController != null) anim.SetFloat(SpeedId, s, 0.25f, Time.deltaTime);
        }
    }
}
