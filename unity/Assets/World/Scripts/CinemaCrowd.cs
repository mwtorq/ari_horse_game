using System.Collections.Generic;
using UnityEngine;

namespace World
{
    /// <summary>
    /// The audience in one hall of the Majestic Cinema (B1806, user, Dec 27, 2026: "there need to be people sitting in
    /// the theatre when watching movies at Majestic Cinema"). They are there while the film plays: CinemaScreen shows
    /// them when you come near its hall and lets them go when you leave. Everyone's body is part of one still mesh in
    /// their seat (Tools/world/make_moviegoers.py); only the heads move here, a little: they follow the picture, turn to
    /// a neighbor now and then, and some laugh together. The oldest iPads carry half as many people. The same on iOS,
    /// Android and Windows.
    /// </summary>
    public class CinemaCrowd : MonoBehaviour
    {
        /// <summary>Two groups of people with their bodies, heads and seats; the second stays away on a 3 GB device.</summary>
        public GameObject[] groups = new GameObject[0];
        /// <summary>Every head; it turns about its own origin, the bottom of the neck.</summary>
        public Transform[] heads = new Transform[0];
        /// <summary>For people who do not face the hall's -z (the sale hall's side stands, B1942): each head's turn about
        /// the up axis from that way, in degrees, so a nod stays a nod. Empty in the cinema, where everyone faces the screen.</summary>
        public float[] facing = new float[0];

        const float LaughEvery = 13f, LaughFor = 1.8f;

        Quaternion[] rest;
        float[] glanceAt, glanceTo, glance;
        float laughAt;

        public void Show(bool on)
        {
            if (gameObject.activeSelf == on) return;
            // As on the streets and in the bus (CityLife.BusInside): fewer people on the oldest iPads.
            bool low = SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200;
            for (int i = 0; i < groups.Length; i++)
                if (groups[i] != null) groups[i].SetActive(i == 0 || !low);
            gameObject.SetActive(on);
        }

        void OnEnable()
        {
            if (rest == null || rest.Length != heads.Length)
            {
                rest = new Quaternion[heads.Length];
                for (int i = 0; i < heads.Length; i++) rest[i] = heads[i].localRotation;
                glanceAt = new float[heads.Length];
                glanceTo = new float[heads.Length];
                glance = new float[heads.Length];
            }
            for (int i = 0; i < heads.Length; i++) glanceAt[i] = Time.time + Random.Range(3f, 40f);
            laughAt = Time.time + Random.Range(6f, LaughEvery);
        }

        void Update()
        {
            float t = Time.time, dt = Time.deltaTime;
            if (dt <= 0f) return;                                            // paused
            if (t > laughAt + LaughFor) laughAt = t + LaughEvery * Random.Range(0.6f, 1.5f);
            float laugh = t < laughAt ? 0f : Mathf.Sin(Mathf.PI * Mathf.Clamp01((t - laughAt) / LaughFor));
            for (int i = 0; i < heads.Length; i++)
            {
                var h = heads[i];
                if (!h.gameObject.activeInHierarchy) continue;
                if (t >= glanceAt[i])
                {
                    // a look at a neighbor for a moment, then back to the picture
                    bool back = glanceTo[i] != 0f;
                    glanceTo[i] = back ? 0f : (Random.value < 0.5f ? -1f : 1f) * Random.Range(14f, 24f);
                    glanceAt[i] = t + (back ? Random.Range(15f, 60f) : Random.Range(1.2f, 3f));
                }
                glance[i] = Mathf.MoveTowards(glance[i], glanceTo[i], dt * 55f);
                float me = i * 2.399f;
                float yaw = glance[i] + 2.5f * Mathf.Sin(t * 0.23f + me) + 1.5f * Mathf.Sin(t * 0.61f + me * 1.7f);
                float nod = 1.6f * Mathf.Sin(t * 0.37f + me * 0.7f);
                float tilt = 1.5f * Mathf.Sin(t * 0.19f + me * 1.3f);
                if (i % 5 < 2) nod += laugh * 3.5f * (0.5f - 0.5f * Mathf.Cos(t * 21f + me)) - laugh * 3f;      // two in five laugh, heads back
                // The turn is made in the hall's own space, whatever axes the model came in with: people face its -z.
                var move = Quaternion.Euler(-nod, yaw, tilt);
                if (i < facing.Length && facing[i] != 0f)
                {
                    var turn = Quaternion.Euler(0f, facing[i], 0f);
                    move = turn * move * Quaternion.Inverse(turn);
                }
                h.localRotation = move * rest[i];
            }
        }
    }
}
