using System;
using System.Collections;
using System.Collections.Generic;
using GameSound;
using Ranch;
using Saves;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace Opening
{
    /// <summary>
    /// The story that starts a new game (B10, B205). New York City at dusk: you're curled on the couch in your
    /// apartment, watching an old video on your pink phone of yourself at five on Great-Grandma Nina's lesson
    /// horse. Mom calls with the news that Nina has died and left you the farm, and that the town out there has
    /// always been a little like another world. She sends photos of the farm then and now, rendered from the
    /// ranch itself, and you tell her you're coming home. Two weeks later the camera flies in over the real
    /// world, comes down behind the family car on the lane, and watches it pull up at the house before play.
    /// The apartment is a real 3D set (ApartmentSet, built from Tools/opening) with the player's own rider on
    /// the couch; the phone's screen is drawn where the 3D phone is. If the set is missing, the painted
    /// storyboard panels play instead. Each step waits for a tap or moves on by itself, the call has to be
    /// answered, the photos open full screen, and Skip is there from the second time the opening plays on a device.
    /// </summary>
    public class OpeningStory : MonoBehaviour
    {
        enum Phone { None, Video, Ringing, Call, Messages }

        Action done;
        Texture2D couch, lesson, then, now;
        Texture2D phonePortrait, phoneLandscape, dot, white;
        Texture farmThen, farmNow;          // live renders of the ranch, or the painted panels
        readonly List<RenderTexture> renders = new List<RenderTexture>();

        // What is on screen
        Texture2D panel;
        float panelFrom = 1f, panelTo = 1.08f, panelStart, panelSecs = 20f;
        Vector2 panelFocus = new Vector2(0.5f, 0.5f);
        float panelDim;
        float black = 1f;
        Phone phone;
        float phoneSince;
        string speaker = "", line = "";
        string card = "";            // big centered text on black (time jumps, the farm's name)
        float cardAlpha;
        Texture fullPhoto;
        string fullCaption = "";
        bool sawThen, sawNow, replyShown, replied, answered;
        int declines;

        // Input
        bool tapped, skip;
        float lineSince;

        GUIStyle sub, who, big, small, btn, phoneText, phoneTitle, phoneSmall;
        bool flying;
        float sparkle;               // 0..1: the drifting motes of light during the flight in
        Transform cam, camParent;
        Camera camera3d;
        Vector3 camLocalPos;
        Quaternion camLocalRot;
        Vector3 photoPos;
        Quaternion photoRot;
        bool camSaved;
        float camFov = 60f;

        // The 3D apartment (null: painted panels)
        OpeningStage stage;
        float stageT;
        float buzz;                  // phone shake while it rings

        // Sound
        AudioSource ringSrc, sfxSrc, citySrc;
        bool cityOn;

        /// <summary>Plays the opening, then calls onDone. The caller keeps the player's controls off meanwhile.</summary>
        /// <summary>True while the opening plays (apartment, call, flight and drive). Other HUD buttons stay hidden
        /// then: only Skip shows.</summary>
        public static bool Running { get; private set; }

        // The world's background (wind high above the ranch, birds) is silenced while the opening plays; the
        // apartment has its own city sounds.
        float ambientKeep = -1f;
        float AmbientVol => (ambientKeep >= 0f ? ambientKeep : 1f) * SoundOut.Master;
        void MuteWorld(bool mute)
        {
            if (mute)
            {
                if (ambientKeep >= 0f) return;
                ambientKeep = SoundOut.Master > 0f ? SoundOut.BusVolume(Bus.Ambient) / SoundOut.Master : 1f;
                SoundOut.SetBusVolume(Bus.Ambient, 0f);
            }
            else if (ambientKeep >= 0f)
            {
                SoundOut.SetBusVolume(Bus.Ambient, ambientKeep);
                ambientKeep = -1f;
            }
        }

        public static OpeningStory Play(Action onDone)
        {
            var go = new GameObject("Opening Story");
            var s = go.AddComponent<OpeningStory>();
            s.done = onDone;
            return s;
        }

        void Awake()
        {
            couch = Resources.Load<Texture2D>("Opening/couch");
            lesson = Resources.Load<Texture2D>("Opening/lesson");
            then = Resources.Load<Texture2D>("Opening/then");
            now = Resources.Load<Texture2D>("Opening/now");
            farmThen = then;
            farmNow = now;
            white = Texture2D.whiteTexture;
            phonePortrait = MakePhone(360, 740, 58f, 16f);
            phoneLandscape = MakePhone(740, 360, 58f, 16f);
            dot = MakeDisc(128);

            ringSrc = gameObject.AddComponent<AudioSource>();
            ringSrc.playOnAwake = false; ringSrc.loop = true; ringSrc.spatialBlend = 0f;
            sfxSrc = gameObject.AddComponent<AudioSource>();
            sfxSrc.playOnAwake = false; sfxSrc.spatialBlend = 0f;
            // The city, heard through a closed window: muffled, distant, only now and then.
            var cityGo = new GameObject("City outside");
            cityGo.transform.SetParent(transform, false);
            citySrc = cityGo.AddComponent<AudioSource>();
            citySrc.playOnAwake = false; citySrc.spatialBlend = 0f;
            var lp = cityGo.AddComponent<AudioLowPassFilter>();
            lp.cutoffFrequency = 1600f;
        }

        void Start()
        {
            // Skippable from the second time the opening starts on this device, even if the first never reached
            // its end (B586; user, Dec 24 2026: "There is no skip button on subsequent viewings").
            seenBefore = PlayerPrefs.GetInt(SeenKey, 0) == 1;
            RememberPlace();
            PlayerPrefs.SetInt(SeenKey, 1);
            PlayerPrefs.Save();
            Running = true; MuteWorld(true); QuietGameGui(true); StartCoroutine(Run());
        }

        // ------------------------------------------------------------------ the game's own on-screen things

        /// <summary>The game's other on-screen scripts draw their shapes even while their words are hidden
        /// (the coin and gem icons, empty note boxes such as the camp prompt; user screenshot, Dec 24 2026,
        /// B691). While the opening plays they are switched off and switched back on at its end. Scripts that
        /// set the look or the clock, or that the opening itself uses, keep running.</summary>
        static readonly HashSet<string> KeepGui = new HashSet<string> {
            "GameSkin", "GameFont", "StyleLook", "RanchClock", "SaveMenu", "VehicleDrive", "RanchPlayer",
            "OpeningFade", "HorseRig", "MerHorses", "Garden", "Mowing", "Breeding", "BarnChores", "Stablehands" };
        static readonly Dictionary<Type, bool> hasGui = new Dictionary<Type, bool>();
        readonly List<Behaviour> quieted = new List<Behaviour>();
        float quietAt;

        static bool DrawsGui(Type t)
        {
            if (hasGui.TryGetValue(t, out bool b)) return b;
            b = false;
            for (var k = t; k != null && k != typeof(MonoBehaviour); k = k.BaseType)
                if (k.GetMethod("OnGUI", System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.Public |
                                 System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.DeclaredOnly) != null) { b = true; break; }
            if (b && (KeepGui.Contains(t.Name) || t.Namespace == "Opening")) b = false;
            hasGui[t] = b;
            return b;
        }

        void QuietGameGui(bool quiet)
        {
            if (quiet)
            {
                foreach (var mb in FindObjectsByType<MonoBehaviour>(FindObjectsInactive.Exclude, FindObjectsSortMode.None))
                    if (mb != null && mb != this && mb.enabled && DrawsGui(mb.GetType())) { mb.enabled = false; quieted.Add(mb); }
            }
            else
            {
                foreach (var b in quieted) if (b != null) b.enabled = true;
                quieted.Clear();
            }
        }

        /// <summary>For editor stills of the opening's screen: a line in the bubble with the game's own screen
        /// switched off, as while the story plays (true), or everything put back (false).</summary>
        public void PoseForStill(bool on, string speakerName = "", string text = "", OpeningStage onStage = null, Camera view = null)
        {
            stage = onStage; camera3d = view; headBone = null;
            Running = on;
            QuietGameGui(on);
            if (on) Say(speakerName, text);
            else { speaker = ""; line = ""; }
        }

        /// <summary>Picks up anything that starts while the opening plays (the ranch's scripts as the drive comes in).</summary>
        float endingAt = -1f;

        void KeepQuiet()
        {
            // Whatever happens in the last move, the story hands over to the game (it must never hang).
            if (endingAt >= 0f && Time.unscaledTime - endingAt > 6f) { endingAt = -1f; Debug.LogWarning("[Opening] the ending overran; handing over to the game"); StopAllCoroutines(); OpeningFade.FromBlack(0.6f); if (camera3d != null && camSaved) camera3d.fieldOfView = camFov; End(); return; }
            if (Running && Time.unscaledTime - quietAt > 1f) { quietAt = Time.unscaledTime; QuietGameGui(true); }
        }

        void OnDestroy()
        {
            Running = false;
            MuteWorld(false);
            foreach (var t in new[] { phonePortrait, phoneLandscape, dot }) if (t != null) Destroy(t);
            foreach (var rt in renders) if (rt != null) { rt.Release(); Destroy(rt); }
            if (stage != null) { stage.Dispose(); stage = null; }
        }

        void Update()
        {
            KeepQuiet();
            if (stage == null) return;
            stageT += Time.unscaledDeltaTime;
            if (stage.face != null) stage.face.talking = line.Length > 0 && speaker.Length > 0 && speaker == meName;
            if (stage.ui != null)
            {
                var ui = stage.ui;
                ui.page = phone == Phone.Video ? OpeningPhoneUI.Page.Video : phone == Phone.Ringing ? OpeningPhoneUI.Page.Ringing
                        : phone == Phone.Call ? OpeningPhoneUI.Page.Call : phone == Phone.Messages ? OpeningPhoneUI.Page.Messages
                        : OpeningPhoneUI.Page.Off;
                ui.since = Time.unscaledTime - phoneSince;
                ui.replyShown = replyShown;
                ui.alpha = Mathf.SmoothStep(0f, 1f, Mathf.Clamp01(ui.since / 0.35f));
            }
            stage.Update(stageT);
            if (buzz > 0f && stage.phone != null)
            {
                // A ringing phone trembles in the hands.
                float k = buzz * 0.0016f;
                stage.phone.position += new Vector3(Mathf.Sin(Time.unscaledTime * 91f), Mathf.Sin(Time.unscaledTime * 77f + 1f), Mathf.Sin(Time.unscaledTime * 83f + 2f)) * k;
                buzz = Mathf.MoveTowards(buzz, 0f, Time.unscaledDeltaTime * 1.4f);
            }
        }

        // ------------------------------------------------------------------ sound

        float Vol(Bus b) => SoundOut.BusVolume(b);

        void Sfx(string key, float volume)
        {
            var clip = SoundBank.Pick(key);
            if (clip != null) sfxSrc.PlayOneShot(clip, Mathf.Clamp01(volume * Vol(Bus.Ui)));
        }

        void Ring(bool on)
        {
            if (on)
            {
                var clip = SoundBank.Pick("Opening/Phone/ring");
                if (clip == null || ringSrc.isPlaying) return;
                ringSrc.clip = clip;
                ringSrc.volume = 0.55f * Vol(Bus.Ui);
                ringSrc.Play();
            }
            else ringSrc.Stop();
        }

        /// <summary>New York through a closed window, kept plain: now and then a distant car horn. No beds,
        /// nothing close, and no siren: its far-off wail came in as Mom spoke of the land's secrets and read as
        /// spooky music (user, Dec 24 2026, B692).</summary>
        IEnumerator City()
        {
            float start = Time.unscaledTime;
            float next = start + UnityEngine.Random.Range(6f, 10f);
            while (cityOn)
            {
                if (Time.unscaledTime >= next)
                {
                    var clip = SoundBank.Pick("Opening/City/horn");
                    if (clip != null)
                    {
                        citySrc.pitch = UnityEngine.Random.Range(0.92f, 1.05f);
                        citySrc.PlayOneShot(clip, UnityEngine.Random.Range(0.06f, 0.11f) * AmbientVol);
                    }
                    next = Time.unscaledTime + UnityEngine.Random.Range(14f, 26f);
                }
                yield return null;
            }
        }

        // ------------------------------------------------------------------ the story

        IEnumerator Run()
        {
            var p = Profiles.Active;
            string me = p != null ? p.playerName : "Me";
            string farm = p != null ? p.farmName : Profiles.DefaultFarm;
            string horse = StarterHorseName();
            meName = me;

            SaveCamera();
            // The family car waits out of sight (and out of Mom's photos) until the drive in.
            FamilyCar.Borrow(true);
            FamilyCar.Show(false);
            // The farm's spots set their look on the first frame; the photos come after it.
            yield return null;
            // Devices with about 3 GB (the 9th-gen iPad) used to close the app while the 3D apartment loaded on top of
            // the whole world. The world streams now (B800), so they get the 3D opening too when enough memory is free
            // (B1697), and otherwise the painted one: same story and lines.
            if (VeryLowMemory)
            {
                yield return Resources.UnloadUnusedAssets();
                GC.Collect();
                yield return null;
                int free = RanchMemory.AvailableMb();
                bool closedLastTime = PlayerPrefs.GetString(TryingKey, "") == Application.version;
                bool room = free >= RoomFor3D && !closedLastTime;
                PlayerPrefs.SetString(ModeKey, (room ? "3D, " : "painted, ") + (free < 0 ? "free memory not readable" : free + " MB free")
                                               + (closedLastTime ? ", the 3D one closed the app in this build" : ""));      // a newer build tries 3D again
                Debug.Log($"[Opening] {SystemInfo.systemMemorySize} MB device: {PlayerPrefs.GetString(ModeKey)}");
                if (!room)
                {
                    PlayerPrefs.Save();
                    Crumb("opening: painted (low memory)");
                    yield return RunPanels(me, farm, horse);
                    yield break;
                }
                PlayerPrefs.SetString(TryingKey, Application.version);
                PlayerPrefs.Save();
            }
            else PlayerPrefs.SetString(ModeKey, "3D");
            Crumb("opening: farm photos");
            yield return FarmPhotos();
            // Free what the menus and the creator left behind before the apartment's art loads (iPad memory).
            yield return Resources.UnloadUnusedAssets();
            GC.Collect();

            var player = FindFirstObjectByType<RanchPlayer>();
            Crumb("opening: apartment");
            if (camera3d != null)
            {
                try { stage = OpeningStage.Create(camera3d, player != null ? player.riderFigure : null); }
                catch (Exception e) { Debug.LogWarning("[Opening] apartment failed, painted panels instead: " + e); stage = null; }
            }
            if (stage == null) { ClearTrying(); yield return RunPanels(me, farm, horse); yield break; }
            if (stage.ui != null) stage.ui.SetPhotos(farmThen, farmNow);

            cityOn = true;
            StartCoroutine(City());

            // 1. New York, out of the window at dusk; back into the room to the couch.
            stage.Go(OpeningStage.Shot.Window, 0f);
            yield return Fade(0f, 2.2f);
            yield return Say("", "New York City.", 3f);
            stage.Go(OpeningStage.Shot.Wide, 6.5f);
            yield return Say("", "Another long week. An old video on my phone: me at five, on the lesson horse at Great-Grandma Nina's farm.", 5.5f);
            ClearTrying();      // the room is up and has run for some seconds: loading it did not close the app
            if (skip) { yield return Finish(farm); yield break; }

            // 2. Over the shoulder, onto the video.
            stage.Go(OpeningStage.Shot.OverShoulder, 3.2f);
            SetPhone(Phone.Video);
            Feel(OpeningFace.Mood.Nostalgic, 2f);
            stage.screenColor = new Color(0.52f, 0.62f, 0.42f);
            yield return Say("", "I watch it whenever I miss the smell of hay.", 3.6f);
            stage.Go(OpeningStage.Shot.PhoneClose, 3f);
            yield return Say("Great-Grandma Nina (video)", string.IsNullOrEmpty(horse) ? "Heels down, sweetheart! Look at you go!" : "Heels down, sweetheart! Look at you go! " + horse + " knows the way.", 4.2f);
            if (skip) { yield return Finish(farm); yield break; }

            // 3. Mom calls. It has to be answered.
            SetPhone(Phone.Ringing);
            Feel(OpeningFace.Mood.Curious, 0.8f);
            stage.screenColor = new Color(0.22f, 0.3f, 0.42f);
            Say(null, null);
            Buzz();
            Ring(true);
            float buzzAt = Time.unscaledTime + 2.5f;
            while (!answered && !skip)
            {
                if (Time.unscaledTime > buzzAt) { Buzz(); buzzAt = Time.unscaledTime + 2.5f; }
                yield return null;
            }
            Ring(false);
            buzz = 0f;
            if (skip) { yield return Finish(farm); yield break; }
            Sfx("Opening/Phone/tap", 0.6f);
            SetPhone(Phone.Call);
            stage.Go(OpeningStage.Shot.OverShoulder, 1.8f);
            Feel(OpeningFace.Mood.Calm, 0.8f);
            yield return Say("Mom", "Hi sweetheart. Are you sitting down?", 3.5f);
            Feel(OpeningFace.Mood.Worried, 0.9f);
            yield return Say(me, "I'm on the couch. Mom, what's wrong?", 3.5f);
            stage.Go(OpeningStage.Shot.Face, 2.6f);
            Say("Mom", "Great-Grandma Nina passed away early this morning. Peacefully, in her sleep.");
            Feel(OpeningFace.Mood.Shock, 0.4f);
            yield return Wait(1.8f);
            Feel(OpeningFace.Mood.Sad, 1.6f);
            yield return Say("Mom", "Great-Grandma Nina passed away early this morning. Peacefully, in her sleep.", 3.4f);
            Feel(OpeningFace.Mood.Cry, 1.2f);
            yield return Say(me, "Oh, Mom…", 2.8f);
            yield return Say("Mom", "She was ninety-eight, and she talked about you right up to the end. Her little rider.", 5f);
            Feel(OpeningFace.Mood.Moved, 2f);
            stage.Go(OpeningStage.Shot.OverShoulder, 2.4f);
            yield return Say("Mom", "Honey… she left you the farm. " + farm + ". All of it.", 4.6f);
            Feel(OpeningFace.Mood.Amazed, 0.8f);
            if (!string.IsNullOrEmpty(horse))
            {
                yield return Say("Mom", "And Nana's horse, " + horse + ", is still there in the barn. Waiting for you.", 4.6f);
                Feel(OpeningFace.Mood.Moved, 1.2f);
            }
            yield return Say(me, "Me? The whole farm?", 3f);
            if (skip) { yield return Finish(farm); yield break; }
            // The town is not quite like anywhere else (a hint only; what is out there stays a secret).
            stage.Go(OpeningStage.Shot.Face, 3f);
            Feel(OpeningFace.Mood.Curious, 1.5f);
            yield return Say("Mom", "You remember what Nina always said about that town?", 4f);
            yield return Say(me, "That it isn't like anywhere else?", 3.2f);
            yield return Say("Mom", "She swore it was like stepping into another world. Strange lights some nights. Horses that seem to understand every word.", 6f);
            yield return Say("Mom", "The old folks there still say the land keeps its secrets, and only tells them to people it trusts.", 5.6f);
            Feel(OpeningFace.Mood.Smile, 1.2f);
            yield return Say(me, "Mom, you sound just like her.", 3.2f);
            yield return Say("Mom", "Maybe she was right. You'll see for yourself. I'm sending you some pictures. It isn't quite how you remember it.", 5.4f);
            if (skip) { yield return Finish(farm); yield break; }

            // 4. The photos. Open them; then answer her.
            SetPhone(Phone.Messages);
            Sfx("Opening/Phone/message", 0.7f);
            stage.screenColor = new Color(0.62f, 0.64f, 0.66f);
            stage.Go(OpeningStage.Shot.PhoneClose, 2.2f);
            Feel(OpeningFace.Mood.Nostalgic, 1.5f);
            Say("", "Tap a photo to look closer.");
            float shownAt = Time.unscaledTime;
            while (!skip && !(sawThen && sawNow) && Time.unscaledTime - shownAt < 40f) yield return null;
            while (fullPhoto != null && !skip) yield return null;
            if (skip) { yield return Finish(farm); yield break; }
            Feel(OpeningFace.Mood.Worried, 1.2f);
            yield return Say("Mom", "The barn lost its paint, and the yard's a mess since her knees gave out.", 4.6f);
            yield return Say("Mom", "But Nina always said you'd be the one to bring it back.", 4.2f);
            Feel(OpeningFace.Mood.Resolve, 1.5f);
            replyShown = true;
            Say("", "Answer Mom.");
            while (!replied && !skip) yield return null;
            replyShown = false;
            if (skip) { yield return Finish(farm); yield break; }
            Sfx("Opening/Phone/tap", 0.6f);
            stage.Go(OpeningStage.Shot.Face, 3.5f);
            SetPhone(Phone.None);
            stage.screenColor = new Color(0.08f, 0.09f, 0.1f);
            yield return Say(me, "Then I'm coming home, Mom. I'm moving to the farm.", 4.4f);
            Feel(OpeningFace.Mood.Smile, 2f);
            stage.Go(OpeningStage.Shot.Window, 6f);
            yield return Say("", "Out there, past all of this, something was waiting for me. I could almost feel it.", 4.6f);

            // 5. Two weeks later.
            yield return Fade(1f, 1.6f);
            cityOn = false;
            SetPhone(Phone.None);
            Say(null, null);
            EndStage();
            yield return Card("Two weeks later.\nOne car, three boxes, and a whole new life.", 4.4f);
            yield return Card("Goodbye, city. Hello, " + farm + ".", 3.6f);
            yield return Finish(farm);
        }

        /// <summary>The story on the painted storyboard panels (when the 3D apartment is unavailable).</summary>
        IEnumerator RunPanels(string me, string farm, string horse)
        {
            ShowPanel(couch, 1.0f, 1.12f, new Vector2(0.6f, 0.45f), 26f);
            yield return Fade(0f, 1.6f);
            yield return Say("", "New York City.", 3f);
            yield return Say("", "An old video on my phone: me at five, on the lesson horse at Great-Grandma Nina's farm.", 5f);
            if (skip) { yield return Finish(farm); yield break; }
            panelDim = 0.55f;
            SetPhone(Phone.Video);
            yield return Say("Great-Grandma Nina (video)", "Heels down, sweetheart! Look at you go!", 4f);
            if (skip) { yield return Finish(farm); yield break; }
            SetPhone(Phone.Ringing);
            Say(null, null);
            Buzz(); Ring(true);
            float buzzAt = Time.unscaledTime + 2.5f;
            while (!answered && !skip)
            {
                if (Time.unscaledTime > buzzAt) { Buzz(); buzzAt = Time.unscaledTime + 2.5f; }
                yield return null;
            }
            Ring(false);
            if (skip) { yield return Finish(farm); yield break; }
            SetPhone(Phone.Call);
            yield return Say("Mom", "Great-Grandma Nina passed away early this morning. Peacefully, in her sleep.", 5f);
            yield return Say("Mom", "Honey… she left you the farm. " + farm + ". All of it.", 4.6f);
            if (!string.IsNullOrEmpty(horse)) yield return Say("Mom", "And Nana's horse, " + horse + ", is still there in the barn. Waiting for you.", 4.6f);
            yield return Say("Mom", "Nina always said that town was like stepping into another world. You'll see for yourself.", 5f);
            if (skip) { yield return Finish(farm); yield break; }
            SetPhone(Phone.Messages);
            Sfx("Opening/Phone/message", 0.7f);
            Say("", "Tap a photo to look closer.");
            float shownAt = Time.unscaledTime;
            while (!skip && !(sawThen && sawNow) && Time.unscaledTime - shownAt < 40f) yield return null;
            while (fullPhoto != null && !skip) yield return null;
            replyShown = true;
            Say("", "Answer Mom.");
            while (!replied && !skip) yield return null;
            replyShown = false;
            if (!skip) yield return Say(me, "Then I'm coming home, Mom. I'm moving to the farm.", 4.4f);
            yield return Fade(1f, 1.4f);
            SetPhone(Phone.None);
            panel = null;
            Say(null, null);
            if (!skip) yield return Card("Two weeks later.\nOne car, three boxes, and a whole new life.", 4.4f);
            yield return Finish(farm);
        }

        void EndStage()
        {
            if (stage != null) { stage.Dispose(); stage = null; }
        }

        /// <summary>The flight in over the land to where the player stands, then the farm's name, then play.
        /// Somewhere over the last hills the air seems to shimmer, as if crossing into another world.</summary>
        IEnumerator Finish(string farm)
        {
            skip = false;
            SetPhone(Phone.None);
            fullPhoto = null;
            replyShown = false;
            Ring(false);
            cityOn = false;
            Say(null, null);
            if (black < 0.99f) yield return Fade(1f, 0.6f);
            EndStage();
            panel = null;
            card = "";
            // Watched again and skipped: straight back to where you were, no drive to the ranch.
            if (rewatch)
            {
                if (camera3d != null) camera3d.fieldOfView = camFov;
                End();
                OpeningFade.FromBlack(0.8f);
                yield break;
            }
            // The car ride in, when the car was built; otherwise the flight down to the player's eyes.
            var car = SpawnCar();
            if (car != null)
            {
                yield return FlyAndDrive(farm, car);
                yield break;
            }
            BeginFlight(out Vector3[] path, out Quaternion endRot, out Vector3 lookAt);
            if (path == null)
            {
                yield return Fade(0f, 0.8f);
                End();
                yield break;
            }
            flying = true;
            float secs = 13f, t0 = Time.unscaledTime;
            bool faded = false, chimed = false;
            while (true)
            {
                float u = Mathf.Clamp01((Time.unscaledTime - t0) / secs);
                if (!faded) { StartCoroutine(Fade(0f, 1.8f)); faded = true; }
                float e = u * u * (3f - 2f * u);
                Vector3 pos = Bezier(path, e);
                if (u < 0.88f) pos.y = Mathf.Max(pos.y, GroundAt(pos) + 4f);
                Quaternion look = Quaternion.LookRotation((Vector3.Lerp(lookAt, path[3] + endRot * Vector3.forward * 30f, e) - pos).normalized + Vector3.down * 0.001f);
                cam.SetPositionAndRotation(pos, Quaternion.Slerp(look, endRot, Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.72f, 1f, u))));
                // The shimmer: motes of light drift past as the land opens up, then settle.
                sparkle = Mathf.Clamp01(Mathf.Min((u - 0.12f) * 4f, (0.8f - u) * 4f));
                if (!chimed && u > 0.16f) { chimed = true; Sfx("Opening/Magic/shimmer", 0.3f); }
                if (u > 0.2f && u < 0.5f) Say("", "Nina was right. Even the air out here felt different, like another world.");
                else if (line.Length > 0 && speaker.Length == 0 && u >= 0.5f) Say(null, null);
                card = u > 0.55f ? farm : "";
                cardAlpha = Mathf.Clamp01(Mathf.Min((u - 0.55f) * 5f, (1f - u) * 6f + 0.4f));
                if (u >= 1f || skip) break;
                yield return null;
            }
            sparkle = 0f;
            flying = false;
            card = "";
            Say(null, null);
            End();
        }

        bool carParked;
        string meName = "";

        void Feel(OpeningFace.Mood m, float secs = 1.2f) { if (stage != null && stage.face != null) stage.face.Set(m, secs); }

        /// <summary>Set once the opening has played to the end on this device. Until then (the first start on a
        /// new device, the first profile) the opening can't be skipped; afterwards it always can (user rule,
        /// Dec 23, 2026, B586). A second profile on the device can always skip.</summary>
        const string SeenKey = "opening_played_on_device";
        const string DoneKey = "opening_done";      // per profile: this game has had its opening

        // Watching the story again later in a game (from the menu, at any time and place) must not move you to the
        // ranch (user, Dec 24 2026: "watching opening scene should not automatically teleport you to the ranch ...
        // when watched at a random time in the game from a random place"). Only a new game ends there.
        bool rewatch;
        Vector3 backPos; Quaternion backRot;
        float backHour = -1f; int backDay;
        bool carWasSet; Vector3 carPos0; Quaternion carRot0; bool carActive0;

        static bool GameHadOpening()
        {
            if (RanchStore.GetInt(DoneKey, 0) == 1) return true;
            // Saves from before this key: the opening parks the family car and saves that spot.
            var d = FamilyCar.Drive;
            return d != null && !string.IsNullOrEmpty(d.saveKey) && RanchStore.GetInt(d.saveKey + "_set", 0) == 1;
        }

        void RememberPlace()
        {
            rewatch = GameHadOpening();
            if (!rewatch) return;
            var player = FindFirstObjectByType<RanchPlayer>();
            if (player != null) { backPos = player.transform.position; backRot = player.transform.rotation; }
            var clock = RanchClock.Instance;
            if (clock != null) { backHour = clock.hour; backDay = clock.day; }
            var car = FamilyCar.Drive;
            if (car != null) { carWasSet = true; carPos0 = car.transform.position; carRot0 = car.transform.rotation; carActive0 = car.gameObject.activeSelf; }
            Debug.Log($"[Opening] watched again: back to {backPos} at {backHour:0.0} h when it ends");
        }

        void ReturnToPlace()
        {
            var player = FindFirstObjectByType<RanchPlayer>();
            if (player != null && backPos != Vector3.zero) player.transform.SetPositionAndRotation(backPos, backRot);
            var clock = RanchClock.Instance;
            if (clock != null && backHour >= 0f) { clock.hour = backHour; clock.day = backDay; }
            var car = FamilyCar.Drive;
            if (car != null && carWasSet)
            {
                car.transform.SetPositionAndRotation(carPos0, carRot0);
                car.gameObject.SetActive(carActive0);
                FamilyCar.Borrow(false);
            }
        }
        static bool seenBefore;
        static bool CanSkip => seenBefore || ManyProfiles();

        static bool ManyProfiles()
        {
            try { return Profiles.All != null && Profiles.All.Count > 1; }
            catch (System.Exception) { return false; }     // no profile store yet (editor stills)
        }

        void End()
        {
            Running = false;
            QuietGameGui(false);
            PlayerPrefs.SetInt(SeenKey, 1);
            PlayerPrefs.Save();
            MuteWorld(false);
            EndStage();
            if (rewatch) ReturnToPlace();
            // A new game: the family car stays parked by the house (where the drive ends) and drivable.
            else if (FamilyCar.Drive != null)
            {
                FamilyCar.Show(true);
                if (!carParked) FamilyCar.ParkAtHouse();
                FamilyCar.Borrow(false);
                FamilyCar.Drive.SaveParked();
            }
            if (cam != null && camSaved)
            {
                cam.SetParent(camParent, false);
                cam.localPosition = camLocalPos;
                cam.localRotation = camLocalRot;
            }
            RanchStore.SetInt(DoneKey, 1);
            var cb = done;
            done = null;
            Destroy(gameObject);
            cb?.Invoke();
        }

        // ------------------------------------------------------------------ camera and photos

        void SaveCamera()
        {
            var player = FindFirstObjectByType<RanchPlayer>();
            cam = player != null && player.view != null ? player.view : (Camera.main != null ? Camera.main.transform : null);
            if (cam == null) return;
            camera3d = cam.GetComponent<Camera>();
            if (camera3d != null) camFov = camera3d.fieldOfView;
            camParent = cam.parent;
            camLocalPos = cam.localPosition;
            camLocalRot = cam.localRotation;
            camSaved = true;
            photoPos = cam.position;
            photoRot = cam.rotation;
            cam.SetParent(null, true);
        }

        /// <summary>Mom's two photos, taken of the ranch itself: fifteen years ago (everything repaired, a warm
        /// summer evening) and now (as run down as the game starts). Painted panels if anything is missing.</summary>
        IEnumerator FarmPhotos()
        {
            if (camera3d == null) yield break;
            var force = Type.GetType("Ranch.RanchRepairs, Assembly-CSharp")?.GetMethod("ForceLook", new[] { typeof(bool) });
            Vector3 pos = photoPos;
            Quaternion rot = photoRot;
            // Framed on the ranch's own barn and house, so the photos match what the player walks into.
            if (!PhotoPose(out pos, out rot))
            {
                pos = photoPos + photoRot * Vector3.back * 6f + Vector3.up * 1.2f;
                rot = photoRot;
            }
            var sun = RenderSettings.sun;
            Color sunColor = sun != null ? sun.color : Color.white;
            float sunInt = sun != null ? sun.intensity : 1f;
            Debug.Log($"[Opening] farm photos from {pos} looking {rot * Vector3.forward}");
            for (int i = 0; i < 2; i++)
            {
                bool repaired = i == 0;
                IDisposable look = null;
                try { look = force?.Invoke(null, new object[] { repaired }) as IDisposable; }
                catch (Exception e) { Debug.LogWarning("[Opening] repair look failed: " + e.Message); }
                if (sun != null)
                {
                    sun.color = repaired ? new Color(1f, 0.88f, 0.7f) : new Color(0.86f, 0.88f, 0.92f);
                    sun.intensity = sunInt * (repaired ? 1.05f : 0.8f);
                }
                yield return null;     // let the swapped look settle for a frame
                // The memory stream stops drawing ground far from the player, and the player is in the apartment:
                // switch the land around the ranch back on just for the picture, or the photo shows the sea
                // under it, white with the sky in it (B2051). Rendering is immediate, so it goes back the same frame.
                var woken = WakeLand(pos, 400f);
                var rt = Snap(pos, rot);
                Sleep(woken);
                look?.Dispose();
                if (rt != null)
                {
                    renders.Add(rt);
                    if (repaired) farmThen = rt; else farmNow = rt;
                }
            }
            if (sun != null) { sun.color = sunColor; sun.intensity = sunInt; }
        }

        /// <summary>Land pieces switched on for a farm photo: (terrain, whether its whole piece was off).</summary>
        static List<(Terrain t, bool piece)> WakeLand(Vector3 at, float reach)
        {
            var woken = new List<(Terrain, bool)>();
            foreach (var t in FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 o = t.transform.position, size = t.terrainData.size;
                float dx = Mathf.Max(0f, Mathf.Max(o.x - at.x, at.x - (o.x + size.x)));
                float dz = Mathf.Max(0f, Mathf.Max(o.z - at.z, at.z - (o.z + size.z)));
                if (dx * dx + dz * dz > reach * reach) continue;
                if (!t.gameObject.activeSelf) { t.gameObject.SetActive(true); woken.Add((t, true)); }
                else if (!t.enabled) { t.enabled = true; woken.Add((t, false)); }
            }
            if (woken.Count > 0) Debug.Log($"[Opening] farm photo: {woken.Count} land piece(s) drawn for the picture");
            return woken;
        }

        static void Sleep(List<(Terrain t, bool piece)> woken)
        {
            foreach (var (t, piece) in woken)
            {
                if (t == null) continue;
                if (piece) t.gameObject.SetActive(false); else t.enabled = false;
            }
        }

        /// <summary>Where Mom stood for the farm photos: out in the yard on the player's side, the barn and the
        /// house both in frame, at eye height. False if the ranch has no barn or house.</summary>
        public static bool PhotoPose(out Vector3 pos, out Quaternion rot)
        {
            pos = Vector3.zero; rot = Quaternion.identity;
            var barn = FindFirstObjectByType<RanchBarn>();
            var house = FindFirstObjectByType<RanchHouse>();
            if (barn == null || house == null) return false;
            Bounds bb = Footprint(barn.transform), hb = Footprint(house.transform);
            Vector3 mid = (bb.center + hb.center) * 0.5f;
            Vector3 span = hb.center - bb.center; span.y = 0f;
            Vector3 side = Vector3.Cross(Vector3.up, span.normalized);
            // Stand at the front of the yard, on the side the drive comes in. (It used the player's side, which
            // is any side at all when the story is watched again from somewhere else in the world.)
            OpeningDrive.Pose(OpeningDrive.Length, null, out var driveEnd, out _, out _);
            Vector3 toFront = driveEnd - mid; toFront.y = 0f;
            if (toFront.sqrMagnitude > 1f && Vector3.Dot(side, toFront) < 0f) side = -side;
            float width = span.magnitude + Mathf.Max(bb.extents.x, bb.extents.z) + Mathf.Max(hb.extents.x, hb.extents.z);
            float dist = Mathf.Clamp(width * 0.5f / Mathf.Tan(29f * Mathf.Deg2Rad) + 4f, 18f, 70f);
            pos = mid + side * dist;
            // The ground under the ranch itself (Terrain.activeTerrain is whichever world tile loaded last, which
            // put the camera under a hill or among the trees: the "pictures of trees", Dec 24 2026).
            float ground = OpeningDrive.Ground(pos);
            pos.y = ground + 1.65f;
            Vector3 look = mid; look.y = OpeningDrive.Ground(mid) + Mathf.Min(bb.size.y, hb.size.y) * 0.45f;
            // Nothing between the camera and the buildings: step in toward them past any tree or fence in the way.
            for (int k = 0; k < 8; k++)
            {
                Vector3 to = look - pos;
                if (!Physics.Raycast(pos, to.normalized, out var block, to.magnitude, ~0, QueryTriggerInteraction.Ignore)) break;
                if (block.transform.IsChildOf(barn.transform) || block.transform.IsChildOf(house.transform)) break;
                if (block.collider is TerrainCollider) { pos.y += 1.5f; continue; }
                if (Vector3.Distance(pos, mid) < 14f) break;
                pos = Vector3.MoveTowards(pos, new Vector3(mid.x, pos.y, mid.z), Mathf.Max(2f, Vector3.Distance(pos, block.point) + 1.5f));
                pos.y = OpeningDrive.Ground(pos) + 1.65f;
            }
            rot = Quaternion.LookRotation(look - pos, Vector3.up);
            return true;
        }

        static Bounds Footprint(Transform t)
        {
            bool any = false;
            Bounds b = new Bounds(t.position, Vector3.one * 8f);
            foreach (var r in t.GetComponentsInChildren<Renderer>())
            {
                if (!r.enabled || !r.gameObject.activeInHierarchy) continue;
                if (r.bounds.size.magnitude > 120f) continue;            // a far-off piece (pasture, lane) would widen the view to the woods
                if (!any) { b = r.bounds; any = true; } else b.Encapsulate(r.bounds);
            }
            return b;
        }

        /// <summary>Crash marker for the saves thread's Saves.Breadcrumb (by reflection, so this builds without it).</summary>
        static void Crumb(string step)
        {
            try { Type.GetType("Saves.Breadcrumb, Assembly-CSharp")?.GetMethod("Mark", new[] { typeof(string) })?.Invoke(null, new object[] { step }); }
            catch (Exception) { }
        }

        /// <summary>Free memory (MB) a 3 GB device needs before the 3D apartment loads: the room, its pictures and the live
        /// farm photos (an estimated 60 to 120 MB) and still clear of RanchMemory's 240 MB step.</summary>
        const int RoomFor3D = 360;
        const string TryingKey = "opening_3d_loading";      // the build whose 3D room is loading; left behind if the app closes
        /// <summary>Which opening played last and why, for the Memory page.</summary>
        public const string ModeKey = "opening_mode";

        static void ClearTrying()
        {
            if (!PlayerPrefs.HasKey(TryingKey)) return;
            PlayerPrefs.DeleteKey(TryingKey);
            PlayerPrefs.Save();
        }

        static bool VeryLowMemory => SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3500;

        static bool LowMemory =>
            SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 4096 ||
            SystemInfo.deviceModel != null && SystemInfo.deviceModel.StartsWith("iPad");

        RenderTexture Snap(Vector3 pos, Quaternion rot)
        {
            var go = new GameObject("Photo camera");
            try
            {
                var c = go.AddComponent<Camera>();
                c.CopyFrom(camera3d);
                c.enabled = false;
                c.transform.SetPositionAndRotation(pos, rot);
                c.fieldOfView = 46f;
                var data = c.GetUniversalAdditionalCameraData();
                data.renderPostProcessing = true;
                // Small and cheap: the photos are thumbnails and one full-screen view. Smaller still on devices
                // with 4 GB or less (the iPads that were closing the app).
                bool low = LowMemory;
                data.antialiasing = low ? AntialiasingMode.None : AntialiasingMode.FastApproximateAntialiasing;
                int pw = low ? 640 : 1024, ph = low ? 480 : 768;
                var rt = new RenderTexture(pw, ph, 16, RenderTextureFormat.ARGB32) { name = "Farm photo" };
                rt.Create();
                c.farClipPlane = Mathf.Max(c.farClipPlane, 600f);
                var request = new RenderPipeline.StandardRequest { destination = rt };
                if (RenderPipeline.SupportsRenderRequest(c, request)) RenderPipeline.SubmitRenderRequest(c, request);
                else { c.targetTexture = rt; c.Render(); c.targetTexture = null; }
                return rt;
            }
            catch (Exception e) { Debug.LogWarning("[Opening] farm photo failed: " + e.Message); return null; }
            finally { Destroy(go); }
        }

        // ------------------------------------------------------------------ steps

        void ShowPanel(Texture2D tex, float from, float to, Vector2 focus, float secs)
        {
            panel = tex;
            panelFrom = from;
            panelTo = to;
            panelFocus = focus;
            panelSecs = secs;
            panelStart = Time.unscaledTime;
        }

        void SetPhone(Phone p)
        {
            phone = p;
            phoneSince = Time.unscaledTime;
        }

        // What is said shows in the game's speech bubble: two lines at a time, a tap (or time) for the next (B691).
        readonly HorseChapter.UiLook.SpeechBubble bubble = new HorseChapter.UiLook.SpeechBubble { LineLimit = 0 };

        void Say(string speakerName, string text)
        {
            speaker = speakerName ?? "";
            line = text ?? "";
            lineSince = Time.unscaledTime;
            tapped = false;
            bubble.Say(line);
        }

        IEnumerator Say(string speakerName, string text, float secs)
        {
            if (skip) yield break;
            Say(speakerName, text);
            yield return null;                          // one frame drawn, so the bubble has split its pages
            float per = secs + 0.6f;                    // the whole statement shows at once: its full reading time
            float until = Time.unscaledTime + per + text.Length * 0.012f;
            while (!skip)
            {
                bool next = (tapped && Time.unscaledTime - lineSince > 0.5f) || Time.unscaledTime >= until;
                tapped = false;
                if (next)
                {
                    if (!bubble.Next()) break;
                    lineSince = Time.unscaledTime;
                    until = Time.unscaledTime + per + text.Length * 0.012f * 0.5f;
                }
                yield return null;
            }
            tapped = false;
        }

        IEnumerator Wait(float secs)
        {
            float until = Time.unscaledTime + secs;
            while (!skip && Time.unscaledTime < until) yield return null;
        }

        IEnumerator Fade(float to, float secs)
        {
            float from = black, t0 = Time.unscaledTime;
            while (true)
            {
                float u = secs > 0f ? Mathf.Clamp01((Time.unscaledTime - t0) / secs) : 1f;
                black = Mathf.Lerp(from, to, u);
                if (u >= 1f) break;
                yield return null;
            }
        }

        IEnumerator Card(string text, float secs)
        {
            card = text;
            float t0 = Time.unscaledTime;
            tapped = false;
            while (!skip)
            {
                float u = Time.unscaledTime - t0;
                cardAlpha = Mathf.Clamp01(Mathf.Min(u / 0.8f, (secs - u) / 0.8f));
                if (u >= secs || (tapped && u > 0.8f)) break;
                tapped = false;
                yield return null;
            }
            card = "";
            tapped = false;
        }

        void Buzz()
        {
            buzz = 1f;
            Sfx("Opening/Phone/vibrate", 0.45f);
#if UNITY_IOS || UNITY_ANDROID
            Handheld.Vibrate();
#endif
        }

        static string StarterHorseName()
        {
            // The one starter horse named in the character creator (Creator.PlayerLook.StarterName), read by
            // name so the opening does not depend on the creator being present.
            try
            {
                var look = Type.GetType("Creator.PlayerLook, Assembly-CSharp");
                var f = look?.GetField("StarterName", System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static);
                var pr = f == null ? look?.GetProperty("StarterName", System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static) : null;
                string n = f != null ? f.GetValue(null) as string : pr?.GetValue(null) as string;
                if (!string.IsNullOrEmpty(n)) return n;
            }
            catch (Exception) { }
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.InstanceID))
                if (h != null && !h.wild && h.Needs != null && !string.IsNullOrEmpty(h.Needs.displayName)) return h.Needs.displayName;
            return null;
        }

        // ------------------------------------------------------------------ the drive in

        const float ArriveStop = 14.0f;   // where the engine stops in Opening/Car/arrive

        OpeningCar SpawnCar()
        {
            if (!camSaved) SaveCamera();
            if (cam == null) return null;
            if (FamilyCar.Car != null)
            {
                // The car that stays at the ranch afterwards.
                FamilyCar.Show(true);
                FamilyCar.Borrow(true);
                return FamilyCar.Car;
            }
            var src = Resources.Load<GameObject>(OpeningCar.ResourcePath);
            if (src == null) return null;
            var go = Instantiate(src);
            go.name = "Opening car";
            var car = go.GetComponent<OpeningCar>();
            return car != null ? car : go.AddComponent<OpeningCar>();
        }

        /// <summary>Two weeks later: the camera sweeps in high over the land, the air shimmering, and comes down
        /// behind the family car on the lane from the town road. It follows the car round the bend onto the ranch
        /// drive, then watches from the yard as it comes up to the house and stops; the farm's name comes up,
        /// a car door shuts, and play starts at the player's place on the drive.</summary>
        IEnumerator FlyAndDrive(string farm, OpeningCar car)
        {
            float L = OpeningDrive.Length, D = OpeningDrive.Duration(), cutAt = OpeningDrive.BendAt - 9f;
            float s = 0f;
            OpeningDrive.Pose(0f, car, out var carPos, out var carRot, out float steer);
            car.transform.SetPositionAndRotation(carPos, carRot);
            OpeningDrive.Chase(carPos, carRot, out var chase0, out var chaseRot0);
            Vector3 fwd = chaseRot0 * Vector3.forward; fwd.y = 0f; fwd.Normalize();
            Vector3 side = Vector3.Cross(Vector3.up, fwd);
            var p0 = chase0 - fwd * 380f - side * 150f; p0.y = GroundAt(p0) + 180f;
            var p1 = chase0 - fwd * 150f - side * 30f;  p1.y = Mathf.Max(GroundAt(p1), chase0.y) + 60f;
            var p2 = chase0 - fwd * 24f + Vector3.up * 4f;
            cam.SetPositionAndRotation(p0, Quaternion.LookRotation(carPos - p0));
            if (camera3d != null) camera3d.fieldOfView = 52f;

            var carSrc = gameObject.AddComponent<AudioSource>();
            carSrc.playOnAwake = false; carSrc.spatialBlend = 0f;
            var arrive = SoundBank.Pick("Opening/Car/arrive");
            const float fly = 9f, driveAt = 7f;
            // Line the recording's stop up with the car's: start it late, or part way in.
            float soundAt = driveAt + Mathf.Max(0f, D - ArriveStop);
            bool soundOn = false, chimed = false, yard = false, doorShut = false;
            float t0 = Time.unscaledTime, stoppedAt = -1f;
            float carV = 0f, carAcc = 0f;                                  // the car's speed last frame and eased acceleration, for its lean
            Vector3 yardPos = OpeningDrive.YardCamera();
            flying = true;
            StartCoroutine(Fade(0f, 1.8f));
            while (true)
            {
                float t = Time.unscaledTime - t0, dt = Time.unscaledDeltaTime;
                if (t >= driveAt && s < L)
                {
                    float ds = Mathf.Min(L - s, OpeningDrive.Speed(s) * dt);
                    s += ds;
                    OpeningDrive.Pose(s, car, out carPos, out var poseRot, out steer);
                    // Parking: the wheels straighten and the body settles smoothly over the last metres, with no
                    // twitch from the ground under each wheel or the end of the path (user, Dec 24 2026).
                    float leftM = L - s;
                    steer *= Mathf.Clamp01(leftM / 4f);
                    carRot = leftM < 12f ? Quaternion.Slerp(carRot, poseRot, 1f - Mathf.Exp(-dt * Mathf.Lerp(2f, 12f, leftM / 12f))) : poseRot;
                    car.transform.SetPositionAndRotation(carPos, carRot);
                    car.Roll(ds, steer);
                    if (s >= L - 0.001f && stoppedAt < 0f) stoppedAt = t;
                }
                {
                    // Lean on the springs: dip under braking, roll in the bend, rock to rest after the stop.
                    float v = t >= driveAt && s < L && dt > 1e-4f ? OpeningDrive.Speed(s) : 0f;
                    float accNow = dt > 1e-4f ? Mathf.Clamp((v - carV) / dt, -3f, 3f) : 0f;
                    carAcc = Mathf.Lerp(carAcc, accNow, 1f - Mathf.Exp(-dt * 6f));        // eased, so the stop is a soft settle, not a kick
                    float acc = carAcc;
                    float lat = v * v * (steer / 1.6f) * Mathf.Deg2Rad / 2.5f;   // steer is 1.6 x the heading change over 2.5 m
                    car.Lean(acc, lat, dt);
                    carV = v;
                }
                if (!soundOn && arrive != null && t >= soundAt)
                {
                    soundOn = true;
                    carSrc.clip = arrive;
                    carSrc.volume = 0.8f * AmbientVol;
                    carSrc.time = Mathf.Clamp(ArriveStop - D, 0f, arrive.length - 0.1f);
                    carSrc.Play();
                }
                OpeningDrive.Chase(carPos, carRot, out var cp, out var cr);
                if (t < fly)
                {
                    float u = t / fly, e = u * u * (3f - 2f * u);
                    Vector3 pos = Bezier(new[] { p0, p1, p2, cp }, e);
                    if (u < 0.9f) pos.y = Mathf.Max(pos.y, GroundAt(pos) + 4f);
                    var look = Quaternion.LookRotation((carPos + Vector3.up - pos).normalized);
                    cam.SetPositionAndRotation(pos, Quaternion.Slerp(look, cr, Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.55f, 1f, u))));
                    // The shimmer: motes of light drift past as the land opens up, then settle.
                    sparkle = Mathf.Clamp01(Mathf.Min((u - 0.1f) * 4f, (1.15f - u) * 2.5f));
                    if (!chimed && u > 0.14f) { chimed = true; Sfx("Opening/Magic/shimmer", 0.3f); }
                }
                else
                {
                    flying = false;
                    MuteWorld(false);       // down at the ranch: its own sounds again
                    sparkle = Mathf.MoveTowards(sparkle, 0f, dt * 0.6f);
                    if (!yard && s >= cutAt)
                    {
                        yard = true;
                        cam.SetPositionAndRotation(yardPos, Quaternion.LookRotation(carPos + Vector3.up * 0.9f - yardPos));
                    }
                    if (yard)
                    {
                        var want = Quaternion.LookRotation(carPos + Vector3.up * 0.9f - yardPos);
                        cam.rotation = Quaternion.Slerp(cam.rotation, want, 1f - Mathf.Exp(-dt * 3f));
                    }
                    else cam.SetPositionAndRotation(cp, cr);
                }
                if (t > 2f && t < 7.5f) Say("", "Nina was right. Even the air out here felt different, like another world.");
                else if (line.Length > 0 && speaker.Length == 0) Say(null, null);
                // The farm's name as the car comes up the drive.
                if (s > L - 16f)
                {
                    card = farm;
                    float since = stoppedAt < 0f ? 0f : t - stoppedAt;
                    cardAlpha = Mathf.Clamp01(Mathf.Min((s - (L - 16f)) / 6f, (3.4f - since) / 0.8f));
                }
                if (stoppedAt >= 0f && !doorShut && t - stoppedAt > 1.1f) { doorShut = true; Sfx("Opening/Car/door", 0.7f); }
                if ((stoppedAt >= 0f && t - stoppedAt > 3.4f) || skip || t > 60f) break;
                yield return null;
            }
            sparkle = 0f;
            card = "";
            Say(null, null);
            flying = true;
            endingAt = Time.unscaledTime;
            // You step out: the view comes down from the yard to your own eyes by the driver's door, with no fade
            // (B589). Skipped, or with no player to stand there, it fades as before.
            bool stepped = !skip && !rewatch && stoppedAt >= 0f && StepOut(car);
            if (stepped) yield return GlideToEyes(2.4f, car.transform.position + Vector3.up * 0.9f);
            else yield return Fade(1f, 0.8f);
            if (carSrc != null) { carSrc.Stop(); Destroy(carSrc); }
            if (car != FamilyCar.Car) Destroy(car.gameObject);
            else carParked = !rewatch;  // a new game: it stays where it stopped, by the house
            if (camera3d != null) camera3d.fieldOfView = camFov;
            if (!stepped) OpeningFade.FromBlack(1.2f);
            End();
        }

        /// <summary>Puts the player on foot beside the driver's door, looking past the car's nose toward the
        /// house, as if they had just got out and shut the door.</summary>
        bool StepOut(OpeningCar car)
        {
            var player = FindFirstObjectByType<RanchPlayer>();
            if (player == null || car == null || !camSaved || camParent != player.transform) return false;
            StepOutPose(car.transform, out var feet, out var facing);
            player.transform.SetPositionAndRotation(feet, facing);
            return true;
        }

        /// <summary>Where the player stands after getting out (beside the driver's door) and which way they face.
        /// Also used by the CI stills (opening-drive-stepout*.png).</summary>
        public static void StepOutPose(Transform car, out Vector3 feet, out Quaternion facing)
        {
            Vector3 local = FamilyCar.Drive != null ? FamilyCar.Drive.driverDoor : new Vector3(-1.45f, 0f, 0.25f);
            feet = car.TransformPoint(local);
            feet.y = OpeningDrive.Ground(feet) + 0.05f;
            facing = Quaternion.Euler(0f, car.eulerAngles.y - 16f, 0f);   // the car's nose at the edge of view, the house ahead
        }

        /// <summary>Carries the camera from where it is to the player's own view (the place End puts it back),
        /// up over the car's roof rather than through it.</summary>
        IEnumerator GlideToEyes(float secs, Vector3 carAt)
        {
            Vector3 a = cam.position;
            Quaternion ra = cam.rotation;
            Vector3 b = camParent.TransformPoint(camLocalPos);
            Quaternion rb = camParent.rotation * camLocalRot;
            Vector3 mid = (a + b) * 0.5f;
            mid.y = Mathf.Max(a.y, b.y, OpeningDrive.Ground(mid) + 2.6f);
            float fov0 = camera3d != null ? camera3d.fieldOfView : camFov;
            for (float t = 0f; t < secs; t += Time.unscaledDeltaTime)
            {
                float u = Mathf.SmoothStep(0f, 1f, t / secs);
                // Keep the car in view while coming down over it, then turn to where you will look.
                Vector3 pos = (1f - u) * (1f - u) * a + 2f * (1f - u) * u * mid + u * u * b;    // (Bezier() wants four points; three threw and froze the ending)
                Vector3 toCar = carAt - pos;
                Quaternion onCar = toCar.sqrMagnitude > 1f ? Quaternion.LookRotation(toCar) : rb;
                Quaternion look = Quaternion.Slerp(Quaternion.Slerp(ra, onCar, Mathf.Clamp01(u * 2.5f)), rb, Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.45f, 1f, u)));
                cam.SetPositionAndRotation(pos, look);
                if (camera3d != null) camera3d.fieldOfView = Mathf.Lerp(fov0, camFov, u);
                yield return null;
            }
            cam.SetPositionAndRotation(b, rb);
        }

        // ------------------------------------------------------------------ flight

        void BeginFlight(out Vector3[] path, out Quaternion endRot, out Vector3 lookAt)
        {
            path = null;
            endRot = Quaternion.identity;
            lookAt = Vector3.zero;
            if (!camSaved) SaveCamera();
            if (cam == null) return;
            var player = FindFirstObjectByType<RanchPlayer>();

            // End where the player's eyes will be once play starts, looking the way the saved view looked.
            Vector3 end = player != null ? player.transform.position + Vector3.up * player.eyeHeight : photoPos;
            endRot = camParent != null ? camParent.rotation * camLocalRot : photoRot;
            Vector3 fwd = endRot * Vector3.forward;
            fwd.y = 0f;
            fwd = fwd.sqrMagnitude > 0.01f ? fwd.normalized : Vector3.forward;
            Vector3 side = Vector3.Cross(Vector3.up, fwd);

            // A wide sweep from high behind and to one side, down over the fields to the player's shoulder.
            var p0 = end - fwd * 420f + side * 160f; p0.y = GroundAt(p0) + 190f;
            var p1 = end - fwd * 170f + side * 40f;  p1.y = Mathf.Max(GroundAt(p1), end.y) + 70f;
            var p2 = end - fwd * 14f;                p2.y = Mathf.Max(GroundAt(p2) + 3f, end.y + 2.5f);
            path = new[] { p0, p1, p2, end };
            lookAt = end + fwd * 40f;
            cam.SetPositionAndRotation(p0, Quaternion.LookRotation(lookAt - p0));
        }

        static Vector3 Bezier(Vector3[] p, float t)
        {
            float u = 1f - t;
            return u * u * u * p[0] + 3f * u * u * t * p[1] + 3f * u * t * t * p[2] + t * t * t * p[3];
        }

        static float GroundAt(Vector3 p)
        {
            if (Physics.Raycast(new Vector3(p.x, p.y + 1500f, p.z), Vector3.down, out RaycastHit hit, 4000f, ~0, QueryTriggerInteraction.Ignore))
                return hit.point.y;
            return p.y - 50f;
        }

        // ------------------------------------------------------------------ drawing

        void Styles()
        {
            float h = GameScreen.height;
            if (sub == null)
            {
                sub = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.UpperCenter, wordWrap = true };
                who = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.LowerCenter, fontStyle = FontStyle.Bold };
                big = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, wordWrap = true, fontStyle = FontStyle.Bold };
                small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                btn = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                phoneText = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, wordWrap = true };
                phoneTitle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                phoneSmall = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            }
            sub.fontSize = Mathf.Max(15, (int)(h / 24f));
            who.fontSize = Mathf.Max(13, (int)(h / 32f));
            big.fontSize = Mathf.Max(22, (int)(h / 14f));
            small.fontSize = Mathf.Max(12, (int)(h / 36f));
            btn.fontSize = Mathf.Max(14, (int)(h / 28f));
        }

        /// <summary>Text on the phone scales with the phone's screen, wherever it is drawn.</summary>
        void PhoneStyles(Rect s)
        {
            phoneText.fontSize = Mathf.Max(10, (int)(s.height / 24f));
            phoneTitle.fontSize = Mathf.Max(13, (int)(s.height / 13f));
            phoneSmall.fontSize = Mathf.Max(10, (int)(s.height / 28f));
        }

        static System.Reflection.MethodInfo storyDraws;
        static bool storyDrawsLooked;
        /// <summary>Tells RanchHud (by name, so this builds without it) that the labels and buttons drawn now are
        /// the story's own: while the story runs RanchHud hides everything else.</summary>
        static void StoryDraws(bool on)
        {
            if (!storyDrawsLooked)
            {
                storyDrawsLooked = true;
                storyDraws = typeof(RanchHud).GetMethod("StoryDraws", new[] { typeof(bool) });
            }
            try { storyDraws?.Invoke(null, new object[] { on }); } catch (Exception) { }
        }

        void OnGUI()
        {
            StoryDraws(true);
            try { DrawGUI(); }
            catch (System.Exception e) when (!(e is ExitGUIException))
            {
                if (!guiFailed) { guiFailed = true; Debug.LogError("[Opening] screen drawing failed: " + e); }
                throw;
            }
            finally { StoryDraws(false); }
        }

        Transform headBone;
        bool guiFailed, faceFailed;

        /// <summary>Where her head is on screen (GUI pixels), or nothing when it is out of view.</summary>
        Rect FaceRect()
        {
            if (faceFailed || stage == null || stage.rider == null || camera3d == null || fullPhoto != null) return Rect.zero;
            try { return FaceRectNow(); }
            catch (System.Exception e) { faceFailed = true; Debug.LogWarning("[Opening] face area: " + e); return Rect.zero; }
        }

        Rect FaceRectNow()
        {
            if (headBone == null)
            {
                var an = stage.rider.GetComponentInChildren<Animator>();
                headBone = an != null && an.isHuman ? an.GetBoneTransform(HumanBodyBones.Head) : null;
                if (headBone == null) return Rect.zero;
            }
            Vector3 c = headBone.position + Vector3.up * 0.08f;
            Vector3 sp = camera3d.WorldToScreenPoint(c);
            if (sp.z < 0.1f) return Rect.zero;
            float r = Mathf.Abs(camera3d.WorldToScreenPoint(c + camera3d.transform.up * 0.17f).y - sp.y);
            return new Rect(sp.x - r, GameScreen.height - sp.y - r, r * 2f, r * 2f);
        }

        void DrawGUI()
        {
            Styles();
            GUI.depth = -20;
            float W = GameScreen.width, H = GameScreen.height;
            var all = new Rect(0, 0, W, H);

            if (panel != null)
            {
                float u = Mathf.Clamp01((Time.unscaledTime - panelStart) / Mathf.Max(1f, panelSecs));
                float z = Mathf.Lerp(panelFrom, panelTo, u * u * (3f - 2f * u));
                DrawCover(all, panel, z, panelFocus);
                if (panelDim > 0f) Fill(all, new Color(0f, 0f, 0f, panelDim));
            }

            Rect phoneRect = DrawPhone();

            // (The drifting light motes read as "bubbles" on screen, so they are no longer drawn.)

            if (fullPhoto != null)
            {
                Fill(all, Color.black);
                DrawContain(new Rect(W * 0.04f, H * 0.04f, W * 0.92f, H * 0.82f), fullPhoto);
                Shadowed(new Rect(0, H * 0.87f, W, H * 0.08f), fullCaption, sub);
                if (Event.current.type == EventType.MouseDown) { fullPhoto = null; Event.current.Use(); }
            }

            if (black > 0.001f) Fill(all, new Color(0f, 0f, 0f, black));

            if (card.Length > 0 && cardAlpha > 0.01f)
            {
                GUI.color = new Color(1f, 1f, 1f, cardAlpha);
                var cardRect = new Rect(W * 0.1f, H * 0.3f, W * 0.8f, H * 0.4f);
                int bigSize = big.fontSize;
                FitWords(big, card, cardRect);
                Shadowed(cardRect, card, big);
                big.fontSize = bigSize;
                GUI.color = Color.white;
            }

            if (line.Length > 0 && fullPhoto == null)
            {
                // The whole statement in one bubble sized to it, along the top or bottom edge, whichever keeps
                // off the phone and her face (user, Dec 24 2026).
                int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
                bubble.DockToEdge = true;
                bubble.TopInset = !flying && CanSkip ? Mathf.Max(30f, H * 0.07f) * 1.5f : 0f;      // under the Skip button
                bubble.KeepClear.Clear();
                if (phoneRect.width > 4f) bubble.KeepClear.Add(phoneRect);
                Rect face = FaceRect();
                if (face.width > 4f) bubble.KeepClear.Add(face);
                if (bubble.Draw(speaker, null, u)) tapped = true;
            }

            if (!flying && CanSkip)
            {
                float sh = Mathf.Max(30f, H * 0.07f);
                Rect safe = GameScreen.safeArea;
                var sr = new Rect(safe.xMax - sh * 3.2f, Mathf.Max(H - safe.yMax, sh * 0.4f), sh * 2.8f, sh);
                GUI.color = new Color(1f, 1f, 1f, 0.75f);
                if (Ranch.RanchHud.Button(sr, "Skip", btn)) skip = true;
                GUI.color = Color.white;
            }

            if (Event.current.type == EventType.MouseDown) tapped = true;
            if (PcPlay.PcInput.Advance()) { if (fullPhoto != null) fullPhoto = null; else tapped = true; }      // Space or Enter on a PC (B1701)
        }

        /// <summary>Soft motes of light drifting up across the view (no particle module in this project).</summary>
        void DrawSparkles(Rect all, float amount)
        {
            float t = Time.unscaledTime;
            for (int i = 0; i < 36; i++)
            {
                float seed = i * 12.9898f;
                float x = Mathf.Repeat(Mathf.Sin(seed) * 43758.55f, 1f);
                float speed = 0.02f + 0.03f * Mathf.Repeat(seed * 0.37f, 1f);
                float y = 1f - Mathf.Repeat(t * speed + Mathf.Repeat(seed * 0.71f, 1f), 1f);
                x += Mathf.Sin(t * 0.6f + i) * 0.015f;
                float size = all.height * (0.006f + 0.012f * Mathf.Repeat(seed * 0.13f, 1f));
                float tw = 0.5f + 0.5f * Mathf.Sin(t * (1.5f + (i % 5) * 0.4f) + i);
                var c = Color.Lerp(new Color(1f, 0.92f, 0.62f), new Color(0.75f, 0.9f, 1f), (i % 3) * 0.5f);
                c.a = amount * (0.25f + 0.55f * tw);
                Disc(new Rect(all.width * x - size * 2f, all.height * y - size * 2f, size * 4f, size * 4f), new Color(c.r, c.g, c.b, c.a * 0.25f));
                Disc(new Rect(all.width * x - size * 0.5f, all.height * y - size * 0.5f, size, size), c);
            }
        }

        /// <summary>Draws the phone's screen: onto the 3D phone where it faces the camera, else as a phone held
        /// up on screen (painted panels, or when the 3D phone is out of view). Returns the screen rect.</summary>
        Rect DrawPhone()
        {
            if (phone == Phone.None) return Rect.zero;
            float W = GameScreen.width, H = GameScreen.height;
            if (stage != null)
            {
                Rect s3 = stage.ScreenRect();
                if (stage.ui != null)
                {
                    // The picture is real geometry on the 3D phone (OpeningPhoneUI); here only the taps on it.
                    if (Event.current.type == EventType.MouseDown && camera3d != null && fullPhoto == null)
                    {
                        var mp = Event.current.mousePosition;
                        string hit = stage.ui.Hit(camera3d, new Vector2(mp.x, H - mp.y));
                        if (hit != null && hit != "screen" && PhoneTap(hit)) Event.current.Use();
                    }
                    if (s3.width > 4f && s3.height > 4f) return s3;
                }
                else if (s3.width > 4f && s3.height > 4f)
                {
                    PhoneStyles(s3);
                    PhoneContent(s3, false);
                    return s3;
                }
                // Out of view or edge-on (the face shot): nothing to read, and nothing to tap unless it rings.
                if (phone != Phone.Ringing && !replyShown) return Rect.zero;
            }
            float rise = Mathf.SmoothStep(0f, 1f, Mathf.Clamp01((Time.unscaledTime - phoneSince) / 0.45f));
            if (phone == Phone.Video)
            {
                float pw = Mathf.Min(W * 0.72f, H * 0.62f * 740f / 360f), ph = pw * 360f / 740f;
                var pr = new Rect((W - pw) * 0.5f, H * 0.36f - ph * 0.5f + (1f - rise) * H * 0.3f, pw, ph);
                var screen = Inset(pr, pr.height * 0.06f);
                PhoneStyles(new Rect(0, 0, screen.width, screen.width));
                PhoneContent(screen, true);
                GUI.DrawTexture(pr, phoneLandscape);
                return pr;
            }
            float h = H * 0.86f, w = h * 360f / 740f;
            var r = new Rect(W * 0.32f - w * 0.5f, H * 0.04f + (1f - rise) * H, w, h);
            var s = Inset(r, r.width * 0.06f);
            PhoneStyles(s);
            PhoneContent(s, false);
            GUI.DrawTexture(r, phonePortrait);
            return r;
        }

        /// <summary>The phone's screen contents in rect s (portrait unless landscape).</summary>
        void PhoneContent(Rect s, bool landscape)
        {
            Fill(s, new Color(0.07f, 0.08f, 0.1f, GUI.color.a));
            if (phone == Phone.Video)
            {
                float t = Time.unscaledTime - phoneSince;
                // An old home video: a slow handheld drift over the frame.
                DrawCover(s, lesson, 1.08f + t * 0.004f, new Vector2(0.55f + Mathf.Sin(t * 0.15f) * 0.05f, 0.45f + Mathf.Sin(t * 0.21f) * 0.02f));
                var bar = new Rect(s.x + s.width * 0.06f, s.yMax - s.height * (landscape ? 0.1f : 0.06f), s.width * 0.88f, Mathf.Max(2f, s.height * 0.008f));
                Fill(bar, new Color(1f, 1f, 1f, 0.35f));
                float played = Mathf.Repeat((12f + t) / 68f, 1f);
                Fill(new Rect(bar.x, bar.y, bar.width * played, bar.height), new Color(0.95f, 0.45f, 0.6f, 0.95f));
                int sec = 12 + (int)t;
                Ranch.RanchHud.Label(new Rect(bar.x, bar.y - s.height * 0.06f, s.width * 0.5f, s.height * 0.05f),
                    string.Format("{0}:{1:00} / 1:08", sec / 60 % 2, sec % 60), phoneText);
                Ranch.RanchHud.Label(new Rect(s.x, s.y + s.height * 0.03f, s.width, s.height * 0.05f), "Nina's farm, summer", phoneSmall);
                return;
            }
            if (phone == Phone.Ringing || phone == Phone.Call)
            {
                // Blurred-looking wallpaper: the farm photo, darkened.
                DrawCover(s, farmThen, 1.4f, new Vector2(0.6f, 0.5f));
                Fill(s, new Color(0.04f, 0.05f, 0.07f, 0.72f));
                Ranch.RanchHud.Label(new Rect(s.x, s.y + s.height * 0.12f, s.width, s.height * 0.08f), "Mom", phoneTitle);
                string status = phone == Phone.Ringing ? "mobile · calling…" : CallClock();
                Ranch.RanchHud.Label(new Rect(s.x, s.y + s.height * 0.2f, s.width, s.height * 0.05f), status, phoneSmall);
                if (phone == Phone.Ringing)
                {
                    float pulse = 1f + 0.06f * Mathf.Sin(Time.unscaledTime * 7f);
                    float d = s.width * 0.26f;
                    var dec = new Rect(s.x + s.width * 0.2f - d * 0.5f, s.y + s.height * 0.74f, d, d);
                    var acc = new Rect(s.x + s.width * 0.8f - d * 0.5f, s.y + s.height * 0.74f, d, d);
                    var accP = Scale(acc, pulse);
                    Disc(dec, new Color(0.9f, 0.25f, 0.22f));
                    Disc(accP, new Color(0.25f, 0.78f, 0.36f));
                    Ranch.RanchHud.Label(new Rect(dec.x - d * 0.3f, dec.yMax, d * 1.6f, d * 0.4f), "Decline", phoneSmall);
                    Ranch.RanchHud.Label(new Rect(acc.x - d * 0.3f, acc.yMax, d * 1.6f, d * 0.4f), "Accept", phoneSmall);
                    // Generous tap targets: the 3D phone can be small on a phone's screen.
                    if (Ranch.RanchHud.Button(Scale(dec, 1.6f), GUIContent.none, GUIStyle.none)) Decline();
                    if (Ranch.RanchHud.Button(Scale(accP, 1.6f), GUIContent.none, GUIStyle.none)) answered = true;
                }
                else
                {
                    float d = s.width * 0.22f;
                    var end = new Rect(s.x + s.width * 0.5f - d * 0.5f, s.y + s.height * 0.78f, d, d);
                    Disc(end, new Color(0.9f, 0.25f, 0.22f, 0.5f));
                }
            }
            else if (phone == Phone.Messages)
            {
                Ranch.RanchHud.Label(new Rect(s.x, s.y + s.height * 0.04f, s.width, s.height * 0.06f), "Mom", phoneTitle);
                var bubble = new Rect(s.x + s.width * 0.06f, s.y + s.height * 0.12f, s.width * 0.84f, s.height * 0.12f);
                Fill(bubble, new Color(0.22f, 0.23f, 0.26f, 1f));
                Ranch.RanchHud.Label(Inset(bubble, s.width * 0.03f), "Here's the farm. Then, and now.", phoneText);

                float tw = s.width * 0.84f, th = tw * 0.62f;
                var t1 = new Rect(s.x + s.width * 0.06f, bubble.yMax + s.height * 0.02f, tw, th);
                var t2 = new Rect(t1.x, t1.yMax + s.height * 0.025f, tw, th);
                DrawCover(t1, farmThen, 1f, new Vector2(0.5f, 0.5f));
                DrawCover(t2, farmNow, 1f, new Vector2(0.5f, 0.5f));
                Fill(new Rect(t1.x, t1.yMax - s.height * 0.045f, tw, s.height * 0.045f), new Color(0f, 0f, 0f, 0.45f));
                Fill(new Rect(t2.x, t2.yMax - s.height * 0.045f, tw, s.height * 0.045f), new Color(0f, 0f, 0f, 0.45f));
                Ranch.RanchHud.Label(new Rect(t1.x + 4f, t1.yMax - s.height * 0.045f, tw, s.height * 0.045f), "Then · the summer you were five", phoneText);
                Ranch.RanchHud.Label(new Rect(t2.x + 4f, t2.yMax - s.height * 0.045f, tw, s.height * 0.045f), "Now", phoneText);
                if (Ranch.RanchHud.Button(t1, GUIContent.none, GUIStyle.none)) { fullPhoto = farmThen; fullCaption = "Then: the summer you were five"; sawThen = true; Sfx("Opening/Phone/tap", 0.5f); }
                if (Ranch.RanchHud.Button(t2, GUIContent.none, GUIStyle.none)) { fullPhoto = farmNow; fullCaption = "Now: the farm today"; sawNow = true; Sfx("Opening/Phone/tap", 0.5f); }

                if (replyShown)
                {
                    var rb = new Rect(s.x + s.width * 0.06f, s.yMax - s.height * 0.13f, s.width * 0.88f, s.height * 0.1f);
                    Fill(rb, new Color(0.25f, 0.55f, 0.95f, 1f));
                    Ranch.RanchHud.Label(rb, "I'm coming home, Mom.", phoneSmall);
                    if (Ranch.RanchHud.Button(Scale(rb, 1.4f), GUIContent.none, GUIStyle.none)) replied = true;
                }
            }
        }

        /// <summary>A tap on a control of the 3D phone's screen.</summary>
        bool PhoneTap(string what)
        {
            switch (what)
            {
                case "accept": if (phone == Phone.Ringing) { answered = true; return true; } break;
                case "decline": if (phone == Phone.Ringing) { Decline(); return true; } break;
                case "then": if (phone == Phone.Messages) { fullPhoto = farmThen; fullCaption = "Then: the summer you were five"; sawThen = true; Sfx("Opening/Phone/tap", 0.5f); return true; } break;
                case "now": if (phone == Phone.Messages) { fullPhoto = farmNow; fullCaption = "Now: the farm today"; sawNow = true; Sfx("Opening/Phone/tap", 0.5f); return true; } break;
                case "reply": if (phone == Phone.Messages && replyShown) { replied = true; return true; } break;
            }
            return false;
        }

        void Decline()
        {
            declines++;
            Say("Mom (text)", declines == 1 ? "Please pick up, sweetheart. It's important." : "Honey, please. It's about Great-Grandma Nina.");
            SetPhone(Phone.Ringing);
            Buzz();
        }

        string CallClock()
        {
            int s = (int)(Time.unscaledTime - phoneSince);
            return string.Format("{0}:{1:00}", s / 60, s % 60);
        }

        static Rect Inset(Rect r, float by) => new Rect(r.x + by, r.y + by, r.width - by * 2f, r.height - by * 2f);

        static Rect Scale(Rect r, float k)
        {
            float w = r.width * k, h = r.height * k;
            return new Rect(r.center.x - w * 0.5f, r.center.y - h * 0.5f, w, h);
        }

        void Fill(Rect r, Color c)
        {
            var was = GUI.color;
            GUI.color = c;
            GUI.DrawTexture(r, white);
            GUI.color = was;
        }

        void Disc(Rect r, Color c)
        {
            var was = GUI.color;
            GUI.color = c;
            GUI.DrawTexture(r, dot);
            GUI.color = was;
        }

        /// <summary>Shrinks the style's font until every word fits the width whole and the wrapped text fits the
        /// height, so a long farm name never breaks in the middle ("Timberwild / e.", B2052).</summary>
        static void FitWords(GUIStyle style, string text, Rect r)
        {
            string[] words = text.Split(' ');
            for (int guard = 0; guard < 40 && style.fontSize > 12; guard++)
            {
                bool fits = true;
                foreach (var w in words)
                    if (w.Length > 0 && style.CalcSize(new GUIContent(w)).x > r.width * 0.96f) { fits = false; break; }
                if (fits && style.CalcHeight(new GUIContent(text), r.width) <= r.height) return;
                style.fontSize = Mathf.Max(12, (int)(style.fontSize * 0.92f));
            }
        }

        static void Shadowed(Rect r, string text, GUIStyle style)
        {
            var was = GUI.color;
            GUI.color = new Color(0f, 0f, 0f, 0.6f * was.a);
            Ranch.RanchHud.Label(new Rect(r.x + 2f, r.y + 2f, r.width, r.height), text, style);
            GUI.color = was;
            Ranch.RanchHud.Label(r, text, style);
        }

        /// <summary>Fills r with the picture, cropping what does not fit, zoomed by z around focus (0..1, from top left).</summary>
        static void DrawCover(Rect r, Texture tex, float z, Vector2 focus)
        {
            if (tex == null || r.width <= 0f || r.height <= 0f) return;
            float a = r.width / r.height, ta = (float)tex.width / tex.height;
            float uw = a > ta ? 1f : a / ta, vh = a > ta ? ta / a : 1f;
            uw /= Mathf.Max(1f, z);
            vh /= Mathf.Max(1f, z);
            float cx = Mathf.Clamp(focus.x, uw * 0.5f, 1f - uw * 0.5f);
            float cy = Mathf.Clamp(1f - focus.y, vh * 0.5f, 1f - vh * 0.5f);
            GUI.DrawTextureWithTexCoords(r, tex, new Rect(cx - uw * 0.5f, cy - vh * 0.5f, uw, vh));
        }

        static void DrawContain(Rect r, Texture tex)
        {
            if (tex == null) return;
            float a = r.width / r.height, ta = (float)tex.width / tex.height;
            float w = a > ta ? r.height * ta : r.width, h = a > ta ? r.height : r.width / ta;
            GUI.DrawTexture(new Rect(r.center.x - w * 0.5f, r.center.y - h * 0.5f, w, h), tex);
        }

        // ------------------------------------------------------------------ textures made at start

        /// <summary>A soft pastel-pink rubber phone case with the screen cut out, lit a little from the top left.</summary>
        static Texture2D MakePhone(int w, int h, float radius, float border)
        {
            var tex = new Texture2D(w, h, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp, filterMode = FilterMode.Bilinear };
            var px = new Color32[w * h];
            var body = new Color(0.93f, 0.66f, 0.72f);
            float inner = Mathf.Max(4f, radius - border);
            for (int y = 0; y < h; y++)
            {
                for (int x = 0; x < w; x++)
                {
                    float outerD = RoundRect(x + 0.5f, y + 0.5f, 0f, 0f, w, h, radius);
                    float innerD = RoundRect(x + 0.5f, y + 0.5f, border, border, w - border, h - border, inner);
                    float a = Mathf.Clamp01(0.5f - outerD) * Mathf.Clamp01(0.5f + innerD);
                    // Soft sheen: lighter toward the top left and along the outer lip, darker at the bottom right.
                    float lit = 0.94f + 0.1f * ((float)y / h) - 0.04f * ((float)x / w);
                    float lip = Mathf.Clamp01(1f - Mathf.Abs(outerD + border * 0.25f) / (border * 0.6f));
                    var c = body * (lit + 0.06f * lip);
                    // The camera lens and side button on the case.
                    px[y * w + x] = new Color(c.r, c.g, c.b, a);
                }
            }
            tex.SetPixels32(px);
            tex.Apply(false, true);
            return tex;
        }

        /// <summary>Signed distance to a rounded rectangle (negative inside).</summary>
        static float RoundRect(float x, float y, float x0, float y0, float x1, float y1, float r)
        {
            float cx = (x0 + x1) * 0.5f, cy = (y0 + y1) * 0.5f;
            float hx = (x1 - x0) * 0.5f - r, hy = (y1 - y0) * 0.5f - r;
            float dx = Mathf.Abs(x - cx) - hx, dy = Mathf.Abs(y - cy) - hy;
            float ox = Mathf.Max(dx, 0f), oy = Mathf.Max(dy, 0f);
            return Mathf.Sqrt(ox * ox + oy * oy) + Mathf.Min(Mathf.Max(dx, dy), 0f) - r;
        }

        static Texture2D MakeDisc(int size)
        {
            var tex = new Texture2D(size, size, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp };
            var px = new Color32[size * size];
            float c = size * 0.5f;
            for (int y = 0; y < size; y++)
                for (int x = 0; x < size; x++)
                {
                    float d = Mathf.Sqrt((x + 0.5f - c) * (x + 0.5f - c) + (y + 0.5f - c) * (y + 0.5f - c));
                    byte a = (byte)(255f * Mathf.Clamp01(c - d));
                    px[y * size + x] = new Color32(255, 255, 255, a);
                }
            tex.SetPixels32(px);
            tex.Apply(false, true);
            return tex;
        }
    }
}
