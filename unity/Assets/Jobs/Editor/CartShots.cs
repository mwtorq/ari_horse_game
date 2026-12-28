using System;
using System.IO;
using Ranch;
using UnityEngine;

namespace Jobs.EditorTools
{
    /// <summary>
    /// CI stills of the horse cart (B1812): cart-before.png, your horse under the saddle; then hitched to the cart with you on
    /// the front bench and a mother and her girl on the back one: cart-side.png, cart-back.png, cart-front.png and
    /// cart-driver.png (close by the bench, as the camera rides). [shots: cart] asks for them.
    /// </summary>
    public static class CartShots
    {
        public static void Take(Camera cam, RanchPlayer player, string dir, Action<Camera, string> render)
        {
            if (!Ranch.EditorTools.ShotFilter.Any("cart-")) return;
            var cart = HorseCart.Find();
            RanchHorse horse = null;
            foreach (var h in UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.InstanceID)) if (!h.wild && h.seat != null) { horse = h; break; }
            if (cart == null || horse == null) { Debug.LogWarning($"[Jobs] cart stills skipped: cart {cart != null}, horse {horse != null}"); return; }
            Vector3 keep = horse.transform.position;
            Quaternion keepTurn = horse.transform.rotation;
            Transform t = horse.transform;
            var cast = UnityEngine.Object.FindFirstObjectByType<JobActors>(FindObjectsInactive.Include);
            try
            {
                Vector3 fwd = player.transform.forward, right = player.transform.right;
                Vector3 at = player.transform.position + fwd * 7f + right * 2f;
                at.y = JobHorses.Ground(at);
                t.SetPositionAndRotation(at, Quaternion.LookRotation(right, Vector3.up));
                Physics.SyncTransforms();
                var ha = horse.GetComponentInChildren<Animator>();
                if (ha != null) { ha.Rebind(); ha.Update(0f); ha.Update(0.3f); }
                foreach (var smr in horse.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                var rider = player.riderFigure.GetComponent<RanchRider>();
                var ra = player.riderFigure.GetComponent<Animator>();
                void Sit() { if (ra != null) { ra.Rebind(); ra.SetBool("Riding", true); ra.Update(0f); ra.Update(0.4f); ra.Update(0.4f); } }
                Vector3 mid = at - t.forward * 1.1f;
                void Side() { cam.fieldOfView = 38f; cam.transform.position = mid + t.right * 6.6f + Vector3.up * 1.9f; cam.transform.LookAt(mid + Vector3.up * 1.15f); }
                player.SeatRider(horse);
                Sit();
                rider.PoseStirrupsNow();
                Side();
                render(cam, Path.Combine(dir, "cart-before.png"));

                cart.Hitch(horse);
                cart.PoseForStill();
                player.SeatRider(horse);
                Sit();
                rider.PoseCartForStill();
                string[] who = { "mom", "girl" };
                for (int i = 0; i < 2; i++)
                {
                    var a = cast != null ? cast.Get(who[i]) : null;
                    if (a == null) continue;
                    a.Show(cart.transform.position + t.right * 2f, 0f);
                    foreach (var smr in a.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                    foreach (var an in a.GetComponentsInChildren<Animator>(true)) { an.Rebind(); an.Update(0f); an.Update(0.3f); }
                    cart.Board(a, i, 2);
                    a.PoseOnCart();
                }
                Side();
                render(cam, Path.Combine(dir, "cart-side.png"));
                Vector3 c = cart.transform.position;
                cam.transform.position = c - t.forward * 4.6f + t.right * 2.6f + Vector3.up * 2.2f;
                cam.transform.LookAt(c + t.forward * 0.6f + Vector3.up * 1.2f);
                render(cam, Path.Combine(dir, "cart-back.png"));
                cam.transform.position = at + t.forward * 4.2f + t.right * 3.2f + Vector3.up * 1.9f;
                cam.transform.LookAt(at - t.forward * 1.2f + Vector3.up * 1.2f);
                render(cam, Path.Combine(dir, "cart-front.png"));
                cam.transform.position = c + t.right * 2.3f + t.forward * 0.9f + Vector3.up * 2.1f;
                cam.transform.LookAt(c + Vector3.up * 1.6f);
                render(cam, Path.Combine(dir, "cart-driver.png"));
                Debug.Log($"[Jobs] cart stills: cart at {c}, tipped {cart.transform.eulerAngles}, ground there {JobHorses.Ground(c):0.00}");
            }
            finally
            {
                cart.Unhitch(false);
                if (cast != null) cast.HideAll();
                t.SetPositionAndRotation(keep, keepTurn);
            }
        }
    }
}
