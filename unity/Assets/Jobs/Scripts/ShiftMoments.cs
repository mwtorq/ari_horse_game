namespace Jobs
{
    /// <summary>Small moments on a shift: a line now and then as a stop is done, so each job feels lived in.
    /// Each job has five moments, two of them with a tip of a few coins, plus two no-tip moments for each season. <see cref="Pick"/> is deterministic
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
                    new Moment("A little boy waves to his mom the whole way around."),
                    new Moment("The pony stops to sniff a toddler's balloon."),
                    new Moment("A grateful dad hands you 5 coins.", 5, "A grateful dad shakes your hand."),
                    new Moment("A grandma tucks 3 coins into your pocket for the kind ride.", 3, "A grandma thanks you for the kind ride.") };
                case "delivery": return new[] {
                    new Moment("The diner cook slips you a warm roll for the road."),
                    new Moment("A dog trots beside your horse for half a block."),
                    new Moment("A shop owner waves from the doorway as you ride past."),
                    new Moment("The customer says keep the change: 4 coins.", 4, "The customer says thanks and waves you off."),
                    new Moment("A nurse at the door tips you 7 coins for the fast ride.", 7, "A nurse at the door thanks you for the fast ride.") };
                case "cartdriver": return new[] {
                    new Moment("A boy on the sidewalk runs along beside your wheels for half a block."),
                    new Moment("The harness bells of another cart answer from around the corner."),
                    new Moment("A policeman holds the traffic to let your cart through."),
                    new Moment("Your passenger tucks 4 coins under the bench cushion for you.", 4, "Your passenger pats the bench. \"Lovely cart.\""),
                    new Moment("\"For the horse,\" says your passenger, and hands you 5 coins.", 5, "\"Good horse,\" says your passenger.") };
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
                case "farrier": return new[] {
                    new Moment("Sparks fly off the anvil, and a passing child gasps."),
                    new Moment("The big horse rests his nose on your back while you work."),
                    new Moment("Finn checks the hoof and nods. \"Couldn't do it better myself.\""),
                    new Moment("The owner pays Finn and slips you 5 coins.", 5, "The owner thanks you both."),
                    new Moment("Finn gives you 4 coins for a neat clinch.", 4, "Finn praises your neat clinch.") };
                case "harvest": return new[] {
                    new Moment("A row of pickers starts a song, and the next row joins in."),
                    new Moment("A robin follows you down the row, waiting for dropped grapes."),
                    new Moment("Your fingers are stained purple to the wrist."),
                    new Moment("Elena counts your crates and adds 5 coins.", 5, "Elena counts your crates and whistles."),
                    new Moment("A visitor buys a bunch right off your crate for 3 coins.", 3, "A visitor asks which row is the oldest.") };
                default: return null;
            }
        }

        // Two moments per season per job, no tips, in Spring, Summer, Fall, Winter order (Rider.Seasons.Season).
        static string[][] Seasonal(string jobId)
        {
            switch (jobId)
            {
                case "stablehand": return new[] {
                    new[] { "A new foal wobbles out to the paddock for the first time.", "The horses are shedding, and their winter hair sticks to everything." },
                    new[] { "You hose down a sweaty horse and he leans into the cool water.", "Flies buzz in the aisle, so you hang a fresh fly sheet." },
                    new[] { "You stack fresh hay bales for the winter ahead.", "A crisp breeze carries leaves into the barn aisle." },
                    new[] { "You break the ice on the water trough.", "The horses' breath steams in the cold barn air." } };
                case "ponyrides": return new[] {
                    new[] { "A girl picks a dandelion and tucks it in the pony's mane.", "The pony steps neatly around a spring puddle." },
                    new[] { "A child offers the pony a lick of her ice cream. You say no, kindly.", "The pony swishes his tail at the summer flies." },
                    new[] { "A boy in a pumpkin sweater can't stop giggling.", "The pony crunches through a pile of fallen leaves." },
                    new[] { "A little girl in mittens hugs the pony's fuzzy winter coat.", "A boy asks if the pony is cold. You show him the warm blanket." } };
                case "delivery": return new[] {
                    new[] { "Spring rain drums on your hat as you ride.", "Cherry blossoms drift across the street in front of your horse." },
                    new[] { "A kid at a lemonade stand waves you over.", "You ride on the shady side of the street to keep your horse cool." },
                    new[] { "The bakery window is full of pumpkin pies.", "A gust sends leaves skittering under your horse's hooves." },
                    new[] { "Holiday lights twinkle in the shop windows.", "Your horse picks his way carefully over the packed snow." } };
                case "steward": return new[] {
                    new[] { "Opening day crowds fill the gates.", "A light spring shower sends fans under the awning." },
                    new[] { "Fans fan themselves with their programs in the heat.", "The smell of hot dogs drifts across the stands." },
                    new[] { "Fans in sweatshirts sip hot cider in the stands.", "The stadium lights come on early as the evenings get shorter." },
                    new[] { "Fans stamp their boots to keep warm.", "A family shares a thermos of hot cocoa by the gate." } };
                case "ranger": return new[] {
                    new[] { "Ducklings follow their mother across the pond.", "Wildflowers bloom along the trail." },
                    new[] { "Kids splash at the edge of the pond.", "Your horse stops for a long drink at the creek." },
                    new[] { "Leaves crunch under your horse's hooves.", "Geese honk overhead, flying south." },
                    new[] { "Fresh snow covers the trail, and yours are the first tracks.", "A cardinal flashes red against the snowy branches." } };
                case "tour": return new[] {
                    new[] { "Tulips line the square in every color.", "A visitor asks about the old clock tower as spring rain clears." },
                    new[] { "Tourists in sun hats crowd around to listen.", "A family stops for ice cream along the route." },
                    new[] { "The maples along the avenue glow red and gold.", "A visitor asks about the fall harvest festival." },
                    new[] { "Snow dusts the rooftops on the old main street.", "A visitor in a wool scarf asks where to find hot cocoa." } };
                case "instructor": return new[] {
                    new[] { "The arena smells of fresh rain and new grass.", "Your rider's first canter of the year goes smoothly." },
                    new[] { "You end the lesson early in the shade to keep the horse cool.", "Your rider asks to try a little jump." },
                    new[] { "Leaves blow across the arena, and the lesson horse stays calm.", "Your rider pulls on gloves as the morning turns brisk." },
                    new[] { "You move the lesson to the indoor arena out of the snow.", "Your rider's cheeks are pink from the cold, but she's smiling." } };
                case "vetassist": return new[] {
                    new[] { "You help check a mare who is about to foal.", "The vet gives spring shots, and you hold each horse steady." },
                    new[] { "You sponge cool water on a horse who got too hot.", "The vet checks a pony for a bug bite." },
                    new[] { "You help float a horse's teeth before winter.", "The vet checks a horse's weight before the cold sets in." },
                    new[] { "You warm your hands before you help with the exam.", "The vet checks a horse's hooves for packed snow and ice." } };
                case "police": return new[] {
                    new[] { "Spring puddles splash under your horse's hooves.", "Kids on bikes ring their bells as they pass." },
                    new[] { "A kid hands your horse a carrot from the farmers market.", "Heat shimmers over the pavement on your patrol." },
                    new[] { "Kids in costumes wave at your horse.", "Leaves swirl down the sidewalk as you ride." },
                    new[] { "Snow muffles the traffic as you patrol.", "A crossing guard in a puffy coat waves you through." } };
                case "farrier": return new[] {
                    new[] { "Spring mud packs the hoof: you pick it clean first.", "Fresh grass has the hooves growing fast this spring." },
                    new[] { "The forge makes a hot day hotter.", "Dry summer hooves crack: Finn shows you how to dress them." },
                    new[] { "Finn's dog curls up by the warm forge.", "You fit studs for the slippery fall roads." },
                    new[] { "You warm the shoe a little longer in the cold.", "Finn fits snow pads so the ice can't ball in the hoof." } };
                case "cartdriver": return new[] {
                    new[] { "Blossom drifts down onto the bench cushions.", "Spring puddles splash up from both wheels." },
                    new[] { "Your passenger opens a parasol against the sun.", "A kid with an ice cream waves at your horse." },
                    new[] { "Dry leaves crunch under the wheels.", "Your passenger turns up a collar against the wind." },
                    new[] { "Your horse's breath steams in the cold.", "Your passenger tucks a blanket over cold knees." } };
                case "harvest": return new[] {                      // only fall is ever worked
                    new[] { "New leaves open along the wires.", "Rosario ties the young vines to the wire." },
                    new[] { "The bunches are still green and hard.", "Ben clips leaves so the sun can reach the grapes." },
                    new[] { "The morning mist lifts off the rows, and every leaf is gold.", "Wood smoke drifts over from the bunkhouse stove." },
                    new[] { "Bare vines tick in the wind.", "Elena prunes the vines back to two buds." } };
                default: return null;
            }
        }

        /// <summary>The moment for this stop, or (null, 0) for none (about half of stops). Deterministic from a small
        /// integer hash of the job id, the day and the stop index. About one moment in three is one of the two
        /// season moments for the season of <paramref name="day"/> (<see cref="Rider.Seasons.Of"/>), which carry no
        /// tip; the rest come from the job's five base moments. With <paramref name="tipAllowed"/> false a tip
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
            // About one pick in three comes from the season of this game day (no tip), from the same hash.
            var seasonal = Seasonal(jobId);
            if (seasonal != null && ((h >> 1) % 3u) == 0u)
            {
                var pair = seasonal[(int)Rider.Seasons.Of(day)];
                return (pair[(h >> 3) % (uint)pair.Length], 0);
            }
            var m = list[(h >> 3) % (uint)list.Length];
            if (m.tip > 0 && !tipAllowed) return (m.plain, 0);
            return (m.line, m.tip);
        }
    }
}
