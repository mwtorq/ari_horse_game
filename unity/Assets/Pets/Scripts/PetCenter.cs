using System;
using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Pets
{
    /// <summary>
    /// The Pet Adoption Center in the city (B1718): dogs, puppies, cats and kittens in its rooms, new ones every game
    /// day. Walk up to one to meet it and take it home, or open the adoption book at the front desk and pick any breed,
    /// color and age. The rooms are in Resources/Pets/center.json (Tools/world/pet_center.py writes it with the model).
    /// Added to the player by PetHome. The animals are made only while you are near the center.
    /// </summary>
    public class PetCenter : MonoBehaviour
    {
        public const string Model = "LM_PetCenter";
        const float Appear = 46f, Vanish = 70f, Reach = 2.9f, DeskReach = 3.6f;

        [Serializable] internal class Pen { public string kind = ""; public float x = 0f, y = 0f, z = 0f, hx = 0f, hz = 0f; }
        /// <summary>The play kennel: the clear floor for the pet, where the bowls stand and where you come in (B1742).</summary>
        [Serializable] internal class Room { public float x0 = 0f, x1 = 0f, z0 = 0f, z1 = 0f, y = 0f, foodX = 0f, foodZ = 0f, waterX = 0f, waterZ = 0f, bowlY = 0f, youX = 0f, youZ = 0f; }
        [Serializable] internal class Plan { public float deskX = 0f, deskY = 0f, deskZ = 0f; public Room kennel = new Room(); public Pen[] pens = new Pen[0]; }

        /// <summary>One animal's part of a room, in the building's own space.</summary>
        struct Place { public Vector3 middle; public float hx, hz; }

        internal RanchPlayer player;
        internal PetPages pages;
        internal PetKennel kennel;
        Transform building, root;
        static Plan plan;
        readonly List<PetActor> pets = new List<PetActor>();
        readonly List<Place> places = new List<Place>();
        readonly List<Vector3> way = new List<Vector3>();
        List<(PetInfo pet, Place place, int slot)> coming;
        PetActor near;
        bool atDesk;
        int day = -1;
        float nextLook;
        GUIStyle button;

        internal static Plan Rooms()
        {
            if (plan != null) return plan;
            var t = Resources.Load<TextAsset>("Pets/center");
            plan = t != null ? JsonUtility.FromJson<Plan>(t.text) : new Plan();
            return plan;
        }

        void OnEnable() { RanchPlayer.ExtraOver += Over; }
        void OnDisable() { RanchPlayer.ExtraOver -= Over; Clear(); }

        void Clear()
        {
            if (root != null) Destroy(root.gameObject);
            root = null;
            pets.Clear();
            places.Clear();
            coming = null;
            near = null;
            atDesk = false;
        }

        // ------------------------------------------------------------------ who is here today

        static int Today => RanchClock.Instance != null ? RanchClock.Instance.day : 1;

        /// <summary>The animals at the center on a game day, each with its place. The same all day long.</summary>
        static List<(PetInfo pet, Place place, int slot)> Stock(int today)
        {
            var list = new List<(PetInfo, Place, int)>();
            var rng = new System.Random(today * 7919 + 17);
            var dogs = Shuffled(PetKinds.Of(false), rng);
            var cats = Shuffled(PetKinds.Of(true), rng);
            int nextDog = 0, nextCat = 0, slot = 0;
            foreach (var pen in Rooms().pens)
            {
                bool cat = pen.kind == "cat" || pen.kind == "kitten", young = pen.kind == "puppy" || pen.kind == "kitten";
                int count = young ? 3 : pen.kind == "yard" ? 2 : 1;
                // A litter is one breed in its different colors.
                int litter = cat ? cats[nextCat % cats.Count] : dogs[(dogs.Count - 1 - nextDog + dogs.Count) % dogs.Count];
                for (int k = 0; k < count; k++)
                {
                    int kind = young ? (cat ? cats[(nextCat + k) % cats.Count] : litter) : cat ? cats[nextCat++ % cats.Count] : dogs[nextDog++ % dogs.Count];
                    var info = new PetInfo { kind = kind, young = young, male = rng.Next(2) == 0 };
                    info.coat = young && !cat ? (k + today) % info.Kind.coats.Length : rng.Next(info.Kind.coats.Length);
                    info.name = PetKinds.NameFor(rng.Next(1000) * 16 + slot, info.male);
                    var place = new Place { middle = new Vector3(pen.x, pen.y, pen.z), hx = pen.hx, hz = pen.hz };
                    if (count > 1)
                    {
                        // Side by side, each with its own share of the room, so they never stand in one another.
                        if (pen.hx >= pen.hz) { place.hx = pen.hx / count; place.middle.x += (k - (count - 1) * 0.5f) * 2f * place.hx; }
                        else { place.hz = pen.hz / count; place.middle.z += (k - (count - 1) * 0.5f) * 2f * place.hz; }
                    }
                    list.Add((info, place, slot++));
                }
            }
            return list;
        }

        static List<int> Shuffled(List<int> list, System.Random rng)
        {
            for (int i = list.Count - 1; i > 0; i--) { int k = rng.Next(i + 1); (list[i], list[k]) = (list[k], list[i]); }
            return list;
        }

        /// <summary>The ones you have taken home today are not at the center any more.</summary>
        static bool Gone(int slot) => RanchStore.GetInt("pets_gone_day", -1) == Today && (RanchStore.GetInt("pets_gone", 0) & (1 << slot)) != 0;

        static void Take(int slot)
        {
            int was = RanchStore.GetInt("pets_gone_day", -1) == Today ? RanchStore.GetInt("pets_gone", 0) : 0;
            RanchStore.SetInt("pets_gone_day", Today);
            RanchStore.SetInt("pets_gone", was | (1 << slot));
            RanchStore.Flush();
        }

        // ------------------------------------------------------------------ each moment

        void Update()
        {
            if (player == null) return;
            if (Time.time >= nextLook) { nextLook = Time.time + 0.25f; Look(); }
            if (root == null) return;
            if (coming != null && coming.Count > 0) { Bring(coming[0]); coming.RemoveAt(0); }        // one a frame
            for (int i = 0; i < pets.Count; i++) if (pets[i] != null && pets[i].gameObject.activeSelf) Think(pets[i], places[i]);
        }

        void Look()
        {
            near = null;
            atDesk = false;
            if (building == null)
            {
                if (Time.frameCount < 30) return;
                var go = GameObject.Find(Model);
                if (go == null) { nextLook = Time.time + 5f; return; }
                building = go.transform;
            }
            var you = player.transform.position;
            float d = Vector3.Distance(you, building.position);
            if (d > Vanish) { if (root != null) Clear(); return; }
            if (d > Appear && root == null) return;
            if (root != null && day != Today) Clear();
            if (root == null)
            {
                day = Today;
                root = new GameObject("PetsAtCenter").transform;
                root.SetPositionAndRotation(building.position, building.rotation);
                coming = Stock(day);
            }
            if (player.Riding) return;
            var desk = building.TransformPoint(new Vector3(Rooms().deskX, Rooms().deskY, Rooms().deskZ));
            atDesk = Flat(desk - you) < DeskReach && Mathf.Abs(desk.y - you.y) < 2f;
            float best = Reach;
            foreach (var p in pets)
            {
                if (p == null || !p.gameObject.activeSelf) continue;
                var to = p.transform.position - you;
                if (Mathf.Abs(to.y) > 1.5f) continue;
                float at = Flat(to);
                // The one you are looking at, when two are near.
                var look = player.view != null ? player.view.forward : player.transform.forward;
                at += Vector3.Angle(new Vector3(look.x, 0f, look.z), new Vector3(to.x, 0f, to.z)) * 0.008f;
                if (at < best) { best = at; near = p; }
            }
            if (near != null) atDesk = false;
        }

        static float Flat(Vector3 v) => new Vector2(v.x, v.z).magnitude;

        void Bring((PetInfo pet, Place place, int slot) one)
        {
            if (Gone(one.slot)) return;
            var pet = PetMaker.Make(one.pet, root);
            if (pet == null) return;
            pet.plan = one.slot;
            pet.transform.localPosition = Spot(pet, one.place);
            pet.transform.localRotation = Quaternion.Euler(0f, UnityEngine.Random.Range(0f, 360f), 0f);
            float r = UnityEngine.Random.value;
            pet.motion.Set(r < 0.3f ? "Sit" : r < 0.5f ? "Lie" : r < 0.65f ? "Sleep" : "Stand", UnityEngine.Random.value * 2f);
            pet.thinkAt = Time.time + UnityEngine.Random.Range(0.5f, 7f);
            pets.Add(pet);
            places.Add(one.place);
        }

        /// <summary>A place in its room where the whole animal fits whichever way it turns, as far as the room allows.</summary>
        static Vector3 Spot(PetActor pet, Place p)
        {
            float half = pet.Length * 0.5f;
            float x = Mathf.Max(0f, p.hx - half), z = Mathf.Max(0f, p.hz - half);
            return p.middle + new Vector3(UnityEngine.Random.Range(-x, x), 0f, UnityEngine.Random.Range(-z, z));
        }

        void Think(PetActor pet, Place place)
        {
            if (pet.Walking) return;
            var you = player.transform.position;
            float gap = Flat(you - pet.transform.position);
            if (gap < 0.3f + pet.Length * 0.2f && Mathf.Abs(you.y - pet.transform.position.y) < 1f)
            {
                // The cats and the yard dogs are loose: one you walk into moves over.
                var far = Spot(pet, place);
                for (int k = 0; k < 6 && Flat(root.TransformPoint(far) - you) < 1f; k++) far = Spot(pet, place);
                Send(pet, far, false, null);
                return;
            }
            if (Time.time < pet.thinkAt) return;
            float r = UnityEngine.Random.value;
            if (gap < 4.5f && Mathf.Abs(you.y - pet.transform.position.y) < 1.5f && r < (pet.info.Cat ? 0.35f : 0.75f) && !player.Riding)
            {
                // Someone to meet: to the near side of its room, and happy about it.
                var l = root.InverseTransformPoint(you);
                float half = pet.Length * 0.5f, x = Mathf.Max(0f, place.hx - half), z = Mathf.Max(0f, place.hz - half);
                var at = place.middle + new Vector3(Mathf.Clamp(l.x - place.middle.x, -x, x), 0f, Mathf.Clamp(l.z - place.middle.z, -z, z));
                if ((pet.transform.localPosition - at).sqrMagnitude > 0.06f) { Send(pet, at, !pet.info.Cat, () => Greet(pet)); return; }
                Greet(pet);
                return;
            }
            r = UnityEngine.Random.value;
            if (r < 0.35f) Send(pet, Spot(pet, place), false, () => { if (UnityEngine.Random.value < 0.5f) pet.Take("Sit"); Wait(pet, 3f, 10f); });
            else { pet.Take(r < 0.55f ? "Sit" : r < 0.75f ? "Lie" : r < 0.87f ? "Stand" : "Sleep"); Wait(pet, 6f, 18f); }
        }

        void Send(PetActor pet, Vector3 local, bool trot, Action there)
        {
            way.Clear();
            way.Add(root.TransformPoint(local));
            pet.Go(way, trot, there);
            Wait(pet, 12f, 15f);
        }

        static void Wait(PetActor pet, float least, float most) { pet.thinkAt = Time.time + UnityEngine.Random.Range(least, most); }

        void Greet(PetActor pet)
        {
            pet.Face(player.transform.position);
            float r = UnityEngine.Random.value;
            pet.Take(pet.info.Cat ? "Sit" : pet.info.young && r < 0.3f ? "Bow" : r < 0.75f ? "Happy" : "Sit");
            if (UnityEngine.Random.value < 0.12f) pet.Speak(0.4f);
            Wait(pet, 4f, 9f);
        }

        // ------------------------------------------------------------------ on screen

        bool Shows => (near != null || atDesk) && !PetKennel.Busy && !player.Riding && !World.WorldPanels.AnyOpen;

        static Rect Button()
        {
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.1f);
            return Ranch.RanchHud.Side(new Rect(GameScreen.safeArea.x + h * 0.4f, GameScreen.height * 0.44f + h * 1.2f, Mathf.Min(h * 4.4f, GameScreen.width * 0.5f), h));
        }

        /// <summary>At the desk the shop's button is under the book's (B1797).</summary>
        static Rect Supplies() { var r = Button(); r.y += r.height * 1.2f; return r; }

        bool Over(Vector2 gui) => Shows && (Button().Contains(gui) || near == null && Supplies().Contains(gui));

        void OnGUI()
        {
            if (!Shows || RanchHud.Covered) return;
            if (button == null) button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            button.fontSize = Mathf.Max(13, RanchHud.FontBase / 32);
            if (near == null && RanchHud.Button(Supplies(), "Pet supplies", button)) { pages.OpenShop(); return; }
            if (!RanchHud.Button(Button(), near != null ? "Meet " + near.info.name : "Adoption book", button)) return;
            if (near == null) { pages.OpenBook(); return; }
            var one = near;
            one.Stay();
            one.Face(player.transform.position);
            Wait(one, 6f, 10f);
            if (!one.info.Cat && UnityEngine.Random.value < 0.5f) one.Speak(0.4f);
            pages.OpenCard(one.info, () =>
            {
                Take(one.plan);
                int i = pets.IndexOf(one);
                if (i >= 0) { pets.RemoveAt(i); places.RemoveAt(i); }
                if (one != null) Destroy(one.gameObject);
                near = null;
            }, away =>
            {
                // While you play with it in the kennel its own room is empty.
                near = null;
                if (one == null) return;
                one.gameObject.SetActive(!away);
                if (!away) { one.Stay(); one.motion.Set("Stand", 0f); }
            });
        }

#if UNITY_EDITOR
        /// <summary>The editor's stills: the center's animals for a day, awake and in different poses.</summary>
        public static GameObject ForStill(Transform at, int today)
        {
            var root = new GameObject("PetsAtCenter");
            root.transform.SetPositionAndRotation(at.position, at.rotation);
            string[] poses = { "Stand", "Sit", "Happy", "Lie", "Sit", "Walk", "Sleep" };
            int n = 0;
            foreach (var one in Stock(today))
            {
                var pet = PetMaker.Make(one.pet, root.transform);
                if (pet == null) continue;
                pet.transform.localPosition = one.place.middle;
                // Dogs' rooms open to the hall on their inner side: they look at whoever comes by.
                pet.transform.localRotation = Quaternion.Euler(0f, (one.place.middle.x < 0f ? 90f : -90f) + (n * 37 % 60) - 30f, 0f);
                pet.motion.Set(poses[n++ % poses.Length], n * 0.31f);
            }
            return root;
        }
#endif
    }
}
