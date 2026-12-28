using System.Collections;
using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Pets
{
    /// <summary>
    /// Your pets' life in the ranch house (B1718; user, Dec 26, 2026: "dogs or cats that stay in your ranch house with
    /// you"). Each has a bed and shares the bowls in the kitchen. They walk about both floors, climb the stairs, nap,
    /// eat, and sleep through the night. Dogs trot to meet you when you come in and follow you about; cats please
    /// themselves. Walk up to one to pet it, or open its page to feed it and play.
    /// Adds itself to the player when the ranch scene loads. Pets are made only while you are near the house.
    /// </summary>
    public class PetHome : MonoBehaviour, IPetGround
    {
        const float Appear = 48f, Vanish = 66f, Reach = 1.9f;

        // In the house's own space (x and z are house.json's turned round), checked on its plan: by the fire, beside your
        // bed, under the front window, in the kitchen corner upstairs of the drawer chest, and so on.
        static readonly Vector3[] BedSpots =
        {
            new Vector3(3f, 0.72f, -2.115f), new Vector3(-4.2f, 3.3f, 2.35f), new Vector3(3.5f, 0.72f, 2.85f),
            new Vector3(-4.2f, 3.3f, -2.3f), new Vector3(2.15f, 0.72f, 2.85f), new Vector3(2.6f, 3.3f, 2.75f),
        };
        // The widest bed each place holds: the one by the fire lies between the footstool and the hearthstone, so it is for the small ones.
        static readonly float[] BedRoom = { 0.86f, 1.3f, 1.3f, 1.3f, 1.3f, 1.3f };
        static readonly Vector3 FoodSpot = new Vector3(-4.82f, 0.72f, -1.15f), WaterSpot = new Vector3(-4.82f, 0.72f, -0.7f);

        RanchPlayer player;
        RanchHouse house;
        PetPages pages;
        HouseWalk walk;
        Transform root;
        readonly List<PetActor> pets = new List<PetActor>();
        readonly List<PetInfo> who = new List<PetInfo>();
        readonly List<Transform> beds = new List<Transform>();
        readonly List<Vector3> way = new List<Vector3>();
        PetActor near;
        float nextLook;
        bool building, inHouse;
        GUIStyle button;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<PetHome>() != null) return;
            PetBook.Load();
            var home = p.gameObject.AddComponent<PetHome>();
            home.player = p;
            home.pages = PetPages.On(p.gameObject);
            var center = p.gameObject.AddComponent<PetCenter>();
            center.player = p;
            center.pages = home.pages;
            var kennel = p.gameObject.AddComponent<PetKennel>();
            kennel.player = p;
            kennel.pages = home.pages;
            center.kennel = kennel;
            home.pages.kennel = kennel;
            var pack = p.gameObject.AddComponent<PetPack>();
            pack.player = p;
            pack.pages = home.pages;
            var play = p.gameObject.AddComponent<PetPlay>();
            play.player = p;
            play.pages = home.pages;
            play.home = home;
            play.pack = pack;
            home.pages.play = play;
        }

        void OnEnable() { PetBook.Changed += Refill; PetBook.Grown += Regrow; RanchPlayer.ExtraOver += Over; }
        void OnDisable() { PetBook.Changed -= Refill; PetBook.Grown -= Regrow; RanchPlayer.ExtraOver -= Over; Clear(); }

        /// <summary>Someone left, went out with you or came back: the others stay where they are. One more pet than there are
        /// beds: everyone is made again. The lists keep the order of PetBook.Mine; a pet that is out has no body here.</summary>
        void Refill()
        {
            near = null;
            if (root == null) return;
            if (PetBook.Mine.Count > beds.Count) { Clear(); return; }
            for (int i = who.Count - 1; i >= 0; i--)
            {
                if (PetBook.Mine.Contains(who[i])) continue;
                if (pets[i] != null) Destroy(pets[i].gameObject);
                pets.RemoveAt(i); who.RemoveAt(i);
                if (i < beds.Count) { Destroy(beds[i].gameObject); beds.RemoveAt(i); }
            }
            for (int i = 0; i < who.Count; i++)
            {
                if (who[i].along && pets[i] != null) { Destroy(pets[i].gameObject); pets[i] = null; }
                else if (!who[i].along && pets[i] == null) pets[i] = Place(i);
            }
        }

        /// <summary>A grown pet needs its new body and a bigger bed: the house is furnished again at the next look.</summary>
        void Regrow(List<PetInfo> up) { Clear(); }

        int day;
        float dayAt;

        /// <summary>Once each game day, and a moment after the ranch is loaded (the clock reads its save first).</summary>
        void NewDay()
        {
            if (dayAt == 0f) { dayAt = Time.time + 3f; return; }
            if (Time.time < dayAt || PetBook.Today == day || !player.enabled || PetKennel.Busy) return;
            dayAt = Time.time + 1f;
            day = PetBook.Today;
            var up = PetBook.GrowUp();
            var hungry = PetBook.Meals(out var lost);
            string line = "";
            if (up.Count > 0) line = $"{PetPack.Names(up.ConvertAll(p => p.name))} {(up.Count == 1 ? "is" : "are")} all grown up!";
            if (hungry.Count > 0) line += (line.Length > 0 ? "\n" : "") + $"{PetPack.Names(hungry.ConvertAll(p => p.name))} {(hungry.Count == 1 ? "needs" : "need")} food today.";
            if (lost.Count > 0) line += (line.Length > 0 ? "\n" : "") + $"{PetPack.Names(lost.ConvertAll(p => p.name))} went without food and lost some bond.";
            if (line.Length > 0) pages.Say(line, 7f);
        }

        void Clear()
        {
            if (root != null) Destroy(root.gameObject);
            root = null;
            pets.Clear();
            who.Clear();
            beds.Clear();
            near = null;
        }

        void Update()
        {
            if (player == null) return;
            NewDay();
            if (Time.time >= nextLook)
            {
                nextLook = Time.time + 0.3f;
                Look();
            }
            if (root == null) return;
            for (int i = 0; i < pets.Count; i++) if (pets[i] != null) Think(pets[i], i);
        }

        void Look()
        {
            near = null;
            if (PetBook.Mine.Count == 0 && root == null) return;
            if (house == null) house = FindFirstObjectByType<RanchHouse>();
            if (house == null) return;
            float d = Vector3.Distance(player.transform.position, house.transform.position);
            if (d > Vanish) { if (root != null) Clear(); return; }
            if (d < Appear && house.inside != null && house.inside.activeInHierarchy)
            {
                if (walk == null && !building) { building = true; StartCoroutine(Survey()); return; }
                if (walk != null && walk.Ready && root == null && PetBook.Mine.Count > 0) Fill();
            }
            if (root == null) return;
            bool now = !player.Riding && house.Contains(player.transform.position + Vector3.up * 0.8f);
            if (now && !inHouse) Greet();
            inHouse = now;
            float best = Reach;
            if (now)
                foreach (var p in pets)
                {
                    if (p == null) continue;
                    float at = Vector3.Distance(p.transform.position, player.transform.position - Vector3.up * 0.1f);
                    if (at < best) { best = at; near = p; }
                }
        }

        IEnumerator Survey()
        {
            Physics.SyncTransforms();
            var w = new HouseWalk(house);
            yield return StartCoroutine(w.Build(house, 260));
            if (w.Ready) walk = w; else Debug.LogWarning("[Pets] the ranch house has no floor to walk on");
            building = false;
        }

        // ------------------------------------------------------------------ furnishing

        void Fill()
        {
            Furnish();
            for (int i = 0; i < PetBook.Mine.Count; i++)
            {
                who.Add(PetBook.Mine[i]);
                pets.Add(who[i].along ? null : Place(i));
            }
        }

        /// <summary>A pet's body somewhere in the house, or in its bed at night.</summary>
        PetActor Place(int i)
        {
            var pet = PetMaker.Make(who[i], root);
            if (pet == null) return null;
            pet.plan = i;
            if (Night) { Lay(pet, i, "Sleep"); return pet; }
            pet.transform.position = walk.Anywhere(pet.Length * 0.5f);
            pet.transform.rotation = Quaternion.Euler(0f, Random.Range(0f, 360f), 0f);
            pet.motion.Set(Random.value < 0.5f ? "Sit" : "Stand", Random.value * 2f);
            pet.thinkAt = Time.time + Random.Range(0.5f, 6f);
            return pet;
        }

        void Furnish()
        {
            root = new GameObject("PetsAtHome").transform;
            root.SetParent(house.transform, false);
            var taken = new bool[BedSpots.Length];
            for (int i = 0; i < PetBook.Mine.Count && i < BedSpots.Length; i++)
            {
                var m = PetMoves.Load(PetBook.Mine[i].Body);
                beds.Add(Bed(BedSize(m != null ? m.length : 0.6f), taken));
            }
            FoodBowl();
            Thing("PetWater", WaterSpot, 1f);
        }

        float bowlOut;                  // how far the bowl's food is out from the food spot: the bigger bowls stand off the wall

        /// <summary>The best bowl you own (B1797), or the center's plain one.</summary>
        void FoodBowl()
        {
            var own = PetGoods.Bowls;
            string model = own == null ? "PetFood" : own.id == "bowl_stone" ? "PetBowlStone" : own.id == "bowl_steel" ? "PetBowlSteel" : "PetFeeder";
            float off = own == null ? 0f : model == "PetFeeder" ? 0.07f : 0.04f;
            var t = Thing(model, FoodSpot + Vector3.right * off, 1f);
            bowlOut = model == "PetFeeder" ? off + 0.055f : off;
            if (own == null) return;
            if (model == "PetFeeder") t.localRotation = Quaternion.Euler(0f, 90f, 0f);        // its back to the wall
            foreach (var r in t.GetComponentsInChildren<Renderer>()) r.sharedMaterial = PetMaker.Coat("Pets/Things/pet_goods");
        }

        /// <summary>A bed in the first free place wide enough for it, or cut down to fit the last one left.</summary>
        Transform Bed(float size, bool[] taken)
        {
            int at = -1;
            for (int k = 0; k < taken.Length && at < 0; k++) if (!taken[k] && BedRoom[k] >= size) at = k;
            for (int k = 0; k < taken.Length && at < 0; k++) if (!taken[k]) at = k;
            taken[at] = true;
            return Thing("PetBed", BedSpots[at], Mathf.Min(size, BedRoom[at]));
        }

        static float BedSize(float length) => Mathf.Clamp(length * 1.2f, 0.55f, 1.3f);

        Transform Thing(string model, Vector3 at, float size)
        {
            var prefab = Resources.Load<GameObject>("Pets/Things/" + model);
            var holder = new GameObject(model).transform;
            holder.SetParent(root, false);
            holder.localPosition = at;
            holder.localScale = new Vector3(size, Mathf.Lerp(1f, size, 0.5f), size);
            if (prefab == null) { Debug.LogWarning("[Pets] no model " + model); return holder; }
            var go = Instantiate(prefab, holder);
            go.transform.localPosition = Vector3.zero;
            foreach (var r in go.GetComponentsInChildren<Renderer>()) r.sharedMaterial = PetMaker.Coat("Pets/Things/pet_things");
            return holder;
        }

        /// <summary>The top of a bed's cushion.</summary>
        static Vector3 On(Transform bed) => bed.position + Vector3.up * 0.045f * bed.localScale.y;

        void Lay(PetActor pet, int i, string pose)
        {
            if (i >= beds.Count) return;
            pet.transform.position = On(beds[i]);
            pet.transform.rotation = Quaternion.Euler(0f, house.transform.eulerAngles.y + 40f + i * 75f, 0f);
            pet.motion.Set(pose, Random.value * 3f);
            pet.thinkAt = Time.time + Random.Range(20f, 60f);
        }

        // ------------------------------------------------------------------ what they do

        static bool Night { get { var c = RanchClock.Instance; return c != null && (c.hour >= 21f || c.hour < 6.4f); } }

        /// <summary>You came in: dogs come running, a cat may.</summary>
        void Greet()
        {
            if (Night) return;
            foreach (var p in pets)
            {
                if (p == null) continue;
                if (p.motion.Pose == "Sleep" && Random.value < 0.6f) continue;
                if (p.info.Cat && Random.value < 0.65f) continue;
                p.thinkAt = Time.time + Random.Range(0.2f, 1.2f);
                p.plan = Come;
            }
        }

        const int Come = -1;

        float FeetY => player.transform.position.y;

        /// <summary>A free place beside you, on the pet's side.</summary>
        Vector3 BesideYou(PetActor pet, float away)
        {
            var from = pet.transform.position - player.transform.position; from.y = 0f;
            if (from.sqrMagnitude < 0.01f) from = -player.transform.forward;
            return walk.Near(player.transform.position + from.normalized * away, pet.Length * 0.3f);
        }

        bool Walk(PetActor pet, Vector3 to, bool trot, System.Action there)
        {
            if (!walk.Way(pet.transform.position, to, Mathf.Max(0.16f, pet.Length * 0.24f), way)) return false;
            pet.Go(way, trot, there);
            return true;
        }

        void Wait(PetActor pet, float least, float most) { pet.thinkAt = Time.time + Random.Range(least, most); }

        void Think(PetActor pet, int i)
        {
            if (pet.busy) return;
            var you = player.transform.position;
            float gap = new Vector2(you.x - pet.transform.position.x, you.z - pet.transform.position.z).magnitude;
            bool level = Mathf.Abs(you.y - pet.transform.position.y) < 1.2f;
            if (pet.Walking)
            {
                // Nobody walks through you or through each other: stop short and wait a moment.
                var ahead = pet.transform.position + pet.transform.forward * (pet.Length * 0.5f + 0.15f);
                if (level && new Vector2(you.x - ahead.x, you.z - ahead.z).magnitude < 0.4f && gap > 0.2f)
                {
                    bool came = pet.plan == Come;
                    pet.Stay();
                    if (came) { Meet(pet); return; }
                    Wait(pet, 1.5f, 3f);
                    return;
                }
                for (int k = 0; k < i; k++)
                    if (pets[k] != null && (pets[k].transform.position - ahead).sqrMagnitude < 0.09f + pets[k].Length * pets[k].Length * 0.08f) { pet.Stay(); Wait(pet, 1f, 3f); return; }
                return;
            }
            // You are standing on its toes: it gets up and moves over.
            if (level && !player.Riding && gap < 0.28f + pet.Length * 0.18f && pet.plan != Come)
            {
                var off = pet.transform.position - you; off.y = 0f;
                if (off.sqrMagnitude < 0.001f) off = pet.transform.forward;
                Walk(pet, walk.Near(pet.transform.position + off.normalized * (0.6f + pet.Length * 0.4f), pet.Length * 0.3f), false, null);
                Wait(pet, 2f, 5f);
                return;
            }
            if (Time.time < pet.thinkAt) return;
            if (pet.plan == Come && inHouse)
            {
                pet.plan = i;
                if (gap < 1.4f && level) { Meet(pet); return; }
                pet.plan = Come;
                if (Walk(pet, BesideYou(pet, 0.75f + pet.Length * 0.3f), !pet.info.Cat, () => Meet(pet))) { Wait(pet, 20f, 25f); return; }
                pet.plan = i;
            }
            pet.plan = i;
            if (Night) { ToBed(pet, i, "Sleep", 40f, 90f); return; }
            float r = Random.value;
            bool cat = pet.info.Cat;
            if (inHouse && r < (cat ? 0.1f : 0.35f)) { pet.plan = Come; pet.thinkAt = Time.time + 0.1f; return; }
            r = Random.value;
            if (r < 0.14f) { ToBowl(pet); return; }
            if (r < (cat ? 0.42f : 0.28f)) { ToBed(pet, i, r < 0.2f ? "Lie" : "Sleep", 25f, cat ? 80f : 45f); return; }
            if (r < 0.62f && pet.motion.Settled)
            {
                // Stays where it is a while.
                if (pet.motion.Pose == "Sleep") pet.Take("Lie");
                else pet.Take(r < 0.42f ? "Sit" : r < 0.52f ? "Lie" : "Stand");
                Wait(pet, 6f, 20f);
                return;
            }
            var to = walk.Anywhere(pet.Length * 0.55f);
            foreach (var o in pets) if (o != pet && o != null && (o.transform.position - to).sqrMagnitude < 0.8f) { Wait(pet, 0.5f, 1.5f); return; }
            if (!Walk(pet, to, !cat && Random.value < 0.25f, () => { pet.Take(Random.value < 0.5f ? "Sit" : "Stand"); Wait(pet, 4f, 14f); })) Wait(pet, 2f, 4f);
            else Wait(pet, 20f, 30f);
        }

        /// <summary>At your side: happy to see you, then it sits down by you.</summary>
        void Meet(PetActor pet)
        {
            pet.plan = pets.IndexOf(pet);
            pet.Face(player.transform.position);
            pet.Take(pet.info.Cat ? "Sit" : pet.info.young && Random.value < 0.4f ? "Bow" : "Happy");
            if (Random.value < 0.35f) pet.Speak(0.45f);
            Wait(pet, 4f, 9f);
        }

        void ToBed(PetActor pet, int i, string pose, float least, float most)
        {
            if (i >= beds.Count) { pet.Take(pose); Wait(pet, least, most); return; }
            var bed = On(beds[i]);
            if ((pet.transform.position - bed).sqrMagnitude < 0.01f) { pet.Take(pose); Wait(pet, least, most); return; }
            if (!walk.Way(pet.transform.position, bed, pet.Length * 0.24f, way)) { pet.Take("Lie"); Wait(pet, least, most); return; }
            way.Add(bed);
            pet.Go(way, false, () => { pet.Take(pose); Wait(pet, least, most); });
            Wait(pet, 60f, 70f);
        }

        void ToBowl(PetActor pet)
        {
            bool water = Random.value < 0.4f;
            var bowl = house.transform.TransformPoint(water ? WaterSpot : FoodSpot + Vector3.right * bowlOut);
            var back = house.transform.TransformDirection(Vector3.right);              // out into the kitchen from its east wall
            var stand = bowl + back * (pet.Length * 0.5f + 0.02f);
            foreach (var o in pets) if (o != pet && o != null && (o.transform.position - stand).sqrMagnitude < 0.5f) { Wait(pet, 3f, 8f); return; }
            if (!walk.Way(pet.transform.position, stand + back * 0.25f, pet.Length * 0.24f, way)) { Wait(pet, 3f, 8f); return; }
            way.Add(stand);
            pet.Go(way, false, () => { pet.Face(bowl); pet.motion.Halt(); StartCoroutine(Eat(pet)); });
            Wait(pet, 45f, 50f);
        }

        IEnumerator Eat(PetActor pet)
        {
            yield return new WaitForSeconds(0.7f);
            if (pet == null || pet.Walking || pet.busy) yield break;
            pet.Take("Eat");
            Wait(pet, 7f, 14f);
            while (pet != null && Time.time < pet.thinkAt - 0.2f && !pet.Walking && !pet.busy) yield return null;
            if (pet != null && !pet.Walking && !pet.busy) pet.Take("Stand");
        }

        // ------------------------------------------------------------------ playing with you (PetPlay)

        /// <summary>This pet's body in the house, while you are in there too.</summary>
        internal PetActor Body(PetInfo info) { int i = who.IndexOf(info); return inHouse && i >= 0 && i < pets.Count ? pets[i] : null; }

        bool IPetGround.Way(PetActor pet, Vector3 to, List<Vector3> points) => walk.Way(pet.transform.position, to, Mathf.Max(0.16f, pet.Length * 0.24f), points);
        Vector3 IPetGround.Spot(PetActor pet, Vector3 want) => walk.Near(want, pet.Length * 0.3f);

        bool IPetGround.Bowl(PetActor pet, out Vector3 bowl, out Vector3 stand)
        {
            bowl = house.transform.TransformPoint(FoodSpot + Vector3.right * bowlOut);
            stand = bowl + house.transform.TransformDirection(Vector3.right) * (pet.Length * 0.5f + 0.02f);
            // It eats in the kitchen when it can get there; from the bedroom you set a bowl down.
            return Mathf.Abs(pet.transform.position.y - bowl.y) < 1f;
        }

        void IPetGround.Hold(PetActor pet, bool on)
        {
            pet.busy = on;
            int i = pets.IndexOf(pet);
            if (i >= 0) pet.plan = i;
            pet.thinkAt = Time.time + (on ? 0f : 3f);
        }

        // ------------------------------------------------------------------ you and them

        bool Shows => near != null && !near.busy && !World.WorldPanels.AnyOpen;

        static void Rects(out Rect pat, out Rect name, out Rect come)
        {
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.1f), w = Mathf.Min(h * 3.6f, GameScreen.width * 0.42f);
            pat = new Rect(GameScreen.safeArea.x + h * 0.4f, GameScreen.height * 0.44f + h * 1.2f, w, h);
            name = new Rect(pat.x, pat.yMax + h * 0.2f, w * 0.48f, h * 0.8f);
            come = new Rect(name.xMax + w * 0.04f, name.y, w * 0.48f, h * 0.8f);
        }

        bool Over(Vector2 gui)
        {
            if (!Shows) return false;
            Rects(out var pat, out var name, out var come);
            return pat.Contains(gui) || name.Contains(gui) || come.Contains(gui);
        }

        void OnGUI()
        {
            if (!Shows || RanchHud.Covered) return;
            if (button == null) button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            button.fontSize = Mathf.Max(13, RanchHud.FontBase / 32);
            Rects(out var pat, out var name, out var come);
            if (RanchHud.Button(pat, "Pet " + near.info.name, button)) { Pat(near); return; }
            if (RanchHud.Button(name, "Care", button)) { pages.OpenOwn(near.info); return; }
            if (RanchHud.Button(come, "Come along", button)) pages.Say(PetPack.Bring(near.info, near.transform), 4f);
        }

        static readonly string[] DogLikes = { "{0} leans into your hand.", "{0} wags all over.", "{0} gives you a paw.", "{0} rolls those big eyes at you." };
        static readonly string[] CatLikes = { "{0} purrs.", "{0} rubs against your boots.", "{0} blinks at you slowly.", "{0} pushes a soft head into your hand." };

        void Pat(PetActor pet)
        {
            pet.Stay();
            pet.plan = pets.IndexOf(pet);
            if (pet.motion.Pose != "Sleep" && pet.motion.Pose != "Lie") { pet.Face(player.transform.position); pet.Take(pet.info.Cat ? "Sit" : "Happy"); }
            else if (pet.motion.Pose == "Sleep") pet.Take("Lie");
            var lines = pet.info.Cat ? CatLikes : DogLikes;
            if (pet.info.Cat) GameSound.GameSounds.Play("Pets/purr", pet.transform.position, 0.7f, 8f);
            else if (Random.value < 0.5f) pet.Speak(0.4f);
            string bond = PetBook.Closer(pet.info, PetBook.Fun.Pat);
            pages.Say(string.Format(lines[Random.Range(0, lines.Length)], pet.info.name) + bond, 3f);
            Wait(pet, 5f, 9f);
        }

#if UNITY_EDITOR
        /// <summary>The editor's stills: these pets at home in the poses given, with their beds and bowls. Returns what to
        /// remove again.</summary>
        public static GameObject ForStill(RanchHouse h, PetInfo[] who, string[] pose, Vector3[] at, float[] yaw)
        {
            var go = new GameObject("PetStill");
            go.SetActive(false);
            var home = go.AddComponent<PetHome>();
            home.house = h;
            home.root = new GameObject("PetsAtHome").transform;
            home.root.SetParent(h.transform, false);
            var taken = new bool[BedSpots.Length];
            for (int i = 0; i < who.Length; i++)
            {
                var pet = PetMaker.Make(who[i], home.root);
                if (pet == null) continue;
                home.beds.Add(home.Bed(BedSize(pet.Length), taken));
                pet.transform.localPosition = pose[i] == "Sleep" ? h.transform.InverseTransformPoint(On(home.beds[i])) : at[i];
                pet.transform.localRotation = Quaternion.Euler(0f, yaw[i], 0f);
                if (pose[i] == "Eat") pet.transform.localPosition = FoodSpot + Vector3.right * (pet.Length * 0.5f + 0.02f);
                pet.motion.Set(pose[i], 0.5f);
            }
            home.Thing("PetFood", FoodSpot, 1f);
            home.Thing("PetWater", WaterSpot, 1f);
            var made = home.root.gameObject;
            DestroyImmediate(go);
            return made;
        }

        /// <summary>Walks every way in the house the pets need and reports it to the build's log.</summary>
        public static bool Check(RanchHouse h)
        {
            Physics.SyncTransforms();
            var w = new HouseWalk(h);
            var steps = w.Build(h, 0);
            while (steps.MoveNext()) { }
            if (!w.Ready) { Debug.LogWarning("[Pets] walk FAIL: no floor found in the ranch house"); return false; }
            var path = new List<Vector3>();
            bool ok = true;
            var from = h.transform.TransformPoint(BedSpots[2]);
            for (int i = 0; i < BedSpots.Length + 2; i++)
            {
                var spot = i < BedSpots.Length ? BedSpots[i] : i == BedSpots.Length ? FoodSpot + Vector3.right * 0.5f : WaterSpot + Vector3.right * 0.5f;
                var to = h.transform.TransformPoint(spot);
                var stand = w.Near(to, 0f);
                if (Vector3.Distance(stand, to) > 0.35f || !w.Way(from, to, i == 0 ? 0.2f : 0.3f, path)) { ok = false; Debug.LogWarning($"[Pets] walk FAIL: no way to {(i < BedSpots.Length ? "bed " + i : "the bowls")} at {spot}, nearest {h.transform.InverseTransformPoint(stand)}"); }
            }
            // No bed inside a wall, the hearthstone or a piece of furniture: nothing solid within its rim, just over the floor.
            for (int i = 0; i < BedSpots.Length; i++)
                for (int k = 0; k < 48; k++)
                {
                    float a = k * Mathf.PI / 8f, r = BedRoom[i] * 0.5f * (1f - k / 16 * 0.3f);
                    var p = h.transform.TransformPoint(BedSpots[i] + new Vector3(Mathf.Cos(a) * r, 0.05f, Mathf.Sin(a) * r));
                    var hit = Physics.OverlapSphere(p, 0.02f, ~0, QueryTriggerInteraction.Ignore);
                    if (hit.Length == 0) continue;
                    ok = false;
                    Debug.LogWarning($"[Pets] walk FAIL: bed {i} at {BedSpots[i]} runs into {hit[0].name}");
                    break;
                }
            Debug.Log($"[Pets] ranch house walk check: {w.Count} squares, {(ok ? "every bed and bowl can be reached" : "FAIL")}");
            return ok;
        }
#endif
    }
}
