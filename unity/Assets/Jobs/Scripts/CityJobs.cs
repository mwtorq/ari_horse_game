using System;
using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;
using L = Jobs.JobTask.Leg;

namespace Jobs
{
    /// <summary>
    /// Horse jobs in the city (backlog B740 to B747; user, Dec 23, 2026: "get a job in the city - many
    /// options/different pay/all somehow horse related", then the user's own job list the same evening).
    ///
    /// The grape harvest at Ridge Vineyard (B1685) is the one job out in the country, and it runs only in fall
    /// (Job.season).
    ///
    /// Nine jobs, each at a real place in the city (doors from World/Data/props.json "landmarks", "shops" and
    /// "mapPlaces"): stable hand, pony rides, vet assistant, delivery rider, park ranger, riding instructor's
    /// assistant, tour guide, stadium shop steward and mounted police officer. Each has its own pay, game-clock
    /// hours, shift length and level.
    ///
    /// How it plays: the three-dot list's Jobs page lists every job with its place, pay, hours and how far it is.
    /// Hold up to three jobs at a time (quitting is free). Go to a workplace of yours during its hours and press
    /// "Start shift". A shift is a list of stops: tasks around the workplace, or rides across the city. The next
    /// stop shows on screen with its distance and direction. Finish them before the shift's game hours run out
    /// for full pay; ending early, running out of time or riding away pays for the stops done. As many shifts a game
    /// day as fit in each job's hours (user, Dec 25, 2026; the Dec 23 one-a-day rule is gone). Pay rises 5% every 3 shifts worked at
    /// a job, up to 50%. Your rank at a job (New, Trusted, Senior, Head) grows with the shifts worked there. Pony rides pay more when you own a pony, and more again when you bring it. Each stop
    /// says something of its own (a tour fact, Vera's lesson, a customer's thanks). Coworkers and job kit stand at
    /// the workplaces (Jobs.EditorTools.JobsBuild).
    /// Nothing starts that could not end by closing time and before midnight (RanchClock.OpenFor, B515).
    ///
    /// Plain IMGUI laid out from GameScreen width, height and safe area, the same on iOS and Android.
    /// Adds itself to the player when the ranch scene loads; needs no scene-build step.
    /// </summary>
    public class CityJobs : MonoBehaviour
    {
        // ------------------------------------------------------------------ places

        /// <summary>A workplace: its door and the direction out of the door (props.json face, degrees).</summary>
        public struct Place
        {
            public string name;
            public float x, z, face;
            public Place(string name, float x, float z, float face) { this.name = name; this.x = x; this.z = z; this.face = face; }
            public Vector3 Out => new Vector3(Mathf.Sin(face * Mathf.Deg2Rad), 0f, Mathf.Cos(face * Mathf.Deg2Rad));
            /// <summary>A point in front of the door: out meters from it, side meters to its right.</summary>
            public Vector3 At(float out_, float side)
            {
                var o = Out;
                var s = new Vector3(o.z, 0f, -o.x);
                return new Vector3(x, 0f, z) + o * out_ + s * side;
            }
        }

        // Doors from World/Data/props.json (world PR 427 positions, Dec 23, 2026). Keep in step if the city moves. The landmarks'
        // workplaces are set back from the door point, which lies on the sidewalk, onto their own grounds (B1586).
        static readonly Place Equestrian = new Place("Equestrian Center", 2865f, 3582f, 90f);     // the stable yard, out from the stable wall (B1586)
        static readonly Place HorseMarket = new Place("City Horse Market", 3067f, 2950.5f, 180f);   // the market office door inside the grounds' gate (B1080)
        static readonly Place Zoo = new Place("City Zoo", 2673f, 3842f, 180f);
        static readonly Place FeedStore = new Place("Ida's Horse Feed", 3308.5f, 3248.5f, 180f);
        static readonly Place Farrier = new Place("Finn's Farrier", 3322.4f, 3248.5f, 180f);        // next door to Ida's (props.json shops)
        static readonly Place VetClinic = new Place("Vera's Vet Clinic", 3282.5f, 3229.5f, 0f);
        static readonly Place Diner = new Place("Leo's Diner", 3369.5f, 3229.5f, 0f);
        static readonly Place HorsePlaza = new Place("Horse and Rider Plaza", 3154f, 3073f, 0f);
        static readonly Place Park = new Place("Central Park", 3709f, 3609f, 0f);      // the park's middle (mapPlaces)
        static readonly Place Stadium = new Place("City Stadium", 4046f, 3489f, 180f);      // the fan stall's corner, left of the gate
        static readonly Place Police = new Place("Police Station", 3228f, 3408f, 180f);

        static readonly Place Vineyard = new Place("Ridge Vineyard", 3415.5f, 330f, 270f);       // the winery door on the east ridge (make_world.py "winery", B1685)

        /// <summary>What keeps each workplace's hours: a landmark's model name or a shop's sign, or "" for one that never closes
        /// (Economy.ShopHours). The build's closing check fails on a workplace that is missing here (B1782).</summary>
        public static readonly Dictionary<string, string> KeepsHours = new Dictionary<string, string>
        {
            { "Equestrian Center", "LmEquestrian" }, { "City Stadium", "LmStadium" }, { "Ridge Vineyard", "RidgeWinery" },
            { "Ida's Horse Feed", "Ida's Horse Feed" }, { "Finn's Farrier", "Finn's Farrier" }, { "Vera's Vet Clinic", "Vera's Vet Clinic" },
            { "Horse and Rider Plaza", "" }, { "Central Park", "" }, { "Police Station", "" }, { "Union Station", "" },
        };

        /// <summary>The hour a workplace opens while it is shut, or -1 while it is open: a closed place offers no job (B1782; user,
        /// Dec 27, 2026: "Should you be able to take a job at a landmark when it's closed?").</summary>
        public static float JobsOpenAt(string place) =>
            KeepsHours.TryGetValue(place, out string key) && key.Length > 0 ? Economy.ShopHours.OpensAt(key) : -1f;

        // Ride-to stops (landmark doors).
        static readonly Place Monument = new Place("Liberty Monument", 3820f, 3376f, 0f);
        static readonly Place Theater = new Place("Grand Theater", 3598f, 3302f, 0f);
        static readonly Place Canal = new Place("Canal Bridge", 3080f, 3302f, 0f);
        static readonly Place Lantern = new Place("Lantern District", 3006f, 3376f, 0f);
        static readonly Place Museum = new Place("City Museum", 3820f, 3546f, 180f);
        static readonly Place Carousel = new Place("Carousel Plaza", 3598f, 3774f, 180f);
        static readonly Place Station = new Place("Union Station", 3894f, 3154f, 0f);
        static readonly Place Courthouse = new Place("Courthouse", 3524f, 3546f, 180f);
        static readonly Place Library = new Place("Public Library", 3598f, 3620f, 180f);
        static readonly Place MarketHall = new Place("Market Hall", 3228f, 3228f, 0f);
        static readonly Place Cathedral = new Place("St. Mary's Cathedral", 3302f, 3546f, 180f);
        static readonly Place Bank = new Place("City Bank", 3524f, 3292f, 0f);
        static readonly Place Apartments = new Place("Riverside Apartments", 2932f, 3407f, 180f);
        static readonly Place Hospital = new Place("City Hospital", 3746f, 3006f, 0f);

        // ------------------------------------------------------------------ jobs

        /// <summary>One stop of a shift: what to do, where (a place, or a spot in front of the workplace when
        /// place is null), and a line said when it is done (a tour fact, the vet's lesson).</summary>
        public class Step
        {
            public string what, tip;
            public Place? place;
            /// <summary>The button that does the stop (B1413: "Talk to her"), or null to do it just by getting there.</summary>
            public string act;
            /// <summary>The stop is under a roof: its gold dot stands on the floor, not on the roof above.</summary>
            public bool indoors;
            /// <summary>Who or what is at the stop (a JobActors key: "girl", "cyclist", "branch"...), or null.</summary>
            public string actor;
            /// <summary>What happens after: "follow" (the actor follows you), "reunite" (the follower goes to this actor),
            /// "ride" (the cyclist slows down), "branch" (the branch is dragged off the path).</summary>
            public string then;
            /// <summary>A spot of its own in front of the workplace (out, side, in meters, as Place.At), in place of the ring of spots.</summary>
            public float? o, s;
            /// <summary>The lesson ridden at the stop (JobLesson.Rides), or -1: its button only starts it (B1810).</summary>
            public int ride = -1;
            /// <summary>A second passenger who rides along (the cart driver's trips, B1812), and what the trip pays when it is done.</summary>
            public string with;
            public int fare;
            /// <summary>Which way the actor faces, from the workplace's facing (degrees); NaN to face you.</summary>
            public float turn = float.NaN;
            /// <summary>The task the button starts (JobTask): the stop is done when you, and whoever it is about, have really
            /// done it, leg by leg (user, Dec 27, 2026: "you need to do and they need to do the action"). Null: the button does it.</summary>
            public L[] legs;
            /// <summary>Done on foot though the job is a riding one (dragging the branch off the path).</summary>
            public bool foot;
            public Step(string what, string tip = null) { this.what = what; this.tip = tip; }
            public Step(string what, Place place, string tip = null) { this.what = what; this.place = place; this.tip = tip; }
        }

        public class Job
        {
            public string id, title, blurb;
            public Place at;
            public bool riding;
            public int level, pay, xp;
            public float open, close, hours;
            public Step[] steps;
            /// <summary>The one season the job is there for (the grape harvest), or null for all year.</summary>
            public Rider.Seasons.Season? season;
            /// <summary>How far apart the spots in front of the workplace are (1 on foot; wider in the saddle).</summary>
            public float spread = 1f;
        }

        static readonly (float o, float s)[] Spots = { (7f, -12f), (11f, 9f), (16f, -3f), (9f, 17f), (20f, 11f), (14f, -18f), (5f, 3f) };
        // Around the middle of the park (Central Park has no door): a loop of its paths.
        static readonly (float o, float s)[] ParkLoop = { (26f, 0f), (14f, 24f), (-14f, 26f), (-28f, 0f), (-14f, -25f), (15f, -24f) };

        public static readonly Job[] All =
        {
            new Job { id = "stablehand", title = "Stable hand", at = Equestrian, level = 1, pay = 30, xp = 4, open = 6f, close = 14f, hours = 2f,
                blurb = "Help the big barns in the city: muck out, hay, feed, water, brush and warm up horses for rides.",
                // At the Equestrian Center's own kit and its two tied horses (JobsBuild, JobHorses spots 4 and 5).
                // Each task is done by hand (JobTask): the spots are beside the kit, clear of it.
                steps = new[] {
                    new Step("Muck out the stalls") { act = "Take the fork", o = 4.2f, s = -7.6f, legs = new[] {
                        L.At(2.6f, -9.8f).Say("Fork out the stall by the door").Do("fork", 6f, "Forking out the stall", 0.6f).Look(0.4f, -9.8f),
                        L.At(3.2f, -8.2f).Say("Tip it into the wheelbarrow").Do("fork", 3.6f, "Filling the wheelbarrow", 0.6f).Look(4.2f, -7.6f) } },
                    new Step("Fork hay into the racks") { act = "Lift a flake of hay", o = 6.5f, s = -10f, legs = new[] {
                        L.At(6.6f, -8.2f).Do("low", 1.6f, "Lifting a flake of hay", 0.6f).Look(6.5f, -10f).Hold("hay"),
                        L.At(7f, 3f).Say("Carry it to the lesson horse").Do("pour", 2.4f, "Putting down his hay", 0.75f).Look(5.9f, 3.6f).Hold(""),
                        L.At(6.6f, -8.2f).Say("Fetch a flake for the warmblood").Do("low", 1.6f, "Lifting a flake of hay", 0.6f).Look(6.5f, -10f).Hold("hay"),
                        L.At(7f, 9f).Say("Carry it to the warmblood").Do("pour", 2.4f, "Putting down his hay", 0.75f).Look(5.9f, 9.6f).Hold("") } },
                    new Step("Feed the morning grain") { act = "Scoop the grain", o = 4.4f, s = -6f, legs = new[] {
                        L.At(3.6f, -5.7f).Do("scoop", 2.5f, "Scooping grain into a bucket", 0.8f).Look(4.4f, -6f).Hold("bucket"),
                        L.At(7f, 3f).Say("Pour the lesson horse his grain").Do("pour", 2.4f, "Pouring the grain", 0.75f).Look(5.9f, 3.6f),
                        L.At(7f, 9f).Say("And the warmblood his").Do("pour", 2.4f, "Pouring the grain", 0.75f).Look(5.9f, 9.6f).Hold("") } },
                    new Step("Fill the water buckets") { act = "Dip a bucket", o = 5f, s = 11.5f, legs = new[] {      // at the trough's near side: from o 6.3 your hands dipped into the air a meter short of it (build 3770)
                        L.At(5.85f, 11.5f).Do("scoop", 2.5f, "Filling the bucket at the trough", 0.6f).Look(5f, 11.5f).Hold("bucket"),
                        L.At(7f, 9f).Say("Water the warmblood").Do("pour", 2.8f, "Filling his water bucket", 0.75f).Look(5.9f, 9.6f),
                        L.At(5.85f, 11.5f).Say("Fill the bucket again").Do("scoop", 2.5f, "Filling the bucket at the trough", 0.6f).Look(5f, 11.5f),
                        L.At(7f, 3f).Say("Water the lesson horse").Do("pour", 2.8f, "Filling his water bucket", 0.75f).Look(5.9f, 3.6f).Hold("") } },
                    new Step("Brush the lesson horse") { act = "Take the brush", o = 5.8f, s = 2f, legs = new[] {
                        L.At(7f, 2.7f).Say("Brush his neck and shoulder").Do("brush", 4f, "Brushing his neck", 1.25f).Look(5.8f, 2.7f),
                        L.At(7f, 1.2f).Say("Now his back and quarters").Do("brush", 4f, "Brushing his back", 1.3f).Look(5.8f, 1.2f) } },
                    new Step("Warm up the warmblood for its rider") { act = "Untie him", o = 5.8f, s = 8f, legs = new[] {
                        L.Here().Then("take"),
                        L.At(16f, 8f).Say("Lead him out into the yard"),
                        L.At(16f, -1f).Say("Walk him along the yard"),
                        L.At(7.4f, 8f).Say("Bring him back to his rail").Then("tie") } } } },
            new Job { id = "ponyrides", title = "Pony rides", at = HorsePlaza, level = 1, pay = 40, xp = 4, riding = true, open = 10f, close = 18f, hours = 2f,
                blurb = "People all over the city pay to ride your horse. Owning a pony pays extra; bringing it pays more.",
                // A child waits for a ride at every stop (B1413).
                steps = new[] { new Step("Give a child a ride at Carousel Plaza", Carousel) { act = "Lift her up", actor = "girl", legs = PonyRide("her") },
                    new Step("Give a ride in Central Park", Park) { act = "Lift him up", actor = "boy", legs = PonyRide("him") },
                    new Step("Give a ride outside the Public Library", Library) { act = "Lift her up", actor = "girl2", legs = PonyRide("her") },
                    new Step("Give a ride at Market Hall", MarketHall) { act = "Lift him up", actor = "boy2", legs = PonyRide("him") },
                    new Step("Give a ride at the Canal Bridge", Canal) { act = "Lift her up", actor = "girl", legs = PonyRide("her") },
                    new Step("Give a last ride at the plaza", HorsePlaza) { act = "Lift him up", actor = "boy", legs = PonyRide("him") } } },
            new Job { id = "delivery", title = "Delivery rider", at = FeedStore, level = 2, pay = 50, xp = 5, riding = true, open = 8f, close = 19f, hours = 2f,
                blurb = "Deliver hay and grain to the city's barns and hot food to people, from your saddlebags.",
                steps = new Step[0] },         // built fresh each day (StartShift)
            new Job { id = "steward", title = "Stadium shop steward", at = Stadium, level = 3, pay = 55, xp = 5, open = 12f, close = 22f, hours = 2f,
                blurb = "Work the fan shop at the City Stadium, selling sports gear.",
                // At Marcus's two-tent fan stall (JobsBuild "stadium": tents at 12 out, 14 and 19.5 to the side), fans at its counters.
                // You work behind the counters (toward the stadium wall); the fans come up to them from the street side.
                steps = new[] { new Step("Set out the stall") { act = "Set out the caps", o = 12.6f, s = 14f, legs = new[] {      // within arm's reach of the counter (o 12.25): from o 11.7 your hands reached into the air short of it (build 3757). The tent has no shutters to roll: the hands reached into the air (build 3743)
                        L.At(12.25f, 14f).Do("counter", 4f, "Laying out the caps and scarves", 1f).Look(12.9f, 14f) } },
                    new Step("Sell a team jersey") { act = "Serve the fan", actor = "fan1", o = 14.6f, s = 14f, turn = 180f, legs = new[] {
                        L.At(12.25f, 14f).Say("Fold a jersey for the fan").Do("counter", 3f, "Folding the jersey", 1f).Look(12.9f, 14f).Hold("bag").Then("come"),
                        L.At(12.25f, 14f).Do("give", 2.6f, "Handing over the jersey", 1.05f).Look(12.9f, 14f).Hold("").Then("leave") } },
                    new Step("Restock the caps and scarves") { act = "Fetch the box", o = 12.6f, s = 19.5f, legs = new[] {
                        L.At(12.2f, 16.5f).Do("low", 2f, "Lifting the box", 0.5f).Look(12.6f, 15.4f).Hold("crate"),
                        L.At(12.25f, 19.5f).Say("Carry it to the second counter").Do("counter", 4f, "Stacking caps and scarves", 1f).Look(12.9f, 19.5f).Hold("") } },
                    new Step("Sell a signed ball") { act = "Serve the fan", actor = "fan2", o = 14.6f, s = 19.5f, turn = 180f, legs = new[] {
                        L.At(12.25f, 19.5f).Say("Take the signed ball from its box").Do("counter", 3f, "Packing the ball", 1f).Look(12.9f, 19.5f).Hold("bag").Then("come"),
                        L.At(12.25f, 19.5f).Do("give", 2.6f, "Handing over the ball", 1.05f).Look(12.9f, 19.5f).Hold("").Then("leave") } },
                    new Step("Count the cash register with Marcus") { act = "Open the register", o = 12.6f, s = 12f, legs = new[] {
                        L.At(12.25f, 12.8f).Do("counter", 5f, "Counting the cash register", 1f).Look(12.9f, 13.4f) } } } },
            new Job { id = "ranger", title = "Park ranger", at = Park, level = 4, pay = 60, xp = 6, riding = true, open = 7f, close = 19f, hours = 2f, spread = 1f,
                blurb = "Ride around Central Park making sure everyone is safe.",
                // Real people and things on the park loop (B1413; user: "--but there was no one to tell these things").
                steps = new[] { new Step("Check the pond path") { o = 26f, s = 0f },
                    new Step("Find the lost child") { act = "Talk to her", actor = "girl", then = "follow", o = 14f, s = 24f, legs = new[] { L.Here().Wait(2.5f, "Talking to her") } },
                    new Step("Take her to her mother") { act = "Reunite them", actor = "mom", then = "reunite", o = -14f, s = 26f, legs = new[] { L.Here().Wait(2f, "Bringing her to her mother") } },
                    new Step("Ask the cyclist to slow down") { act = "Call out to him", actor = "cyclist", then = "ride", o = 4f, s = 30f, legs = new[] { L.Here().Beside(3f, "Riding beside him") } },
                    new Step("Check on the picnic lawn") { act = "Say hello", actor = "picnic", o = -14f, s = -25f, turn = 0f, legs = new[] { L.Here().Wait(2.5f, "Checking on the picnic") } },
                    // On foot: you get off, take hold of the branch and drag it into the grass yourself.
                    new Step("Move the fallen branch off the bridle path") { act = "Grab the branch", actor = "branch", foot = true, o = 15f, s = -24f, turn = 0f, legs = new[] {
                        L.Here().Then("drag"), L.Here(0f, 5f).Say("Drag it off the path into the grass").Then("drop") } },
                    new Step("Report back to Dale") { act = "Report in", o = 0f, s = -40f, legs = new[] { L.Here().Wait(2f, "Reporting to Dale") } } } },
            new Job { id = "tour", title = "Tour guide", at = HorsePlaza, level = 4, pay = 75, xp = 6, riding = true, open = 10f, close = 20f, hours = 3f,
                blurb = "Lead tourists around the city on horseback and teach them about its buildings.",
                steps = new[] {
                    new Step("Lead the tour to the Canal Bridge", Canal, "\"The Canal Bridge is the city's oldest crossing. Barges once brought hay under it for ten thousand working horses.\""),
                    new Step("Lead the tour to the Lantern District", Lantern, "\"The Lantern District was built by the city's first traders. Every paper lantern over the lane is made in the shop by the gate.\""),
                    new Step("Lead the tour to the Grand Theater", Theater, "\"The Grand Theater has staged horse shows since it opened. Its stage floor is built to carry them.\""),
                    new Step("Lead the tour to St. Mary's Cathedral", Cathedral, "\"St. Mary's bells rang to call the horse-drawn fire wagons. The old hitching rings are still in the wall.\""),
                    new Step("Lead the tour to the Liberty Monument", Monument, "\"The Liberty Monument marks where the old post road entered the city. Riders changed horses here.\""),
                    new Step("Lead the tour to the City Museum", Museum, "\"The City Museum keeps the last horse-drawn streetcar that ran these streets, harness and all.\""),
                    new Step("Bring the tour back to the plaza", HorsePlaza, "\"And the Horse and Rider statue honors every horse that built this city. Thank you for riding along!\"") } },
            new Job { id = "instructor", title = "Riding instructor's assistant", at = Equestrian, level = 5, pay = 70, xp = 7, riding = true, open = 9f, close = 18f, hours = 3f,
                blurb = "Help a rider train at the city barns: ride each exercise with her, then see her do it.",
                // Each task is a ride that you and your student Lily both do (JobLesson, B1810): from the yard to the indoor
                // arena, then in its ring, clear of the jumps (B1586). The spots are where the rides begin.
                steps = new[] { new Step("Lead Lily to the arena at a walk") { act = "Lead Lily", ride = 0, o = 12.5f, s = -3f },
                    new Step("Show Lily a trot circle") { act = "Start the circle", ride = 1, o = 15f, s = -48f, indoors = true },
                    new Step("Teach Lily to halt") { act = "Start the halt", ride = 2, o = 34f, s = -47f, indoors = true },
                    new Step("Lead Lily over the ground poles") { act = "Lead Lily over", ride = 3, o = 53f, s = -56f, indoors = true },
                    new Step("Show Lily a balanced canter") { act = "Start the canter", ride = 4, o = 15f, s = -67.6f, indoors = true } } },
            new Job { id = "vetassist", title = "Vet assistant", at = VetClinic, level = 6, pay = 80, xp = 8, open = 9f, close = 17f, hours = 2f,
                blurb = "Vera, the city vet, teaches you to care for sick horses and pets. You are paid for every treatment.",
                // The patients you see outside the clinic: the mare at the rail and the pony by the planter (JobHorses
                // spots 1 and 6), and a barn kitten by the basket (B1413).
                steps = new[] {
                    new Step("Walk the mare with colic", "Vera: \"Keep a colicky horse walking and never let it roll. She's easing already.\"") { act = "Untie her", o = 2.3f, s = -4.6f, legs = new[] {
                        L.Here().Then("take"),
                        L.At(4.8f, 4f).Say("Walk her along the curb"),
                        L.At(4.8f, -13f).Say("Turn and walk her back"),
                        L.At(2.4f, -2f).Say("Bring her back to the rail").Then("tie") } },
                    new Step("Bandage the pony's cut leg", "Vera: \"Clean it, pad it, wrap it firm but never tight. He'll be sound in a week.\"") { act = "Kneel by the pony", o = 1.5f, s = 0.3f, legs = new[] {
                        // On the shop side of the pony: the street side (o 2.7) stood you off the curb against a parked car (build 3686's stills).
                        L.At(0.5f, 0.5f).Do("low", 6f, "Wrapping the bandage", 0.4f).Look(1.5f, 0.7f).With("bandage") } },
                    new Step("Feed the barn kitten by hand", "Vera: \"Little and often, and keep her warm. Listen to that purr.\"  Healed.") { act = "Feed her", actor = "kitten", o = 1.7f, s = -8.6f, turn = 200f, legs = new[] {
                        L.Here().Do("low", 5f, "Feeding her by hand", 0.3f) } },
                    new Step("Soak the mare's sore hoof", "Vera: \"Warm salt water draws an abscess out. Feel how the heat in the hoof has gone?\"") { act = "Fetch warm water", o = 2.3f, s = -4.6f, legs = new[] {
                        L.At(1.1f, -7.6f).Say("Fill a bucket at the trough").Do("scoop", 2.5f, "Filling the bucket", 0.6f).Look(2.3f, -7.6f).Hold("bucket"),      // from the sidewalk, not the crosswalk
                        L.At(1.3f, -4.8f).Say("Carry it to the mare").Do("low", 5f, "Soaking the hoof", 0.4f).Look(2.3f, -4.6f).Hold("") } },
                    new Step("Give the pony his medicine", "Vera: \"Hide the pill in a carrot and praise him after. That leg will stay clean.\"  Healed.") { act = "Take the carrot", o = 1.5f, s = 0.3f, legs = new[] {
                        L.At(0.5f, 1.1f).Do("give", 4f, "Offering the carrot", 0.85f).Look(1.5f, 1.3f) } },
                    new Step("Listen to the mare's heart", "Vera: \"Slow and steady. She can go home tonight.\"  Healed.") { act = "Take the stethoscope", o = 2.3f, s = -4.6f, legs = new[] {
                        L.At(1.3f, -4.8f).Do("listen", 5f, "Listening to her heart", 1.15f).Look(2.3f, -4.4f) } } } },
            // B1422 (user, Dec 25, 2026: "add city job as a farrier"): shoe the horse tied at Finn's rail (JobHorses spot 7),
            // shaping the shoe at the anvil on the sidewalk (JobsBuild "farrier").
            new Job { id = "farrier", title = "Farrier", at = Farrier, level = 3, pay = 65, xp = 6, open = 8f, close = 18f, hours = 2f,
                blurb = "Shoe city horses at Finn's Farrier: trim the hooves, shape the shoes at the anvil and nail them on.",
                steps = new[] {
                    // Hoof work at the near foreleg, facing his tail with the folded hoof in your hands: HoofHeld folds it back from the
                    // knee to about (2.05, -4.8), 0.55 m up (build 3766: you stood a step off with the hoof held up by nobody).
                    new Step("Pick up the horse's front hoof", "Finn: \"Run your hand down the leg and lean on his shoulder. He'll give it to you.\"") { act = "Pick up the hoof", o = 2.3f, s = -5.3f, legs = new[] {
                        L.At(1.6f, -4.5f).Do("low", 3.5f, "Lifting the hoof", 0.55f).Look(2.05f, -4.8f).Hoof() } },
                    new Step("Pull the old shoe", "Finn: \"Open the clinches first, then lever it off heel to toe.\"") { act = "Pull the shoe", o = 2.3f, s = -5.3f, legs = new[] {
                        L.At(1.6f, -4.5f).Do("low", 4.5f, "Levering off the old shoe", 0.55f).Look(2.05f, -4.8f).Hoof() } },
                    new Step("Trim and rasp the hoof", "Finn: \"Take off just the new growth and keep it level. Never into the white line.\"") { act = "Trim the hoof", o = 2.3f, s = -5.3f, legs = new[] {
                        L.At(1.6f, -4.5f).Do("low", 5f, "Rasping the hoof level", 0.55f).Look(2.05f, -4.8f).With("rasp").Hoof() } },
                    new Step("Shape the new shoe at the anvil", "Finn: \"Hot shoe, a few blows on the horn, and check it against the hoof.\"") { act = "Take the hammer", o = 1.4f, s = -0.8f, legs = new[] {
                        L.At(2.0f, -0.8f).Do("hammer", 6f, "Hammering the shoe", 0.92f).Look(1.4f, -0.8f) } },
                    new Step("Fit and nail on the shoe", "Finn: \"Nails angle out through the wall, then clinch them over. Neat job.\"") { act = "Fit the shoe", o = 2.3f, s = -5.3f, legs = new[] {
                        L.At(1.6f, -4.5f).Do("nail", 5.5f, "Nailing on the shoe", 0.55f).Look(2.05f, -4.8f).Hoof() } },
                    new Step("Walk him out and check he's sound", "Finn: \"Even on all four. He's good for another six weeks.\"") { act = "Untie him", o = 2.3f, s = -5.3f, legs = new[] {
                        L.Here().Then("take"),
                        L.At(4.8f, -13f).Say("Walk him along the curb"),
                        L.At(4.8f, 2f).Say("Turn and walk him back"),
                        L.At(2.4f, -3.4f).Say("Bring him back to the rail").Then("tie") } } } },
            // B1685 (user, Dec 26, 2026: "Yes, both, plus some associated buildings there"): the grape harvest at Ridge
            // Vineyard, fall only. The pickers stand at the first row of vines; the press is in the winery.
            new Job { id = "harvest", title = "Grape harvester", at = Vineyard, level = 1, pay = 45, xp = 5, open = 7f, close = 17f, hours = 2f,
                season = Rider.Seasons.Season.Fall,
                blurb = "Bring in the fall harvest at Ridge Vineyard: cut grapes, carry the crates and work the press.",
                steps = new[] {
                    new Step("Take a crate from Elena", "Elena: \"Only the dark bunches. Leave the green ones for the birds.\"") { act = "Take a crate", o = 4.5f, s = 3f, legs = new[] {
                        L.Here().Do("give", 2f, "Taking a crate", 1f).Hold("crate") } },
                    new Step("Cut grapes beside Rosario", "Rosario: \"Hold the bunch in your palm and snip the stem. Never pull.\"") { act = "Cut the grapes", actor = "picker1", o = -40.9f, s = -12f, turn = 180f, legs = new[] {
                        L.Here(0f, 1.3f).Do("high", 5f, "Cutting grapes", 1.25f).Look(-43f, -10.7f) } },
                    new Step("Fill your crate down the row with Ben", "Ben: \"That's a full one. Bend your knees when you lift it.\"") { act = "Fill the crate", actor = "picker2", o = -40.9f, s = -28f, turn = 180f, legs = new[] {
                        L.Here(0f, 1.3f).Do("high", 5f, "Filling the crate", 1.2f).Look(-43f, -26.7f) } },
                    new Step("Load the crate on the grape cart", "One more crate on the cart. The bees come along for the ride.") { act = "Load the crate", o = 3.0f, s = -7.4f, legs = new[] {
                        // At the open back of the cart's bed (the GrapeCart at o 4.5, s -6.5, turned 300, its shafts toward +o):
                        // at o 6.2 you stood between the shafts (build 3757), and its sides have the wheels.
                        L.At(3.0f, -7.4f).Do("give", 2.5f, "Lifting the crate onto the cart", 1f).Look(3.72f, -6.95f).Hold("") } },
                    new Step("Sort the grapes in the winery", "You pick out the leaves and stems until only grapes are left.") { act = "Sort the grapes", o = -9.3f, s = -1.45f, indoors = true, legs = new[] {
                        // At the winery's racking table (ridge_art.winery, Blender (2.2, 0.3): o -8.8, s -2.2), where a crate waits.
                        L.Here().Do("counter", 5f, "Picking out leaves and stems", 0.95f).Look(-9.3f, -2.2f) } },
                    new Step("Tip the grapes into the press", "Sweet dark juice runs into the tub.") { act = "Tip them in", o = -3.9f, s = 1.6f, indoors = true, legs = new[] {
                        L.Here().Do("pour", 3.5f, "Tipping the grapes into the press", 1f) } },
                    new Step("Report to Elena", "Elena: \"A good day's picking. Have a glass of juice in the farm shop, you've earned it.\"") { act = "Report in", o = 4.5f, s = 3f, legs = new[] {
                        L.Here().Wait(2f, "Talking with Elena") } } } },
            // B1812 (user, Dec 27, 2026: "another job: horse cart driver, you buy a cart to do it at Mark's ... you can then take
            // people to different places, you get paid based on how far the ride is and for doing the job").
            new Job { id = CartJob, title = "Horse cart driver", at = Station, level = 1, pay = 40, xp = 6, riding = true, open = 7f, close = 22f, hours = 4f,
                blurb = "Your horse pulls your own cart: pick people up and drive them across the city. Each ride pays by its length.",
                steps = new Step[0] },         // new passengers every shift (CartRound)
            new Job { id = "police", title = "Mounted police officer", at = Police, level = 10, pay = 120, xp = 10, riding = true, open = 8f, close = 20f, hours = 3f,
                blurb = "Ride around the city as a police officer, keeping its streets safe.",
                steps = new[] { new Step("Patrol past Market Hall", MarketHall), new Step("Patrol past the Canal Bridge", Canal), new Step("Patrol the Lantern District", Lantern),
                    new Step("Patrol past the Courthouse", Courthouse), new Step("Patrol past the Grand Theater", Theater), new Step("Patrol past the City Bank", Bank),
                    new Step("Report back at the station", Police) { act = "Report to Rivera", legs = new[] { L.Here().Wait(2f, "Reporting to Rivera") } } } },
        };

        /// <summary>A pony ride: the child gets up behind your saddle, you walk the horse down the street and back at no more
        /// than a trot, and the child gets down again.</summary>
        static L[] PonyRide(string them) => new[] {
            L.Here().Then("come"),
            L.Here().Wait(2.5f, "Lifting " + them + " up").Then("up"),
            L.Here(0f, 14f).Say("Walk " + them + " down the street").Pace(4.6f),
            L.Here(0f, 0.01f).Say("Bring " + them + " back").Pace(4.6f).Wait(1.4f, "Helping " + them + " down").Then("down") };

        // What is said as each stop is done, for jobs whose steps have no line of their own: every job sounds like itself.
        static readonly Dictionary<string, string[]> DoneLines = new Dictionary<string, string[]>
        {
            { "stablehand", new[] { "Hannah: \"Fresh bedding, nice and deep. Good work.\"", "The horses tuck into the hay.", "Hannah: \"Grain's in. Watch the gray, she bolts it.\"",
                "Every bucket full to the brim.", "The lesson horses shine.", "Hannah: \"He's loose and ready. Thanks!\"" } },
            { "ponyrides", new[] { "\"Again! Again!\"  +1 ride", "A grandma takes a photo.  +1 ride", "A little boy pats the neck and beams.  +1 ride",
                "A tip in the bucket.  +1 ride", "\"Best part of my day!\"  +1 ride", "The last rider waves goodbye.  +1 ride" } },
            { "delivery", new[] { "Signed for. Five stars.", "Order dropped off. \"Just in time!\"", "Lunches packed in the saddlebags.",
                "\"Still hot! Thank you.\"  Five stars.", "Delivered. A tip for the horse: a carrot.", "Delivered. \"Fastest delivery in the city!\"" } },
            { "steward", new[] { "Shutters up. Fans are already lining up.", "Sold: home team jersey.", "Shelves full again.",
                "Sold: a ball signed by the whole team.", "Register balanced to the coin." } },
            { "ranger", new[] { "All quiet by the pond.", "\"I can't find my mommy.\"  She takes hold of your stirrup and walks along with you.",
                "\"Mommy!\"  Reunited. Her mother thanks you twice.", "\"Sorry, ranger!\"  The cyclist slows right down and waves.",
                "The picnickers offer you a sandwich. All safe.", "You drag the branch into the grass. Bridle path clear. Back in the saddle!", "Dale: \"Quiet day. Just how we like it.\"" } },
            { "instructor", new[] { "Lily: \"We made it, and I kept him right behind you!\"", "Lily: \"Oh, I get it now! Look where you want to go.\"", "A clean halt, and he stands. Lily grins.",
                "Lily: \"Over every pole, and he never touched one!\"", "Lily: \"I cantered the whole way around! Can we do it again next week?\"" } },
            { "police", new[] { "A tourist asks for a photo with your horse.", "Traffic flows again at the bridge.", "The Lantern District is calm.",
                "A lost wallet turned in.", "All clear by the theater.", "Bank doors checked. All secure.", "Rivera: \"Good patrol, officer.\"" } },
        };

        // ------------------------------------------------------------------ the horse cart (B1812)

        const string CartJob = "cartdriver";
        /// <summary>The cart driver job is locked until you own a cart from Mark's.</summary>
        public static bool NeedsCart(Job j) => j.id == CartJob && !HorseCart.Owned;

        /// <summary>A ride pays 2 coins for every 100 yards along the streets, and never less than 5.</summary>
        public static int Fare(float meters) => Mathf.Max(5, Mathf.RoundToInt(meters / 91.44f * 2f));
        /// <summary>The city's streets run along x and z, so a ride is as long as both added up.</summary>
        static float Streets(Place a, Place b) => Mathf.Abs(a.x - b.x) + Mathf.Abs(a.z - b.z);

        const int Trips = 4;

        /// <summary>Four trips, new each shift: each passenger waits by the door where the last one got off.</summary>
        static Step[] CartRound(int seed)
        {
            var rnd = new System.Random(seed * 7919 + 41);
            var to = new List<Place> { Hospital, Monument, Museum, Theater, Courthouse, Library, MarketHall, Cathedral, Bank, Canal, Lantern, Carousel, Apartments };
            var people = new List<(string who, string with, string them, string[] says)> {
                ("cust1", null, "her", new[] { "\"{0}, please. And no hurry, I like the view from up here.\"", "\"What a smooth ride! Thank you.\"" }),
                ("cust2", null, "him", new[] { "\"{0}, driver. I haven't ridden in a cart since I was a boy.\"", "\"Better than any taxi. Thanks!\"" }),
                ("cust3", null, "him", new[] { "\"To {0}, if your horse doesn't mind.\"", "\"Right to the door. Give that horse a carrot.\"" }),
                ("mom", "girl", "them", new[] { "\"{0}, please. She has waited all day for a ride like this!\"", "\"Bye, horsey!\"  The girl waves the whole way to the door." }) };
            var round = new List<Step>();
            Place at = Station;
            for (int i = 0; i < Trips; i++)
            {
                int k = rnd.Next(people.Count);
                var p = people[k];
                people.RemoveAt(k);
                // Somewhere new, a few blocks off: 270 to 760 yards by street, else whichever is nearest to that.
                Place? go = null;
                var near = new List<Place>();
                foreach (var t in to) { float d = Streets(at, t); if (d >= 250f && d <= 700f) near.Add(t); }
                if (near.Count > 0) go = near[rnd.Next(near.Count)];
                else { float best = float.MaxValue; foreach (var t in to) { float d = Mathf.Abs(Streets(at, t) - 475f); if (d < best) { best = d; go = t; } } }
                Place end = go.Value;
                to.RemoveAll(t => t.name == end.name);
                float far = Streets(at, end);
                int fare = Fare(far);
                string named = The(end.name);
                round.Add(new Step($"Pick up {(p.with != null ? "two passengers" : "a passenger")} at {The(at.name)}", at, string.Format(p.says[0], p.says[0].StartsWith("\"{0}") ? char.ToUpper(named[0]) + named.Substring(1) : named))
                    { act = "Help " + p.them + " up", actor = p.who, with = p.with, then = "board" });
                round.Add(new Step($"Drive {p.them} to {named}", end, $"Fare: {fare} coins for {Mathf.RoundToInt(far / 91.44f * 10f) * 10} yards.  {p.says[1]}")
                    { act = "Help " + p.them + " down", then = "alight", fare = fare });
                at = end;
            }
            return round.ToArray();
        }

        static string The(string place) => place.StartsWith("St.") || place == Station.name ? place : "the " + place;

        static string DoneLine(Job j, int i)
        {
            if (j == null || !DoneLines.TryGetValue(j.id, out var lines) || lines.Length == 0) return null;
            return lines[Mathf.Clamp(i, 0, lines.Length - 1)];
        }

        public static Job Find(string id) { foreach (var j in All) if (j.id == id) return j; return null; }

        // ------------------------------------------------------------------ saved state

        /// <summary>How many jobs you can hold at once (user, Dec 23, 2026: "2-3 jobs at a time can be had").</summary>
        public const int MaxJobs = 3;
        public static bool Has(Job j) => j != null && RanchStore.GetInt("job_has_" + j.id, 0) == 1;
        public static int HeldCount { get { int n = 0; foreach (var j in All) if (Has(j)) n++; return n; } }
        public static int Shifts(Job j) => RanchStore.GetInt("job_shifts_" + j.id, 0);
        public static int Earned(Job j) => RanchStore.GetInt("job_earned_" + j.id, 0);
        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : 1;
        /// <summary>No daily cap: as many shifts a day as fit in each job's hours (user, Dec 25, 2026: "you should be able
        /// to do as many job shifts in a day as you can fit in"; replaces the Dec 23 "1 shift total per day" rule).
        /// Kept for callers by reflection; always false.</summary>
        public static bool WorkedToday => false;

        /// <summary>Pay rises 5% every 3 shifts at the job, up to 50%.</summary>
        public static float Raise(Job j) => Mathf.Min(0.5f, 0.05f * (Shifts(j) / 3));
        public static int PayNow(Job j) => Mathf.RoundToInt(j.pay * (1f + Raise(j)));

        /// <summary>Your rank at a job, from the shifts worked there (no save key of its own):
        /// 0 to 4 New, 5 to 14 Trusted, 15 to 29 Senior, 30 and up Head.</summary>
        public static string Rank(Job j) => RankAt(Shifts(j));
        static string RankAt(int shifts) => shifts >= 30 ? "Head" : shifts >= 15 ? "Senior" : shifts >= 5 ? "Trusted" : "New";

        /// <summary>The rank as a job title, worded for each job ("Senior park ranger", "Sergeant").</summary>
        public static string RankTitle(Job j) => RankTitle(j, Rank(j));
        static string RankTitle(Job j, string rank)
        {
            string role = j.id switch
            {
                "ponyrides" => "pony ride leader",
                "instructor" => "instructor's assistant",
                "police" => "officer",
                _ => j.title.ToLowerInvariant(),
            };
            if (rank == "Head")
                switch (j.id)
                {
                    case "stablehand": return "Head groom";
                    case "steward": return "Head steward";
                    case "ranger": return "Head ranger";
                    case "tour": return "Head guide";
                    case "instructor": return "Riding instructor";
                    case "vetassist": return "Head vet technician";
                    case "farrier": return "Master farrier";
                    case "harvest": return "Harvest boss";
                    case CartJob: return "Head driver";
                    case "police": return "Sergeant";
                }
            return $"{rank} {role}";
        }

        static void Set(Job j, bool has)
        {
            RanchStore.SetInt("job_has_" + j.id, has ? 1 : 0);
            RanchStore.Flush();
        }

        // Ponies (Breeds/Resources/Breeds/breeds.json): the pony rides job pays more with one.
        static bool IsPony(RanchHorse h)
        {
            if (h == null) return false;
            string breed = Training.HorseTraining.BreedName(h);
            if (string.IsNullOrEmpty(breed)) return false;
            breed = breed.ToLowerInvariant();
            return breed.Contains("pony") || breed.Contains("shetland") || breed.Contains("connemara") || breed.Contains("welsh");
        }

        float ponyAt;
        bool ownPony;
        bool OwnPony()
        {
            if (Time.unscaledTime < ponyAt) return ownPony;
            ponyAt = Time.unscaledTime + 5f;
            ownPony = false;
            foreach (var h in Market.HorseList.Owned())           // a pony you sold no longer counts (B1855)
                if (!h.seaOnly && IsPony(h)) { ownPony = true; break; }
            return ownPony;
        }

        /// <summary>Pony rides: 25% more when you own a pony, 50% more when the horse you bring is one.</summary>
        float PonyBonus(Job j)
        {
            if (j.id != "ponyrides") return 0f;
            if (player != null && IsPony(player.Mount)) return 0.5f;
            return OwnPony() ? 0.25f : 0f;
        }

        /// <summary>Whether this job is there now: some work only in one season (the grape harvest).</summary>
        public static bool InSeason(Job j) => j.season == null || Rider.Seasons.Of(Day) == j.season.Value;

        /// <summary>Game days until the job's season begins; 0 while it lasts.</summary>
        static int DaysToSeason(Job j)
        {
            int n = 0;
            while (n < 200 && j.season != null && Rider.Seasons.Of(Day + n) != j.season.Value) n++;
            return n;
        }

        /// <summary>Why a shift of this job cannot start now, or null when it can.</summary>
        public string Refusal(Job j)
        {
            if (RanchWallet.Level < j.level) return $"{j.title} needs level {j.level}. You are level {RanchWallet.Level}.";
            if (NeedsCart(j)) return "You need a horse cart for this job. Mark sells one at his Equipment shop.";
            if (!InSeason(j)) return $"The grape harvest is in {Rider.Seasons.Name(j.season.Value).ToLowerInvariant()}. It starts in {DaysToSeason(j)} day{(DaysToSeason(j) == 1 ? "" : "s")}.";
            if (RanchClock.Instance == null) return "Shifts follow the city clock, which isn't running here.";
            if (!RanchClock.OpenFor(j.open, j.close, j.hours))
            {
                var c = RanchClock.Instance;
                if (c != null && c.hour >= j.open && c.hour < j.close) return $"Too late to start a {Hours(j.hours)} shift. Shifts start {RanchClock.HourText(j.open)} to {RanchClock.HourText(j.close - j.hours)}.";
                return $"{j.title} shifts run {RanchClock.HourText(j.open)} to {RanchClock.HourText(j.close)}.";
            }
            if (j.riding)
            {
                if (player == null || !player.Riding) return "This is a riding job. Come on your horse.";
                var n = player.Mount.Needs;
                if (n != null && !n.Fit) return (n.displayName ?? "Your horse") + " needs feed and water before a shift.";
            }
            else if (player != null && player.Riding) return "This job is done on foot. Get off your horse first.";
            return null;
        }

        static string Hours(float h) => Mathf.Approximately(h, 1f) ? "1-hour" : $"{h:0.#}-hour";

        // ------------------------------------------------------------------ a shift

        class Stop { public string what, tip, act, actor, then; public float turn = float.NaN; public Vector3 pos; public bool ground, indoors; public JobActor who, who2; public int ride = -1, fare; public string with; public L[] legs; public bool foot; public float so, ss; public Place at; }

        Job shift;
        readonly List<Stop> stops = new List<Stop>();
        int next;
        float endsAt;           // in game hours from day 0 (day * 24 + hour)
        JobTask task;           // a stop being done by hand, leg by leg (JobTask)
        JobLesson lesson;       // the riding instructor's assistant: the ride you and your student do (B1810)
        Stop ready;             // the stop whose button is showing (you are at it), or null
        JobActor follower;      // the lost child walking with you to her mother
        float bonus;            // the pony bonus, fixed when the shift starts
        int fares;              // coins the cart's passengers paid on this shift, already in your purse (B1812)
        int tips;               // coins tipped on this shift (ShiftMoments, at most one tip a shift), paid unscaled at the end

        static float Now => RanchClock.Instance != null ? RanchClock.Instance.day * 24f + RanchClock.Instance.hour : Time.time / RanchClock.SecondsPerHour;

        public static bool OnShift => Instance != null && Instance.shift != null;

        // ------------------------------------------------------------------ coworkers

        /// <summary>The coworkers at the workplaces (Jobs/Editor/JobsBuild places them) and the jobs they run:
        /// their own hello, then what to do next, read from your saved jobs and the game clock (B748).</summary>
        static readonly Dictionary<string, (string hello, string[] jobs)> Coworkers = new Dictionary<string, (string, string[])>
        {
            { "Hannah", ("I'm Hannah, I run the barns at the Equestrian Center. Forty stalls don't muck themselves.", new[] { "stablehand", "instructor" }) },
            { "Theo", ("Theo. I take visitors around the city on horseback, and give the little ones pony rides here at the plaza.", new[] { "ponyrides", "tour" }) },
            { "Dev", ("Dev, dispatch. Hay and grain go out to the barns, lunches go out from Leo's. Somebody has to ride them over.", new[] { "delivery" }) },
            { "Marcus", ("Marcus. I run the fan stall on game days: caps, scarves, foam fingers.", new[] { "steward" }) },
            { "Dale", ("Dale, park ranger. I ride the loop around Central Park and keep an eye on folks.", new[] { "ranger" }) },
            { "Elena", ("Elena. My grandmother planted these rows, and I make the juice and the wine. Fresh grapes and jelly are in the farm shop across the yard.", new[] { "harvest" }) },
            { "Rivera", ("Officer Rivera, mounted unit. A horse sees over the crowd, and the crowd sees us.", new[] { "police" }) },
        };

        /// <summary>What a coworker says when you talk to them, or null for anyone else. Called by
        /// Ranch.RanchQuests (by reflection) so coworkers talk about their job, not ask ranch favors.</summary>
        public static string CoworkerLine(string name)
        {
            if (name == null || !Coworkers.TryGetValue(name, out var c)) return null;
            Job held = null, first = null;
            foreach (var id in c.jobs)
            {
                var j = Find(id);
                if (j == null) continue;
                if (first == null) first = j;
                if (Has(j) && (held == null || (!RanchClock.OpenFor(held.open, held.close, held.hours) && RanchClock.OpenFor(j.open, j.close, j.hours)))) held = j;
            }
            if (first == null) return c.hello;
            if (Instance != null && Instance.shift != null)
                return Array.IndexOf(c.jobs, Instance.shift.id) >= 0
                    ? "You're on the clock. Follow the gold coin on your screen to the next stop."
                    : $"Busy with your {Instance.shift.title.ToLower()} shift? Come back when you're done.";
            if (!InSeason(held ?? first))
            {
                int days = DaysToSeason(held ?? first);
                return $"{c.hello} The harvest starts in {days} day{(days == 1 ? "" : "s")}. We need every pair of hands then.";
            }
            if (held == null)
            {
                int lvl = RanchWallet.Level;
                Job pick = null;
                foreach (var id in c.jobs) { var j = Find(id); if (j != null && lvl >= j.level) { pick = j; break; } }
                if (pick == null)
                    return $"{c.hello} Come back at level {first.level} and I'll have work for you.";
                return $"{c.hello} We pay {PayNow(pick)} coins a shift for a {pick.title.ToLower()}. Take the job on the Jobs page in the three-dot menu.";
            }
            if (!RanchClock.OpenFor(held.open, held.close, held.hours))
                return $"{c.hello} {held.title} shifts start {RanchClock.HourText(held.open)} to {RanchClock.HourText(held.close - held.hours)}. See you then.";
            // Old hands get a warmer hello than the introduction (job ranks, from shifts worked).
            string rank = Rank(held);
            string greet = rank == "Head" ? "Good to see you, boss." : rank == "Senior" ? "Good to have you on, you know the ropes by now." : c.hello;
            return $"{greet} Ready when you are. Press Start shift by the door{(held.riding ? ", and bring your horse" : "")}.";
        }

        /// <summary>Unloading at a barn: your horse stands while you empty the saddlebags.</summary>
        static L[] Unload(string what) => new[] { L.Here().Wait(4f, "Unloading " + what) };

        // The delivery round: feed to two barns, then lunch orders from the diner to three customers, new each day.
        static Step[] DeliveryRound(int day)
        {
            var rnd = new System.Random(day * 7919 + 17);
            var barns = new List<Step> {
                new Step("Deliver hay bales to the Equestrian Center", Equestrian) { act = "Unload the hay", legs = Unload("the hay") }, new Step("Deliver grain to the City Horse Market", HorseMarket) { act = "Unload the grain", legs = Unload("the grain") },
                new Step("Deliver pony feed to the City Zoo", Zoo) { act = "Unload the feed", legs = Unload("the feed") }, new Step("Deliver oats to the police stables", Police) { act = "Unload the oats", legs = Unload("the oats") } };
            var people = new List<Step> {
                new Step("Deliver lunch to the Courthouse", Courthouse), new Step("Deliver lunch to the Public Library", Library),
                new Step("Deliver lunch to Union Station", Station), new Step("Deliver lunch to the Riverside Apartments", Apartments),
                new Step("Deliver lunch to the City Hospital", Hospital), new Step("Deliver lunch to the City Bank", Bank) };
            var round = new List<Step>();
            for (int i = 0; i < 2; i++) { int k = rnd.Next(barns.Count); round.Add(barns[k]); barns.RemoveAt(k); }
            round.Add(new Step("Pick up the lunch orders at Leo's Diner", Diner) { act = "Pick up the orders", legs = new[] { L.Here().Wait(3f, "Packing the lunches in your saddlebags") } });
            // A customer waits at each door for the order (B1413).
            for (int i = 0; i < 3; i++) { int k = rnd.Next(people.Count); var st = people[k]; st.act = "Call the customer"; st.actor = "cust" + (i + 1);
                st.legs = new[] { L.Here().Then("come"), L.Here().Wait(4.5f, "Handing over the lunch").Then("leave") }; round.Add(st); people.RemoveAt(k); }
            return round.ToArray();
        }

        void StartShift(Job j)
        {
            stops.Clear();
            next = 0;
            tips = 0;
            fares = 0;
            var steps = j.id == "delivery" ? DeliveryRound(Day * 13 + Shifts(j)) : j.id == CartJob ? CartRound(Day * 17 + Shifts(j)) : j.steps;      // a new round for every shift, not only every day
            var ring = j.id == "ranger" ? ParkLoop : Spots;
            int spot = 0;
            foreach (var st in steps)
            {
                Vector3 pos;
                Place door = st.place ?? j.at;
                float so, ss = 0f;
                if (st.then == "board") { so = 2.5f; ss = 3f; }           // waiting on the sidewalk by the door
                else if (st.then == "alight") so = 7f;
                else if (st.place != null) so = st.place.Value.name == Park.name ? 0f : 8f;
                else if (st.o != null) { so = st.o.Value; ss = st.s ?? 0f; }
                else { var s = ring[spot++ % ring.Length]; so = s.o * j.spread; ss = s.s * j.spread; }
                pos = door.At(so, ss);
                stops.Add(new Stop { what = st.what, tip = st.tip, pos = pos, act = st.act, actor = st.actor, then = st.then, turn = st.turn, indoors = st.indoors, ride = st.ride, with = st.with, fare = st.fare,
                    legs = st.legs, foot = st.foot, so = so, ss = ss, at = door });
            }
            shift = j;
            ready = null;
            follower = null;
            var cast = JobActors.Find();
            if (cast != null) cast.HideAll();
            Stage(0);
            if (task == null) task = GetComponent<JobTask>() ?? gameObject.AddComponent<JobTask>();
            task.Stop();
            if (j.id == CartJob) TakeCart();
            if (j.id == "tour") JobTourists.Start(player != null ? player.transform : transform, Day * 31 + Shifts(j));    // tourists ride along (B1413)
            if (lesson != null) lesson.Stop();
            lesson = null;
            if (j.id == "instructor")
            {
                lesson = new JobLesson(player != null ? player.transform : transform);
                var poles = cast != null ? cast.Get("poles") : null;
                if (poles != null) poles.Show(new Vector3(JobLesson.Poles.x, 0f, JobLesson.Poles.y), JobLesson.PolesYaw);
            }
            bonus = PonyBonus(j);
            // Time for the round: the job's hours, or more when its stops are far apart. A long
            // pony-ride loop can take more than the job's two (B748 review): allow the route at an easy canter
            // (8 m/s riding, 3.2 m/s on foot) plus 15 s a stop, with a third to spare, and never past 11:45 PM.
            float route = 0f;
            Vector3 from = j.at.At(0f, 0f);
            float work = 0f;        // the seconds the stops' own tasks take (JobTask)
            foreach (var st in stops) { route += Vector2.Distance(new Vector2(from.x, from.z), new Vector2(st.pos.x, st.pos.z)); from = st.pos; work += JobTask.Seconds(st.legs); }
            float needH = (route / (j.id == CartJob ? 5f : j.riding ? 8f : 3.2f) + 15f * stops.Count + work) * 1.3f / RanchClock.SecondsPerHour;
            float hours = Mathf.Max(j.hours, needH);
            if (RanchClock.Instance != null) hours = Mathf.Min(hours, Mathf.Max(j.hours, 23.75f - RanchClock.Instance.hour));
            endsAt = Now + hours;
            RanchHud.MenuOpen = false;
            pageOpen = false;
            string extra = bonus >= 0.5f ? "  Pony bonus: +50%." : bonus > 0f ? "  Pony owner bonus: +25%." : "";
            Say($"Shift started: {j.title}. {stops.Count} stops, {Hours(Mathf.Round(hours * 2f) / 2f)} shift.{extra}", 4f);
        }

        void EndShift(string why)
        {
            var j = shift;
            if (j == null) return;
            shift = null;
            int done = next, total = Mathf.Max(1, stops.Count);
            int pay = Mathf.RoundToInt(PayNow(j) * (1f + bonus) * done / (float)total);
            int xp = done == total ? j.xp : Mathf.RoundToInt(j.xp * done / (float)total);
            int tipped = tips;  // tips are paid on top, not scaled by stops done
            tips = 0;
            string note = pay > 0 || xp > 0 ? RanchWallet.Earn(pay, xp) : "no pay";
            if (tipped > 0)
            {
                RanchWallet.Earn(tipped, 0);
                note = (pay > 0 || xp > 0 ? note + ", " : "") + $"plus {tipped} coins in tips";
            }
            if (fares > 0) note += $", after {fares} coins in fares";
            string promoted = "";
            if (done > 0)
            {
                // A shift counts toward rank and raises only when at least half its stops were done.
                if (done * 2 >= total)
                {
                    string was = Rank(j);
                    RanchStore.SetInt("job_shifts_" + j.id, Shifts(j) + 1);
                    string now = Rank(j);
                    if (now != was) { string t = RankTitle(j, now).ToLowerInvariant(); promoted = $"\nYou're now {("aeiou".IndexOf(t[0]) >= 0 ? "an" : "a")} {t}!"; }
                }
                RanchStore.SetInt("job_earned_" + j.id, Earned(j) + pay + tipped + fares);
                RanchStore.Flush();
            }
            stops.Clear();
            ready = null;
            follower = null;
            var cast = JobActors.Find();
            if (cast != null) cast.HideAll();
            JobTourists.Stop();
            if (task != null) task.Stop();
            if (j.id == CartJob) LeaveCart();
            if (lesson != null) lesson.Stop();
            lesson = null;
            string unit = j.id == "vetassist" ? "treatments done" : j.id == "ponyrides" ? "rides given" : j.id == "delivery" ? "stops made" : "stops done";
            if (j.id == CartJob) { done /= 2; total /= 2; unit = "rides given"; }
            Say($"{why} {done} of {total} {unit}.  {note}{promoted}", promoted.Length > 0 ? 7.5f : 6f);
        }

        /// <summary>The door nearest a spot in front of it, a step inside its doorway.</summary>
        static Vector3 DoorOf(Vector3 at)
        {
            Vector3 best = at;
            float d = float.MaxValue;
            foreach (var p in new[] { Station, Hospital, Monument, Museum, Theater, Courthouse, Library, MarketHall, Cathedral, Bank, Canal, Lantern, Carousel, Apartments })
            {
                var q = p.At(0.6f, 0f);
                float e = new Vector2(q.x - at.x, q.z - at.z).sqrMagnitude;
                if (e < d) { d = e; best = q; }
            }
            return best;
        }

        /// <summary>Your horse goes between the shafts at the station's curb, and you onto the front bench (B1812).</summary>
        void TakeCart()
        {
            var cart = HorseCart.Find();
            if (cart == null || player == null || player.Mount == null) { Debug.LogWarning("[Jobs] no horse cart in the scene"); return; }
            var h = player.Mount;
            Vector3 stand = Station.At(7f, -1f);
            stand.y = JobHorses.Ground(stand);
            h.PlaceAt(stand, 90f);             // headed east, with the curb on its right like the city's traffic
            cart.Hitch(h);
            player.SeatRider(h);
            player.FaceArrival(90f);
        }

        /// <summary>Out of the shafts and back into the saddle; the cart stands there until you are off.</summary>
        void LeaveCart()
        {
            var cart = HorseCart.Find();
            if (cart == null || !cart.Hitched) return;
            var h = cart.Horse;
            cart.Unhitch(true);
            if (player != null && player.Riding && player.Mount == h) player.SeatRider(h);
        }

        // ------------------------------------------------------------------ on the player

        RanchPlayer player;
        Job nearJob;            // a job whose workplace you stand at (yours, else the first one there)
        float scanAt, saidUntil;
        string said = "";
        bool pageOpen;
        int page;
        Place? filter, filterFrom;       // filterFrom: the place's page that All jobs was opened from
        GUIStyle button, label, small, left, title;
        static Texture2D white;

        public static CityJobs Instance { get; private set; }

#if UNITY_EDITOR
        /// <summary>Editor stills only (Jobs.EditorTools.JobsShots): 0 nothing, 1 the Jobs page, 2 the page at the
        /// Equestrian Center, 3 a tour guide shift with its guide line on screen. Saves nothing.</summary>
        public void ForStill(int mode)
        {
            pageOpen = mode == 1 || mode == 2;
            filter = mode == 2 ? Equestrian : (Place?)null;
            page = 0;
            shift = null;
            stops.Clear();
            said = ""; saidUntil = 0f;
            if (mode != 3) return;
            var j = Find("tour");
            foreach (var st in j.steps) stops.Add(new Stop { what = st.what, tip = st.tip, pos = st.place.Value.At(8f, 0f) });
            shift = j;
            next = 2;
            endsAt = Now + 1.6f;
            Say(stops[1].tip + "\nNext: " + stops[2].what + ".", 600f);
        }
#endif
        public static bool IsOpen => Instance != null && Instance.pageOpen;

        /// <summary>The three-dot list row of the Jobs button (rows 0 to 10 belong to other screens; 10 is the Theater page).</summary>
        public const int MenuRow = 11;
        const float Reach = 30f;
        /// <summary>A job at a store on a street shows its button only at that store's own door (B1958: the feed store's
        /// button showed at the grocery store's door, 19 m away across the street, and out in the street). The sidewalk is 3 m deep.</summary>
        const float DoorReach = 6f;
        static float ReachOf(Job j) => j.at.name == FeedStore.name || j.at.name == Farrier.name || j.at.name == VetClinic.name ? DoorReach : Reach;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<CityJobs>() != null) return;
            p.gameObject.AddComponent<CityJobs>().player = p;
            p.gameObject.AddComponent<JobHorses>();     // the pony at the plaza and the patient at the vet (B748)
        }

        void Awake()
        {
            Instance = this;
            RanchPlayer.ExtraOver += Over;
            World.WorldMap.ExtraMarkers += MapBadges;
            // A job taken in the first version (one job, kept as text under job_current) carries over.
            var old = Find(RanchStore.GetText("job_current", ""));
            if (old != null) { Set(old, true); RanchStore.SetText("job_current", ""); }
        }
        // A shift in progress is paid for the stops done when the app goes to the background (iOS and Android may
        // close it there) or the scene reloads (a save loaded), instead of being lost.
        void OnApplicationPause(bool paused) { if (paused && shift != null) EndShift("The shift ended when the game was put away."); }

        void OnDestroy() { if (shift != null && Application.isPlaying) EndShift("The shift ended."); if (Instance == this) Instance = null; RanchPlayer.ExtraOver -= Over; World.WorldMap.ExtraMarkers -= MapBadges; }

        /// <summary>On the World map, a small gold coin on each workplace, bright for a job you hold (B748).</summary>
        void MapBadges(Func<float, float, Vector2> toScreen, float u)
        {
            if (Instance != this || Event.current.type != EventType.Repaint) return;
            if (white == null) white = Texture2D.whiteTexture;
            var done = new HashSet<string>();
            foreach (var j in All)
            {
                if (!done.Add(j.at.name)) continue;
                bool mine = false;
                foreach (var k in All) if (k.at.name == j.at.name && Has(k)) mine = true;
                Vector2 s = toScreen(j.at.x, j.at.z);
                // Only inside the map picture: a job place out of the zoomed-in view left its badge on the gray below the
                // map (user, Dec 31, 2026: "What is dot near bottom?", B2006).
                if (!World.WorldMap.MapBox.Contains(s)) continue;
                float d = u * (mine ? 0.42f : 0.32f);
                Box(new Rect(s.x + u * 0.5f - d - 1f, s.y - u * 0.5f - d - 1f, 2f * d + 2f, 2f * d + 2f), new Color(0f, 0f, 0f, 0.8f));
                Box(new Rect(s.x + u * 0.5f - d, s.y - u * 0.5f - d, 2f * d, 2f * d), mine ? new Color(1f, 0.78f, 0.2f, 1f) : new Color(0.85f, 0.7f, 0.35f, 0.85f));
            }
        }

        bool Blocked => RanchMap.IsOpen || World.WorldMap.IsOpen || Backlog.HorseDealer.IsOpen || Economy.Store.IsOpen
            || Economy.Backpack.IsOpen || Training.HorseTraining.IsOpen || Market.HorseList.IsOpen;

        bool Over(Vector2 gui)
        {
            if (pageOpen) return true;
            if (Blocked) return false;
            if (RanchHud.MenuOpen && RanchHud.MenuSlot(MenuRow).Contains(gui)) return true;
            if (shift != null && EndRect().Contains(gui)) return true;
            if (shift != null && ready != null && OfferRect().Contains(gui)) return true;
            return shift == null && nearJob != null && JobsOpenAt(nearJob.at.name) < 0f && OfferRect().Contains(gui);
        }

        void Say(string s, float seconds = 5f) { said = s; saidUntil = Time.time + seconds; }

        /// <summary>Shows who or what the stop is about (B1413), where it stands, as the stop comes up.</summary>
        void Stage(int i)
        {
            if (shift == null || i < 0 || i >= stops.Count) return;
            var s = stops[i];
            // The next passenger is already waiting at the door before this one gets there, not suddenly beside you (B1812).
            if (s.then == "alight" && i + 1 < stops.Count) Stage(i + 1);
            if (s.actor == null || s.who != null) return;
            var cast = JobActors.Find();
            var a = cast != null ? cast.Get(s.actor) : null;
            if (a == null) { Debug.Log($"[Jobs] no actor {s.actor} for \"{s.what}\""); return; }
            s.who = a;
            Vector3 me = player != null ? player.transform.position : transform.position;
            float yaw = float.IsNaN(s.turn) ? Mathf.Atan2(me.x - s.pos.x, me.z - s.pos.z) * Mathf.Rad2Deg : shift.at.face + s.turn;
            a.Show(s.pos, yaw);
            s.pos = a.transform.position;
            s.ground = true;
            if (s.with != null)
            {
                s.who2 = cast.Get(s.with);
                if (s.who2 != null) s.who2.Show(s.pos + a.transform.right * 0.7f, yaw);
            }
            if (s.then == "ride")
            {
                // Up and down the park's east lawn, fast, until you ask him to slow down: clear of the playground and
                // the pavilion deck on the south lawn (the first two lanes crossed them).
                var o = shift.at.Out;
                var side = new Vector3(o.z, 0f, -o.x);
                Vector3 from = s.pos - o * 20f - side * 2f, to = s.pos + o * 20f + side * 2f;
                a.Show(from, Mathf.Atan2(to.x - from.x, to.z - from.z) * Mathf.Rad2Deg);
                a.RideBetween(from, to, 5.5f);
            }
        }

        /// <summary>Does the current stop: its line, a shift moment, then the next stop. True when the shift ended.</summary>
        bool Complete()
        {
            var s = stops[next];
            ready = null;
            if (s.fare > 0) { RanchWallet.Earn(s.fare, 0); fares += s.fare; }
            if (s.then == "board" || s.then == "alight")
            {
                var cart = HorseCart.Find();
                float wait = 1.5f;
                if (cart != null && cart.Hitched)
                {
                    if (s.then == "alight") cart.LetDown(DoorOf(s.pos));
                    else { wait = cart.Board(s.who, 0, s.who2 != null ? 2 : 1); if (s.who2 != null) wait = Mathf.Max(wait, cart.Board(s.who2, 1, 2)); }
                }
                // The horse stands while they climb.
                if (player != null && player.Mount != null) player.Mount.holdUntil = Time.time + wait;
            }
            if (s.who != null)
            {
                s.who.Talk(3f);
                switch (s.then)
                {
                    case "follow": follower = s.who; s.who.Follow(player != null ? player.transform : transform); break;
                    case "reunite":
                        if (follower != null)
                        {
                            var by = s.who.transform.position + s.who.transform.right * 0.7f + s.who.transform.forward * 0.5f;
                            follower.WalkTo(by, 1.6f);
                            follower.Talk(4f);
                            follower = null;
                        }
                        break;
                    case "ride": s.who.SetSpeed(1.8f); break;
                    case "branch":
                        // Dragged off the bridle path into the grass beside it.
                        var t = s.who.transform;
                        s.who.facePlayer = false;
                        s.who.WalkTo(t.position + t.right * 3.5f, 1.2f);
                        break;
                }
            }
            next++;
            if (next >= stops.Count) { string last = !string.IsNullOrEmpty(s.tip) ? s.tip : DoneLine(shift, next - 1); EndShift((last != null ? last + "\n" : "") + "Shift done, well worked!"); return true; }
            Stage(next);
            string line = !string.IsNullOrEmpty(s.tip) ? s.tip : DoneLine(shift, next - 1);
            var moment = ShiftMoments.Pick(shift.id, Day, next - 1, tips == 0);
            tips += moment.tip;
            string extra = string.IsNullOrEmpty(moment.line) ? "" : "\n" + moment.line;
            if (!string.IsNullOrEmpty(line)) Say(line + extra + "\nNext: " + stops[next].what + ".", (string.IsNullOrEmpty(s.tip) ? 4f : 6f) + (extra.Length > 0 ? 2f : 0f));
            else Say("Done: " + s.what + "." + (extra.Length > 0 ? extra + "\n" : "  ") + "Next: " + stops[next].what + ".", extra.Length > 0 ? 5f : 3f);
            return false;
        }

        void Update()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            if (player == null) return;
            Vector3 p = player.transform.position;

            if (shift != null)
            {
                if (lesson != null)
                {
                    bool both = lesson.Tick(player.Riding ? player.Mount : null, out string say);
                    if (say != null) Say(say, 4f);
                    if (both) { if (Complete()) return; }
                    else if (lesson.On && !player.Riding && Time.time > saidUntil) Say("Get back on your horse to go on with the lesson.", 2f);
                }
                if (task != null && task.On)
                {
                    // A stop being done by hand: it is done when its last leg is (JobTask).
                    bool all = task.Tick(player, out string say);
                    if (say != null) Say(say, 3.5f);
                    if (all && Complete()) return;
                }
                else if (next < stops.Count && (lesson == null || !lesson.On))
                {
                    var s = stops[next];
                    // A moving stop (the cyclist): the marker and the reach go with him.
                    if (s.who != null && s.who.Shown && s.then == "ride") { s.pos = s.who.transform.position; s.ground = true; }
                    float dx = s.pos.x - p.x, dz = s.pos.z - p.z, r = (shift.riding ? 9f : 6f) + (s.then == "ride" ? 4f : 0f);
                    ready = null;
                    if (dx * dx + dz * dz < r * r)
                    {
                        bool saddle = shift.riding && !s.foot;
                        if (saddle && !player.Riding) Say("Get back on your horse for this one.", 2f);
                        else if (!saddle && player.Riding) Say("Get off your horse to do this.", 2f);
                        else if (shift.id == CartJob && player.Mount.Speed > 0.3f) { if (Time.time > saidUntil) Say("Whoa. Stop here for your passenger.", 1.5f); }
                        else if (s.act != null) ready = s;          // the button starts it (DrawShift)
                        // A tour stop counts when your tourists are there too, not only you (they do the action as well).
                        else if (shift.id == "tour" && JobTourists.Nearest(p) > 28f) { if (Time.time > saidUntil) Say("Wait here for your tourists to catch up.", 2f); }
                        else if (Complete()) return;
                    }
                    if (shift.id == "tour") JobTourists.Tend(player.transform);
                    // The lost child can't keep up with a canter: wait for her.
                    if (follower != null && follower.Behind > 30f && Time.time > saidUntil) Say("Slow down, she can't keep up!", 2.5f);
                }
                // A lesson under way is ridden to its end.
                if (shift != null && Now >= endsAt && (lesson == null || !lesson.On) && (task == null || !task.On || Now >= endsAt + 0.5f)) { EndShift("The shift is over."); return; }
                // Riding far off ends the shift (more than about a mile from the workplace).
                if (shift != null)
                {
                    float wx = shift.at.x - p.x, wz = shift.at.z - p.z;
                    if (wx * wx + wz * wz > 1800f * 1800f) { EndShift("You left the job."); return; }
                }
            }

            if (Time.unscaledTime < scanAt) return;
            scanAt = Time.unscaledTime + 0.5f;
            // First time in the city: say where the jobs are (B748). Shown once per profile.
            if (RanchStore.GetInt("job_hint_city", 0) != 1)
            {
                float cx = 3450f - p.x, cz = 3350f - p.z;          // the city's middle and its 750 m radius (World map "City")
                if (cx * cx + cz * cz < 750f * 750f)
                {
                    Say("The city has horse jobs: stable hand, pony rides, mounted police and more. Open the three-dot menu and tap Jobs.", 8f);
                    RanchStore.SetInt("job_hint_city", 1);
                    RanchStore.Flush();
                }
            }
            nearJob = null;
            float best = float.MaxValue;
            foreach (var j in All)
            {
                float dx = j.at.x - p.x, dz = j.at.z - p.z, far = dx * dx + dz * dz, reach = ReachOf(j);
                if (far > reach * reach) continue;
                if (Has(j)) far -= 1e6f;                       // a job you hold comes before one you could take
                if (far < best) { best = far; nearJob = j; }
            }
        }

        // ------------------------------------------------------------------ screen

        static float Unit => Mathf.Max(34f, RanchHud.ButtonBase * 0.075f);

        static Rect OfferRect()
        {
            // Left edge, below the homestead and horse-market buttons (World.WorldInn, Market.MarketSpots).
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.1f);
            float w = Mathf.Min(h * 5.2f, GameScreen.width * 0.6f);
            return Ranch.RanchHud.Side(new Rect(GameScreen.safeArea.x + h * 0.4f, GameScreen.height * 0.44f + h * 2.5f, w, h));
        }

        static Rect ShiftRect()
        {
            float u = Unit;
            float w = Mathf.Min(RanchHud.PanelWidth(0.5f), GameScreen.safeArea.width - 8f);
            return new Rect((GameScreen.width - w) / 2f, RanchHud.ClockRect.yMax + u * 0.3f, w, u * 2.2f);
        }

        static Rect EndRect()
        {
            var r = ShiftRect();
            float u = Unit;
            return new Rect(r.x + (r.width - u * 4f) / 2f, r.yMax + u * 0.15f, u * 4f, u * 0.95f);
        }

        static Rect PageRect()
        {
            var safe = GameScreen.safeArea;
            float w = Mathf.Min(RanchHud.PanelWidth(0.8f), safe.width - 8f);
            float hh = Mathf.Min(GameScreen.height * 0.86f, safe.height - 8f);
            return new Rect(safe.x + (safe.width - w) / 2f, (GameScreen.height - hh) / 2f, w, hh);
        }

        void Styles()
        {
            if (button != null) return;
            button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.UpperLeft, wordWrap = true };
            left = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = true };
            title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = false };
            if (white == null) white = Texture2D.whiteTexture;
        }

        static void Box(Rect r, Color c)
        {
            GUI.color = c;
            Ranch.RanchHud.Shape(r, white);
            GUI.color = Color.white;
        }

        void OnGUI()
        {
            if (RanchHud.Covered) return;
            Styles();
            int f = Mathf.Max(13, RanchHud.FontBase / 32);
            button.fontSize = f; label.fontSize = f; left.fontSize = f; small.fontSize = Mathf.Max(11, Mathf.RoundToInt(f * 0.82f));
            title.fontSize = Mathf.RoundToInt(f * 1.2f);

            if (!Blocked && !pageOpen)
            {
                if (RanchHud.MenuOpen)
                {
                    button.fontSize = Mathf.Max(12, RanchHud.FontBase / 38);
                    GUI.color = new Color(1f, 1f, 1f, 0.85f);
                    if (RanchHud.Button(RanchHud.MenuSlot(MenuRow), shift != null ? "Jobs: on shift" : "Jobs", button)) { OpenMenus.FromList(); filter = filterFrom = null; page = 0; pageOpen = true; }
                    GUI.color = Color.white;
                    button.fontSize = f;
                }
                if (shift != null) DrawShift();
                else if (nearJob != null && !RanchHud.MenuOpen) DrawOffer();
            }
            if (pageOpen) DrawPage();

            GUI.depth = -40;
            if (Time.time < saidUntil && said.Length > 0 && !pageOpen)
            {
                float sy = shift != null ? EndRect().yMax + Unit * 0.3f : GameScreen.height * 0.26f;      // under the shift box and its End shift button
                float w = GameScreen.width * 0.76f;
                // Tall enough for the stop line, a shift moment and "Next: ...", however they wrap.
                float h = Mathf.Max(f * 3.2f, label.CalcHeight(new GUIContent(said), w - f) + f * 0.8f);
                var r = new Rect(GameScreen.width * 0.12f, sy, w, h);
                RanchHud.Notice(r, said, label);
            }
        }

        void DrawOffer()
        {
            var j = nearJob;
            float opens = JobsOpenAt(j.at.name);
            if (opens >= 0f)
            {
                var closed = OfferRect();
                Box(closed, new Color(0f, 0f, 0f, 0.6f));
                RanchHud.Label(closed, "Jobs open at " + Economy.ShopHours.Hour(opens), label);
                return;
            }
            bool mine = Has(j);
            string no = mine ? Refusal(j) : null;
            GUI.color = new Color(1f, 1f, 1f, mine && no != null ? 0.6f : 0.92f);
            string text = mine ? "Start shift: " + j.title : "Jobs at " + j.at.name;
            if (RanchHud.Button(OfferRect(), text, button))
            {
                if (!mine) { filter = j.at; filterFrom = null; page = 0; pageOpen = true; }
                else if (no != null) Say(no, 4.5f);
                else StartShift(j);
            }
            GUI.color = Color.white;
        }

        void DrawShift()
        {
            GUI.depth = -10;
            var r = ShiftRect();
            Box(r, new Color(0.08f, 0.07f, 0.06f, 0.72f));
            float left_ = Mathf.Max(0f, endsAt - Now);
            int mins = Mathf.FloorToInt(left_ * 60f);
            string time = $"{mins / 60}:{mins % 60:00} left";
            string line1 = $"{shift.title}  ·  {Mathf.Min(next + 1, stops.Count)} of {stops.Count}  ·  {time}";
            string line2 = "";
            if (next < stops.Count)
            {
                var s = stops[next];
                Vector3 d = s.pos - (player != null ? player.transform.position : transform.position); d.y = 0f;
                line2 = $"{s.what}: {Distance(d.magnitude)} {Compass(d)}";
                if (lesson != null && lesson.On)
                {
                    line2 = lesson.Line2;
                    DrawMarker(new Stop { pos = lesson.Coin, indoors = true });
                }
                else if (task != null && task.On)
                {
                    line2 = task.Line2(player != null ? player.transform.position : transform.position);
                    DrawMarker(new Stop { pos = task.Coin, indoors = s.indoors });
                }
                else DrawMarker(s);
            }
            RanchHud.Label(new Rect(r.x + 6f, r.y, r.width - 12f, r.height * 0.5f), line1, label);
            RanchHud.Label(new Rect(r.x + 6f, r.y + r.height * 0.45f, r.width - 12f, r.height * 0.55f), line2, label);
            GUI.color = new Color(1f, 1f, 1f, 0.85f);
            if (RanchHud.Button(EndRect(), "End shift", button)) { EndShift("You ended the shift."); GUI.color = Color.white; return; }
            GUI.color = Color.white;
            // At a stop that needs doing: its button, where the Start shift button was (B1413).
            if (ready != null && next < stops.Count && stops[next] == ready)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.95f);
                if (RanchHud.Button(OfferRect(), ready.act, button))
                {
                    if (ready.legs != null && task != null)
                    {
                        // The lost child has to be with you before she can be handed to her mother.
                        if (ready.then == "reunite" && follower != null && follower.Behind > 12f) Say("Wait for her to catch up first.", 2.5f);
                        else
                        {
                            var st = ready;
                            task.Begin(st.legs, st.at.At, st.so, st.ss, st.pos, shift.riding && !st.foot ? 9f : 6f, st.who, shift.riding && !st.foot);
                            ready = null;
                        }
                    }
                    else if (ready.ride < 0 || lesson == null) Complete();
                    else { if (lesson.Begin(ready.ride, out string say)) ready = null; Say(say, 5f); }
                }
                GUI.color = Color.white;
            }
        }

        /// <summary>A gold dot over the next stop, or at the screen edge pointing to it.</summary>
        void DrawMarker(Stop s)
        {
            var cam = Camera.main;
            if (cam == null) return;
            if (!s.ground)
            {
                if (s.indoors) s.pos.y = JobHorses.Ground(s.pos);
                // The ground there may not be loaded yet (the world streams in): look again until it is.
                else if (Physics.Raycast(new Vector3(s.pos.x, 900f, s.pos.z), Vector3.down, out var hit, 1200f, ~0, QueryTriggerInteraction.Ignore))
                { s.pos.y = hit.point.y; s.ground = true; }
                else if (player != null) s.pos.y = player.transform.position.y;
            }
            Vector3 sp = cam.WorldToScreenPoint(s.pos + Vector3.up * 2.2f);
            float size = Mathf.Max(18f, Unit * 0.55f);
            bool behind = sp.z < 0f;
            float x = sp.x, y = GameScreen.height - sp.y;
            if (behind) { x = GameScreen.width - x; y = GameScreen.height - y; }
            var safe = GameScreen.safeArea;
            float m = size;
            bool edge = behind || x < safe.x + m || x > safe.xMax - m || y < m || y > GameScreen.height - m;
            if (behind) y = GameScreen.height - m * 2f;
            x = Mathf.Clamp(x, safe.x + m, safe.xMax - m);
            y = Mathf.Clamp(y, m, GameScreen.height - m);
            var c = edge ? new Color(0.96f, 0.78f, 0.25f, 0.7f) : new Color(0.96f, 0.78f, 0.25f, 0.95f);
            GUI.color = c;
            // never on words or a button (B1554): it slides up, or down from the top half, to the nearest clear spot
            var dot = new Rect(x - size / 2f, y - size / 2f, size, size);
            float way = y > GameScreen.height * 0.5f ? -size * 0.5f : size * 0.5f;
            for (int k = 0; k < 24 && HorseChapter.UiLook.HudSpace.Busy(dot); k++) dot.y += way;
            Ranch.RanchHud.Shape(dot, RanchHud.Coin);
            GUI.color = Color.white;
        }

        internal static string Distance(float meters)
        {
            float feet = meters * 3.28084f;
            if (feet < 1000f) return $"{Mathf.RoundToInt(feet / 10f) * 10} ft";
            return $"{meters / 1609.34f:0.0} mi";
        }

        static readonly string[] Dirs = { "north", "northeast", "east", "southeast", "south", "southwest", "west", "northwest" };
        static string Compass(Vector3 d)
        {
            if (d.sqrMagnitude < 1f) return "here";
            float a = Mathf.Repeat(Mathf.Atan2(d.x, d.z) * Mathf.Rad2Deg, 360f);
            return Dirs[Mathf.RoundToInt(a / 45f) % 8];
        }

        void DrawPage()
        {
            GUI.depth = -16;
            Rect p = PageRect();
            float u = Mathf.Min(Unit, p.height / 13f), pad = u * 0.4f;
            Box(p, new Color(0.08f, 0.07f, 0.06f, 0.93f));
            var closeR = new Rect(p.xMax - u * 3.2f - pad, p.y + pad, u * 3.2f, u);
            if (RanchHud.Button(closeR, "Close", button))
            {
                if (filterFrom != null) { filter = filterFrom; filterFrom = null; page = 0; return; }      // back to the place's own jobs
                pageOpen = false;
                OpenMenus.BackToList();
                return;
            }

            var list = new List<Job>();
            foreach (var j in All) if (filter == null || j.at.name == filter.Value.name) list.Add(j);
            string head = filter != null ? "Jobs at " + filter.Value.name : "Jobs";
            // With a place picked, the title starts right of the All jobs button, not under it (B1402).
            float headX = filter != null ? p.x + pad * 2f + u * 3.2f : p.x + pad;
            RanchHud.Label(RanchHud.TitlePlace(new Rect(headX, p.y + pad, closeR.x - headX - pad, u), p, pad, head, title, out float lower), head, title);
            if (filter != null && RanchHud.Button(new Rect(p.x + pad, p.y + pad, u * 3.2f, u), "All jobs", button)) { filterFrom = filter; filter = null; page = 0; }

            // Your jobs.
            int held = HeldCount;
            string names = "";
            foreach (var j in All) if (Has(j)) names += (names.Length > 0 ? ", " : "") + $"{j.title} ({PayNow(j)} coins, {Shifts(j)} shifts)";
            string mineLine = held == 0 ? $"You have no job yet. Take up to {MaxJobs} below, then go to one in its hours and start a shift."
                : $"Your jobs ({held} of {MaxJobs}): {names}." + "  Work as many shifts a day as fit in their hours.";
            // As tall as its words need on a narrow screen, so they never run over the list (B1402).
            float infoW = p.width - pad * 2f;
            float infoH = Mathf.Clamp(left.CalcHeight(new GUIContent(mineLine), infoW - pad) + pad * 0.3f, u * 1.3f, u * 2.6f);
            var info = new Rect(p.x + pad, p.y + pad + lower + u * 1.15f, infoW, infoH);
            Box(info, new Color(1f, 1f, 1f, 0.07f));
            RanchHud.Label(new Rect(info.x + pad * 0.5f, info.y, info.width - pad, info.height), mineLine, left);

            // The list, a page at a time.
            float top = info.yMax + pad, bottom = p.yMax - u * 1.5f;
            float rowH = Mathf.Max(u * 1.75f, Mathf.Min(u * 2.6f, (bottom - top) / 4f));      // four to a page where they fit
            int per = Mathf.Max(1, Mathf.FloorToInt((bottom - top) / rowH + 0.01f));      // + 0.01: rowH is often exactly a quarter
            int pages = Mathf.Max(1, (list.Count + per - 1) / per);
            page = Mathf.Clamp(page, 0, pages - 1);
            Vector3 me = player != null ? player.transform.position : transform.position;
            for (int i = 0; i < per; i++)
            {
                int k = page * per + i;
                if (k >= list.Count) break;
                var j = list[k];
                var r = new Rect(p.x + pad, top + i * rowH, p.width - pad * 2f, rowH - 4f);
                Box(r, new Color(1f, 1f, 1f, Has(j) ? 0.14f : 0.06f));
                float bw = Mathf.Min(u * 4.2f, r.width * 0.3f);
                Vector3 d = new Vector3(j.at.x, 0f, j.at.z) - me; d.y = 0f;
                string where = $"{j.at.name}, {Distance(d.magnitude)} {Compass(d)}";
                string pony = j.id == "ponyrides" ? (PonyBonus(j) > 0f ? $" (+{Mathf.RoundToInt(PonyBonus(j) * 100f)}% pony bonus)" : " (more with a pony)") : "";
                string facts = $"{PayNow(j)} coins{pony}{(j.id == CartJob ? " + fares" : "")} + {j.xp} XP a shift  ·  {Hours(j.hours)}  ·  {RanchClock.HourText(j.open)} to {RanchClock.HourText(j.close)}  ·  {(j.riding ? "On horseback" : "On foot")}  ·  {(j.season != null ? Rider.Seasons.Name(j.season.Value) + " only  ·  " : "")}"
                    + (Has(j) ? $"{Rank(j)} · {Shifts(j)} shift{(Shifts(j) == 1 ? "" : "s")}" : $"Level {j.level}");      // a held job shows its rank in place of the level it needed
                // The place moves down to the facts line when name and place do not fit on one line (B1402).
                var nameR = new Rect(r.x + pad * 0.5f, r.y + 2f, r.width - bw - pad * 1.5f, u * 0.9f);
                string nameLine = $"{j.title}  ·  {where}";
                if (left.CalcHeight(new GUIContent(nameLine), nameR.width) > nameR.height * 1.3f) { nameLine = j.title; facts = where + "  ·  " + facts; }
                RanchHud.Label(nameR, nameLine, left);
                // On a narrow screen the blurb is left out when the row has no room for it, so the facts never run
                // up over the job's name (B1402).
                var factsR = new Rect(r.x + pad * 0.5f, r.y + u * 0.9f, r.width - bw - pad * 1.5f, r.height - u * 0.9f);
                string body = facts + "\n" + j.blurb;
                if (small.CalcHeight(new GUIContent(body), factsR.width) > factsR.height * 1.4f) body = facts;
                RanchHud.Label(factsR, body, small);
                var b = new Rect(r.xMax - bw - pad * 0.3f, r.y + (r.height - u) / 2f, bw, u);
                if (Has(j))
                {
                    if (shift == j)
                    {
                        GUI.color = new Color(1f, 1f, 1f, 0.6f);
                        RanchHud.Button(b, "On shift", button);
                        GUI.color = Color.white;
                    }
                    else if (RanchHud.Button(b, "Quit job", button)) { Set(j, false); Say($"You quit: {j.title}. You can take it again any time.", 3.5f); }
                }
                else if (NeedsCart(j))
                {
                    GUI.color = new Color(1f, 1f, 1f, 0.5f);
                    if (RanchHud.Button(b, "Needs a cart", button)) Say("Buy a horse cart at Mark's Equipment to unlock this job.", 4f);
                    GUI.color = Color.white;
                }
                else if (RanchWallet.Level < j.level)
                {
                    GUI.color = new Color(1f, 1f, 1f, 0.5f);
                    if (RanchHud.Button(b, "Level " + j.level, button)) Say($"Reach level {j.level} for this job.", 3f);
                    GUI.color = Color.white;
                }
                else if (JobsOpenAt(j.at.name) is float opens && opens >= 0f)
                {
                    GUI.color = new Color(1f, 1f, 1f, 0.5f);
                    if (RanchHud.Button(b, "Opens " + Economy.ShopHours.Hour(opens), button)) Say($"{j.at.name} is closed now. Jobs open at {Economy.ShopHours.Hour(opens)}.", 3.5f);
                    GUI.color = Color.white;
                }
                else if (held >= MaxJobs)
                {
                    GUI.color = new Color(1f, 1f, 1f, 0.5f);
                    if (RanchHud.Button(b, "Take job", button)) Say($"You can hold {MaxJobs} jobs at a time. Quit one first.", 3.5f);
                    GUI.color = Color.white;
                }
                else if (RanchHud.Button(b, "Take job", button))
                {
                    Set(j, true);
                    Say($"You're hired: {j.title} at {j.at.name}. Shifts {RanchClock.HourText(j.open)} to {RanchClock.HourText(j.close)}.", 5f);
                    held++;
                }
            }
            if (pages > 1)
            {
                var prev = new Rect(p.x + pad, p.yMax - u * 1.3f, u * 2f, u);
                var nextR = new Rect(p.xMax - pad - u * 2f, p.yMax - u * 1.3f, u * 2f, u);
                if (RanchHud.Button(prev, "<", button)) page = (page + pages - 1) % pages;
                if (RanchHud.Button(nextR, ">", button)) page = (page + 1) % pages;
                RanchHud.Label(new Rect(prev.xMax, prev.y, nextR.x - prev.xMax, u), $"Page {page + 1} of {pages}  ·  As many shifts a day as fit. Pay rises 5% every 3 shifts at a job, up to 50%.", small);
            }
            else RanchHud.Label(new Rect(p.x + pad, p.yMax - u * 1.3f, p.width - pad * 2f, u), "As many shifts a day as fit. Pay rises 5% every 3 shifts at a job, up to 50%.", small);
        }
    }
}
