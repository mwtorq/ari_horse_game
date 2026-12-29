using Ranch;
using UnityEngine;

namespace World
{
    /// <summary>The word at a door that stays shut for a rider (B1912; user, Dec 29, 2026: "Cannot ride horse into clock tower"):
    /// ride up to it and it asks you to get off first. The leaves themselves are Ranch.RanchGate with onFoot.</summary>
    public class FootDoor : MonoBehaviour
    {
        /// <summary>What is behind it, as in "the clock tower".</summary>
        public string place = "";
        public Vector3 midpoint, street;

        RanchPlayer player;
        float findAt;
        GUIStyle note;

        bool RiderAtDoor()
        {
            if (player == null)
            {
                if (Time.unscaledTime < findAt) return false;
                findAt = Time.unscaledTime + 1f;
                player = FindFirstObjectByType<RanchPlayer>();
            }
            if (player == null || player.Mount == null) return false;
            Vector3 off = player.Mount.transform.position - midpoint;
            if (Mathf.Abs(off.y) > 3f) return false;
            float away = Vector3.Dot(off, street), across = Mathf.Abs(Vector3.Dot(off, Vector3.Cross(Vector3.up, street)));
            return away > -1f && away < 4.5f && across < 2f;
        }

        void OnGUI()
        {
            if (RanchMap.IsOpen || !RiderAtDoor()) return;
            if (note == null) note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            int u = Mathf.Max(13, RanchHud.FontBase / 30);
            note.fontSize = Mathf.RoundToInt(u * 1.1f);
            RanchHud.Notice(new Rect(0f, GameScreen.height * 0.3f, GameScreen.width, u * 3f), "Get off your horse to go into " + place, note);
        }
    }
}
