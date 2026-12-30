using System;
using System.Collections;
using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Pets
{
    /// <summary>The ground a pet plays on: the floors of the ranch house (PetHome) or the open ground around you (PetPack).</summary>
    interface IPetGround
    {
        /// <summary>The way from where the pet is to a spot, around what stands between. False when there is none.</summary>
        bool Way(PetActor pet, Vector3 to, List<Vector3> way);
        /// <summary>The nearest spot to this one where the pet can stand.</summary>
        Vector3 Spot(PetActor pet, Vector3 want);
        /// <summary>Where the food bowl stands and the place to eat from it, or false: you set a bowl down.</summary>
        bool Bowl(PetActor pet, out Vector3 bowl, out Vector3 stand);
        /// <summary>The pet is played with, or free again.</summary>
        void Hold(PetActor pet, bool on);
    }

    /// <summary>
    /// Food, treats, toys and tricks with your own pets, at home and wherever they are out with you (B1797; user, Dec 27, 2026: "when
    /// you use those and play with pets, you bond more"). Started from a pet's page (PetPages). One pet at a time; it stops when you
    /// walk far off, mount or drive away. Each one ends in the bond (PetBook.Closer).
    /// </summary>
    public class PetPlay : MonoBehaviour
    {
        const float Near = 14f;

        internal RanchPlayer player;
        internal PetPages pages;
        internal PetHome home;
        internal PetPack pack;

        PetActor pet;
        IPetGround ground;
        Transform things;
        readonly List<Vector3> way = new List<Vector3>();

        public bool Busy => pet != null;

        PetActor Body(PetInfo info, out IPetGround on)
        {
            on = null;
            if (player == null || player.Riding || !player.enabled || player.Swimming || player.Sitting) return null;
            var b = home != null ? home.Body(info) : null;
            if (b != null) on = home;
            else if ((b = pack != null ? pack.Body(info) : null) != null) on = pack;
            if (b == null || !b.gameObject.activeInHierarchy) return null;
            var d = b.transform.position - player.transform.position;
            return Mathf.Abs(d.y) < 1.6f && Flat(d) < Near && RanchSight.Clear(player.transform.position, b.transform.position) ? b : null;
        }

        /// <summary>Close enough to play with or feed, and free to.</summary>
        public bool Reaches(PetInfo info) => Busy ? eating && pet.info == info && more.Count < 3 : Body(info, out _) != null;

        // Food and treats can be given again at once (user, Dec 28, 2026: "when giving food/treats to pets, need to scroll back and
        // forth to get food/treats to allow re-feeding/re-treating", B1849): what you give while it eats comes next, and the two
        // buttons stay on the screen beside your pet for a while. A treat's id, or null for a meal.
        readonly Queue<string> more = new Queue<string>();
        bool eating;
        PetInfo last;
        string lastTreat;
        float quickUntil;
        const float QuickSeconds = 20f;

        bool Give(PetInfo info, string treat)
        {
            if (Busy)
            {
                if (!Reaches(info)) return false;
                more.Enqueue(treat);
            }
            else
            {
                if (!Begin(info, () => Eats(treat))) return false;
                eating = Busy;              // over already when there was nothing to eat
            }
            if (treat != null) { PetGoods.Add(treat, -1); lastTreat = treat; }
            last = info;
            quickUntil = Time.time + QuickSeconds;
            return true;
        }

        IEnumerator Eats(string treat)
        {
            yield return treat == null ? Meal() : Nibble(treat);
            while (more.Count > 0)
            {
                foreach (Transform old in things) Destroy(old.gameObject);        // the bowl it has emptied
                string next = more.Dequeue();
                yield return next == null ? Meal() : Nibble(next);
            }
        }

        bool Begin(PetInfo info, Func<IEnumerator> what)
        {
            if (Busy) return false;
            var b = Body(info, out var on);
            if (b == null) return false;
            pet = b; ground = on;
            things = new GameObject("PetPlayThings").transform;
            ground.Hold(pet, true);
            StartCoroutine(Run(what));
            return true;
        }

        IEnumerator Run(Func<IEnumerator> what)
        {
            pet.Stay();
            yield return what();
            Stop();
        }

        void Stop()
        {
            StopAllCoroutines();
            while (more.Count > 0) { string back = more.Dequeue(); if (back != null) PetGoods.Add(back, 1); }        // not eaten: back in the bag
            if (eating) quickUntil = Time.time + QuickSeconds;
            eating = false;
            if (things != null) Destroy(things.gameObject);
            things = null;
            if (pet != null)
            {
                pet.motion.EndAct();
                pet.Stay();
                ground.Hold(pet, false);
            }
            pet = null; ground = null;
        }

        void OnEnable() { RanchPlayer.ExtraOver += Over; }
        void OnDisable() { RanchPlayer.ExtraOver -= Over; Stop(); }

        void Update()
        {
            if (things == null) return;
            if (pet == null || !pet.gameObject.activeInHierarchy || player.Riding || !player.enabled || Flat(pet.transform.position - You) > Near * 1.6f) Stop();
        }

        // ------------------------------------------------------------------ again

        GUIStyle button;

        bool Quick => last != null && Time.time < quickUntil && !PetPages.IsOpen && !RanchHud.MenuOpen && !World.WorldPanels.AnyOpen && PetBook.Mine.Contains(last) && (eating || Reaches(last));

        /// <summary>Above the buttons a pet at home has (PetHome).</summary>
        static Rect QuickRect(int i)
        {
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.1f), w = Mathf.Min(h * 3.6f, GameScreen.width * 0.42f);
            return new Rect(GameScreen.safeArea.x + h * 0.4f + i * w * 0.52f, GameScreen.height * 0.44f + h * 0.2f, w * 0.48f, h * 0.8f);
        }

        bool Over(Vector2 gui) => Quick && (QuickRect(0).Contains(gui) || QuickRect(1).Contains(gui));

        void OnGUI()
        {
            if (!Quick || RanchHud.Covered) return;
            if (button == null) button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            button.fontSize = Mathf.Max(13, RanchHud.FontBase / 32);
            // The same treat again, or another when that one is used up.
            if (lastTreat == null || PetGoods.Have(lastTreat) <= 0)
            {
                var treats = PetGoods.Yours(PetGoods.Shelf.Treat, last.Cat);
                lastTreat = treats.Count > 0 ? treats[0].id : null;
            }
            int meals = PetGoods.Have(PetGoods.FoodFor(last)), left = lastTreat != null ? PetGoods.Have(lastTreat) : 0;
            bool was = GUI.enabled, free = was && Reaches(last);
            GUI.enabled = free && meals > 0;
            if (RanchHud.Button(QuickRect(0), $"Feed ({meals})", button)) Feed(last);
            GUI.enabled = free && left > 0;
            if (RanchHud.Button(QuickRect(1), $"Treat ({left})", button)) Treat(last, lastTreat);
            GUI.enabled = was;
        }

        // ------------------------------------------------------------------ places

        Vector3 You => player.transform.position;
        static float Flat(Vector3 v) => new Vector2(v.x, v.z).magnitude;
        PetInfo Info => pet.info;
        string He => Info.male ? "He" : "She";
        float Reach => Mathf.Max(0.08f, Flat(pet.Mouth - pet.transform.position));

        Vector3 Hand
        {
            get
            {
                var f = player.riderFigure;
                if (hand == null || handOf != f)
                {
                    hand = null; handOf = f;
                    if (f != null) foreach (var t in f.GetComponentsInChildren<Transform>(true)) if (t.name == "hand_r") { hand = t; break; }
                }
                return hand != null && f.gameObject.activeInHierarchy ? hand.position : You + Vector3.up * 0.85f + player.transform.right * 0.25f;
            }
        }
        Transform hand, handOf;

        static readonly RaycastHit[] hits = new RaycastHit[12];

        /// <summary>Nothing stands between: a toy can fly there.</summary>
        bool Open(Vector3 a, Vector3 b)
        {
            var d = b - a;
            float far = d.magnitude;
            if (far < 0.05f) return true;
            int n = Physics.RaycastNonAlloc(a, d / far, hits, far, ~0, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++) if (!hits[i].collider.transform.IsChildOf(player.transform)) return false;
            return true;
        }

        /// <summary>A spot you can throw to and the pet can walk to, between these distances from you and as far from the pet as it goes.</summary>
        bool Far(float least, float most, out Vector3 spot)
        {
            spot = pet.transform.position + pet.transform.forward * (Reach + 0.3f);
            float best = -1f;
            float ahead = player.transform.eulerAngles.y;
            for (int i = 0; i < 20; i++)
            {
                float turn = i < 8 ? UnityEngine.Random.Range(-50f, 50f) : UnityEngine.Random.Range(-180f, 180f);
                var want = You + Quaternion.Euler(0f, ahead + turn, 0f) * Vector3.forward * UnityEngine.Random.Range(least, most);
                var p = ground.Spot(pet, want);
                float d = Flat(p - pet.transform.position);
                if (Flat(p - You) < 0.7f || d <= best || !Open(You + Vector3.up * 1.1f, p + Vector3.up * 0.25f) || !ground.Way(pet, p, way)) continue;
                best = d; spot = p;
                if (i >= 7 && best > least) break;
            }
            return best > 0f;
        }

        // ------------------------------------------------------------------ what the pet does

        IEnumerator Goes(Vector3 to, bool trot)
        {
            var body = pet;
            bool there = false;
            if (!ground.Way(pet, to, way)) yield break;
            body.Go(way, trot, () => there = true);
            for (float t = 0f; t < 12f && !there && body != null; t += Time.deltaTime) yield return null;
            if (body != null && !there) body.Stay();
        }

        IEnumerator Turns(Vector3 at)
        {
            pet.Face(at);
            for (float t = 0f; t < 1.6f && pet.Turning; t += Time.deltaTime) yield return null;
            pet.motion.Halt();
        }

        /// <summary>To where its mouth is over the spot.</summary>
        IEnumerator To(Vector3 spot, bool trot)
        {
            var from = pet.transform.position - spot; from.y = 0f;
            if (from.sqrMagnitude < 0.0001f) from = -pet.transform.forward;
            yield return Goes(ground.Spot(pet, spot + from.normalized * Reach), trot);
            yield return Turns(spot);
        }

        /// <summary>Comes to you: its nose this far from you, looking at you.</summary>
        IEnumerator Comes(float gap, bool trot)
        {
            var from = pet.transform.position - You; from.y = 0f;
            if (from.sqrMagnitude < 0.0001f) from = player.transform.forward;
            float want = gap + Reach;
            if (Mathf.Abs(from.magnitude - want) > 0.25f) yield return Goes(ground.Spot(pet, You + from.normalized * want), trot);
            yield return Turns(You);
        }

        IEnumerator Pose(string pose, float seconds)
        {
            pet.motion.Halt();
            pet.Take(pose);
            yield return new WaitForSeconds(seconds);
        }

        void Say(string s, float seconds = 4f) => pages.Say(s, seconds);

        // ------------------------------------------------------------------ toys and bowls

        Transform Thing(string model, string picture)
        {
            var t = new GameObject(model).transform;
            t.SetParent(things, false);
            var prefab = Resources.Load<GameObject>("Pets/Things/" + model);
            if (prefab == null) { Debug.LogWarning("[Pets] no model " + model); return t; }
            var go = Instantiate(prefab, t);
            go.transform.localPosition = Vector3.zero;
            foreach (var r in go.GetComponentsInChildren<Renderer>()) r.sharedMaterial = PetMaker.Coat("Pets/Things/" + picture);
            return t;
        }

        Vector3 FromHand => You + Vector3.up * 1.15f + player.transform.forward * 0.35f;

        /// <summary>A disc sails flat and spins; the others tumble and bounce (PetKennel.Fly).</summary>
        IEnumerator Sail(Transform disc, Vector3 from, Vector3 to, float seconds)
        {
            for (float t = 0f; t < 1f; t += Time.deltaTime / seconds)
            {
                float down = t < 0.7f ? 0f : (t - 0.7f) / 0.3f;
                var p = Vector3.Lerp(from, to, t);
                p.y = Mathf.Lerp(Mathf.Lerp(from.y, to.y + 0.75f, t), to.y, down * down) + Mathf.Sin(t * Mathf.PI) * 0.35f;
                disc.position = p;
                disc.rotation = Quaternion.AngleAxis(12f * (1f - down), Vector3.Cross(Vector3.up, to - from).normalized) * Quaternion.Euler(0f, t * 1500f, 0f);
                yield return null;
            }
            disc.SetPositionAndRotation(to, Quaternion.identity);
        }

        IEnumerator Carry(Transform what, Func<bool> until, float turn, float ahead)
        {
            var end = new WaitForEndOfFrame();
            while (what != null && pet != null && !until())
            {
                what.SetPositionAndRotation(pet.Mouth - Vector3.up * 0.012f + pet.transform.forward * ahead, pet.transform.rotation * Quaternion.Euler(0f, turn, 0f));
                yield return end;
            }
        }

        IEnumerator Drop(Transform what, float r)
        {
            var from = what.position;
            var to = from + pet.transform.forward * 0.1f; to.y = pet.transform.position.y + r;
            for (float t = 0f; t < 1f; t += Time.deltaTime / 0.28f) { what.position = Vector3.Lerp(from, to, t * t); yield return null; }
            what.position = to;
        }

        /// <summary>You use a toy together.</summary>
        public bool Play(PetInfo info, string toy) => Begin(info, () => Game(toy));

        IEnumerator Game(string toy)
        {
            switch (toy)
            {
                case "toy_disc": yield return Fetch("PetDisc", true); break;
                case "toy_bone": yield return Bone(); break;
                case "toy_rope": yield return Tug(); break;
                case "toy_bell": yield return BellBall(); break;
                case "toy_mouse": yield return Mouse(); break;
                case "toy_wand": yield return Wand(); break;
                case "toy_fish": yield return Fish(); break;
                default: yield return Fetch("PetBall", false); break;
            }
            pet.Face(You);
            pet.Take(Info.Cat ? "Sit" : "Happy");
            string bond = PetBook.Closer(Info, PetBook.Fun.Game);
            Say((Info.Cat ? $"{Info.name} would like to do that again." : $"{Info.name} had a great time!") + bond, 4f);
            yield return new WaitForSeconds(1.6f);
        }

        /// <summary>You throw, the dog runs, picks it up, brings it back and drops it at your feet. A disc goes twice as far.</summary>
        IEnumerator Fetch(string model, bool disc)
        {
            float r = disc ? 0.002f : 0.034f;
            Say(disc ? $"Go long, {Info.name}!" : $"Fetch, {Info.name}!");
            var toy = Thing(model, disc ? "pet_goods" : "pet_toys");
            Far(disc ? 5f : 2.5f, disc ? 11f : 6f, out var to);
            float far = Flat(to - You);
            toy.position = FromHand;
            var fly = StartCoroutine(disc ? Sail(toy, FromHand, to + Vector3.up * r, Mathf.Clamp(far / 7f, 0.7f, 1.6f)) : PetKennel.Fly(toy, FromHand, to, r, Mathf.Clamp(far / 4f, 0.8f, 1.4f), 0.35f));
            yield return new WaitForSeconds(0.35f);
            yield return To(to, true);
            yield return fly;
            yield return Pose("Eat", 0.85f);
            bool drop = false;
            StartCoroutine(Carry(toy, () => drop, 90f, disc ? 0.07f : 0f));
            pet.Take("Stand");
            yield return new WaitForSeconds(0.45f);
            Say($"{He} brings it back to you.", 3f);
            yield return Comes(0.5f, true);
            yield return new WaitForSeconds(0.25f);
            drop = true;
            yield return null;
            yield return Drop(toy, r);
        }

        IEnumerator Bone()
        {
            Say($"{Info.name} hears the squeak!");
            var bone = Thing("PetBone", "pet_toys");
            Far(1.2f, 2.6f, out var to);
            PetKennel.Squeak(You);
            var fly = StartCoroutine(PetKennel.Fly(bone, FromHand, to, 0.02f, 0.7f, 0.2f));
            yield return fly;
            yield return To(to, true);
            yield return Pose("Eat", 0.85f);
            bool drop = false;
            StartCoroutine(Carry(bone, () => drop, 90f, 0f));
            pet.Take("Stand");
            yield return new WaitForSeconds(0.5f);
            PetKennel.Squeak(pet.transform.position);
            pet.Take("Happy");
            yield return new WaitForSeconds(1.3f);
            pet.Take("Lie");
            Say($"Chew, chew, squeak. {He} loves it.", 3.5f);
            yield return new WaitForSeconds(1.6f);
            for (int i = 0; i < 3; i++) { PetKennel.Squeak(pet.transform.position); yield return new WaitForSeconds(0.9f); }
            pet.Take("Stand");
            yield return new WaitForSeconds(0.9f);
            drop = true;
            yield return null;
            yield return Drop(bone, 0.02f);
        }

        /// <summary>You hold one end of the rope and the dog leans back on the other.</summary>
        IEnumerator Tug()
        {
            Say($"{Info.name} grabs the rope!");
            var rope = Thing("PetRope", "pet_goods");
            rope.position = FromHand;
            bool drop = false;
            rope.gameObject.SetActive(false);
            yield return Comes(0.42f, true);
            rope.gameObject.SetActive(true);
            StartCoroutine(Held(rope, () => drop));
            for (int i = 0; i < 2; i++)
            {
                if (i == 1) Say($"Grr! {He} pulls with everything {(Info.male ? "he" : "she")} has.", 3.5f);
                yield return Trick("tug");
                yield return new WaitForSeconds(0.2f);
            }
            Say($"You let go. {Info.name} wins!", 3f);
            drop = true;
            yield return null;
            bool lay = false;
            rope.localScale = Vector3.one;
            StartCoroutine(Carry(rope, () => lay, 90f, 0f));
            yield return Pose("Happy", 1.4f);
            lay = true;
            yield return null;
            yield return Drop(rope, 0f);
        }

        /// <summary>The rope between its mouth and your hand, as long as the space there.</summary>
        IEnumerator Held(Transform rope, Func<bool> until)
        {
            var end = new WaitForEndOfFrame();
            while (rope != null && pet != null && !until())
            {
                Vector3 a = pet.Mouth, b = Hand;
                rope.SetPositionAndRotation((a + b) * 0.5f, Quaternion.LookRotation(b - a + Vector3.up * 1e-4f));
                rope.localScale = new Vector3(1f, 1f, Mathf.Clamp(Vector3.Distance(a, b) / 0.27f, 0.7f, 4f));
                yield return end;
            }
        }

        IEnumerator BellBall()
        {
            Say("Jingle, jingle...", 3f);
            var ball = Thing("PetBell", "pet_toys");
            var from = FromHand;
            for (int i = 0; i < 3; i++)
            {
                if (!Far(1.2f, 3.6f, out var to) && i > 0) break;
                PetKennel.Bell(from);
                var roll = StartCoroutine(PetKennel.Fly(ball, from, to, 0.024f, i == 0 ? 1.4f : 1f, i == 0 ? 0.1f : 0.02f));
                yield return new WaitForSeconds(0.25f);
                yield return To(to, true);
                yield return roll;
                yield return Pose("Eat", 0.7f);
                Say($"{Info.name} bats the ball across the floor.", 3f);
                pet.Take("Stand");
                from = ball.position;
            }
        }

        /// <summary>A wind-up mouse runs off with the cat behind it, around whatever stands there, until it is caught.</summary>
        IEnumerator Mouse()
        {
            Say("The mouse is off!", 3f);
            var mouse = Thing("PetMouse", "pet_toys");
            mouse.position = pet.transform.position + pet.transform.forward * (Reach + 0.35f);
            pet.Take("Stand");
            yield return new WaitForSeconds(0.6f);
            var run = new List<Vector3>();
            for (int leg = 0; leg < 3; leg++)
            {
                if (!Far(1.2f, 4.5f, out var to) || !ground.Way(pet, to, run)) break;
                PetKennel.Tick(mouse.position);
                pet.Go(run, true);
                float pace = pet.motion.Moves.TrotPace * (1.02f - leg * 0.08f);
                foreach (var stop in run)
                    while (Flat(stop - mouse.position) > 0.01f)
                    {
                        var d = stop - mouse.position;
                        mouse.position = Vector3.MoveTowards(mouse.position, stop, pace * Time.deltaTime);
                        if (Flat(d) > 0.02f) mouse.rotation = Quaternion.Euler(0f, Mathf.Atan2(d.x, d.z) * Mathf.Rad2Deg + Mathf.Sin(Time.time * 22f) * 5f, 0f);
                        yield return null;
                    }
                for (float t = 0f; t < 1.5f && pet.Walking && Flat(pet.transform.position - to) > Reach + 0.25f; t += Time.deltaTime) yield return null;
                pet.Stay();
            }
            yield return To(mouse.position, true);
            yield return Pose("Eat", 1.2f);
            Say($"Got it! {Info.name} is very proud.", 3f);
            pet.Take("Stand");
            yield return new WaitForSeconds(0.5f);
        }

        /// <summary>You hold the wand and the feathers dance over the cat, which leaps at them.</summary>
        IEnumerator Wand()
        {
            Say($"{Info.name} can't take {(Info.male ? "his" : "her")} eyes off the feathers.");
            yield return Comes(0.45f, true);
            var wand = Thing("PetWand", "pet_goods");
            bool done = false;
            StartCoroutine(Dangle(wand, () => done));
            yield return Pose("Sit", 1.6f);
            for (int i = 0; i < 3; i++)
            {
                yield return Trick("jump");
                yield return new WaitForSeconds(0.35f);
                if (i == 1) Say("So close!", 2f);
            }
            done = true;
            yield return null;
            Destroy(wand.gameObject);
        }

        IEnumerator Dangle(Transform wand, Func<bool> until)
        {
            var end = new WaitForEndOfFrame();
            while (wand != null && pet != null && !until())
            {
                float t = Time.time;
                var tip = pet.transform.position + Vector3.up * (pet.Height * 2.3f + Mathf.Sin(t * 3.1f) * 0.06f) + pet.transform.right * (Mathf.Sin(t * 2.2f) * 0.13f) + pet.transform.forward * (Reach * 0.5f);
                var along = (tip - Hand).normalized;
                wand.SetPositionAndRotation(Hand + along * 0.42f, Quaternion.LookRotation(along));
                yield return end;
            }
        }

        /// <summary>A fish full of catnip: sniffed, and then rolled about with.</summary>
        IEnumerator Fish()
        {
            Say("Is that catnip?", 3f);
            var fish = Thing("PetFish", "pet_goods");
            Far(1.0f, 2.4f, out var to);
            var fly = StartCoroutine(PetKennel.Fly(fish, FromHand, to, 0.002f, 0.6f, 0.15f));
            yield return fly;
            fish.rotation = Quaternion.Euler(0f, UnityEngine.Random.value * 360f, 0f);
            yield return To(to, true);
            yield return Pose("Eat", 1.8f);
            Say($"It is. {Info.name} rolls and rolls.", 4f);
            pet.Take("Stand");
            yield return new WaitForSeconds(0.5f);
            for (int i = 0; i < 2; i++) yield return Trick("roll");
            GameSound.GameSounds.Play("Pets/purr", pet.transform.position, 0.8f, 8f);
            yield return Pose("Lie", 1.6f);
        }

        // ------------------------------------------------------------------ food and treats

        /// <summary>You fill its bowl, and it comes and eats.</summary>
        public bool Feed(PetInfo info) => PetGoods.Have(PetGoods.FoodFor(info)) > 0 && Give(info, null);

        IEnumerator Meal()
        {
            var own = PetGoods.Bowls;
            bool hungry = PetBook.Hungry(Info);
            int days = PetBook.Feed(Info, own != null ? own.holds : 1);
            if (days <= 0)
            {
                // The bowl was full: a second helping, a little closer to you.
                string food = PetGoods.FoodFor(Info);
                if (PetGoods.Have(food) <= 0) yield break;
                PetGoods.Add(food, -1);
                Say($"A second helping for {Info.name}!" + PetBook.Closer(Info, PetBook.Fun.Extra), 4f);
            }
            else Say((days == 1 ? $"You fill the bowl. {Info.name} has food for today." : $"You fill the bowl: that's food for {days} days.") + (hungry ? $" Bond up to {PetBook.Percent(Info)}%." : ""), 4f);
            if (!ground.Bowl(pet, out var bowl, out var stand))
            {
                // Out and about you set the center's little bowl down in front of it.
                yield return Comes(0.75f, true);
                var b = Thing("PetBowl", "pet_toys");
                bowl = pet.transform.position + pet.transform.forward * (Reach + 0.02f);
                b.SetPositionAndRotation(bowl, pet.transform.rotation);
                var k = Thing("PetKibble", "pet_toys");
                k.position = bowl + Vector3.up * 0.042f;
                yield return new WaitForSeconds(0.5f);
            }
            else yield return Goes(stand, !Info.Cat);
            yield return Turns(bowl);
            yield return Pose("Eat", 5.5f);
            yield return Pose("Stand", 0.8f);
        }

        /// <summary>A treat from your hand.</summary>
        public bool Treat(PetInfo info, string treat)
        {
            return PetGoods.Have(treat) > 0 && Give(info, treat);
        }

        IEnumerator Nibble(string treat)
        {
            bool best = treat == "treat_chicken" || treat == "treat_salmon";
            yield return Comes(0.45f, true);
            yield return Pose("Sit", 1.3f);
            Say(best ? $"{Info.name}'s favorite! It is gone in one bite." : $"Crunch, crunch. {Info.name} looks for more.", 3.5f);
            yield return Pose("Eat", 1.6f);
            Say((best ? "One very happy pet." : "All gone.") + PetBook.Closer(Info, best ? PetBook.Fun.Favorite : PetBook.Fun.Treat), 3.5f);
            yield return Pose(Info.Cat ? "Sit" : "Happy", 1.4f);
            if (Info.Cat) GameSound.GameSounds.Play("Pets/purr", pet.transform.position, 0.7f, 8f);
        }

        // ------------------------------------------------------------------ tricks

        /// <summary>It does one of the tricks it knows.</summary>
        public bool Show(PetInfo info, string trick) => Begin(info, () => Perform(trick));

        IEnumerator Perform(string trick)
        {
            Say($"{PetTricks.Name(trick, Info.Cat)}, {Info.name}!", 3f);
            if (trick == "circle" || trick == "weave") yield return Around(trick == "weave");
            else
            {
                yield return Comes(trick == "paw" || trick == "highfive" ? 0.35f : trick == "crawl" ? 1.6f : 0.9f, true);
                yield return Trick(trick);
                yield return new WaitForSeconds(0.3f);
            }
            Say($"Good {(Info.Cat ? "cat" : Info.male ? "boy" : "girl")}, {Info.name}!" + PetBook.Closer(Info, PetBook.Fun.Pat), 3.5f);
            pet.Face(You);
            yield return Pose(Info.Cat ? "Sit" : "Happy", 1.2f);
        }

        IEnumerator Trick(string id)
        {
            var body = pet;
            bool over = false;
            body.motion.Halt();
            if (!body.motion.Act(id, Info.Body, () => over = true)) yield break;
            var barks = PetTricks.Find(id).barks;
            int n = 0;
            for (float t = 0f; t < 14f && !over && body != null; t += Time.deltaTime)
            {
                if (n < barks.Length && body.motion.ActTime >= barks[n]) { n++; body.Speak(0.6f, true); }
                yield return null;
            }
            if (!over && body != null) body.motion.EndAct();
        }

        /// <summary>Once around you, the way a herding dog or a coach dog runs, or a figure eight around you and a spot beside you.</summary>
        IEnumerator Around(bool eight)
        {
            float r = 0.75f + pet.Length * 0.55f;
            var start = pet.transform.position - You; start.y = 0f;
            float a0 = Mathf.Atan2(start.x, start.z) * Mathf.Rad2Deg;
            var middle = You;
            var turn = Quaternion.Euler(0f, a0, 0f);
            var round = new List<Vector3>();
            int steps = eight ? 32 : 28;
            for (int i = 0; i <= steps; i++)
            {
                Vector3 p;
                if (eight)
                {
                    // One loop around you, one beside you: they cross where the two circles touch.
                    float a = i / (float)steps * 720f;
                    bool first = a <= 360f;
                    var c = first ? Vector3.zero : Vector3.forward * (2f * r);
                    p = c + Quaternion.Euler(0f, first ? a : 180f - (a - 360f), 0f) * Vector3.forward * r;
                }
                else p = Quaternion.Euler(0f, i / (float)steps * 720f, 0f) * Vector3.forward * r;
                round.Add(ground.Spot(pet, middle + turn * p));
            }
            // Leaves out the points a wall or a piece of furniture takes.
            for (int i = round.Count - 1; i > 0; i--) if (Flat(round[i] - middle) < r * 0.55f || !Open(round[i] + Vector3.up * 0.3f, round[i - 1] + Vector3.up * 0.3f)) round.RemoveAt(i);
            if (round.Count < steps / 2) { Say($"{Info.name} needs more room for that one. Try it outside.", 3.5f); yield break; }
            yield return Goes(round[0], true);
            bool there = false;
            var body = pet;
            body.Go(round, true, () => there = true);
            for (float t = 0f; t < 16f && !there && body != null; t += Time.deltaTime) yield return null;
        }
    }
}
