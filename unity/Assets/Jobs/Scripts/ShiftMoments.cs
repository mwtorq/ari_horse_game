namespace Jobs
{
    /// <summary>Small moments on a shift: a line now and then as a stop is done, so each job feels lived in.
    /// Each job has five moments; two of them carry a tip of a few coins. <see cref="Pick"/> is deterministic
    /// from (job id, day, stop index), so the same stop on the same day always gives the same moment, and about
    /// half of the stops give none. CityJobs pays at most one tip a shift: it passes <c>tipAllowed</c> false
    /// once a tip is paid, and a later tip moment then shows its no-tip wording with a tip of 0.</summary>
    public static class ShiftMoments
    {
        // line: shown when a tip may be paid; plain: the same moment without the coins (null for moments with no tip).
        struct Moment
        {
            public readonly string line, plain;
            public readonly int tip;
            public Moment(string line, int tip = 0, string plain = null) { this.line = line; this.tip = tip; this.plain = plain; }
        }

        static Moment[] For(string jobId)
        {
            switch (jobId)
            {
                case "stablehand": return new[] {
                    new Moment("A mare nickers at you for her breakfast."),
                    new Moment("A barn cat winds around your boots while you work."),
                    new Moment("An old gelding rests his chin on your shoulder."),
                    new Moment("A boarder thanks you for the clean stall and hands you 4 coins.", 4, "A boarder thanks you for the clean stall."),
                    new Moment("Hannah says the barn never looked better and slips you 6 coins.", 6, "Hannah says the barn never looked better.") };
                case "ponyrides": return new[] {
                    new Moment("A girl in a pink helmet asks the pony's name."),
                    new Moment("A little boy waves to his mom the whole way round."),
                    new Moment("The pony stops to sniff a toddler's balloon."),
                    new Moment("A grateful dad hands you 5 coins.", 5, "A grateful dad shakes your hand."),
                    new Moment("A grandma tucks 3 coins into your pocket for the kind ride.", 3, "A grandma thanks you for the kind ride.") };
                case "delivery": return new[] {
                    new Moment("The diner cook slips you a warm roll for the road."),
                    new Moment("A dog trots beside your horse for half a block."),
                    new Moment("A shop owner waves from the doorway as you ride past."),
                    new Moment("The customer says keep the change: 4 coins.", 4, "The customer says thanks and waves you off."),
                    new Moment("A nurse at the door tips you 7 coins for the fast ride.", 7, "A nurse at the door thanks you for the fast ride.") };
                case "steward": return new[] {
                    new Moment("A boy in a team cap asks if you saw the last game."),
                    new Moment("The crowd cheers somewhere inside the stadium."),
                    new Moment("A family takes a picture with a foam finger."),
                    new Moment("A fan buys two scarves and tells you to keep 3 coins.", 3, "A fan buys two scarves and thanks you."),
                    new Moment("Marcus says sales are up and gives you 5 coins.", 5, "Marcus says sales are up today.") };
                case "ranger": return new[] {
                    new Moment("A heron lifts off the pond as you ride by."),
                    new Moment("Two joggers stop to pat your horse's neck."),
                    new Moment("A squirrel scolds you from an oak branch."),
                    new Moment("A lost hiker you set right hands you 4 coins.", 4, "A lost hiker you set right thanks you."),
                    new Moment("A couple at the picnic tables gives you 2 coins for the trail tip.", 2, "A couple at the picnic tables thanks you for the trail tip.") };
                case "tour": return new[] {
                    new Moment("A visitor snaps a picture of you and your horse."),
                    new Moment("A child asks if horses ever ride the train."),
                    new Moment("A couple from out of town asks where to eat."),
                    new Moment("A happy visitor gives you 6 coins for the story.", 6, "A happy visitor thanks you for the story."),
                    new Moment("A teacher with a school group hands you 5 coins.", 5, "A teacher with a school group thanks you.") };
                case "instructor": return new[] {
                    new Moment("Your rider sits a little taller this time."),
                    new Moment("A parent claps from the rail."),
                    new Moment("The lesson horse sighs and drops his head, relaxed."),
                    new Moment("A proud mom hands you 5 coins after the lesson.", 5, "A proud mom thanks you after the lesson."),
                    new Moment("A student gives you 3 coins and a drawing of her pony.", 3, "A student gives you a drawing of her pony.") };
                case "vetassist": return new[] {
                    new Moment("The patient leans into your hand and calms down."),
                    new Moment("The vet nods at your steady hold."),
                    new Moment("A worried owner smiles for the first time today."),
                    new Moment("A relieved owner presses 6 coins into your hand.", 6, "A relieved owner squeezes your hand."),
                    new Moment("The vet says good work and gives you 4 coins.", 4, "The vet says good work.") };
                case "police": return new[] {
                    new Moment("A tourist asks the way to the Grand Theater."),
                    new Moment("A small girl asks if she can pet your horse."),
                    new Moment("A bus driver waves as you hold the crossing."),
                    new Moment("A shop owner thanks you and sends 5 coins for your horse's treats.", 5, "A shop owner thanks you for the patrol."),
                    new Moment("A man whose wallet you found hands you 8 coins.", 8, "A man whose wallet you found thanks you.") };
                default: return null;
            }
        }

        /// <summary>The moment for this stop, or (null, 0) for none (about half of stops). Deterministic from a small
        /// integer hash of the job id, the day and the stop index. With <paramref name="tipAllowed"/> false a tip
        /// moment comes back in its no-tip wording with a tip of 0.</summary>
        public static (string line, int tip) Pick(string jobId, int day, int stopIndex, bool tipAllowed = true)
        {
            var list = For(jobId);
            if (list == null || list.Length == 0) return (null, 0);
            uint h = 2166136261u;
            foreach (char c in jobId) h = (h ^ c) * 16777619u;
            h = (h ^ (uint)day) * 16777619u;
            h = (h ^ (uint)stopIndex) * 16777619u;
            h ^= h >> 13; h *= 0x5bd1e995u; h ^= h >> 15;
            if ((h & 1u) == 0u) return (null, 0);
            var m = list[(h >> 1) % (uint)list.Length];
            if (m.tip > 0 && !tipAllowed) return (m.plain, 0);
            return (m.line, m.tip);
        }
    }
}
