using UnityEngine;

namespace Jobs
{
    /// <summary>
    /// The people, animals and things a job stop is about (B1413; user, Dec 25, 2026, on the park ranger: "help a lost
    /// child find their mom", "tell a cyclist to slow down" "--but there was no one to tell these things"): the lost girl
    /// and her mother, a cyclist on his bike, a picnic, a fallen branch, fans at the stadium stall, children waiting for
    /// pony rides, lunch customers, riding pupils and the vet's barn kitten. Jobs/Editor/JobsActors builds them, hidden,
    /// under one root in the generated scene; CityJobs shows the one a stop needs when that stop comes up, and hides them
    /// all when the shift ends. Only one shift runs at a time, so every job shares them.
    /// </summary>
    public class JobActors : MonoBehaviour
    {
        public string[] keys = new string[0];
        public GameObject[] actors = new GameObject[0];

        static JobActors found;
        static float lookAt = -10f;

        /// <summary>The scene's actors, or null (looked up again at most every 3 seconds).</summary>
        public static JobActors Find()
        {
            if (found != null) return found;
            if (Time.unscaledTime < lookAt) return null;
            lookAt = Time.unscaledTime + 3f;
            found = FindFirstObjectByType<JobActors>(FindObjectsInactive.Include);
            return found;
        }

        public JobActor Get(string key)
        {
            for (int i = 0; i < keys.Length && i < actors.Length; i++)
                if (keys[i] == key && actors[i] != null) return actors[i].GetComponent<JobActor>();
            return null;
        }

        public void HideAll()
        {
            foreach (var a in actors) if (a != null) { var ja = a.GetComponent<JobActor>(); if (ja != null) { if (!ja.Leaving) ja.Hide(); } else a.SetActive(false); }
        }
    }
}
