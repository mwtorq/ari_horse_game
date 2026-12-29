using UnityEngine;

namespace People
{
    /// <summary>
    /// Dresses a townsperson for the season (B1914; user, Dec 29, 2026: "Try to make clothing seasonally accurate"): in fall a
    /// jacket over short sleeves and long pants over shorts, in winter a coat outdoors (off again indoors, where the jacket does).
    /// Spring and summer change nothing. The garments are cut for each body by Tools/people/make_season_wear.py and made into meshes by
    /// People/Editor/SeasonClothes.cs; they are loaded only for people near the camera, in the seasons that need them.
    /// </summary>
    public class SeasonWear : MonoBehaviour
    {
        public SkinnedMeshRenderer body;
        public string model;
        public bool jacket, coat, pants;

        /// <summary>For stills: dress everyone for this season, whatever the day.</summary>
        public static global::Rider.Seasons.Season? Force;

        static readonly string[] Jackets = { "Work_0", "Work_1", "Work_2", "Work_3", "Work_4" };
        static readonly string[] Coats = { "Puffer_0", "Puffer_1", "Puffer_2", "Puffer_3", "Puffer_4", "Wool_0", "Wool_1", "Wool_2", "Wool_3" };
        static readonly string[] Jeans = { "Jeans_0", "Jeans_1" };
        const float Near = 60f, Far = 75f;

        SkinnedMeshRenderer top, legs;
        string topKind = "";
        bool legsOn, indoors;
        float nextLook;
        int pick;

        void Start()
        {
            Vector3 p = transform.position;
            pick = Mathf.Abs(Mathf.RoundToInt(p.x * 7f) * 31 + Mathf.RoundToInt(p.z * 7f) * 17 + (model ?? "").GetHashCode() % 1000);
            nextLook = Time.time + (pick % 20) * 0.1f;
        }

        void LateUpdate()
        {
            if (body == null) return;
            if (Time.time >= nextLook)
            {
                nextLook = Time.time + 2f;
                Look();
            }
            // People far from the player are switched off by their body's renderer: the jacket goes with it.
            if (top != null && top.enabled != body.enabled) top.enabled = body.enabled;
            if (legs != null && legs.enabled != body.enabled) legs.enabled = body.enabled;
        }

        void Look()
        {
            var season = Force ?? global::Rider.Seasons.Now;
            bool cold = season == global::Rider.Seasons.Season.Winter, cool = season == global::Rider.Seasons.Season.Fall;
            var cam = Camera.main;
            float d = cam != null ? Vector3.Distance(cam.transform.position, transform.position) : 0f;
            bool near = (cold || cool) && body.enabled && d < (top != null || legs != null ? Far : Near);
            string want = "";
            if (near)
            {
                indoors = Indoors();
                if (cold && coat && !indoors) want = "coat";
                else if (jacket) want = "jacket";
            }
            if (want != topKind)
            {
                if (top != null) Destroy(top.gameObject);
                top = want == "" ? null : Make(want, want == "coat" ? Coats : Jackets);
                topKind = top != null ? want : "";
            }
            bool wantLegs = near && pants;
            if (wantLegs != legsOn)
            {
                if (legs != null) Destroy(legs.gameObject);
                legs = wantLegs ? Make("pants", Jeans) : null;
                legsOn = legs != null;
            }
        }

        /// <summary>Under a roof, or between the walls of a country building (those have no roof to hit).</summary>
        bool Indoors()
        {
            Vector3 feet = transform.position;
            if (Physics.Raycast(feet + Vector3.up * 1.9f, Vector3.up, out var hit, 14f, ~0, QueryTriggerInteraction.Ignore)
                && hit.collider.GetComponent<TerrainCollider>() == null && !hit.collider.name.StartsWith("Tree")) return true;
            return global::World.WorldCamp.WalledIn(feet);
        }

        SkinnedMeshRenderer Make(string kind, string[] cloths)
        {
            var mesh = Resources.Load<Mesh>($"SeasonWear/{model}_{kind}");
            var cloth = Resources.Load<Material>("SeasonWear/" + cloths[(pick + (kind == "coat" ? 3 : 0)) % cloths.Length]);
            if (mesh == null || cloth == null) return null;
            var go = new GameObject("SeasonWear_" + kind);
            go.layer = body.gameObject.layer;
            go.transform.SetParent(body.transform.parent, false);
            go.transform.localPosition = body.transform.localPosition;
            go.transform.localRotation = body.transform.localRotation;
            go.transform.localScale = body.transform.localScale;
            var smr = go.AddComponent<SkinnedMeshRenderer>();
            smr.sharedMesh = mesh;
            smr.bones = body.bones;
            smr.rootBone = body.rootBone;
            smr.localBounds = body.localBounds;
            smr.sharedMaterial = cloth;
            smr.quality = body.quality;
            smr.shadowCastingMode = body.shadowCastingMode;
            smr.enabled = body.enabled;
            return smr;
        }
    }
}
