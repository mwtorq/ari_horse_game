using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>The farm stand by the ranch gate (placed by Economy/Editor/EconomyBuild); its sign and what lies on its counter.
    /// The counter shows what you really put out (B1930; user, Dec 29, 2026: "Farmstand should reflect the items for sale"): up to
    /// five kinds, the ones you have most of first, each as its own model in a basket, the crate or on the boards. Found things
    /// use the models they are gathered as (wareIds, wareModels, set at scene build); garden crops use their garden models.</summary>
    public class FarmStand : MonoBehaviour
    {
        public GameObject signOpen, signClosed, goods;
        public string[] wareIds = new string[0];
        public GameObject[] wareModels = new GameObject[0];

        public static FarmStand Instance { get; private set; }

        // Two baskets, the open crate and two places on the boards behind them (the stand's own frame: x left, z toward the road).
        static readonly Vector3[] Slots =
        {
            new Vector3(0.78f, 0.95f, 0.12f), new Vector3(-0.05f, 0.95f, 0.18f), new Vector3(-0.82f, 1.08f, -0.02f),
            new Vector3(0.36f, 0.9f, -0.25f), new Vector3(-0.42f, 0.9f, -0.27f),
        };
        static readonly float[] Room = { 0.36f, 0.36f, 0.4f, 0.36f, 0.36f };

        readonly List<GameObject> shown = new List<GameObject>();
        string showing = "";

        void Awake() { Instance = this; }
        void OnDestroy() { if (Instance == this) Instance = null; }

        public void Show(bool open, bool stocked)
        {
            if (signOpen != null && signOpen.activeSelf != open) signOpen.SetActive(open);
            if (signClosed != null && signClosed.activeSelf == open) signClosed.SetActive(!open);
            if (goods != null && goods.activeSelf) goods.SetActive(false);       // the old apples and onions, whatever was for sale
            Wares();
        }

        /// <summary>For stills: lay these out, whatever the save holds.</summary>
        public void ShowOnly(params string[] ids) => Lay(new List<string>(ids));

        void Wares()
        {
            var have = new List<Goods.Item>();
            foreach (var it in Goods.All) if (FarmStandUI.Stock(it.id) > 0) have.Add(it);
            have.Sort((a, b) => FarmStandUI.Stock(b.id).CompareTo(FarmStandUI.Stock(a.id)));
            var ids = new List<string>();
            foreach (var it in have) ids.Add(it.id);
            Lay(ids);
        }

        void Lay(List<string> ids)
        {
            // How many of each lie there: a heap for a good stock, one piece for the last one (B1930).
            var many = new List<int>();
            foreach (var id in ids) many.Add(Mathf.Clamp(Application.isPlaying && FarmStandUI.Stock(id) > 0 ? FarmStandUI.Stock(id) : 4, 1, 4));
            string key = string.Join(",", ids) + "|" + string.Join(",", many);
            if (key == showing) return;
            showing = key;
            foreach (var g in shown) if (g != null) Destroy(g);
            shown.Clear();
            int slot = 0;
            foreach (var id in ids)
            {
                if (slot >= Slots.Length) break;
                int n = many[ids.IndexOf(id)];
                bool made = false;
                for (int k = 0; k < n; k++)
                {
                    var g = Make(id);
                    if (g == null) break;
                    made = true;
                    // one in the middle, or two to four close together, each turned its own way
                    float room = Room[slot] * (n == 1 ? 1f : n == 2 ? 0.8f : 0.72f);
                    float a = (k * 360f / n + slot * 40f) * Mathf.Deg2Rad;
                    Vector3 off = n == 1 ? Vector3.zero : new Vector3(Mathf.Cos(a), 0f, Mathf.Sin(a)) * (Room[slot] * (n == 2 ? 0.2f : 0.17f));
                    Fit(g, Slots[slot] + off, room, slot * 67f + k * 131f);
                    shown.Add(g);
                }
                if (made) slot++;
            }
        }

        GameObject Make(string id)
        {
            int at = System.Array.IndexOf(wareIds, id);
            GameObject g = null;
            if (at >= 0 && at < wareModels.Length && wareModels[at] != null) g = Instantiate(wareModels[at], transform);
            else
            {
                var crop = Resources.Load<GameObject>("Crops/" + id);
                if (crop == null) return null;
                g = Instantiate(crop, transform);
                var garden = FindFirstObjectByType<Backlog.GardenPlants>();
                bool fruit = false;
                foreach (var r in g.GetComponentsInChildren<Renderer>(true)) fruit |= r.name.EndsWith("_fruit");
                foreach (var r in g.GetComponentsInChildren<Renderer>(true))
                {
                    if (garden != null && garden.look != null) r.sharedMaterial = garden.look;
                    if (fruit && !r.name.EndsWith("_fruit")) r.enabled = false;      // the picked crop, not the plant it grew on
                }
            }
            g.name = "Ware " + id;
            g.SetActive(true);
            foreach (var c in g.GetComponentsInChildren<Collider>(true)) Destroy(c);
            return g;
        }

        /// <summary>Scales a model to the room it has and sets it down at the slot, in the stand's own frame.</summary>
        void Fit(GameObject g, Vector3 slot, float room, float turn)
        {
            g.transform.localPosition = Vector3.zero;
            g.transform.localRotation = Quaternion.Euler(0f, turn, 0f);
            g.transform.localScale = Vector3.one;
            bool any = false;
            var box = new Bounds();
            foreach (var r in g.GetComponentsInChildren<Renderer>(true))
            {
                if (!r.enabled) continue;
                var mf = r.GetComponent<MeshFilter>();
                if (mf == null || mf.sharedMesh == null) continue;
                var b = mf.sharedMesh.bounds;
                for (int k = 0; k < 8; k++)
                {
                    Vector3 corner = b.center + Vector3.Scale(b.extents, new Vector3((k & 1) == 0 ? -1 : 1, (k & 2) == 0 ? -1 : 1, (k & 4) == 0 ? -1 : 1));
                    Vector3 p = transform.InverseTransformPoint(r.transform.TransformPoint(corner));
                    if (!any) { box = new Bounds(p, Vector3.zero); any = true; } else box.Encapsulate(p);
                }
            }
            if (!any) return;
            float s = Mathf.Min(room / Mathf.Max(0.01f, Mathf.Max(box.size.x, box.size.z)), 0.34f / Mathf.Max(0.01f, box.size.y));
            g.transform.localScale = Vector3.one * s;
            g.transform.localPosition = slot - new Vector3(box.center.x, box.min.y, box.center.z) * s;
        }
    }
}
