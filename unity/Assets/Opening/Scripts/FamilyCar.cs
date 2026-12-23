using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;
using Vehicles;

namespace Opening
{
    /// <summary>
    /// The family car the player arrives in at the end of the opening stays at the ranch: parked where the drive
    /// ended (by the house yard) in a new game, or wherever it was last left, and drivable (Vehicles.VehicleDrive).
    /// The opening borrows it for the drive in.
    /// </summary>
    public static class FamilyCar
    {
        public const string SaveKey = "family_car";
        public static VehicleDrive Drive { get; private set; }
        public static OpeningCar Car { get; private set; }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            if (Object.FindFirstObjectByType<RanchPlayer>() == null || Drive != null) return;
            var src = Resources.Load<GameObject>(OpeningCar.ResourcePath);
            if (src == null) return;
            try
            {
                var go = Object.Instantiate(src);
                go.name = "Family car";
                Car = go.GetComponent<OpeningCar>();
                var vd = go.AddComponent<VehicleDrive>();
                if (Car != null)
                {
                    vd.wheels = Car.wheels; vd.front = Car.front;
                    vd.wheelRadius = Car.wheelRadius; vd.wheelbase = Car.wheelbase; vd.track = Car.track;
                }
                vd.saveKey = SaveKey;
                vd.displayName = "car";
                Drive = vd;
                // Left away from the ranch overnight, the car is back on the drive in the morning (user, Dec 23).
                vd.GoHome = () =>
                {
                    OpeningDrive.Pose(OpeningDrive.Length, Car, out var home, out _, out _);
                    Vector3 off = vd.transform.position - home; off.y = 0f;
                    if (off.magnitude > 60f) ParkAtHouse();
                };
                if (!vd.RestoreParked()) ParkAtHouse();
            }
            catch (System.Exception e) { Debug.LogWarning("[Opening] family car not placed: " + e); }
        }

        /// <summary>Where the drive in ends: on the drive, short of the house yard's gate.</summary>
        public static void ParkAtHouse()
        {
            if (Drive == null) return;
            OpeningDrive.Pose(OpeningDrive.Length, Car, out var p, out var r, out _);
            Drive.transform.SetPositionAndRotation(p, r);
        }

        /// <summary>The opening takes the car (no Drive button, out of the farm photos) and gives it back.</summary>
        public static void Borrow(bool on)
        {
            if (Drive == null) return;
            Drive.enabled = !on;
        }

        public static void Show(bool on)
        {
            if (Drive != null) Drive.gameObject.SetActive(on);
        }
    }
}
