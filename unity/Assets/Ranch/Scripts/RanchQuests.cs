using System;
using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// One favor a day from each named person (design point 20). On foot beside a person a Talk button
    /// appears; they ask for something, you do it, and you come back to them for the reward. The favor is
    /// picked by the person's name and the date, and progress is kept through RanchStore, so it is per profile.
    /// People are found by the people system's PersonInfo marker, read by name so this file stands alone.
    /// </summary>
    public class RanchQuests : MonoBehaviour
    {
        class Favor { public string id, ask, doing; public int need, coins, xp; }

        static readonly Favor[] Favors =
        {
            new Favor { id = "brush", ask = "A well-kept horse is a happy horse. Would you brush one until its coat shines?", doing = "Brush a horse until its coat shines", need = 1, coins = 25, xp = 15 },
            new Favor { id = "feed", ask = "Hay first, everything else after. Could you feed hay to two horses today?", doing = "Feed hay to two horses", need = 2, coins = 25, xp = 15 },
            new Favor { id = "jump", ask = "I love watching a horse jump. Show me two clean jumps and come tell me about it.", doing = "Take two clean jumps", need = 2, coins = 35, xp = 22 },
            new Favor { id = "water", ask = "It's a dry day. Would you pump fresh water into your trough?", doing = "Pump water into the trough", need = 1, coins = 20, xp = 12 },
            new Favor { id = "treat", ask = "Every horse deserves a little something. Give two treats to a horse for me.", doing = "Give two treats to a horse", need = 2, coins = 30, xp = 18 },
            new Favor { id = "pet", ask = "There is a wild herd out past the fences. See if one will let you stroke it.", doing = "Stroke a wild horse", need = 1, coins = 35, xp = 25 },
            new Favor { id = "swim", ask = "The water is lovely this time of year. Take a horse for a swim.", doing = "Swim with a horse", need = 1, coins = 30, xp = 20 },
            new Favor { id = "bring", ask = "I'm out of horse treats. Could you bring me three? Mary's Treats and the garden center sell them.", doing = "Bring three horse treats", need = 3, coins = 55, xp = 20 },
        };

        const int Paid = 1000;
        const float Reach = 3.6f;

        class Person { public Transform at; public string name, role; }

        static readonly List<Person> people = new List<Person>();
        RanchPlayer player;
        Person near, open;
        string speech = "", rewardLine = "";
        readonly HorseChapter.UiLook.SpeechBubble bubble = new HorseChapter.UiLook.SpeechBubble();   // B701
        float lookAt = 2f, nearAt;
        GUIStyle label, button, title;

        static int Day => DateTime.Now.Year * 400 + DateTime.Now.DayOfYear;
        static string Key(string name) => "ranch_quest_" + Day + "_" + name;

        static Favor FavorFor(string name)
        {
            int h = 17;
            foreach (char c in name) h = h * 31 + c;
            return Favors[(int)((uint)(h + Day * 7) % (uint)Favors.Length)];
        }

        void Start() { player = GetComponent<RanchPlayer>(); }

        /// <summary>No list yet, or one of people who went with the last scene: loading another game kept it, and then nobody in
        /// the new one had a Talk button (B1830).</summary>
        static bool Stale => people.Count == 0 || people[0].at == null;

        static void FindPeople()
        {
            people.Clear();
            foreach (var mb in FindObjectsByType<MonoBehaviour>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (mb == null) continue;
                var type = mb.GetType();
                if (type.FullName != "People.PersonInfo") continue;
                string name = type.GetField("displayName")?.GetValue(mb) as string;
                string role = type.GetField("role")?.GetValue(mb) as string;
                if (string.IsNullOrEmpty(name) || role == "background") continue;
                people.Add(new Person { at = mb.transform, name = name, role = role ?? "" });
            }
        }

        /// <summary>The named person with this job ("jumping host", "treat shop", ...), or null. Fills the
        /// list of people on first use.</summary>
        public static Transform PersonWithRole(string role)
        {
            if (Stale) FindPeople();
            foreach (var p in people) if (p.role == role && p.at != null) return p.at;
            return null;
        }

        // Every competition is started through the person who runs it (user, Dec 22, 2026; B466): talk to them
        // first, then a Start button appears, and the round begins three seconds after it is pressed.
        static readonly Dictionary<string, float> hostTalked = new Dictionary<string, float>();
        const float HostReach = 16f, HostMemory = 240f;

        /// <summary>True once the host has been talked to (or there is no such host), until a round is started.</summary>
        public static bool HostReady(string role)
        {
            if (Stale) FindPeople();
            bool any = false;
            foreach (var p in people) if (p.role == role && p.at != null) any = true;
            return !any || (hostTalked.TryGetValue(role, out float when) && Time.time - when < HostMemory);
        }

        /// <summary>A round was started some other way than HostButton's Start: the talk is used up.</summary>
        public static void HostUsed(string role) { hostTalked.Remove(role); }

        /// <summary>A round was quit partway (ShowQuit): its host lets you start again without another talk.</summary>
        public static void HostAgain(string role) { hostTalked[role] = Time.time; }

        /// <summary>True when the person with this role is within talking reach of that spot.</summary>
        public static bool HostInReach(string role, Vector3 from)
        {
            if (Stale) FindPeople();
            foreach (var p in people)
            {
                if (p.role != role || p.at == null) continue;
                if (!Here(p)) return false;
                Vector3 gap = p.at.position - from;
                gap.y = 0f;
                return gap.magnitude <= HostReach;
            }
            return false;
        }

        /// <summary>Draws the start button of a show. Until its host has been talked to it reads "Talk to
        /// (name)" (in reach of the host) or "See (name) first". Returns true when Start itself is pressed.
        /// said is a line for the show's banner, or null.</summary>
        /// <summary>Game hours a show round may take, for the before-midnight rule (B533).</summary>
        public const float ShowHours = 1.5f;
        /// <summary>Show grounds hours: rounds start from 8 AM and finish by 8 PM (B542).</summary>
        public const float ShowOpen = 8f, ShowClose = 20f;

        public static bool HostButton(string role, Rect at, string startText, GUIStyle style, Vector3 from, out string said, float hours = ShowHours)
        {
            said = null;
            // Nothing starts that cannot finish before midnight (B533).
            string late = RanchClock.TooLate(hours) ?? RanchClock.ClosedLine(ShowOpen, ShowClose, hours);
            if (late != null)
            {
                bool morning = RanchClock.Instance != null && RanchClock.Instance.hour < ShowOpen;
                if (Ranch.RanchHud.Button(at, morning ? "Opens at " + RanchClock.HourText(ShowOpen) : "Closed for tonight", style))
                    said = late + (morning ? "" : " Rounds must finish by " + RanchClock.HourText(ShowClose) + ".");
                return false;
            }
            if (Stale) FindPeople();
            Person host = null;
            foreach (var p in people) if (p.role == role && p.at != null) { host = p; break; }
            // The host keeps their own hours (B306): no show starts while they are home for the day.
            if (host != null && !People.PersonWander.IsAround(host.name))
            {
                hostTalked.Remove(role);
                if (Ranch.RanchHud.Button(at, host.name + " is away", style))
                    said = host.name + " has gone home for now. Come back when " + host.name + " is at the show grounds.";
                return false;
            }
            bool ready = host == null || (hostTalked.TryGetValue(role, out float when) && Time.time - when < HostMemory);
            if (ready)
            {
                if (!Ranch.RanchHud.Button(at, startText, style)) return false;
                hostTalked.Remove(role);
                return true;
            }
            Vector3 gap = host.at.position - from;
            gap.y = 0f;
            if (gap.magnitude <= HostReach)
            {
                if (Ranch.RanchHud.Button(at, "Talk to " + host.name, style))
                {
                    hostTalked[role] = Time.time;
                    said = host.name + ": Ready when you are. Press Start, and you go on three.";
                }
            }
            else if (Ranch.RanchHud.Button(at, "See " + host.name + " first", style))
                said = host.name + " runs this show. Ride over and talk to " + host.name + " before you start.";
            return false;
        }

        /// <summary>More lines for the Tasks list from elsewhere: the errands taken on for travelers (B790).</summary>
        public static Func<List<string>> MoreActive;

        /// <summary>The favors taken on today and not yet paid, one line each, for the Tasks list (B460).</summary>
        public static List<string> Active()
        {
            var lines = new List<string>();
            foreach (var p in people)
            {
                var f = FavorFor(p.name);
                int s = RanchStore.GetInt(Key(p.name), 0);
                if (s < 1 || s >= Paid) continue;
                int got = Mathf.Min(s - 1, f.need);
                lines.Add(got >= f.need ? $"{f.doing}: done. Go and tell {p.name}.   {f.coins} coins, {f.xp} XP"
                                        : $"{f.doing} for {p.name}  ({got}/{f.need})   {f.coins} coins, {f.xp} XP");
            }
            if (MoreActive != null)
                foreach (Func<List<string>> more in MoreActive.GetInvocationList())
                {
                    var extra = more();
                    if (extra != null) lines.AddRange(extra);
                }
            return lines;
        }

        /// <summary>Something happened ("brush", "jump", ...): counts toward every favor of that kind you have
        /// taken on today. Returns a note when one is ready to hand in, else "".</summary>
        public static string Report(string id)
        {
            string note = "";
            foreach (var p in people)
            {
                var f = FavorFor(p.name);
                if (f.id != id) continue;
                int s = RanchStore.GetInt(Key(p.name), 0);
                if (s < 1 || s >= Paid || s - 1 >= f.need) continue;
                RanchStore.SetInt(Key(p.name), s + 1);
                if (s >= f.need) note = "Favor done. Go and tell " + p.name + ".";
            }
            if (note.Length > 0) RanchStore.Flush();
            return note;
        }

        /// <summary>Whether this person is really standing there (B1938; user, Dec 29, 2026: "Talk to Juan and get a response
        /// when he isn't there and shop is closed"). A shopkeeper who has gone home for the night keeps their place in the
        /// scene, only unseen, and nobody talks to an empty spot: not away by their hours, and drawn.</summary>
        static bool Here(Person p)
        {
            if (p.at == null || !p.at.gameObject.activeInHierarchy) return false;
            if (!People.PersonWander.IsAround(p.name)) return false;
            if (p.at.TryGetComponent(out People.PersonWander w) && w.Away) return false;
            foreach (var r in p.at.GetComponentsInChildren<Renderer>()) if (r.enabled) return true;
            return false;
        }

        void Update()
        {
            if (Time.time > lookAt) { lookAt = Time.time + 6f; if (Stale) FindPeople(); }
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.25f;
            near = null;
            if (player != null && player.Riding) { open = null; return; }
            float best = Reach * Reach;
            foreach (var p in people)
            {
                if (p.at == null || !p.at.gameObject.activeInHierarchy) continue;
                float d = (p.at.position - transform.position).sqrMagnitude;
                if (d < best && Here(p) && RanchSight.Person(transform.position, p.at)) { best = d; near = p; }
            }
            if (open != null && (open.at == null || (open.at.position - transform.position).sqrMagnitude > 36f || !Here(open))) open = null;
        }

        static Rect TalkRect()
        {
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            return Ranch.RanchHud.Side(new Rect(h * 0.5f, GameScreen.height * 0.42f + h * 1.25f, h * 2.6f, h));
        }

        /// <summary>Where the Close button of a conversation sits: the Talk button's place.</summary>
        static Rect CloseRect() => TalkRect();

        /// <summary>True when a touch at this GUI point belongs to the talk screens, so it does not move the player.</summary>
        public bool Over(Vector2 gui)
        {
            if (open != null) return bubble.Area.Contains(gui) || CloseRect().Contains(gui);
            return near != null && TalkRect().Contains(gui);
        }

        void Talk(Person p)
        {
            TalkLines(p);
            bubble.Say(speech, rewardLine);
        }

        void TalkLines(Person p)
        {
            open = p;
            rewardLine = "";
            // Coworkers at the city job places talk about their job instead of asking a favor (B748).
            string said = Jobs.CityJobs.CoworkerLine(p.name);
            if (said != null) { speech = said; return; }
            var f = FavorFor(p.name);
            int s = RanchStore.GetInt(Key(p.name), 0);
            if (s >= Paid) { speech = "Thanks again for today. Come and see me tomorrow."; return; }
            if (s < 1)
            {
                RanchStore.SetInt(Key(p.name), 1);
                RanchStore.Flush();
                speech = f.ask;
                rewardLine = $"Reward: {f.coins} coins, {f.xp} XP";
                return;
            }
            if (f.id == "bring")
            {
                int have = RanchWallet.Count("treat");
                if (have >= f.need) { RanchWallet.Add("treat", -f.need); Pay(p, f); return; }
                speech = $"Still hoping for those treats. You have {have} of {f.need}.";
                rewardLine = $"Reward: {f.coins} coins, {f.xp} XP";
                return;
            }
            if (s - 1 >= f.need) { Pay(p, f); return; }
            speech = f.need > 1 ? $"How is it going? {f.doing}: {s - 1} of {f.need} so far." : $"No hurry. {f.doing}, then come and find me.";
            rewardLine = $"Reward: {f.coins} coins, {f.xp} XP";
        }

        void Pay(Person p, Favor f)
        {
            RanchStore.SetInt(Key(p.name), Paid);
            speech = "That's wonderful, thank you. Here is something for your trouble.";
            rewardLine = RanchWallet.Earn(f.coins, f.xp);
            RanchStore.Flush();
        }

        void OnGUI()
        {
            if (RanchMap.IsOpen) return;
            if (near == null && open == null) return;
            if (label == null)
            {
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.UpperLeft, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
            label.fontSize = Mathf.RoundToInt(u * 1.1f); title.fontSize = Mathf.RoundToInt(u * 1.25f); button.fontSize = Mathf.RoundToInt(u * 1.1f);

            if (open == null)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                if (Ranch.RanchHud.Button(TalkRect(), "Talk to " + near.name, button)) Talk(near);
                GUI.color = Color.white;
                return;
            }

            // What they say is a short speech bubble over their head (B701), two lines at a time; tap for more.
            if (bubble.Draw(open.role.Length > 0 ? $"{open.name}, {open.role}" : open.name, open.at != null ? open.at.position + Vector3.up * 2.05f : (Vector3?)null, u))
            {
                if (!bubble.Next()) open = null;
                return;
            }
            if (Ranch.RanchHud.Button(CloseRect(), "Close", button)) open = null;
        }
    }
}
