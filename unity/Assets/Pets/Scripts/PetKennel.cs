using System;
using System.Collections;
using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Pets
{
    /// <summary>
    /// The play kennel of the Pet Adoption Center (B1742, B1743; user, Dec 26, 2026: "first you hit "adopt" button / takes you to a
    /// kennel where the animal is / toys (balls, cat toys) to play with in there / play with the animal, to build a bond /
    /// feed/water them to make sure you know how to / then the animal goes to your house").
    /// Adopt on a pet's card or in the book brings you here. You play until the bond is full, pick the right food and pour it
    /// to the line, pour the water, and then name your pet and take it home. Walking out keeps the visit for later that day.
    /// Added to the player by PetHome.
    /// </summary>
    public class PetKennel : MonoBehaviour
    {
        enum Step { None, Play, Choose, Pour, Eats, Water, Drinks, Done }

        /// <summary>On a visit, so the center's own buttons wait.</summary>
        public static bool Busy { get; private set; }

        internal RanchPlayer player;
        internal PetPages pages;

        Transform building, root, food, water, kibble, sip;
        PetCenter.Room room;
        PetActor pet;
        PetInfo info;
        Action taken;
        Action<bool> away;
        Step step;
        float bond, level, fade, held, nextPick;
        int last = -1;
        bool playing;
        string line = "";
        string[] picks = new string[0];
        GameObject toy;
        GUIStyle button, words;

        // A visit left half way, kept while the game runs.
        static string keptFor = "";
        static float keptBond;
        static Step keptStep;

        void OnEnable() { RanchPlayer.ExtraOver += Over; }
        void OnDisable() { RanchPlayer.ExtraOver -= Over; if (step != Step.None || root != null) End(false); Busy = false; }

        string Him => info.male ? "him" : "her";
        string He1 => info.male ? "He" : "She";

        // ------------------------------------------------------------------ coming and going

        /// <summary>Takes you and this pet to the kennel. False when the center is not here.</summary>
        internal bool Begin(PetInfo who, Action whenTaken, Action<bool> whenAway)
        {
            if (Busy || player == null) return false;
            var go = GameObject.Find(PetCenter.Model);
            room = PetCenter.Rooms().kennel;
            if (go == null || room == null || room.x1 <= room.x0) return false;
            building = go.transform;
            info = who; taken = whenTaken; away = whenAway;
            Busy = true;
            StartCoroutine(Arrive());
            return true;
        }

        IEnumerator Arrive()
        {
            for (fade = 0f; fade < 1f; fade += Time.deltaTime / 0.35f) yield return null;
            fade = 1f;
            away?.Invoke(true);
            Set();
            bool back = keptFor == info.Key + info.name;
            bond = back ? keptBond : 0.08f;
            step = back ? keptStep : Step.Play;
            if (step == Step.Choose) Offer();
            last = -1;
            line = $"Play with {info.name} until you know each other well.";
            var spot = At(room.youX, room.youZ);
            var to = pet != null ? pet.transform.position - spot : building.forward * -1f;
            player.StandAt(spot + Vector3.up * 0.05f);
            player.FaceArrival(Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg);
            Physics.SyncTransforms();
            yield return new WaitForSeconds(0.15f);
            if (pet == null) { fade = 0f; End(false); yield break; }
            Glad();
            pet.Speak(0.5f);
            for (; fade > 0f; fade -= Time.deltaTime / 0.35f) yield return null;
            fade = 0f;
        }

        /// <summary>The pet, its toys' holder and its empty bowls.</summary>
        void Set()
        {
            root = new GameObject("PlayKennel").transform;
            root.SetPositionAndRotation(building.position, building.rotation);
            food = Thing("PetBowl", new Vector3(room.foodX, room.bowlY, room.foodZ));
            water = Thing("PetBowl", new Vector3(room.waterX, room.bowlY, room.waterZ));
            kibble = Thing("PetKibble", food.localPosition);
            sip = Thing("PetSip", water.localPosition);
            Fill(kibble, 0f); Fill(sip, 0f);
            pet = PetMaker.Make(info, root);
            if (pet == null) return;
            pet.transform.localPosition = new Vector3((room.x0 + room.x1) * 0.5f, room.y, (room.z0 + room.z1) * 0.5f - 0.3f);
            pet.motion.Set("Sit", 0f);
        }

        Transform Thing(string model, Vector3 local)
        {
            var prefab = Resources.Load<GameObject>("Pets/Things/" + model);
            var t = new GameObject(model).transform;
            t.SetParent(root, false);
            t.localPosition = local;
            if (prefab == null) { Debug.LogWarning("[Pets] no model " + model); return t; }
            var go = Instantiate(prefab, t);
            go.transform.localPosition = Vector3.zero;
            foreach (var r in go.GetComponentsInChildren<Renderer>()) r.sharedMaterial = PetMaker.Coat("Pets/Things/pet_toys");
            return t;
        }

        /// <summary>The food or water in a bowl, from empty to the rim. The bowl is wider the higher it stands.</summary>
        void Fill(Transform what, float share)
        {
            what.gameObject.SetActive(share > 0.02f);
            float up = Mathf.Lerp(0.017f, 0.052f, share), wide = Mathf.Lerp(0.75f, 1f, share);
            var bowl = what == kibble ? food : water;
            what.localPosition = bowl.localPosition + Vector3.up * up;
            what.localScale = new Vector3(wide, 1f, wide);
        }

        void End(bool home)
        {
            StopAllCoroutines();
            if (info != null && !home && step != Step.None)
            {
                keptFor = info.Key + info.name;
                keptBond = bond;
                keptStep = step == Step.Play ? Step.Play : step == Step.Done ? Step.Done : step <= Step.Eats ? Step.Choose : Step.Water;
            }
            else keptFor = "";
            if (root != null) Destroy(root.gameObject);
            root = null; pet = null; toy = null;
            step = Step.None; playing = false; fade = 0f; level = 0f;
            if (!home) away?.Invoke(false);
            Busy = false;
        }

        // ------------------------------------------------------------------ places in the room

        Vector3 At(float x, float z) => building.TransformPoint(new Vector3(x, room.y, z));

        /// <summary>Inside the clear floor, this far from its edges.</summary>
        Vector3 Inside(Vector3 world, float edge)
        {
            var l = building.InverseTransformPoint(world);
            float ex = Mathf.Min(edge, (room.x1 - room.x0) * 0.45f), ez = Mathf.Min(edge, (room.z1 - room.z0) * 0.45f);
            return At(Mathf.Clamp(l.x, room.x0 + ex, room.x1 - ex), Mathf.Clamp(l.z, room.z0 + ez, room.z1 - ez));
        }

        Vector3 You => player.transform.position;
        static float Flat(Vector3 v) => new Vector2(v.x, v.z).magnitude;

        /// <summary>A spot on the floor well away from the pet and from you.</summary>
        Vector3 Far()
        {
            var best = At((room.x0 + room.x1) * 0.5f, room.z0 + 0.4f);
            float most = -1f;
            for (int i = 0; i < 14; i++)
            {
                var p = At(UnityEngine.Random.Range(room.x0 + 0.2f, room.x1 - 0.2f), UnityEngine.Random.Range(room.z0 + 0.2f, room.z1 - 0.6f));
                float d = Mathf.Min(Flat(p - pet.transform.position), Flat(p - You) * 1.2f);
                if (d > most) { most = d; best = p; }
            }
            return best;
        }

        float Reach => Mathf.Max(0.08f, Flat(pet.Mouth - pet.transform.position));

        // ------------------------------------------------------------------ what the pet does

        /// <summary>Walks or trots there and waits until it has come, at most a few seconds.</summary>
        IEnumerator Goes(Vector3 to, bool trot)
        {
            bool there = false;
            pet.Go(new List<Vector3> { to }, trot, () => there = true);
            for (float t = 0f; t < 9f && !there && pet != null; t += Time.deltaTime) yield return null;
            if (pet != null && !there) pet.Stay();
        }

        IEnumerator Turns(Vector3 at)
        {
            pet.Face(at);
            var d = at - pet.transform.position;
            float want = Mathf.Atan2(d.x, d.z) * Mathf.Rad2Deg;
            for (float t = 0f; t < 1.4f && pet != null && Mathf.Abs(Mathf.DeltaAngle(pet.transform.eulerAngles.y, want)) > 4f; t += Time.deltaTime) yield return null;
        }

        /// <summary>To where its mouth is over the spot.</summary>
        IEnumerator To(Vector3 spot, bool trot)
        {
            var from = spot - pet.transform.position; from.y = 0f;
            if (from.sqrMagnitude < 0.0001f) from = pet.transform.forward;
            var stand = spot - from.normalized * Reach;
            stand.y = building.TransformPoint(new Vector3(0f, room.y, 0f)).y;
            yield return Goes(stand, trot);
            yield return Turns(spot);
        }

        void Glad()
        {
            pet.Face(You);
            pet.Take(info.Cat ? "Sit" : info.young && UnityEngine.Random.value < 0.4f ? "Bow" : "Happy");
        }

        IEnumerator Pose(string pose, float seconds)
        {
            pet.motion.Halt();
            pet.Take(pose);
            yield return new WaitForSeconds(seconds);
        }

        // ------------------------------------------------------------------ playing

        string[] Toys => info.Cat ? new[] { "Roll the ball", "Wind-up mouse", "Pet " + info.name } : new[] { "Throw the ball", "Squeaky bone", "Pet " + info.name };

        void Play(int what)
        {
            if (playing || pet == null) return;
            // Something new is more fun than the same again.
            float more = what == last ? 0.11f : 0.23f;
            last = what;
            StartCoroutine(Round(what, more));
        }

        IEnumerator Round(int what, float more)
        {
            playing = true;
            if (what == 2) yield return Stroke();
            else if (info.Cat) yield return what == 0 ? BellBall() : Mouse();
            else yield return what == 0 ? Fetch() : Bone();
            if (pet == null) { playing = false; yield break; }
            bond = Mathf.Min(1f, bond + more);
            if (what != 2) Glad();
            if (bond >= 0.995f)
            {
                line = $"{info.name} trusts you now. Next: a meal.";
                GameSound.GameSounds.PlayUi(GameSound.GameSounds.UiConfirm);
                yield return new WaitForSeconds(1.2f);
                step = Step.Choose;
                Offer();
            }
            else line = bond > 0.7f ? $"{info.name} stays close to you now." : bond > 0.4f ? $"{He1} likes this! Try the other toys too." : $"{info.name} is warming up to you.";
            playing = false;
        }

        IEnumerator Stroke()
        {
            line = info.Cat ? $"{info.name} purrs under your hand." : $"{info.name} leans into your hand.";
            var to = You - pet.transform.position; to.y = 0f;
            if (to.magnitude > 0.9f + Reach * 0.5f) yield return Goes(Inside(You - to.normalized * (0.55f + Reach), 0.15f), false);
            yield return Turns(You);
            pet.motion.Halt();
            pet.Take(info.Cat ? "Sit" : "Happy");
            if (info.Cat) GameSound.GameSounds.Play("Pets/purr", pet.transform.position, 0.8f, 8f); else pet.Speak(0.35f);
            yield return new WaitForSeconds(2.4f);
        }

        GameObject Toy(string model)
        {
            if (toy != null) Destroy(toy);
            toy = Thing(model, Vector3.zero).gameObject;
            return toy;
        }

        /// <summary>Flies from your hand, bounces and rolls out. A ball turns as it goes.</summary>
        IEnumerator Fly(Transform ball, Vector3 from, Vector3 to, float r, float seconds, float high)
        {
            float floor = to.y + r;
            to.y = floor;
            var land = Vector3.Lerp(from, to, 0.7f); land.y = floor;
            var spin = Vector3.Cross(Vector3.up, (to - from).normalized);
            for (float t = 0f; t < 1f && ball != null; t += Time.deltaTime / (seconds * 0.5f))
            {
                ball.position = Vector3.Lerp(from, land, t) + Vector3.up * high * 4f * t * (1f - t);
                ball.Rotate(spin, 500f * Time.deltaTime, Space.World);
                yield return null;
            }
            for (float t = 0f; t < 1f && ball != null; t += Time.deltaTime / (seconds * 0.8f))
            {
                float k = 1f - (1f - t) * (1f - t);
                float hop = t < 0.45f ? Mathf.Abs(Mathf.Sin(t / 0.45f * Mathf.PI * 2f)) * high * 0.45f * (1f - t / 0.45f) : 0f;
                ball.position = Vector3.Lerp(land, to, k) + Vector3.up * hop;
                ball.Rotate(spin, (1f - t) * 460f * Time.deltaTime, Space.World);
                yield return null;
            }
            if (ball != null) ball.position = to;
        }

        /// <summary>Held in the mouth until told to let go.</summary>
        IEnumerator Carry(Transform what, Func<bool> until)
        {
            while (what != null && pet != null && !until())
            {
                what.position = pet.Mouth - Vector3.up * 0.012f;
                what.rotation = pet.transform.rotation * Quaternion.Euler(0f, 90f, 0f);
                yield return new WaitForEndOfFrame();
            }
        }

        IEnumerator Drop(Transform what, float r)
        {
            var from = what.position;
            var to = from + pet.transform.forward * 0.12f; to.y = building.TransformPoint(new Vector3(0f, room.y, 0f)).y + r;
            for (float t = 0f; t < 1f && what != null; t += Time.deltaTime / 0.28f) { what.position = Vector3.Lerp(from, to, t) + Vector3.up * (from.y - to.y) * (t - t * t); yield return null; }
            if (what != null) what.position = to;
        }

        /// <summary>You throw, the dog runs, picks it up, brings it back and drops it at your feet.</summary>
        IEnumerator Fetch()
        {
            line = $"Fetch, {info.name}!";
            var ball = Toy("PetBall").transform;
            var to = Far();
            var from = You + Vector3.up * 1.15f + player.transform.forward * 0.35f;
            var fly = StartCoroutine(Fly(ball, from, to, 0.034f, 1.1f, 0.35f));
            yield return new WaitForSeconds(0.4f);
            var chase = StartCoroutine(To(to, true));
            yield return fly;
            yield return chase;
            yield return Pose("Eat", 0.85f);
            bool drop = false;
            StartCoroutine(Carry(ball, () => drop));
            pet.Take("Stand");
            yield return new WaitForSeconds(0.45f);
            line = $"{He1} brings it back to you.";
            var back = pet.transform.position - You; back.y = 0f;
            yield return Goes(Inside(You + back.normalized * (0.6f + Reach), 0.1f), true);
            yield return Turns(You);
            yield return new WaitForSeconds(0.3f);
            drop = true;
            yield return null;
            yield return Drop(ball, 0.034f);
        }

        /// <summary>A rubber bone that squeaks: caught, shaken and chewed lying down.</summary>
        IEnumerator Bone()
        {
            line = $"{info.name} hears the squeak!";
            var bone = Toy("PetBone").transform;
            var d = pet.transform.position - You; d.y = 0f;
            var to = Inside(You + d.normalized * Mathf.Max(1.1f, d.magnitude * 0.6f), 0.35f);
            var fly = StartCoroutine(Fly(bone, You + Vector3.up * 1.1f, to, 0.02f, 0.7f, 0.2f));
            Squeak(to);
            yield return fly;
            yield return To(to, true);
            yield return Pose("Eat", 0.85f);
            bool drop = false;
            StartCoroutine(Carry(bone, () => drop));
            pet.Take("Stand");
            yield return new WaitForSeconds(0.5f);
            Squeak(pet.transform.position);
            pet.Take("Happy");
            yield return new WaitForSeconds(1.3f);
            Squeak(pet.transform.position);
            pet.Take("Lie");
            line = $"Chew, chew, squeak. {He1} loves it.";
            yield return new WaitForSeconds(1.6f);
            for (int i = 0; i < 2; i++) { Squeak(pet.transform.position); yield return new WaitForSeconds(0.9f); }
            pet.Take("Stand");
            yield return new WaitForSeconds(0.9f);
            drop = true;
            yield return null;
            yield return Drop(bone, 0.02f);
        }

        /// <summary>A ball with a bell: the cat trots after it and bats it on.</summary>
        IEnumerator BellBall()
        {
            line = "Jingle, jingle...";
            var ball = Toy("PetBell").transform;
            var to = Far();
            var ground = You; ground.y = to.y;
            var from = Inside(ground, 0.1f) + Vector3.up * 0.03f;
            for (int i = 0; i < 3; i++)
            {
                Bell(from);
                var roll = StartCoroutine(Fly(ball, from, to, 0.024f, i == 0 ? 1.5f : 1.0f, 0.02f));
                yield return new WaitForSeconds(0.25f);
                yield return To(to, true);
                yield return roll;
                yield return Pose("Eat", 0.7f);                 // nose to it, then a pat with the paw
                line = $"{info.name} bats the ball across the floor.";
                pet.Take("Stand");
                from = ball.position;
                to = Inside(ball.position + Quaternion.Euler(0f, UnityEngine.Random.Range(-60f, 60f), 0f) * pet.transform.forward * 1.3f, 0.2f);
                if (Flat(to - from) < 0.5f) to = Far();
            }
        }

        /// <summary>A wind-up mouse runs about the floor with the cat behind it, until it is caught.</summary>
        IEnumerator Mouse()
        {
            line = "The mouse is off!";
            var mouse = Toy("PetMouse").transform;
            var p = Inside(You + (pet.transform.position - You) * 0.4f, 0.2f);
            mouse.position = p;
            pet.Take("Stand");
            pet.Face(p);
            for (int leg = 0; leg < 4; leg++)
            {
                var to = Far();
                float yaw = Mathf.Atan2(to.x - p.x, to.z - p.z) * Mathf.Rad2Deg, far = Flat(to - p), pace = 0.95f - leg * 0.17f;
                Tick(p);
                bool sent = false;
                for (float gone = 0f; gone < far && mouse != null; gone += Time.deltaTime * pace)
                {
                    mouse.SetPositionAndRotation(Vector3.Lerp(p, to, gone / far), Quaternion.Euler(0f, yaw + Mathf.Sin(Time.time * 22f) * 5f, 0f));
                    if (!sent && gone > 0.35f) { sent = true; StartCoroutine(Goes(Vector3.Lerp(p, to, 0.8f), true)); }
                    yield return null;
                }
                p = to;
            }
            yield return To(p, true);
            yield return Pose("Eat", 1.2f);
            line = $"Got it! {info.name} is very proud.";
            pet.Take("Stand");
            yield return new WaitForSeconds(0.5f);
        }

        // ------------------------------------------------------------------ small sounds made in code, no recordings needed

        static AudioClip squeak, bell, tick;

        static AudioClip Sound(string name, float seconds, Func<float, float> wave)
        {
            const int rate = 22050;
            var data = new float[(int)(rate * seconds)];
            for (int i = 0; i < data.Length; i++) data[i] = wave(i / (float)rate);
            var c = AudioClip.Create(name, data.Length, 1, rate, false);
            c.SetData(data, 0);
            return c;
        }

        static void Hear(AudioClip c, Vector3 at, float volume) => GameSound.SoundOut.Play(c, at, GameSound.Bus.Actions, volume);

        static void Squeak(Vector3 at)
        {
            if (squeak == null)
                squeak = Sound("squeaky_bone", 0.34f, t =>
                {
                    float up = t < 0.16f ? t / 0.16f : 1f - (t - 0.16f) / 0.18f, f = 1150f + 900f * up;
                    float s = Mathf.Sin(2f * Mathf.PI * f * t) + 0.45f * Mathf.Sin(4f * Mathf.PI * f * t) + 0.2f * Mathf.Sin(6f * Mathf.PI * f * t);
                    return s * 0.28f * Mathf.Clamp01(t / 0.02f) * Mathf.Clamp01((0.34f - t) / 0.05f);
                });
            Hear(squeak, at, 0.5f);
        }

        static void Bell(Vector3 at)
        {
            if (bell == null)
                bell = Sound("cat_bell", 1.1f, t =>
                {
                    float s = 0f;
                    for (int i = 0; i < 6; i++)
                    {
                        float q = t - i * (0.11f + i * 0.02f);
                        if (q < 0f) break;
                        s += (Mathf.Sin(2f * Mathf.PI * 4180f * q) + 0.6f * Mathf.Sin(2f * Mathf.PI * 6630f * q)) * Mathf.Exp(-22f * q) * (1f - i * 0.13f);
                    }
                    return s * 0.2f;
                });
            Hear(bell, at, 0.5f);
        }

        static void Tick(Vector3 at)
        {
            if (tick == null) tick = Sound("wind_up", 0.9f, t => { float q = t % 0.055f; return Mathf.Sin(2f * Mathf.PI * 2300f * q) * Mathf.Exp(-190f * q) * 0.3f * Mathf.Clamp01((0.9f - t) / 0.3f); });
            Hear(tick, at, 0.4f);
        }

        // ------------------------------------------------------------------ feeding and watering (B1743)

        string RightFood => info.young ? (info.Cat ? "Kitten food" : "Puppy food") : info.Cat ? "Cat food" : "Dog food";

        void Offer()
        {
            line = $"What does {info.name} eat?";
            var list = new List<string> { RightFood };
            if (info.Cat) { list.Add(info.young ? "Dog food" : "Puppy food"); list.Add("Cow's milk"); }
            else { list.Add("Cat food"); list.Add("Chocolate"); }
            for (int i = list.Count - 1; i > 0; i--) { int k = UnityEngine.Random.Range(0, i + 1); (list[i], list[k]) = (list[k], list[i]); }
            picks = list.ToArray();
        }

        void Pick(string what)
        {
            if (what == RightFood)
            {
                line = "That's right! Hold the button to pour. Stop in the green.";
                level = 0f; held = 0f;
                step = Step.Pour;
                return;
            }
            line = what == "Chocolate" ? "Never chocolate: it makes dogs very sick. Try again."
                 : what == "Cow's milk" ? "Milk upsets a cat's tummy. Water is best to drink. Try again."
                 : info.Cat ? "Dogs' food is missing things a cat needs. Try again."
                 : $"Cat food is too rich for a {info.Word}. Try again.";
        }

        const float Low = 0.62f, High = 0.88f;

        void Pouring(bool holding)
        {
            var what = step == Step.Water ? sip : kibble;
            if (holding) { level = Mathf.Min(1f, level + Time.deltaTime * 0.36f); held = Time.time; Fill(what, level); return; }
            if (level < 0.03f || Time.time - held < 0.45f) return;
            if (level > High)
            {
                line = step == Step.Water ? "Too full: it would spill. You tip some out." : "That's too much for one meal. You put some back.";
                level = 0.45f; held = Time.time + 1f;
                Fill(what, level);
                return;
            }
            if (level < Low) { line = "A little more."; return; }
            StartCoroutine(Meal(step == Step.Water));
        }

        IEnumerator Meal(bool drink)
        {
            step = drink ? Step.Drinks : Step.Eats;
            var bowl = drink ? water : food;
            line = drink ? "Fresh water, right to the line." : $"Just right. {info.name} can smell it.";
            playing = true;
            // Out from the wall, facing the bowl.
            var stand = bowl.position + building.right * (Reach + 0.03f);
            stand.y = building.TransformPoint(new Vector3(0f, room.y, 0f)).y;
            yield return Goes(stand + building.right * 0.25f, !info.Cat);
            yield return Turns(bowl.position);
            yield return Goes(stand, false);
            yield return Turns(bowl.position);
            pet.motion.Halt();
            pet.Take("Eat");
            yield return new WaitForSeconds(0.8f);
            var what = drink ? sip : kibble;
            float full = level;
            for (float t = 0f; t < 1f; t += Time.deltaTime / (drink ? 3.2f : 4.5f)) { Fill(what, Mathf.Lerp(full, drink ? full * 0.6f : 0f, t)); yield return null; }
            pet.Take("Stand");
            yield return new WaitForSeconds(0.7f);
            playing = false;
            level = 0f; held = 0f;
            if (!drink)
            {
                line = $"All gone! Now hold the button to pour {Him} some water.";
                step = Step.Water;
                yield break;
            }
            line = $"You know how to look after {info.name}. {He1} is ready to go home with you.";
            step = Step.Done;
            Glad();
            pet.Speak(0.5f);
            GameSound.GameSounds.PlayUi(GameSound.GameSounds.UiConfirm);
        }

        // ------------------------------------------------------------------ each moment

        void Update()
        {
            if (step == Step.None || pet == null) return;
            var l = building.InverseTransformPoint(You);
            if (Flat(l - new Vector3(room.youX, 0f, room.youZ)) > 9f) { Leave(); return; }
            // Between games it keeps an eye on you and comes nearer when you walk away.
            if (playing || pet.Walking || World.WorldPanels.AnyOpen || Time.time < nextPick) return;
            nextPick = Time.time + UnityEngine.Random.Range(2.5f, 5f);
            var d = You - pet.transform.position; d.y = 0f;
            if (d.magnitude > 2.6f && UnityEngine.Random.value < 0.6f) { pet.Go(new List<Vector3> { Inside(You - d.normalized * (0.8f + Reach), 0.3f) }, !info.Cat, () => pet.Face(You)); return; }
            pet.Face(You);
            float r = UnityEngine.Random.value;
            pet.Take(r < 0.6f ? "Sit" : info.Cat ? "Stand" : "Happy");
        }

        void Leave()
        {
            string name = info.name;
            End(false);
            pages.Say($"{name} waits here for you.", 3.5f);
        }

        void Home()
        {
            info.bond = Mathf.Max(0.7f, bond);
            pages.OpenName(info, () =>
            {
                var done = taken;
                End(true);
                done?.Invoke();
            });
        }

        // ------------------------------------------------------------------ on screen

        bool Shows => step != Step.None && fade <= 0f && !World.WorldPanels.AnyOpen;

        static Rect Slot(int i)
        {
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.1f), gap = h * 0.16f;
            return new Rect(GameScreen.safeArea.x + h * 0.4f, GameScreen.height * 0.40f + i * (h + gap), Mathf.Min(h * 3.7f, GameScreen.width * 0.44f), h);
        }

        int Count => playing ? 1 : step == Step.Play || step == Step.Choose ? 4 : 2;

        bool Over(Vector2 gui)
        {
            if (fade > 0f) return true;
            if (!Shows) return false;
            for (int i = 0; i < Count; i++) if (Slot(i).Contains(gui)) return true;
            return false;
        }

        void OnGUI()
        {
            if (fade > 0f)
            {
                GUI.depth = -20;
                GUI.color = new Color(0f, 0f, 0f, Mathf.Clamp01(fade));
                GUI.DrawTexture(new Rect(0f, 0f, GameScreen.width, GameScreen.height), Texture2D.whiteTexture);
                GUI.color = Color.white;
            }
            if (!Shows || RanchHud.Covered) return;
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                words = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            button.fontSize = words.fontSize = Mathf.Max(13, RanchHud.FontBase / 32);
            Banner();
            int n = 0;
            if (!playing)
            {
                if (step == Step.Play) { var toys = Toys; for (int i = 0; i < toys.Length; i++) if (RanchHud.Button(Slot(n++), toys[i], button)) { Play(i); return; } }
                else if (step == Step.Choose) { foreach (var p in picks) if (RanchHud.Button(Slot(n++), p, button)) { Pick(p); return; } }
                else if (step == Step.Pour || step == Step.Water)
                {
                    bool hold = RanchHud.RepeatButton(Slot(n++), step == Step.Water ? "Hold: pour water" : "Hold: pour food", button);
                    if (Event.current.type == EventType.Repaint) Pouring(hold);
                }
                else if (step == Step.Done && RanchHud.Button(Slot(n++), $"Take {info.name} home", button)) { Home(); return; }
            }
            if (RanchHud.Button(Slot(n), "Leave kennel", button)) Leave();
        }

        /// <summary>What to do now, and the bond or the bowl as a bar, under the coins and the clock.</summary>
        void Banner()
        {
            float w = Mathf.Min(GameScreen.safeArea.width * 0.72f, GameScreen.height * 1.1f), f = words.fontSize;
            float tall = words.CalcHeight(new GUIContent(line), w - f), bar = f * 1.5f;
            var r = new Rect((GameScreen.width - w) * 0.5f, RanchHud.ClockRect.yMax + f * 0.5f + (RanchHud.Narrow ? f * 3f : 0f), w, tall + bar + f * 1.3f);
            GUI.color = new Color(0f, 0f, 0f, 0.62f);
            RanchHud.Shape(r, Texture2D.whiteTexture);
            GUI.color = Color.white;
            RanchHud.Label(new Rect(r.x + f * 0.5f, r.y + f * 0.35f, w - f, tall), line, words);
            var b = new Rect(r.x + w * 0.14f, r.y + tall + f * 0.7f, w * 0.72f, bar);
            if (step == Step.Pour || step == Step.Water)
            {
                Box(b, new Color(1f, 1f, 1f, 0.16f));
                Box(new Rect(b.x + b.width * Low, b.y, b.width * (High - Low), b.height), new Color(0.35f, 0.62f, 0.3f, 0.85f));
                Box(new Rect(b.x, b.y + b.height * 0.22f, b.width * level, b.height * 0.56f), step == Step.Water ? new Color(0.45f, 0.68f, 0.84f, 0.95f) : new Color(0.66f, 0.45f, 0.26f, 0.95f));
            }
            else PetPages.Bond(b, bond, words);
        }

        static void Box(Rect r, Color c) { GUI.color = c; RanchHud.Shape(r, Texture2D.whiteTexture); GUI.color = Color.white; }

#if UNITY_EDITOR
        /// <summary>The editor's stills: the kennel with this pet, a toy on the floor, and food in the bowl when it eats.
        /// Returns the holder to destroy again. With hud above 0 the buttons of that step show too.</summary>
        public static PetKennel ForStill(RanchPlayer p, Transform center, PetInfo who, string pose, string toyModel, int hud)
        {
            var go = new GameObject("KennelStill");
            var k = go.AddComponent<PetKennel>();
            k.player = p; k.building = center; k.room = PetCenter.Rooms().kennel; k.info = who;
            k.Set();
            bool eats = pose == "Eat";
            if (k.pet != null)
            {
                k.pet.motion.Set("Stand", 0f);
                if (eats) { k.pet.transform.position = k.food.position + center.right * (k.Reach + 0.03f) - Vector3.up * (k.food.position.y - k.At(0f, 0f).y); k.pet.transform.rotation = Quaternion.LookRotation(-center.right); }
                else k.pet.transform.localRotation = Quaternion.Euler(0f, 24f, 0f);
                k.pet.motion.Set(pose, 0.35f);
            }
            if (eats) k.Fill(k.kibble, 0.75f);
            k.Fill(k.sip, 0.75f);
            if (toyModel != null && k.pet != null)
            {
                var t = k.Toy(toyModel).transform;
                float r = toyModel == "PetBall" ? 0.034f : toyModel == "PetBell" ? 0.024f : toyModel == "PetBone" ? 0.02f : 0f;
                t.position = k.pet.transform.position + k.pet.transform.forward * (k.Reach + 0.3f) + Vector3.up * r;
            }
            k.step = hud == 1 ? Step.Play : hud == 2 ? Step.Choose : hud == 3 ? Step.Pour : hud == 4 ? Step.Done : Step.None;
            k.bond = hud == 1 ? 0.55f : 1f;
            k.level = 0.7f; k.held = float.MaxValue;
            if (hud == 2) k.Offer();
            k.line = hud == 1 ? $"{who.name} likes this! Try the other toys too." : hud == 3 ? "That's right! Hold the button to pour. Stop in the green." : hud == 4 ? $"You know how to look after {who.name}." : k.line;
            return k;
        }

        public void EndStill()
        {
            if (root != null) DestroyImmediate(root.gameObject);
            root = null; step = Step.None; info = null;
            DestroyImmediate(gameObject);
        }
#endif
    }
}
