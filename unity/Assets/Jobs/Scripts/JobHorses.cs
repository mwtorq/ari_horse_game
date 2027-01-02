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
            ("ponyrides", "Shetland pony", "Welsh pony", 7.2f, -5f, 90f),     // just inside the plaza hitch rail (6, -8), facing it
            ("vetassist", "Quarter Horse", "Mustang", 2.3f, -4.6f, 90f),     // along the curb by the vet's rail (2.9, -4.5)
            ("police", "Percheron", "Thoroughbred", 4.3f, 1.4f, 90f),        // the mounted police horse at the station's rail (5, 2)
            ("delivery", "Morgan", "Quarter Horse", 2.2f, 5.5f, 90f),         // the delivery rider's horse on the sidewalk side of Ida's rail (2.9, 5.5)
            ("stablehand", "Thoroughbred", "Arabian", 5.8f, 2f, 90f),         // a lesson horse waiting at the Equestrian Center's first rail (5, 2)
            ("instructor", "Hanoverian", "Dutch Warmblood", 5.8f, 8f, 90f),    // and a warmblood at its second rail (5, 8), by the trough
            ("vetassist", "Shetland pony", "Welsh pony", 1.5f, 0.3f, 90f),    // the vet's second patient, a pony with a cut leg, by the shop front between the planter and the crates: at s 6.2 the street lamp, tree and trash can crowded him (build 3757; B1413)
            ("farrier", "Clydesdale", "Percheron", 2.3f, -5.3f, 90f),         // a Clydesdale waiting for new shoes at Finn's rail (2.9, -5.8), B1422; moved 1.3 m along so his front leg is clear of the street tree (build 3743)    // the vet's second patient, a pony with a cut leg, past the planters (B1413)
            ("ranger", "Quarter Horse", "Mustang", 2.3f, -37.6f, 90f),       // Dale's horse at the ranger post's rail (3, -37), by the trough: the post read as a shed on an empty lawn (build 3770)
        };

        /// <summary>Polo ponies waiting between chukkers at the polo field's two hitch rails (B1984: the field read as an
        /// empty lawn), and the drovers' horses at the Cattle Drive Camp, whose pen stood empty. World x and z, facing,
        /// breed and fallback; each polo rail (props.json, turned 0) is tied from its +z side. A loose horse is bare and
        /// grazes now and then; the others wait saddled.</summary>
        static readonly (float x, float z, float yaw, string breed, string fallback, bool loose)[] Polo =
        {
            (-2579.2f, -173.7f, 180f, "Thoroughbred", "Quarter Horse", false), (-2576.8f, -173.7f, 180f, "Quarter Horse", "Arabian", false),
            (-2579.2f, -221.7f, 180f, "Arabian", "Thoroughbred", false), (-2576.8f, -221.7f, 180f, "Thoroughbred", "Mustang", false),
            // B1984: two more at the rail behind the north goal (props.json, turned 90, so tied from its +x side), in the field's main view
            (-2527.7f, -67.8f, 270f, "Quarter Horse", "Thoroughbred", false), (-2527.7f, -70.2f, 270f, "Thoroughbred", "Arabian", false),
            // the Cattle Drive Camp (-4120, -160): one saddled at the outside of the pen's west rail, one at the trough, two loose in the pen
            (-4107.7f, -151.5f, 90f, "Quarter Horse", "Mustang", false), (-4092.8f, -164.4f, 4f, "Mustang", "Quarter Horse", true),
            (-4099.5f, -154.6f, 212f, "Quarter Horse", "Mustang", true), (-4086.6f, -152.2f, 118f, "Mustang", "Quarter Horse", true),
        };

        readonly GameObject[] shown = new GameObject[Spots.Length + Polo.Length];
        readonly float[] grazeAt = new float[Polo.Length];
        float checkAt;

        void Update()
        {
            if (Time.time < checkAt) return;
            checkAt = Time.time + 1.5f;
            for (int i = 0; i < shown.Length; i++)
            {
                Vector3 at;
                if (i >= Spots.Length) at = new Vector3(Polo[i - Spots.Length].x, 0f, Polo[i - Spots.Length].z);
                else
                {
                    var job = CityJobs.Find(Spots[i].job);
                    if (job == null) continue;
                    at = job.at.At(Spots[i].o, Spots[i].s);
                }
                float dx = at.x - transform.position.x, dz = at.z - transform.position.z;
                float d = Mathf.Sqrt(dx * dx + dz * dz);
                if (d > HideFrom) { if (shown[i] != null) { Destroy(shown[i]); shown[i] = null; } continue; }
                if (shown[i] != null && i >= Spots.Length && Polo[i - Spots.Length].loose) Graze(shown[i], ref grazeAt[i - Spots.Length]);
                if (d > ShowFrom || shown[i] != null) continue;
                var go = Make(i);
                if (go == null) { checkAt = Time.time + 10f; continue; }    // no herd horse of that kind loaded: look again later
                shown[i] = go;
            }
        }

        /// <summary>A loose horse drops its head to graze now and then, then stands again, as in Rosa's pen.</summary>
        static void Graze(GameObject horse, ref float next)
        {
            if (Time.time < next) return;
            var anim = horse.GetComponentInChildren<Animator>();
            if (anim == null) return;
            bool g = next > 0f && !anim.GetBool("Graze");
            anim.SetBool("Graze", g);
            next = Time.time + (g ? Random.Range(8f, 20f) : Random.Range(4f, 12f));
        }

        /// <summary>The tied horse nearest a spot, within r meters, or null (the one a job task leads out on a rope).</summary>
        public static GameObject Near(Vector3 at, float r)
        {
            var me = CityJobs.Instance != null ? CityJobs.Instance.GetComponent<JobHorses>() : null;
            if (me == null) return null;
            GameObject best = null;
            float bd = r * r;
            foreach (var go in me.shown)
            {
                if (go == null) continue;
                float dx = go.transform.position.x - at.x, dz = go.transform.position.z - at.z, d = dx * dx + dz * dz;
                if (d < bd) { bd = d; best = go; }
            }
            return best;
        }

        /// <summary>Where horses are tied at a workplace, for the build's check that they stand inside its grounds (B1586).</summary>
        public static System.Collections.Generic.IEnumerable<(string what, Vector3 at)> TiedAt(string place)
        {
            foreach (var sp in Spots)
            {
                var job = CityJobs.Find(sp.job);
                if (job != null && job.at.name == place) yield return ("tied " + sp.breed, job.at.At(sp.o, sp.s));
            }
        }

        /// <summary>Makes the horse of spot i (0 the plaza pony, 1 the vet's patient, 2 the police horse, 3 the delivery horse at Ida's, 4 and 5 the two at the Equestrian Center, 6 the pony patient at the vet, 8 Dale's horse at the park's ranger post, 7 the horse at the farrier's), or null when no herd horse fits.
        /// Also used by the editor stills (Jobs/Editor/JobsBuild.Shots), which remove it again.</summary>
        public static GameObject Make(int i)
        {
            if (i >= Spots.Length && i < Spots.Length + Polo.Length) return MakePony(i - Spots.Length);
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
            WearHalter(go);
            // Horses waiting to be ridden wait saddled: the pony for rides, the police horse, the delivery horse, the
            // warmblood to warm up and Dale's horse (build 3743: every workplace horse stood bare, like one for sale).
            // The patients, the horse being shod and the lesson horse you brush stay bare.
            if (sp.job == "ponyrides" || sp.job == "police" || sp.job == "delivery" || sp.job == "instructor" || sp.job == "ranger") WearTack(go);
            return go;
        }

        /// <summary>The polo ponies and the drovers' horses for the editor's world stills (in the game they are made as the
        /// player nears the place); the caller removes them again.</summary>
        public static System.Collections.Generic.List<GameObject> PoloStillShow()
        {
            var made = new System.Collections.Generic.List<GameObject>();
            for (int k = 0; k < Polo.Length; k++)
            {
                var pony = MakePony(k);
                if (pony == null) continue;
                made.Add(pony);
                if (!Polo[k].loose || k % 2 == 0) continue;
                var an = pony.GetComponentInChildren<Animator>();          // a still runs no game: one loose horse is set grazing by hand
                try { if (an != null) { an.Rebind(); an.SetFloat("Speed", 0f); an.SetBool("Graze", true); an.Update(0f); an.Update(1.2f); } }
                catch (System.Exception e) { Debug.LogWarning("[Jobs] grazing still: " + e.Message); }
            }
            return made;
        }

        /// <summary>A tied or led horse wears a halter: the lead rope went to a bare head (build 3738). Shows the horse
        /// model's own halter (Tack_Halter) when the display copy still has it; true when it is on.</summary>
        public static bool WearHalter(GameObject horse)
        {
            if (horse == null) return false;
            foreach (var r in horse.GetComponentsInChildren<Renderer>(true))
            {
                if (r.gameObject.name != "Tack_Halter") continue;
                r.gameObject.SetActive(true);
                r.enabled = true;
                // Dark worn leather, not the model's bright red rope, which read as thin red lines on the head (build 3757).
                var block = new MaterialPropertyBlock();
                r.GetPropertyBlock(block);
                block.SetColor("_BaseColor", new Color(0.22f, 0.13f, 0.07f));
                block.SetColor("_Color", new Color(0.22f, 0.13f, 0.07f));
                r.SetPropertyBlock(block);
                return true;
            }
            return false;
        }

        static GameObject MakePony(int k)
        {
            var p = Polo[k];
            var src = HorseDealer.Template(p.breed) ?? HorseDealer.Template(p.fallback);
            if (src == null) return null;
            var at = new Vector3(p.x, 0f, p.z);
            at.y = Ground(at);
            var slot = new GameObject("PoloPonySlot" + k).transform;
            slot.SetPositionAndRotation(at, Quaternion.Euler(0f, p.yaw, 0f));
            int coat = src.coatIndex >= 0 ? (src.coatIndex + k) % 3 : 0;
            var go = Economy.RosaPen.MakeDisplay(src, coat, slot, "PoloPony" + k);
            if (Application.isPlaying) Destroy(slot.gameObject); else DestroyImmediate(slot.gameObject);
            if (go == null) return null;
            var anim = go.GetComponentInChildren<Animator>();
            if (anim != null) anim.speed = Random.Range(0.85f, 1.05f);
            var box = go.AddComponent<BoxCollider>();
            box.center = new Vector3(0f, 1.15f, 0.1f);
            box.size = new Vector3(0.75f, 1.6f, 2.3f);
            if (!p.loose) WearTack(go);
            return go;
        }

        /// <summary>Polo ponies wait at the rail saddled and bridled between chukkers (build 3748: they stood bare, like
        /// horses for sale). Puts the horse model's own saddle and bridle back on the display copy, as RanchHorse.SetTack(true)
        /// does on a ridden horse; the other tack sets (Tack_*) and the martingale stay off.</summary>
        static void WearTack(GameObject horse)
        {
            foreach (var r in horse.GetComponentsInChildren<Renderer>(true))
            {
                if (r.gameObject.name.StartsWith("Tack_") || r.gameObject.name == "Martingale") continue;
                var mats = r.sharedMaterials;
                if (mats.Length == 0) continue;
                bool allTack = true;
                foreach (var m in mats)
                {
                    string n = m != null ? m.name.ToLowerInvariant() : "";
                    if (!n.Contains("tack") && !n.Contains("shoe")) allTack = false;
                }
                if (allTack) { r.gameObject.SetActive(true); r.enabled = true; }
            }
        }

        /// <summary>Street, sidewalk or plaza top under the spot: the terrain under it (the plaza sits above street level),
        /// then the top of any paving just above that (a curb or sidewalk, never a parked car's roof). The ray starts only 3 m up, so awnings and roofs are never taken for ground.</summary>
        public static float Ground(Vector3 at)
        {
            float g = 34.85f;                                          // the city's street level, when no terrain covers the spot
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 o = t.transform.position, sz = t.terrainData.size;
                if (at.x < o.x || at.z < o.z || at.x > o.x + sz.x || at.z > o.z + sz.z) continue;
                g = t.SampleHeight(at) + o.y;
                break;
            }
            float top = g;
            foreach (var hit in Physics.RaycastAll(new Vector3(at.x, g + 3f, at.z), Vector3.down, 6f, ~0, QueryTriggerInteraction.Ignore))
                if (hit.normal.y > 0.6f && hit.point.y > top && hit.point.y < g + 0.6f && hit.collider.GetComponentInParent<RanchHorse>() == null
                    && hit.collider.GetComponentInParent<JobHorses>() == null) top = hit.point.y;
            return top;
        }

        void OnDestroy()
        {
            for (int i = 0; i < shown.Length; i++) if (shown[i] != null) Destroy(shown[i]);
        }
    }
}
