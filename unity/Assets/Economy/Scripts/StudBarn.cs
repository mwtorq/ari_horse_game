using System.Collections.Generic;
using Backlog;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// Juan's stud stallions standing in his barn in town (backlog B425): the barn "JuanStudBarn" with its slots
    /// StudSlot0-1 is built by Economy/Editor/EconomyBuild; the two studs Juan offers this period (Backlog.Breeding)
    /// stand in the stalls, each in its own coat, with a name card. Like Rosa's horses they are bare copies of herd
    /// horses, made only while the player is near town.
    /// </summary>
    public class StudBarn : MonoBehaviour
    {
        public const string BarnName = "JuanStudBarn";
        const float ShowFrom = 150f, HideFrom = 210f, CardsFrom = 20f;

        Transform barn;
        readonly List<Transform> slots = new List<Transform>();
        readonly List<(GameObject go, Breeding.Sire sire)> shown = new List<(GameObject, Breeding.Sire)>();
        string signature = "";
        float checkAt, findAt;
        GUIStyle card;

        void Update()
        {
            if (barn == null)
            {
                if (Time.time < findAt) return;
                findAt = Time.time + 10f;
                var go = GameObject.Find(BarnName);
                if (go == null) return;
                barn = go.transform;
                slots.Clear();
                for (int i = 0; i < 4; i++) { var s = barn.Find("StudSlot" + i); if (s != null) slots.Add(s); }
            }
            if (Time.time < checkAt) return;
            checkAt = Time.time + 1.5f;
            float d = Vector3.Distance(transform.position, barn.position);
            if (d > HideFrom) { Clear(); return; }
            if (d > ShowFrom && shown.Count == 0) return;
            var breeding = Breeding.Instance;
            if (breeding == null) return;
            var want = breeding.JuanStuds().FindAll(s => s.level <= Ranch.RanchWallet.Level);   // only studs your level allows
            string sig = "";
            foreach (var s in want) sig += s.breed + s.coat + s.name + ";";
            if (sig == signature && shown.Count > 0) return;
            signature = sig;
            Clear();
            signature = sig;
            for (int i = 0; i < want.Count && i < slots.Count; i++)
            {
                var src = HorseDealer.Template(want[i].breed);
                if (src == null) continue;
                var go = RosaPen.MakeDisplay(src, want[i].coat, slots[i], "Stud" + i);
                if (go == null) continue;
                var anim = go.GetComponentInChildren<Animator>();
                if (anim != null) anim.speed = Random.Range(0.85f, 1.1f);
                shown.Add((go, want[i]));
            }
        }

        void Clear()
        {
            foreach (var s in shown) if (s.go != null) Destroy(s.go);
            shown.Clear();
            signature = "";
        }

        void OnDestroy() => Clear();

        void OnGUI()
        {
            if (barn == null || shown.Count == 0 || RanchMap.IsOpen || Backpack.IsOpen || Store.IsOpen || Breeding.IsOpen) return;
            if ((transform.position - barn.position).sqrMagnitude > (CardsFrom + 8f) * (CardsFrom + 8f)) return;
            var cam = Camera.main;
            if (cam == null) return;
            if (card == null) card = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            int u = Mathf.Max(11, RanchHud.FontBase / 40);
            card.fontSize = u;
            foreach (var s in shown)
            {
                if (s.go == null) continue;
                Vector3 top = s.go.transform.position + Vector3.up * 2.35f;
                if ((top - transform.position).sqrMagnitude > CardsFrom * CardsFrom) continue;
                Vector3 sp = cam.WorldToScreenPoint(top);
                if (sp.z <= 0f) continue;
                if (!Ranch.RanchSight.Seen(cam, s.go.transform.position)) continue;      // not through a wall (B1945)
                string text = $"{s.sire.name}\n{s.sire.breed} stud" + (s.sire.level > RanchWallet.Level ? $" (level {s.sire.level})" : "");
                float w = u * 12f, hgt = u * 3f;
                var r = new Rect(sp.x - w / 2f, GameScreen.height - sp.y - hgt, w, hgt);
                GUI.color = new Color(0f, 0f, 0f, 0.5f);
                Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
                GUI.color = Color.white;
                RanchHud.Label(r, text, card);
            }
        }
    }
}
