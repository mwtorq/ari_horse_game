using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Pets
{
    /// <summary>
    /// The backpack you wear for a second small pet (B1795; user, Dec 27, 2026: "you should be able to buy backpacks for your 2nd pet
    /// to be in"). Bought at the clothing shops and worn on foot and in the saddle; while you ride, the pet looks out of it over your
    /// shoulder. Its model (Tools/pets/build_pet_bags.py) stands at the rider's upper back bone, one for each rider.
    /// </summary>
    public partial class PetPack
    {
        Transform pack, packOn;
        string packStyle = "";
        bool packBoy;
        SkinnedMeshRenderer[] packCloth;
        Mate packer;
        int bagsSeen;
        float nextPack;

        /// <summary>A second cat needs the backpack.</summary>
        static int CatsOut => PetGoods.Backpack.Length > 0 ? 2 : 1;

        /// <summary>Puts the backpack on, takes it off or changes it, and shows it when you can wear it.</summary>
        void Wear()
        {
            if (bagsSeen != PetGoods.Changes)
            {
                bagsSeen = PetGoods.Changes;
                nextPack = 0f;
                if (pouch != null) Dress(pouch);
                HomeWithout();
            }
            if (Time.time >= nextPack)
            {
                nextPack = Time.time + 0.5f;
                string want = PetGoods.Backpack;
                bool boy = Creator.PlayerLook.Instance != null && Creator.PlayerLook.Instance.IsBoy;
                if (pack == null) { packOn = null; packStyle = ""; }
                if (pack != null && (want.Length == 0 || packOn != player.riderFigure || packBoy != boy)) DropPack();
                if (want.Length > 0 && pack == null && player.riderFigure != null) Strap(player.riderFigure, boy, want);
                else if (pack != null && packStyle != want) { packStyle = want; Stuff(pack, want); }
            }
            if (pack == null) return;
            bool show = packCloth != null && System.Array.Exists(packCloth, r => r != null && r.enabled) && !player.Sitting && !player.Swimming && inside == null;
            if (pack.gameObject.activeSelf != show) pack.gameObject.SetActive(show);
        }

        /// <summary>With the backpack off, only one cat stays out.</summary>
        void HomeWithout()
        {
            int cats = 0;
            foreach (var p in new List<PetInfo>(PetBook.Mine))
                if (p.Cat && p.along && ++cats > CatsOut) { PetBook.Along(p, false); pages.Say($"{p.name} heads home: the backpack is off.", 4f); }
        }

        static void Stuff(Transform on, string bag)
        {
            var m = PetGoods.Stuff(bag);
            foreach (var r in on.GetComponentsInChildren<Renderer>(true)) if (r is MeshRenderer) r.sharedMaterial = m;
        }

        /// <summary>The saddlebag you picked, over the pouch's leather.</summary>
        static void Dress(Transform bag) { var leather = bag.Find("Leather"); if (leather != null) Stuff(leather, PetGoods.Saddlebag); }

        void DropPack()
        {
            if (packer != null && packer.pet != null) { packer.pet.transform.SetParent(root, false); Tuck(packer, false); packer.at = At.Away; packer.pet.gameObject.SetActive(false); }
            packer = null;
            if (pack != null) Kill(pack.gameObject);
            pack = null; packOn = null; packStyle = ""; packCloth = null;
        }

        /// <summary>Straps it to the figure's upper back. The skin's own rest pose says how the bone lies in the body, so it fits
        /// whatever the figure is doing at the moment.</summary>
        bool Strap(Transform figure, bool boy, string style)
        {
            var prefab = Resources.Load<GameObject>("Pets/Bags/PetPack" + (boy ? "M" : "F"));
            if (prefab == null) { Debug.LogWarning("[Pets] no backpack model"); return false; }
            string[] names = { "spine_03", "neck_01", "clavicle_l", "clavicle_r" };
            var at = new int[4];
            foreach (var smr in figure.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (smr.sharedMesh == null) continue;
                var bones = smr.bones;
                bool all = true;
                for (int k = 0; k < 4; k++) { at[k] = System.Array.FindIndex(bones, b => b != null && b.name == names[k]); all &= at[k] >= 0; }
                if (!all) continue;
                var bind = smr.sharedMesh.bindposes;
                if (bind.Length < bones.Length) continue;
                Vector3 Rest(int k) => bind[at[k]].inverse.MultiplyPoint3x4(Vector3.zero);
                Vector3 up = Rest(1) - Rest(0), right = Rest(3) - Rest(2);
                // The same line in the model's own space: from spine_03 to neck_01, as the bags were built.
                var own = boy ? new Vector3(0f, 0.343f, 0.035f) : new Vector3(0f, 0.304f, -0.006f);
                var turn = Quaternion.LookRotation(Vector3.Cross(right, up), up) * Quaternion.Inverse(Quaternion.LookRotation(Vector3.Cross(Vector3.right, own), own));
                var local = bind[at[0]] * Matrix4x4.TRS(Rest(0), turn, Vector3.one * (up.magnitude / own.magnitude));
                pack = new GameObject("PetBackpack").transform;
                pack.SetParent(bones[at[0]], false);
                pack.localPosition = local.GetColumn(3);
                pack.localRotation = local.rotation;
                pack.localScale = local.lossyScale;
                var model = Instantiate(prefab, pack);
                model.name = "Bag";
                model.transform.localPosition = Vector3.zero;
                packOn = figure; packBoy = boy; packStyle = style; packCloth = figure.GetComponentsInChildren<SkinnedMeshRenderer>(true);
                Stuff(pack, style);
                return true;
            }
            Debug.LogWarning("[Pets] no back found on " + figure.name + " for the backpack");
            return false;
        }

        /// <summary>How each small pet sits in it: ahead of the middle, below the rim, and how far it leans back, so that no paw comes
        /// through the cloth (tried on the models).</summary>
        static readonly Dictionary<string, Vector3> InBag = new Dictionary<string, Vector3>
        {
            { "yorkie_adult", new Vector3(-.02f, -.215f, 35f) }, { "british_adult", new Vector3(-.09f, -.18f, 19f) }, { "corgi_young", new Vector3(-.045f, -.18f, 20f) },
            { "bernese_young", new Vector3(-.075f, -.235f, 25f) }, { "yorkie_young", new Vector3(-.05f, -.13f, 20f) }, { "jackrussell_young", new Vector3(-.07f, -.13f, 0f) },
            { "slimcat_young", new Vector3(-.09f, -.10f, 0f) }, { "dalmatian_young", new Vector3(-.085f, -.20f, 7f) }, { "jackrussell_adult", new Vector3(-.045f, -.244f, 23f) },
        };

        /// <summary>Sits sideways, looking out to your left with its head over the rim.</summary>
        void InPack(Mate m)
        {
            if (!InBag.TryGetValue(m.info.Body, out var s))
            {
                var sit = Sit(m.info);
                s = new Vector3(sit.x - 0.135f, -0.58f * sit.w, Mathf.Clamp((sit.x + sit.y - 0.28f) / 0.26f * 35f, 0f, 35f));
            }
            Hold(m, At.Pack, pack, new Vector3(-s.x, (packBoy ? 0.244f : 0.198f) + s.y, packBoy ? -0.183f : -0.214f), "Sit", true);
            m.pet.transform.localRotation = Quaternion.Euler(-s.z, -90f, 0f);
        }

        // ------------------------------------------------------------------ playing with you (PetPlay)

        internal PetActor Body(PetInfo info)
        {
            var m = mates.Find(q => q.info == info);
            return m != null && !m.leaving && m.at == At.Ground && !m.air ? m.pet : null;
        }

        bool IPetGround.Way(PetActor pet, Vector3 to, List<Vector3> points)
        {
            points.Clear();
            var from = pet.transform.position;
            var d = to - from; d.y = 0f;
            var over = Vector3.up * Mathf.Max(0.25f, pet.Height * 0.55f);
            if (!Clear(from + over, to + over)) return false;
            int n = Mathf.Max(1, Mathf.CeilToInt(d.magnitude / 0.4f));
            float y = from.y;
            for (int i = 1; i <= n; i++)
            {
                var p = from + d * (i / (float)n); p.y = y;
                if (!Ground(p, 1f, 2.5f, out float g, out _) || Mathf.Abs(g - y) > 0.4f || RanchWater.SurfaceDepth(new Vector3(p.x, g, p.z)) > pet.Height * 0.3f) return false;
                p.y = y = g;
                points.Add(p);
            }
            return true;
        }

        Vector3 IPetGround.Spot(PetActor pet, Vector3 want)
        {
            want.y = player.transform.position.y;
            if (Ground(want, 1.8f, 4f, out float g, out _)) want.y = g;
            return want;
        }

        bool IPetGround.Bowl(PetActor pet, out Vector3 bowl, out Vector3 stand) { bowl = stand = Vector3.zero; return false; }

        void IPetGround.Hold(PetActor pet, bool on)
        {
            pet.busy = on;
            pet.enabled = on;                           // the pack moves it again when you are done
            var m = mates.Find(q => q.pet == pet);
            if (m == null) return;
            var t = pet.transform;
            m.yaw = t.eulerAngles.y; m.y = t.position.y; m.goal = t.position;
            m.speed = m.up = m.pitch = m.stuck = m.still = 0f; m.air = false; m.lookAt = 0f;
        }
    }
}
