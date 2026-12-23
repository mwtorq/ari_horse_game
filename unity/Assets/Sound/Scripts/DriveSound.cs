using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// The sound of the truck or car you drive (B623): a steady in-cab engine and road loop, "Car Driving Interior"
    /// by squareal (CC0, Freesound 237374), that idles low when the vehicle stands and rises in pitch and volume with
    /// speed. Self-installs at start; silent when nobody drives.
    /// </summary>
    public class DriveSound : MonoBehaviour
    {
        AudioSource src;
        float level;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Install()
        {
            if (FindFirstObjectByType<DriveSound>() != null) return;
            var clip = Resources.Load<AudioClip>("Sound/Vehicle/drive_loop");
            if (clip == null) return;
            var go = new GameObject("Drive Sound");
            DontDestroyOnLoad(go);
            var d = go.AddComponent<DriveSound>();
            d.src = go.AddComponent<AudioSource>();
            d.src.clip = clip;
            d.src.loop = true;
            d.src.playOnAwake = false;
            d.src.spatialBlend = 0f;        // heard from inside the cab
            d.src.volume = 0f;
        }

        void Update()
        {
            if (src == null) return;
            var car = Vehicles.VehicleDrive.Current;
            float want = 0f, pitch = 0.8f;
            if (car != null)
            {
                float t = Mathf.InverseLerp(0f, Mathf.Max(1f, car.topSpeed), Mathf.Abs(car.Speed));
                want = Mathf.Lerp(0.35f, 0.85f, t);
                pitch = Mathf.Lerp(0.78f, 1.25f, t);
            }
            level = Mathf.MoveTowards(level, want, Time.deltaTime * (want > level ? 1.5f : 0.8f));
            src.volume = level * SoundOut.BusVolume(Bus.Actions);
            src.pitch = Mathf.MoveTowards(src.pitch, pitch, Time.deltaTime * 0.6f);
            if (level > 0.001f && !src.isPlaying) src.Play();
            else if (level <= 0.001f && src.isPlaying) src.Stop();
        }
    }
}
