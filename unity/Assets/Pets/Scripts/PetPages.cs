using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Pets
{
    /// <summary>
    /// The screens for pets (B1718): the adoption book at the center's desk (pick a dog or cat, its breed, color, age and
    /// whether it is a boy or a girl), the card of a pet you meet in its room, the page where you name it, the desk's shop, and
    /// your own pets with their food, treats, toys and tricks (B1797). Laid out from the screen's size and safe area, the same on iOS, Android and the PC.
    /// </summary>
    public class PetPages : MonoBehaviour
    {
        enum Page { None, Book, Card, Name, Mine, Own, Keep, Shop }

        static PetPages instance;
        Page page;
        PetInfo pet = new PetInfo();
        PetInfo own;                    // the one of your pets whose page is open
        System.Action taken;            // told when the pet on the card is adopted
        System.Action<bool> away;       // told when that pet goes to the kennel (true) or back to its room
        internal PetKennel kennel;
        internal PetPlay play;
        int treatAt, toyAt, trickAt, shopPage;
        PetGoods.Shelf shelf;
        bool fromBook, sure, onlyMine, ownFromMine;
        Page nameFrom;                  // the page a name was asked from, None for the kennel
        string typed = "", said = "";
        float saidUntil;
        int minePage;
        GUIStyle button, label, left, title, field;

        public static bool IsOpen => instance != null && instance.page != Page.None;

        public static PetPages On(GameObject player)
        {
            instance = player.GetComponent<PetPages>();
            if (instance == null) instance = player.AddComponent<PetPages>();
            return instance;
        }

        void Awake() { instance = this; }
        void OnEnable() { RanchPlayer.ExtraOver += Over; PetBook.Leveled += Learned; }
        void OnDisable() { RanchPlayer.ExtraOver -= Over; PetBook.Leveled -= Learned; }

        /// <summary>A new bond level: what it can do now, kept up a while over the lines of the game you were playing.</summary>
        void Learned(PetInfo p)
        {
            Say($"{p.name} is at bond level {p.level} and learned a trick: {PetTricks.Name(PetTricks.Of(p)[p.level - 1], p.Cat)}!", 7f);
            newsUntil = Time.time + 5f;
            GameSound.GameSounds.PlayUi(GameSound.GameSounds.UiConfirm);
        }

        float newsUntil;
        static bool Over(Vector2 gui) => IsOpen;

        /// <summary>The book at the desk: any pet the center can find you.</summary>
        public void OpenBook() { fromBook = true; taken = null; away = null; page = Page.Book; }

        /// <summary>The card of a pet standing in front of you.</summary>
        public void OpenCard(PetInfo one, System.Action whenTaken, System.Action<bool> whenAway) { pet = one.Copy(); taken = whenTaken; away = whenAway; fromBook = false; page = Page.Card; }

        /// <summary>It played, ate and drank: time to name it and take it home (from PetKennel).</summary>
        public void OpenName(PetInfo one, System.Action whenTaken) { pet = one; taken = whenTaken; typed = one.name; nameFrom = Page.None; page = Page.Name; }

        /// <summary>All your pets (the "Pets" row of the three-dot list).</summary>
        public void OpenMine() { onlyMine = true; minePage = 0; page = Page.Mine; }

        /// <summary>One of your own pets: food, treats, toys and tricks, its name, or a new home.</summary>
        public void OpenOwn(PetInfo mine)
        {
            if (own != mine) { treatAt = toyAt = 0; trickAt = mine.level - 1; }
            ownFromMine = page == Page.Mine;
            own = mine; typed = mine.name; sure = false; page = Page.Own;
        }

        /// <summary>The shop at the adoption center's desk (B1797).</summary>
        public void OpenShop() { shopPage = 0; page = Page.Shop; }

        public void Say(string s, float seconds = 4f)
        {
            if (Time.time < newsUntil) return;
            said = s; saidUntil = Time.time + seconds; }

        void Close() { StopTyping(); page = Page.None; }

        /// <summary>The Close button: back to the page this one was opened from (user, Dec 28, 2026, B1834: "closing a
        /// particular pet should take you back to the Pets menu"), and out of the last one.</summary>
        void StepBack()
        {
            StopTyping();
            if (page == Page.Keep) page = Page.Own;
            else if (page == Page.Own && ownFromMine) page = Page.Mine;
            else if (page == Page.Mine && !onlyMine) page = Page.Book;
            else if (page == Page.Name && nameFrom != Page.None) page = nameFrom;
            else { page = Page.None; OpenMenus.BackToList(); }
        }

#if UNITY_EDITOR
        /// <summary>The editor's stills: 1 the book, 2 a card, 3 naming, 4 your pets, 5 one of them, 6 the desk's shop.</summary>
        public void ForStill(int mode)
        {
            instance = this;
            pet = new PetInfo { kind = PetKinds.Find(mode == 2 ? "bordercollie" : "corgi"), coat = 0, young = mode != 2, male = true, name = "Biscuit" };
            fromBook = mode == 1;
            typed = "Biscuit";
            own = pet;
            page = mode == 1 ? Page.Book : mode == 2 ? Page.Card : mode == 3 ? Page.Name : mode == 4 ? Page.Mine : mode == 5 ? Page.Own : mode == 6 ? Page.Shop : Page.None;
            if (mode == 5) { own.level = 3; own.bond = 0.4f; }
            stillMine = mode == 4 ? new List<PetInfo> { pet, new PetInfo { kind = PetKinds.Find("tabby"), coat = 2, name = "Ginger" }, new PetInfo { kind = PetKinds.Find("bernese"), name = "Bear", male = true } } : null;
        }
        List<PetInfo> stillMine;
        List<PetInfo> Mine => stillMine ?? PetBook.Mine;
#else
        List<PetInfo> Mine => PetBook.Mine;
#endif

        // ------------------------------------------------------------------ drawing

        void Styles(int f)
        {
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                left = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = false };
                field = new GUIStyle(GUI.skin.textField) { alignment = TextAnchor.MiddleCenter };
            }
            button.fontSize = label.fontSize = left.fontSize = f;
            title.fontSize = Mathf.RoundToInt(f * 1.25f);
            field.fontSize = Mathf.RoundToInt(f * 1.2f);
        }

        static void Box(Rect r, Color c)
        {
            GUI.color = c;
            RanchHud.Shape(r, Texture2D.whiteTexture);
            GUI.color = Color.white;
        }

        static Rect PageRect()
        {
            var safe = GameScreen.safeArea;
            return RanchHud.Centered(Mathf.Min(RanchHud.PanelWidth(0.76f), safe.width - 8f), Mathf.Min(GameScreen.height * 0.88f, safe.height - 8f));
        }

        void OnGUI()
        {
            if (RanchHud.Covered) return;
            var p = PageRect();
            float u = Mathf.Min(Mathf.Max(34f, RanchHud.ButtonBase * 0.075f), p.height / 11.5f), pad = u * 0.35f;
            int f = Mathf.Max(13, RanchHud.FontBase / 32, Mathf.RoundToInt(u * 0.44f));      // an upright phone's words stay readable
            Styles(f);
            if (page == Page.None)
            {
                if (Time.time < saidUntil && !World.WorldPanels.AnyOpen)
                {
                    float w = GameScreen.width * 0.76f;
                    var r = new Rect(GameScreen.width * 0.12f, GameScreen.height * 0.26f, w, Mathf.Max(f * 2.4f, label.CalcHeight(new GUIContent(said), w - f) + f * 0.8f));
                    RanchHud.Notice(r, said, label);
                }
                return;
            }
            GUI.depth = -16;
            Box(p, new Color(0.08f, 0.07f, 0.06f, 0.95f));
            var close = new Rect(p.xMax - u * 2.8f - pad, p.y + pad, u * 2.8f, u);
            if (RanchHud.Button(close, "Close", button)) { StepBack(); return; }
            float headX = p.x + pad;
            if (page == Page.Book && Mine.Count > 0)
            {
                var mineR = new Rect(p.x + pad, p.y + pad, u * 3.4f, u);
                if (RanchHud.Button(mineR, "Your pets", button)) { onlyMine = false; minePage = 0; page = Page.Mine; return; }
                headX = mineR.xMax + pad;
            }
            string head = page == Page.Book ? "Adoption book" : page == Page.Card ? "Meet " + pet.name : page == Page.Name ? "Name your " + pet.Word : page == Page.Mine ? "Your pets" : page == Page.Shop ? $"Pet supplies   (coins {RanchWallet.Coins})" : own.name;
            RanchHud.Label(RanchHud.TitlePlace(new Rect(headX, p.y + pad, close.x - headX - pad, u), p, pad, head, title, out float lower), head, title);
            var body = new Rect(p.x + pad, p.y + pad * 2f + u + lower, p.width - pad * 2f, p.height - u - lower - pad * 3f);
            if (page == Page.Mine) { DrawMine(body, u); return; }
            if (page == Page.Shop) { DrawShop(body, u, pad); return; }

            // The picture, beside the choices on a wide page and above them on an upright one.
            var shown = page == Page.Own || page == Page.Keep ? own : pet;
            bool wide = body.width > body.height * 1.05f;
            float rows = page == Page.Own ? u * 9.1f : (page == Page.Book ? 5 : 3) * u * 1.28f + u * 3.4f;
            Rect pic, rest;
            if (wide)
            {
                float side = Mathf.Min(body.height, body.width * 0.44f);
                pic = new Rect(body.x, body.y + (body.height - side) * 0.5f, side, side);
                rest = new Rect(pic.xMax + pad, body.y, body.xMax - pic.xMax - pad, body.height);
            }
            else
            {
                float side = Mathf.Min(body.width, body.height - rows - pad);
                pic = new Rect(body.x + (body.width - side) * 0.5f, body.y, side, side);
                rest = new Rect(body.x, pic.yMax + pad, body.width, body.yMax - pic.yMax - pad);
            }
            Economy.Portraits.Draw(pic, PetPictures.For(shown));
            if (page == Page.Book) DrawBook(rest, u, pad);
            else if (page == Page.Card) DrawCard(rest, u, pad);
            else if (page == Page.Name) DrawName(rest, u, pad);
            else if (page == Page.Keep) DrawKeep(rest, u);
            else DrawOwn(rest, u, pad);
        }

        /// <summary>"&lt; words &gt;": goes round the choices. Returns the step taken, 0 for none.</summary>
        int Choice(Rect r, string words, int count)
        {
            Box(r, new Color(1f, 1f, 1f, 0.07f));
            float b = Mathf.Min(r.height * 1.25f, r.width * 0.18f);
            int step = 0;
            if (count > 1)
            {
                if (RanchHud.Button(new Rect(r.x, r.y, b, r.height), "<", button)) step = -1;
                if (RanchHud.Button(new Rect(r.xMax - b, r.y, b, r.height), ">", button)) step = 1;
            }
            RanchHud.Label(new Rect(r.x + b + 4f, r.y, r.width - b * 2f - 8f, r.height), words, label);
            return step;
        }

        static int Turn(int at, int step, int count) => ((at + step) % count + count) % count;

        void DrawBook(Rect r, float u, float pad)
        {
            float h = u * 1.05f, y = r.y, gap = u * 0.22f;
            Rect Row() { var q = new Rect(r.x, y, r.width, h); y += h + gap; return q; }
            var list = PetKinds.Of(pet.Cat);
            int s = Choice(Row(), pet.Cat ? "Cats" : "Dogs", 2);
            if (s != 0) { pet.kind = PetKinds.Of(!pet.Cat)[0]; pet.coat = 0; return; }
            s = Choice(Row(), pet.Kind.name, list.Count);
            if (s != 0) { pet.kind = list[Turn(list.IndexOf(pet.kind), s, list.Count)]; pet.coat = 0; return; }
            s = Choice(Row(), pet.Coat.name, pet.Kind.coats.Length);
            if (s != 0) { pet.coat = Turn(pet.coat, s, pet.Kind.coats.Length); return; }
            s = Choice(Row(), pet.young ? (pet.Cat ? "Kitten" : "Puppy") : "Grown up", 2);
            if (s != 0) { pet.young = !pet.young; return; }
            s = Choice(Row(), pet.male ? "Boy" : "Girl", 2);
            if (s != 0) { pet.male = !pet.male; return; }
            Foot(r, y, u, pad, pet.Kind.about);
        }

        void DrawCard(Rect r, float u, float pad)
        {
            float y = r.y;
            RanchHud.Label(new Rect(r.x, y, r.width, u * 1.2f), pet.Title, title); y += u * 1.3f;
            RanchHud.Label(new Rect(r.x, y, r.width, u * 1.1f), pet.Line, label); y += u * 1.2f;
            Foot(r, y, u, pad, pet.Kind.about);
        }

        /// <summary>What the pet is like, what it costs and the button to take it home, or why not.</summary>
        void Foot(Rect r, float y, float u, float pad, string about)
        {
            var go = new Rect(r.x, r.yMax - u * 1.25f, r.width, u * 1.25f);
            string no = PetBook.Full ? $"Your house is full: {PetBook.Most} pets." : RanchWallet.Coins < pet.Fee ? $"The fee is {pet.Fee} coins. You have {RanchWallet.Coins}." : null;
            string line = about + "\n" + (no ?? $"The fee is {pet.Fee} coins and covers shots, 5 meals, a bed and a bowl. First you play together in the kennel.");
            RanchHud.Label(new Rect(r.x, y, r.width, Mathf.Max(u, go.y - y - pad * 0.5f)), line, left);
            bool was = GUI.enabled;
            GUI.enabled = was && no == null;
            if (RanchHud.Button(go, "Adopt", button))
            {
                if (string.IsNullOrEmpty(pet.name) || fromBook) pet.name = PetKinds.NameFor(Random.Range(0, 1000), pet.male);
                // First to the play kennel: you play, feed and water it, and then it goes home with you (B1742).
                if (kennel != null && kennel.Begin(pet.Copy(), taken, away)) { Close(); return; }
                typed = pet.name;
                nameFrom = page;
                page = Page.Name;
            }
            GUI.enabled = was;
        }

        void DrawName(Rect r, float u, float pad)
        {
            float y = r.y;
            RanchHud.Label(new Rect(r.x, y, r.width, u * 1.2f), $"What will you call your {pet.Title}?", label); y += u * 1.35f;
            typed = Field(new Rect(r.x, y, r.width, u * 1.2f), typed); y += u * 1.4f;
            if (RanchHud.Button(new Rect(r.x + r.width * 0.15f, y, r.width * 0.7f, u), "Another name", button))
            {
                StopTyping();
                string was = typed;
                for (int k = 0; k < 8 && typed == was; k++) typed = PetKinds.NameFor(Random.Range(0, 1000), pet.male);
            }
            var go = new Rect(r.x, r.yMax - u * 1.25f, r.width, u * 1.25f);
            if (!RanchHud.Button(go, $"Take {(typed.Trim().Length > 0 ? typed.Trim() : "me")} home: {pet.Fee} coins", button)) return;
            if (!PetBook.Adopt(pet, typed)) { Say($"The fee is {pet.Fee} coins. You have {RanchWallet.Coins}."); Close(); return; }
            string name = PetBook.Mine[PetBook.Mine.Count - 1].name;
            taken?.Invoke();
            Close();
            GameSound.GameSounds.PlayUi(GameSound.GameSounds.UiConfirm);
            Say($"{name} is yours! The center drives {name} to your ranch house. Look for {(pet.male ? "him" : "her")} inside, and tap Come along to go out together.", 8f);
        }

        /// <summary>One of your pets: how close you are, its food, and a line each for food, treats, toys and tricks.</summary>
        void DrawOwn(Rect r, float u, float pad)
        {
            float y = r.y, h = u * 1.08f, gap = u * 0.14f;
            int grows = own.young ? own.DaysLeft(PetBook.Today) : 0;
            RanchHud.Label(new Rect(r.x, y, r.width, h), $"{own.Title}  ·  {own.Line}" + (!own.young ? "" : grows == 1 ? "  ·  grows up tomorrow" : $"  ·  grows up in {grows} days"), label); y += h;
            Bond(new Rect(r.x, y, r.width, u * 0.8f), own.level >= PetTricks.Levels && own.bond >= 0.999f ? 1f : own.bond, label, $"Bond level {own.level} of {PetTricks.Levels}: {PetBook.Percent(own)}%"); y += u * 0.8f + gap;
            bool near = play != null && play.Reaches(own);
            int fed = own.fed - PetBook.Today + 1;
            string state = PetBook.Hungry(own) ? $"{own.name} has no food for today." : fed <= 1 ? "Fed for today." : $"Has food for {fed} days.";
            if (!near) state += play != null && play.Busy ? " Busy with a pet just now." : own.along ? " Get down and stand by your pet to play." : " Go to your ranch house to play, or tap Come along.";
            RanchHud.Label(new Rect(r.x, y, r.width, h), state, left); y += h + gap;

            string food = PetGoods.FoodFor(own);
            int meals = PetGoods.Have(food);
            if (Row(new Rect(r.x, y, r.width, h), $"{PetGoods.Find(food).name}: {(meals == 0 ? "none left" : meals + (meals == 1 ? " meal" : " meals"))}", 1, "Feed", near && meals > 0 && CanFill(), out _)) { if (play.Feed(own)) Close(); return; }
            y += h + gap;
            var treats = PetGoods.Yours(PetGoods.Shelf.Treat, own.Cat);
            treatAt = treats.Count == 0 ? 0 : Mathf.Clamp(treatAt, 0, treats.Count - 1);
            if (Row(new Rect(r.x, y, r.width, h), treats.Count == 0 ? "No treats yet" : $"{treats[treatAt].name}: {PetGoods.Have(treats[treatAt].id)}", treats.Count, "Treat", near && treats.Count > 0, out int turn)) { if (play.Treat(own, treats[treatAt].id)) Close(); return; }
            if (turn != 0) treatAt = Turn(treatAt, turn, treats.Count);
            y += h + gap;
            var toys = PetGoods.Yours(PetGoods.Shelf.Toy, own.Cat);
            toyAt = toys.Count == 0 ? 0 : Mathf.Clamp(toyAt, 0, toys.Count - 1);
            if (Row(new Rect(r.x, y, r.width, h), toys.Count == 0 ? "No toys yet" : toys[toyAt].name, toys.Count, "Play", near && toys.Count > 0, out turn)) { if (play.Play(own, toys[toyAt].id)) Close(); return; }
            if (turn != 0) toyAt = Turn(toyAt, turn, toys.Count);
            y += h + gap;
            // All five are listed; the ones to come say at which level.
            var tricks = PetTricks.Of(own);
            trickAt = Mathf.Clamp(trickAt, 0, tricks.Length - 1);
            bool knows = trickAt < own.level;
            if (Row(new Rect(r.x, y, r.width, h), PetTricks.Name(tricks[trickAt], own.Cat) + (knows ? "" : $" (level {trickAt + 1})"), tricks.Length, "Trick", near && knows, out turn)) { if (play.Show(own, tricks[trickAt])) Close(); return; }
            if (turn != 0) trickAt = Turn(trickAt, turn, tricks.Length);
            y += h + gap;
            float half = (r.width - pad) * 0.5f;
            if (RanchHud.Button(new Rect(r.x, y, half, h), own.along ? "Send home" : "Come along", button))
            {
                if (own.along) { PetBook.Along(own, false); Say($"{own.name} heads home.", 3.5f); } else Say(PetPack.Bring(own), 4f);
                Close();
                return;
            }
            if (RanchHud.Button(new Rect(r.x + half + pad, y, half, h), "Name and home", button)) { typed = own.name; sure = false; page = Page.Keep; }
        }

        /// <summary>The bowl has room for more.</summary>
        bool CanFill() { var b = PetGoods.Bowls; return own.fed < PetBook.Today + (b != null ? b.holds : 1) - 1; }

        /// <summary>"&lt; what &gt;" and the button that does it.</summary>
        bool Row(Rect r, string words, int count, string act, bool can, out int turn)
        {
            float w = r.width * 0.27f;
            turn = Choice(new Rect(r.x, r.y, r.width - w - r.height * 0.15f, r.height), words, count);
            bool was = GUI.enabled;
            GUI.enabled = was && can;
            bool hit = RanchHud.Button(new Rect(r.xMax - w, r.y, w, r.height), act, button);
            GUI.enabled = was;
            return hit;
        }

        void DrawKeep(Rect r, float u)
        {
            float y = r.y;
            RanchHud.Label(new Rect(r.x, y, r.width, u * 1.2f), own.Title, label); y += u * 1.35f;
            typed = Field(new Rect(r.x, y, r.width, u * 1.2f), typed); y += u * 1.4f;
            if (RanchHud.Button(new Rect(r.x, y, r.width, u * 1.1f), "Keep this name", button)) { StopTyping(); PetBook.Rename(own, typed); page = Page.Own; return; }
            if (RanchHud.Button(new Rect(r.x + r.width * 0.1f, r.yMax - u * 1.1f, r.width * 0.8f, u * 1.1f), sure ? $"Tap again to say goodbye to {own.name}" : "Find another home", button))
            {
                if (!sure) { sure = true; return; }
                PetBook.Leave(own);
                Say($"The center found {own.name} a kind new family.", 5f);
                Close();
            }
        }

        // ------------------------------------------------------------------ the desk's shop

        static readonly (PetGoods.Shelf shelf, string name)[] Shelves = { (PetGoods.Shelf.Toy, "Toys"), (PetGoods.Shelf.Food, "Food"), (PetGoods.Shelf.Treat, "Treats"), (PetGoods.Shelf.Bowl, "Bowls") };

        void DrawShop(Rect r, float u, float pad)
        {
            float w = (r.width - pad * 3f) / 4f;
            for (int i = 0; i < Shelves.Length; i++)
            {
                GUI.color = shelf == Shelves[i].shelf ? Color.white : new Color(1f, 1f, 1f, 0.6f);
                if (RanchHud.Button(new Rect(r.x + i * (w + pad), r.y, w, u), Shelves[i].name, button)) { shelf = Shelves[i].shelf; shopPage = 0; }
            }
            GUI.color = Color.white;
            var list = PetGoods.On(shelf);
            int cu = Mathf.RoundToInt(u * 0.5f);
            var area = new Rect(r.x, r.y + u + pad, r.width, r.height - u - pad);
            var strip = new Rect(area.x, area.yMax - u, area.width, u);
            Economy.Cards.Layout(area, list.Count, cu, out int cols, out int rows);
            if (!RanchHud.Narrow) cols = 4;
            if (list.Count > cols * rows) area.height -= u * 1.2f;
            Economy.Cards.Pager(strip, ref shopPage, list.Count, cols * rows, cu);
            for (int i = 0; i < cols * rows; i++)
            {
                int k = shopPage * cols * rows + i;
                if (k >= list.Count) break;
                var g = list[k];
                int have = PetGoods.Have(g.id);
                bool yours = !g.UsedUp && have > 0;
                string line = g.note + (g.UsedUp && have > 0 ? $"\nYou have {have}" : "");
                if (Economy.Cards.Draw(Economy.Cards.Cell(area, i, cols, rows), PetGoods.Picture(g.id), g.name, line, yours ? "Yours" : $"{g.price} coins", !yours && RanchWallet.Coins >= g.price, cu) && PetGoods.Buy(g))
                    GameSound.GameSounds.PlayUi(GameSound.GameSounds.UiConfirm);
            }
        }

        /// <summary>How close you are: a bar with the word in it.</summary>
        internal static void Bond(Rect r, float share, GUIStyle style, string words = "Bond")
        {
            Box(r, new Color(1f, 1f, 1f, 0.14f));
            Box(new Rect(r.x, r.y, r.width * Mathf.Clamp01(share), r.height), new Color(0.72f, 0.36f, 0.24f, 0.95f));
            RanchHud.Label(r, words, style);
        }

        void DrawMine(Rect area, float u)
        {
            bool narrow = RanchHud.Narrow;
            int cols = narrow ? 2 : 3, rows = narrow ? 3 : area.height > u * 9f ? 2 : 1, per = cols * rows;
            var strip = new Rect(area.x, area.yMax - u, area.width, u);
            if (Mine.Count > per) { Economy.Cards.Pager(strip, ref minePage, Mine.Count, per, Mathf.RoundToInt(u * 0.5f)); area.height -= u * 1.2f; }
            else minePage = 0;
            for (int i = 0; i < per; i++)
            {
                int k = minePage * per + i;
                if (k >= Mine.Count) break;
                var m = Mine[k];
                if (Economy.Cards.Draw(Economy.Cards.Cell(area, i, cols, rows), PetPictures.For(m), m.name, (m.along ? "Out with you" : m.Title) + $"\nBond level {m.level}" + (PetBook.Mine.Contains(m) && PetBook.Hungry(m) ? ", hungry" : ""), "Open", true, Mathf.RoundToInt(u * 0.5f))) { OpenOwn(m); return; }
            }
        }

        // ------------------------------------------------------------------ typing (as SaveMenu and CharacterCreator do)

        TouchScreenKeyboard keyboard;

        string Field(Rect r, string value)
        {
            if (keyboard != null)
            {
                var st = keyboard.status;
                if (st == TouchScreenKeyboard.Status.Visible || st == TouchScreenKeyboard.Status.Done) value = Short(keyboard.text);
                if (st != TouchScreenKeyboard.Status.Visible) keyboard = null;
            }
            if (RanchHud.Button(r, (value.Length > 0 ? value : "Name") + (keyboard != null ? "|" : ""), field) && keyboard == null)
            {
                // A PC types in the shared box, which keeps the letters from pressing the game's own keys.
                if (!TouchScreenKeyboard.isSupported)
                {
                    if (PcPlay.PcInput.On) PcPlay.PcTextBox.Ask("Name", value, 20, words => { if (words.Length > 0) typed = Short(words); });
                    return value;
                }
                Saves.Breadcrumb.Mark("pets: keyboard open");
                keyboard = TouchScreenKeyboard.Open(value, TouchScreenKeyboardType.Default, false, false, false, false, "Name", 20);
            }
            return value;
        }

        static string Short(string s) { s = s ?? ""; return s.Length > 20 ? s.Substring(0, 20) : s; }

        void StopTyping()
        {
            if (keyboard != null && keyboard.status == TouchScreenKeyboard.Status.Visible) keyboard.active = false;
            keyboard = null;
        }
    }
}
