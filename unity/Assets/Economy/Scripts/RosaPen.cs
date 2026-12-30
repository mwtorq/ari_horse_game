using System.Collections.Generic;
using Backlog;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// Horses on show at Rosa's (backlog B46, design point 8): the horses Rosa has for sale stand in the
    /// stalls of her sale barn in town (B424; first a fenced pen behind her shop), each in its own coat, and a name
    /// card over each says what it is and what it costs. The barn and its slot markers PenSlot0-4 are built by
    /// Economy/Editor/EconomyBuild; the horses are
    /// made here only while the player is near town, as copies of herd horses with everything but the model, its
    /// Animator and its breed build taken off (they share the herd horse's meshes and textures, so they cost the
    /// 3 GB iPad almost nothing). Bought horses leave the pen; the stock changes every three game days.
    /// </summary>
    public class RosaPen : MonoBehaviour
    {
        public const string PenName = "RosaShowPen";
        const float ShowFrom = 150f, HideFrom = 210f, CardsFrom = 22f;

        Transform pen;
        readonly List<Transform> slots = new List<Transform>();
        readonly List<(GameObject go, HorseDealer.Offer offer, Animator anim, float grazeAt)> shown = new List<(GameObject, HorseDealer.Offer, Animator, float)>();
        string signature = "";
        float checkAt, findAt;
        GUIStyle card;

        void Update()
        {
            if (pen == null)
            {
                if (Time.time < findAt) return;
                findAt = Time.time + 10f;
                var go = GameObject.Find(PenName);
                if (go == null) return;
                pen = go.transform;
                slots.Clear();
                for (int i = 0; i < 8; i++) { var s = pen.Find("PenSlot" + i); if (s != null) slots.Add(s); }
            }
            Graze();
            if (Time.time < checkAt) return;
            checkAt = Time.time + 1.5f;
            float d = Vector3.Distance(transform.position, pen.position);
            if (d > HideFrom) { Clear(); return; }
            if (d > ShowFrom && shown.Count == 0) return;
            var dealer = HorseDealer.Instance;
            if (dealer == null) return;
            var want = OnShow(dealer);
            string sig = "";
            foreach (var o in want) sig += o.breed + o.kind + o.coat + o.price + ";";
            if (sig == signature && shown.Count == want.Count) return;
            signature = sig;
            Clear();
            for (int i = 0; i < want.Count && i < slots.Count; i++)
            {
                var src = HorseDealer.Template(want[i].breed);
                if (src == null) continue;
                var go = MakeDisplay(src, want[i].coat, slots[i], "OnShow" + i);
                if (go == null) continue;
                var anim = go.GetComponentInChildren<Animator>();
                if (anim != null) anim.speed = Random.Range(0.85f, 1.1f);
                shown.Add((go, want[i], anim, Time.time + Random.Range(2f, 12f)));
            }
        }

        /// <summary>The offers that stand in the pen: unsold, and not the farm's own Paint (that one is in your barn's story).</summary>
        static List<HorseDealer.Offer> OnShow(HorseDealer dealer)
        {
            var list = new List<HorseDealer.Offer>();
            // Only the horses your level allows stand in the pen, as in her shop list (B468; user, Dec 23).
            foreach (var o in dealer.Stock()) if (!o.paint && !dealer.IsSold(o) && o.level <= Ranch.RanchWallet.Level) list.Add(o);
            return list;
        }

        // Each horse now and then drops its head to graze, then stands again.
        void Graze()
        {
            for (int i = 0; i < shown.Count; i++)
            {
                var s = shown[i];
                if (s.anim == null || Time.time < s.grazeAt) continue;
                bool g = !s.anim.GetBool("Graze");
                s.anim.SetBool("Graze", g);
                s.grazeAt = Time.time + (g ? Random.Range(6f, 14f) : Random.Range(8f, 20f));
                shown[i] = s;
            }
        }

        void Clear()
        {
            foreach (var s in shown) if (s.go != null) Destroy(s.go);
            shown.Clear();
            signature = "";
        }

        void OnDestroy() => Clear();

        /// <summary>A still copy of a herd horse at a slot: model, Animator and breed build only. Also used by the
        /// editor stills (EconomyBuild), where it runs in edit mode.</summary>
        public static GameObject MakeDisplay(RanchHorse src, int coat, Transform slot, string name)
        {
            var hold = new GameObject("PenHold");
            hold.SetActive(false);
            var go = Instantiate(src.gameObject, slot.position, slot.rotation, hold.transform);
            go.name = name;
            var h = go.GetComponent<RanchHorse>();
            if (h != null)
            {
                if (h.coatNames != null && h.coatNames.Length > 0) h.coatIndex = Mathf.Clamp(coat, 0, h.coatNames.Length - 1);
                h.ApplyCoat();
                h.SetTack(false);          // horses for sale stand bare: the herd horse copied may be one you tamed (user, Dec 23)
                // Stand level and straight (B1130, user Dec 24: "horses for sale at Hollis Farm are standing crooked"):
                // the copy takes the herd horse's slope tilt and turning lean of that moment (RanchHorse tilts its model
                // node to the ground under it), and with RanchHorse removed below, nothing would ever level it again.
                if (h.model != null && h.model != go.transform) h.model.localRotation = Quaternion.identity;
            }
            if (src.kind == "colt" || src.kind == "filly") go.transform.localScale = src.transform.localScale * (1f / 0.9f);
            // Scripts first (they require the controller and colliders), then the physics and sound parts.
            foreach (var c in go.GetComponentsInChildren<MonoBehaviour>(true))
                if (c != null && !(c is Breeds.HorseBreed)) DestroyImmediate(c);
            foreach (var c in go.GetComponentsInChildren<Component>(true))
            {
                if (c == null || c is Transform || c is Animator || c is Renderer || c is MeshFilter || c is LODGroup || c is Breeds.HorseBreed) continue;
                if (c is Rigidbody) continue;                   // after the colliders (joints may need it)
                DestroyImmediate(c);
            }
            foreach (var c in go.GetComponentsInChildren<Rigidbody>(true)) DestroyImmediate(c);
            foreach (var an in go.GetComponentsInChildren<Animator>(true)) { an.enabled = true; an.cullingMode = AnimatorCullingMode.CullCompletely; }
            foreach (var r in go.GetComponentsInChildren<Renderer>(true)) r.enabled = true;
            go.transform.SetParent(slot.parent, true);
            go.SetActive(true);
            DestroyImmediate(hold);
            return go;
        }

        void OnGUI()
        {
            if (pen == null || shown.Count == 0 || RanchMap.IsOpen || Backpack.IsOpen || HorseDealer.IsOpen) return;
            if ((transform.position - pen.position).sqrMagnitude > (CardsFrom + 8f) * (CardsFrom + 8f)) return;
            var cam = Camera.main;
            if (cam == null) return;
            if (card == null) card = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            int u = Mathf.Max(11, Ranch.RanchHud.FontBase / 40);
            card.fontSize = u;
            foreach (var s in shown)
            {
                if (s.go == null) continue;
                Vector3 top = s.go.transform.position + Vector3.up * 2.35f;
                if ((top - transform.position).sqrMagnitude > CardsFrom * CardsFrom) continue;
                Vector3 sp = cam.WorldToScreenPoint(top);
                if (sp.z <= 0f) continue;
                if (!Ranch.RanchSight.Seen(cam, s.go.transform.position)) continue;      // not through a wall (B1945)
                var o = s.offer;
                string text = $"{Cap(o.breed)} {o.coatName} {o.kind}".Replace("  ", " ") + $"\n{o.price} coins" + (o.beginner ? " (beginner)" : o.level > 1 ? $" (level {o.level})" : "")
                              + "\n" + HorseDealer.StatsLine(o);
                float w = u * 15f, hgt = u * 4.2f;
                var r = new Rect(sp.x - w / 2f, GameScreen.height - sp.y - hgt, w, hgt);
                GUI.color = new Color(0f, 0f, 0f, 0.5f);
                Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(r, text, card);
            }
        }

        static string Cap(string s) => string.IsNullOrEmpty(s) ? s : char.ToUpperInvariant(s[0]) + s.Substring(1);
    }
}
