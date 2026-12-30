namespace World
{
    /// <summary>
    /// True while any full-screen panel or menu is up (the rider and horse designer, the wardrobe, either map, a shop,
    /// the bag, the horse dealer, breeding, the horse list, training, the city jobs page, the Grand Theater's pages and acts, the pet pages, a panel of the tower's exhibit, the three-dot menu). The world's own floating
    /// buttons ("Camp here", "Stay the night") stay hidden then, so they never sit on top of a panel (user, Dec 23:
    /// "Camp button overlay incorrectly"). Plain static reads: the same on iOS and Android.
    /// </summary>
    public static class WorldPanels
    {
        public static bool AnyOpen =>
            Creator.CharacterCreator.IsOpen || Rider.Wardrobe.IsOpen || WorldMap.IsOpen || Ranch.RanchMap.IsOpen ||
            Economy.Store.IsOpen || Economy.Backpack.IsOpen || Backlog.Garden.IsOpen || Backlog.HorseDealer.IsOpen || Backlog.Breeding.IsOpen ||
            Market.HorseList.IsOpen || Training.HorseTraining.IsOpen || Jobs.CityJobs.IsOpen || Theater.GrandTheater.IsOpen || Ranch.RanchHud.MenuOpen ||
            CityLife.BusRide.ListOpen || CityLife.BusRide.Riding || Pets.PetPages.IsOpen || WorldExhibit.IsOpen;

        /// <summary>Where the world's evening buttons go (B758; user, Dec 24: after 8 PM the "Camp here" button sat in
        /// the middle of the screen): in the right-hand action column, above every button the column can hold (see below),
        /// so on foot or riding it sits where the other buttons are and never on top of one. Row 0 is
        /// "Stay the night", row 1 "Camp here". The button is the column's height and as wide as its words need,
        /// growing to the left from the column's right edge, so it fits any phone or tablet either way up.</summary>
        public static UnityEngine.Rect EveningButton(int row, string text, UnityEngine.GUIStyle style)
        {
            // Above every button the column can hold (B1109; user, Dec 25, iPad landscape: "no camping in the city;
            // find a hotel" covered the Dressage button): riding, slots 3-5 carry Dressage and its Collected button;
            // on foot, slot 4 carries "Let go" while you lead a horse. So the evening rows start at slot 6 riding and
            // slot 5 on foot. The slots come from Screen size and safe area, so this holds on every phone and tablet,
            // either way up.
            if (player == null) player = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchPlayer>();
            bool riding = player != null && player.Mount != null;
            var slot = Ranch.RanchHud.ActionAbove(row, (riding ? 6 : 5) + row);          // right above what shows (B1967)
            int was = style.fontSize;
            style.fontSize = Ranch.RanchHud.ButtonFont;
            float need = style.CalcSize(new UnityEngine.GUIContent(text)).x + slot.height * 0.8f;
            style.fontSize = was;
            float most = GameScreen.safeArea.width * 0.6f;
            float w = UnityEngine.Mathf.Clamp(need, slot.width, most);
            var at = new UnityEngine.Rect(slot.xMax - w, slot.y, w, slot.height);
            if (UnityEngine.Application.isPlaying && row >= 0 && row < evening.Length) evening[row] = (at, UnityEngine.Time.frameCount);
            return at;
        }

        static readonly (UnityEngine.Rect at, int frame)[] evening = new (UnityEngine.Rect, int)[4];

        /// <summary>This place for a button on the left, moved down until it is clear of the evening buttons on the screen now:
        /// on an upright phone "Camp here" reaches over to "Jobs at Ridge Vineyard" (B1779, B1402).</summary>
        public static UnityEngine.Rect BelowEvening(UnityEngine.Rect r)
        {
            for (int pass = 0; pass < evening.Length; pass++)
                foreach (var (at, frame) in evening)
                    if (UnityEngine.Time.frameCount - frame <= 1 && at.width > 0f && at.Overlaps(r)) r.y = at.yMax + r.height * 0.15f;
            return r;
        }

        static Ranch.RanchPlayer player;

        /// <summary>The editor's HUD stills set this to draw both evening buttons without a running game (B758).</summary>
        public static bool StillShow;
    }
}
