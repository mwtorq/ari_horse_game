namespace World
{
    /// <summary>
    /// True while any full-screen panel or menu is up (the rider and horse designer, the wardrobe, either map, a shop,
    /// the bag, the horse dealer, breeding, the horse list, training, the city jobs page, the Grand Theater's pages and acts, the three-dot menu). The world's own floating
    /// buttons ("Camp here", "Stay the night") stay hidden then, so they never sit on top of a panel (user, Dec 23:
    /// "Camp button overlay incorrectly"). Plain static reads: the same on iOS and Android.
    /// </summary>
    public static class WorldPanels
    {
        public static bool AnyOpen =>
            Creator.CharacterCreator.IsOpen || Rider.Wardrobe.IsOpen || WorldMap.IsOpen || Ranch.RanchMap.IsOpen ||
            Economy.Store.IsOpen || Economy.Backpack.IsOpen || Backlog.HorseDealer.IsOpen || Backlog.Breeding.IsOpen ||
            Market.HorseList.IsOpen || Training.HorseTraining.IsOpen || Jobs.CityJobs.IsOpen || Theater.GrandTheater.IsOpen || Ranch.RanchHud.MenuOpen;
    }
}
