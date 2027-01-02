using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// The two workers at a street repair (B2395, Tools/city/build_street_repair.py): there from 7 AM to 5 PM in dry weather. A
    /// <see cref="CityParking"/> moves the whole place to the curb near you; this shows the workers only while you are within sight of
    /// them, and lets them come and go only where you don't look.
    /// </summary>
    public class CityCrew : MonoBehaviour
    {
        [Tooltip("The one with the shovel, and the one who talks with them.")]
        public Animator digger, other;
        [Tooltip("What is out only while they work: a delivery truck's cartons and hazard lights.")]
        public GameObject[] things = new GameObject[0];
        const float From = 7f, Until = 17f, Near = 55f;
        static readonly int Talking = Animator.StringToHash("Talking"), TalkVar = Animator.StringToHash("TalkVar");
        float lookAt;
        bool fresh;

        void OnEnable() { fresh = true; lookAt = 0f; }
        void OnDisable() => Show(false);

        public void Show(bool on)
        {
            foreach (var a in new[] { digger, other }) if (a != null && a.gameObject.activeSelf != on) a.gameObject.SetActive(on);
        }

        void Update()
        {
            if (Time.time < lookAt) return;
            lookAt = Time.time + 0.5f;
            var cam = Camera.main;
            if (cam == null || digger == null || other == null) return;
            float hour = Ranch.RanchClock.Instance != null ? Ranch.RanchClock.Instance.hour : 12f;
            bool on = digger.gameObject.activeSelf;
            float d2 = (cam.transform.position - transform.position).sqrMagnitude;
            bool want = hour >= From && hour < Until && Ranch.RanchClock.Overcast < 0.6f && d2 < (on ? 95f * 95f : 90f * 90f);
            if (want != on && (fresh || d2 > 80f * 80f || !CityLife.Seen(cam, transform.position + Vector3.up, 100f)))
            {
                Show(want);
                if (want)
                {
                    digger.SetBool(Talking, true); digger.SetInteger(TalkVar, 1);      // listens, both hands on the shovel
                    other.SetBool(Talking, true); other.SetInteger(TalkVar, 0);
                }
            }
            bool working = hour >= From && hour < Until && Ranch.RanchClock.Overcast < 0.6f;
            if (things.Length > 0 && things[0] != null && things[0].activeSelf != working
                && (fresh || d2 > 145f * 145f || !CityLife.Seen(cam, transform.position + Vector3.up, 150f)))
                foreach (var t in things) if (t != null) t.SetActive(working);
            fresh = false;
            // Farther off they stand still: nobody can see them breathe.
            bool moves = d2 < Near * Near;
            if (digger.enabled != moves) { digger.enabled = moves; other.enabled = moves; }
        }
    }
}
