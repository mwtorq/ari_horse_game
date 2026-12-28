using System.Collections.Generic;
using Pets;
using Ranch;
using UnityEngine;

namespace Rider
{
    /// <summary>The Pet bags page of the clothing shops (B1795; user, Dec 27, 2026: "you need to be able to buy different saddlebags for
    /// your pets (only one active) at rays clothing shop (and other clothing shops) you should be able to buy backpacks for your 2nd pet
    /// to be in"). What you own and wear is kept by Pets.PetGoods.</summary>
    public partial class Wardrobe
    {
        static List<PetGoods.Good> PetBags()
        {
            var l = PetGoods.On(PetGoods.Shelf.Saddlebag);
            l.AddRange(PetGoods.On(PetGoods.Shelf.Backpack));
            return l;
        }

        /// <summary>One bag: its picture, its name, and Buy, Use or Take off.</summary>
        void DrawBag(Rect c, PetGoods.Good g, int u, float bh0)
        {
            bool owned = PetGoods.Owned(g), used = PetGoods.InUse(g), back = g.shelf == PetGoods.Shelf.Backpack;
            GUI.color = used ? new Color(0.99f, 0.95f, 0.8f, 0.97f) : new Color(0.93f, 0.92f, 0.89f, 0.95f);
            RanchHud.Shape(c, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float bh = Mathf.Min(bh0, c.height * 0.22f), nameH = u * 2.3f, m = u * 0.3f;
            var pic = new Rect(c.x + m, c.y + m, c.width - m * 2f, c.height - nameH - bh - m * 3f);
            var t = PetGoods.Picture(g.id);
            if (t != null && pic.height > 8f) RanchHud.Shape(pic, t, ScaleMode.ScaleToFit, true);
            GUI.color = new Color(0.12f, 0.11f, 0.1f);
            RanchHud.Label(new Rect(c.x + m, pic.yMax, c.width - m * 2f, nameH), g.name, cardName);
            GUI.color = Color.white;
            var b = new Rect(c.x + m, c.yMax - bh - m, c.width - m * 2f, bh);
            if (!owned)
            {
                GUI.enabled = RanchWallet.Coins >= g.price;
                if (RanchHud.Button(b, "     " + g.price, button) && PetGoods.Buy(g))
                {
                    PetGoods.Use(g, true);
                    Say("Bought: " + g.name + ". " + (back ? "You're wearing it: a second small pet rides in it." : "It's on your saddle now, one at a time."));
                }
                GUI.enabled = true;
                float cs = bh * 0.62f, tx = b.center.x - button.CalcSize(new GUIContent(g.price.ToString())).x * 0.5f - cs - 2f;
                RanchHud.Shape(new Rect(tx, b.center.y - cs * 0.5f, cs, cs), RanchHud.Coin);
                return;
            }
            GUI.enabled = back || !used;
            if (RanchHud.Button(b, used ? (back ? "Take off" : "In use") : back ? "Wear" : "Use", button))
            {
                PetGoods.Use(g, !used);
                Say(used ? "Backpack off." : back ? "You're wearing the " + g.name.ToLowerInvariant() + "." : "The " + g.name.ToLowerInvariant() + " is on your saddle.");
            }
            GUI.enabled = true;
        }
    }
}
