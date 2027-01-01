using UnityEngine;

namespace World
{
    /// <summary>Shows a landmark's shut doors while it is closed (B2022; user, Dec 31, 2026: "Bank door open while closed"). The
    /// doors are this object's children, made by WorldTown.AddShutDoors from the doorways the builder cut. It looks once a second.</summary>
    public class LandmarkShut : MonoBehaviour
    {
        public string model = "";
        bool shown;
        float next;

        void Update()
        {
            if (Time.unscaledTime < next) return;
            next = Time.unscaledTime + 1f;
            bool shut = Economy.ShopHours.PlaceClosedLine(model) != null;
            if (shut == shown) return;
            shown = shut;
            foreach (Transform door in transform) door.gameObject.SetActive(shut);
        }
    }
}
