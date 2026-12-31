using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// The one call game code uses for an action sound: GameSounds.Play(GameSounds.GateOpen, position).
    /// Keys are folders and file prefixes under Assets/Sound/Resources/Sound (see the README there).
    /// </summary>
    public static class GameSounds
    {
        public const string GateOpen = "Action/Gate/open", GateClose = "Action/Gate/close", GateLatch = "Action/Gate/latch";
        public const string PumpStroke = "Action/Pump/stroke", WaterPour = "Action/Water/pour";
        public const string HayPickup = "Action/Hay/pickup", HayDrop = "Action/Hay/drop";
        public const string BrushStroke = "Action/Brush/stroke";
        public const string Bucket = "Action/Bucket/set", Feed = "Action/Feed/scoop";
        public const string DoorOpen = "Action/Door/open", DoorClose = "Action/Door/close";
        public const string JumpTakeoff = "Horse/Voice/effort";
        public const string UiTap = "Ui/tap", UiConfirm = "Ui/confirm";

        public static AudioSource Play(string key, Vector3 position, float volume = 1f, float maxDistance = 30f)
            => SoundOut.Play(SoundBank.PickFirst(key), position, Bus.Actions, volume, 0.05f, 0.12f, 1.2f, maxDistance);

        public static void PlayUi(string key, float volume = 1f) => SoundOut.Play2D(SoundBank.PickFirst(key), volume);
    }

    /// <summary>Creak as a gate starts to swing, and the latch clank as it shuts. Works on anything that rotates.</summary>
    public class GateSounds : MonoBehaviour
    {
        /// <summary>A house door, not a gate: the door's creak and thud, and no latch.</summary>
        public bool door;
        Quaternion closed;
        Quaternion last;
        bool moving, opening;
        float still;

        void Start() { closed = last = transform.localRotation; }

        void Update()
        {
            Quaternion now = transform.localRotation;
            float step = Quaternion.Angle(now, last);
            float fromClosed = Quaternion.Angle(now, closed);
            float lastFromClosed = Quaternion.Angle(last, closed);
            last = now;
            if (step > 0.05f)
            {
                still = 0f;
                bool nowOpening = fromClosed > lastFromClosed;
                if (!moving || nowOpening != opening)
                {
                    moving = true;
                    opening = nowOpening;
                    if (door) { if (opening) GameSounds.Play(GameSounds.DoorOpen, transform.position, 0.6f, 14f); }
                    else if (GateTurn()) GameSounds.Play(opening ? GameSounds.GateOpen : GameSounds.GateClose, transform.position, GateVolume, GateRange);
                }
            }
            else if (moving && (still += Time.deltaTime) > 0.1f)
            {
                moving = false;
                if (fromClosed < 1f)
                {
                    if (door) GameSounds.Play(GameSounds.DoorClose, transform.position, 0.6f, 14f);
                    else if (GateTurn()) GameSounds.Play(GameSounds.GateLatch, transform.position, GateVolume, GateRange);
                }
            }
        }

        // User, Dec 31, 2026: "Tone down the noise of gates opening and closing", "When walking past many stalls it is
        // too much". Every stall gate swings away as you pass, so a barn aisle set off a creak and a clank per stall.
        // Gates are now quieter (0.8 and 0.9 before), heard over 12 m (30 m before), and only one gate sound starts in
        // any 0.9 s, so a row of gates swinging together makes one creak, not a chorus.
        const float GateVolume = 0.35f, GateRange = 12f, GateGap = 0.9f;
        static float gateAt = -10f;

        static bool GateTurn()
        {
            if (Time.time - gateAt < GateGap) return false;
            gateAt = Time.time;
            return true;
        }
    }

    /// <summary>
    /// Care-station sounds: pump strokes and pouring water when the trough is filled, hay rustle when the player
    /// picks up or hands over an armful.
    /// </summary>
    public class CareSounds : MonoBehaviour
    {
        PlayerLink player;
        MonoBehaviour[] stations;
        Member[] levels, kinds;
        float[] lastLevel;
        bool wasCarrying;
        int strokes;
        float nextStroke;
        Vector3 pumpAt, troughAt;

        public void Init(PlayerLink link, MonoBehaviour[] careStations)
        {
            player = link;
            stations = careStations;
            levels = new Member[stations.Length];
            kinds = new Member[stations.Length];
            lastLevel = new float[stations.Length];
            for (int i = 0; i < stations.Length; i++)
            {
                levels[i] = new Member(stations[i], "level");
                kinds[i] = new Member(stations[i], "kind");
                lastLevel[i] = levels[i].Float();
                string kind = kinds[i].Get()?.ToString();
                if (kind == "Pump") pumpAt = stations[i].transform.position;
                if (kind == "Trough") troughAt = stations[i].transform.position;
            }
        }

        void Update()
        {
            if (stations == null) return;
            for (int i = 0; i < stations.Length; i++)
            {
                if (stations[i] == null) continue;
                float level = levels[i].Float();
                if (kinds[i].Get()?.ToString() == "Trough" && level > lastLevel[i] + 0.05f)
                {
                    strokes += 3;
                    nextStroke = Time.time;
                    GameSounds.Play(GameSounds.WaterPour, troughAt == Vector3.zero ? stations[i].transform.position : troughAt, 0.8f);
                }
                lastLevel[i] = level;
            }
            if (strokes > 0 && Time.time >= nextStroke)
            {
                strokes--;
                nextStroke = Time.time + 0.6f;             // a full swing of the handle, then the water
                GameSounds.Play(GameSounds.PumpStroke, pumpAt, 0.85f);
            }

            if (player != null && player.Player != null)
            {
                bool carrying = player.CarryingHay.Bool();
                if (carrying != wasCarrying)
                {
                    Vector3 at = player.Player.transform.position + player.Player.transform.forward * 0.4f + Vector3.up;
                    GameSounds.Play(carrying ? GameSounds.HayPickup : GameSounds.HayDrop, at, 0.8f);
                    wasCarrying = carrying;
                    if (carrying) NickerNearby(at);
                }
            }
        }

        static void NickerNearby(Vector3 at)
        {
            // Horses that can see the hay coming answer with a nicker.
            foreach (var v in FindObjectsByType<HorseVoice>(FindObjectsSortMode.None))
                if (Vector3.Distance(v.transform.position, at) < 25f && Random.value < 0.7f) v.Nicker();
        }
    }
}
