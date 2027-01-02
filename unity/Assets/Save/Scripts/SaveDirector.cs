using System.Collections;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Saves
{
    /// <summary>
    /// Runs the save system. Before the first scene loads it opens the last profile and points the ranch's
    /// store at it, so every horse, trough and tamed herd horse reads that profile's values as it wakes. While
    /// playing it remembers where the player is, keeps the play time, and writes to disk every few seconds
    /// when something changed, plus on pause and quit. Switching profile or starting a new game reloads the
    /// scene so everything picks up the new values.
    /// </summary>
    public class SaveDirector : MonoBehaviour
    {
        public static SaveDirector Instance { get; private set; }

        const string SpotKey = "save_spot", SpotX = "save_spot_x", SpotY = "save_spot_y", SpotZ = "save_spot_z",
            SpotYaw = "save_spot_yaw", SpotPitch = "save_spot_pitch";

        public RanchPlayer Player { get; private set; }

        /// <summary>Editor HUD stills (B1170): stands in as the running game's director, with the scene's player,
        /// so the menu can be drawn over the HUD; off clears it again. Nothing is loaded or saved.</summary>
        public void ForStill(bool on, RanchPlayer player)
        {
            Instance = on ? this : (Instance == this ? null : Instance);
            Player = on ? player : null;
            Loading = false;
        }
        public bool Loading { get; private set; }
        /// <summary>While Loading: the step the load is on, in words, and how far it is (0 to 1), for the loading card.</summary>
        public string LoadStep { get; private set; } = "";
        public float LoadPart { get; private set; }
        /// <summary>Show the title screen when the scene comes up (true at launch, false after a switch).</summary>
        bool titleOnLoad = true;
        /// <summary>Play the opening story when the scene comes up (a new profile or a new game).</summary>
        bool openingOnLoad;
        string welcome;
        float spotAt, flushAt, played;
        SaveMenu menu;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            if (Instance != null) return;
            Breadcrumb.Boot();
            try
            {
                Profiles.Load();
                RanchStore.GetFloat = (k, d) => Profiles.GetFloat(k, d);
                RanchStore.SetFloat = (k, v) => Profiles.SetFloat(k, v);
                RanchStore.GetInt = (k, d) => Profiles.GetInt(k, d);
                RanchStore.SetInt = (k, v) => Profiles.SetInt(k, v);
                RanchStore.GetString = (k, d) => Profiles.GetText(k, d);
                RanchStore.SetString = (k, v) => Profiles.SetText(k, v);
                RanchStore.Flush = () => Profiles.Flush();
            }
            catch (System.Exception e)
            {
                // Saves are never worth a game that will not start: play on with the old on-device store.
                Debug.LogError("Save: could not open profiles, playing without them: " + e);
                return;
            }

            var go = new GameObject("Save");
            DontDestroyOnLoad(go);
            Instance = go.AddComponent<SaveDirector>();
            Instance.menu = go.AddComponent<SaveMenu>();
            go.AddComponent<Cloud>();
            SceneManager.sceneLoaded += Instance.OnSceneLoaded;
        }

        void OnDestroy() { SceneManager.sceneLoaded -= OnSceneLoaded; }

        // sceneLoaded comes after every Awake in the scene and before any Start, so the player can be moved
        // to its saved spot before RanchPlayer.Start reads where it stands and which way the camera faces.
        void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            Player = FindFirstObjectByType<RanchPlayer>();
            if (Player == null) return;
            Loading = false;
            Profiles.Frozen = false;
            Ranch.LoadCard.Done(0.8f, 12f);                // the card stays while the first frames of the ranch settle and the view is drawn ahead (B2042)
            RestoreSpot();
            spotAt = Time.unscaledTime + 4f;
            menu.SceneReady(titleOnLoad, welcome, openingOnLoad);
            titleOnLoad = false;
            openingOnLoad = false;
            welcome = null;
        }

        void Update()
        {
            if (Player == null || Loading) return;
            if (Time.timeScale > 0f) played += Time.unscaledDeltaTime;
            if (Time.unscaledTime > spotAt)
            {
                spotAt = Time.unscaledTime + 4f;
                SaveSpot();
                var at = Player.transform.position;
                Breadcrumb.Refresh("at " + Mathf.RoundToInt(at.x) + "," + Mathf.RoundToInt(at.z));
            }
            if (Time.unscaledTime > flushAt)
            {
                flushAt = Time.unscaledTime + 10f;
                SaveNow(false);
            }
        }

        /// <summary>Records the spot and play time and writes everything to disk.</summary>
        public void SaveNow() => SaveNow(true);

        // The regular save during play does not wait for the file (B2042: a stall every ten seconds); every other save does.
        void SaveNow(bool wait)
        {
            SaveSpot();
            Profiles.AddPlayTime(played);
            Profiles.RefreshCard();
            played = 0f;
            if (wait) Profiles.Flush(); else Profiles.FlushAside();
        }

        void OnApplicationPause(bool paused)
        {
            if (paused) { SaveNow(); Breadcrumb.Close(); }
            else Breadcrumb.Resume();
        }
        void OnApplicationQuit() { SaveNow(); Breadcrumb.Close(); }

        /// <summary>Opens another profile (or the same one after a new game) and reloads the ranch.</summary>
        public void Play(ProfileInfo p, string greeting, bool opening = false)
        {
            if (Loading) return;
            openingOnLoad = opening;
            if (p != Profiles.Active)
            {
                SaveNow();
                Profiles.Open(p);
            }
            Reload(greeting);
        }

        /// <summary>Loads the ranch again after the active profile's saved game was replaced by the cloud's (B1800).
        /// What the old scene still holds is not written over it.</summary>
        public void Reopen(string greeting, bool title)
        {
            if (Loading) return;
            played = 0f;
            Reload(greeting);
            titleOnLoad = title;
        }

        /// <summary>New game: the active profile goes back to the beginning.</summary>
        public void StartOver()
        {
            if (Loading) return;
            played = 0f;
            Profiles.ResetActive();
            openingOnLoad = true;
            Reload("A new chapter begins at " + Profiles.Active.farmName + ".");
        }

        void Reload(string greeting)
        {
            Profiles.Flush();
            welcome = greeting;
            titleOnLoad = false;
            Loading = true;
            Profiles.Frozen = true;
            Player = null;
            Time.timeScale = 1f;
            StartCoroutine(ReloadRanch(SceneManager.GetActiveScene().buildIndex));
        }

        // The ranch and world are large. Loading a fresh copy while the old one is still up would hold both in
        // memory at once, more than an iPad allows, so unload first (into an empty scene), free memory, then load.
        IEnumerator ReloadRanch(int index)
        {
            yield return null;                                       // let this frame's screens finish
            var old = SceneManager.GetActiveScene();
            var blank = SceneManager.CreateScene("Loading " + Time.frameCount);
            SceneManager.SetActiveScene(blank);
            LoadStep = "Putting the last ranch away"; LoadPart = 0.05f;
            var unload = SceneManager.UnloadSceneAsync(old);
            if (unload != null) while (!unload.isDone) yield return null;
            LoadPart = 0.15f;
            yield return Resources.UnloadUnusedAssets();
            System.GC.Collect();
            LoadStep = "Loading the ranch and the world"; LoadPart = 0.2f;
            var op = SceneManager.LoadSceneAsync(index, LoadSceneMode.Single);
            if (op == null) { Loading = false; Profiles.Frozen = false; yield break; }
            // Unity reports the load as 0 to 0.9, then sets the scene up in one go.
            while (!op.isDone)
            {
                LoadPart = 0.2f + 0.7f * Mathf.Clamp01(op.progress / 0.9f);
                if (op.progress >= 0.89f) LoadStep = "Setting up the ranch (a few seconds)";
                yield return null;
            }
        }

        void SaveSpot()
        {
            if (Player == null) return;
            Vector3 p;
            float yaw, pitch = 4f;
            RanchHorse ridden = null;
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None)) if (h.Ridden) { ridden = h; break; }
            if (ridden != null)
            {
                // Riding: come back standing beside the horse, facing the way it was going.
                p = ridden.transform.position - ridden.transform.right * 1.5f;
                yaw = ridden.transform.eulerAngles.y;
            }
            else
            {
                p = Player.transform.position;
                yaw = Player.transform.eulerAngles.y;
                var view = Player.view != null ? Player.view : (Camera.main != null ? Camera.main.transform : null);
                if (view != null)
                {
                    pitch = view.localEulerAngles.x;
                    if (pitch > 180f) pitch -= 360f;
                }
            }
            Profiles.SetInt(SpotKey, 1);
            Profiles.SetFloat(SpotX, p.x);
            Profiles.SetFloat(SpotY, p.y);
            Profiles.SetFloat(SpotZ, p.z);
            Profiles.SetFloat(SpotYaw, yaw);
            Profiles.SetFloat(SpotPitch, Mathf.Clamp(pitch, -30f, 30f));
        }

        void RestoreSpot()
        {
            if (Profiles.GetInt(SpotKey, 0) != 1) return;
            var p = new Vector3(Profiles.GetFloat(SpotX, 0f), Profiles.GetFloat(SpotY, 0f), Profiles.GetFloat(SpotZ, 0f));
            if (float.IsNaN(p.x) || float.IsNaN(p.y) || float.IsNaN(p.z)) return;
            // Only stand there if there is still ground under it (the world can change between versions). The
            // floor is the surface nearest the saved feet, not the first one met from above: indoors the first one
            // is the floor of the storey over you, and coming back upstairs in the house put you in the attic
            // (user, Dec 23: "stuck in the attic of the house", after closing the app and choosing Continue).
            var hits = Physics.RaycastAll(p + Vector3.up * 3f, Vector3.down, 12f, ~0, QueryTriggerInteraction.Ignore);
            RaycastHit hit = default;
            float bestGap = float.MaxValue;
            foreach (var h in hits)
            {
                if (h.collider == null || h.collider is CharacterController || h.normal.y < 0.5f) continue;
                // A floor at or just above the feet (a step) or below them; never one well over the head.
                if (h.point.y > p.y + 0.6f) continue;
                float gap = Mathf.Abs(h.point.y - p.y);
                if (gap < bestGap) { bestGap = gap; hit = h; }
            }
            if (bestGap == float.MaxValue) return;
            float yaw = Profiles.GetFloat(SpotYaw, 0f), pitch = Profiles.GetFloat(SpotPitch, 4f);

            var body = Player.GetComponent<CharacterController>();
            if (body != null) body.enabled = false;
            Player.transform.SetPositionAndRotation(new Vector3(p.x, Mathf.Max(p.y, hit.point.y) + 0.05f, p.z), Quaternion.Euler(0f, yaw, 0f));
            if (body != null) body.enabled = true;
            var view = Player.view != null ? Player.view : (Camera.main != null ? Camera.main.transform : null);
            if (view != null) view.rotation = Quaternion.Euler(pitch, yaw, 0f);
            // Back inside the house: the "Out to porch" button shows for a minute, as on waking, so a spot that
            // is somehow shut in (an old save) always has a way out.
            var bed = FindFirstObjectByType<RanchBed>();
            if (bed != null) bed.OfferPorchNear(Player.transform.position);
        }
    }
}
