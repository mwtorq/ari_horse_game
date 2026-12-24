using System.Collections.Generic;
using Backlog;
using Ranch;
using UnityEngine;

namespace Jobs
{
    /// <summary>
    /// Horses at work at two city workplaces (B748): a Shetland pony tied at the Horse and Rider Plaza's hitch rail,
    /// ready for pony rides, and a patient tied at the rail outside Vera's Vet Clinic. Like Rosa's sale horses they are
    /// bare, still copies of herd horses (Economy.RosaPen.MakeDisplay: shared meshes and textures, no scripts, idle
    /// animation only), made while the player is within 150 m of the place and removed past 210 m, so they cost the
    /// 3 GB iPad almost nothing. Added to the player by CityJobs.
    /// </summary>
    public class JobHorses : MonoBehaviour
    {
        const float ShowFrom = 150f, HideFrom = 210f;

        /// <summary>Job whose workplace it is, breed, out from the door and to its right (m, as in JobsBuild), turn.</summary>
        static readonly (string job, string breed, string fallback, float o, float s, float turn)[] Spots =
        {
            ("ponyrides", "Shetland pony", "Welsh pony", 7.2f, -8f, 90f),     // beside the plaza hitch rail (6, -8)
            ("vetassist", "Quarter Horse", "Mustang", 2.3f, -4.6f, 90f),     // along the curb by the vet's rail (2.9, -4.5)
        };

        readonly GameObject[] shown = new GameObject[Spots.Length];
        float checkAt;

        void Update()
        {
            if (Time.time < checkAt) return;
            checkAt = Time.time + 1.5f;
            for (int i = 0; i < Spots.Length; i++)
            {
                var sp = Spots[i];
                var job = CityJobs.Find(sp.job);
                if (job == null) continue;
                Vector3 at = job.at.At(sp.o, sp.s);
                float dx = at.x - transform.position.x, dz = at.z - transform.position.z;
                float d = Mathf.Sqrt(dx * dx + dz * dz);
                if (d > HideFrom) { if (shown[i] != null) { Destroy(shown[i]); shown[i] = null; } continue; }
                if (d > ShowFrom || shown[i] != null) continue;
                var go = Make(i);
                if (go == null) { checkAt = Time.time + 10f; continue; }    // no herd horse of that kind loaded: look again later
                shown[i] = go;
            }
        }

        /// <summary>Makes the horse of spot i (0 the plaza pony, 1 the vet's patient), or null when no herd horse fits.
        /// Also used by the editor stills (Jobs/Editor/JobsBuild.Shots), which remove it again.</summary>
        public static GameObject Make(int i)
        {
            if (i < 0 || i >= Spots.Length) return null;
            var sp = Spots[i];
            var job = CityJobs.Find(sp.job);
            if (job == null) return null;
            var src = HorseDealer.Template(sp.breed) ?? HorseDealer.Template(sp.fallback);
            if (src == null) { Debug.Log($"[Jobs] no herd {sp.breed} or {sp.fallback} to tie at {job.at.name}"); return null; }
            Vector3 at = job.at.At(sp.o, sp.s);
            at.y = Ground(at);
            var slot = new GameObject("JobHorseSlot" + i).transform;
            slot.SetPositionAndRotation(at, Quaternion.Euler(0f, job.at.face + sp.turn, 0f));
            int coat = src.coatIndex >= 0 ? src.coatIndex : 0;
            var go = Economy.RosaPen.MakeDisplay(src, coat, slot, "JobHorse_" + sp.job);
            if (Application.isPlaying) Destroy(slot.gameObject); else DestroyImmediate(slot.gameObject);
            if (go == null) return null;
            var anim = go.GetComponentInChildren<Animator>();
            if (anim != null) anim.speed = Random.Range(0.85f, 1.05f);
            var box = go.AddComponent<BoxCollider>();      // you bump into a tied horse, not through it
            box.center = new Vector3(0f, 1.15f, 0.1f);
            box.size = new Vector3(0.75f, 1.6f, 2.3f);
            return go;
        }

        /// <summary>Street, sidewalk or plaza top under the spot. The ray starts low (the city's streets are at about
        /// 35 m), so awnings and roofs above are never taken for ground.</summary>
        static float Ground(Vector3 at)
        {
            float best = float.NegativeInfinity;
            foreach (var hit in Physics.RaycastAll(new Vector3(at.x, 38f, at.z), Vector3.down, 8f, ~0, QueryTriggerInteraction.Ignore))
                if (hit.normal.y > 0.6f && hit.point.y > best && hit.collider.GetComponentInParent<RanchHorse>() == null) best = hit.point.y;
            return best > float.NegativeInfinity ? best : 34.9f;
        }

        void OnDestroy()
        {
            for (int i = 0; i < shown.Length; i++) if (shown[i] != null) Destroy(shown[i]);
        }
    }
}
