using System;
using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Which menus are open, for two rules (user, Dec 28, 2026):
    /// - every menu stops the clock while it is open (B1835: "Hitting all menus should pause the clock", "Only some do
    ///   currently"); RanchClock.Held asks <see cref="Any"/>;
    /// - Close goes back to the menu a page came from (B1834). A page opened from the three-dot list says so with
    ///   <see cref="FromList"/> as it opens, and its Close calls <see cref="BackToList"/>, which opens the list again.
    ///   Pages inside pages go back to their own first page.
    /// A new menu counts by itself once it draws a panel (HudSpace.PanelOpen); a small one is added with <see cref="Track"/>.
    /// Not menus: the horse's stats, which stay up while you ride, a talk, a bus ride and a theater act.
    /// </summary>
    public static class OpenMenus
    {
        static readonly Dictionary<UnityEngine.Object, Func<bool>> tracked = new Dictionary<UnityEngine.Object, Func<bool>>();

        /// <summary>Counts a script's menu while open() says it is up. Call it once, from Awake or Start.</summary>
        public static void Track(UnityEngine.Object owner, Func<bool> open) { tracked[owner] = open; }

        public static bool Any
        {
            get
            {
                if (RanchHud.MenuOpen || RanchMap.IsOpen || Economy.Backpack.IsOpen || Economy.Store.IsOpen || Creator.CharacterCreator.IsOpen
                    || Rider.Wardrobe.IsOpen || Backlog.Garden.IsOpen || Backlog.HorseDealer.IsOpen || Backlog.Breeding.IsOpen || Market.HorseList.IsOpen
                    || Training.HorseTraining.IsOpen || Jobs.CityJobs.IsOpen || Theater.GrandTheater.MenuUp || CityLife.BusRide.ListOpen
                    || Pets.PetPages.IsOpen || World.WorldExhibit.IsOpen || PcPlay.PcSettings.IsOpen || NameBox.IsOpen) return true;
                foreach (var t in tracked) if (t.Key != null && t.Value()) return true;
                return HorseChapter.UiLook.HudSpace.PanelOpen && !Theater.GrandTheater.IsOpen;
            }
        }

        static bool fromList;
        static int openedAt;

        /// <summary>A page was opened with its button on the three-dot list, which closes.</summary>
        public static void FromList() { RanchHud.MenuOpen = false; fromList = true; openedAt = Time.frameCount; }

        /// <summary>A page was closed with its Close button: the three-dot list opens again if the page came from it.</summary>
        public static void BackToList()
        {
            if (fromList) RanchHud.MenuOpen = true;
            fromList = false;
        }

        /// <summary>Once a frame: a page that went away by itself (a trip on the map, a lesson that starts) leaves nothing to
        /// go back to, so the same page opened at its place later does not end in the list.</summary>
        public static void Tick() { if (fromList && Time.frameCount > openedAt + 2 && !Any) fromList = false; }
    }
}
