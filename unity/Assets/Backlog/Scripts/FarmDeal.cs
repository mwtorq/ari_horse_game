using System.Collections.Generic;
using Market;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// Bargaining with the farms around the world (B1918; user, Dec 29, 2026: "Add a negotiate button to try to buy a horse from them
    /// or sell one of yours to them", "Go back and forth on price, manually entering prices and based on game economics, offer
    /// accepted, countered, or rejected"). At a farm's barn, on foot or in the saddle, Negotiate opens the farm's page: its horses to
    /// buy and yours to sell. Pick one and the owner names a price. You type yours; they take it, come back with another, or turn it
    /// down. How far they go hangs on what the horse is worth (breed, talents, age and training), on the farm and on the day. Silly
    /// offers use up their patience, and once that is gone they won't talk about that horse again until tomorrow.
    /// </summary>
    public class FarmDeal : MonoBehaviour
    {
        public static bool IsOpen { get; private set; }
        const float Reach = 17f, From = 6f, To = 21f;

        /// <summary>One talk about one horse. Pure numbers, so it can be tried without the game.</summary>
        public class Talk
        {
            public bool buying;                 // you buy; otherwise you sell
            public int price;                   // what they ask, or what they would pay, now
            public int limit;                   // the last they would go to; never shown
            public int patience = 4, day;
            public string says;

            public bool Over => patience <= 0;

            /// <summary>worth: a fair price for the horse. mood: 0 to 1, the farm, the horse and the day.</summary>
            public static Talk Buy(int worth, float mood, string name) => new Talk
            {
                buying = true, price = Five(worth * (1.18f + 0.14f * mood)), limit = Five(worth * (0.9f + 0.14f * mood)),
                says = $"{name} is a good one. I'd want {Five(worth * (1.18f + 0.14f * mood))} coins.",
            };

            /// <summary>worth: what Rosa in town would pay.</summary>
            public static Talk Sell(int worth, float mood, string name) => new Talk
            {
                price = Five(worth * 0.8f), limit = Five(worth * (0.95f + 0.3f * mood)),
                says = $"I could use a horse like {name}. I'd give you {Five(worth * 0.8f)} coins.",
            };

            public static int Five(float v) => Mathf.Max(5, Mathf.RoundToInt(v / 5f) * 5);

            /// <summary>You name a price. The agreed price when they take it, else -1 with their answer in says.</summary>
            public int Offer(int yours)
            {
                if (Over) return -1;
                int way = buying ? 1 : -1;                              // everything below reads as if you were buying
                if ((yours - price) * way >= 0)
                {
                    says = yours == price ? "Then we have a deal." : buying ? $"Keep the extra. {price} is plenty." : $"I already offered {price}, and I'll stand by it.";
                    return price;
                }
                // Early on they still hope for more; later they settle for the least they would take.
                float fair = patience >= 3 ? Mathf.Lerp(limit, price, 0.35f) : limit;
                if ((yours - fair) * way >= 0f || Mathf.Abs(price - yours) <= 5 && (yours - limit) * way >= 0) { says = $"{yours} coins. You drive a hard bargain, but all right."; return yours; }
                bool silly = buying ? yours < limit * 0.65f : yours > limit * 1.5f;
                patience -= silly ? 2 : 1;
                if (Over)
                {
                    patience = 0;
                    says = "No. We are too far apart. Let's leave it for today.";
                    return -1;
                }
                if (silly) { says = $"{yours} coins? You can't mean that. {price} is my price."; return -1; }
                int meet = buying ? Mathf.Max(yours, limit) : Mathf.Min(yours, limit), next = Five(Mathf.Lerp(price, meet, 0.45f));
                next = buying ? Mathf.Clamp(next, Mathf.Min(limit, price), price) : Mathf.Clamp(next, price, Mathf.Max(limit, price));
                bool moved = next != price;
                price = next;
                says = !moved ? $"I can't do better than {price} coins." : patience == 1 ? $"My last word: {price} coins." : buying ? $"Not for {yours}. I could come down to {price}." : $"{yours} is too much for me. I could go up to {price}.";
                return -1;
            }
        }

        RanchPlayer player;
        FarmHorses.Barn barn;                                            // the one you stand at
        FarmHorses.Resident wanted;
        RanchHorse mine;
        Talk talk;
        readonly Dictionary<string, Talk> talks = new Dictionary<string, Talk>();   // today's, so leaving and coming back changes nothing
        readonly List<RanchHorse> owned = new List<RanchHorse>();
        int herd;                                                        // land horses of yours: you always keep one
        bool selling;
        int page;
        float lookAt, listAt, saidUntil;
        string said = "";
        Vector3 openedAt;
        RanchStall free;
        GUIStyle label, title, button, talkStyle;

        static int Day => HorseLedger.Today;

        void Awake() { player = GetComponent<RanchPlayer>(); RanchPlayer.ExtraOver += Over; }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; IsOpen = false; }
        bool Over(Vector2 at) => IsOpen || CanShow && ButtonRect().Contains(at);
        bool CanShow => barn != null && !IsOpen && !OpenMenus.Any;

        void Update()
        {
            if (IsOpen)
            {
                Vector3 d = transform.position - openedAt;
                d.y = 0f;
                if (barn == null || d.magnitude > 12f) { Close(); return; }
                if (Time.unscaledTime > listAt) List();
                return;
            }
            if (Time.unscaledTime < lookAt) return;
            lookAt = Time.unscaledTime + 0.4f;
            var b = FarmHorses.Instance != null ? FarmHorses.Instance.Here : null;
            Vector3 to = b != null ? b.at - transform.position : Vector3.zero;
            to.y = 0f;
            float hour = RanchClock.Instance != null ? RanchClock.Instance.hour : 12f;
            barn = b != null && to.magnitude < Reach && hour >= From && hour < To ? b : null;       // farmers go to bed early
        }

        void Close() { IsOpen = false; talk = null; wanted = null; mine = null; }

        void Open()
        {
            IsOpen = true;
            selling = false;
            page = 0;
            talk = null;
            said = "";
            openedAt = transform.position;
            List();
        }

        void List()
        {
            listAt = Time.unscaledTime + 1f;
            free = HorseDealer.FreeStall();
            owned.Clear();
            foreach (var h in HorseList.Owned()) if (!h.seaOnly) owned.Add(h);
            herd = owned.Count;
        }

        /// <summary>0 to 1: how this farm feels about this horse in these three days.</summary>
        float Mood(string about)
        {
            int n = HorseDealer.StockSeed * 31 + HorseDealer.Period * 7919;
            foreach (char c in barn.id + about) n = n * 31 + c;
            return ((uint)(n ^ (n >> 13)) % 1000u) / 999f;
        }

        Talk TalkOf(string key, System.Func<Talk> first)
        {
            key = barn.id + key;
            int gone = RanchStore.GetInt("farmtalk_" + key, 0);          // the day they had enough
            if (talks.TryGetValue(key, out var t) && t.day == Day) return t;
            t = first();
            t.day = Day;
            if (gone == Day) { t.patience = 0; t.says = "We talked about that one today. Come back tomorrow."; }
            return talks[key] = t;
        }

        Talk About(FarmHorses.Resident r) => TalkOf(r.key + r.name, () => Talk.Buy(FarmHorses.Value(r), Mood(r.name), r.name));
        Talk About(RanchHorse h) => TalkOf("yours_" + h.gameObject.name, () => Talk.Sell(HorseMarket.Worth(h), Mood(h.gameObject.name), h.Needs.displayName));

        void Say(int yours)
        {
            var t = talk;
            if (t == null || !IsOpen) return;
            if (t.buying && Mathf.Min(yours, t.price) > RanchWallet.Coins) { t.says = $"You have {RanchWallet.Coins} coins. Offer what you can pay."; return; }
            int agreed = t.Offer(yours);
            if (agreed >= 0) { Shake(agreed); return; }
            if (t.Over) { RanchStore.SetInt("farmtalk_" + barn.id + (t.buying ? wanted.key + wanted.name : "yours_" + mine.gameObject.name), Day); RanchStore.Flush(); }
        }

        void Shake(int agreed)
        {
            string line;
            if (talk.buying)
            {
                free = HorseDealer.FreeStall();
                if (free == null) { talk.says = "Your barn is full. Make room first, and we have a deal."; return; }
                var o = new HorseDealer.Offer { breed = wanted.breed, kind = wanted.kind, coat = wanted.coat, price = agreed, level = 1, named = wanted.name, stats = wanted.stats, key = wanted.key + "bought" };
                line = HorseDealer.Take(o, barn.who, true, free, out bool done);
                if (!done) { talk.says = line; return; }
                FarmHorses.Instance.Leave(barn, wanted);
                if (player != null) player.Did("buyhorse");
            }
            else
            {
                if (mine == null || HorseLedger.NoSale(mine, player, herd) != null) { talk = null; return; }
                int i = FarmHorses.Room(barn, HorseMarket.BreedName(mine));
                if (i >= 0) FarmHorses.Instance.MoveIn(barn, i, mine);
                line = HorseLedger.Sell(mine, player, herd, agreed, barn.title, i >= 0);
            }
            RanchStore.Flush();
            said = line;
            saidUntil = Time.unscaledTime + 7f;
            talk = null; wanted = null; mine = null;
            List();
        }

        // ------------------------------------------------------------------ screen

        static Rect ButtonRect()
        {
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.1f), w = Mathf.Min(h * 4f, GameScreen.width * 0.5f);
            return Ranch.RanchHud.Side(new Rect(GameScreen.safeArea.x + h * 0.4f, GameScreen.height * 0.44f + h * 1.2f, w, h));
        }

        void OnGUI()
        {
            if (label == null)
            {
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                talkStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            if (!IsOpen)
            {
                if (!CanShow) return;
                button.fontSize = Mathf.Max(14, RanchHud.FontBase / 28);
                if (RanchHud.Button(ButtonRect(), "Negotiate", button)) Open();
                return;
            }
            if (RanchMap.IsOpen || barn == null) { Close(); return; }
            if (NameBox.IsOpen) return;                                  // typing a price
            GUI.depth = -11;
            int u = Mathf.Max(12, RanchHud.FontBase / 34);
            label.fontSize = u; title.fontSize = Mathf.RoundToInt(u * 1.25f); talkStyle.fontSize = Mathf.RoundToInt(u * 1.15f); button.fontSize = Mathf.RoundToInt(u * 1.05f);
            var p = RanchHud.Centered(Mathf.Min(RanchHud.PanelWidth(0.78f), GameScreen.height * 1.4f), GameScreen.height * 0.82f);
            GUI.color = new Color(0f, 0f, 0f, 0.85f);
            RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f, y = p.y + pad;
            RanchHud.Label(new Rect(p.x, y, p.width, u * 1.8f), barn.title, title);
            y += u * 1.9f;
            RanchHud.Label(new Rect(p.x, y, p.width, u * 1.4f), $"You have {RanchWallet.Coins} coins     " + (free != null ? $"Free stall: {free.number}" : "Barn full"), label);
            y += u * 1.8f;
            if (talk != null) Bargain(p, y, u, pad);
            else Pick(p, y, u, pad);
        }

        void Pick(Rect p, float y, int u, float pad)
        {
            float bw = (p.width - pad * 3f) / 2f;
            // The page you are on is a heading, the other one a button.
            var left = new Rect(p.x + pad, y, bw, u * 2.2f);
            var right = new Rect(p.x + pad * 2f + bw, y, bw, u * 2.2f);
            if (selling) { if (RanchHud.Button(left, "Buy a horse", button)) { selling = false; page = 0; } }
            else RanchHud.Label(left, "Buy a horse", title);
            if (!selling) { if (RanchHud.Button(right, "Sell a horse", button)) { selling = true; page = 0; } }
            else RanchHud.Label(right, "Sell a horse", title);
            y += u * 2.6f;
            Economy.Cards.Layout(true, out int cols, out int rows);
            int per = cols * rows;
            var area = new Rect(p.x + pad, y, p.width - pad * 2f, p.yMax - y - u * 8.4f);
            if (!selling)
            {
                var has = barn.live.FindAll(r => r != null);
                Economy.Cards.Pager(new Rect(area.x, area.yMax + u * 0.3f, area.width, u * 2f), ref page, has.Count, per, u);
                if (has.Count == 0) RanchHud.Label(area, "Every stall here is empty.", label);
                for (int i = page * per; i < has.Count && i < (page + 1) * per; i++)
                {
                    var r = has[i];
                    var t = About(r);
                    if (Economy.Cards.Draw(Economy.Cards.Cell(area, i - page * per, cols, rows), Economy.Portraits.For(r.breed, r.coat), r.name,
                            r.about + "\n" + Breeding.Bars(r.stats[0], r.stats[1], r.stats[2], r.stats[3], r.stats[4], r.stats[5]), t.Over ? "Not today" : free == null ? "Barn full" : $"Asking {t.price}", !t.Over && free != null, u))
                    { wanted = r; mine = null; talk = t; said = ""; }
                }
            }
            else
            {
                Economy.Cards.Pager(new Rect(area.x, area.yMax + u * 0.3f, area.width, u * 2f), ref page, owned.Count, per, u);
                for (int i = page * per; i < owned.Count && i < (page + 1) * per; i++)
                {
                    var h = owned[i];
                    if (h == null || h.Needs == null) continue;
                    string no = HorseLedger.NoSale(h, player, herd);
                    var t = About(h);
                    var s = HorseMarket.Stats(h);
                    if (Economy.Cards.Draw(Economy.Cards.Cell(area, i - page * per, cols, rows), Economy.Portraits.For(h), h.Needs.displayName,
                            $"{HorseMarket.BreedName(h)} {h.kind}\n" + Breeding.Bars(s[0], s[1], s[2], s[3], s[4], s[5]), no ?? (t.Over ? "Not today" : $"Offers {t.price}"), no == null && !t.Over, u))
                    { mine = h; wanted = null; talk = t; said = ""; }
                }
            }
            if (Time.unscaledTime < saidUntil) RanchHud.Label(new Rect(p.x + pad, p.yMax - u * 5.7f, p.width - pad * 2f, u * 2.6f), said, talkStyle);
            if (RanchHud.Button(new Rect(p.x + p.width * 0.35f, p.yMax - u * 3f, p.width * 0.3f, u * 2.4f), "Close", button)) Close();
        }

        void Bargain(Rect p, float y, int u, float pad)
        {
            if (talk.buying ? wanted == null : mine == null || mine.Needs == null) { talk = null; return; }
            float bh = u * 2.6f, foot = p.yMax - pad - bh, iw = p.width - pad * 2f;
            float words = u * 1.6f + u * 3.6f + u * 1.6f;
            float pic = Mathf.Max(u * 4f, Mathf.Min(iw * 0.5f, foot - y - words - bh - pad * 3f));
            string name = talk.buying ? wanted.name : mine.Needs.displayName;
            Economy.Portraits.Draw(new Rect(p.center.x - pic / 2f, y, pic, pic), talk.buying ? Economy.Portraits.For(wanted.breed, wanted.coat) : Economy.Portraits.For(mine));
            y += pic + pad * 0.5f;
            RanchHud.Label(new Rect(p.x + pad, y, iw, u * 1.6f), name + ", " + (talk.buying ? wanted.about : HorseMarket.BreedName(mine) + " " + mine.kind), label);
            y += u * 1.6f;
            RanchHud.Label(new Rect(p.x + pad, y, iw, u * 3.6f), $"{barn.who}: \"{talk.says}\"", talkStyle);
            y += u * 3.6f;
            if (!talk.Over && talk.patience == 1) RanchHud.Label(new Rect(p.x + pad, y, iw, u * 1.6f), barn.who + " is running out of patience.", label);
            float bw = (iw - pad) / 2f;
            var row = new Rect(p.x + pad, foot - bh - pad * 0.6f, bw, bh);
            if (!talk.Over)
            {
                bool can = !talk.buying || RanchWallet.Coins >= talk.price;
                if (RanchHud.Button(row, "Name your price", button))
                    NameBox.AskNumber(talk.buying ? $"{barn.who} asks {talk.price} coins for {name}. What do you offer?" : $"{barn.who} offers {talk.price} coins for {name}. What do you want?", Say);
                bool was = GUI.enabled;
                GUI.enabled = was && can;
                bool take = RanchHud.Button(new Rect(row.xMax + pad, row.y, bw, bh), talk.buying ? $"Pay {talk.price} coins" : $"Take {talk.price} coins", button);
                GUI.enabled = was;
                if (take) { Say(talk.price); if (talk == null) return; }
            }
            if (RanchHud.Button(new Rect(p.x + p.width * 0.3f, foot, p.width * 0.4f, bh), "Back to the horses", button)) { talk = null; wanted = null; mine = null; }
        }

        /// <summary>For the build's stills: the page of the farm nearest the player, or one talk on it.</summary>
        public void ForStill(FarmHorses.Barn at, bool inTalk)
        {
            player = GetComponent<RanchPlayer>();
            barn = at;
            if (at == null) { Close(); return; }
            Open();
            var first = at.live.Find(r => r != null);
            if (inTalk && first != null) { wanted = first; talk = About(first); talk.Offer(Talk.Five(talk.price * 0.75f)); }
        }
    }
}
