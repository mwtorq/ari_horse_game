# A Horse Chapter

**A Horse Chapter** is a realistic 3D horse ranch game for **iPhone and iPad, for Android phones and tablets, and for Windows PCs**.
You leave a New York apartment to take over your great-grandmother Nina's rundown ranch.
You repair it, care for and ride your horses, tame wild ones, buy and breed more, compete in shows and championships, earn coins in town, and explore a large world with a country town, neighbor farms, a city, a desert, a tundra and a hidden city under the sea.

A Horse Chapter is being built in **Unity 6.3 LTS with URP**, in the [`unity/`](unity/) folder.
Realism is a hard ship bar: never blocky, voxel or cartoon-styled.

- **Bundle ID:** `com.timberwilde.ahorsechapter`
- **Engine:** Unity `6000.3.29f1`, Universal Render Pipeline (fallback: Godot 4)
- **Distribution:** unsigned IPA for SideStore, built on GitHub-hosted macOS runners (there is no Mac in the loop), an APK for Android to install by hand, and a zip for Windows to unpack and play, both built on Linux runners.
  - None of them is published to a store.
- **One game on all:** the iOS, Android and Windows builds come from the same Unity project and the same generated scene, and every feature ships on all three (rule in [`CLAUDE.md`](CLAUDE.md)).

Status as of January 1, 2027 (through PR 1480): in active development.
Everything listed under "What's in the game" is built and merged into the `ongoing` branch, unless it is marked *in progress*.
Each merge reaches the dev download with the next `ongoing` build.
Items marked **(checked on device)** have been tried by the user on a phone or iPad; the rest still await that check.
The live status of each item, by backlog ID, is in [`docs/request-backlog.md`](docs/request-backlog.md).

## Screenshots

These are stills rendered by the Unity build itself on CI, not captures from a phone, in the default (realistic) style.
The first six rows are from run [51388819481](https://github.com/mwtorq/ari_horse_game/actions/runs/51388819481) (December 23, 2026);
the ranch, house, opening and older town rows below them are from run [50634115913](https://github.com/mwtorq/ari_horse_game/actions/runs/50634115913) (December 20, 2026).
The Grand Theater row is from run [51699339017](https://github.com/mwtorq/ari_horse_game/actions/runs/51699339017) (December 25, 2026).
Work is still in progress.

| | |
|---|---|
| ![The town square with its clock tower](docs/screenshots/town-plaza.jpg) | ![Main Street sidewalk with storefronts and parked pickups](docs/screenshots/town-main-street.jpg) |
| The cobbled town square and clock tower | Main Street: storefronts, sidewalks and parked pickups |
| ![Inside Gary's Tack Shop](docs/screenshots/shop-gary-tack.jpg) | ![Inside Mary's Treats](docs/screenshots/shop-mary-treats.jpg) |
| Gary's Tack Shop: saddles and bridles on the walls | Mary's Treats: feed and treats on the shelves |
| ![The city Main Street](docs/screenshots/city-main-street.jpg) | ![The show grounds from above](docs/screenshots/show-grounds.jpg) |
| The city's Main Street | The show grounds: dressage arena, jump ring, racetrack and barrel pen |
| ![The Grand Theater from the balcony](docs/screenshots/theater-house.jpg) | ![A rider in the red show coat and top hat on a horse in a show blanket](docs/screenshots/theater-rider-costume.jpg) |
| The Grand Theater from the balcony: gilt boxes, red velvet and a painted barn backcloth | On stage in the show coat and top hat, the horse in its spangled blanket |
| ![Pine Hollow, a small town on the long road](docs/screenshots/small-town-pine-hollow.jpg) | ![Inside a cave under a hill](docs/screenshots/cave-inside.jpg) |
| Pine Hollow, one of eleven small towns | A cave passage you can ride through |
| ![The winter village](docs/screenshots/village-winter.jpg) | ![The desert village](docs/screenshots/village-desert.jpg) |
| The winter village at the end of the tundra road | The desert village's main street |
| ![A dapple gray Andalusian and a black Friesian](docs/screenshots/breeds-andalusian-friesian.jpg) | ![A chestnut American Saddlebred](docs/screenshots/breed-saddlebred.jpg) |
| A dapple gray Andalusian and a black Friesian | A chestnut American Saddlebred |
| ![Riding the paint horse at the ranch](docs/screenshots/rider-paint-horse.jpg) | ![The opening: a call from Mom in the New York apartment](docs/screenshots/opening-phone.jpg) |
| Riding the paint horse past the barn | The opening: Mom's call in the New York apartment |
| ![The ranch house, rundown at the start](docs/screenshots/house-rundown.jpg) | ![The ranch house after repairs](docs/screenshots/house-repaired.jpg) |
| The house at the start, worn from years of neglect | The same house after you repair it |
| ![Inside the walk-in barn](docs/screenshots/barn-aisle.jpg) | ![The farm kitchen in the ranch house](docs/screenshots/house-kitchen.jpg) |
| The barn aisle and stalls, before repairs | The farm kitchen in the walk-in house |
| ![A wild herd near the ranch](docs/screenshots/wild-herd.jpg) | ![The kitchen garden](docs/screenshots/kitchen-garden.jpg) |
| A wild herd you can tame | The kitchen garden's raised beds |
| ![The farm stand by the ranch gate](docs/screenshots/farm-stand.jpg) | ![Rosa's sale barn in town](docs/screenshots/rosa-sale-barn.jpg) |
| Your farm stand by the gate | Horses for sale in Rosa's sale barn |
| ![Juan's stud barn in town](docs/screenshots/juan-stud-barn.jpg) | ![The championship bulletin board](docs/screenshots/notice-board.jpg) |
| Juan's stud barn | The championship bulletin board |
| ![Show clothes from Ray's](docs/screenshots/show-clothes.jpg) | ![A mer-horse in the hidden sea city](docs/screenshots/mer-horse.jpg) |
| A navy show coat from Ray's Clothing | A mer-horse in the hidden city under the sea |
| ![On foot, with the camera behind you](docs/screenshots/on-foot-ranch.jpg) | ![Walking in at a shop door](docs/screenshots/on-foot-shop.jpg) |
| On foot at the ranch, seen from behind | Walking in at a shop door |
| ![A diver in the scuba set over a reef](docs/screenshots/scuba-diver.jpg) | ![The Sunken Ship on the sea bed](docs/screenshots/sunken-ship.jpg) |
| Diving with the scuba set | The Sunken Ship |
| ![Northern lights over the Aurora Lookout](docs/screenshots/aurora-lookout.jpg) | |
| The northern lights over the Aurora Lookout, out on some nights | |

## The game

### The story
- You are a young rider living in a small New York City apartment.
- One evening at dusk, sitting on the couch with the city humming outside, your phone rings.
- It's Mom.
- Great-Grandma Nina has passed away, and she left you her farm in the country, a few hours' drive from the city.
- Mom sends photos: the farm as it was fifteen years ago, when you rode an old lesson horse there at age five, and the farm as it is now, worn and overgrown.
- Both photos are taken of your ranch's real barn and house from the front of the yard.
- Nina's horse is still there, waiting for you.
- Mom also passes on something Nina used to say: the town out there was like stepping into another world.
- There were strange lights some nights, horses that seemed to understand every word, and land that kept its secrets.

You pack up and drive out.
The car comes up the country lane, you step out into the yard, and the game is yours from there.

### Who you play
- Before the story starts you design your rider in the character creator: a girl or a boy, with your choice of skin tone, hair style and color, and a riding outfit.
- You also design your one starter horse, "Nana's horse," from six breeds: Morgan, Quarter Horse, Paint, Thoroughbred, Standardbred or Appaloosa.
- You pick its color from its breed's own coats, whether it is a mare, gelding or stallion, and Western or English tack.
- Then you name yourself, the horse and the farm (Emerald Pasture by default).
- Every option is unlocked from the start.
- The camera follows from behind you, on foot and in the saddle alike, so you always see your own rider in the clothes you picked.
  - On foot you stand, walk, run at a jog or flat out, jump, swim and sit with natural movement, run evenly with a level head, take small steps when you turn on the spot, and hold the wheelbarrow, the mower and the hose with your fingers closed around them.
  - Your shirt, sweater, tee or coat hangs over your waistband however you stand, walk, sit or ride (B2164).
  - Indoors, where there is no room behind you, such as at the top of the house stairs, the camera rises and looks down over your head at where you are going.
  - A jump never leaves you standing on a narrow ledge along a wall, such as the lip at the foot of the ranch house; you step back down, away from the wall.
  - Two fingers swing the camera around you, and it stays where you put it.
  - Walking in at a door with the camera turned to one side, it swings around behind you just before the door, so the door frame never comes between you.
  - When you sit down against a wall, it comes around to the open side so you can see yourself and the room.
  - In the house, the barn and the shops it follows more closely, and right up against a wall your rider is left out so you can still see.
- Ride the City Wheel and the Carousel.
  - Both turn all through their opening hours, and the carousel's horses go up and down their brass poles.
  - Buy a ticket for 5 coins at the counter in the wheel's ticket hall, or at the carousel's striped booth.
  - On the wheel's deck, press Get on: the wheel stops with an open car right in front of you, you sit down on its bench, and up you go for two turns over the city.
  - At the carousel, press Get on and it stops for you: you sit astride the horse nearest you, hold on to its pole, and go around six times.
  - Get off ends the ride sooner: the carousel slows to a stop, and the wheel lets you off the next time your car is down at the deck.
  - Stand on the carousel's floor and it carries you around with it.
- You can ice skate at the City Ice Rink.
  - Rent skates for 5 coins at the counter in the skate hut, and they go on your feet.
  - Push up to stroke across the ice, let go to glide, pull back to stop, and turn to carve round with a lean.
  - Hand the skates back at the counter, or just walk off and they stay at the rink.
  - In shoes the ice is slippery.
- The City Pool is a real pool to swim in, 1.4 m deep at one end and 3.2 m at the other, with a knee-deep pool for children beside it.
  - Swim to a ladder and climb out, or push at the edge to step up onto the deck.
  - Climb the stairs to the blue water slide, sit down and ride it through the bend, off the end and into the water with a splash.
  - Stairs also go up to the diving board, where you can dive in.
  - Out in the deep end, Down and Up take you to the bottom of the pool and back, as in the sea.
  - The pool is open in spring and summer; in fall and winter a blue cover lies over the water and the gate says it is closed for the season.
- On foot you swim once the water is waist deep: you swim a front crawl taken from a real swimmer, the body rolling and the arms coming back over the water, with a splash at each stroke, and the camera stays just over the water behind you.
  - Under the water you swim a breaststroke, also from a real swimmer.
  - Walk, run or jump off the edge of a dock over deep water and you dive in: up off the edge, over, hands first with a splash, a curve under the water and up into your stroke.
  - Over shallow water it stays a plain step or jump.
  - At a dock's ladder a **Climb out** button takes you up it hand over hand onto the deck.
  - Your shadow on the bottom is faint and soft, and has the shape of your body as you swim.
  - Each arm comes back over the water with the elbow high and the hand just clear of the surface.
  - Holding still, you tread water with your hands sculling.
- On foot you can sit down: walk up to a chair, bench, stool, sofa or pew anywhere in the game and press Sit, and you sit down on it with your feet on the floor, facing out, until you press Stand up or walk off.
  - You step around and lower yourself onto the seat, and get up off it the same way, instead of popping there.
  - Your hands rest on your thighs, and in the ranch house you sit right on top of the bench, the chairs, the sofa and the ottoman, each at its own height and facing the way it faces.
  - Chairs at desks and tables in the city's buildings face the table, so you sit down to it and not with your back to it.
  - Sofas in the Crown Hotel, the Riverside Apartments and the mayor's office face the room, and the Sports Center's team, locker room and lobby benches, the department store's fitting-room benches and the hospital's wheelchairs can all be sat on.
  - The Horse and Rider Plaza has four slatted benches with iron frames around its statue, and you can sit on all of them.
  - That includes every seat inside buildings and places: the Grand Hotel's sofas and armchairs, the café and diner chairs and booths, the City Horse Market's benches, rocking chairs and the tiered stands around the sale ring, the Grand Theater's rows, boxes and orchestra chairs, church pews, stadium and arena seats, the rail station's benches, the grandstand, homes' dining chairs, and the mer city's shell stools, benches, theater tiers and the spire lookout's cushion, about 3,860 places in all.
  - A theater seat with someone in it is taken while they are there, and a bench or stool with no back lets you sit facing either way.
  - The build checks that every seat can be sat on, and that no seat is inside its own furniture.
  - The Grand Hotel lobby's leather armchairs face the low tables between its sofas.
  - Its runner and seating rugs are woven carpet in deep red and blue with tan borders and diamond medallions.

### What you do
- A Horse Chapter is about **caring for horses, riding them, competing with them and building up the ranch**, all in one large world that you are free to roam.
- There is no single path.
- On any day you choose what to do.

**The core loop**
1. **Care:** feed, water, brush, wash and muck out after your horses.
   - A well-kept horse is happy and performs.
   - A hungry or thirsty horse won't sprint, except in a race lap or barrel round.
2. **Ride and train:** take your horses out across the land.
   - Galloping builds a horse's speed, and clean jumps build its jumping.
   - Practice dressage moves anywhere, then ride a marked dressage test.
   - Pay a trainer for lessons, or hire farmhands who train as part of their wage.
3. **Earn:** win shows and championships, work shifts at a horse job in the city, do daily tasks and favors for the townsfolk, gather things in the wild, grow crops and sell at shops or your own farm stand.
4. **Grow:** spend your coins on repairs, gear, clothes, upgrades, stablehands and more horses.
   - Fill the barn by taming wild horses, buying from Rosa or breeding foals at Juan's.
   - Level up as far as you like: there is no top level.

**A day on the ranch**
- A game day lasts 48 real minutes, so one game hour is two minutes of play.
- You wake up in the ranch house.
  - The porch has weathered brown boards, and the shutters are green.
  - After dark, iron lanterns light the porch and the kitchen door, and warm lamplight fills the rooms and the doorway.
- You feed and water the horses, perhaps turning one out to graze, and then the day is free.
- You might:
- enter a show
- ride to town to shop and talk to people
- gather firewood, herbs, shells or crystals
- swim at the beach
- explore toward the far regions
- do the day's tasks and favors
- fuss over a horse with a wash, a brush and new tack

- You can sleep in your bed from 6 PM on, and from anywhere on your ranch from 9 PM on.
- Every tree on the land throws its shade on the grass, as far as you can see from a hilltop.
- After dark the country has a real night sky: a deep blue that lightens toward the horizon, soft clouds lit by the moon, hundreds of stars from faint to bright, and the moon itself.
  - By moonlight the lanes, fences and barns stay easy to make out.
- If you are still up at midnight, the day ends and you wake at home.
- The calendar runs through spring, summer, fall and winter, 12 game days each, and the land changes color with them.
  - In winter the leafy trees stand bare, with limbs and branches that carry fine twigs, near and far.
  - In fall the far pasture keeps the straw color of the grass at your feet (B2163).
  - Fall grass is an olive straw, not mustard, and pines are a deep green you can see into, not black, beside the leafy trees (B2308).
  - Low, damp spots of a fall meadow stay green while the rest dries, and tree crowns show light and shaded boughs (B2318).
  - Fallen leaves are caught among the blades of fall lawns, in drifts (B2334).
  - They lie thick under the trees and few out in the open, and the grass under far trees turns rust and gold (B2352).
  - On the ranch's dirt lanes a few dry brown leaves lie in loose drifts (B2363).
  - In the bright look fall lawns are dry straw in sun and shade (B2405).
  - In the bright look scarlet, rust, late-green and blossoming trees show real leaves, like every other tree (B2413).
  - By moonlight trees lose most of their green, as the grass does (B2415).
  - In the bright look woods far up a hillside are the same green as the trees near you (B2419).
  - Lawns seen from a height are even grass, with no dark lines between the blades (B2421).
  - The ground between meadow grasses is as calm as the blades, with no lime specks (B2409).
  - In winter snow drifts bury some of the dry grass and leave the rest standing in patches (B2365).
  - On dirt lanes and yards around the ranch old snow lies in loose patches, with trodden dirt between them (B2380).
  - Spring rain falls in thin, faint streaks (B2358).
  - Trees in full flower are white and pale pink, up close and on the far hills (B2359).
  - On a frosty fall morning cool white rime lies on the tips of the grass (B2349).
  - Frost lies on the grit and the leaves' rims of the ranch's dirt lanes too (B2373).

**The ranch, from rundown to restored**
- The farm starts in the state of the "now" photo.
- Fence runs and the gate are broken, the barn roof has holes and stall gates hang off, the pump is seized and the trough leaks, and there are weeds and junk piles in the yard.
- The house was lived in until recently, so it is worn but not wrecked.
- You buy boards, nails and paint and fix the ranch spot by spot, until it looks like the photo from fifteen years ago.
- Along the way the ranch grows with you.
- You get a walk-in barn with six stalls, then a tack room, a food room, a wash rack, a kitchen garden and a farm stand.
- Later you can add two barn wings for 14 stalls in all, add an auto-care machine and hire stablehands.

**Horses**
- Every horse has its own name, breed, coat, sex and talents.
- There are 33 breeds, from a tiny Falabella to a Shire, six of them common and the other 27 rare, in nine classic coat colors, and they include the American Saddlebred with its rack gait.
  - A black horse is dark charcoal and not a black cut-out: its coat is lighter along the back, neck and croup, deeper under the belly and jet on the lower legs, so its shape shows even in the shade of a city block.
  - The sun picks out a black horse's shoulder, barrel and hindquarter muscles, and its dark side stays readable with the sun behind it.
  - Up close you see the fine hair of a black coat, lying from nose to tail and down the legs.
  - A horse lying down folds its front legs under it with the knees and hooves resting in the straw, and lays both hind feet out to one side.
  - White and cream manes and tails are as pale as a white coat, with soft locks and darker hair only deep between them.
  - White markings, grays and the Lipizzaner are one warm white that keeps its fine strokes and muscles in full sun and stays white in the shade.
  - Along the top of the neck the mane is one even, rounded line, seen from the saddle and from both sides.
  - A forelock falls from between the ears over the forehead, longer on the breeds with long manes.
  - Horses' eyes are a dark, soft brown with a level oval pupil and shade under the upper lid.
  - Each horse's eye stays under its brow as it looks around.
  - The Fjord's mane stands up thick from the whole length of its neck, cut in a curve and longest in the middle.
  - Nostrils are dark inside on every coat, white faces and grays too.
  - Blazes and white faces end in short white hairs that lie down the face, with pink skin showing at the nose.
  - White socks and stockings end in short hairs around the leg and reach right down to the hoof.
  - Black legs on bays, buckskins and duns show tendon, joint and fine hair, and are still clearly black.
  - In open shade the folds of the flank, chest and elbow are dark, with no gray film over them.
  - A white neck runs from the withers to the ears in one even color, with no line across it.
  - The gray Arabian's fine freckles run from its body down its legs, with no dark patches or line at the hind legs.
  - Gypsy Vanners have white lower legs, white feathering and pale hooves under their brown or black patches.
  - Black and white horses have clean white hair with no dark smudges.
  - Palominos, duns and buckskins are a warm gold with no green tint.
  - On the Saddlebred and Tennessee Walking Horse pintos, the brown of the thigh runs down to a ragged edge at the hock.
  - Up close the short hair of the coat lies along the body and legs and catches the light.
  - Hoof walls show faint growth rings, one even color and a soft edge where the hair meets the horn.
  - Draft breeds' feathering is fine, tapered hair from the back of the leg that leaves the front of the hoof clear.
  - A gallop runs on smoothly from stride to stride, with no skip where one ends and the next begins.
  - Every other coat has fine strokes of hair too, a little deeper in the hollows and lighter over each muscle, with legs that run evenly into the body.
  - Hooves are horn, pale under a white leg, slate under a dark one and striped on spotted horses.
  - A lifted hoof shows its sole, the wall's edge and the frog between its two grooves.
  - The knees and hocks of a lying horse bend cleanly, with no loose flaps of skin in the fold.
- Sixteen more rare breeds are on the way, for 33 in all (*in progress*, PR 327).
- Wild herds roam the open land a short ride from the ranch.
- A sixth herd of eight roams Wild Horse Flats on the old sea bed, about 2 miles west, moving on to new grass every few minutes.
- Win a wild horse's trust by stroking it (treats, hay and grain from your bag speed it up), and ride it home or send it home to a stall from wherever you are to keep it.
- The horse you look at is the one you stroke or get on, and your own horses hang back a few strides while you are with a wild one.
- Rosa's Horse Sales in town has new horses every few days.
- Your horses wait in their own stalls, and you can whistle for one from anywhere in the world.
- A horse you turn out in the home pasture stays out there: it never walks into the barn on its own, and when it gets thirsty it drinks at the pasture's own water trough, which a float valve keeps full.
- Let out of the barn into the pasture, a horse kicks up its heels with a buck and canters off across the field twice before it settles down to graze.
  - At the buck it plants its front feet, drops its head low before the kick and keeps it low until it lands, and throws its hindquarters up as both hind legs, gathered together, kick out behind with the hooves up near hip height.
- When you go to bed, at home, at an inn or in camp, every horse of yours is put in its stall for the night, pasture horses too; away from home, the horse you have with you stays by you.
- Every place you can stay the night, from the homesteads and camps to the city hotels, has a hitching rail and a timber box stall by its door.
  - The rail stands clear of the front path wherever there is room for it (B1984).
- When you take a bed with your horse along, you choose: tie it out at the rail for free, or pay 10 to 20 coins more for the stall, where it is fed, watered and brushed overnight.
- In the morning it is still there, tied at the rail or looking out over the stall's hinged gate, which swings open when you lead it out.

**Shows and championships**
Each sport has a venue out in the countryside, with a host:
- Hilary runs the jumping ring.
- Bob runs the racetrack.
- Olivia runs the barrel pen.
- Abby runs the dressage arena.
- Robin runs the Cross Country Course, a gallop over natural fences and through water.

- Rounds pay ribbons, coins and XP.
- Every two to five game days, the bulletin board in town announces a championship at one of the venues, where you ride against three rival riders from the neighbor farms.
  - The poster's words, and the Grand Theater playbill's, stay behind whoever stands in front of them (B1828).
- Prizes are coins and gems.

**Performing at the Grand Theater**
- In the city you can perform with your horses on the stage of the Grand Theater, at a 2 PM matinee and a 7:30 PM evening show every game day.
- Sign up with Marlowe, the stage manager, backstage, then ride a dressage-to-music or trick-riding act, or lead up to three of your horses loose in a liberty act.
- Beside Marlowe's desk a gilt-framed playbill shows the bill for the next show as the clock runs: this afternoon or tonight, the curtain time, the headline (you, by your billing, once you have played a show), when sign-up opens and your stage fame.
- On stage your horses wear a show costume: a white feather plume on the headpiece between the ears and a show blanket of deep red crushed velvet, its nap catching the stage lights, with a gilt fringe.
- You perform in costume too: a fitted, spangled deep red show coat with gold braid and gold buttons and a black silk top hat with a red and gold band, put on for the act and taken off after it, so your own clothes and hat come back as they were.
- When the act ends and the applause starts, every horse in it takes a bow where it stands, head and neck lowered and one foreleg stretched out in front, and in the saddle you bow forward over its neck before both come back up.
- Good shows build your stage fame, move you from opening act to star of the Grand, and fill the house.
- Once you are billed as a featured act or higher, each show opens with a short curtain-raiser: while you wait in the wings, the Silverline Ponies, a liberty troupe of three costumed ponies with no handler, trot in and circle the stage around the marks to light applause for about 25 seconds, then trot off backstage and your act begins (rehearsals and encores skip it).
- Each new billing earns a keepsake from Marlowe that is kept with your ribbons in the bag (a Featured act ribbon, a framed Headliner playbill, then a gilt Star of the Grand Theater trophy), and after a four- or five-star show a fan sometimes sends a warm letter about your horse.
- Any time outside show hours, Marlowe lets you rehearse an act on the empty stage with the house lights up, free and as often as you like, and the results give your stars, the cues you hit and a tip for your weakest cue.
- After a four- or five-star show the results offer one encore of three of the act's flashiest cues to the same house, and hitting two of them pays a bonus of a quarter of the show's pay and +3 stage fame.
- On the last day of each season the evening show is a gala night (the Winter Gala and so on, shown on the playbill and the Theater page): only a featured act or higher can sign up, the house is always full, the pay is doubled, the fame gained is half again as much, and a four- or five-star act earns a gala ribbon for the bag once per gala.
- When the house applauds, the audience claps in its seats, and for a standing ovation the rows rise to their feet one after another.
- Before curtain and between acts the seated house murmurs in the hall, louder the fuller it is and silent at a rehearsal, about a game minute before curtain the orchestra tunes up (the oboe's A, then the strings), and the murmur hushes as the act begins.
- Each act dresses the stage for itself, in rehearsals and encores too: dressage gets the arena letters A K E H C M B F on white boards and low white arena boards along both sides, liberty gets three red and gold show pedestals beside the marks and two urns of clipped greenery at the front, and trick riding gets two flag poles flying red and gold pennants at the back.

**The secret**
- Somewhere in the northwest a cave runs from the forest toward the sea.
- At the back of it lies a hidden city on the sea floor that no map or overview gives away.
- Twelve merfolk live there, along with mer-horses: part horse, part unicorn, part mermaid.
  - A merperson's tail is full over the hips, draws in and runs out in a slim stalk with a relaxed curve, and carries a small fin on each flank.
  - The two flank fins are fans of fine rays with a scalloped edge that hang down and out from the tail like a fish's pelvic fins, and all the fins let the water's light through.
  - Each flank fin grows along the tail and follows it as it narrows.
  - Seen from below as you swim under them, the skin runs on under the hem of a mermaid's top and meets the tail with no gap.
  - The tail does not end in a belt line: its scales climb onto the hips and the small of the back in a few tongues, smaller toward their tips, and sit low on the belly.
  - Their hands float loosely, with the fingers curled and the thumb beside the hand.
  - Their tail scales run on over the root of the tail fin, growing smaller and fainter, and the fin spreads into fine branching rays with see-through skin between them and a frayed edge.
  - Dark-haired merfolk have soft black-brown hair whose locks show, and eyebrows to match.
  - Shoulder-length hair ends in loose, uneven locks that float a little in the water.
  - Long hair flows in smooth, rounded locks over the shoulders and down the back.
  - Their long hair and braids drift in the water in slow waves, instead of hanging straight down.
  - Each of them rests in their own way, arms hanging loosely with the fingers curled, and Nereus, Proteus and Finn wear their hair long.
  - No pale skin shows through the crown of their hair, and they float with a calm, slight smile.
  - Floating in place, a merperson bends the elbows so the forearms drift forward, sculls with one hand a beat behind the other and turns the head a little.
  - The skin bends softly over the whole elbow, with no hard fold.
  - Their skin is matte under water, with the fine pores and creases of real skin, and their eyes keep their color instead of mirroring the bright surface above.
- You can buy one there for 2,000 to 2,500 coins, or win one over with mer treats and tame it.
- They are by far the fastest swimmers in the game.
- The Kelp Stables sell mer treats, and once you own a mer-horse, Mary sells them too.
  - Kelp and coral grow around the Kelp Stables and the theater, and the domes sit on carved stone cornices.
  - The Kelp Stables' columns stand on stone bases under a lintel, and the theater's seat tiers have tiled edges and a step around the stage.
  - The Kelp Stables' walls and floor and the dome rooms' paving are old gray stone.
  - Each of its stalls has cut weed on the floor, a rope net of kelp, a bridle on a shell peg and a pearl lantern.
  - The plaza's mosaic is laid out in rings and spokes of pale shell around the giant clam.
  - The shells behind the theater's stage are ribbed like scallops.
  - Skin, sand and coral keep their own colors up close under the sea, and everything farther off fades into the blue.
  - The sand of the sea floor lies in current ripples that wander, fork and fade into smooth patches.
  - The water of the Saltmarsh and Heron Marsh is still and peat-dark, with the mud showing through its shallows.
  - Belts of reeds stand along their shores over dark mud and sedge.
  - Red-tipped glasswort, violet sea lavender and low cordgrass grow in drifts on the Saltmarsh's open ground.

### The world
- The world is a large, continuous mainland about 5.6 miles across (about 31 square miles), laid out from the user's own map, with no labels on the land.
- Your ranch sits near the middle.
- Close by are a small American country town, Wild Oaks, and four neighbor farms (Heather's, Arianna's, Liz's and Willow), with the show grounds (all four venues side by side).
  - Two more farms lie far out: Maxenne’s Farm in the west, off the road between Westport and Wild Oaks, and Alexis’ Farm in the north by the Ranger Station, on the way to Fernhill (B1919).
  - The map shows every road and lane in the world, the three lanes from your ranch and the two farms’ lanes among them (B1978).
  - Roads and lanes that run through thick forest, like those through the Dark Forest, are paler dirt across their full width so they stand out under the trees (B1978).
  - The three lanes from your ranch have soft grassy edges and a strip of worn grass down the middle between the wheel tracks (B2162).
  - The Dark Forest's pines have rough brown bark and bare lower trunks, so you can see between them.
  - The air under its boughs is damp and gray-green, so each row of trunks fades behind the one before.
  - Every pine's trunk is round and spreads into uneven root ridges at the ground, and its boughs show from below.
    - Each has a farmhouse, a barn with six named horses, a paddock, hay, a name sign at the gate and a lane to the road with signposts.
    - Both show on the world map, and you can travel to them like any other place.
- Forests and a darker pine forest lie between them.
- Farther out:
- a big **city** filling the northeast corner, about 1.3 square miles of blocks with towers downtown and lower streets farther out, small parks and 55 landmarks to find: Central Park with its bandshell (climb onto the stage among the band's chairs, a green room behind the shell) and a park café pavilion (a veranda, a café counter under a menu board with cakes under glass, an ice cream freezer, tables with flowers under green lamps, white wainscot and tall windows onto the park, and a boat and bike rental desk with helmets),
  - the City Hall clock tower and City Hall itself (a rotunda lobby with marble slab floors, paneled walls and a coffered ceiling, the city seal inlaid in the floor as a stone compass under a chandelier and four columns, twin marble stairs up to a gallery of past mayors, the clerk's counter, a paneled, carpeted council chamber under a coffered ceiling with brass pendants over the councillors' desks, portraits of past council presidents beside the city seal and three landscapes of the city's history in molded frames, with wooden public pews and a dais between flags, the mayor's office with oak floorboards, a coffered ceiling, landscapes on the walls, tall daylight windows hung with red drapes, a bookcase wall, a banker's lamp, a portrait and a sitting corner by the sofa under a standard lamp, and a records room of filing cabinets and a map table under a green hanging lamp),
  - Union Station (a concourse of big pale stone tiles between walls of warm cut stone over an oak dado, under tall arched windows, big glowing globe lamps and a timber-beamed ceiling, its name in brass on a green frieze over a big clock, with an oak ticket office of four numbered brass-grilled windows under a lettered TICKETS frieze, a room with its own light, ticket shelves and a safe where the clerks stand behind the counter, a split-flap departures board of trains, a map of the railroad, a wide mural of the express crossing its viaduct above grazing horses, a hanging clock, a round oak and brass information booth under a glowing globe, a compass inlaid in the floor, oak benches with tall shared backs, brass luggage carts stacked with cases, a flower stall of blooms in pails, a stocked newsstand and a cafe, with signed doors out to the platforms),
  - the Bus Terminal (a tiled waiting hall with a wood dado under high windows, a signed ticket counter, double-sided oak benches with travelers' cases, a split-flap departures board, a route map, a schedule, a clock, wall-wide murals of the city and the coast, a newsstand, a coffee kiosk and vending machines, beside numbered covered bus bays where city buses wait, each with doors, window pillars, a lit route sign, mirrors and bumpers),
  - the City Museum (a T. rex skeleton on a herringbone oak floor under a painted prehistoric mural, banners and a lit skylight, a big globe, green galleries of landscapes and portraits over walnut paneling, marble busts, ancient jars in glass cases, two suits of armor and a painted mummy case, and a gift shop with its name in gold over the door),
  - the Public Library (arched windows of daylight around the hall and its name in gold over the clock, reading tables with green lamps, rows of book stacks with subject signs, rolling ladders on the tall wall cases, leather armchairs, a newspaper rack, a children's corner and a globe),
  - the Courthouse (a wood-paneled, marble-floored Hall of Justice with a statue of Justice, tall windows and portraits of past judges, a wood-paneled courtroom with tall windows, flags, a clock, the judge's bench and gavel, jury box and gallery, and the clerk's office),
  - St. Mary's Cathedral (walk in under the rose window: worn stone flag floors, dressed stone walls with string courses and shafts between stained glass in every window, saints in niches, a stone font, pews down a red aisle under candle chandeliers, the altar up three steps, a pulpit, organ pipes and candles),
  - the Grand Theater (a foyer with a box office, a bar, wood wainscot with a gilt rail, white pilasters, gilt mirrors, wall sconces, velvet ropes, posters and the doors "to the house"),
  - the Opera House (a foyer under three gilt chandeliers, with a box office, a coat check, red sofas, posters, and stone stairs up both sides to a balcony bar),
  - the Observation Tower (the tallest landmark in the game at 240 meters, a round fluted tower of pale dressed stone that steps in three times on its way up to a stepped, battlemented crown with a lantern and a flag, with a round glass ticket hall behind a stone arcade at its foot, with photos of the view and a roped way to the elevator, which carries you up to an exhibit on how the game was made, or to an open viewing deck 212 meters high, above every other roof),
  - the City Stadium (walk or ride past the turnstiles through a lit tunnel hung with team banners onto the marked field with its netted goals, corner flags, team benches and a lit scoreboard with the teams, score, clock and scorers, ringed by advertising boards and rows of red and blue seats),
  - the Equestrian Center (ride into the indoor arena with its jumps and flower boxes, white rail, dressage letters, schooling mirrors, pale boarded walls, bands of daylight, flags, sponsor boards, lamps hung from the roof, a viewing stand and a judge's box, and walk down the stable row of ten box stalls and tack on the wall;
  - outside, white-trimmed red barns with cupolas and horse weathervanes, a porch over the arena door, Dutch doors under a shed roof, a gravel yard, tree-lined lawns and a jumping course in the outdoor ring),
  - the City University (a Great Hall with stone flags, cut stone walls over wood paneling, tall arched windows, hammer beams, long tables, portraits of past deans, college banners, candle chandeliers, a crest over the dais and a college library with leather sofas, green lamps and a globe, under the bell tower),
  - the Botanic Garden (a palm house under a white-ribbed glass dome that you walk into, with tall palms in round beds, a lily pool and a stone urn;
  - a glass greenhouse wing on each side, with planting beds of leafy plants under young palms, labeled flowers, hanging baskets, a lily pond and potting tables;
  - and in front, gravel walks, lawns, trees and two flower parterres behind clipped hedges),
  - Westgate Mall (ten shops, each laid out in its own way behind real shop windows, with its name filling the board over the door in its own lettering, and ten more glazed upper-level shops behind a glass-railed, stone-tiled walkway with benches and palms above them, lit by brass pendants and the glow of the upper shops, with plaster pilasters on the tall wall above and a mall map stand at each far end, reached by an escalator at each end of the entrance hall, along a concourse of big pale stone tiles with an inlaid stone compass by the doors, under a long skylight and light strips in a softly lit ceiling, with the mall's name in brass, a big clock and two tall daylight windows on the end wall over the food court, with a tiered stone fountain with a brass spout, palms, kiosk carts and a mall map, dress-form mannequins in the windows, and a food court with striped awnings over the pizza, taco and noodle counters),
  - the police station (front desk under a badge and flags in a sage-green hall, offices, lockers, a coffee corner, the mounted unit's saddle racks, lost-horse posters, an interview room and a holding cell) and the fire station (three numbered engines in the bay with raked windshields, roller lockers, ladders, light bars and chrome bumpers, turnout gear, hoses and ladders on the walls, a brass pole and bell, a duty board and a day room with the station dog's bed),
  - the City Hospital (pale green speckled floors, a wide meadow mural in the waiting room, reception with signs, a waiting room with a TV, magazines, vending machines and wheelchairs, a pharmacy, a ward of beds between heavy folded curtains with drip stands and an exam room),
  - the Market Hall (a glass-roofed hall of market stalls: fruit, vegetables, flowers, cheese, bread, fish, honey and more, heaped in crates under striped awnings with wooden name boards and scales, and a café at one end),
  - the Liberty Monument (a sandstone obelisk with a gilded tip in a square of lawns, trees, flags and flower beds;
  - with a memorial room inside its base with bronze plaques, an eternal flame, wreaths, flags and a book of names under a coffered ceiling),
  - the Art Gallery (white rooms of landscapes, portraits and abstracts with name cards under track lights, sculptures on plinths and a roped-off back wall),
  - the Convention Center (a warm, pale-floored horse expo hall: twelve exhibitors' stands with name boards, screens, printed banners and cloth-covered tables of leaflets under lighting trusses, a stage with a lectern and a coffee bar) and the Science Center (a round hall under the planetarium dome with a rocket, a globe and a pendulum, and a bright white "How Things Work" wing over pale blue-grouted tiles with a DNA helix, hanging planets, exhibit panels on atoms, magnets, light and more, and push-button experiments),
  - the Old Water Tower (a brick pump house at its feet with pumps, pipes and a tool rack and a ladder up to the catwalk around the tank),
  - the Lantern District (a cobbled lane between two tiled timber gates, under strings of glowing paper lanterns, that opens on a square with a tall lantern tree;
  - eight old timber shops you can walk into, each with a keeper behind the counter: a lantern maker, a tea house, a noodle bar, books and prints, herbs and spice, pottery, cakes and buns, and candles;
  - a stone pond with floating lanterns and benches on one side of the square, market stalls on the other, and warm light everywhere after dark),
  - a downtown office tower (a lobby with its name in brass over the elevators, paintings, a café and a mail room),
  - the Canal Bridge over a real canal of dark, rippled water (steps down to a canal path under the arch, closed off by iron railings, with a canal boat moored;
  - railings run along both quays, so nobody walks, rides or jumps into the canal;
  - the canal runs on through the blocks either side, under two cross streets on stone road bridges, past rowboats tied up at quays lined with lamps and planters, and ends at each side in a stone culvert that carries it on under the city),
  - the City Arena's show grounds: a brick gateway, a fenced sand ring with open gates and six jumps, covered stands you can sit in, a judges' stand, a scoreboard and lawns
  - the City Arena (with a stable block of eight straw-bedded stalls with hay nets and tack trunks along a cobblestone aisle with a drain grates, saddles and bridles in the aisle, a wheelbarrow and lamps, and the wood-floored Arena Café beside it with ribbons over the counter and a chalk menu),
  - Old Town (low old streets by the horse market, on the country side, with The Old Horseshoe tavern: a long bar under its sign with mugs and barrels, small-paned windows, plates and pewter tankards on the plate rail, horse prints, ceiling beams and lanterns, dark wood wainscot with a plate rail, a fireplace with a horseshoe and logs, candlelit tables and stairs up),
  - the Liberty Tower skyscraper, the Harbor Point glass tower and the Crown Hotel (each with a lobby you walk into: wood paneling, polished stone floors, lit ceiling panels, the tower's name in brass over elevators with brass doors, security gates, paintings, a reception desk, sofas, and a café, mail room, restaurant or bar down the sides),
  - the Riverside apartment towers (lobbies with brass mail boxes and packages, a bulletin board, elevators, bikes by the stair door, a rug and bench under a pendant lamp, and a laundry room),
  - the City Bank and the Post Office (both with halls you can walk into: the bank's banking hall has a marble slab floor in a dark border, a patterned runner, walnut-paneled walls with pilasters, a coffered ceiling, fluted columns, six tellers' windows, paneled writing desks with green banker's lamps, loan officers' desks behind a brass rail, chandeliers, glowing brass wall sconces, a clock and a round vault door, and the post office has clerk windows behind brass grilles, a wall of PO boxes and writing desks, both lit by hanging lamps),
  - a department store you walk into (from the street: a pale stone front with tall windows between fluted piers, dressed mannequins and wrapped gifts in brass-framed shop windows under striped awnings, a brass-edged canopy with lamps over the main doors, and the name and a clock on a tall glass bay;
  - inside: pale stone slab floors with patterned runners, paneled walls all around with framed prints on the back wall, hanging department signs under a grid of lit ceiling panels and beams, lit glass perfume and jewelry cases with brass corners and vanity mirrors by the door, a store directory, clothing rails, handbags, tables and dress-form mannequins in skirts and pants, fitting rooms, a stockroom and a tea room at the back),
  - the Concert Hall (a glass foyer with a polished stone floor and a box office, glass chandeliers, a grand piano, an easel with the program, a bar, a coat check and a balcony up a staircase),
  - the City Aquarium (a ticket hall with an ocean tank, a round tank of jellyfish and a humpback whale's skeleton overhead, a gift shop, a reef gallery, a touch pool gallery with penguins, and a glass tunnel through the shark tank),
  - the City Wheel (a white ticket hall with a ticket board, a height chart for children, a roped waiting line and a photo counter, and a boarding deck under the wheel),
  - the Observatory (a hall with a round star map laid into its oak floor, walnut paneling, a ring of constellations on the ceiling, a brass orrery with round planets behind a rail, a solar system mobile, meteorites in glass cases, pictures of a galaxy, a comet and the moon's phases, a planetarium with a star projector and reclining seats under a starry ceiling with the night sky painted all around its walls, star charts of the Winged Horse, the Hunter and the Big Dipper, a moon globe, and a gallery of brass telescopes, spyglasses and astrolabes),
  - a parking garage (walk up its ramps deck by deck to the roof, past painted bays with parked cars with windshields, mirrors, head and tail lamps, bumpers and license plates, numbered levels and strip lights;
  - an elevator lobby with a pay machine),
  - the TV Tower (a red and white steel lattice mast on four legs with two square glazed decks, broadcast dishes and a banded antenna, over a round glass ticket hall with elevators under a "TO THE TOP" sign, a souvenir shop with a postcard spinner, a model of the tower in a glass case, a ring of ceiling lights and a working news studio),
  - the Sports Center (walk into its arena under steel roof trusses, a catwalk ring and a band of high windows: a foyer with tickets, snacks and a trophy case, a basketball court with team benches and ball racks ringed by stands and a team-blue wall under a lit scoreboard, banners of past wins and rows of high lights, and locker rooms),
  - the City Zoo (with a Reptile House of terrariums with lizards on branches under heat lamps and name cards, vines from the beams, a rock-ringed turtle pool and a dark night room, and steps into the aviary),
  - the Pet Adoption Center (a red-brick house with white trim, a green roof, a cupola and a horse weathervane: a lobby with the adoption desk, a hall of dog runs with a puppy pen, a cat room with climbing trees, wall shelves and a kitten pen, a check-up room with a grooming tub, a play kennel where you get to know your pet, and a fenced play yard with a tunnel, weave poles and a paddling pool),
  - the Majestic Cinema (walk into its lobby: red carpet, film posters in lit cases, fluted pilasters, a gilt cornice, a stepped ceiling ringed with bulbs, a candy counter with a popcorn machine, popcorn tubs and a drinks fridge under a "NOW SHOWING" board, a horse film standee, lit posters and the doors to two screens),
  - an ice rink (walk through the wood-floored skate rental hut, with skates hung in pairs, a wood stove, a cocoa stand and photos of past winter fairs, to the ice),
  - the City Pool (cushioned wooden loungers you can sit on under striped umbrellas, floats on the lane lines, an open gate in iron railings, small white tiles with blue grout, a lifeguard chair, life rings, a pool rules board, changing rooms with lockers, towels and showers, and a snack bar with its menu),
  - a carousel plaza (step up among 21 carved horses caught in mid-gallop, with flowing manes and painted saddles, under a lit canopy with a scalloped edge and around a mirrored center;
  - a ticket booth) and the bronze Horse and Rider Plaza (every one of the 54 places on the World map now has a way in,
  - and the new City Hall, arena stables, park café, office tower and tavern stand in their places in the city).
  - Front desks, ticket counters and the opera's grand stairs inside these places are smooth marble rather than rough fieldstone.
  - The potted plants in the lobbies, halls and foyers are potted palms with long arching leaves in rimmed clay pots.
  - The sofas there have split seat and back cushions, rolled arms and short wooden legs.
  - The benches are slatted wood on iron frames with arm rests.
  - The shelves hold bottles, lidded jars, rows of books and labeled boxes.
  - The aquarium's fish are eight painted reef kinds, from clownfish and blue tangs to butterflyfish and parrotfish, with sand tiger sharks, spotted eagle rays and moon jellies that pulse and drift, and lizards bask on rocks in the reptile house tanks.
  - The fish in the aquarium's tanks and shark tunnel and in the zoo's night tank swim in small schools of one color, turning gently at varied speeds with a wag of the tail, while the sharks and the ray glide slowly overhead; they move only while you are near.
  - The chairs have turned legs, seat pads and slatted backs, and the tower lobbies have paintings between brass sconces above their paneling.
  - The paintings in the museum, galleries, lobbies and halls are oil paintings of the game's own world: its horses, a rider at the ranch, fields in fall, the coast and a mountain cabin, with portraits of townspeople against dark studio backdrops, in visible brushstrokes under an aged varnish.
  - No painting, rail, case or plant stands in a landmark doorway: the build checks every doorway and fails if anything blocks one.
  - The check covers the whole height of each opening, so a slab or frame hanging into the top of an arch fails it too, and the museum's fossil slab now hangs clear of its gallery arch.
  - Windows on the city's landmark buildings mirror the sky and a soft skyline by day, and glow warm at night.
  - Every upper-level shop of Westgate Mall has its own door beside a glazed window, and the palms, shelves, window bases and windows that stood in mall, City Hall and department store doorways have moved aside.
  - City Hall, the Post Office and the Police Station have stone slab floors instead of checkerboards, and the mall has a gold-edged welcome panel at its doors.
  - The lamps in the big halls reach across the whole room, so the far ends of the station, cathedral, mall and arenas are lit too.
  - The bank, department store, Union Station, Westgate Mall and City Hall are lit like real rooms: on 4 GB and larger devices their main lamp casts soft shadows, and their floors darken softly toward the walls and corners and under counters, desks, benches, pews and fountains.
  - In all five, warm light fades smoothly, with no rings, onto the walls around the sconces, onto the floors and ceilings around the chandeliers, pendants and globe lamps, onto the desks under the banker's lamps, and onto the floor and the softly lit ceiling around the department store's ceiling panels (the bank, City Hall, Union Station and the mall have softly lit ceilings too) and the mall's light strips, and onto the mall's concourse in front of each lit shop window.
  - Each landmark is built in floor-plan pieces, so every room is lit by the lamps above it, also on phones and iPads that light each piece with only three lamps.
  - St. Mary's Cathedral is honey sandstone with a deep pointed doorway, a tracery rose window, stepped buttresses, wooden belfry louvers and two ribbed spires with gold crosses.
  - The Opera House is rose and cream with arched windows, fanlights over its three doors, a balustrade and a green copper dome with gilt ribs.
  - The City Stadium has open concourses behind brick parapets and tall piers, club banners, a brick gate under the stadium's name, and a white roof hung from masts.
    - Its piers are weathered concrete with a joint line between pours, on a darker foot, and a stone bracket carries each concourse floor (B2089).
  - The Market Hall has a brick gateway with its name and a clock, glazed gable ends, curved iron brackets and a vent along the ridge.
  - City Hall is ochre with white corner stones, a steep slate roof with dormers, a balcony over its porch, and a clock tower with a bell.
  - Its front square has a round fountain with benches, and clipped gardens with trees and flowers on either side.
  - The City Bank is a gray granite block with a giant arched window in bronze over its doors, square pilasters and globe lamps on its steps.
  - City buildings are finished on every side: the Grand Theater has pilasters, arched windows, a stage tower and a stage door, and the Fire Station and Bus Terminal have brick piers and windows at the back.
  - Westgate Mall and Hartwell's have delivery doors, service doors and rain pipes at the back.
  - The University's Great Hall, the Equestrian Center's arena barn, the City Pool, the Observatory and the Old Town Tavern have windows and doors at the back too.
  - The Old Water Tower is a tank of wooden staves and iron hoops over a brick pump house, in a small square with trees and benches.
  - The City Museum has a deep red wall behind its columns and the Courthouse a slate blue one, with stone door frames and hanging lanterns.
  - People, horses and barrels stand on the street itself, and the curb is a real step up to the sidewalk.
  - Hartwell's department store is stocked like a real one, with dressed mannequins, rails of dresses and jackets, tables of folded knits, a shoe salon with sofas, and hats and handbags.
  - The Science Center has a plasma ball, a row of swinging steel balls, a train of gears, a static globe and a light table to look at, a red biplane hung over them, and a starry ceiling over a pendulum with a compass star.
  - Two murals fill the end walls of the Science Center's long hall, one of the solar system and one of the Earth cut open down to its core, over a speckled slate-blue floor, and the planets hanging in the hall have their own real faces.
  - The Concert Hall has a full grand piano with its lid up, quilted red doors with brass portholes, a lit bar of bottles and rails of coats in the coat check, and the Bandshell's stage has the same piano.
  - Sit at either piano's bench and you face the keys with your hands on them, and real piano music plays: Beethoven's Für Elise and part of Debussy's first Arabesque.
  - Westgate Mall's shop windows, Hartwell's windows and the clothes shops show full dressed mannequins and clothes on hangers, and the police front desk and the courthouse have brass-tipped flags hanging in folds.
  - The University's Great Hall has a common room at one end, with a great stone fireplace, wing chairs, a sofa, chess tables and bookcases, and rows of chairs on either side of a red carpet leading to the dais.
  - Four woven tapestries hang in the Great Hall, for honor, growth, wisdom and learning.
  - The Hospital has a stocked pharmacy under a green cross, a second waiting area with sofas, a children's table with a bead maze, and an exam room with an eye chart, a scale, an X-ray viewer and an exam lamp.
  - Bookcases in the Library, the University, City Hall and the mall's bookstore hold real-looking books, with leather and cloth spines, matched sets, leaning books and stacks.
  - Printed posters and playbills hang in the Opera House, the Grand Theater, the Concert Hall, Union Station and the Ferris wheel's ticket booth.
  - City Hall has a carved seal in the council chamber, flags hanging in folds, draped curtains in the mayor's office and named counters for permits, licenses and records.
  - The mall's toy store has stuffed ponies, teddy bears and a toy train on its track.
  - Its shelves hold printed puzzle, train, paint and telescope boxes, beach balls and ring towers.
  - The mall's saddlery, the Police Station and the Convention Center show the same English and Western saddles your horses wear, on wooden stands.
  - So do the racks in the City Arena's stables.
  - Cafe tables in the city are set with coffee, cake, a menu and flowers.
  - The Sports Center's court has a blue apron, lit boards behind the hoops and a stand at each end.
  - The Science Center has a walk of the planets, from the sun to Neptune, inlaid in its floor.
  - The Observatory is white with tall windows, a blue frieze of gold stars, a stepped portal, and a dome whose open shutter shows a telescope.
  - The Post Office is red brick over cut stone, with arched windows, corner stones, a bracketed cornice and a stone middle with its clock.
  - The Old Horseshoe tavern has a walnut pub front with small-paned windows, amber lights, lanterns, barrels and a hanging horseshoe sign.
  - The City Pool's bathhouse has a blue tiled foot, round windows and striped awnings, and a blue water slide stands beside the pool.
  - The Central Park café has sage boards, a veranda with bracketed posts, pickets and lanterns, window boxes and a little lantern tower with a weathervane.
  - Union Station has stone corners, arched windows, a clock tower with an arched stone door and a glazed iron canopy, and fan windows in its round ends.
  - A green steam engine, the Palomino, stands at platform one with its tender and two red coaches, beside a finished back wall of arched windows.
  - The TV Tower stands on a stone base with lamplit steps, a white-framed glass hall, a canopy with its name and a planted forecourt.
  - The Horse and Rider Plaza has clipped hedges in stone curbs with openings on all four sides, corner trees, flower beds, stone paths and chain posts around the statue.
  - The City Wheel stands on a stone-edged platform with white railings, planters and benches, and its white ticket hall has a striped awning and its name in lights.
  - Carousel Plaza has a cobbled ring with rays of pale stone, trees around its edge and a striped ticket booth with a peaked tent roof.
  - The Bandshell's back has a stage door, windows and a concert poster, and the Science Center's shows the planets in order along a blue band.
  - The grass of the city parks stops at the curb, clear of the road.
  - Each of the city's small parks has brick walks from its four sides to a garden with clipped hedges and flowers in the middle, benches beside the walks and shade trees on its lawns (B2241).
  - Central Park has a round brick plaza around its fountain, where the benches and lamps stand, and edged brick walks from it to the park's four corners, the pavilion, the bandshell and the playground (B2273).
  - Every street around a small park, Central Park and the canal is paved across its full width, with a curb and a sidewalk along the lawn.
    - Cars, buses and riders use these streets too, with parked cars, crosswalks and traffic signals, and people walk around the parks and along the canal's quays (B2245).
  - The Majestic Cinema's back has exits, a scenery dock, high windows and a painted wall sign, and the City Aquarium's has a tiled foot, white fins, wave bands and a keepers' dock.
  - The hospital, the gallery, the apartments and the two tallest office towers have doors, windows and loading bays at the back.
  - The platforms are paved, with iron brackets, hanging lamps, name boards, benches and a cart of trunks.
  - Westgate Mall has a row of shop windows under striped awnings, and a tall glazed entrance between stone pylons with its name above.
  - The Convention Center has white steel fins along its glass, event banners and a wide canopy on slanted white legs with its name on top.
  - The Courthouse is white stone outside, with fluted columns under a true gable, tall windows on every side and a green copper dome on a ring of windows.
  - The City Museum is warm dressed stone with eight columns, show banners, arched windows down its sides and a railed terrace.
  - The Public Library is red brick with white stone corners, arched windows, a columned porch carrying its name and a low green dome.
  - The Police Station is red brick over a grooved stone street floor, with sash windows and a stone porch with blue lamps.
  - From the street the arena stables have big braced doors slid open on a rail, windows with green shutters and flower boxes, a stone foot, straw bales, a trough and two cupolas with weathervanes.
  - The arena stables have heavy timber posts and ceiling joists, braced stall fronts with kick boards and a ladder up to the hay loft.
  - Their saddle pads drape down both sides of each saddle with a white edge, under leather flaps.
  - The tower lobbies have a plaster cornice, a dark baseboard and a coffered ceiling of deep beams around the lit panels.
  - The Central Park café has beadboard wainscot and park prints on its inner wall, white ceiling beams, potted palms and a menu easel.
  - The Post Office hall has plaster beams across its ceiling, a hanging "STAMPS PACKAGES" sign over a paneled counter, tied packages and letters in the sorting cubbies, a package cart, palms by the doors and a map of the postal routes.
  - The museum's T. rex strides on two clawed feet with its tail held out behind, and has a rib cage, two tiny arms, an open skull and long teeth, behind a brass rail.
  - Slabs of a sea reptile, ammonites and ferns hang on the hall's walls, and charts tell the story of life, how big a T. rex was beside a horse and you, and how the horse grew over 55 million years.
  - The cathedral nave has a ribbed stone vault, with diagonal ribs crossing each bay and gilt bosses where they meet.
  - The Police Station and the hospital have suspended tile ceilings with lit panels; the police lobby has a wainscot, a clock, a city map and plants, and the hospital has handrails, a green guide line on the floor to the ward and landscape prints.
  - The fire station has steel beams and joists over the engines, painted bay lines, trench drains, wheel chocks, a hose drying rack and caged work lamps.
  - The library reading room and the courthouse hall and courtroom have coffered ceilings with gilt bosses.
  - The library's loans desk stands on a dark oak kick board.
  - Book stacks and side shelves in the library, hospital, university, mall, department store, City Hall, aquarium, towers and tower lobbies end in slim end boards, so you can see down every aisle where wide plank walls once ran across the rooms.
  - The art gallery has frosted lay-lights in its ceiling, another bench and two more sculptures, and the bus terminal hall has steel ceiling beams with lit strips between them.
  - The science center's west wing has touch-screen kiosks, a ball-and-stick molecule, a magnet table, hanging sound baffles and a bench.
  - The equestrian center's barrel roof has steel arch ribs over a pale board liner, with a ridge light down its whole length.
  - The city pool's changing rooms have blue wall tiles, mirrors over a shelf, towels on hooks and tile ceilings, and the ice rink's rental hut has real skates with boots, cuffs and blades on its shelves.
  - The Riverside apartment lobbies have stone slab floors, a wood wainscot, a plaster cornice, a sofa and a slatted bench, and the Ferris wheel ticket hut has a terrazzo floor.
  - The water tower's pump room has pressure gauges, red valve wheels, a control panel with dials, a log book and a caged lamp over the door.
  - The City Zoo has animals: striped zebras graze on a dry savanna, bison graze by a barn and a hay rack, king penguins waddle on a rock island and swim around its moat, flamingos wade in a lagoon, and macaws perch and fly in a mesh dome you can walk through.
  - The zoo's paths run under real trees past a tiered fountain, flower beds, benches and lamps, and every enclosure has a name board.
  - The zoo's reptile house has a jungle leaf band around its upper walls, a rock-work dado and warm heat-lamp strips over the tanks.
  - The zoo gate's two ticket booths are hollow timber booths with a TICKETS board, a glass-screened window over a counter, a cash register, a stool and a back door, so a clerk can sell tickets from inside.
  - The Concert Hall's bar and coat check have wood paneling, framed concert posters, brass sconces and a long mirror behind the bar.
  - The bandshell is an Art Deco shell of five arches with a glowing strip behind each, a sunburst on the back wall, a grand piano, drums and an orchestra's chairs on the stage, and rows of benches on the lawn.
  - The bandshell's band room has a dressing mirror ringed with bulbs, a rail of band jackets, music stands, instrument cases and prints.
  - The Convention Center's twelve stands have steel frames, name fascias and their own goods, from saddles and hay to riding jackets, with carpeted aisles and a draped stage.
  - Printed banners of horses hang over the Convention Center's aisles, each with one word: Ride, Care, Show, Race or Tack.
  - Water spills off the upper bowl of Westgate Mall's fountain in thin sheets and lands in a ring of foam.
  - The Crown Hotel's bar has leather sofas and armchairs to sit in, framed paintings, a polished granite bar top with brass taps, and glasses on the tables.
  - Union Station's ticket counter, the Concert Hall's bar and the City Bank's writing desks have polished granite tops.
  - Union Station, Westgate Mall, the Bus Terminal and the Concert Hall have floors of honed limestone tiles, and the Convention Center and Fire Station have polished concrete.
  - The Bus Terminal's lower walls are green glazed tile, and the Fire Station's are white glazed tile.
  - The cathedral's altar stands before a carved oak screen with painted and gilded panels, under three tall stained glass windows, behind a communion rail.
  - Westgate Mall's shops have recessed ceiling lights, the phone store has a stone floor, and the toy store has woven rugs on a wood floor.
  - The police station's front hall has framed pictures and lost-horse notices on its walls.
  - Carpet runners in the city's halls have woven medallions in a second color with gilt edges.
  - The department store's shoe and hat salons have framed prints and brass wall lamps, and the aquarium has a polished concrete floor.
  - The hospital's exam room has a supply counter, glass-fronted cabinets, a mirror over the sink and framed pictures.
  - Painted walls in city buildings show slight wear, and every room has soft shading in its corners and along its ceiling.
  - The Crown Hotel's dining tables have cloths that hang in folds, and its bar has rounded leather sofas and bottles of many shapes.
  - The opera house foyer has woven silk walls over marble panels.
  - The police squad room has steel lockers, filing cabinets with drawers and paintings.
  - The hospital and the police station have white acoustic ceiling tiles, and the hospital's waiting rooms have padded steel chairs.
  - The Courthouse's tall walls have piers, molding frames and portraits of past judges.
  - The Crown Hotel and the Riverside Apartments have patterned wallpaper, and the office towers have paneled lobbies.
  - The Convention Center's stands have fabric walls with large horse prints.
  - The Art Gallery has a bronze rearing horse by its front desk.
  - The Public Library and the City Museum have plaster piers and raised frames up their tall walls, and two old portraits hang by the Library's clock.
  - Offices, stores and the hospital are lit by white ceiling panels, and the older halls by warm bulbs.
  - The Sports Center's arena has sound panels and oak boards on its upper walls.
  - Furniture in the city's halls casts a soft shade on the floor, and desks, pews and wall panels have a continuous oak grain.
  - Each Riverside Apartments lobby has two places to sit, a standing lamp and a beamed ceiling, and the Science Center has sound panels on its walls.
  - The Fire Station has brick walls over white tile, and the Convention Center has felt sound panels around its hall.
  - The ice rink hut has board walls under oak joists, the Crown Hotel's elevator doors carry bronze sunbursts, and the Hospital's beds have curtains that draw around them.
  - Cafe tables in the city stand on iron feet, with a napkin holder on each.
  - The city's halls have white light panels, and their doorways are lined in wood or stone.
  - The Convention Center's stands have skirted tables, carpets and real hay bales, the toy shop's walls carry fair posters, and the mayor works at a paneled desk between draped windows.
  - The Sports Center has padded walls around the court, and the parking garage has a ribbed concrete ceiling with pipes and strip lights.
  - The Science Center's exhibits stand on oak and steel drums, and the hospital ward has handrails and a nurses' duty board.
  - Inside doorways have wooden casings, and the bars and counters have paneled fronts.
  - Westgate Mall's shops have paneled lower walls and ceiling moldings, the department store's clothes stand on bordered carpets, and Liberty Tower's lobby has a second group of sofas you can sit on.
  - The courthouse lobby has a marble statue of Justice in a pleated gown, with a sword and brass scales, and City Hall's stairs have paneled sides.
  - City Hall's council chamber has paneled desks facing the public, the mayor's bench on its dais, a clerk's table, a lectern and a rail in front of the pews.
  - The Science Center's long wall has big models of an atom, a magnet, a prism, planets, a wave and gears, each over the exhibit it explains.
  - Westgate Mall's floor has marble bands with rose diamonds and brass edges along the shops and around the fountain.
  - City halls are lit from their lamps down, with pools of light on the floor, shaded columns and pale ceilings, and the public halls have oak benches with leather seats.
  - The city's grand halls have woven Persian carpets in red, blue or green, and the Police Station has a polished terrazzo floor and a tiled cell.
  - The Opera House and the Concert Hall have dark red padded leather doors, and the hospital has an oak reception wall.
  - The University's Great Hall has long tables laid for dinner, and the TV Tower's shop has a spinner of printed postcards.
  - City Hall's two stairs rise to landings that open onto the gallery over the lobby.
  - St. Mary's Cathedral has pipe organs in carved oak cases and a gallery over its west door.
  - Its side arms have oak paneling, a small chapel with an altar, pews and a rack of candles, and pews for the choir beside the organ.
  - Union Station's front wall has stone piers, tall windows and travel posters, and its hanging clock has four painted dials.
  - The parking garage has smooth concrete decks and a painted elevator lobby, and the Sports Center's locker rooms have a concrete floor and team-colored walls.
  - Wood floors in the mall shops, City Hall, the arena cafe, the Observatory, the library, the bandshell and the park pavilion have boards of a real floor's width.
  - The Fire Station's engine floor has white tiled walls under a red line, open lockers of coats, boots and helmets, a brass pole with a landing mat and a workbench.
  - The City Hospital's lobby has folding wheelchairs with spoked wheels and stocked, lit vending machines.
  - The Arena Cafe at the City Arena Stables has cream and barn-red walls, a wall bench, prize ribbons and cakes on the counter.
  - The City Parking Garage has an attendant's booth, a striped barrier, floor arrows and a bright elevator lobby.
  - The Crown Hotel's lobby has a chandelier, gilt paneling, a key rack behind the reception desk and a brass luggage cart.
  - The city's four tower lobbies, the Fire Station and the Riverside Apartments have bright ceilings.
  - The Market Hall's stalls have painted counters, price cards and slatted crates of produce.
  - The rooms beside the tower lobbies are a laid dining room, a bar with lit bottle shelves, a mail room with brass boxes and cafes.
  - The Bus Terminal's waiting hall has green stone lower walls, a ticket counter with two clerks behind its brass grilles, blue luggage lockers, stocked vending machines and a coffee stand under a striped awning.
  - The Riverside Apartments' two lobbies have brass mail boxes in a walnut case, a stone elevator front with floor dials, woven carpets, armchairs and glass globe lamps.
  - Bicycles with spoked wheels stand in a rack in each apartment lobby.
  - The Convention Center's hall has steel roof trusses on columns, a saw-cut concrete floor, a carpet runner to registration, exit signs and acoustic panels.
  - The Majestic Cinema's lobby has a picture-palace carpet with a dark border and a gold pinstripe around a woven art-deco field of gold lattice, navy-and-gold fan shells and navy dots, with a wool pile, repeating about every meter.
  - The Majestic Cinema has two screens, each in its own hall behind the lobby, showing two of six silly horse cartoons made for the game.
  - The six are Biscuit and the Runaway Carrot, Pickle Goes to the Moon, Waffles Jumps Everything, Nugget's Very Long Nap, Detective Pepper and the Missing Hay, and Mabel Learns to Dance, each a little over a minute long with its own music.
  - A new random pair is drawn every ten minutes, never the same film on both screens and never swapped while you are in a hall, and the two posters by the hall doors are playbills of all six.
  - The board over each hall door names the film playing in that hall at the moment, and changes with the pair.
    - Screen A shows "Biscuit and the Runaway Carrot": a pony's breakfast grows legs and runs, and he goes after it at a gallop, on roller skates and in a clever disguise.
    - Screen B shows "Pickle Goes to the Moon": a pony who heard that the moon is made of sugar builds a rocket out of a barrel and takes one little lick.
    - Each film starts from its title when you walk into the hall, runs a little over a minute with its own music and sound effects, and then plays around again.
    - Nearly 50 people sit in each hall while its film plays: couples, friends and families with children, some with a striped tub of popcorn (B1806).
    - They watch the picture, glance at a neighbor now and then and laugh together, and the free chairs between them are yours to sit in.
    - The oldest iPads draw about half as many people.
    - Screen A is red and gold under a gilt coffered ceiling, and Screen B is midnight blue under a ceiling of stars.
    - Both halls have padded walls, gilt pilasters with lamps, a stage with curtains, lit aisles and 280 tip-up seats in all, and you can sit in every one.
    - The padded doors from the lobby stand open, with the film's name over each and its poster beside it.
  - The board over its candy counter reads REFRESHMENTS, as a picture-house stand does.
  - Its doors to the screens are buttoned red leather with a brass stud border and a round porthole in each leaf.
  - The line for the screens runs between brass posts on a sagging red velvet rope.
  - Its drinks fridge is a red cabinet with a lit header and steel shelves of bottles and cans behind a glass door.
  - The aquarium's shark tunnel is an arch of glass on steel ribs with handrails and a line of light along the floor, and sharks and rays glide over your head.
  - St. Mary's Cathedral has warm sandstone vault ribs and stained glass in small leaded panes.
  - Its pews face the altar, with paneled backs, top rails, shaped ends and a front lip, and you can sit in every one of them.
  - Its walls inside are cut sandstone in courses with thin mortar joints, in a warm honey tone, instead of flat plaster.
  - The cut sandstone of the cathedral, the Canal Bridge and the city's other stone halls shows the real stone's bedding, pits and worn corners (B2247).
  - Its stained glass glows as if lit from outside: each lancet has a deep blue field in a ruby and gold border, three round medallions of haloed saints and a pointed head.
  - The rose window sits whole below the vault, a wheel of twelve ruby and blue petals in sandstone tracery, and the two tower piers inside the west door and the transept wall ends at the crossing are plastered, with a stone plinth on the piers.
  - The museum's T. rex stands on a dig bed scattered with fossil pieces, with a bronze name plaque on the plinth.
  - Its fossil slabs hold fish in relief with a curved spine, ribs, skull and tail over bronze FOSSILS plates, its banners have gilt borders, ammonite emblems and gold fringes, and its globe is round, with land masses and a brass meridian on a three-legged oak stand.
  - Its side galleries open through both arches again, with the paintings hung on the wall between them, and its globe is a smooth sphere with an antique map of seas, continents, ice caps and a graticule.
  - Its bones are round and tapered, with knobbed hip, knee and ankle joints, disc vertebrae with tall spines, curved ribs around a deep chest and a tail that thins to a point.
  - In the slimmer office towers the lobby's sofas sit beside the entrance runner instead of on it.
  - The tower lobbies', Concert Hall's and Grand Theater's foyer runners are patterned, with a dark border, a gilt line and lozenges, instead of a flat red or blue sheet, and the cathedral's aisle runner has a dark border and a gilt line.
  - The red, blue and green runners in the opera, theater, cathedral, courthouse, library, post office, concert hall and tower lobbies have a woven damask field of small quatrefoils on a faint trellis, with a twill and wool pile, instead of flat color.
  - Their ends finish in close-set tan wool fringes instead of sparse white tufts that looked like road paint.
  - The aquarium's tanks are lit from above, with sand, rock reefs, six kinds of coral, tall kelp and printed cards that name the fish, and both side galleries look into the shark tank through a long window.
  - In the aquarium's touch pool, sea stars and urchins lie under clear shallow water, and at the end of the room penguins waddle on an icy shore and swim behind glass.
    - The penguins' ice stays behind the glass, and the slippery-ice warning comes only on real ice, never in the walkway.
  - The tunnel's kelp sways in gentle S-curves with leaf blades instead of standing as straight sticks.
  - The Post Office waiting line has a bordered red runner between brass posts with a sagging velvet rope.
  - Each Post Office clerk window has its name card hung square on the beam above it, and its brass grille runs from the counter up to a wood head over the glass.
  - The Equestrian Center's stable row has ten box stalls built like the City Horse Market's.
    - Its front and back doors open onto the aisle, so you walk in between the stalls and the tack wall.
  - The City Horse Market, the Equestrian Center and the City Arena stables share the same box stalls.
    - Every stall door swings open as you walk up, like the ranch barn's, lets you walk into the stall and shuts behind you.
  - The City Pool's slide starts straight off the edge of its platform, and its NO RUNNING board stands on two posts.
  - Every city landmark that keeps hours shows shut, paneled doors in its doorways while it is closed.
  - The courthouse's jury box seats twelve jurors and two alternates in two rows, the back row raised a step.
    - The JUDGE plaque sits centered on the judge's bench, and the courtroom flags hang in folds from brass-tipped poles.
    - Its hall portraits hang flat on the plaster above the paneling.
  - The library's desk reads CIRCULATION, a small QUIET PLEASE sign stands on it, and the section signs stand on top of the stacks.
  - The Opera House's doors to the main floor are signed ORCHESTRA.
  - The Opera House foyer has red silk walls, arched windows, an ivory and gold balcony front, and red carpet with brass rods on both stairs.
    - Each has board partitions with an iron cap, posts, a kick board with bars above, and a hinged door on strap hinges with a latch and a name plate.
    - A few doors stand open into the brick-paver aisle, and blankets hang over some of the others.
    - Inside are straw bedding, a bale, a water bucket on a hook and a hay net.
  - Landmark doorways no longer flicker where stone, brick, plaster and door frames met in one plane.
  - Its cast-iron columns are painted cream with molded bases, flutes, gilt bands and capitals, its runner has a walnut border with gilt-outlined lozenges, and its windows have glazing bars.
  - The tower lobbies' seating groups sit on a bordered rug around an oak coffee table with a glass top, books and a brass bowl, with lit lamps on side tables.
  - Their elevators have brushed steel doors, their security gates are steel posts with card readers and glass flaps, their runners have walnut borders and gilt-outlined lozenges, and each tower's full name fits the band over the elevators.
  - Their lobby rugs have a walnut inner line, corner lozenges and a colored medallion, and the sofas have contrasting cushions.
  - The Old Town Tavern has framed hunting and horse prints along its back wall and a shelf under its horse brasses.
  - A long ribbed brown mat leads from its doors to the bar, and three green-shaded lamps hang over the bar stools.
  - Elevator doors across the city have brass kick plates, a sill plate, dark reveals and a brass call plate, and terrazzo floors have fine chips.
  - Under its beams and wagon wheel lights, the tavern has booths, round tables with a checkers game, wing chairs by a stone fireplace, a dart board, and a small stage with an upright piano and a fiddle.
  - Two low stone steps lead up to each of its doors, so you walk in from the street without catching on the sill.
  - Its fireplace is coursed stone around a sooty firebox on a raised hearth, with logs burning on an iron grate, firelight on the floor, a chimney breast to the ceiling and an oak mantel with candlesticks and a clock.
  - Its tables are set with plates and pewter tankards, and iron lantern sconces glow between the prints on the back wall.
  - Its back bar holds rows of green, amber, clear and ruby bottles under a green OLD HORSESHOE board with gilt letters, and the bar stools stand on three legs with brass foot rings beside a brass foot rail.
  - Iron lanterns with glass sides and pointed caps hang from the beams.
  - The Sports Center arena, home of the City Gallopers, has folding seats on three sides, a lit scoreboard, a ribbon board, championship banners and the team's crest in the center circle.
  - Its lobby has a wall of champions with trophies and framed shirts, a snack bar with stools and a popcorn machine, and a ticket desk, and its locker rooms have steel lockers, some standing open.
  - Past seasons' banners hang by the lobby's front doors, and each locker room has the team crest, a coach's board with a play drawn on it and towels on hooks.
  - Its basketball court has painted keys, free-throw circles and three-point arcs, and its hoops have clear backboards in white frames, open orange rings with nets and padded stanchion bases.
  - Above the ribbon board its drum wall has cream pilasters between the bays, a white rail under the high windows, and championship banners in team colors with a gold star and fringe.
  - The Police Station front desk has a paneled wood front on a dark kick base with a brass badge, steel posts in its glass screen and a speaking slot.
  - The Police Station has a gray terrazzo floor and paneled walls, with the mounted unit's saddles on stands and a corner with a show saddle, framed horses and an oak bench.
  - The squad room has paneled desks with screens, papers and green lamps, a case board with photos joined by red string, and the mounted unit's saddles on wall racks.
  - The holding cell is brick, with iron bars from wall to wall, a barred door standing open, a bunk with a mattress and blanket, a bench, and a steel basin and toilet.
  - The police front desk screen, the police entrance glass and the Sports Center trophy case are now clear glass you can see through.
  - The Post Office counter screens, the cinema's snack case and poster frames, the observatory display cases, the bus terminal ticket windows, the stadium box windows and the park café counter case are clear glass too.
  - The Opera House foyer has a coffered ceiling with gilt bosses and a paneled dado along its rose back wall.
  - The Science Center's round hall has a blue dado and lit exhibit posters on its gray wall panels, and its pendulum swings over a dressed stone pit with a dark dial ringed by brass hour pins.
  - The Courthouse's great hall has framed portraits of past judges where blank canvases hung, a molded band halfway up its tall walls and two flags by the back wall.
  - The Public Library's circulation desk has raised wood panels in dark molded frames on a dark kick, a top rail and a brass LOANS plate, and the reading-room clock has a dark rim and hour marks.
  - The Fire Station's engines carry their names, ENGINE ONE, ENGINE TWO and LADDER ONE, across their cab fronts, with round chrome headlamps and black corner trims.
  - The University is entered through a stone gatehouse with a great arch in the shape of a horseshoe, between two stair turrets under a steep slate gable with a round window.
  - The University's quad is a real college court: brick ranges with stone-framed leaded windows, some of them lit, buttresses, oak doors, a mowed lawn, lamps and benches along the stone walks, and a tower clock with hands.
  - City halls and shops are lit warmly and evenly from the inside, day and night, where the gray outdoor light once left them dim and nearly black after dark.
  - The University's Great Hall has benches on legs, a red runner down each long table, candles in the candlesticks and plates laid at every place.
  - Its walls have raised walnut panels, you can sit at the long tables, the two chairs on the dais face the hall, and the college library's reading tables have leather chairs.
  - The Botanic Garden's lily pond shows clean water instead of black shards where the water met its stone rim.
  - The aquarium's outdoor seal pool shows its water, which sat below its rim.
  - The City Aquarium's front rolls up in white, sea-green and blue waves with riveted portholes at its corners.
  - Three seals bask on the rocks of the pool outside it, and a bronze whale's tail rises from a second pool.
  - The Concert Hall's foyer is clear glass between slim white frames, with its name in lit letters over the doors, music banners on flagpoles and two smooth paneled shells behind.
  - Its shells carry ribbon windows, it stands on a pale stone base with stone steps, and around the back are a stage door and a loading dock.
  - The Observation Tower has round stone arches, a wide flight of steps between lamps, and its name over the way in.
  - Inside, you can walk all the way around its ticket hall, past the elevators, the souvenir stand and the photos of the view.
  - The Sports Center has a running track with marked lanes around a mowed soccer field, floodlights and tennis courts with nets behind wire fences.
  - The covered stands on both sides of the field have red and blue seats, and you can sit in them.
  - Clipped round shrubs grow in the stone planters outside the city's public buildings.
  - The City Hospital is a brick ward tower with a window to every room, a pale entrance wing, a red ambulance bay, a landing pad on the roof and a small garden with benches.
  - The Science Center's planetarium has a paneled dome, and a red and white rocket on its pad and a bronze armillary sphere stand on the lawns either side.
  - The Fire Station has stone lintels over its three engine bays, lanterns, a clock on its hose tower, a flag, a hydrant and a marked drive.
  - The Art Gallery is a white finned hall set askew on a stone base, with a sculpture garden, a pool with a bronze ring and posters of the season's shows.
  - All four have their names in letters that glow after dark.
  - Each ground-floor shop at Westgate Mall has its own floor, walls and fittings.
    - Boots lines its walls with pairs of boots and has try-on benches, and the Saddlery has eight saddles on stands, bridles worn by horse's heads and folded blankets.
    - Toys has a train table, a rocking horse, block towers and kites on the ceiling, and Books has bookcases across the room and a reading corner.
    - Shirts has rails, a round stage of dress forms and fitting rooms, and Jeans has a brick wall, a workbench of folded jeans and pipe shelving.
    - The food court has tiled kitchens with menu boards and big pictures of pizza, tacos and noodles, and a printed map by the doors and at each end of the upper level shows every shop.
    - The upper level has striped awnings over its shop windows, a carpet down each walkway and big posters over the front doors.
    - Gifts has lit glass cabinets and round gift tables, Phones has long tables of lit phones under printed advertisements and walls of patterned cases, Sports has a hoop on a half court, bins of basketballs, soccer balls and volleyballs, running shoes and team shirts, and Hats has hat walls and hat trees.
  - The City Ice Rink, the Bus Terminal and the Canal Bridge have been rebuilt outside.
    - The Ice Rink is one sheet of ice with its painted lines and blue-topped boards, under an arched roof on white trusses hung with lights, beside a stand of benches and a wooden skate hut with green shutters.
    - The Bus Terminal is a brick and stone hall with a clock and its name on the roof line, covered bays, marked lanes, and a grass edge with trees and lamps.
    - The Canal Bridge is a dressed stone arch with parapets and lamps on its piers, over a canal with stone banks, iron railings, canal paths and painted canal boats.
    - The two street bridges beside it are cut stone on three low arches, with paneled parapets, sidewalks and a yellow center line, and the road runs level across them (B2243).
    - Street trees stand along the canal's outer quays, which have a strip of cut granite by the water and an iron railing with ball-topped posts.
  - Liberty Tower, Harbor Point, One Downtown and the Crown Hotel meet the street with stone piers, tall framed windows and a canopy carrying the name in lit letters.
  - The Crown Hotel and One Downtown rise in stone piers with a framed window in every bay of every floor.
  - The Crown Hotel has a drive-up porch on columns, with a red carpet between brass rope posts.
  - The Riverside Apartments have glass balconies, canvas awnings over the doors and planters beside them.
  - The City Parking Garage has the game's real SUVs and pickups in its bays, bright painted ceilings with light strips, concrete beams and a different color band on the columns of each level.
  - The City Stadium's field is real turf, mowed in light and dark stripes.
  - The City Stadium's stands are concrete steps with rows of blue, red and white folding seats, aisles with handrails, a rail along the front and painted advertising boards around the field (B2097).
  - You can sit on the team benches under their shelters beside the field (B2097).
  - Painted walls, cushions, booths and leather sofas in the city's rooms have a fine grain, fountains have ripples, and the plain rugs are woven with a border (B2096, B2098).
  - Floodlight racks stand on the roof edge all around the City Stadium and light the field at night, and floodlight masts light the City Arena's ring.
  - The City Stadium's players' tunnel has a blue and a red team dado with a white line, steel handrails on brackets and cable trays under its roof.
  - The Bus Terminal's bay signs read BAY ONE to BAY TWELVE, each bay has a painted yellow line and a raised curb at its edge, and its front wall and vending machines are clear glass.
  - Its bay canopies stand on round steel posts with bolted base plates, collars and braced cross beams, under a smooth painted soffit with strip lights and white fascias, and the bay signs have white frames.
  - The park café's menu easel is a framed chalkboard reading OPEN with the day's specials chalked under it, its ice cream freezer has a steel lid frame and a blue GELATO front, and its white wainscot is beadboard on every wall.
  - The City Parking Garage's level plates read LEVEL ONE and up.
  - In the City Arena stables the water buckets hang on hooks inside the stalls instead of standing in the aisle, the aisle mats are brown rubber, and the cafe's cake domes are clear glass.
  - The saddles on the stable racks have a rounded seat, a raised cantle and pommel, side flaps and stirrups on a colored pad, the aisle mats have raised ribs, the hay at the back is stacked bales tied with twine, and the wheelbarrow has a flared tray, handles, legs and a wheel.
  - The Central Park cafe has a BOATS BIKES sign on its rental desk, clear cake domes and vases, beadboard grooves in its white wainscot and soft shade under the counter.
  - Its shelves hold stacks of cups, coffee bags, cookie jars and syrups instead of shop boxes, an espresso machine stands on the counter, and the menu board lists COFFEE TEA and COCOA CAKE on two lines that no longer run into each other.
  - The Courthouse hall has stone tiles with slate diamonds across its whole floor and a patterned red runner to the bench.
  - Unlike the cathedral's stone nave, it is a civic hall: pale blue plaster walls over dark walnut paneling 4 m high with rails and stiles, and a woven blue runner to Justice.
  - Its courtroom has wooden pews on each side of a green aisle runner, a bar of turned balusters with an open gate, and counsel tables with papers and green lamps.
  - The jury box has a raised back row behind a paneled rail, the witness stand is a real box with a chair in it, and the judge sits behind a paneled bench under a blue and gold seal of the scales.
  - You can sit in every seat in the courtroom, from the public pews to the judge's chair.
  - The clerk's office next door has a paneled counter with a marble top and windows lettered RECORDS, PERMITS and DEEDS, each with a clerk behind it, filing cabinets, shelves of bound records, a writing table and a bulletin board.
  - Its statue of Justice is a robed marble figure, blindfolded in gold, holding up brass scales and a sword point down, on a plinth with a JUSTICE plate.
  - In the Public Library a green runner leads from the doors to the loans desk.
  - The Opera House foyer has a marble floor with small walnut diamonds instead of a checkerboard, and a patterned red runner instead of a flat red sheet.
  - The runner stops short of the walnut diamonds, so each one shows whole beside its edge.
  - Its marble has pale joints, and the runner has a walnut border, a second gilt line and walnut lozenges outlined in gilt.
  - The Grand Theater's front is a real theater facade: a rusticated stone first story with carved door surrounds and lit poster cases, tall arched windows with keystones and little balconies behind a colonnade with bases and capitals, a dentil cornice, a balustraded parapet and a pediment with a gilt roundel.
  - Its doors to the stalls are pairs of padded red leather leaves in oak frames, studded in brass, with round windows, push plates and molded architraves under gilt STALLS signs.
  - Pilasters, framed posters and brass sconces with lit globes stand between them under the balcony, and the runner has a dark border.
  - The four tower lobbies each have a floor and carpet of their own: green and cream marble at Liberty Tower, cream marble with russet diamonds at the Crown Hotel, terrazzo at Harbor Point and gray marble with brass lines at the Downtown Office Tower.
  - The City Bank has cream marble with green diamonds, City Hall and the department store veined cream slabs, the Courthouse white and blue-gray slate squares, the Opera House cream marble with russet diamonds and the Cathedral worn stone flags.
  - The Riverside Apartments have an oak herringbone floor in one lobby and gray marble in the other, and modern paintings hang there and in the two newer office towers.
  - The Post Office hall floor has dark slate diamonds at the tile corners and darker grout, and each clerk window is lettered STAMPS, PACKAGES, LETTERS, MONEY or INQUIRIES.
  - The Ice Rink's skate hut has a steel locker bank on an oak plinth with a sloped top, pressed door panels, steel louvers, handles and name cards, paper cups by the cocoa urn, and clear front windows.
  - Its cocoa stand's red front has two raised oak panels with gilt beads.
  - Its skate counter has a worn oak top, framed front panels, a cash register and a boot-size card, and its cocoa menu is an oak-framed chalkboard reading COCOA.
  - Its skate matting is ribbed brown rubber.
  - Its walls have a paneled oak dado under warm cream plaster with a picture rail, instead of rough planks floor to ceiling, and the lacing benches stand on turned legs beside ribbed rubber matting.
  - The cocoa stand is an oak counter with a red painted front and a worn top.
  - The Majestic is a cream stone picture palace outside, with a stepped tower behind its blade sign, tall windows between fluted piers, bulbs all under the marquee, lit film posters and a glazed ticket booth.
  - The cinema's candy counter has raised front panels with brass edging, a polished wood top, a dark kick at the floor and brass posts on the popcorn machine.
  - Its popcorn machine is heaped with popcorn under a steel kettle and a warm lamp.
  - Its glass candy case holds rows of labeled candy boxes in trays on two glass tiers, with jars of candy on the top tier.
  - The Majestic Cinema's open door leaves and transoms and the City Pool's viewing windows are clear glass you can see through.
  - The TV Tower's ticket hall has hanging TICKETS and SOUVENIRS boards, a clear glass case with a brass rail around the tower model, and soft shade under its counters.
  - The TV Tower's lobby has clear glass all around and a news studio at the back: a curved desk with an anchor behind it, the city at dusk on the backdrop, the weather map, two cameras, spotlights and an ON AIR sign.
  - Six televisions, from a walnut console to a big flat screen, tell the story of television along the TV Tower's front glass, and nine lit screens hang on each side of its elevators.
  - Its two counters have steel kick plinths, white-framed panels and a brass TICKETS plate, and the souvenir counter holds snow globes, model towers and a postcard stand.
  - Its elevators have brushed steel doors with a brass floor dial over each, the shaft has an oak baseboard and a molded band with a brass rail, and the line runs between brass posts on a sagging red velvet rope.
  - The Art Gallery has its name on the red banner out front, a WELCOME board over the front desk, clear front glass, and baseboards on its hanging walls and plinths.
  - Its front desk has oak-framed panels, a dark kick plinth and a brass WELCOME plate, with a rack of gallery guides beside it, and the velvet ropes before the back wall sag between brass posts.
  - The gallery's marble standing form is smooth instead of banded, and its plinths have a dark foot and a cap.
  - The gallery's sculptures and the Justice statue are smooth-shaded, so their curves read round instead of in flat facets.
  - Its plinths hold real sculptures: a marble bust, a bronze ring, a marble twist, a bronze horse's head, a tall bronze spindle and a glazed blue urn with a gold band.
  - Every city landmark can be walked into from the street on foot: the front steps of the Public Library, the Courthouse, the City Museum and the Opera House are solid stone from the ground up, with no gap between the top step and the doors, and the Observatory's columns stand on a stone porch.
  - The mall's boots, jeans, hats and saddles are shaped goods: boots with heels, soft folded jeans, hats with curled brims, and English and Western saddles.
  - All 20 mall shops and the three food counters have one name board each, just as long as the name, with raised letters in the shop's own style and colors, so no board has a blank end and nothing hangs in front of a name.
  - The mall saddlery, the town and city tack shops, the barn's tack room and the Grand Theater's stable show their bridles on true-to-life horse heads on wall boards, each with a browband, noseband, cheekpieces, throatlatch, ring bit and reins laid over the neck.
  - Every picture of horse gear in the shops and the bag shows the game's own gear worn by the game's own horse.
  - Shop pictures stay sharp and keep their true colors, also on a phone short of memory.
  - The Aquarium, the City Wheel platform, the Botanic Garden's two glass wings and the Liberty Monument have steps up their plinths, the Post Office, Concert Hall and Park Pavilion steps meet the edge they climb to, and the Courthouse has nine even steps.
  - Union Station has a timber crossing over the rails with steps onto platform two, and the City Museum's side galleries open through their doorways again.
  - The Sports Center's soccer stands are solid concrete rows, and the Liberty Tower's pilasters reach the ground.
  - The hospital lobby has green and blue floor lines that lead from reception to the ward and the pharmacy, a wood-banded reception desk and a wood top on the pharmacy counter.
  - The hospital's rooms have a wood cap and baseboard along the sage paint, and framed travel prints hang on either side of the reception sign (B2107).
  - The Hospital, Science Center, Concert Hall, Bus Terminal, University and Observatory show their real ceilings, such as tiles with light panels, which a plain slab used to hide (B2106).
  - The hospital ward has eight real beds with casters, side rails, a raised head, a pillow and a turned-down blanket, where flat slabs stood on dark blocks.
  - Each bed has a lit wood headboard panel, a bedside cabinet and a pleated curtain on a track that hangs from the ceiling, and four have a visitor's chair you can sit on.
  - A nurses' station stands in the middle of the ward, and the exam room has a padded couch, a cabinet with doors and a sink with a faucet.
  - The round halls of the TV tower, the observation tower and the science center have pale terrazzo floors with brass rings and rays instead of checkerboards.
  - The City Horse Market is a whole market grounds of four city blocks on the southwest edge, where the road from the country ends at its gate: a brick sale hall with an auction ring and stands, two red stable barns of 24 stalls each, paddocks, a try-out arena, a round pen, a farrier's shed, a hay barn, wash racks, a bunkhouse and parked round-nosed horse trailers with roof vents and tail lights, with its horses for sale standing in the stalls, paddocks and ring.
  - Beside any horse for sale there, "Buy a horse" opens the dealer's list, so you buy where you are looking (B1953).
  - Every door of its sale hall can be walked through, with timber frames, stone steps and open barn doors (B1952, B1953).
  - Its wheelbarrows, wash rack shelves, trailers, sale board and bunkhouse sign and door were rebuilt to look real (B1950, B1951, B1954, B1955, B1956).
  - The catalog board in the sale hall is a framed board on posts with today's lot sheets on both faces, so it no longer shows a blank black back from inside (B1994).
  - The hall's benches have their lower rails joined to the legs, and the hand rails up the stands climb with the steps on a post at every row, so nothing floats (B1995, B1996).
  - The same slatted benches in the city's parks, forecourts and halls (33 landmarks) have the lower rail too, so no bar floats under any of them (B2010).
  - The park benches in every town and beside the city playground have curved cast iron ends with scrolled arms and rounded wood slats (B2225).
  - The market sells from 8 AM to 8 PM (B1997).
    - At 8 PM the horses in the sale ring, the try-out arena, the round pen, the wash rack and at the hitching rails are put away, and the ones in the stalls and paddocks stay for the night.
    - Price cards and the Buy button show only while it is open.
  - It also has a Main Street of shops, a market square and the Grand Hotel, and a gem mine just outside
- **desert** dunes and a desert village to the southwest
- snowy **tundra** and a winter village to the southeast
- the **sea** to the northwest, about 2 square miles: a gulf of the open ocean that runs off the map's west edge, with the hidden underwater city deep below it.
  - Its shores have the Point Lookout lighthouse on a cape (walk up the steps into its tower room with a stone dado, a sea chart, a barometer, a bench to sit on, the keeper's desk and the railed stair to the lamp, or into the keeper's cottage beside it),
  - The keeper’s oilskins and sou’wester hang on a peg rail in the lighthouse’s tower room, with a shelf of lamp oil and a coil of heaving line on the wall (B1984).
  - The keeper's cottage beside it has an iron range, a laid table with two chairs to sit on, an iron bed and shelves.
  - The tower is chipped, rain-streaked painted brick with a railed gallery and a glazed lantern room that holds its lens.
  - the fishing village of Gull Harbor, on dry level ground with its main street running down to the pier and boats, a saltmarsh of reeds and shallow pools, Driftwood Cove, and the Beach, a sand beach with a pier, umbrellas and dunes at the end of the beach lane from the ranch's west gate.
  - Driftwood Cove's sand holds what the last high tide left, curving, broken lines of drying kelp, with scattered cockles, scallops, razor shells and pebbles between them and beach grass thick where the sand meets the lawn.
  - Every beach is trodden dry sand with fine grain, small hollows and a few shell chips.
  - Small waves wash in along the sea's beaches with thin lines of foam, and the sand is damp and darker up to the tide line.
  - The logs on the beaches are whole gray, sea-worn trees with their root ends and broken limbs, lying along the shore as the sea leaves them.
  - Gannet Rock, a small island of bare rock and sea grass, sits in the gulf's mouth.
  - Gannet Rock and the lighthouse cape have uneven natural shores.
  - The mountains at the world's edge stand in groups of peaks with low stretches between, and the red cliffs have fallen blocks and red grit at their feet.
  - The Mossy Cave is in the hills above the east shore.
- the **old sea bed**, the wide prairie the smaller sea left between the ranch and the west, crossed by a prairie road from the beach lane to the west coast road, with a lane to Driftwood Cove and a shallow ford over the river (Prairie Ford)
  - From the air the prairie lies in broad damp and dry tracts.
- **landmarks on the old sea bed**: Wild Horse Flats, an open grass plain with no trees, and the Endurance Trail, a 1.5 mi loop of stone cairns off the west coast road
- Willowmere, a hamlet on the prairie road with an inn for the night, Faye's General Store and Lottie's Tea Room on its green and a reedy little mere behind it where horses drink, and Cattle Drive Camp, a drovers' camp off the west coast road where you can also sleep
- Sunflower Fields west of the ranch, a Picnic Meadow by the beach lane, the Rodeo Grounds (an arena with barrels and a grandstand), and the Hunt Club with a polo field and a course of brush fences and logs
  - Sunflower Fields is a planted field: drilled rows fill it, every head faces the lane you ride in by, and two riding alleys cross it over dark worked soil.
  - The sunflowers are drawn as the plant grows: a round stem that bends over at the neck, heart-shaped leaves folded along the midrib, a seed disc in a green cup, and pointed petals that curl a little.
  - Broad, wavy leaves climb their stalks to just under the bloom.
  - Up close the leaves show their veins, the petals are ribbed and orange at the root, and the seed disc is a spiral of small florets.
  - Leaves catch the sun from above, on the sunflowers, the blackberry thickets, the river willows, the forest ferns and the sea's kelp alike.
  - No two sides of a tree are the same: crowns have bays, shoulders and boughs that reach out, near and far, in every season.
  - The landmarks on the old sea floor look used: a windpump, salt licks and scattered rock at Wild Horse Flats, a fire ring and firewood at Picnic Meadow and Hawk Ridge, a chuck wagon at Cattle Drive Camp, and hay, barrels, benches and hitching rails where riders stop.
  - The fair stalls there and at the shows are real canvas: the walls hang in folds, the roof sags a little, and the edge is cut in round scallops.
  - Picnic Meadow has three trestle tables with benches to sit on, and two picnics laid out on checked blankets with a wicker basket, a loaf, apples and a jug.
  - The Endurance Trail's start has a striped tent, flags beside the trail, hay, firewood and a bench, and its sign and water trough stand beside the trail.
  - Hawk Ridge has a ledge of bare rock breaking out of the grass beside its tower, with blackberry bushes growing against it.
  - Ponds and brooks have reed beds, cattails, mossy stones and willows along parts of their banks, with open shore between them where horses come down to drink.
  - Brooks climb to meet the lake or river they run into, and no pond rim hangs over empty ground (B2378).
  - Ponds and rivers mirror the trees and banks that really stand around them.
  - The water of every pond runs up under its bank.
  - Willows, ferns, stones and fallen trunks line the brooks' banks, and the two marshes have drifts of sedge and low willows on tawny wet ground.
  - Wheat stands to the hip in fields beside the country roads: green in spring, gold in summer, and cut for fall and winter.
  - Other fields are stubble with hay stacks, and hedgerows run between them.
  - Woods mix old and young trees, with shrubs, ferns and fallen trunks along their edges by the roads.
  - Snow country melts out in patches over tawny grass at its edge, and the deserts run out into dry grass and sagebrush.
  - Hay stacks everywhere in the country are stacked square bales with soft corners, sunk twine and loose stalks, one pulled off and leaning on the end.
  - The Rodeo Grounds have a second stand and two show tents, the Cattle Drive Camp a wind pump and another tent, Hawk Ridge a ranger's tent, and the flats a herder's tent by the well.
  - The rodeo's grandstands are covered wooden bleachers, with a tin roof on posts and rafters, a board-and-batten back wall, aisle stairs with a handrail at both ends and a capped front rail.
  - Its judge's booth stands on a lap-sided base with a store door, with counters and open windows on three sides, steps up to a landing, a tin gable roof and a pair of loudspeaker horns.
  - The run-in sheds at the Bison Ranch and the homesteads have white corner boards, a few patched boards, kick boards, a hay rack, straw bedding and tied bales inside, and a gutter that runs into a rain barrel.
  - On the polo field a few people stand along the grandstand rail, four polo ponies wait tied at the rails behind it, and two more at the rail behind the north goal.
  - By day people sit on all five benches of the polo and rodeo stands, turning their heads to follow the field, a different crowd on each rodeo stand.
  - The polo ponies wait saddled and bridled between chukkers.
  - The polo field is marked out in chalk: back lines, a center line and the 30, 40 and 60 yard lines.
  - The field is mowed in bands, one a little darker and the next a little paler.
  - Two green scoreboards stand outside its east rail, each with a rack of mallets.
  - Each goal post stands in a weighted base and flies a club pennant.
  - Its turf is mowed short, without the tall clumps and wildflowers of the meadow around it, and worn to earth in both goal mouths and at the center spot.
  - The rodeo arena and its pens are bare, trodden earth, and so is the cattle camp's pen.
  - Three of the drovers' horses stand and graze loose in the cattle camp's pen, and a fourth waits saddled at its rail.
  - Every campfire in the open country has an iron tripod with a stew pot over it, and a coffee pot and tin cups on a block beside the stones (B1984).
  - Three log seats stand around the camp's fire, and you can sit on each of them.
  - The ground is worn bare around every trough, wind pump, fire ring and hitching rail at these places, with trodden lines between them.
  - The bison carry a mane over the hump, a longer beard and dried mud up their lower legs.
  - The bison have woolly fur, tan over the hump and nearly black on the head and legs, a big low head with curved horns, and a tufted tail.
  - Up close they have dark open eyes, a bare black nose pad and nostrils.
  - Willowmere's green is kept short, with worn earth paths from the lane to the well, the two shops and each house door.
  - Leafy evergreen shrubs grow along its house walls, and ten shade trees stand on and around the green.
  - Behind its houses hang two lines of washing and stand two outhouses, and a rain barrel stands at the tea room.
  - The bison have a hump that slopes back in a long line to the loins, a deep level belly, and heavy hindquarters and thighs.
  - They stand square on short upright forelegs with the head out in front, and all four hooves stay on the ground while they graze (B1984).
  - Their range has dry dust bowls where the herd rolls, with trodden lines between them, the salt and the trough.
- the Old Stone Bridge, a weathered fieldstone arch with a cobbled deck over Pine Brook that you can walk and ride across, on a worn path beside the prairie road's ford, and in the north-west, Bison Ranch (with a small herd of bison in its corral, each lowering and swinging its head as it grazes),
  Blackberry Homestead (both with a bed for the night) and the Hawk Ridge Overlook tower
  - Its walls are one piece of old fieldstone from the water to the top, with moss climbing them in ragged patches, and its arch and coping are worn, lichened stones, each its own shape.
  - Reeds and cattails stand in clumps along Pine Brook's banks at the Old Stone Bridge, with stones at the waterline.
  - Where a river runs wide, as it does at the bridge, its surface slides by nearly smooth, and only the narrow brooks are rippled.
  - The road that fords the brook beside the Old Stone Bridge is a cart's width there, with grass on both sides of it.
- the **north**: a road from Pine Hollow along the foothills to the city's west side, with the town of Fernhill, Mirror Lake (a shallow lake to wade, with a pier and a rowboat),
  - castle ruins on a foothill: a ring of broken stone walls, mossy and grown with ivy and grass, around a grassy court, with an arched gateway you can ride through, a pointed window, arrow slits, and two shattered round towers with the foot of a stair inside
    - Fallen wall stones, shrubs and trodden ground lie in and around the ruins.
  - farm fields, and under the north rim an old quarry cut into the hillside and a ranger station with a fire lookout
- **street lamps that light up after dark** in the town, the small towns and the city (two on every city block): each lamp glows and throws a warm pool of light on the street, coming on through dusk
- **lit windows at night**: after dark the windows of the houses and shops glow warm, as if lamps were on inside, so a town at night is never just black between the street lamps
  - In the city's offices you can see shelves of files behind some of the lit windows, and now and then somebody standing there.
- **city walls with real windows**: the windows of the city's apartment houses and office towers sit back in the wall, with frames, stone sills and a course of bricks on end above them (B2117)
  - Brick walls in the city and the towns have sound, even courses, with no rows of pits that come back every few steps (B2166).
  - The towns' and shops' brick is the red-brown of real fired brick instead of orange (B2360).
  - Curtains, blinds, plants and ceiling lights show behind the glass, and the glass mirrors the sky and the roofs across the street.
  - Blinds hang at different heights from window to window and stay pale by day, so neighboring windows rarely look alike (B2269).
  - In the bright look the city walls show the same brick, concrete, tile and glass as the everyday look, in warmer, lighter colors (B2145).
- **painted wooden houses**: painted houses in the towns have lap siding with real wood grain, knots and nail heads showing faintly through the paint (B2145).
  - Their windows mirror the sky, with curtains, lace, roller shades and a potted plant behind the glass, and the lamplight shows through the curtains at night.
  - Where the town's paving meets the dirt roads the asphalt breaks off in a ragged edge with crumbs in the dirt.
- **lit city towers at night**: after dark the city's apartment houses and office towers have lights on behind some of their windows (B2116)
  - You look into the rooms, which have a back wall, furniture, curtains or a blind, and change as you pass.
  - Homes glow warm, and offices are whiter and lit floor by floor.
  - The windows go dark one by one toward midnight, and only a few stay lit in the small hours.
  - Downtown has a street lamp halfway along each block as well as at the corners, and streets full of lamps are brighter than open country.
  - Homes glow in warm lamplight, a few only in the blue of a television, and offices in soft or cool white, floor by floor (B2339).
  - On a traffic signal only the lamp that is on glows after dark (B2341).
  - Light from shop windows and bus shelters falls on the bricks and sidewalk squares in front of them, joints and all (B2343).
- **lit signs at night**: after dark every shop's name board and the city landmarks' big letters glow in their own paint colors, as if a lamp shone on each, coming on through dusk with the windows
- a much bigger, old-growth **Dark Forest** of tall, heavy pines with fallen trunks on its floor and its own sounds: ravens, a woodpecker and creaking trunks by day, an owl at night
- a **river** running across the south from the east hills and then north across the old sea bed to the sea, in a valley it has cut, crossed by a red covered bridge on the tundra road and by shallow fords a horse can wade, with a fishing spot (Fisher's Bend: a bench, a campfire and a rowboat) on its bank
  - The covered bridge has upright red boards faded by the sun, a timber truss with an arch inside, a plank deck, lapped shingles and white-trimmed portals.
- **creeks, a second river and ponds** everywhere a horse might get thirsty: the Fern River runs from the north rim into Mirror Lake and on out to the sea, four creeks (Calloway Brook, Orchard Brook, Fox Run, and Pine Brook, which runs on across the old sea bed to the sea) wind through the woods and farmland and cross the roads at shallow fords, and thirteen small ponds sit in every region, from Black Pond in the Dark Forest to Snowmelt Pond at the tundra's edge and a lone spring by Coyote Ranch.
  - Each brook rises in a thicket of willows and trees.
  - In the classic look, ponds and brooks lie calm and mirror the sky and their banks, with a dark green middle instead of a gravel-like sparkle.
  - Every river and creek is one unbroken stream in its own bed of pebbles and mud, with banks on both sides, mossy stones and reeds at its edge, and pale streaks of water running down it.
  - Fern River's banks are grown over with beds of reeds and cattails, mossy stones and willow bushes, with open shore between them and at every crossing.
  - Trees grow in groups along the rivers and brooks where they cross open country, old ones and saplings together.
  - Small groves and lone field trees stand in the open country, along its roads, and on the steep green bluffs (B2355).
  - Rivers, brooks and ponds are a silty olive over their beds, with the sky and the outline of the bank's trees broken up in their ripples.
  - Water lilies with white flowers float in the ponds' shallows, and here and there an old tree has fallen in from the bank; the lilies are gone while a pond is frozen (B1984).
  - Where a road fords a river or brook the water is clear enough to see the stony bed and breaks white in places, lines of stones edge the track, and a marked depth post stands on each bank (B1984).
  - Pools in the caves, the Old Quarry and the Gem Mine mirror the lantern-lit rock around them (B1984).
  - Ponds lie still and mirror the trees and the open sky, with patches of ripples where a breeze crosses them, and stones at the waterline are dark and wet below it.
  - Low bars of cobbles, pebbles and drift sticks lie along Fern River's waterline and by the Old Stone Bridge.
  - Clumps of tall sedge stand along every river, brook and pond at the waterline and hang over it, with gaps of open bank between, and no grass grows under the water.
  - Ponds and lakes have coves, points and muddy rims.
  - In winter the ponds and Mirror Lake freeze over while the creeks and rivers keep running, and a horse can still drink there (it breaks the ice); the desert oasis and the canyon pools never freeze.
- The canyon country's cliffs are bedded rock walls.
  - The cliffs, rock spires and fallen blocks are layered sandstone with thick and thin beds, ledges and joints, and cave roofs are bare rock.
  - Gray rock caps the red mountains along a tilted seam.
  - Pale sandy washes cross the floor of the red canyons.
  - At Hidden Falls moss follows the wet ledges and ferns hang beside the water.
  - Mesa Tank is a working stock pond with a windpump, a stone tank, a salt lick and ground trampled by stock.
  - Piers, boardwalks, rowboats, fishing boats and the old mine sheds have sun-silvered gray boards.
- The Ridge vines stand inside a post-and-wire fence with a gate.
  - Your horse wades in and drinks at any of them
- **hill country** in the east with the Eastfield orchard and a timber lookout tower on the highest hill, the **Red Rock Canyon** of flat-topped red sandstone mesas to the south, the **pine woods** and a logging camp with its sawmill in the east, the **county fairground** with show barns, vendor tents and a cross-country course of logs and brush fences, and a **mountain pass** that climbs in switchbacks from the winter village to a hut on the saddle
  - Twisted junipers and real sagebrush grow in the red rock country and the desert.
  - Every tree has its own build, low and broad to tall and narrow, and its own shade of green, so a far hillside reads as a real wood.
  - Eastfield Orchard stands in clear rows on its hillside, with red and yellow apples all through the leaves and under the trees, picking crates and ladders in summer and fall.
- **the east ridge** between Timber Pond and the Hilltop Lookout, on a lane over the ridge from the end of the east road to the logging camp: **Hillside Chapel**, a white clapboard country chapel with a bell tower and slate spire that you can walk into, with leaded-glass windows, wood paneling, pews, an altar and hanging lamps, and a churchyard of old headstones inside a white picket fence;
  - **Ridge Vineyard**, fourteen rows of trellised grapevines hung with dark grapes on the east slope, and a fieldstone winery barn you can ride into, with oak barrels racked along its walls, an old basket wine press, crates of picked grapes and a tasting counter with stools;
  - The vineyard is a working farm around a gravel yard: a tasting room and farm shop with a grape arbor in front, a stone barrel cellar dug into the hillside, an equipment barn with the tractor, a bunkhouse for the pickers and the vintner's house, and you can walk into every one.
  - The vine rows are solid, so you walk and ride down the lanes between them, not through them.
  - Seen from far off or from the air, the rows are as green as their leaves (B2433).
  - Each lane has a mowed grass strip down the middle with a wheel rut on either side, and in fall the vine leaves lie on the ground under the rows.
  - Up close a vine row is leaves all the way through, and the grass and ruts beside it have ragged, worn edges (B2153).
  - In the bright style the rows are lit like the trees, green on top and softly shaded below (B2249).
  - Seen from a hill the vines stand in clear rows, sunny along their tops and shaded between (B2158).
  - The hill over the wine cellar wears the same grass as the lawn around it and changes with the seasons (B2165).
  - The old grape cart by the winery has spoked wheels with iron tires, and its crates are heaped with small grapes and vine leaves (B2156).
  - The winery has rafter tails under its eaves, a hoist beam over the loft window, an old grapevine trained up its sunny wall, barrels and a planted stone trough at its side, and the rows have weathered posts and a drip line.
  - Behind the bunkhouse hang the pickers' shirts on a wash line beside a stack of split firewood, and weeds grow along the farm buildings' walls.
  - A galvanized water tank stands on a timber frame beside the equipment barn, the vintner's house has a fenced kitchen garden with raised beds of greens and staked tomatoes, and the farm shop has flower barrels at its arbor and a pyramid of show barrels at its side.
  - Straw bales are stacked in steps in the barn's left bay, with two pulled down and loose straw on the floor.
  - A hay wagon with a part load of straw bales is parked beside the barn.
  - An old post-and-rail fence with a plank water trough runs out from the barn's corner.
  - The farm's stone well stands in front of the farm shop under a shingled roof, with a windlass, rope and bucket.
  - A hitching rail with a plank water trough stands beside it for visitors' horses, and a weathered board hen house with a wire run stands beside the vintner's house.
  - The farm's old basket press stands on a round stone plinth in the middle of the yard, under its timber frame, with three planted half barrels around it.
  - In front of the bunkhouse the pickers have a fire ring of field stones with an iron grill, split wood to hand and two plank benches you can sit on.
  - Curtains, rugs, quilts and the chapel's aisle runner are faded farmhouse cloth in rust, dusty blue and sage, and the bunkhouse lamps have dark enamel shades.
  - The barn's inside walls show their dark nailer girts and studs, and the farm shop's half-barrel planters spill leafy plants with small open flowers over the rim.
  - Creepers climb the gable ends of the farm shop, the bunkhouse and the barn and the house wall beside the chimney, and trail over the stone front of the cellar; they turn with the seasons like the vines.
  - Leafy bushes grow along the back and end walls of the farm buildings.
  - Bushes also grow along the side walls of the winery and the Hillside Chapel, a creeper climbs the chapel's back corner, and brambles have grown up against the Standing Stones.
  - The churchyard's headstones carry worn inscriptions and ragged lichen, and moss banks against the feet of the Standing Stones.
  - Lichen in pale and orange patches and cushions of moss grow on the Standing Stones' own rock, and the fallen stone has the most.
  - Long grass grows against the headstones and the Standing Stones, which are wedged with packing stones; one grave has a jar of flowers, and the churchyard cross is a wheel cross on worn steps.
  - The headstones have worn, rounded edges, the old round-topped ones lean back where the ground has settled, and clipped bushes grow along the churchyard fence.
  - A roofed lych gate on four oak posts stands in the churchyard fence toward the lane, high enough to ride through, with a low stone wall each side.
  - A tall clipped yew stands each side of the chapel door.
  - Worn flagstones sunk in the grass lead from the lych gate to the chapel steps.
  - The vintner's house is furnished inside with paneled walls, curtains, a sofa you can sit on by a low table, a plate hutch, a tall clock and rugs; the bunkhouse has curtains, rag rugs, boots by the bunks, a wood box and a lantern on the table.
  - The bunks have soft mattresses, pillows and quilts, the vintner's armchairs and sofa are stuffed, and real paintings and rows of books line the house.
  - The tasting room's shelves hold shaped bottles and labeled jars beside an old cash register, a leaf wreath and flour sacks.
  - Inside the winery the barrels carry bungs, taps and chalk tallies, with a racking table, buckets, a coiled hose and a ladder in the aisle; the farm shop has wood-paneled walls, curtains, a price board, a bottle rack, baskets of fruit and herbs hung from a beam.
  - Grass and dock weeds grow at the foot of the farm walls, and the kitchen garden's tomato plants are bushy on their stakes.
  - The farm buildings have gutters and downspouts; the barn's back has battens, a cross-braced sliding hay door and louvered vents, and the tin roofs have standing seams with a few rusty sheets.
  - Behind the winery a lean-to shelters stacked barrels and picking bins, with a rain barrel under the downspout and a weathervane on the ridge.
  - Inside the Hillside Chapel the pews face the altar and you can sit in them, with hymnals in the racks; the chancel has a rail with turned balusters, a paneled reredos, an open Bible and flowers on the altar, tall candle stands, a rug and wall sconces.
  - Each of the chapel's side windows is one leaded picture with a cross, a vine leaf and a star in a ruby and blue border, in an oak casing.
  - The pews have ends cut in a curve from upright boards, the hymnals have cloth covers and cream pages, and the spire is laid in twenty courses of slate with lead on its edges.
  - In the winery and the wine cellar the oak barrels have heads set down inside raised rims, and the winery has open shelves of bottles behind its counter.
  - The winery's upper story is upright boards weathered to silver gray, like the vineyard's posts, fence and gate.
  - The vines follow the year: small bright leaves in spring, full green rows with dark bunches in summer, gold and rust leaves in fall, and bare trunks and wires in winter.
  - Pick grapes along the rows in summer and fall; a picked vine bears again a game week later, and the farm shop, the Market Hall's fruit stand, Frank, Mary and Gus buy them.
  - The farm shop sells grape juice, cheese and grapes, bread with grape jelly, a grapevine wreath and a little oak barrel.
  - and the **Standing Stones**, an old ring of twelve tall weathered gray stones, one fallen, on the hilltop
  - On the first morning of each season the Standing Stones wake: the rising sun shines in between the two tallest stones onto the altar stone, the old carvings of suns, moons, spirals and running horses glow, and pale horses of mist trot around the ring until the sun climbs.
  - Touch the altar stone while the carvings glow and it leaves you a small carved stone to keep, a leaf in spring, the sun in summer, a running horse in fall and a star in winter.
  - The evening before, a line on the screen tells you what the old folks say about sunrise at the stones.
- the **mesa road** from the desert road through the town of Sagebrush, under a natural **stone arch** and past a field of rock spires into the canyon, with a camp on the canyon floor, a trail up to the **Mesa Overlook**, and the **Hidden Falls** with their pool at the canyon's head
  - The stone arch and the hidden waterfall’s cliff are built in bedded ledges with fallen blocks at their feet, and the fall has side strands, white streaks, spray and moss at its wet lip (B1984).
  - Bedded rock rings the pool at Desert Falls, a rock face stands behind the canyon camp, and fallen blocks are lodged on the red slopes (B2378).
  - Red rock walls in beds and fallen rocks cover the canyon's long slopes, the overlook and the Stone Arch (B2355).
  - Ledges, loose stones, yuccas and dry grass break up the slope under the canyon lookout, and the mouth of the Canyon Cave is tan sandstone like the hill around it (B2355).
  - The logging camp’s sawmill has a log deck, a log on the carriage, a belt from the engine house to the saw, stickered stacks of boards, a slab pile and sawdust (B1984).
  - Its log piles are round, bark-on logs with ringed sawn ends, its saw has a toothed blade, and the engine house walls are weathered iron.
  - The harbor’s lobster pots are lath traps with netting, rope and buoys, and its rowboats are built of lapped planks in worn blue paint.
  - The County Fair’s stalls have guy ropes, a scalloped valance, bunting, a cloth-skirted counter with jars, pies and apples, and crates and a barrel behind (B1984).
  - The wagon wrecks have spoked wheels with iron tires, loose and missing boards, rags of canvas on the hoops and a split barrel (B1984).
  - The desert village’s street has water troughs, hitching rails, barrels, a parked chuck wagon, hay and a stone well beside it, and its packed earth no longer shows its grain in rows (B1984).
  - Its adobe homes show wear: ragged patches of bare mud brick with shaded joints where the plaster fell, earth splashed unevenly up the foot of the walls and rain stains that thin out under the roof spouts.
    - Each has an adobe bench along the porch wall that you can sit on, a clay water jar and a tin lantern by the door, and a beehive oven and a woodpile out back.
    - Their walls are hand-troweled mud plaster, with overlapping trowel swaths, hairline cracks, small pits and bits of straw, instead of smooth flat plaster.
  - The lighthouse room’s stone dado is laid in three courses of blocks and its iron stair has ribbed treads on brackets, and packed earth lies under the Trapper’s Cabin so no grass comes up through its floor (B1984).
  - The lighthouse keeper's desk has a drawer, an open log book and a stool to sit on, and barn lanterns light the lighthouse, the huts, Trapper’s Cabin and the sawmill (B2382).
  - The Gem Mine’s spoil heaps are rough, lobed mounds of broken rock, and Ridge Vineyard’s yard is bare worn dirt, its vines stand in dark tilled earth, and drifts of meadow and dry grass run through its lawns (B1984).
  - Its shed has boards, rafters, paned windows and patched rusty iron, and flared ore tubs on spoked wheels stand on real rails with spiked ties.
  - Farm silos are seamed, rust-streaked steel with a caged ladder, desert yuccas have pointed leaves and seed pods, and the stones in the brooks are lichened or wet and dark.
  - The Trapper’s Cabin and Mountain Hut have a braided rag rug woven in narrow bands (B1984).
  - Trapper’s Cabin has snow on both roofs, icicles, stacked firewood, a shed and a sleigh, and the Mountain Hut has firewood and a hitching rail (B2366).
  - The Three Windmills have a wagon, oak barrels, a trough and ground worn to their doors (B2366).
  - At Ridge Vineyard the vines stand in tilled, mottled soil, and the ground is worn to dirt at the farm’s doors with wheel tracks between the barn, the winery and the vines (B1984).
- in the **tundra**, a trail of cairns from the Winter Village to an igloo camp, the Aurora Lookout, and a **frozen lake** with ice-fishing huts and a trapper's cabin you can walk into (up two low porch steps and through a wide door to log walls inside, a fireplace with embers, a bunk, a table, a braided rug, window curtains, herbs drying from the beam, snowshoes, pelts and traps on the wall;
  - the same log cabin stands at Mountain Hut, the Ranger Station and Line Camp)
  - Inside, the log cabins have a braided rag rug, pelts stretched on hoops, laced snowshoes, a bed with a wool blanket, curtains and a coat on a peg.
  - Outside, they have lapped shingle roofs on rafters, boarded gables, plank shutters and a plank porch on log posts.
  - Mountain Hut stands on a craggy rock spur, with a lane up to it that a horse can climb (B1984).
  - Far hills keep their rock and turf grain all the way out, river bluffs are broken rock and grass, and the sky fades into the haze at the horizon (B1984).
  - The yards of Winter Village and the igloo camp lie under clean, even white snow, with no green lawn showing through (B2092).
  - Below the village the snow breaks into patches instead of ending in a line (B2378).
  - Pines that stand on snow carry snow along their boughs, near and far.
  - On some nights the **northern lights** come out over the Aurora Lookout: green curtains that fold and drift across the northern sky, with a pink hem and violet rays, and a faint green light on the snow.
  - They show on three nights a week in winter, two in spring and fall and one in summer, for up to about two and a half game hours between about 9 PM and midnight (from 10:30 PM in summer), and you can see them from about a mile around.
  - Snow and rain stop and the clouds clear before they come out.
  - The lookout stands in an open snowy clearing, so trees don't hide the sky to the north.
  - Climb the tower's stairs to an open deck with a roofed bench, the best seat for watching them.
  - The timber lookout towers at the Hilltop Lookout, the ranger station and Hawk Ridge Overlook can be climbed the same way, with railings all around the top.
  - Reach the lookout after 6 PM and the game tells you whether to expect them tonight and about when, or how many nights to wait.
- every landmark on the map can be entered, and the build checks it: it fails if the player's own body, with its real size and step height, can't walk from outside into a room of any landmark building
- in the **desert** (pushed into the south-west corner, and still the emptiest land), an **oasis** with palms at the end of a track, and an old well with a wagon wreck by the road
  - The oasis palms are date palms with a full round head of feathered gray-green leaves, leaf scars up the trunk, a skirt of dead leaves under the crown and bunches of dates.
  - They grow in clumps of two to four that lean apart, with young palms at their feet, and only the trunk stops you, so you can walk or ride under the leaves.
  - Reeds and cattails grow in three stands around the oasis pool, with stones at the waterline and open shore between them.
- north-east of the desert, a **coast road** past Windmill Ridge to Seabreeze Farm
- in the **west, between the sea and the desert**, a **west coast road** from Seabreeze Farm, then north up the west edge to the fishing town of **Westport** on the sea's south shore, with a long pier, rowboats tied up and drawn up on the shore, net sheds, fish-drying racks and lobster pots, Hal's Fish Market and Opal's General Store
- **West Range Ranch** down a lane off that road, with a walk-in barn, two corrals, a round pen, a weathered galvanized steel farm windpump with a railed platform over a round stock tank on a concrete apron, and a house where you can pay to stay the night
- **Heron Marsh** where the river meets the sea past Westport, with reeds around open pools, a plank boardwalk on posts out over the wet ground and a bird blind at its end
- the **Old Mission** ruins at the desert's edge, on a trail north from the Old Well: an adobe church front with corner buttresses, rain spouts, a curved parapet and its arched bell gable and two bells still standing, and broken adobe walls with bare brick where the plaster fell, worn stone steps at the door, a tall mission cross, the broken walls of the nave and cloister, leaning wooden crosses in an old churchyard behind a low adobe wall, roof beam ends across the front, and the old stone well, a wrecked cart and yuccas in a bare forecourt between low broken walls
- a **cattle trail** from West Range Ranch past **Cottonwood Spring** (a pond fringed with reeds and cattails under big shade trees in open range, trampled where the herds drink, with a steel windpump over a round stock tank, a salt lick and a trodden ring of bare ground edged with rough grass and stones) to a **Line Camp** cowhands' log cabin under shade trees with a roofed porch and a corral trodden to bare dirt, a canvas-topped chuck wagon, bedrolls and a coffee pot on a tripod by the fire, and a tin-roofed saddle lean-to with bridles on pegs, with an outhouse, washing on a clothesline, a chopping block and split firewood, a washstand, blankets airing on a rail and worn footpaths between them, where you can sleep for a few coins, and on to the foot of the **Red Bluffs**, an escarpment faced with an unbroken band of layered red sandstone ledges over bare red rock banks, with rock piles against the ledges, great fallen sandstone boulders half sunk in the turf below it, yuccas and dry grass in the red scree at its foot and dry red earth with yuccas and bunch grass fading into the range where the grass meets the desert

- Along the long roads lie eleven small towns (Pine Hollow, Copper Creek, Maple Ridge, Dry Wells, Bluebell, Gull Harbor, Eastfield, Fernhill, Sagebrush, Westport and Juniper Junction, a rail stop with a depot whose waiting room you can walk into, with a plank ceiling, board wainscot, benches, a paneled ticket counter with a rack of tickets and a shelf of ledgers and packages behind it, wall lamps, a departures board, a stove and a clock) and twenty homesteads, a ranch and a line camp where you can pay to stay the night, or you can camp anywhere far from home.
  - Juniper Junction's depot has a plank platform with a baggage wagon and milk cans, and its railroad runs on broken stone.
  - Inside are a paneled ticket counter with a brass grille, slatted benches, a pot-belly stove and a departures board you can read (B2382).
  - The plank walls of the towns' wooden houses, and other woodwork made of the same boards, have staggered board joints, so a wall reads as boards and not as a grid of panels, in both looks (B2090).
  - In the bright look their dirt streets, and the ranch lane, are packed earth with fine grit and pebbles (B2094).
  - That earth is a browner, less orange tan with stronger light and dark grit, in farm yards too (B2250, B2311).
  - Those dirt streets are worn by use, with wheel tracks down the middle and hoof prints along the sides (B2099).
  - The country roads and the lanes from your ranch have the same wheel ruts and hoof prints, deep in some stretches and faint in others.
  - The wheel tracks run smoothly and fade in places, and the wood of every town and city building has its grain along the boards and up the posts.
  - Footprints lead through the snow between the houses of Winter Village (B2099).
  - Smoke rises from the chimneys of Winter Village and the mountain huts all year, and from country homes while winter snow lies.
  - In the classic look the dirt has no weeds repeating in rows (B2101).
- Blackberry Homestead has a real kitchen garden beside the house: six raised beds of tomatoes, peppers, beans, carrots, beets, cabbages, chard and strawberries, two rows of blackberries on trellises, and one picket fence around it all with an open gate.
  - The beds, planters and flower pots in every town, village and homestead hold the same real plants.
  - They are solid: nobody walks through the flowers or stands on a pot (B1896, B1897).
  - In front of it a trodden walk leads to the porch, wild blackberry thickets with red and black berries grow along the yard, and sheets, shirts and a patchwork quilt hang on the line.
  - Its front yard has a stone well, a bench under a shade tree, and flower pots by the steps.
- Every pier (Westport, Gull Harbor, the Beach and Mirror Lake) has rope rails at two heights along both sides, an open end over the water and a ladder there.
  - At the three sea harbors fishing sloops lie alongside the pier and at their moorings, with heaps of net, rope, fish boxes and oars on the shore (B2355).
- Six caves under the hills can be explored on horseback, with chambers, side branches, lanterns and gem veins.
- Signposts mark the road forks and road signs line the town streets.
  - Their words stay sharp up close on every phone and tablet, even when a low-memory device shrinks other textures to save room (they used to blur on Android).
- The map screen starts fogged and fills in as you explore.
- A place counts as found when you come within 165 ft of it and can see it, and a region (forest, desert, tundra, city, beach) when you ride into it.
- Once you have found a place you can fast-travel there with your horse.

<p align="center"><img src="docs/screenshots/world-map.jpg" alt="The in-game world map" width="640"></p>

- *The in-game world map (the image the Map button shows, before the fog of discovery is drawn over it).
- North is up.
- The ranch and town are in the middle, with roads to the farms and venues around them.
- The sea and the coast are to the northwest, the gem mine (the round clearing) and the city to the northeast, desert to the southwest, tundra to the southeast, and the dark forest to the northeast of town.
- Like the game, the map does not show the hidden city under the sea.*

![A bird's-eye view of the world in Unity](docs/screenshots/world-overview.jpg)

*A bird's-eye view of the generated world from the Unity build (CI run [50634115913](https://github.com/mwtorq/ari_horse_game/actions/runs/50634115913)).*

### The people
| Who | Where | Role |
|---|---|---|
| Mom | On the phone | Tells you about the farm in the opening |
| Frank | Garden center | Seeds, starter plants and fresh vegetables; buys everything your garden grows |
| Rosa | Horse Sales | Sells horses from her white sale barn; her stock stands in its stalls |
| Juan | Breeding Barn | Breeds your mares to his studs, which stand in his timber stud barn, or to your own stallions |
| Mary | Treats | Horse treats, trail snacks, sweet feed, electrolytes, mer treats |
| Gary | Tack shop | Grooming and tack |
| Ray | Clothing | Everyday and show clothes |
| Mark | Equipment | Repair supplies, mower, scuba set, auto-care machine, barn wings, horse cart, truck and trailer |
| Heather, Arianna, Liz | Neighbor farms | Neighbors and championship rivals |
| Maxenne, Alexis | Maxenne’s Farm and Alexis’ Farm | The owners of the two outlying farms, out in their yards |
| Bob, Abby, Hilary, Olivia, Robin | Racetrack, dressage, jumping, barrels, cross-country | Show hosts |
| Danny, Joe, Addie, Caroline | Town, by Mark's | Stablehands for hire: feeding and water, grooming, racing (speed) training, barrel and obedience training |
| June | Training farm, north-east of town | Trainer: paid jumping and dressage lessons |
| Walt, Nell | Training tracks, east of the ranch | Track hands: paid speed sessions |
| Marina, Nereus, Coralyn, Thalassa, Delphine, Ondine, Triton, Caspian, Nerissa, Proteus, Naia, Galene | Underwater city | Merfolk: up to three at a time swim over and hover face to face in front of you when you come near, each in their own place, arms relaxed at their sides |
| Melia, Glaucus, Lorelei, Finn, Isla, Morgan | The six dive reefs | Merfolk visiting the reefs, one at each, once you have found the sea city |

- Each named person has a favor for you every day.
- Townsfolk, children and city crowds come and go with the time of day.
- People walk the town and city sidewalks in natural curves with their feet planted, and neighbors stop to chat.
  - Women walk upright, with the leg that carries them nearly straight (B2325).
  - Most people of the crowd have three sets of clothes, with every garment dyed whole (B2328).
  - Their feet, shins and arms point the way a real walker's do, standing, talking and sitting too.
  - They stand and walk with straight backs.
  - The named townsfolk's shirts and sweaters hang over their pants all the way around, with no skin showing through the cloth.
  - Addie's and Danny's tees have the same ribbed necks, stitched hems and soft folds as your rider's.
  - City walkers hold their coffee in front of them with their fingers and thumb around the cup, and carry bags and briefcases by the handles.
  - Their fingertips close too, round a cup, a bag's handles, the bus's poles and the playground's chains (B2315).
  - The paper shopping bags stand open with the shopping showing at the top, the briefcases are worn brown leather with stitched edges and brass catches, and the coffee cups have a lid and a ribbed cardboard sleeve.
- The named townsfolk have a relaxed, friendly resting face, soft brown brows, light lashes and a natural inner lip like your rider, and their hats sit cleanly with no hair poking through, with tidy hairlines, and lighter skin keeps a warm, natural tone in bright sun instead of bleaching to ivory.
- The background townsfolk's hair stays clean in sunlight, and they wear a mix of everyday clothes, so the same outfit doesn't keep turning up;
- the people on the town square are counted too when look-alikes are spread apart, so no two of the same body stand near each other (B992);
- the small towns, villages and homesteads have people out front, every shop has its keeper right behind the counter, facing the door (Gull Harbor, Eastfield, Juniper Junction, Fernhill and the city shops too),
- the fairground has visitors at its tents and in front of the grandstand, facing the ring, and the logging camp has loggers, men in work and everyday clothes, all standing on open ground rather than on a roof or a woodpile, the big city has workers at every landmark and walkers on its sidewalks, busiest at the rush hours with a few still out late in the evening, nearly fifty different bodies are shared out so copies of one almost never stand within sight of each other and differ in height and hair shade,
- and every named person has their own face, hair, build, hat and shirt (Gary, Juan and Mary no longer share one striped shirt),
- and nobody stands or sways in step with the person next to them.
- Out in the country, people dress for the place (B1687).
  - The Mountain Hut has a hut keeper in a canvas vest and work boots.
  - Campers in jackets, flannel and denim shirts and boots stand by the campfires and wood piles at the Mountain Hut, Trapper's Cabin, the Ranger Station, Line Camp and the other camps.
  - The Line Camp's fire has canvas and wool bedrolls, a slatted crate, a coffee pot and a dutch oven beside it.
  - Hard hats are only worn at the logging camp and in the city, and the build checks it.
- The background townsfolk have calm, relaxed eyes, with the upper lids resting just over the iris instead of a wide-eyed stare.
- Townsfolk and city people have matte skin, hair and clothes in daylight, with no wet or plastic sheen.
  - The townsfolk's hair shows single strands that catch the light, and its ends are cut into strand tips instead of a smooth edge.
  - The named townsfolk's hair has a soft, matte highlight that follows the strands and darker roots, with no pale shine over the top of the head, in both the bright and the classic style.
  - At the outline of the hair the gaps between locks open and darken, so the townsfolk's, the rider's and the merfolk's hair ends in separate locks instead of one smooth line, and the gaps between locks stay darker in shade as well as in the sun.
  - In the bright style on phones and tablets, people's faces, skin and clothes turn from light to shade the way real surfaces do, with a matte highlight, where a face had been one pale tone with a bright drawn highlight.
  - The named townsfolk's skin has a faint relief of pores and a warm tone in shade, so a face no longer looks like smooth wax.
  - In the bright style, city and background people's faces and hair take the same soft light as their bodies, so a face no longer has a hard edge between light and shade, and their hair has no pale rim.
  - Skin takes a little less direct sun, so the sunlit side of a pale face keeps its color, and the light along a person's outline is fainter, so a dark jacket no longer sparkles.
  - Your rider's and the merfolk's light skin is warmer and less pale, so a face in sunlight no longer looks chalk white.
  - The 18 named townsfolk (the shopkeepers, show hosts, farm owners and stablehands) now stand on the same photo-scanned models as the city people, each on a model nobody else in the game wears, so their faces and hair look as real as a passer-by's.
  - Each keeps their name, role, place and hours, and some wear different clothes than before.
  - Long and bobbed hair falls in separate locks with darker gaps between them.
  - Your rider's hair and the merfolk's have the same soft, matte look.
  - Merfolk blink, look calm on their own, and smile when they swim over to you.
  - A merman or mermaid at rest floats in a long, lazy S, the tail out to one side and trailing behind, and no two rest quite alike.
  - The tail's scales run on over the root of the tail fin and thin out into its rays.
  - The mermaids' tops are soft cloth that drapes loosely in fine gathers, with a stitched hem and a row of small shell beads along the upper edge.
  - Their fingers curl loosely, and their tail fins are thin and softly ruffled.
  - They swim with their arms along their hips, each at their own rhythm.
- Nobody's head tips over to one side as they talk.
- Their hands rest in a loose, natural curl at their sides, fingers together and bent gently toward the palm and the thumb alongside.
- Their hair has soft edges instead of hard cut-out strands, and stays full rather than thinning to wisps a few meters away.
- Abby wears a neat shoulder-length bob and Addie a ginger ponytail, so neither has a fringe over one eye and they no longer share the same hairstyle.
- Their everyday clothes are muted too: no neon trim or loud magenta tops, no sunglasses floating off a face, natural skin tones, and darker faces that still show their features in bright sun.
- People look at whoever they are chatting with and now and then glance at someone passing.
- Someone standing alone lets their gaze wander over the street with small, level turns of the head and shifts around a little from time to time instead of holding one pose.

Travelers on horseback ride the country roads by day, one or two in sight at most: peddlers, trail riders, mail riders and camp cooks, each with a name, a horse of their own and a plain riding outfit.
Ride or walk up and talk to them to buy road goods, sell what you have gathered, hear news of the land, or take on an errand.

- The city's streets are busy.
- Cars and pickups drive on the right from crossing to crossing, wait at the line while their light is red, and stop for you, your horse, riders and anyone crossing.
- City walkers in office and everyday clothes go around the blocks on the sidewalks and cross at the corners once no car is close, and riders on horseback walk the streets beside the curb.
  - People of all ages can be seen walking in the far streets too, down the length of an avenue and from the top of a tower, with fewer of them late at night (B2196).
    - They fill the sidewalks from about 60 m away, and stand in the shade of the buildings like everyone else (B2353).
- City walkers wait short of the camera instead of walking into it, and nobody stands about on a street: people step into the road only at the crossings.
- How much traffic and how many people are out follows the clock, from the lunch and after-work rush to a few cars and walkers late at night.
- City buses in blue, red and green run the same streets and pull up at bus shelters along the way to let people on and off.
  - A bus draws in to the curb at its stop, so people step on and off from the sidewalk, and the curb there is kept free of parked cars.
  - It signals, waits for a gap in the traffic and then pulls out, and the cars behind give it room.
  - Through its windows you see its real riders and driver, and its sides carry the City Transit name, the bus's number and posters for the Grand Theater and the coast.
  - You can ride them too: take the bus from any shelter to the landmark you pick, watching the city go by from a window seat among the other riders.
- You hear the city as you ride in: a steady traffic hum by day, quieter at night, and now and then a horn down the street.

### Progression
- **Coins** are the everyday currency.
  - **XP** only counts your progress and raises your level, with no top level; it is never spent, and selling things pays coins only.
  - **Gems** are rare: won at championships, mined in the gem mine, found with the sea gems on the sea bed, found now and then in caves and shells, and one a day for finishing every task.
  - They buy the better items in each shop.
- Some things open with level: the farm stand and the auto-care machine at level 3, and dearer horse breeds at levels 3, 6 and 10.
- Long-term goals: restore the whole ranch, fill the barn with trained horses of every breed, win championships in every sport, discover every place on the map, and find the city under the sea.

### The look
- Realism is the hard bar.
- The goal is a believable American countryside with real-proportioned horses and people, matte dry turf, hinged stall gates on posts and a rider who sits astride.
- Indoors, up to four lamps light each wall and floor (two on devices with 3 GB of memory or less), so rooms with several lamps no longer look flat.
- Ranch ground on slopes that face away from the sun is lit by the sky, as in life, instead of going near black.
- It must never look blocky, voxel, bubbly or chibi.
- The look is judged against the concept art in [`media/`](media/), above all the "farm fifteen years ago" frame.
- Every shop and business sign has its own lettering and paint that suit the trade, outside and inside: gold leaf on black for the jeweler and the bookshop, western slab letters on weathered boards for the tack and feed stores, scripts on pastel paint for the bakeries and cafés, red-and-white enamel for the diners, clean enamel for the vet and block-shadow slab letters for the general stores, so no two shops in a town look alike.
  - The grocery's board over the counter, the NEW ARRIVALS card and the name boards of Rhea's Diner and Lottie's Tea Room are lettered in faces whose S reads as an S (B1960).
- Every sign face is a distinctive display font (28 of them, such as Rye, Sancreek, Peralta, Limelight, Chango, Lobster and Great Vibes), never a plain or typewriter-like face.
- Painted signs use proper curly apostrophes, and a name that ends in s takes only the apostrophe: Alexis’ Farm, Otis’ Feed and Seed, Wes’ Tack (B1925).
- The painted trade boards over the shelves, the OPEN, SALE and thank-you cards and the chalkboard menus inside are lettered the same way.
  - In every shop the "Thank You, Come Again" sign over the door hangs clear between two ceiling beams, and only low things stand on the shelf under the trade board, so both read in full.
- The city landmarks' signs, from CITY BANK and UNION STATION to the Majestic's tall blade sign and the zoo gate, are cut-out letters in real type that suits each building: Cinzel Decorative capitals for the bank and the station, Marcellus for the post office, art deco Limelight for the cinema and the Crown Hotel, a wood-type western face for the carousel and the horse expo, and a bold poster face for the aquarium and the parking signs.
- Every sign's letters stand out clearly from their board, inside and out, even the small window plates are big enough to read across a hall, and a build check fails any sign whose colors are too close or whose letters are too small.
No roof, beam, post or lamp cuts through a sign's letters any more (the horse market bunkhouse's porch roof used to hide the top of BUNKHOUSE, and no porch post stands in front of it now), and the same build check fails any sign that something crosses.
- The small plates behind indoor lettering, such as the station's ticket windows, the library's LOANS desk and the garage's level signs, are matte gold leaf, so they stay bright in a dim hall instead of turning dark like polished brass.
- Gold letters that would barely show on mid wood or red, such as the library's shelf signs and the department store's floor signs, sit on a black panel, so they read as gold leaf on black.
- The Grand Theater's marquee is a lit white board with GRAND THEATER and HORSE SHOWS NIGHTLY in black and red letters between two rows of bulbs, and its tall red blade sign spells GRAND down both sides in white.
- Every model, texture and sound is free (CC0, CC BY or MIT), the Signika game font and the sign fonts are free under the SIL Open Font License (two, Fontdiner Swanky and Yellowtail, under Apache 2.0), and all are credited in [`unity/THIRD_PARTY_NOTICES.md`](unity/THIRD_PARTY_NOTICES.md).

- A second, brighter **drawn style** is in every download: a "Style" switch on the three-dot list flips between the current look and one with warmer sun, cool soft shade, deeper greens and sky blues, a blue distance haze and cleaner, richer ground, barn and town textures, softer and fuller tree crowns, and a turquoise sea with surf at the shore.
  - In the drawn style the desert sand, the dirt paths and the winter snow keep their color and grain in full sun, without washing out to white.
- Switching styles takes a few seconds, so the button reads "Changing style..." at once and ignores extra taps until the new look is in place.
- Horse and people models stay as they are; they only take the softer light.
- The drawn style adds drawn shading with a rim light on scenery, horses and people, drawn leaf clumps, grass and flowers, a drawn sky with cloud banks, teal sea shading into blue, and brighter surface colors with the same real grain as the everyday look.
  - Its greens are the green of sunlit grass and leaves, and the ranch lane is the same tan packed dirt as the world's roads.
  - In winter its snow is white with wind ripples and a few dry stems, and brown leaves and twigs lie on it under the trees.
  - Its desert sand and beaches are pale, with the real grain of scanned sand, and its rivers and ponds are green-brown fresh water, not sea blue (B1984).
  - Its sky fades into the same pale haze as the far land, which starts farther off, so wide views have no hard line across them.
  - Packed dirt streets and mud walls keep their natural brown, and far trees are leaf green.
  - Tree crowns have boughs of light and dark, each tree a little different, and fountain water is a clear gray-green.
- Tree crowns are full sprays of real leaves, spring to fall, clouds have soft gray undersides, the grass is taller and denser with daisies, and rocks are weathered gray stone.
  - Every leafy tree you walk or ride up to is a full tree with leaf-sized leaves.
  - From a distance whole twigs in a crown catch the sun while others lie in shade, so trees across the yard still look leafy.
  - Grass ends in loose, uneven blades beside paths and yards.
  - In the ranch yard the grass starts right at the dirt, first as single tufts and then as full lawn.
  - Flowering bushes carry blossoms with veined petals in loose clusters in both looks, and the bright look's grass has fine blades with daisies, pinks and gold wildflowers on thin stems.
  - Near your feet grass clumps thin out blade by blade as they turn side-on, so none stands in the lawn as a flat green plank (B2361).
  - In the everyday look each grass tuft shows its single light and dark blades up close (B2369).
  - Tree trunks in the everyday look are weathered gray-brown bark with dark furrows, near and far (B2396).
  - In the everyday look, wildflowers on thin stems have real petals: pinks, daisies, gold and purple in spring and summer, asters and brown seed heads in fall, and dry seed heads in the frost.
  - Seen from above (a lookout, the air, a hilltop), the sunlit tops of the crowns are lighter and warmer, so forests no longer read as dark patches on the grass (B1984).
  - Crowns vary from one to the next across a wood, some lighter and yellower, some darker and bluer, and a wood's edge no longer shows a dark rim against the grass from above.
  - Close up, leaves seen edge-on thin out instead of stretching into long green blades, and the gaps in a crown show shaded leaves instead of black holes (B2129).
  - In fall the leaves coming down are shaped like leaves and tumble as they fall, and in winter the sky shows through the bare crowns in both looks (B2129).
  - Fall crowns are the softer golds, rusts and olive greens of real leaves instead of neon yellow and lime (B2131).
  - In the default look, grass past the last tuft shows its clumps, dark and light, instead of turning to smooth felt along a line (B2131).
  - Leafy trees have domed crowns with a few boughs standing out, instead of a flat-topped box of leaves over a wide skirt (B2148).
  - Their leaves are about 12 cm long and grow in pairs along real twigs, in every season and both looks except the winter branches (B2152).
  - Tree trunks stand nearly straight and run out into uneven root ridges at the grass, instead of widening like a cone (B2146).
  - In the default look, dirt and grass meet along a ragged, clear edge with patches of each in the other, instead of fading through a see-through green (B2146).
  - The tufts around you take those same clumps of light and dark green, and their blades are darker at the foot, so a lawn is no longer one even carpet that ends at a line (B2142).
  - Long grass stands in drifts with short lawn between, and wildflowers gather in patches of their own (B2131).
  - In fall the ranch lane is real dirt with a few leaves blown over it in both looks (B2131).
  - The classic look's trees do the same from above, with their own leaf shader.
  - From the ground, a classic crown's shaded side lets some sunlight through, so it reads as green leaves instead of a near-black shape (B2133).
  - No single squares of lawn lie on a dirt path's edge anymore: the grass stops where it gets that thin (B2133).
  - On devices that draw without HDR (phones and tablets with 3 GB of memory), the everyday sky's bright clouds keep their shading instead of turning one flat gray (B2133).
  - The lighter tops also show in a level look from high up (a ridge, a tower), and the far-tree cards of distant woods and pine forests take a share of the lightening, so a far forest is dark green and not a black slab.
  - The pictures that stand in for far pines are painted in the color of the pines up close, and a pine from above shows rings of boughs around its leader, so a far pine forest matches the pines beside you in both looks.
  - In the default look a sunlit crown top stays a little darker than the grass around it and the shaded leaves take some light from the sky, so a wood seen from above is green all through and never cream.
  - Crowns from above keep their leaves, their shaded sides and their own greens, so a wood looks like many trees and not a smooth carpet.
  - Pine woods from above show sunlit yellow-green boughs over deep green shade in both looks, instead of near black.
- The sky has shaded cumulus clouds with lit tops, gray-blue undersides and wispy edges, turns peach and pink at sunset, and nights are a readable moonlit blue under a starry deep blue sky.
  - At night the farmhouse windows glow with warm lamplight.
  - In winter the broadleaf trees are bare gray-brown twigs with a little snow and a few dead leaves on them, instead of full orange fall crowns standing in snow.
  - Fallen leaves lie on the snow of the winter forest, and the lane is frozen dirt dusted with snow.
  - Pine boughs keep their ragged edges and darker undersides, so a pine reads as layered branches, not flat painted cards.
  - Bare paths and town streets are dry brown soil, not salmon pink by day or purple under the moon.
- Tree trunks have drawn bark, and the ranch house walls and roof are cleaner painted surfaces.
- Far tree lines and pine trees are painted to match the trees up close.
- City streets and sidewalks are evenly painted in a lighter blue-gray.
- City building fronts are painted in lighter cream and sand tones, and glass towers in clear blue glass.
- Paths are a clear sand color that no longer washes out to white in full sun on a device, and in fall and winter the inside of tree crowns turns golden brown with the leaves.
- Fall leaves are painted in rust, orange and gold, and fallen leaves lie on the fall ground.
- In winter the ground is under snow, with wind ripples, soft drifts, cool gray-blue shade and dry stems standing out of it.
  - The dry stems go on across the fields to the horizon.
  - Bare rock takes the snow too: it lies in the hollows and on the ledges of every cliff and steep slope, with wet stone showing on the knobs, so the tundra's hills stand white instead of gray (B687).
  - The winter haze is pale, close to white with a little blue, so far snow hills fade into bright distance.
- Horses and people tromp through the snow: each step leaves a print that fades after a few seconds and kicks up a puff of snow.
- In winter the broadleaf trees stand bare, near and far, with a little snow along their level branches.
  - Far off their twigs fade to a soft gray-brown haze against the sky.
- Under the sea, the sea city fades into blue-green murk with depth on phones and iPads too, in both looks.
  - Look up from under the sea and the water grows lighter toward the surface, with the sky showing through the waves near the top.
- With the drawn style, sunlight through the waves draws a moving net of bright lines across the sea floor and the tops of the ruins.
- The sea city's columns are carved like real stone: a molded round base, a fluted shaft that narrows toward the top, and a flared capital.
  - A worn paved way runs under the arches, past fallen columns (B2355).
  - They have stood under the sea for ages: green and brown algae climb them from the foot, with mauve crusts, clumps of barnacles, sea grass around the base and kelp hanging from the capitals, and the arches, lamp posts and the Kelp Stables' columns match.
  - The dome houses sit under a carved cornice, with barnacles low on their walls, sea grass around the footing and kelp hanging under the eaves.
  - Their footings are single worn slabs, weed grows along the cornice, and stones with sponges, coral and sea grass gather at the foot of every dome and tower, clear of the doors (B1984).
  - The Shell Theater's great shell and the three towers are crusted and mossy in the same way, and each tower's door posts hold up a stone lintel with a shell on it.
  - The plaza's giant clam has a crusted, mossy shell with a closed hinge at the back, and sea grass grows around its stone foot and along the edge of the paving.
  - The boulders on the sea floor wear olive algae, mauve and rust crusts and a dusting of sand, with small corals and tufts of weed standing on top.
  - Sunlight through the waves draws a soft net of bright lines that drifts over the sand, the rocks, the domes and everyone swimming there, in the everyday look as well as the bright one.
  - Faint shafts of daylight slant down through the water in the everyday look, and go out at night.
  - Giant kelp rises from a knot of roots on the sea floor, its stems bend lazily, and its long leaves roll and droop as they stream.
  - The dive reefs and the Sunken Ship have the same kind of kelp, and a coral head stands behind the merman or mermaid who visits each reef.
- Boulders and smaller stones, from real scanned rocks, lie in a broken ring around its plaza and out across the sea floor, clear of the way in from the cave and the paths to the dome doors.
- Its arches are smooth curved bands with a keystone.
- In the middle of its plaza an open giant clam, with deep folds, a wavy lip and a soft rose mantle, holds a glowing pearl.
- The sea floor shows soft sand ripples.
- Its kelp forests grow olive and golden brown, as real kelp does, and the domes and columns keep a sunlit side under the water.
- The domes and plinths are built of calm, fitted stone blocks, and the columns are pearly shell.
  - The rooms' walls, benches and stair treads are of lime with broken oyster shell in it, rubbed smooth, as old seaside houses were built.
  - Inside every dome, strings of small pearls loop under the cornice, kelp garlands hang beside the windows and a branching coral stands in a stone urn each side of the door (B1984).
  - The garlands are strands of real kelp shape, with long ruffled blades that curl off a swaying stem.
  - The shell bed has a ribbed scallop headboard, a filled mattress, two soft pillows and a woven blanket that hangs over its sides in folds.
  - Stools and the tea house's floor seats have puffed cushions, cloth hangs in folds from a rail in the weaver's room, and a border of leaf-shaped tiles runs around the middle of each floor.
  - The weaver keeps yarn in baskets of coiled rope.
  - The towers' winding stairs have rounded treads, and the lookout room has a curved handrail on turned posts, a shell wreath in its floor and a chest with a rounded lid.
- Soft shafts of sunlight slant down through the water and drift as you swim.
- Looking up, the sea's surface glows with rippling light and a soft sun spot.
- Kelp sways slowly in the current, deep olive at the root and golden at the tips, with the sun shining through its blades, and the coral is bright reef pink.
- Red Rock Canyon's ground is drawn in broad terracotta planes, and its steep walls show layers of strata.
- The canyon walls stay red sandstone all the way up: sand lies only on the canyon floor and the gentle benches, so no pale sand patches blotch the cliffs.
  - In the bright look the red cliffs show the same bedded, cracked rock as the everyday look (B2147).
- In the new style, steep banks such as the Red Bluffs show their rock and sand at its true size instead of stretched into smooth streaks down the slope.
- The tundra's snow is drawn in white drifts with blue hollows all year.
- Streets in town and the city are a drawn mid gray.
  - Every street on the city's edge is full width: the outer lane runs on around each step of the edge and through every crossing, with a flush concrete band along its outside, so no lane stops in bare ground (B1957).
  - Behind the city, the last ground before the edge of the world is a wooded bank of grass and trees, not a bare rock rim, so the view from the Observation Tower ends in woods (B1984).
  - You can walk and ride straight under the traffic lights' mast arms; only the pole itself is solid (B1962).
- Painted house walls are one even color, even the deep red ones.
- After dark, windows and lamps glow a warm yellow in the new style.
- On devices that draw without HDR, such as 3 GB iPads, the new style rolls its brightest colors off softly instead of cutting them to white.
- On iPhones and other devices the new style's drawn ground now always draws, where before it could vanish and leave a flat pale blue under everything.
- The drawn colors stay a little under pure white, so grass, white walls and pale city fronts keep their detail on phones and tablets that show no bright highlights.
- Pine trees carry dense, bristly boughs of short needles in deep blue-green.
- In fall and winter the ground is painted in matte golden and straw tones (this fixes ground that turned white on a device in those seasons with the drawn style).
- In the new style the fall woods and fields are a warm gold under the trees.
- In the new style tree trunks are drawn with fine, soft-edged strokes, so they look painted even up close.
- In the drawn style, town and city walls and paving read as real materials rather than flat paint.
  - City sidewalk slabs keep their joints and a shade per slab, where the paving had been one even sheet.
  - Plaster walls have a fine trowel grain and faint weather streaks, and brick and stone walls are a calmer, less orange color.
  - Painted houses, doors and shutters are a softer, weathered blue, red or green instead of bright toy colors.
- In the new style the sea city's domes show clean drawn blocks with no photo grit.
- The sea city's coral grows as real reef coral: rose and golden branching colonies, and boulder corals with winding ridges, on a natural rock.
  - The branches are slim and fork toward the light, rough with tiny cups, dark at the foot and pale at the growing tips, and the boulder corals spread low over the stone.
  - Its rocks have ledges and a living skin of pink crust and olive algae, with knobby corals and tufts of weed between the branches (B1984).
  - Meadows of sea grass, all leaning with one current and with broken coral lying in them, grow around the rocks, coral and kelp between the sea city's buildings (B1984).
  - Pebbles, ribbed shells and broken coral lie scattered over the open sand.
  - Stones, tube sponges, small corals and weed gather at the feet of the big rocks, columns and arches, and here and there on the open sand.
  - Its skin is pitted with small cups of uneven size, scattered the way a living colony grows, on the dive reefs too.
  - Its kelp is giant kelp, with a long narrow blade on a small float at every joint of the stem, all streaming with the same current.
  - Its domes are roofed with overlapping scale tiles in sea greens and blues, with a little moss.
- The sea city is full of sea life: schools of painted reef fish, each school one kind, swim over the Coral Garden, around the plaza's giant clam, between the domes and over the coral and kelp fields.
  - They are clownfish, blue and yellow tangs, butterflyfish, Moorish idols, jacks, parrotfish and royal grammas, the same fish as in the city Aquarium's tanks.
  - Eagle rays glide over the roofs, and moon jellies drift and pulse high above the city.
  - Green sea turtles circle the city between the domes and the towers, beating their front flippers.
  - Red crabs scuttle sideways over the plaza's tiles in short runs, stepping with all eight legs, and stop for a while between them.
  - Orange sea stars lie on the plaza's rim and on the sea floor in the Coral Garden and the coral fields.
  - Seahorses hover and sway in the Coral Garden.
  - The silvery schools that were there before still circle over the city.
  - The sea life is drawn and moved only while you are in or near the sea city, so it costs nothing anywhere else.
  - Its round windows are glowing pearl panes in shell frames with scallop ribs.
  - The street lamps and the lanterns under the arches are pearls held in shell lanterns.
  - The stones of its round walls run around the building, with no strip that repeats.
- In the new style the tundra's snow lies in soft, pale drifts with wide blue-shaded hollows.
- Work on the drawn style goes on (B449).

### The full design and how much is built
The game's scope is the 42-point design in [`docs/game-design-42.md`](docs/game-design-42.md) plus the request backlog.
This is where each point stands:

| # | Design point | Status |
|---|---|---|
| 1 | Daily tasks | Built |
| 2 | Coins (common) and XP (harder) | Built |
| 3 | Near a horse: feed, mount, brush, lead | Built (touch buttons) |
| 4 | Coins buy tack, outfits, food, ranch upgrades | Built (saddles, bridles, pads, halter and show sets at Gary's) |
| 5 | Care area: wash, brush, feed, clothes, tack | Built (wash rack, tack room, Ray's) |
| 6 | Dismount when stopped | Built |
| 7 | Barn starts with empty stalls | Built (six stalls, and up to 14 with Mark's two barn wings) |
| 8 | Tame, breed and buy horses | Built (breeding at Juan's, foals are born in the mare's stall and grow up) |
| 9 | House on the ranch, wake there daily, 48 minutes = 1 day | Built |
| 10 | Shows: jumping, dressage, barrels, racing, cross-country | Built (started by each show's host; dressage set test and freestyle; a 12-fence cross-country course) |
| 11 | Jumping with a timing bar | Built |
| 12 | Town shops (treats, tack, clothes, equipment, garden) and selling crops | Built (picture-card shops in town, city, villages and small towns; practice jumps and barrels at Mark's; 61 kinds of plants to grow and sell from Frank's) |
| 13 | Free water, hay and grain; horses must eat and drink | Built |
| 14 | Pasture turnout | Built |
| 15 | Trailer to far shows | Built (truck and two-horse trailer from Mark's) |
| 16 | Horse stats: speed, jumping, turn, obedience, calmness, dressage | Built |
| 17 | Regular rotating shows | Built (championships every 2 to 5 game days, a Grand Final every 3 game weeks) |
| 18 | Shows townspeople ask you to do | Partly (favors include jumping) |
| 19 | Shows at places on the map | Built |
| 20 | One daily favor per townsperson | Built |
| 21 | Unlimited levels | Built |
| 22 | Breeding better horses costs more | Built (foals mix their parents' talents and looks, every foal is different, and every horse keeps a family record) |
| 23 | Map unlocks as you explore | Built (fog of war) |
| 24 | Forests, cave, mine, beaches, town, farms | Built (no apartments, by the user's rule) |
| 25 | Farm crops that grow | Built |
| 26 to 29 | Daily schedule: wake, feed and water, turnout, free roam | Built |
| 30 to 39 | Townsfolk, farm owners, show hosts, stablehands | Built |
| 40 | Gaits plus dressage moves | Built |
| 41 | Gallop locked in jumping; barrel fast-turn button | Fast turn built |
| 42 | Sprint uses energy | Built (no sprint in dressage or water, or when the horse is hungry or thirsty) |

Still wanted beyond the 42 points: cloud accounts and saves across devices (scaffold in `accounts-api/`, parked), more realistic gaits, jumping and horse faces, and a richer underwater city.

## Download the dev build

The latest build of the `ongoing` branch is published to the prerelease **[`unity-dev-latest`](https://github.com/mwtorq/ari_horse_game/releases/tag/unity-dev-latest)** as `AHorseChapter-dev-unsigned.ipa`.
Install it with SideStore.
The release notes name the GitHub Actions run that built it and list the pull requests and commits it added.

**Firebase installs** (iPhone and iPad, B1787; Android, B1866) are a second way to get the same `ongoing` build, beside SideStore and the APK download.
They stay off until the setup below is done; the app itself has no Firebase code in it.
On iPhone and iPad they take the place of TestFlight, which Apple doesn't allow for testers under 13.
- **iPhone and iPad testers:** each one opens the Firebase invitation in Safari on the iPhone or iPad, signs in with a Google account (a parent's works) and taps Register device.
  - Firebase then emails the project's owner the device ID, with no computer needed.
  - The owner adds the ID under Devices in the Apple developer account.
  - The device can install from the next build on.
- **Android testers:** each one opens the Firebase invitation on the phone or tablet, signs in with a Google account and downloads the build.
  - No device has to be registered.
  - It is the same APK as the GitHub download, so either one installs over the other and keeps its saves.
- **Every build, for the owner:** each `ongoing` build goes to the Firebase group "Every build (owner only)", which holds only the project's owner (B1845).
  - Firebase emails whoever a build is shared with, so only the owner gets that email.
- **Telling testers:** the other testers don't see a build or get an email unless you ask (B1790).
  - To ask, add the `notify testers` label to any pull request in the build, before it merges or while the build runs; every tester group then gets it.
  - Each run's summary on GitHub says "Email testers: yes" or "no" under "What this build makes", and the iPhone job adds the final answer when it uploads.
  - One label covers both versions, so testers get one email for the iPhone version and one for the Android version.
  - The description testers read lists everything merged since the last build they got, with changes to the game first (B1870).
  - The iPhone and Android versions each keep their own count, in the last line of that description ("Sent to testers").
  - A build shared by hand in the Firebase console isn't counted, so the next description repeats its changes.
  - To share a build later, open it in the Firebase console under App Distribution, add the tester groups and choose Distribute.
- **Firebase:** a project with an Apple app and an Android app, both for `com.timberwilde.ahorsechapter`, App Distribution started for each, and at least one tester group.
  - An invite link from Firebase, as a QR code, lets a tester join from the iPhone or iPad itself.
  - A service account with the Firebase App Distribution Admin role, and its JSON key.
- **Apple:** a team API key with the Admin role from App Store Connect.
- **Repository secrets:** `APP_STORE_CONNECT_API_KEY` (the text of the `.p8` file), `APP_STORE_CONNECT_API_KEY_ID`, `APP_STORE_CONNECT_ISSUER_ID`, `APPLE_TEAM_ID`, `FIREBASE_IOS_APP_ID` and `FIREBASE_SERVICE_ACCOUNT_JSON`.
  - Android needs `FIREBASE_ANDROID_APP_ID` and the same `FIREBASE_SERVICE_ACCOUNT_JSON`.

The **Android** build of the same commit is on the same page as `AHorseChapter-dev.apk`.
Download it on the phone or tablet, open it and allow the install ("install unknown apps" for the browser or files app).
It needs a 64-bit ARM device.
A new APK installs over the old one and keeps its saves; the notes' "Android APK" line names the run that built it.

The **Windows** build of the same commit is on the same page as `AHorseChapter-dev-windows.zip`.
Unpack the whole zip into a folder and open `AHorseChapter.exe`; there is nothing to install.
The game is not signed, so Windows shows "Windows protected your PC" the first time: choose "More info", then "Run anyway".
It needs 64-bit Windows 10 or 11 and a graphics card with DirectX 11.
Saves are kept outside that folder, so a new build unpacked anywhere goes on with them.

Feature-branch builds go to `unity-dev-preview`, and the world map branch goes to `unity-dev-world`.
Use those only for testing a branch.

## What's in the game (feature by feature)

### Start, profiles and saves
- **Title screen** with Continue, New game and Profiles.
  - Several profiles per device, each with its own rider name and ranch name (default Emerald Pasture).
  - Change names in the menu, or Rename beside a profile, gives you or your ranch a new name at any time.
  - New game asks to confirm; profiles can be deleted.
- **Cloud profiles** keep a profile the same on an iPhone, an iPad, an Android device and a Windows PC, for players who want that; the game plays the same without it.
  - **Menu > Profiles > Cloud** signs in on Unity's sign-in page, where Google is one of the choices, after a page for a grown-up.
  - The game's [privacy policy](https://sites.google.com/view/a-horse-chapter-privacy-policy) opens from the grown-up page, the Cloud page and the Cloud account page.
  - After signing in, the game asks for an optional made-up name for the cloud account, and **Set my name** on the Cloud account page adds or changes it later.
  - A new device can also join by a short code that is typed on a device already signed in.
  - **Import** puts one profile of the device, or all of them, in the cloud.
  - **Play here** brings a cloud profile to the device, and a first launch offers it before the story starts.
  - New profiles made while signed in start in the cloud.
  - The game saves to the cloud every few minutes of play and when the app is put away, and it loads the newest save when it opens.
  - A profile played on two devices at once asks which save to go on with, or keeps both.
  - **Use latest** on that page takes the copy played the longest in one tap, and a profile's date moves only when it is played, not when a device opens it.
  - Without internet the game goes on from the device's own save and catches up later.
  - A profile can be taken off one device or deleted everywhere, and the cloud account can be deleted in the game.
- **Autosave** every 10 seconds and when the app is paused: your spot in the world, coins, XP, gems, items, horses and their needs, stalls, troughs, repairs, crops, clothes and map progress, all per profile.
- **Silent mode:** on iPhone and iPad the game goes quiet when the device is set to silent, like other games.
- **Loading screen at launch:** the game opens on a small loading screen and loads the ranch and world behind it, so a first launch after an install no longer runs into iOS's start-up time limit on a 3 GB iPad.
- **Crash marker:** if the app closed unexpectedly, the next launch shows the last step it reached, with memory figures, to help find iPad crashes.
  - On 3 GB devices the game also clears out unused memory whenever its footprint climbs.
  - The inside of the city bus and its riders are in memory only while you ride a bus, not all the time (B804).
  - The theater's music and applause and the cinema's film music stay packed in memory and are unpacked as they play, which saves about 10 MB for each minute of music.
  - City landmarks and shops you can walk into were held in memory twice, once to draw and once for their walls.
  - Now the walls have a small shape of their own, so each building is held once and its walls are as solid as before.
  - The build compares every wall shape with the full building and keeps the full one for any that differs.
  - On 3 GB devices a foal's painted coat is kept at half size, as every other coat already is there.
  - The Memory page and the crash line also show "unity spare": memory Unity has taken from the device but is not using.
  - There, land, buildings and people far from you are switched off and come back as you approach.
  - On every device, world pieces load as you ride toward them and are let go behind you, so land you cannot see is not kept in memory.
  - Shops, city landmarks, caves and farms work the same way: their models load as you come near and leave memory once you are far away.
  - After fast travel or a call to the barn, the area you left is cleared first and the far parts of the new one load after it, so the two areas are never held at once.
  - So do the bodies of people more than about 280 yards away.
  - The Grand Theater's hall loads the same way, only when you are near it.
  - Longer sound effects stay compressed in memory.
  - Shaders keep only the variants in use unpacked in memory.
  - Its sound line shows where sound goes, the device volume and how many sounds are playing.
  - The Memory page also keeps the last crash line with its date, so it can still be read after the title screen's one-time notice is gone.
  - Three-dot list > Memory shows how much memory the game uses now and the highest it has reached in each place, for play tests on the iPad.
  - Its details line splits the footprint into what Unity tracks, sound, and memory outside Unity (graphics driver, shaders and code), to show where a device's memory goes.
  - It also counts the meshes, materials, textures, render targets, sounds and objects in memory, with how many more there are than when play settled, so anything that keeps piling up shows.
  - Each building's model is held in memory only once, with no extra copies, which saves about 220 MB.
- **A cooler phone (B1728):** the game draws 60 pictures a second only while the phone or tablet is cool and keeps up with it, and an even 30 once it warms up.
  - It asks iPhone, iPad and Android how warm the device is every two seconds, and also drops to 30 when the device can't hold 60, in the iPhone's Low Power Mode, and while the menu or the map covers the world.
  - While it draws less, small things such as lamp posts, benches and flower pots cast no shadow.
  - Street lamps farther than about 65 m are drawn as a simple post and lantern, about a hundredth of the full model.
  - At the second and third steps trees on the land are drawn to 70% and 55% of their usual distance, and fallen leaves are laid more slowly.
  - At night only the three nearest street lamps cast real light while it draws less; the rest still glow.
  - On Cooler the sun's shadows are drawn more simply (one cascade, a smaller map, hard edges), and at most three lamps light any one thing.
  - As soon as the device is warm the game goes to the full Cooler setting by itself (B1875), stays on it while the device is hot, and gives everything back once it has cooled for a while.
  - Three-dot list > Memory has a button for it (B1730): Frames: Auto, Cooler (always 30, with a lighter picture) or Smooth (60 until the device is warm, even when it can't quite hold 60).
  - Cooler, or a warm or hot device on any setting, draws 85% of the picture size, nearer shadows and simpler edge smoothing.
  - The same page has a Heat line with how warm the device is, whether the game went to Cooler by itself, how many pictures a second it draws, and how much each picture holds.
  - When the game can't keep 24 of its 30 pictures a second for ten seconds, it draws less by itself (B1974, B2042), in three steps ten seconds apart, and stays at 30 with no tries at 60 while any step is on.
  - It steps back after five good minutes, but once a step it gave back was needed again it keeps it for the rest of the play, so the pace no longer goes up and down.
  - The first step switches on the whole Cooler setting with simpler edge smoothing, nearer details on every model and small things and real buildings only nearer by; the second also turns shadows off, and the third draws a 55% picture.
  - A glance at the menu or the map no longer keeps it from switching on.
  - City street furniture (hydrants, trash cans, mailboxes, newspaper boxes) is drawn only within about 80 m.
  - The homes in the villages, the winter village and the desert village draw their furniture only within about 45 m and become a lighter copy past about 90 m, 7 draws instead of 20 (B2066).
  - Village homes have louvered shutters and porches with capped posts, brackets and lapped roofs.
  - Inside, each has curtained windows, pictures on the walls, a dresser of plates, and a dressed hearth with an armchair you can sit in.
  - The country shops have louvered shutters, gutters and downspouts, windows over the shop on their side walls, and a locked back door with a step, a lamp and a meter.
  - Homesteads and the six big farms have yards: worn paths from the porch to the lane and the barn, shrubs along the walls, shade trees at the back and a clothesline behind about half of them.
    - The run-in sheds have the same lighter copy for far views.
  - The city's generic buildings become a lighter copy once they are small on screen (about 70 m off for a four-story one): 9 or 10 draws instead of 14 to 17 and half the triangles, without the shop glass, rails and lettering too small to see from there (B2067).
    - The blade signs on those buildings are fixed to their piers and the fire escape landings reach the wall; both hung a few centimeters off it (B2068).
  - City streets have a solid double yellow center line, as American two-way streets do, in place of white dashes; it stops before each crossing (B2070).
  - Hoodoos, canyon walls and campfires cost far fewer draws on phones (B2069).
    - The scanned rock on a hoodoo or a canyon wall is one piece now: 2 draws in place of 30 on a hoodoo and 20 on a canyon wall, with the same look.
    - A canyon wall between about 50 and 170 m off on a phone is a thinned copy of the same scanned rock, with a fifth of the triangles, and only its beds cast its shadow (B2042).
    - A hoodoo becomes a lighter copy past about 70 m, with a fifth of the triangles.
    - A campfire past about 30 m keeps its stone ring, embers, two moving flames and two smoke puffs: 11 draws in place of 33.
    - The seven Ridge farm buildings become a lighter copy past about 110 m: 7 to 12 draws in place of 26 to 65, with their bushes, creepers and arbor leaves still green and still turning with the seasons.
  - Eleven more city landmarks have a lighter copy for far views (B2071): the Skyscraper, Glass Tower, TV Tower, Downtown Tower, Lantern Gate, Pet Center, Sports Center, Cinema, Cathedral, Bank and Post Office.
    - Each was 184 to 356 draws from any distance and is 24 to 43 far off.
    - The tall towers switch at about 500 m, half that on a phone, because a tower stays big on screen from much farther than a low building.
  - The city's 515 ground blocks are 2 draws in place of 5 past about 130 m, where the curb, the cobble band and the center line are too thin to see (B2071).
  - Small props that stand by the thousand are not drawn once they are a few pixels high (B2072).
    - That covers 1,758 fence rails, 1,049 picket fences, 618 cross-country logs and 589 tufts of dune grass, past about 170 to 290 m on a phone.
    - The City Horse Market has a lighter copy for far views: 55 draws in place of 398.
    - A clump of sunflowers past about 50 m keeps every stem and seed disc and every other petal and leaf: 3 draws and two thirds of the triangles.
  - City walkers more than 45 m from the camera (20 m when out of view), and cars more than 70 m away (40 m when out of view), check their way less often, and far walkers' carried things skip the finger grip, so the city costs less each frame (B2043).
  - The Heat line also names the slowest steps of making a picture, in milliseconds, so one picture of the Memory page shows what is slow on that device.
  - A "Busiest scripts" line under it names which of the townsfolk, city walkers, horses, pets, merfolk, city traffic and places coming in take the most milliseconds a picture, with the longest single call of each.
  - The Heat line also names the longest single stall of the last five seconds and how often memory was swept, since an uneven pace and a slow one read the same as an average.
  - Townsfolk look at the way ahead five times a second instead of every picture.
  - Townsfolk farther than 40 m away think on one picture in three, and stop animating while out of view.
  - A building's walls are made solid on a spare processor core before the building appears, instead of holding the game up each time one came into view (B2042).
  - Before the loading card goes, the game draws the view all the way around behind it, in both the full and the Cooler look, so the graphics chip has met everything there before you can move (B2042).
  - The loading card waits for the places near you and for an even pace, at most 12 seconds after the ranch first appears and 6 after a trip (B2042).
  - The Memory page counts any drawing stall of a tenth of a second or more left in play, and says how long ago the last one was (B2042).
  - As the land around you comes in, only the new piece takes the season's colors; the whole world used to be dressed again every two seconds until the last piece was in, which held the game up again and again after each arrival (B2042).
  - The bright look goes through the game's materials a little in each picture, instead of all at once every eight seconds (B2042).
  - The physics step runs once a picture on phones and tablets instead of up to twice (B2042).
  - The Memory page lists what held the game up since it started, step by step and script by script, and which scripts use up the most memory, with every script in the game clocked (B2042).
  - After a trip by map, the walls of everything around the place you land are made on all cores together, so the black screen is shorter.
  - Benches, lamp posts and other small things load in the background as they come into view, and when many places come into view together they are switched on a few each picture.
  - The sound system finds new horses, gates and doors by their kind, instead of looking at every script in the world every two seconds.
  - The bag, the shop counter and the horse-market button share one list of shop doors, instead of each searching the whole world every 10 to 15 seconds while no shop was near.
  - That list holds the shops of far places too, so a shop inside a landmark that was out of sight when the game started answers once you get there.
  - A building shows as soon as its file is in, while its walls are finished in the background; a landmark's walls are always in before you are within 120 m of its edge.
  - Grass on land you are riding toward is grown a strip at a time over sixteen pictures, instead of all at once in one stall; land you are already standing on is still grown at once.
  - The save made every ten seconds of play is written on another thread, so the picture no longer waits for the file; every other save still finishes before the game goes on.
  - The memory cleanup, which holds the picture for a moment, runs every two minutes instead of every 30 seconds on a device with memory to spare; a 3 GB device, or one with under 700 MB free, keeps the 30 seconds.
  - On Android 13 and later the game tells the phone how long a picture may take and how long each one took, so the phone keeps its processor fast enough instead of slowing it down while the game rests between pictures; the Heat line says whether this is on.
  - An iPhone or iPad has no such setting to ask and does not need one.
  - Plain lines written to the device's log no longer have their list of calls worked out, which cost more than the line itself.
  - On Cooler the soft glow around bright things is left out, which saves a dozen passes over the picture.
  - On Cooler grass and wildflowers are drawn to 70% of their usual distance, and to half from the second draw-less step.
  - On Cooler the ground's full paint stops at 110 m instead of 220, where the plainer far ground takes over, and hills cast no shadow; buildings, trees, people and horses still do.
  - Leaves work out their sky light and crown color once for each leaf card's corners instead of for every pixel, since leaf cards lie many deep over each other.
  - In the bright look the ground's second layer of paint skips the places where it has nothing to draw before reading its textures.
  - A device that had to draw less remembers its step for the next time the game starts, instead of spending the first minute of every play finding it again; five good minutes still give a step back, and tapping Frames on the Memory page tries the full picture again.
  - Under 24 pictures a second while trying for 60, the game goes to an even 30 and the first draw-less step after ten seconds instead of thirty, and under 15 it takes two steps at once.
  - The Heat line splits the drawing time into the world and the buttons, and gives Unity's own account of a picture: the main thread's work, the drawing thread's, the wait for the screen, and the graphics chip's time where the device reports it; the details line counts the memory cleanups.
  - Horses behind your back are no longer posed and drawn, except the one you ride or lead.
  - Buttons are measured once instead of on every picture, and screens no longer do a second, empty pass.
  - Small things (street lamps, benches, barrels, fence rails) are drawn only as far away as you can make them out; before, a phone at the City Horse Market drew 963 street lamps in full detail out to nearly a mile.
  - A building more than about 700 yards away (500 on Cooler or a warm device; tall ones farther) is drawn as the simple shape the Observation Tower already uses, and its rooms and furniture stay out of memory until you come nearer.
  - Phones and tablets with 3 GB of memory leave out far small things too, and end their buildings at 650 m.
  - On those, real buildings stand within about 220 yards (big landmarks up to 350), with simple shapes beyond, because the middle of the city held more buildings than a 9th-gen iPad has room for and closed the game at the Pet Adoption Center.
  - When memory still runs short, real buildings give way to simple shapes closer in, down to 120 yards, and come back once there is room.
  - The Windows PC version keeps its own frame limit on its Settings page.
- **iPad windows:** when the iPad is set to Windowed Apps, the game can run in a window, and every screen fits itself again when the player changes the window's size.
  - The picture quality is fitted again too, so a small window made full screen stays inside an older iPad's memory.
  - With the iPad set to Full Screen Apps, the game always opens full screen.
- **Memory tiers** for smaller devices: on iPads and phones with 3 to 4 GB of memory the game lowers render scale, texture size, shadows, grass and draw distance so it stays open (sized for a 9th-gen iPad).
  - On 3 GB devices only the land within about two thirds of a mile is drawn, and the game reads how much memory iOS still allows it and cuts texture size, shadows and render size in steps before iOS would close it.
  - The crash line carries those iOS figures.
  - Textures stream on every device: what is close to the camera loads at full detail, and what is far away loads at less, inside a fixed memory budget.
  - On those iPads, nearby textures are now twice as sharp as before, and far ones are never blurrier than before.
- **Fewer words on screen:** a three-dot button (top right) holds Map, Tasks, Horses and the look setting (on an upright phone the list opens as a compact grid of two columns at the top, so it covers little of the view); coins and gems are icons with numbers.
  - While the three-dot list is open, no other button shows on top of it: a button that would lie on the list, such as the farm stand's, stays away until the list closes (B1940).
  - A name label, price card or sparkle that floats over a horse or a thing shows only while you could see it: none shows through a wall, such as a stud's name from inside the shop next door (B1945).
  - The words size and place themselves from the screen's size, shape and safe area: on a narrow screen (an iPad window, split view or portrait) text shrinks, and the status lines (ranch repairs, an open championship, the clock, coins) stack one under another instead of sharing a row, so nothing overlaps or is cut off.
  - Every note and button measures its own words: text too long for its place is drawn smaller, and a note that still does not fit gets a taller box (the repair note sits fully above its button).
  - Buttons and panels also size themselves from the screen's shape, so they fit side by side in a narrow window.
  - The iPhone now turns between portrait and landscape with the phone, as the iPad does.
  - The coins and the time of day keep one fixed place at the top center on every device, either way up.
  - On a phone held upright the words keep a readable size, the title menu hides the game's own words under it, and buttons keep clear of the notch and the home bar.
  - The menu and the world map hide everything of the game's screens under them, the coin, gem and other icons included, so nothing is left showing through.

### Character creator
- Runs at the start of every new game and new profile, and later from **Menu > Change look**.
- **You:** girl or boy, skin tone, hair style and color, shirt, pants and boots.
  - Hair comes in brown, black, blonde and red.
  - Pigtails are two loose tails, one behind each ear.
  - Jean shorts are knee-length denim, and the tee hangs clean over the waistband.
  - Every tee is cotton jersey with a ribbed neck, stitched hems, shoulder and sleeve seams and soft folds.
  - The tee's horse is a leaping horse in two inks, and the sweater's is a horse's head knitted stitch by stitch, both drawn from the game's own paint horse.
  - Jeans are boot-cut: the cuffs hang over the boots.
  - Shirts and sweaters stand clear of the skin, so none shows through.
  - Skin under a sweater or breeches isn't drawn, so none comes through on a moving horse.
  - The boy's button shirts have a folded collar, a button front and buttons.
  - The girl's button shirts have an open collar and buttons down the front, and hang over the top of her jeans.
  - Every button shirt has cuffs with a button.
  - Show coats, blazers and jackets have a folded collar, lapels that stand off the chest, a front edge and dark buttons.
  - Every coat shows a white shirt with its own collar in the V, buttoned up on the boy and open at the neck on the girl.
  - Plaid shirts are clean, even checks.
- **The view:** the whole rider, hat to boots, stands clear of the option panel on every page, on phones and tablets either way up.
- **Your starter horse** (one per new game, "Nana's horse"): six breeds, a color, mare, gelding or stallion, and Western or English tack in brown or black leather.
  - The breeds are Morgan, Quarter Horse, Paint, Thoroughbred, Standardbred and Appaloosa, each with its own build, carriage, mane and tail (B1313).
  - Each comes in its own breed's coats, such as sorrel or buckskin for a Quarter Horse and leopard or blanket spots for an Appaloosa.
  - The horse changes in front of you as you pick, and all six are still for sale from the horse sellers.
  - A game started before the breeds could be picked keeps its Morgan, with the nine classic coats, dark brown and white.
- **Names:** your rider, Nana's horse and the farm.
- A live 3D view of the real rider and horse that you can drag to turn while you design.

### Opening story
- A **3D New York apartment at dusk**: brick walls, radiator, moving boxes, a New York city view out the window: brick walk-ups of different heights and shapes (stepped, set back, L-shaped),
  - with painted sash windows, weathered and rain-streaked walls that darken toward the street, chimneys, penthouses and wooden water towers on their roofs, and beyond them a skyline of setback towers, a needle-topped tower and glass towers under a pink dusk sky, with lights coming on in the windows.
  - Your own rider sits on the couch holding a pink phone.
  - A black-and-white print of the city skyline hangs on the long wall by the lamp.
  - The phone video, the framed pictures and your rider's clothes stay sharp even on a phone or tablet that is short of memory.
  - An iPad with 3 GB of memory plays the same moving 3D opening when it has enough memory free, and a painted version of the story when it doesn't.
  - The apartment couch has stuffed cushions and a striped wool throw over its back, the rug has a border, and books and a mug sit on the coffee table.
  - Her eyes rest a little lowered when she is calm, so she no longer stares.
  - When she cries her skin flushes a little, the tears pool wet along her lower lids, and the streaks down her cheeks are light and catch the lamp.
  - Each tear wanders a little as it runs and its wet trail is thicker in places, the way a real tear follows the skin.
  - Mom's two farm photos show the ranch's own grass, even though you are far away in the apartment when she takes them.
  - The farm's name on the "Hello" card is never split in the middle of a word: the words shrink to fit a long name.
  - The table lamp lights the room the way a real one does: a warm pool by the couch, a soft glow thrown up on the ceiling and walls, and gentle light bounced into the rest of the room.
  - The room keeps this evening light whatever the time of day in the game outside.
- A phone call from Mom about Great-Grandma Nina's farm, with messages and **then-and-now photos** of the farm, rendered live from the actual ranch (repaired, then rundown).
- You can watch the story again from the menu at any time; when it ends you are back where you were (same place and time of day).
  - Only a new game ends at the ranch.
- A hint that the town is "like another world" (strange lights, horses that seem to understand you), without giving away the hidden sea city.
  - No eerie sound goes with it: the one cue is a short, soft, bright chime on the drive in.
- The phone's pages (a video of you riding at age five, the ringing call, Mom's messages and photos) are shown on the 3D phone's glass, and you tap them there.
  - Your rider holds the phone in one hand, the phone resting on her palm with each finger bent around its far edge and the thumb along the near edge, the other hand on her lap, with framed prints of the farm on the wall behind her.
  - The apartment is furnished like a home: display shelves with a horse figure, a photo, a plant and an unpacked box, and a reading chair by the window, each standing in its own soft shade on the floor.
- Your rider's **face reacts** through the call: shock, then sadness at the news;
  - she cries (brows pinched up, lowered lids, a trembling mouth, wet eyes, and a tear from each eye that wells and runs down the cheek, wide enough to see from the normal camera);
  - then a tearful smile at the horse, and resolve.
  - Each expression glides into the next, with blinks and a softly moving mouth as she talks.
  - The camera moves around your rider's head, never through it.
- A **car ride** up the country lane to the ranch, kicking up a thin trail of dust; the car leans into the bend, dips its nose as it brakes and rocks to rest by the yard, the door shuts, and the view comes down from the yard to your own eyes beside the driver's door, with no fade to black.
  - Quiet New York sounds through the window (a distant horn now and then), phone and car sounds; the world's own background stays silent until you reach the ranch.
  - Mom's and the story's words come in the game's speech bubble, which sizes itself to each statement (small for a short line, taller for a long one) and sits along the top or bottom edge, off the phone and your rider's face.
  - Only the Skip button shows during the opening (no coins, gems or other notes), and it appears from the second time the opening plays on a device (the first play on a new device can't be skipped).
- The **family car stays parked** in the drive after the opening, and you can drive it ("Drive the car" / "Get out").
  - Where you leave it is saved.

### The ranch
- Walk the ranch on foot: farmhouse, gambrel barn, board fences, gates that swing open, a home pasture, trees and wildflower meadows on matte, dry turf.
- **Paddocks and pastures (B1902):** every board fence on the ranch closes in a piece of ground, and each has a gate.
  - The home pasture runs right up to the barn, with its big gate by the lane and a gate on each side of the barn.
  - There is a back pasture behind the barn, a west paddock beside the house and an east paddock behind the practice arena.
  - The yard fence meets the barn in line with the end of its side rooms, with a square corner, not partway along the wall (B1964).
- **Rundown at the start, repaired by you:** broken fence runs and gate, broken stall gates and roof holes in the barn, a seized pump and leaky trough, tired paint, a sagging gutter, loose porch boards, weeds and junk piles.
  - Each spot is fixed with boards, nails and paint (bought at Mark's Equipment) and a short hold-to-fix action.
  - Finishing all of them pays a bonus, and the ranch then matches the "farm fifteen years ago" photo.
- **Walk-in barn** with a center aisle and six stalls with plank partitions and hinged gates on posts.
  - Ride a horse into a free stall and get off to make it that horse's stall; it starts there in later games.
  - Each stall's front has a brass name plate on a walnut board with the name of the horse that lives there (B1759).
  - A horse stands well back in its stall, and one too long for it turns its head aside, so its nose stays behind the boards (B1877).
  - The plate changes by itself when a horse moves, is sold or gets a new name, shows a young foal under its mother, and reads the stall's number while nobody lives there.
  - Bedding, water buckets, lamps, hay bales, the hand pump and trough are inside.
- **Barn wings:** Mark's Equipment sells two, each with four more stalls (B1852).
  - The first costs 1,500 coins from level 5, leans on the side of the barn and has stalls 7 to 10.
  - The second costs 2,000 coins from level 10, stands in a row behind the barn, has stalls 11 to 14 and needs the first one.
  - The second wing also gives the barn a back door (B1854): a sliding door at the end of the aisle, open onto a concrete walk to the new stalls, wide and high enough to ride through.
  - The wash rack stands beside that walk, behind the barn.
  - No fence stands in front of the wings, and the pasture gates beside the barn open for horses walking to them (B1857, B1902).
  - Each has a covered walk in front of its stalls, open at both ends, with ramps, lamps, hinged gates and name plates.
  - Its stalls work like the barn's: horses walk there by themselves, and mucking, water buckets, foals, the auto-care machine, Stable all, Turn out all and bedtime all cover them.
- **In and out through the gate:** a horse walking to or from its stall swings through the open gate on a curve, and steps round to face it before it walks out (B1853).
- **Tack room and food room** in the barn's lean-to, with their own outside door: saddle racks, bridles, blankets and a trunk in front; hay stack, grain drums and sacks behind.
  - The food room runs to the back of the barn and has a walk-through door onto the end of the aisle.
  - The two galvanized cans in the food room stand clear of the barn wall, and the saddles in the tack room sit on longer racks instead of reaching into the wall.
  - The build fails if anything in either room, on the floor or hung on a wall, passes through a wall.
  - The grain sacks are solid, and both rooms have clear glass windows with bars (B1871).
  - The lamps light each room from the moment you step up to its door (B1872).
  - The two trash cans stand in the far corner by the barn wall, clear of the doorway between the rooms.
- **No climbing onto small props**: step onto a can, drum, stool, crate or table by accident and you are set back on the floor where you stood.
- **Practice arena:** a fenced ring beside the home pasture where two buttons put jumps and barrels up or away (buy more at Mark's).
  - The old fence stands whole and only looks worn until you mend it.
  - The wood grain of the ranch fences runs along every rail, post and picket, and no two boards match (B2389).
- **Walk-in ranch house:** a front door that swings open, a kitchen side door toward the barn, hall with stairs, living room with a brick fireplace, farm kitchen, mudroom, and upstairs your bedroom, Nina's old room and a bathroom.
  - The living room has sprigged wallpaper over white boards, the kitchen and the hall have the same boards, an old photograph of a mare and foal hangs in two rooms, woven rag rugs lie in the living room, kitchen and bedrooms, and your bed has a patchwork quilt.
  - Its doors are paneled with three small panes at the top, crown molding runs around every room, and the ground floor windows stop below the ceiling (B2367).
  - Daylight in its rooms fades away from the windows, and corners and the floor under the furniture lie in soft shade; the farmhouses are the same.
  - The house stands on a fieldstone foundation under a roof of full-size wood shingles.
  - Grass and wildflowers grow right up to its walls, porch and steps.
  - Soft shade lies on the floor under every piece of furniture.
  - The house doors swing away from you, and an open door is solid, so nobody walks through it (B1970).
  - The kitchen table stands lengthwise in the middle of the kitchen, clear of the side door and the hall door, with room to walk around it (B1970).
  - An open house door keeps you far enough off that a backpack never goes into it (B1970).
  - Jumping beside a wall, your knee and arms pull in instead of going into the wall (B1972).
  - The mudroom has two pairs of leather boots on the shelf under its bench, and tall green rubber boots beside it.
  - The mudroom has its own door to the outside on the west end of the house, with a stoop, steps and a lantern (B1929).
  - Its board ceiling sits a hand's width and more above the door and windows, with wall above each one, and its two beams run across the room clear of them (B2002).
  - Its ceiling is painted boards with three beams, and the doorway into it is trimmed in wood on both sides and no longer flickers (B1927, B1928).
  - The oil lamp on the table has a milk-glass chimney (B1927).
  - Furnished and lived in, with room to move easily through its doors and halls.
  - A checked cloth covers the kitchen table and hangs in folds all around, with a tea set and a wooden bowl of apples on it (B2151).
  - Linen curtains hang open on iron rods at the windows, and old iron coat hooks line the boards by the front door and in the mudroom (B2151).
  - The living room has a brown leather sofa, a wall clock you can read, a horse figurine and candles on the mantel, books on the shelves and a painting of a horse by the barn (B2151).
  - Its walls are clean painted plaster, and by day the light from the windows reaches the walls and ceiling in every room, in the neighbors' farmhouses too (B2151).
- **Day clock:** a game day lasts 48 real minutes, with the sun moving across the sky.
  - The clock stands still while any menu is open, from the three-dot list and the map to a shop or the Pets page, and your horses get no hungrier or thirstier meanwhile (B1761, B1762, B1835).
  - From 6 PM on, sleep in your bed to skip to morning.
  - From 9 PM on, a **Sleep** button shows anywhere on your ranch, on foot, riding or driving, so there is no walk back to the bedroom.
    - You wake beside your bed, and the horse, car or truck you had with you is put away for the night.
  - At midnight, if you are still up, the screen fades and you wake beside your bed at 6 AM (a horse you were riding goes home).
  - The car and the truck go home overnight too, even if you were driving one at midnight (the truck stays out while a horse is in its trailer).
  - After waking, "Out to porch" takes you straight to the front porch.
  - Daylight follows the season: summer stays bright through the afternoon, with sunset until 9 PM and full dark at 11 PM, and winter days are shorter.
  - Morning birds, a dawn rooster, and owls and crickets at night follow the clock.
- **Seasons:** four seasons of 12 game days each, so a game year is 48 days, starting on spring, day 1.
  - The clock shows the season and its day, and the year from the second year on.
  - Championship Grand Finals still come every three game weeks.
  - The grass, wildflowers and broadleaf trees change color (fresh green spring, sun-dried green summer, gold and rust fall with fallen leaves lying in the grass, snow-covered winter: snow on the ground with dry straw showing through, out across the farm fields too, grass clumps sunk low in the drifts, in the same white as the snow around them with only dry tips showing, snow on the roofs, dirt paths with soft-edged patches of old, crusty snow and grass that thins out raggedly toward them, and a few dark brown leaves left on the trees, with only a light dusting of snow, so far trees never look like white blossom),
  - and the sky and fog shift with them (in winter the snow brightens the light, so snowfields and shaded slopes read white in low winter sun).
  - The sky is blue on the sun's side too: the wide white glare that filled a quarter of it is rolled off around the sun, and the sun and the clouds keep their light.
  - Country lanes and paths are a darker, firmer dirt instead of pale sand.
  - Winter's extra light is set for ground that takes the sky's fill light, so snow reads bright white without washing out.
  - The old snow lying in patches on the ranch's dirt paths stays white beside the trodden tan dirt.
  - Those patches are thin, ragged-edged slush that fades into the dirt, never smooth white blobs.
  - Light snow falls on about two winter days in three, and in fall a few leaves drift down around you.
  - In winter snow lies in uneven caps on fence rails, gates, posts and hitching rails.
  - The flowering bushes by the porch turn gold in fall, stand bare in winter and flower again in spring.
  - The flakes are 2 to 4 cm across, white against the trees and barns and smaller the farther off they fall.
  - Leaves, snow and rain never fall indoors, in any building (B1949).
  - Falling leaves drift down only beyond you, never right in front of the camera (B2009).
  - On summer evenings, and late in spring, fireflies blink low over the grass from sunset to near midnight, on dry nights and never indoors.
  - On most cold mornings late in fall, white frost lies on the grass and the ground at dawn and melts off by mid-morning.
  - About one spring day in three brings rain showers that come and go through the day, and while rain or snow falls the sky is one gray sheet of cloud, the sun is soft and the distance gray.
  - Nothing falls indoors or under a roof.
  - In winter, and on early mornings late in fall, your breath and the breath of the horses near you puffs out in soft white clouds you can see against the snow.
  - The breath is a faint pale veil with a blue-gray underside, and it leaves a horse's nostril as a thin jet before it spreads into the cloud.
  - A horse at a canter or gallop blows a cloud with every stride, bigger when it works hard, streaming back past its head, and it keeps breathing fast for a while after you pull up.
  - Each breath widens from the nose into a soft cone of vapor that thins as it drifts, never a thin feather or a string of beads.
  - The cloud is torn into billows that rise slowly, as vapor is.
  - Every broadleaf tree in the world is green in spring and summer, and the trees that once stood orange all year turn gold with the rest in fall.
  - Fall woods run from scarlet over rust to gold, with some trees still green.
  - Leaves in full sun keep a natural green, gold or rust instead of glowing.
  - The solid middle of a tree's crown turns brown under fall leaves and gray-brown behind winter's thin ones, so no summer green shows through.
  - The rundown ranch's tall weeds turn tawny in fall and dormant tan in winter with the grass around them.
  - In spring some boughs of the broadleaf trees carry white and pale pink blossom, and about a third of the trees are in full blossom.
  - The blossom is real five-petal flowers in clusters on the twigs, among fine young leaves.
  - The grass near you is the same natural green as the fields behind it in spring and summer.
  - In fall the woods are a mix of scarlet, gold and still-green trees rather than one color.
  - The gold trees carry real leaves in gold, amber and copper in both graphics styles.
  - Single fallen leaves of oak, maple and beech lie on the fall ground: layers deep on the forest floor, and a few blown across the straw-colored meadows.
  - Far trees on the horizon change with the seasons too.
  - In winter, footprints and hoof prints show in the snow, in both looks.
  - Horses stand in the snow instead of on top of it: each hoof has broken through into a shaded hole, with the snow it pushed out lying around it in an uneven collar.
  - That pushed-up snow is low, white and grainy like the snow around it, pale blue on its shaded side.
  - The tundra keeps its snow all year.
- **Kitchen garden:** six raised beds in the picket-fenced yard.
  - Buy seeds or half-grown starter plants at the garden center, plant, and water once a day.
  - Take the watering can that stands by the beds, and fill it at the hand pump beside them, at the barn's pump or at any of the ranch's water troughs.
  - At a bed with an empty can, the button fills it right there.
  - 61 kinds grow in it: 29 vegetables, 6 berries and melons, 11 herbs, 13 flowers, and oats and alfalfa for the horses.
  - Every kind has its own plants in the beds, with the tomatoes, pumpkins or blooms showing when it is ready to pick.
  - Vines, bushes and flowers grow in thick with leaves down to the soil, and every bloom is bright in the sun.
  - The beds are filled with brown, crumbly soil, and the vegetables hang clear of it.
  - Sweet corn stands on slim, jointed stalks with its ears in their husks, and sunflowers carry leaves from the soil to the bloom.
  - Each takes its own time, from two watered days for radishes to six for watermelons.
  - An empty bed's Plant button opens a page of picture cards with the seeds and starters in your bag.
  - Harvests go in your bag: sell them, set them out at the farm stand, eat many of them for some breath back, or feed the ones that are safe for horses to a horse.
  - Beside Frank, one Sell harvest button sells every garden crop you carry.
  - Extras: a rake, nutrients, and fast-grow and big-grow elixirs for faster or bigger crops.
- **Push reel mower** (10 coins at Mark's): mow tall grass and wildflowers to lawn for a little XP and bundles of cut grass.
  - With a mower in your bag, **Mow** and **Stop mowing** are on the three-dot list while you are on foot at your own ranch, and Mow shows only while you stand on grass (B1837).
  - Mowed ground grows back after three game days.
- **Wash rack** behind the barn for washing a horse.
- **Farm stand** by the ranch gate (from level 3): put things from your bag on it and open it.
  - Its FARM STAND board is painted in clear light letters on a dark board, and nothing runs through it: the roof and its rafters rise to the taller front posts and shed water to the back.
  - Its button says "Cash box: 10" under "Farm stand" when coins wait in the cash box, short enough to fit the button.
  - The stand shows what you put out: up to five kinds lie on its table, the ones you have most of first, whether crops, stones, crystals or finds (B1930).
  - A kind you have plenty of lies in a small heap, and the last one of a kind lies alone.
  - It is self-serve, pay as you go, so it keeps no hours: day and night customers buy at 1.5 times the shop price and the coins wait in the cash box.
  - An OPEN / CLOSED chalkboard shows its state.
- **Horses with live faces:** they blink, turn an ear back to the rider or out to a sound, prick both ears when you walk up, and lay them back at a flat gallop.
  - They breathe, quietly at rest and hard with wide nostrils after a gallop.
  - Standing or walking, they swish their tails at flies.
  - After hard work their coats darken and shine with sweat until they dry or are washed.
  - After a swim, belly-deep wading or a wash their coats, manes and tails go darker and glossier still, the mane and tail swing heavier, and they dry over three to five minutes (quicker in summer, slower in winter).
  - Once out of the water and standing, a soaked horse shakes itself off once, the twist starting at the head and running down the neck, ears back and mane flying.
  - At a trot or faster on dry dirt, sand or a path, their hooves kick up little puffs of dust.
  - On the same dry ground, at a walk too, each hoof leaves a faint pressed print turned the way the horse was heading, which fades away over a minute or so (none in snow or water).
  - Their manes and forelocks bounce with each step and swing out in turns.
  - Manes and tails take the light as soft hair, not as a mass of bright-edged strands, and coats have a soft sheen rather than a polished shine.
  - The mane and tail fall in locks with darker gaps between them, and a soft band of light runs across the strands.
  - Breeds with a short, pulled mane (Quarter Horse, Thoroughbred, Akhal-Teke, Hanoverian, Dutch Warmblood, Standardbred) have whole locks cut short all the way to the ears, and the mane runs out at the withers.
  - Long manes end in front of the saddle, so its horn and pommel stay clear.
  - The ends of the mane lie on the neck on every breed, slim or heavy, and no lock folds up or sinks into the coat.
  - At night a white coat takes both the moonlight and the night's fill light as a cool pale gray, not a glowing lavender.
  - Standing loose, a horse now and then lifts its head to look at something and paws the ground.
  - A horse left standing for a while rests a hind leg, tipping that hoof onto its toe with the hip dropped, and every half minute or so shifts its weight to rest the other one.
  - Each horseshoe stays on its hoof, at rest and while ridden (B1862).
- **Two barn cats** that get up now and then, walk along the aisle to another spot (moving off and stopping gently, turning on a curve with the head leading), stand and look about, then lower themselves into a sit with the tail curled around, and wash when you are not looking.
  - (Checked in stills: "cats are good".)

- **Bushes you can walk through:** the leaves part around you and spring back with a rustle (B1926).
  - Bushes are chest high, uneven clumps with a few shoots standing out, made of small sprays of leaves on twigs.
  - Walking through one slows you a little, and a horse pushes a wider gap.
  - Leaves between you and the camera move aside, so you are never buried in them.
- You wake at 6 AM after a night's sleep (B1932).

### Horses
- **33 breeds**, all rideable with their own gaits and tack.
  - Six are common: Akhal-Teke, Arabian, Thoroughbred, Quarter Horse, Morgan and Paint.
  - Twenty-seven are rare: American Saddlebred (with the rack in place of the trot),
  - Friesian, Clydesdale, Appaloosa, Mustang, Shetland pony, Andalusian, Haflinger, Gypsy Vanner, Percheron, Knabstrupper, Shire, Belgian Draft, Suffolk Punch, Fjord, Icelandic, Tennessee Walking Horse, Missouri Fox Trotter, Hanoverian, Dutch Warmblood, Lipizzaner, Paso Fino, Connemara, Welsh pony, Falabella, Rocky Mountain Horse and Standardbred.
  - They live in the wild herds as well as at the sellers.
  - Every breed, Nana's starter horse included, is reshaped from the same rigged horse with a full mane, each with its own height, build, neck and tail carriage.
  - Every breed carries its neck and head higher, like the Saddlebred, with a rounded barrel and chest, and manes and tails are fine strands that hang naturally, so flaxen and light manes keep their color.
  - Draft and pony breeds (Clydesdale, Shire, Belgian Draft, Gypsy Vanner, Friesian, Shetland) have feathering: fine strands at the back of the leg that stop above the hoof.
  - The feathering falls in soft locks from the cannon over the fetlock, in the color of the leg it grows from, and leaves the hoof clear.
  - Seen from behind, the hips of a broad breed run smoothly into broad thighs.
  - Black legs, manes and tails are a soft black that still shows the shape of the leg and the locks of hair.
  - The pony breeds have their own stocky build: the Shetland is short-legged, round-bellied and broad, heavier through the barrel than any riding breed, with a short, thick neck, a head in proportion and a full mane;
  - the Icelandic and Fjord are shorter-legged and deeper than the riding horses;
  - the Falabella is a true miniature, a small horse in true proportion, on a deep, round little body and short legs;
  - and the Welsh pony is compact and round-barreled on short legs, with a high, arched neck.
  - The draft breeds are massive: the Clydesdale, Shire and Percheron are deep and broad with thick necks and heavy legs, and the Belgian Draft and Suffolk Punch are rounder still on shorter legs.
  - The Quarter Horse is stocky and muscular with a lower neck.
  - Among the sport and gaited breeds, the Hanoverian is tall and powerful with a long, arched neck, the Dutch Warmblood tall and leggy with an upright neck, the Standardbred plainer, with a level neck and a larger head, the Tennessee Walking Horse tall with a very high head and a lifted tail, and the Missouri Fox Trotter compact and sturdy.
  - The Friesian carries a thick, high-arched neck, the Morgan is compact with a slim, upright, gently arched neck, the Thoroughbred is lean and long-legged with a long, level neck, the Gypsy Vanner is a broad, short-legged cob, the Haflinger and Connemara are sturdy and deep, the Paso Fino is small and proud, and the Mustang is tough and plain-headed with a level neck.
  - The Appaloosa is stocky with a low neck, the Knabstrupper taller with an arched neck, and the Rocky Mountain Horse small and deep with a long flaxen mane.
  - Manes and tails differ by breed too: long and full on the Friesian, Gypsy Vanner, Andalusian, Lipizzaner, Icelandic and Haflinger, neat and short on the Thoroughbred, Quarter Horse and warmbloods, thin on the Appaloosa, Knabstrupper and Akhal-Teke, and short tails on the draft breeds.
  - Some breeds wear their own cut: the Fjord an upright, close-cropped brush mane, the Thoroughbred, Quarter Horse, Standardbred, Akhal-Teke and warmbloods a pulled, neat mane, the Hanoverian, Dutch Warmblood and Knabstrupper a tail cut square above the hocks, and the Appaloosa and Akhal-Teke a thin, sparse tail.
  - Grays, chestnuts, blacks and palominos differ by breed too: a flea-bitten gray Arabian, an iron-gray Connemara, a dapple-gray Welsh pony, a steel-gray Icelandic, a slate grulla Mustang, a liver chestnut Hanoverian, a dark chestnut Paso Fino, a flaxen chestnut Falabella, a jet black Friesian, a smoky black Mustang, a golden Haflinger, a golden palomino Quarter Horse beside a pale palomino Welsh pony, and dapple grays from the near-white Andalusian to the dark steel Percheron.
  - Blacks run from the blue-black Percheron and raven Arabian to a brown-black Thoroughbred, and the Quarter Horse comes in red dun and the Icelandic in yellow dun.
  - Bays and buckskins vary as well: a blood bay Morgan, a light bay Quarter Horse, a dark bay Thoroughbred, a dappled bay Andalusian, a wild bay Mustang, and golden, sooty and pale buckskins.
  - Coats are even across the neck, barrel and legs, with no thin lines or patches of shade where the pattern of the original pinto coat used to end.
  - Dapple gray Quarter Horses, Thoroughbreds, Percherons, Andalusians, Shetland and Welsh ponies and others have small, soft, uneven dapples, strongest on the barrel and hindquarters, with darker legs.
  - The Morgan's blood bay is a warm red-brown, and the palomino Paso Fino is a soft gold with soft, faint dapples.
  - The Suffolk Punch's light chestnut is a clear copper, a shade lighter than its chestnut, with a flaxen mane.
  - More breeds wear their own shade: a deep golden bay and a pale cream buckskin Akhal-Teke with a sheen, a red buckskin Morgan, a dappled buckskin Missouri Fox Trotter, a bay Knabstrupper with white snowflake spots, a very dark bay Shetland pony with a mealy muzzle, and a bay dun Connemara.
  - Grays differ too: a mid-gray Shire with big soft dapples and dark legs, a dark steel-gray Hanoverian and a pale silver Akhal-Teke with faint dapples, plus a dusky dun Mustang.
  - Buckskin and palomino Mustangs carry a smooth wash of soot along the back, a black Shetland pony is a little sun-faded along the top, and a black Percheron shows only a hint of dapples.
  - Light bay and red dun Quarter Horses and the Suffolk, Standardbred and Tennessee Walking Horse chestnuts are warm red-browns with no pink in them, and the gray Hanoverian, Percheron and Thoroughbred are true grays.
  - The light riding breeds differ in outline too: the Arabian has a small, fine head and carries its tail high, the Akhal-Teke is tall and leggy with a long, upright neck, and the Andalusian and Lipizzaner are compact and deep-bodied on sturdy legs, with thick, crested necks held high and arched at the poll.
- **Coats:** every breed comes in more than one color, from the real colors of its breed among the nine classic coats: chestnut, bay, dapple gray, black, dun, buckskin, palomino, appaloosa (leopard spots) and pinto, all from photo-based textures, 142 coats across the 33 breeds.
  - So a Mustang can be grulla, dun, bay, buckskin, chestnut, black, pinto or palomino, a Welsh pony palomino and a Falabella spotted, and the Paint in three pintos, as in real life (B770).
  - No breed has only one color: a Friesian can be black, dark bay or chestnut, a Belgian Draft sorrel, chestnut, bay or black, a Suffolk Punch three shades of chestnut, a Fjord dun, red dun or grulla, a Lipizzaner white, dapple gray, bay or black, and a Rocky Mountain Horse five shades of brown (chocolate, dark chocolate, light chocolate, brown and dark brown) (B1136).
  - The three mer-horses are the exception: each keeps its own sea color.
  - Pintos each have their own pattern, in four real kinds: tobiano (white crossing the back, white legs: Mustang, Shetland, Falabella),
  - overo (white along the lower sides that never crosses the back: the Paint's dark pinto),
  - sabino (high white legs, a white belly that climbs into the flanks with ragged, speckled edges, and a wide blaze: Saddlebred, Tennessee Walker) and splashed white (as if dipped in white from below, with a wide blaze: Icelandic).
  - No pinto wears the same patches as the Paint anymore (B771).
  - White patches have smooth, wavy, slightly hairy edges, and the blanket Appaloosas carry round spots on a white blanket with frosted edges.
  - Bays are a warm brown with black mane, tail and lower legs, as real bays have, buckskins a deeper tan body with black points, palominos a gold body with a white mane, and duns and grullas a muted body with a dark stripe down the back and darker legs, so they never look alike.
  - Breeds that share a color still differ: a light sorrel Belgian Draft, a golden Haflinger, a deep chestnut Suffolk Punch, a chocolate Rocky Mountain Horse, a dark bay Dutch Warmblood, a brown Standardbred, a burnished gold Akhal-Teke, a silver dapple Icelandic and a white Lipizzaner.
  - The sellers offer every coat a breed has.
- **Mer-horse looks:** mer-horses have a glossy blue-green sea skin, darker along the back and pale underneath, with fine scales, a long, flowing sea-green or blue mane, and a flat, whale-style fluke that spreads wide to either side, grows from a thick, fish-scaled tail stalk and trails out behind them;
  - it beats slowly up and down while they stand and faster as they walk or swim.
  - Their manes drift and ripple in the sea current.
  - Their horn is ivory with a deep spiral groove, and their fluke is broad, wider than the horse.
  - The horn stands up from the forehead, tipped a little forward, however the mer-horse carries its head.
  - The fluke grows out of the croup in the color of the skin and turns into its fin color toward the blades, which glow softly.
  - Its fan arches down behind the horse, so its rays and two lobes show from behind and from the side.
  - Its blades are a pleated fan of fin rays with thin, see-through skin between them, in two lobes with a scalloped edge, and they arch over so the whole fan shows from behind.
  - The horn and fins glow softly in the dark water.
  - A mer-horse never stands or walks: it swims a little above the sea floor, rising and sinking gently with its strokes.
  - At rest its legs hang half folded and paddle slowly, and at a fast pace it tucks its forelegs, trails its hind legs and glides on its fluke.
- **Realistic coats** for each breed, and random but realistic coats on wild horses.
- **Name** any horse, including your starting ones.
- Every horse is a **mare, stallion or gelding**, shown beside its name.
- **Horse talents and stats:** each horse has speed, jumping, turning, obedience, calmness and dressage, shown as bars.
  - Dressage counts in the dressage test beside obedience and grows with dressage work; every Saddlebred starts well ahead in it, Juan's studs show it on their cards, and a foal takes it from both parents.
  - Galloping builds speed and clean jumps build jumping; training raises the rest, which change how sharply a horse turns and how long it lasts.
- **Paid training:** ride a horse to a trainer and buy a lesson, once a day per horse for each kind.
  - June at the training farm north-east of town teaches jumping and dressage (obedience, with a little calmness); Walt and Nell at the two small training tracks east of the ranch run speed sessions.
  - The rails around the tracks and rings run with the slope of the ground and meet on their posts.
  - Both tracks and the training farm's rings are harrowed dirt with hoof prints, and each track has an open gate, striped marker poles and a bench to sit on.
  - The jump ring's rails meet on their corner posts, with an open gate at its way in.
  - Trainers work from 7 AM to 7 PM, a lesson takes one game hour, and none starts too late to finish before midnight.
  - A lesson costs 60 coins x rarity x (1.5 - the stat), so common horses and weak stats cost more (about 95 coins for a common horse at 30) and rare horses and strong stats cost less (about 40 for a rare horse at 60).
  - Each lesson adds a little less than the one before, up to 100.
  - The three-dot menu has a Training page with every horse's five bars, who trains each, today's price and its training level (Green, Started, Schooled, Finished, Champion).
  - It lists exactly the horses on the Horses page, wild-caught ones too, and none you have sold; so do the Grand Theater's liberty act and the pony ride job (B1855).
  - Trained horses sell for more.
- **Breeding and foals** at Juan's Breeding Barn (level 2 and up): pick one of your mares by her portrait, then breed her to one of **Juan's studs** (they stand in his barn's stalls) or to **your own stallions**.
  - The foal is born after 4 game days in the mare's own stall, by daylight.
  - You are told two game hours before, so you can go to the stall and watch.
  - The mare lies down in the straw, the newborn is there behind her on the straw, and it finds its feet on the third try and goes to nurse.
  - A lying horse of any breed rests its folded legs and its belly in the straw, which is darker where its body and legs keep the light off it.
  - Horses and foals standing in a stall have soft shade under their hooves where they meet the straw.
  - Out on the grass and the lanes, the ground right under a horse's body is shaded too, so it stands in the lawn and not on top of it (B2391).
  - Out of doors too, every horse and person near you stands in soft shade, under each hoof and shoe and under a horse's belly, so nobody looks as if they hang over the grass.
  - If you sleep through it, the foal is standing beside its mother in the morning.
  - Foals look like both parents: the coat follows real coat genes (two chestnuts always have a chestnut foal), and size, barrel, neck and legs fall between the two breeds.
  - No two foals look the same, even from the same two parents: each has its own white on the face and on each leg, its own shade of coat and mane, its own pinto patches or Appaloosa spots, and its own build.
  - How much white a foal has follows its parents.
  - It stays a foal for 2 game days, with long legs and a big head, beside its mother.
  - A foal stands with all four hooves on the ground, its front legs as long as its hind legs need them to be.
  - A newborn's tail is a short brush that grows out as the foal does.
  - A young foal of any breed has soft, short tufts standing up along its neck instead of a grown horse's mane, and its breed's own mane comes in when it is nearly grown.
  - A newborn is narrow through the chest, short in the muzzle and neck, and has a soft matte coat without a grown horse's sheen; all of it grows out with the foal.
  - Its body is its own shape, not a small grown horse: legs nearly as long as its mother's, a short back, a tucked-up belly, a thin neck, slim legs on small hooves and a domed forehead.
  - The mare and her newborn lie as horses do, over on one hip, with their front knees bent and every hoof tucked in beside them.
  - The straw is pushed up around their bodies, with loose straws across it, and sinks back when they get up.
  - Every stall in the barn and both wings is bedded with loose straw, banked up along the walls and trodden thin at the gate.
  - At 4 game days old a colt is a stallion and a filly is a mare (B1894).
  - It wears no tack until it is grown.
  - In those days it needs extra care on its own care button: milk about twice a day, a daily check and fresh straw.
  - A well-kept foal grows up a little more talented.
  - Then it is grown, can be ridden, and moves to a free stall, or lives out in the pasture until one is free.
  - Its talents mix its parents', with a little luck either way.
- **Family records**: press Family beside a horse in the Horses list to see its mother, father, grandparents and every foal it has had.
  - The record stays when a horse is sold, and a relative's name opens that horse's own page.
  - A horse you bought, tamed or started with begins its own line, because its parents aren't known.
- **Wild herds** of 5 to 10 horses roam open ground a short ride from the ranch, kept together by a lead mare (never in town or near buildings).
  - A herd of eight lives out on Wild Horse Flats and drifts across it; it is put down only once its land has loaded, so it costs no memory while you are far away.
  - Stroke one about ten times and it trusts you; feeding it gets you there sooner: hay or grain from your arms or your bag (the hay flakes and grain scoops you pack at the barn), and a treat most of all.
  - Wild horses amble with slow, even steps, trot when they hurry after the herd, and step around what is in their way (B1848).
  - When you are within about 50 feet of a wild horse, a bar at the top of the screen shows how far its bond with you has grown (B1820).
  - Then ride it home and it stays.
- **Buying horses:** Rosa's Horse Sales in town is a white shed-row sale barn with a green roof; her horses stand in its five stalls and in a show pen behind the shop, each with a card (breed, coat, kind, price), and her shop screen shows a portrait of each one.
  - A colt you buy or catch grows into a stallion, and a filly into a mare, 4 game days after it becomes yours; the Horses list counts the days, and colts and fillies you already had count from the day you got them (B1894).
  - The porch roof over the stalls is high enough to ride under, at Rosa's and at Juan's (B1883).
  - Her stock changes every three game days: a quiet beginner horse for 200 coins, one horse of each common breed and only now and then a rare one, and she shows only the horses your level may buy.
  - Horses are affordable: almost every breed costs under 1,000 coins, from about 220 for a Mustang and 400 for a Quarter Horse to about 660 for a Thoroughbred, and only the Hanoverian, Dutch Warmblood and Lipizzaner cost a little more (about 1,000 to 1,150).
  - Horses on show in the sale pens keep their breed's true build, and each horse's picture card frames the whole horse, from a Falabella to a Shire.
  - The farther a seller is from town, the more of its horses are rare: the City Horse Market sells sixteen horses at a time, almost all rare breeds, and they stand in its barns' stalls, its paddocks, its sale ring, its arena and its round pen, each with a card (breed, coat, price, stats) when you walk up;
  - you buy them at the market office inside the gate.
  - The horses on show are solid, so you walk around them and not through them.
  - They come out one at a time as you arrive, and the watchers in the sale hall stands appear only once you are near the hall, so the market no longer stutters or holds the game up on a phone.
  - Now and then a homestead where you can stay the night has one or two horses for sale.
  - Horses for sale always stand level and square, wherever the horse they were copied from happened to be grazing.
  - A new horse goes to the lowest free stall.
  - Horses for sale stand bare, with no saddle or bridle; each card shows the horse's speed, jump, turn, obedience, calm and dressage, and the horse comes with those stats; Rosa's pen and Juan's stud barn show only horses your level allows (B494).
- **Your horses list:** "Horses" on the three-dot list shows every horse you own with a small picture of it as it looks now, its name, breed, stats, where it is now, the day it became yours, what you paid and what it could be sold for.
  - A mare in foal says so under her name, with how far along she is and the days to go, and her family page says it too (B1796).
  - A pregnant mare can't be sold: the list says so where her Sell button would be (B1817).
  - Rename beside a horse gives it a new name, wherever it is.
  - When a wild horse comes to trust you, a box asks what you will name it.
  - The horse stats panel has a Name button beside Hide.
  - Each horse has a Sell button; better stats and more training mean a better price.
  - A horse you tamed from the wild sells for more when it is of a rare breed: a rare wild horse always fetches more than a common one.
  - Your first horse can be sold too, but you always keep at least one horse (B494).
  - A horse you sold can turn up again, though it is rare: about 3 times in 100, a seller's new stock (Rosa, the City Horse Market or a homestead) includes one you sold at least 9 game days ago.
  - It stands there under the name you gave it, with the same breed, coat and stats, and you can buy it back.
  - Rarer still, a traveler on the road may be riding it, about 2 times in 100 when their horse is of its breed and coat, and tells you its name when you talk.
- **Call your horse** from anywhere outdoors with a whistle: tap Call beside it in the Horses list, which also says how far away each horse is.
  - It comes at the pace the distance needs and stands beside you ready to ride; a horse far away, in a stall or blocked comes around out of sight behind you first.
  - The horse you last rode comes with you when you travel by the map.
- **Your horse waits for you:** get off and it stands where you left it until you call it, lead it or ride it again.
  - Standing horses carry their heads straight.
  - **Stable all** on the three-dot list sends every horse you own to its stall.
  - Stable all and Turn out all are on the list only while you are at your own ranch (B1837).
  - A horse you let out stays out: it never walks back into the barn on its own, for water or for the night, until you bring it in or go to bed.
  - A horse you bring out of its stall waits a moment on the aisle for you, then walks out to the pasture.
  - **Turn out all** on the same list sends every horse at home out to the pasture, and beside a horse in its stall a **To pasture** button walks it out of the stall, out of the barn and into the pasture.
  - They leave the barn one after another, those nearest the door first, and trot off onto the grass (B1847).
  - Horses turned out in the pasture wear no tack, and it is back on the moment you ride or lead one (B1850).
- **Loading card:** the game never shows a plain black screen while it is busy (B1981).
  - A saddle-brown card names the game, says what is happening and the step it is on, and shows a progress bar.
  - It shows when the game starts ("Loading your ranch and the world..."), when a profile's ranch loads ("Riding out to" and the ranch's name) and for the whole of a map trip ("Traveling to Wild Oaks...").
  - After a trip it stays until the new place runs smoothly, so the first thing you see is the finished place.
  - Going to bed says "Sleeping until morning..." while the screen is dark.
  - A map trip loads only the buildings within about 150 m of where you arrive before it lands you, and the rest come in behind you, so a trip into the city no longer stops for 10 seconds or more (B2004).
  - A map trip never lands you on top of someone: the spot it picks keeps 2.5 m from every person, horse and pet standing there (B2030).
- **Heavy-duty truck and two-horse trailer** (Mark's, 1,800 coins, level 4): load two horses at the ramp and drive the rig yourself, or use "Drive to..." as a shortcut to any place you have found.
  - The trailer has rounded tread-plate fenders, a tread-plate stone guard on the nose, a rub rail and reflectors, cam-bar latches and barred windows on the rear doors, a cleated rubber ramp, and padded stalls with butt bars behind it.
  - The truck is a heavy-duty pickup: longer, wider and taller than the pickups in town, on bigger tires, with dual rear wheels under flared fenders, a grille guard, tow mirrors, cab lights and a rack behind the cab (B1979).
  - A truck and trailer you already own become the heavy-duty one at no cost (B1979).
  - It costs 1,800 coins (B1980).
  - The six trailers parked at the City Horse Market each stand hitched to a heavy-duty pickup (B1979).
  - Not every hauling truck has dual rear wheels: three of the market's six, one of the two in traffic and about half of those on the country roads have single rear wheels and no fender flares (B1979).
  - Two of the pickups in the city's traffic are heavy-duty ones hauling a horse trailer, which swings in behind the truck through every turn; the cars behind keep off the trailer (B1979).
  - By day a heavy-duty pickup hauling a horse trailer drives the country roads now and then, on the right-hand side, and slows and waits behind you, your horses and the travelers on horseback (B1979).
  - "Drive to..." lists every place you have found, nearest first, as full-size buttons you scroll with a finger (B1550).
  - It parks at far places and on the city's paving too, and you step out facing the place.
  - Left away from the ranch overnight, the truck and trailer (and the family car) are back at the ranch in the morning.
  - Driving plays an engine and road sound that rises with speed, and the truck stops at trees instead of driving through them.
- **Mer-horses:** three mer-horses (sea-green, silver-blue and pearl, with a pearly spiral horn, a mermaid fluke for a tail and four horse legs) live only in the hidden sea city.
  The pearl one is near white all over, with a soft gray sheen along its back.
  - They refuse hay and land treats.
  - Three more stand for sale in the stalls of the Kelp Stables, one of each color: sea-green for 2,000 coins, silver-blue for 2,250 and pearl for 2,500.
  - A card over each of the three shows its price and its stats: speed, jump, turn, obedience, calm and dressage, the same ones it keeps once you buy it.
  - They wait just above the sea floor whichever way you arrive, by the cave passage, by map travel or by swimming.
  - To tame a wild one, grow its bond first: ten mer treats (six for 30 coins at the Kelp Stables) fill it, while strokes and kelp from the kelp beds only make a start.
  - The bond is saved, so you can come back and carry on, and once it is full the mer-horse lets you ride.
  - A mer-horse you tamed or bought is yours for good and is in your Horses list with its stats, where you can rename it.
  - It lives in the sea city, so it does not count as the one horse you must keep.
  - Send to stall puts a mer-horse of yours in a free stall of the Kelp Stables, never in your ranch barn.
  - You can sell it from the Horses list: one you bought sells for eight tenths of its price (1,600 to 2,000 coins), and one you tamed yourself for 1,500.
  - They are very fast swimmers: a mer-horse gallops through the sea city at about 38 mph, where any other horse keeps to a trot under water.

- **Named horses at every farm:** the stalls of the farms around the world hold horses with names, of random breeds, coats, sexes and ages (B1917).
  - Each stall has a name plate.
- **Negotiate at farms:** a Negotiate button by a farm's stalls lets you try to buy one of their horses or sell them one of yours (B1918).
  - You type your price, and the farmer accepts it, counters with their own, or turns it down, going by what the horse is worth.
  - You can go back and forth a few times before the farmer has had enough for the day.

### Riding
- **Controls:** one finger moves you (and steers while riding); two fingers move the camera.
  - No on-screen stick.
  - Riding shows only faster, slower, jump, get off and dressage (with its moves beside them), plus Menu, Bag and the three dots; every button uses one text size.
- **Gaits** with planted hooves: walk, trot, posting trot in an English saddle (the rider rises on every other beat; in a Western saddle or bareback she sits the jog), canter and gallop, built for each horse, and **sprint** as the step above the gallop.
  - Sprint drains an energy bar that refills when you ease off; a hungry or thirsty horse can walk, trot, canter and gallop but can't sprint until it is fed and watered (in a race lap or barrel round it can, for a shorter burst).
  - **(Riding checked on device: "riding works"; rider fit: "legs and rider are better now".)**
  - The rider rides with a little bend in the knee, the heel under the hip, and looks level between the ears.
- **Speed arrows:** an up arrow and a down arrow step the horse up or down a gait; the keyboard arrow keys do the same.
- **Pivot:** the horse turns in place on its hindquarters, its front end stepping around.
  - At a halt, drag straight to the side.
  - At a walk, drag all the way to the side and hold: the walk shortens and the horse pivots, and walks on when you ease off.
  - Less drag at a walk rides an ordinary curve.
  - The pivot stops before its shoulder meets a fence, a wall or another horse.
  - The gait name (Halt, Walk, Trot and so on) is written on a dark plate right above Jump and the arrows, clear of every button and of the coins, gems, level and date (B1554).
  - Each gait rolls into the next on the feet the horse is already standing on, and a hoof that bears weight stays where it landed instead of skating.
  - Turned at a halt, the horse steps around instead of sliding, and its head looks into each turn.
  - Slower from a halt makes the horse rein back as a real horse does: slow, short steps backward in diagonal pairs, a little over half a meter a second.
- **Camera that stays where you put it:** the angle you set with two fingers holds while you ride and drive.
  - It moves by itself only when a wall, a building or a hill really hides you, never for a post, a rail, an awning or leaves.
  - Then it first comes in closer along the same line, and only right up against a wall does it make the smallest turn that shows you again, slowly, and comes back once the way is clear.
  - With the camera right beside a wall you see the wall, never through it to the street or the next room.
  - Riding in at a door, it keeps your angle, and if a low doorway would hide you it dips a little beforehand instead of swinging around.
  - While your fingers are on the camera, or the horse stands and shifts about, the view doesn't turn with the horse.
  - While you ride, leaves, branches and trunks between the camera and you are not drawn, nor the leaves just past you, so you can see ahead in the woods.
  - Other horses and people walking past don't make it jump in onto your back.
  - In stalls, aisles, shops and small rooms the view widens a little so it is easy to see where to go, slowly and without zooming in and out at the door, and on an iPad the view is never narrower than 62 degrees across.
  - In the ranch house you turn more gently, walk a little slower and fit through every doorway, including the mudroom's.
  - It follows you through the explorable caves too.
- **Natural strides:** long, ground-covering walk and trot strides, one gait shown at a time so the hooves keep pace with the ground through gait changes, and a slight look into a real turn.
  - Turning at speed, the horse banks into the turn as a real one does, up to 20 degrees at a gallop, and stays upright at a walk.
  - Pulled up from speed, it sits back on its quarters as it slows, and it drops a little in front as it pushes off.
- **Horses on hills:** on a steep grade a horse slows down, uphill and down, and never goes faster than a canter downhill.
  - Its soles stand right on the ground at a halt, grazing and in every gait, neither sunk into it nor hanging over it.
  - Its hooves stay on the ground over crests and down tundra slopes, and each leg bends so its hoof stands on the ground under it, across a slope as well as up and down one.
  - The hind legs move as evenly at a walk and a trot as in the other gaits, under a rider and on the way to a stall (B1884, B1893).
  - Front and hind feet both touch the ground, standing, grazing and at every gait.
- **Getting on and off**: the rider stands at the horse's left side with a hand on its neck and one on the saddle, puts her left foot in the iron, stands up in it and swings over into the saddle, instead of appearing in it.
  - Getting off, she swings down the same way.
- **Half seat at the gallop**: at a flat gallop and over a jump the rider rises just clear of the saddle and folds forward from the hips, weight in the stirrups; at a canter she sits.
- **Canter seat**: at a canter the rider sits deep in the saddle and her hips swing with the horse's rocking back, the pelvis rolling about 6 degrees forward and back in each stride while her shoulders stay quiet and upright.
- **Hard halt**: pulled up to a halt from a canter or gallop, the horse sits down on its hocks with its hind legs planted under it and stops in about a second, then steps up square; the rider sits deep with her shoulders back.
- **Down in the saddle:** every rider, yours and the townsfolk's, sits in the dip of the saddle on every breed and stays there as the horse moves.
- **Feet in the stirrups, hands on the reins and a straight head**: the stirrup irons hang at the rider's reach on both saddles and her feet rest in them on every breed, her hands hold the reins just above the withers, thumbs on top and fingers closed, with elbows bent at her sides (the reins run from the bit along the neck into her fists and loop over the withers, slack at a halt and in light contact at speed, and her hands follow the nod of the horse's head;
  - she turns her head and shoulders to look into each turn),
  - and the horse carries its head straight (at a halt it stands quietly, head ahead, instead of swinging it far around to each side) at every gait, turning it only a little into turns.
  - Land you ride back to keeps its ground textures (no white ground).
  - The reins move with the rider at every gait and in every turn, and they are gone once you are off (B1859).
- **Clearer jumping:** the Jump button takes off almost at once; a clean jump clearly carries the horse over the top rail, and a knocked rail is thrown off and falls.
  - Starting any show puts you on its start spot.
- **Stall gates:** every stall gate in the old barn hangs and swings; the worn ones only look old until you mend and paint them.
- **Send a wild horse home:** once a wild horse trusts you fully, "Send to stall" puts it in a free stall in your barn without riding it home.
  - After you have ridden it, **Send home** on the three-dot list does the same from anywhere in the world, whether you are riding it, leading it or standing beside it (you get off first).
- **Calmer wild herds:** wild horses amble slowly, each at its own pace, and let you walk up on foot; only a horse ridden at speed sends them off.
- **Swimming in the sea city:** ridden under the sea, your horse swims off the sea bed in slow paddling strokes instead of walking; on foot you swim too, and Down and Up take you lower or higher.
  - You keep your height as you swim, over holes and past ledges, so a low spot never draws you in.
  - A swimmer lies low and fits under decks and fallen masts, slips over or under what blocks the way, and is set free if ever wedged.
  - At the Kelp Stables the merpeople leave you to the horses; anywhere else a visit is short, they stay beside your way instead of in front of you, and they move aside when you swim on.
  - On foot you swim fast under water: about 11 mph without gear and about 16 mph with the scuba set, arms back and legs kicking, and Down and Up are quick too.
- **Jumping** from a trot or faster: the Jump button acts on the touch and the horse leaves the ground within a fifth of a second.
  - A **timing bar** shows the takeoff window: press Jump in the green for a clean jump and its bonus; outside it, the top rail falls.
  - If you don't press, the horse squares itself to the fence and takes it by itself, without the bonus.
  - Asked from a walk, it picks up a canter first.
  - Out on the land your horse jumps what lies ahead too: a fallen log, a rock, a paddock fence or a hedge up to about 4 feet, when you press Jump about a stride and a half before it with room to land beyond.
- **Dressage in free play:** pressing Dressage while riding starts a passage, a slow, springy trot with each leg lifted high.
  - In passage the horse carries itself: the neck comes up and arches from the withers and the nose comes in toward the vertical, and the hind legs lift higher under the body.
  - It also gives piaffe (the same lifted trot in place), canter pirouettes left and right, and collected walk, trot and canter.
- **Into the stall:** inside the barn the Jump button becomes a stall button, and the horse walks itself in on a wide curve across the aisle, its forehand swinging around its hindquarters and its head leading the turn, and turns around inside to face the aisle.
  - "Leave stall" (riding) or "Bring out" (on foot) walks it back out.
  - On foot near the barn, "To stall" sends a horse of yours in.
- **Trail care:** ride past wildflowers and "Let horse graze" lets your horse eat them.
  - At home, "Pack feed and water" on the three-dot list fills your bag with up to 4 scoops of grain, 8 hay flakes and 6 water jugs (twice what it takes to fill a horse from empty), and "Feed and water" feeds and waters your horse from the bag in the middle of a long ride.
- **Tack per horse,** set in the tack room: saddle or bareback, and a running martingale that comes free with every saddle (on or off).
  - The martingale lies snug along the chest and belly, and its neck strap sits at the base of the neck.
  - Its neck strap, its two forks and their rings lie on the outside of the neck on every breed, and bend with it at every gait (B1865).
  - Its leather matches the bridle, black with English and brown with Western, and the reins run through its two rings.
  - **Western:** a saddle with a horn and wide fenders on a striped woven blanket, with a plain brown bridle.
  - The blanket is hand-woven wool: ribs you can see, yarns dyed a little unevenly, and edges that step by whole yarns.
  - **English:** a small, close-contact saddle with a shallow seat, knee rolls and metal irons on a quilted, piped saddle pad, with a black bridle, a flash noseband and front boots.
  - The English saddle is worn brown leather, a little darker and lighter where it is handled, with waxed stitching around the flaps, the skirts, the knee rolls and the seat.
  - Its seat sweeps up into a thin curved cantle, and two stuffed panels show under it with a gap along the horse's spine.
  - Saddles and bridles take the shape of the horse under them, so a wide Quarter Horse or draft horse no longer shows through the Western saddle's leg pieces.
  - The Western saddle's belly straps lie on the coat and move with it as the horse walks, turns or grazes.
  - The edge of the saddle pad stands just clear of the coat all the way around.
  - The English girth lies snug around the belly behind the elbows and stays under the saddle flaps at every gait.
  - Both sets fit every breed's own body, and your horse wears the one you pick in the creator while you are still picking.
- **Wading and swimming** in the sea, slower in deep water, with water steps and splashes.
  - Lakes, rivers, creeks and ponds are water too: you and your horse wade into them, slow down, and swim at the surface where they are deep, instead of walking across the top.
  - You walk or ride straight out over the sand; a bank that holds you sets you on top of it.
  - Stop in deep water and you float there: treading water at the top, hovering under it.
  - Off any beach the Dive button takes you under, and then Down and Up, the same buttons as in the sea city.
  - Over the sea city you can swim back down from any height, with or without scuba gear.
  - Where one breath takes you no deeper, the Down button stays and tells you why.
  - Without scuba gear one breath takes you about 20 feet down.
  - A thirsty horse standing in shallow water lowers its head and drinks.
- **Deep sea diving** with the scuba set (400 coins at Mark's Equipment): the Dive, Down and Up buttons take a swimmer all the way down to the sea bed, more than 35 m deep in places.
  - Your rider wears the set in the water: mask, regulator and hose, a yellow air tank on a harness with a weight belt, and fins.
  - Under the set is a black wetsuit, and your own clothes are back on when you leave the water.
  - The fins swim you faster.
  - Under the sea your rider folds the arms and swims with the fins, bubbles rise from the regulator, and you hear the breathing.
  - Six dive sites wait off the shore, each under a striped buoy you can see from the water: Beach Reef, Harbor Bank, Driftwood Shelf, Gull Bank, Lighthouse Reef and The Deep.
  - The sea bed is pale sand in ripples, with sea grass meadows, broken shell and coral, and reefs of rock, brain coral, staghorn and table coral, tube sponges, sea fans and kelp.
  - A school of painted reef fish circles each coral head, silver jacks pass overhead, and the seaweed you gather grows in clumps of olive, frilled ribbons.
  - Close to each buoy rope rise three coral heads, big rocks with staghorn, table and brain coral, sponges, sea fans and patches of colored coral growing all over them.
  - The table corals are thin, dished plates with ragged rims, and little branches stand up all over them.
  - The reef rocks wear a living skin of pink crust, olive algae and pale stone, with lumpy bush corals, brain corals, sea fans and tufts of weed growing close together on them.
  - Between the reefs lie long drifts of sea grass, heads of branching coral, and pebbles, shells and broken coral, and the kelp stands in groves with open water between them.
  - Once you have found the sea city, one of the merfolk visits each reef.
  - With the scuba set in your bag, the world map marks the dive sites with flags.
  - Collect seaweed, sand dollars, sea glass, red coral and old gold coins from the sea bed.
  - Sea gems are their own kinds, not the gem mine's: pearls, aquamarine, sea opals and, only in the deepest places, black pearls.
  - Aquamarine, sea opals and black pearls also pay 1 or 2 gems each.
  - Sell your finds to townsfolk like anything else you gather; the sites grow back after two game days.
  - The sea city is not there for divers until you have found it through the Mossy Cave; before that, the sea over it is only dark, murky water.
  - Once you have found it, you can dive straight down to it from the sea.
- The rider sits down in the saddle, astride, and follows the horse's back, leaning with the pace.

- A ridden horse settles into a straight line as soon as you stop turning (B1916).
- Horses stay outside the clock tower: you get off before you go in (B1913).

### Care and chores
- **Fed, Water and Coat** levels for each horse that run down over time (at rest hunger empties in about a day and a half of game time, thirst in two and a half days, coat in four) and faster with work.
- **Hay and grain:** take hay from the bales or grain from the feed barrels (carry up to five in all), then Feed hay or Feed grain.
  - Grain fills more.
  - The food room holds 32 weathered bales in sun-faded tan straw shades, and the stack shrinks bale by bale as you take hay or pack flakes for the trail.
  - Buy a bale at Mary's or Frank's (10 coins) and it is delivered straight to the stack.
- **Feed boosts** from Mary's Treats: sweet feed and electrolytes for a horse that works hard.
- **Water:** the hand pump fills the trough, and horses drink by themselves: a thirsty loose horse walks to a filled trough, and any horse of yours that stands at it, led or ridden up, lowers its head and drinks until it has had enough.
  - The pump button stays up when a horse is standing next to you.
  - A full horse's water lasts about two and a half game days at rest.
  - A **hose** on a reel at the barn's back wall reaches the trough and the stall buckets.
- **Brushing** to clean a coat.
- **Mucking out:** stalls get dirtier each day (droppings and a wet patch show, and a filthy stall dulls the coat).
  - Push the wheelbarrow, muck out up to three stalls, then empty it on the manure heap.
- **Horses are solid on foot (B1864):** you stop at a horse's side, chest, neck and head and slide along it.
  - Walking into a horse never pushes it, tips it back or lifts its hooves.
- **Gates are solid (B1868):** the stall gates and the paddock gate stop you and your horses while they are shut, swinging and open.
  - A gate swings away from whoever comes up to it, and waits while a person or horse is in its way.
  - It also stops for a pet in its way, for up to a second and a half.
  - A stall gate opens early for a horse walking to or from its stall and folds back flat against the boards, and the horse waits for it.
- **Walls are solid to your arms too (B1874):** along a wall indoors you are kept far enough off that your arm stays out of it.
- **Lead a horse on foot:** it walks behind you and trots to keep up.
  - Let go in a stall to stall it, or turn it out to graze.
- **Stall auto-care machine** (Mark's, level 3, 225 coins): a hopper and water tank in the food room, with a feeder and drinker in each stall, keep stalled horses fed and watered.
- **Hire stablehands** in town: Danny feeds and waters (20 coins a day), Joe grooms (15), Addie trains racing speed (30) and Caroline trains barrel turning and obedience (30).
  - A hired hand moves to the ranch, tends your horses through the day and is paid each morning.
  - Hired hands, townsfolk, farm people, merfolk and loose or wild horses stop short of walls, pumps and tanks, instead of walking into them (B2015).
  - City walkers and pets step around a wall corner, post or table leg right in front of them instead of pressing into it.
  - Each hand's work ethic and calmness show beside Hire.
  - Letting a hired hand go is on the three-dot list, only while you stand beside them, and it asks once more, so nobody is fired by accident (B1856).
  - Farmhand training is slow and stops at 75; paid trainers go on to 100.

### Pets

- **Pet Adoption Center (B1718, B1720):** adopt dogs and cats in the city, up to six of them.
  - Dogs are Corgi, German Shepherd, Jack Russell, Yorkie, Great Dane, Dalmatian, Bernese Mountain Dog and Border Collie, each in the colors its breed comes in.
  - Cats are black, tabby, calico, Siamese, British Shorthair, Russian Blue and white.
  - Every one comes as a puppy or kitten, or grown up.
  - Walk up to a pet in its room to meet it, or pick any breed, color and age in the adoption book at the front desk.
  - The book's pictures show each animal level and standing straight.
  - The center has new animals every game day.
- **Get to know your pet first (B1742):** the Adopt button takes you to the play kennel, where the animal is waiting.
  - A dog chases the ball you throw, carries it back and drops it at your feet, and shakes and chews a squeaky bone.
  - A cat bats a bell ball about and hunts a wind-up mouse.
  - You can pet it too, and playing fills the bond bar, faster when you change toys.
- **Feed and water it (B1743):** once you know each other, you show that you can look after it.
  - You choose the right food out of three, and a wrong pick tells you why it is bad for that animal.
  - Hold the button to pour the food and then the water, and let go in the green part of the bar.
  - Then you name your pet, pay the fee, and it goes home to your ranch house.
  - Leave kennel keeps the visit where you left it.
- **At home (B1718):** your pets live in the ranch house with you.
  - Each has its own bed, and they share the bowls in the kitchen.
  - They walk about both floors, nap, eat, sleep through the night and come to greet you.
  - Cats and kittens step along briskly.
  - A puppy or kitten grows up 5 game days after it comes home, keeps its coat, name and bond, and its page counts the days.
  - A pet keeps the coat you chose wherever it goes with you.
  - Pet them, open their page with Care, or tap Come along to take one out.
  - The Pets row of the three-dot list opens the page of all your pets, where any of them can come along or go home.
- **Pet supplies (B1797):** the adoption center's front desk sells toys, food, treats and bowls.
  - Dogs get a tennis ball, a squeaky bone, a tug rope and a flying disc.
  - Cats get a bell ball, a catnip fish, a feather wand and a wind-up mouse.
  - Food comes in bags of 10 meals for dogs, puppies, cats and kittens, and treats in bags of 6.
  - The plain bowl from the center holds one day's food, stoneware bowls hold 2 days, raised steel bowls 3 and the self-feeder 5.
  - Your best bowl stands in the ranch house kitchen.
- **Feed, treat, play and trick (B1797):** each pet's page has a button for all four, at home and when the pet is out with you on foot.
  - You throw the ball or the disc, pull on the rope, or hold the feather wand while the cat leaps at it.
  - Out on a trip you set a bowl down for your pet.
  - After a meal or a treat, Feed and Treat buttons stay on the screen beside your pet, and you can give more while it is still eating (B1849).
  - A meal on top of a full bowl is a second helping, for a little more bond.
- **Bond levels (B1797):** pets have bond levels 1 to 5, and a bar shows how close the next one is.
  - Playing, meals, treats and pats fill the bar, and the first ones of the day count the most.
  - Each one tells you how full the bar is now, and there is no daily limit.
  - A day without food takes a little of the bar away, but never a level, and a message tells you.
  - A message each morning names the pets that need food.
  - A new pet comes with 5 meals, and so do the pets you already have.
- **Tricks (B1797):** each level teaches a new trick, five for every breed, each with its own movement.
  - Every pet starts with Sit, and the harder tricks come last.
  - A Corgi ends with a circle around you, a Jack Russell with a back flip, a Border Collie with a figure eight and a Great Dane by standing up tall.
  - Cats learn to shake paws, high five, sit pretty, jump, roll over or dance, and a Siamese meows when you ask.
- **In the car and the truck (B1744):** pets that are out with you get in when you drive.
  - They sit beside you and behind you and look out of the windows, which turn clearer while they are in.
  - The little ones take the seats and the big dogs sit behind them, never through a seat back.
  - In the truck, big dogs ride in the bed, and the empty horse trailer takes the ones that don't fit.
- **In the saddlebag (B1745):** a cat, or else your smallest dog, rides in a fleece-lined saddlebag strapped behind the saddle.
  - The clothing shops sell it in seven styles, one in use at a time.
- **In your backpack (B1795):** wear a pet backpack and a second small pet looks out over your shoulder while you ride.
  - Cats, puppies, Yorkies and Jack Russells fit, and the big dogs run beside you.
  - Inside is a fleece lining and a cushion the pet sits on.
  - With a backpack two cats can come out with you, and without one it is one cat at a time.
- **Beside your horse (B1746):** tap Call dogs beside the riding buttons and your dogs come running to your whistle, wherever you are.
  - They run left and right of the horse, from a walk to a full gallop, go around trees and jump low fences.
  - At deep water they wait on the bank and catch up with you on the other side.
  - They never climb onto a water slide, its rim or its top platform, and wait at its foot while you ride it (B2021).
  - On foot they walk with you and sit down when you stop, and Send home sends them back to the house.
  - You never step on them: you go around your dogs and cats, and they get up and move out of your way (B1903).
  - Nor do they walk through you: on foot, a pet that comes up to you stops short of your legs (B2035).
  - When your horse, a wall or another pet is in their spot, they settle at the nearest free one, or sit where they are (B1863).
  - They stay with you, on every trip and after a break from the game, until you send them home yourself.
  - Send home on the riding button asks for a second tap, so a stray tap can't send them away.
  - That button sits under Get off, and the other riding buttons stand one row higher while it shows, so the bottom right stays one column (B1965).
  - Every other button that stood in a second column beside it stands on top of the one column now: Graze while riding, the dressage practice movements, and Jump, Send to stall, To pasture and Sit on foot; only on a screen too short for the column do they keep their place beside it (B1965).
  - The button for the spot you stand at (Farm stand, Shop, Talk, Start show, Repair, the garden's, the trailer's, the pets' and every other like them) no longer sits large at the left edge: it stands on top of that same column at the bottom right, smaller than it was and still a little bigger than the riding buttons, and several of them stack in their old order (B1967).
  - Stay the night, Camp here, Sleep and the elevator buttons sit right above whatever that column shows, with no empty rows under them (B1967).
  - While the bag is open nothing else shows or takes a tap: no button, coin, gem or clock, and the three-dot list can't open over it (B1973).
  - While the three-dot list is open the championship line under the coins hides, so it never lands on the coins, gems or clock (B2005).

- Pets walk around shop furniture and around a horse's legs, never through them (B1909, B1911).

### Rider
- **On foot:** one finger moves you, always at a full run, and people on foot never tire.
  - You run where the camera looks: after you mine a rock or swing the view around, pushing up turns you to face what is ahead and you run straight at it (B1842).
  - The only fixed buttons on foot are Menu, the three dots, Bag and Jump.
- **Jumping on foot:** the Jump button is always there, and you jump on the touch, standing or running, with one finger running you and another on the button.
  - A running jump pushes off the back leg and reaches down for the ground with the front one, and from standing you go up off both feet with your arms.
  - Your legs step straight ahead, each foot landing under its own hip, and a walk stays a walk up to a brisk pace before it turns into a run.
  - You stand on top of the cobbles in every town square, boots in full view.
  - You jog and run like a real person, from recordings of real runners: leaning forward, arms driving back and forth, legs reaching out behind and a moment in the air at every step.
  - A press just before you land counts too, so you can jump again and again.
  - A jump, yours or the horse's, never carries you through a wall: only something low with nothing standing over it is jumped.
  - Facing a low fence, a log, a rock or a bale with room to land past it, the same button carries you over in one arc, a quick hop for something low and a slower vault over a fence rail up to about 4 feet.
  - While you lead a horse you jump in place but don't vault fences, so the horse is never left on the other side.
  - Walls, horses, people and anything taller stay in the way.
- **Ice is slippery:** on the frozen lake and on the ponds frozen in winter, you and your horse are slow to get going, slow to stop and slide on when you turn.
  - Frozen ponds bear your weight, so you walk out on the ice instead of wading.
- **Clothes at Ray's Clothing:** everyday clothes (flannel shirt, tees, cable sweater, jeans) and show clothes (show coats, dressage coat, show shirts, breeches, paddock boots).
  - Wear a piece at once, or mark show pieces "For shows" to change into your show outfit when a round starts.
  - Both stores show their clothes as picture cards, each piece drawn in its own color.
  - **Nora's Clothing** in the city market sells Ray's range plus about 50 city-only pieces: tees, cable sweaters, oxford and chambray shirts, blazers and jackets, show coats, Western show shirts, breeches, jeans and boots in many colors.
  - A **Hats** page has riding helmets (with harness) and Western hats: a black helmet and a tan hat at Ray's, and twelve colors at Nora's.
  - Hats can be part of your show outfit.
  - A **Pet bags** page in every clothing shop, the mall and department store ones too, has saddlebags and backpacks for your pets in brown, black and tooled leather, navy canvas, red plaid, Western blanket and quilted rose (B1795).
  - Hats sit down on the head, with the hair pressed flat under them.
  - The hair at the temples and over the ears stays in place below the brim, and a bun is let down into a ponytail under a hat.
  - Western hats are wool felt with a creased cattleman crown and a rolled brim.
  - Riding helmets are matte velvet with a button on top and a ribbon bow at the back.
  - The cloth shows its folds.
  - Hat bands and helmet straps have silver buckles.
  - Breeches have suede knee patches, and riding boots have dark soles and a seam up the back.
  - Show coats and blazers have lapels, a front closure and buttons, with the show shirt showing in the V. Breeches tuck into tall boots, city show coats show the white show shirt too, and no stray hair shows at the temples under a hat.
  - Show tall boots are plain English boots that hug the calf up to just under the knee (B434).

### Coins, levels and the town economy
- **Coins and XP,** with levels that never run out, shown at the top of the screen.
  - XP counts progress only.
  - **Gems** are the rare currency for better items (see Progression).
- **Daily tasks:** three a day, with coin and XP rewards, under three-dot menu > Tasks, with the main task and today's favors.
- **Daily favors:** every named townsperson (shopkeepers, farm owners, show hosts, stablehands, merfolk) has one request a day, such as brushing, feeding, jumping, watering, bringing treats or swimming, for a reward.
  - Talk only shows for someone who is really there: a shopkeeper who has gone home for the night does not answer from an empty spot (B1938).
  - What people say shows as a short speech bubble over their head, with their name on a tag and at most two lines at a time; tap the bubble for the rest (B701).
- **Ribbons and XP in the bag:** the bag shows your level, your XP toward the next level and a progress bar.
  - Its Ribbons page keeps every ribbon and championship cup you win, with the game day and time, the event, your place, the horse and the score or time.
  - In a game saved before Dec 27, 2026, it brings back your championship cups and ribbons, your keepsakes from the Grand Theater, and a ribbon for your best round of show jumping, cross-country, dressage and barrel racing (B1765).
- **Shops you can walk into,** in buildings of different widths (about 8 to 10 m;
  - the wide ones carry a third display table) and depths (9 to 12 m),
  - each laid out differently (counter, tables, shelves, wall colors, floors, some with corner stockrooms or stoves;
  - all four walls finished inside, two hanging enamel lamps with a rolled rim and a lit inside over the display tables, and printed signs: OPEN by the door, a sale or new-arrivals board hung over a table, a wall calendar;
  - floors show a worn trail of foot traffic from the door to the counter, counters are scuffed at the foot and carry a brass cash register, shelf edges carry little price tags, a wall clock hangs behind the counter and every other shop has a ceiling fan, a cork bulletin board with pinned notices hangs by the door, and every other wall picture is a print of the shop's own trade (hung big at eye height where a wall is open, larger above the goods where shelves fill it: a horse's head or a show ribbon in horse shops, bread and wheat in food shops, a bouquet in flower and gift shops),
  - and the lamps of the deeper shops reach all the way to the back shelves, and each shop has its own small clutter such as a broom, a plant, boots, crates of stock),
  - with its own goods on the shelves, walls, tables, counter, porch and in the front windows.
  - Every shop screen shows **picture cards**: a picture of each thing with its name and price (tap it to read what it does), with Buy, Gems and Sell tabs.
  - Shops keep hours by the game clock, most from 8 AM to 8 PM (the diner and café 7 AM to 10 PM, the bakery 6 AM to 6 PM), and a closed shop tells you when it opens.
  - A closed shop can't be entered, in town, the small towns and villages and the city: walk up to its door and it says it is closed and when it opens, and stepping in puts you back on the step.
  - A shop's walls and windows hold at any hour: the doorway is the only way in or out, a step through a wall is taken back, and each build leans a body of your size on every shop wall, window and porch chest and fails if it gets in.
  - Homes, hotels and every other walk-in building in the towns hold the same way: a step through one of their walls is taken back, and each build leans a body on every wall of each of them from both sides.
  - After hours a shop's doors are shut, the OPEN sign by the door says CLOSED, and there is no Shop button.
  - On a city store the sign lies flat on the brick between the door and the window, and the CLOSED face covers the OPEN one exactly.
  - While a shop is open, its Shop button shows on the step at its door and everywhere inside, all the way to the counter, and never out in the street (B1830, B1833).
  - The riding boots set out by the shop doors have shafts, heels and soles, and the fishing hats are whole straw-colored hats (B1832).
  - The hay bales, sale table, bench and posts on the walks of Rosa's and Juan's barns are solid, and you can sit on Juan's bench (B1831).
  - Someone who is inside at closing time can always walk out.
  - A shut door is solid, so you can't lean into it or see past it, and the sign follows the hours wherever you stand.
  - Every build visits each shop and landmark at 3 AM and at 1 PM and fails if one lets you in while it is closed, still says OPEN, or keeps you out by day.
  - The City Horse Market keeps 8 AM to 8 PM: its shop by the gate, sale hall, barns and farrier's shed shut at night, while its bunkhouse still takes guests, and Rosa's and Juan's barns close at 8 PM too.
  - The same goes for the city's landmarks with opening hours, among them the museum, cinema, mall, bank, Pet Adoption Center, Market Hall (7 AM to 8 PM), Lantern District shops (10 AM to 10 PM) and Carousel (10 AM to 8 PM), and for Ridge Vineyard's farm shop, winery and cellar.
  - Nobody stands behind a counter while the place is shut: shopkeepers and clerks come when it opens and go when it closes (B1900).
  - Walled and fenced grounds shut as a whole: after hours you can't walk in at the gate of the City Zoo, City Pool, City Stadium or City Wheel either.
  - Open day and night: Union Station, the Bus Terminal, the hospital, police and fire stations, the hotels, the apartments, the parking garage, the horse market's bunkhouse, and open-air places such as the lantern lane.
  - The city's walk-in landmarks keep hours too (the museum 9 AM to 5 PM, the bank 9 to 5, the cinema and concert halls until 11:30 PM, the Equestrian Center from 6 AM), and their every door is shut while they are closed.
  - Someone works every counter in the city's landmarks while they are open: the Ferris wheel's ticket booth, box offices, ticket windows at the station and the bus depot, the post office and bank windows, reception desks, cafe and snack bars, the market hall stalls and the mall's registers, the Old Town Tavern's bar, the hotel and office tower cafes and bars, the horse market's sale office, coffee counter and auctioneer, and the zoo's ticket booths, 125 clerks in 39 places, each on open floor behind or beside the counter and never inside it, and the station, hospital and police desks are staffed day and night.
  - The station, bus terminal, hospital, police and fire stations, hotel, apartments, parking garage and plazas never close.
  - Clerks dress for their job: uniforms at the police station, office clothes at the bank, hotel and halls, and a neat shirt or jacket at every shop and ticket window.
  - Shopkeepers arrive a quarter hour before their shop opens and leave a quarter hour after it closes, and anyone inside at closing time can still walk out.
  - Nobody is ever called away while you can see them: a show host who is still standing or walking off after their hours still counts as there, and only once they have gone out of sight does the show say they have gone home.
  - The show hosts keep the show grounds' hours, in before 8 AM and out after 8 PM, so a show is never open while its host has gone home, and on a championship or Grand Final day they are there from an hour before it opens.
  - In town:
  - **Mary's Treats:** horse treats, carrots and sugar cubes (wild horses warm to them),
    sweet feed, electrolytes, power grain, energy mash, spring water, calm tea, gallop and spring-step elixirs, a trail snack, apples and pink lemonade for you, hay bales delivered to your barn, mer treats once you own a mer-horse;
    for gems, golden oats and champion's tonic.
  - **Gary's Tack Shop:** saddles, bridles, pads, halter, a soft brush, and four show sets you ride in from the bag (jumping: wider clean-jump window; barrel: quicker turns; dressage: +3 test points; racing: 5% faster gallop); for gems, the champion show set with all four.
  - **Mark's Equipment:** repair supplies, mower, pickaxe, hatchet, scuba set, practice jumps and practice barrels for the practice arena, barn yard lights, comfort stall mats, automatic waterers, auto-care machine, two barn wings, horse cart, truck and trailer; for gems, a diamond pickaxe.
  - **Frank's Garden Center:** well over a hundred things in sections: seeds for 61 kinds of vegetables, fruit, herbs, flowers and horse feed, half-grown starter plants, fresh vegetables and fruit, carrots for horses, a watering can, a rake, growing aids and hay bales; for gems, an everbloom pack.
    - His shelves, tables, windows and porch are stocked with the same plants: potted herbs and flowers (lavender, roses, lilies and more), vegetable starters, crates of vegetables, racks of seed packets, and pumpkins and watermelons on a pallet.
  - **Ray's Clothing**, **Rosa's Horse Sales** and **Juan's Breeding Barn** (see Rider and Horses).
  - In the city and the villages: Nora's Clothing, Owen's Tack, Ida's Horse Feed, Leo's Diner, Bea's Bakery, Cal's Café, Gus's Grocery, Vera's Vet Clinic, Finn's Farrier, Jade's Jewelers, Gwen's Gifts, the City Horse Market, Greta's General Store and Diego's Trading Post;
  - The city stores have finished ceilings (the grid of a hung tile ceiling in the working stores, plaster beams in the others) and tile joints on their pale stone and vinyl floors.
    the eleven small towns have their own stores (among them Ada's Bakery and Wes's Tack in Fernhill, Marge's Fish Market in Gull Harbor, Nell's General Store and Otis's Feed and Seed in Eastfield, and Clem's General Store and Rhea's Diner in Juniper Junction, Tess's General Store and Milo's Cafe in Sagebrush, and Hal's Fish Market and Opal's General Store in Westport).
    Each of those nine has a building and layout of its own; the fish market sells whole fish (mackerel, trout, snapper, cod and more, each with fins and a forked tail) laid out on beds of ice, with nets and buoys on the walls and a lobster pot by the door.
- **Horse jobs in the city:** three-dot menu > Jobs lists twelve jobs, eleven of them at real places in the city, with its pay, hours, shift length, level and how far away it is.
  - **Stable hand** at the Equestrian Center (muck out, hay, feed, water, brush, warm up horses;
  - 30 coins a shift),
  - **pony rides** for people around the city on your horse (40, more if you own a pony and more again if you bring it),
  - **delivery rider** from Ida's Horse Feed (hay and grain to the city's barns, then lunch from Leo's Diner to people;
  - 50),
  - **stadium shop steward** selling sports gear (55),
  - **park ranger** riding Central Park (60),
  - **tour guide** on horseback with a guide line about each building (75),
  - **riding instructor's assistant**, training a rider named Lily at the Equestrian Center (70),
  - **farrier** at Finn's Farrier, shoeing a Clydesdale at the rail: pick up the hoof, pull the old shoe, trim and rasp, shape the new shoe at the anvil, nail it on and walk him out, with the Clydesdale holding his front hoof up for you while you work (65),
  - **vet assistant** with Vera at the vet clinic, paid per treatment (80),
  - **horse cart driver** from Union Station, once you own a horse cart from Mark's Equipment (40 a shift, plus every passenger's fare),
  - and **mounted police officer** (120, level 10).
  - **Grape harvester** is the one job out in the country, at Ridge Vineyard and only in fall: take a crate from Elena the vintner, cut grapes beside the pickers, who work the vines until you walk over, load the cart, sort the bunches and tip them into the press (45).
  - Each workplace has a coworker by the door (Hannah at the Equestrian Center, Theo at the Horse and Rider Plaza, Dev at Ida's, Marcus at the stadium fan stall, Dale in Central Park, Officer Rivera at the Police Station) and the kit of the job: hitch rails, water troughs, golden straw bales, barrels, wheelbarrows, crates, baskets, planters, signs, practice jumps, a ranger hut in Central Park, a lamp-lit two-tent stall at the stadium under navy-and-gold and red-and-white team banners with jerseys, caps and balls on its counters, and a wash rack at the Equestrian Center.
  - The Equestrian Center's hay, rails, wash rack and lesson horses stand in its own yard between the stable and the outdoor ring, its practice jumps stand inside the fenced ring, and the riding lessons move on into the indoor arena.
  - The Police Station's rails, hay and trough stand in its forecourt, Marcus's fan stall stands in the open corner beside the stadium's gate, and the pony rides start on the Horse and Rider Plaza itself, so the sidewalks stay clear.
  - The fan stall sells real-looking goods: folded and hanging team jerseys, ball caps and soccer balls, and the hay bales at the workplaces are pressed flakes tied with twine (B1984).
    - Ida's Horse Feed has a pallet of feed sacks stacked out front.
    - The Equestrian Center's yard has a lesson saddle on its stand between the rails and a pallet of feed by the grain barrels, and Finn's Farrier keeps a quench bucket and a shoeing box beside the anvil.
    - Wooden mounting blocks stand by the rails at the Equestrian Center and the Police Station.
    - The Police Station's forecourt has a black saddle set out on its stand by the rail.
    - Vera's Vet Clinic keeps a bale of hay and a water bucket out for its patients, and the pony rides have a saddle on a stand and a bucket by the plaza's trough.
  - Talk to a coworker and they introduce themselves and tell you what's next: the pay and how to take their job, the level you need, or when shifts start.
  - Shifts have small moments along the way, different for each job: a mare nickering for breakfast, a child asking the pony's name, a tourist asking the way, and now and then a tip of a few coins (one tip a shift at most).
  - Some moments follow the season: breaking the ice on a trough in winter, a new foal in spring, leaves crunching on the park loop in fall.
  - The more shifts you work at a job, the higher your rank: Trusted after 5 shifts, Senior after 15 and Head after 30 (Head groom, Head vet nurse, Riding instructor, Sergeant and so on), shown on the Jobs page and noticed by your coworkers.
  - The first time you reach the city a note points you to the Jobs page, and the World map marks every workplace with a small gold coin, brighter for the jobs you hold.
  - Those marks show only inside the map picture, never on the gray bar below it (B2006).
  - Horses work there too: a Shetland pony waits at the Horse and Rider Plaza's hitch rail for pony rides, a patient stands tied outside Vera's Vet Clinic, a big Percheron police horse waits at the Police Station's rail, a Morgan waits for the next delivery at Ida's Horse Feed, and a Thoroughbred and a Hanoverian stand tied ready for lessons at the Equestrian Center.
    - The horses waiting to be ridden wait saddled and bridled (the pony for rides, the police horse, the delivery horse, the warmblood and Dale's horse), while the patients, the horse being shod and the lesson horse you brush stand bare.
  - A workplace that is closed offers no job: its button gives way to "Jobs open at 8 AM" (that place's own opening time), and the Jobs page shows the same hour in place of Take job.
  - Hold up to three jobs and quit any time, and work as many shifts a day as fit in their hours.
  - Go to the workplace in its hours and press Start shift: a shift is a list of stops, the next one marked on screen with its distance and direction.
  - Every task happens where you can see it, and its button only starts it: you do the work yourself, and so does whoever it is about.
    - On foot you walk to the spot and work with your own hands for a few seconds, with the progress shown on the shift box, and stepping away pauses it.
    - You carry what the task needs from where it is kept: a flake of hay, a bucket from the trough, a box of caps, a crate of grapes.
    - The tools in your hands are real ones: a four-tine pitchfork, a wooden-backed body brush with a leather strap, a farrier's hammer and rasp, a roll of cotton bandage, a galvanized bucket with water in it, a flake of hay tied with twine, a paper lunch bag and a slatted crate.
    - Forking hay lifts a flake on the tines and tosses it.
    - A tipped pail pours a stream of water.
    - Each is finished like the real thing: grain along the wooden handles and slats, worn steel, dull galvanized metal, fine bristles, woven cotton, creased brown paper and strands in the hay.
    - A tied horse that needs walking comes out on a lead rope, follows in your footsteps and goes back to its rail.
    - In the saddle your horse has to stand while you unload, talk or hand something over.
  - As park ranger you find a lost girl on the park loop, and she walks beside your horse until you reunite her with her mother.
  - You also ride beside a cyclist pedaling a green city bike until he slows down, check on a family's picnic, and get off to drag a fallen branch off the bridle path yourself.
    - The ranger post by the park's shed has Dale's own horse tied at its rail beside the trough.
  - At the stadium you set out the caps and scarves, fold a jersey or pack a signed ball while the fan steps up to the counter and walks off with it, carry a box over to restock, and count the cash register.
  - The stable hand forks out a stall into the wheelbarrow, carries hay, grain and water to the two tied horses, brushes one and leads the other around the yard.
  - Vera's patients are a mare at the rail, a pony with a cut leg past the planters and a barn kitten by the basket.
    - You walk the mare along the curb on a lead, kneel to bandage the pony, feed the kitten by hand, carry warm water to soak a hoof and listen to the mare's heart.
  - The farrier works bent at the hoof, hammers the shoe at the anvil, nails it on and walks the Clydesdale out on a lead.
    - The anvil is a real farrier's anvil with a horn, a flat face and a waist, set on a sawn log with a horseshoe beside it.
  - A child waits at every pony ride stop, and a customer waits at every lunch door.
    - The child gets up behind your saddle, you walk down the street and back at no more than a trot, and the child gets down again.
    - The lunch customer walks up to your stirrup for the order and goes back in with it.
  - As the riding instructor's assistant you and your student Lily both ride every exercise, and it is done only when both of you have.
    - Lily rides close behind you on the walk to the indoor arena and over the striped ground poles.
    - You show her the trot circle, the halt and the canter around the arena first, following the gold coin at the asked gait, and then she rides it herself while you watch.
    - The screen shows whose turn it is and how far along the ride is, and a wrong gait doesn't count until you pick up the right one.
  - On a tour, five tourists on horseback ride two by two in your tracks from stop to stop and keep up with you at any pace, from a walk to a gallop.
    - A tour stop counts only when your tourists have reached it too.
    - When fewer horses are free, the tour starts with a smaller group and the rest join behind you as you ride.
  - As a **horse cart driver** you sit on the front bench of your own two-wheeled cart with the reins in your hands, and your horse pulls it in harness.
    - Buy the cart at Mark's Equipment for 300 coins, and the job is unlocked.
    - Each shift has four rides: help your passenger up onto the back bench, drive to where they are going, and help them down; the next one waits by that door.
    - A ride pays 2 coins for every 100 yards along the streets, and at least 5, on top of the shift's pay.
    - One of the rides is a mother with her little girl.
    - With the cart behind it your horse walks, trots and canters, and turns in a wider circle; it does not gallop, jump or step back.
  - A shift's time grows with its route, so even the long pony-ride and tour loops can be finished at an easy canter, and a shift cut short by closing the game pays for the stops already done.
  - Finish them in the shift's game hours for full pay and XP; ending early pays for the stops done.
  - Pay rises 5% every 3 shifts at the same job, up to 50%.
  - Same on iPhone, iPad and Android.
- **Backpack:** a Bag button lists everything you carry by section.
  - At a shop door whose owner buys something you carry, sell one or all of it.
  - Beside a horse or riding, give it food or an elixir from the bag; eat or drink your own snacks; pick the show set to ride in.
- **Gathering:** spots all around the world, each with a soft sparkle when you are near: firewood, wild herbs and mushrooms in the forests, wildflowers and field stones in the meadows around the ranch, around town and along the road between them, seashells on the beach, crystals at the caves and the gem mine (with a pickaxe, sometimes a gem),
  - and gem veins in the explorable caves.
  - With the scuba set, the sea bed's dive sites have seaweed, shells, coral and sea gems (see Deep sea diving).
  - A hatchet doubles the firewood.
  - Spots grow back after two game days.
  - Copper nuggets turn up in the shallows and along the banks of Copper Pond, about seven at a time, in different places each game day.
  - The Old Quarry's yard has granite, limestone, slate and flint to take home; Mark buys them all, Jade and Ben buy copper too, and Ben also buys flint.
  - Rocks, gems and crystals in the Gem Mine and the Old Quarry lie in new random places every time they come back (B1890).
  - You hear what you found when the last swing of the pick lands, not before (B1889).

- **Shops are solid and keep their walls:** Talk, Shop and Sit only show when nothing solid is between you and them (B1906, B1907).
  - Stools, chests and other shop furniture stop you and your pets (B1908, B1909).
  - Shop doors swing away from you and wait while anyone stands in their way (B1910).
  - The wheelbarrow on Mark's porch has a pressed steel tray, a wheel in its fork and both legs on the boards (B1905).

### Shows and championships
- **Shows start with their host:** talk to the person who runs the show and press Start; the round begins after a 3, 2, 1 count with your horse set on the line.
  - Your horse stands still on the line through the count: it can't walk off, turn, back up or jump before the clock starts.
  - Messed up?
    **Quit round** (tap once more to confirm) ends any round before the finish: jumping, barrels, the race lap, dressage or cross-country.
  - A round you quit has no score or prize and does not count, even in a championship, and your horse goes back to the start, ready to try again.
  - The show grounds run rounds from 8 AM and close by 8 PM, a show waits while its host has gone home, and nothing starts that cannot finish before midnight.
- **Jumping round** at the jump ring with Hilary: jump the six fences in the order of their numbers, then ride through the finish flags, within 90 seconds.
  - A clean jump you time yourself scores 15 points, one the horse takes by itself 9 and a rail down 3, every 2 seconds left on the clock at the finish add 1 more point, and ribbons come at 30, 60 and 90 points.
  - Every round has a new course, drawn from 20 checked layouts, and its fences change height and grow as you level up.
  - Start puts you on the course's starting line, facing fence 1, and a three-second countdown holds the horse there before the clock runs.
  - Each of the 20 courses is built like a real one: three straight lines of two fences, four or five canter strides apart, down the long sides and across the diagonals, with one wide turn between lines.
  - Red and white flags mark the start and the finish, red on your right.
- **Race lap** at the racetrack with Bob and **barrel round** at the barrel pen with Olivia, timed.
  - Up to three **townsfolk race the lap with you** on their own horses: they start beside you, gallop the whole track in their own lanes and move over rather than run into you, and the order over the line decides the ribbons.
  - Each rival horse wears a small name tag with its own name and its rider's.
  - Very rarely (about 3 times in 100 for a rival whose horse has its breed and coat), a rival rides a horse you sold at least 9 game days ago, and the tag shows the name you gave it.
    - The quickest of them laps about as fast as your own best; in a championship they are its entered riders, riding for their posted times.
  - The lap runs either way around the track, and each barrel round has a new cloverleaf pattern of the same total length, so times stay fair.
  - A barrel you hit falls over and adds **5 seconds** to your time, shown on screen.
  - In every competition the horse pulls up by itself at the finish.
  - Sprint lasts a third longer during a race lap or barrel round, and you can always sprint there, even on a hungry or thirsty horse, though its sprint runs out sooner (about 60% as long).
  - In the barrel round your horse turns like a real barrel horse: at a lope or gallop a full turn wraps the barrel on a circle about 3 m from the barrel, checking its speed into the turn, and a held **Tight turn** button swings it around faster still.
- **Dressage test** at the dressage arena with Abby: start near the letter A and ride 5 movements, one prompt at a time, each marked out of 10, with ribbons at 70, 62 and 55 percent.
  - Every test is different: up the center line to X, a halt and salute, then movements drawn from circles, collected gaits, rein back, piaffe, passage and pirouettes, and a finish at one of the letters.
  - The arena letters are large boards, and the one to ride to is lit.
  - On championship days a **freestyle** class lets you pick three or more movements yourself, marked for accuracy.
- **Cross-country round** at the Cross Country Course with Robin: 12 numbered fences over about 1,050 yards of open meadow, then the finish arch, within 4 minutes.
  - The fences are solid country ones: rolled and stacked logs, a palisade, a table, cordwood, a coop, a brush box, an oxer, a hay feeder, a little log cabin, flower boxes and rails over two dug ditches.
  - Its brush fences are log boxes packed with birch twigs between two flag posts.
  - One fence is a log at the edge of a pond, and the way on runs through the water.
  - Red and white flags mark each fence, red on your right, with its number beside it.
  - Every round leaves out two of the 14 fences and numbers the rest afresh, so the course is not the same twice running.
  - Start puts you in the start box, and the horse stands through the 3, 2, 1 count before the clock runs.
  - The screen shows the time left, your score, and how far and which way the next fence is.
  - A clean jump you time yourself scores 7 points, one the horse takes by itself 4 and a bad takeoff 1, and a quick round adds up to 16.
  - Riding past a fence costs 5 points, and you turn back and jump it.
  - Ribbons come at 30, 60 and 90 points and pay what the jumping round pays.
  - The round starts only while Robin is there, with time to ride the whole course before the grounds close at 8 PM.
  - Travel on the map brings you to the start, by the course board, tents, horse rail and trough.
- **Prizes:** jumping, dressage and cross-country pay 50 coins + 5 gems for 1st, 30 + 1 gem for 2nd and 10 for 3rd; barrels pay 30 + 1 gem, 20 and 10; racing pays the same coins with no gems.
  - Full pay for the first run of a day; best scores and times are kept per profile.
- **Horse performances at the Grand Theater** in the city: its front doors open on a foyer, and the doors marked "To the house" at the back lead, on foot or riding, into a real theater, with a timber-framed backstage stable (three box stalls bedded deep in straw banked up the walls, each with a barred gate swung open on its post, hay, tack trunks, rolled drops stored high on the walls and the stage manager's desk),
  - a stage footed in matte, hoof-worn sand with its five spots marked by crosses of white spike tape, behind a gilt proscenium lit by a front-of-house spot that keeps the plaster above it from glaring (fluted pilasters, an arched crown and velvet panels in double gilt frames around a gilt medallion) with red velvet drapes, a backcloth of open pasture under a soft gray sky with a weathered red barn whose open door leads to the stable, footlights, an apron and orchestra pit rail dressed in gilt-beaded velvet panels, about 700 upholstered seats (rolled backs, wood shells and arm caps) on a raked floor filled with an audience of real seated townsfolk (faces lifted out of the stage-side shade, everyday clothes in three colorways each, hands in their laps;
  - the orchestra and the box holders in dark suits),
  - a balcony, four private boxes and a domed ceiling with a chandelier.
  - The stage door takes you back out to the street.
  - There is a matinee at 2 PM and an evening show at 7:30 PM every game day; Marlowe, the stage manager, signs you up from an hour before curtain.
  - Pick an act: **dressage to music** (ridden: walk, trot, passage, collected canter, a canter pirouette, piaffe, trot on, halt and salute),
  - **trick riding** (ridden: canter, gallop, through the flower hoop twice, sprint, halts on the stage marks, rein back) or a **liberty act** (on foot, up to three of your horses loose and following you from mark to mark;
  - the theater's horse van brings any that are not there for 20 coins each and takes them home after the show).
  - A cue card names each move with a beat bar: do it with the normal riding buttons, or walk your horses to the glowing brass mark, before the bar runs out, and the sooner the better.
  - A follow spot tracks you, music plays, and the house applauds each cue you hit.
  - Cues and timing make 70% of the mark and the horse's training 30% (for dressage the horse's dressage stat counts half, obedience and calm the other half; speed, jumping and turning for trick riding; calm and trust for liberty, plus a little for each extra horse), for 1 to 5 stars.
  - Pay rises with your billing (opening act 60 coins at 5 stars, featured act 90, headliner 130, star of the Grand 180, less for fewer stars, 25% more in the evening), with a gem for 4 stars and two for 5.
  - Good shows add stage fame, which moves your billing up and fills more of the house.
  - Each show once a day.
  - The three-dot list has a **Theater** page with today's show times, your billing, fame and best show.
- **Town bulletin board:** every 2 to 5 game days a championship opens at one of the five shows for six game hours.
  - A normal round there is your entry against three rival riders from the neighbor farms.
  - Its notice opens when you stand by the board, and a tap on it or Close puts it away until you come back, so Ride and the other horse buttons are free (B1861).
  - Championships pay double.
  - Every three game weeks an advertised **Grand Final**, rotating through the five shows, pays triple; its dressage freestyle class pays 150 coins + 8 gems, 110 + 5 and 75 + 2, and its set test 120 + 5, 90 + 3 and 30 + 1.

### People
- Realistic people built from MakeHuman (CC0) and Microsoft Rocketbox (MIT) models: your rider (slim, tapered fingers with knuckles and nails;
  - soft brown brows, light lashes and a natural inner lip when she smiles or speaks),
  - seven town shopkeepers, the city's shopkeepers, the twenty in the small towns (Hank, Hazel, Walt, Dot, Ruth, Amos, Earl, Lou, Pearl, Marge, Nell, Otis, Clem, Rhea, Ada, Wes, Tess, Milo, Hal and Opal) and Greta and Diego in the villages, all behind their counters during shop hours, neighbor-farm owners Heather, Arianna and Liz, show hosts (Bob, Abby, Hilary, Olivia),
  - four stablehands, townsfolk, children, city pedestrians and 18 merfolk: twelve in the sea city and six at the dive reefs, eight bodies in different hair, tops and tails.
- People walk, idle and talk with natural hands and feet on the ground.
  - Each person has a walk of their own (usual, stroll or brisk), and standing still they stand easy, shifting their weight and turning a little now and then.
  - Nobody tilts or bobs their head or waves their hands about: in conversation they stand calmly and face each other, and the same holds for clerks, city walkers, travelers, the theater company and the people at work in the city.
  - The named townsfolk hold their heads level too, and in the opening the rider reading her phone on the couch nods down to it without tipping her head to one side.
  - Up close they stop, turn and say hello, and their heads turn a little to follow you as you pass.
- Your rider's face has expressions (smile, sadness, surprise, raised brows, tears, closed eyes, open mouth), used in the opening story.
- **Travelers on horseback** on the country roads (B790): a few each game day, never more than two near you at once, out between 7 AM and 7:30 PM and never in a town, a farm or on your ranch.
  - Each rides a tacked horse of a riding breed (Quarter Horse, Morgan, Mustang, Arabian and others) in a random coat, Western or English, with the rider seated in the saddle, feet in the irons, dressed for the season (tees in summer, sweaters and jackets in winter) and for the trade (a mail rider in plain blue, a camp cook in plaid, an English rider on a cool day in a blazer),
  - in shirts and jeans that are each a shade lighter, darker or more faded than the next rider's,
  - most English riders in a helmet and many Western riders in a felt hat.
  - Each has a face of their own: a different nose, jaw, chin, cheeks, mouth, eyelids and brows, a fuller or leaner face, some older and gray, some weathered from the road (33 MakeHuman face shapes, on the travelers only),
  - skin tones over a wide range, a resting smile or road-tired brows, and hair from blonde and auburn to black and gray.
  - They walk or trot on the right-hand side of the road, stop for you, and turn back at a town's edge.
  - They carry their load behind the saddle: soft, worn leather saddlebags with stitched edges, a flap and buckled straps (dark on red and gold horses, tan on dark ones),
  - Their rolled wool blankets have a woven face and are drawn in where the two straps hold them.
  - The bags hang out on the horse's flank where the whole bag shows, with a darker stitched gusset and a brass buckle on each strap, and the bedroll sags a little under its straps.
  - The bedroll spans the horse's back, the bags hang from straps that run up the flank to just under its ends, and each buckle is an open brass frame with the strap showing through (B2053).
  - Each bag hangs from two short straps that run up the flank to the bedroll, so it reads as hung from behind the saddle, not stuck to the horse's side.
  - a rolled wool blanket with flat, soft-rimmed ends, stripes near them and the coil of its layers and its outer edge showing (barn red, navy, forest, mustard, oatmeal and more),
  - or both, and English saddles sit on pads of different colors.
  - Their horses differ a little in size.
  - You hear their hoofbeats in step with the walk or trot, fading with distance, and now and then a snort or a blow when a horse stops or grazes, and at a trot their horses kick up the same puffs of dust on dry dirt roads as yours.
  - Some of their horses wear soft-edged white markings, a star, a strip or a blaze on the face and white socks or stockings on the legs, and each mane and tail is a shade lighter, darker, redder or grayer than the next within the coat's natural range.
  - As you pass they slow to a walk, turn to look at you and say hello.
  - Now and then one pulls up to let the horse graze, or takes a stretch at a trot.
  - Sometimes two ride together, one a couple of lengths behind and a little to the side, and they stop together when you talk to either one.
  - In the evening (6 PM to 7:30 PM) about one in four travelers still out makes camp by the road instead of riding off: they ride to a flat spot 8 to 15 m off the road, get off, leave the horse standing to graze, lay the bedroll out flat, take off a riding helmet and sit on the bedroll by a small campfire with a soft, flickering glow, where you can ride up and talk as usual, and the camp is packed up out of sight once you ride far away, or by 10 PM at the latest.
  - Their bedroll is a wool blanket folded in two that lies in soft creases on the grass, with a speckled coffee pot by the fire, a tin mug in reach and split firewood stacked on the far side.
  - Ash and trodden earth lie under and around their fire, and by day its light no longer tints the grass yellow.
  - Ride or walk up and press **Talk**: **Buy** apples, sugar cubes, spring water, power grain or elixirs from their saddlebags;
  - **Sell** them herbs, mushrooms, flowers, firewood and other finds for more than a shop pays;
  - **News** for a tip about the land, with the way there told from where you stand (never directions to the place you are in);
  - and an **Errand**: carry a letter or package to a named person, told which way they are from you, who pays you when you hand it over (any day),
  - or bring a few gathered things to a traveler, who waits by the road until evening.
  - Errands show in the Tasks list.
  - Their talk varies, so two travelers rarely say the same thing: hellos by time of day, trade and season, a line about where each is headed or what they carry, and news tips that name over 50 places on the map.
  - Some travelers you talk to come back on later days, the same person with the same name, trade, horse and face, and they greet you as a friend, remember an errand you did for them and, from the third meeting, sell to you for 10% less, while new strangers keep riding out too.
- **Town crowds follow the clock:** none at night, a few early, the most at lunch and after work, with different people every couple of game hours.
  - Children are home by 7 PM, and the stablehands keep working hours.
- **City traffic and crowds** (B1050-B1053): the streets around you fill with up to 14 cars, yellow cabs and pickups (the parked-car models in all their paints), up to 32 walkers on the sidewalks and one or two riders on horseback.
  - Every car in traffic has a driver with both hands on the wheel, and the yellow cabs carry a roof sign and "CITY CAB" on their doors (B2141).
  - Sedans, hatchbacks, minivans and wagons share the streets, the curbs and the City Parking Garage with the SUVs, pickups and cabs, 13 paints among them (B2170).
  - The city's shopping street has working signals, worn crosswalks, clipped planters, mailboxes and newspaper boxes like every other downtown street (B2238).
  - Street corners are rounded, with a curb ramp and a yellow raised-dot pad at each crosswalk, and the worn yellow center lines end at the stop lines (B2172).
    - Each ramp is one pour of concrete with a joint around it, and no sidewalk joints run across it (B2267).
  - Behind a 5.5 m sidewalk with a stone edge, the city's blocks are paved in herringbone brick up to the buildings (B2173).
  - Dirt and damp gather along the foot of the city buildings' walls, so they sit in the paving (B2174).
  - The shop windows of the city buildings show real displays: kitchen goods, suitcases and books, clothes on stands, and things for the home (B2175).
  - Behind the displays stands a stocked shop with cans, bottles, books, fruit and a cash register on wooden shelves, which used to be a flat drawing (B2176).
  - Each window has a shop of its own, selling food and books, clothes or things for the home, with a name over it that fits what it sells (B2230).
  - Striped canvas awnings with a scalloped hanging edge shade the city shops, in green, red, navy or burgundy (B2179).
  - Each city shop has a painted door with glass, a kick plate and a pull handle (B2180).
  - After dark each car's own headlamps and tail lamps light up (B2170).
  - Cars, pickups and cabs show their true paint in the shade, with road dust along the lower doors and behind the wheels.
  - Every city car and pickup has a license plate front and back, made-up numbers under HORSE COUNTRY, a little grimy along the bottom (B2049).
  - Each plate sits flat on the car's own bumper, whatever the model (B2198).
  - The paint, chrome and windows of cars, trucks and buses mirror the sky, the buildings and the road, by day and by night (B2371).
  - The glass of the city's shop windows mirrors the buildings across the street, faintly from the front and strongly along the sidewalk (B2375).
  - Cars keep to the right, slow for bends, turn at the crossings (mostly straight on, sometimes right or left), wait at the line on red (each crossing has its own light cycle: east-west, then north-south) and brake for anyone in their lane, and they pass riders slowly.
  - Their wheels turn and the front ones steer, you hear their engines as they pass, and from dusk to dawn their headlamps and red tail lamps are lit.
  - Walkers in everyday and office clothes go around the block from corner to corner, cross to the next block at the corners after waiting at the curb for cars to pass, stop for you, and now and then stand a moment at a corner.
    - There are 24 different grown-ups among them, from office suits to sweaters, sports jackets and jeans, and each is met only once (B2159).
    - The people out walking keep to the streets you can look along, so a street you turn into has people on it (B2168).
    - Cars, taxis and buses turn into your street more often than out of it, so traffic passes you (B2168).
  - Nobody walks through you or your horse: a walker stops short of you, whatever they are doing, and if you stay in the way they turn back after a few seconds (B2035).
  - Many carry something in their hand: office workers a leather briefcase or a takeaway coffee, shoppers a kraft or white paper bag with twisted paper handles.
  - People walk down the open middle of the sidewalk, past the trees and benches, and keep right, so those coming the other way pass at arm's length (B2198).
  - On the 359 narrow sidewalks, where the shops reach almost to the curb, both lines fit between the shop fronts and the curb, and a child walks a step behind (B2368).
  - They slow down behind someone slower, step round anyone standing still, and wait for the light side by side at the curb, never inside each other (B2198).
  - Whoever stops for a bus waits at the curb beside the shelter (B2198).
  - Other people wait on the benches of the bus shelters (B2383).
  - Pretzel carts stand under umbrellas on the brick squares, with a seller behind the glass case and often a customer in front (B2384).
  - A mother and a father push a baby in a stroller along the sidewalks and over the crosswalks, and another stroller stands by the playground's benches (B2387).
  - Pigeons feed on the city's brick squares: they walk with nodding heads, peck, step aside for people, and fly off to another square when you or your horse come close (B2372).
  - Some of the people on the sidewalks walk a corgi, a Jack Russell or a Dalmatian on a leash, which trots to keep up and sits when they stop (B2379).
  - The plain city buildings are solid only where their walls stand, so nobody bumps into empty air under a fire escape and more sidewalks are free to walk (B2262).
  - Now and then two walkers who meet stop on the sidewalk to chat a while, one talking and one listening, and someone stops to look in a shop window for a few seconds.
  - By day about one grown-up in three has a child along, who walks beside them half a step behind, stops and crosses with them and gets on the bus with them, and children are home by 7 PM.
  - Children play at the Central Park playground: two swing high on the swings with their hands on the chains, leaning back with their legs kicking out on the way up, two ride the seesaw up and down, one climbs the ladder, slides down the chute with their arms in the air and runs around to go again, and one digs in the sandbox while a grown-up watches.
  - They hold on with closed fists around the swing chains, the seesaw handles and the ladder rails, and the climber goes up rung by rung with opposite hands and feet.
  - The playground has a green steel swing set with linked chains and rubber belt seats, a slide tower with a blue roof, railings, a ladder and a molded yellow chute, a red seesaw with saddle seats, handles and tire bumpers, and a sandbox of weathered timbers (B2219).
  - The slide tower's blue panel holds a tic-tac-toe game of nine yellow blocks on steel rods.
  - A pail, a shovel and two sand castles lie in the sandbox.
  - The playground looks used: loose gray and brown wood chips, paint chipped down to rust on the steel, a slide scuffed pale down the middle, split and weathered timbers, and bare earth under the swings and at the foot of the slide.
  - On the lawn beside the playground, two children throw a red ball to each other.
    - Soft shade lies under the tower, slide, seesaw and posts and along the timbers (B2337).
  - Bare earth is worn into the wood chips under the swings, at the foot of the slide and ladder and at the seesaw's ends, and the lawn is trodden thin around the timbers.
  - Its edge is of weathered gray timbers, and the chips are scuffed down to bare packed earth under the swings and at the foot of the slide (B1984).
  - A margin of trodden earth runs around the pad where feet have worn the grass away, and a trash can stands beside it (B1986).
  - Small groups of children also play in front of the Public Library and the City Museum with a grown-up nearby, until they go home in the late afternoon.
  - Riders walk their horses along the streets near the curb and wait for you if you stand in their way, and you can stop one to talk, buy, sell, hear the news or take an errand, as with travelers on the country roads.
  - About one city rider in four is a mounted police officer on patrol (one at a time, and too busy on duty to stop and chat).
    - The officer rides a bay or brown horse wherever the breed has one (B2211).
  - The officer wears a navy uniform coat under a fluorescent yellow vest with silver tape and POLICE across the back, navy breeches, a black helmet and tall black boots, on a horse with a navy quilted saddle cloth and yellow bands on the bridle.
  - The cloth has a yellow stripe set in from its edge, with a silver line along it, and POLICE in the back corner on each side (B2147).
  - Travelers and officers in riding helmets wear long hair tied back, so none of it stands out through the helmet.
  - Everything comes and goes out of view, only in the blocks around you, and follows the clock: the most at lunch and after work, fewer early and late, and a few cars and walkers even at night.
- **City buses and city sound** (B1056-B1057): up to three city buses (the Bus Terminal's bus, with its doors on the curb side, route sign and turning wheels) drive among the cars, slower, and stop for a few seconds at the bus shelters (glazed shelters with a bench and a blue stop sign, a backlit City Horse Market poster on each end and the bus route map inside, mid-block on about one street in three).
  - The sidewalks have street furniture here and there: red fire hydrants, slatted green trash cans, blue mailboxes and yellow newspaper boxes, each solid and set back from where people walk (B1986).
  - The sidewalks are poured concrete slabs with a brushed face, smooth troweled edges and narrow worn joints, each slab a slightly different shade with faint old stains (B2047, B2143).
  - About one sidewalk square in eleven was poured at another time and is a shade paler or darker than its neighbors (B2253).
  - The curbs are concrete too, with a rounded, worn lip and a joint every two meters (B2154).
  - Empty building lots between the city's buildings are small gardens: lawn beds with clipped hedges, flowers and a stone flower bowl, or raised flower beds along a walk, each with street trees and benches you can sit on (B2155).
    - City blocks that stood empty are small parks of four such gardens (B2207).
    - The clipped hedges are round-shouldered and leafy, with small twigs standing off them (B2215).
    - City landmarks that stand alone on their block have raised stone flower beds with trees along the sidewalk, and a bench between each pair (B2207).
    - The same beds, trees and benches run down the brick courts between the shops (B2212).
    - The towers at the city's center have trees, flower beds and benches around them too, and the two open lots beside the Downtown Tower are gardens (B2350).
    - The gardens change with the season: rust, gold and burgundy flowers over tawny grass in fall, then dry stalks, a snowy lawn and snow along the hedge tops in winter (B2157).
    - From a tower or down a long street, the gardens and the street trees stay in view to the far end of the city, in the colors of the season (B2194).
  - Wooden park benches with cast-iron ends stand at the curb on about two sidewalks in five, each with a concrete planter and a clipped shrub beside it, and you can sit on every one (B2039).
  - Red and white flowers grow around the shrub in each planter and change with the seasons (B2233).
  - Steel bike racks stand at the curb where there is room for the bicycles locked to them (B2226).
  - The bicycles have black tires, steel rims and spokes, a leather saddle and a black basket, with only the frame and fenders painted (B2263).
  - The racks are mottled gray galvanized steel (B2234).
  - Some buildings have a cafe table or two outside with a pair of chairs you can sit on (B2041).
  - By day the shade of the city's streets is lit by the light that sunlit walls and pavement throw back, so people, horses, cars and shop fronts read clearly in it (B2132).
  - The sunny side of a street stands out bright against its shade, and both are easy to see (B2302).
  - Fire hydrants, mailboxes, trash cans, benches, cafe tables and newspaper boxes show their years on the street: faded and chipped paint, a little rust, silvered wood and dust near the pavement, with the day's front page in the newspaper box (B2134).
  - Cafe menu boards are lettered by hand in chalk with the day's dishes and prices, parking meters have a dial, a coin slot and their hours, and mailboxes and newspaper boxes carry their names on every side (B2236).
  - Canvas umbrellas in cream, green, brick red or navy shade the sidewalk cafe tables, and guests sit over their coffee at some of them from 7:30 AM to 9:30 PM (B2130).
  - People rest on the city's benches during the same hours: along the sidewalks, in the parks and around the Central Park fountain (B2351).
    - Some lean back, some lean forward with their hands together, and some lay an arm along the top of the bench.
    - Each sits at one end, so the other end is free for you.
    - Nobody new sits down on a bench or at a sidewalk cafe while it rains or snows (B2356).
  - Two benches on a brick strip face the city playground, where grown-ups sit and watch the children (B2351).
  - People picnic on the lawns of Central Park and the small parks in fair weather, two to a plaid blanket with a wicker basket and sandwiches (B2377).
  - Their canvas sags between the ribs, its edge hangs in soft folds, and daylight shows through it from below (B2232).
  - City bicycles in four colors, with baskets and leather saddles, stand at many of the racks (B2120).
  - Dark suits, skirts and uniforms on the city's people show their folds, checks and pockets in the shade of the streets (B2126).
  - Boys in the city and the towns come in six outfits instead of two, and four of the grown-ups have two more outfits each, so people in the same clothes no longer stand side by side as often (B2313).
  - Street trees have real branches with gaps of sky between their leaves, and stand in soil under slotted iron grates (B2127).
  - Each street tree's crown is an egg shape of leaves, as a young linden's is, with boughs that stand out and bays between them (B2229, B2317).
  - Street trees differ in height by up to a third.
  - The streets are aged gray asphalt at its true scale, with cracks, tar seams, utility patches, trenches and oil spots scattered so no two blocks match (B2125).
  - The backs and open sides of the Main Street stores, which the bus drives past, have a stone base, steel windows with blinds and grilles, service and delivery doors under lamps, vents, gas meters and downpipes (B2122).
  - The shrubs beside the benches are clipped boxwoods of real leafy sprigs in weathered concrete tubs (B2120).
    - Each cafe table has a pale stone top in a dark green iron band on a pedestal, with a napkin holder and a small potted plant on it, and the chairs are bent steel tube with a hooped back and a round seat of wooden slats (B2076, B2242).
    - Two cups on saucers stand on each table, and a chalk menu board on an A-frame stands beside each cafe's tables (B2085).
  - The bus shelters have see-through glass held in rails, so you see the bench, the people waiting and the street through them (B1986).
    - The glass catches the sky in slanting bands and has thick green edges, rows of white dots and a little street dirt (B2235).
    - Posters show on both sides of the end walls, and the stop sign hangs beside its pole (B2235).
  - After dark the shops in the city's buildings are lit inside, their signs glow, and warm light from the windows falls on the sidewalk (B2161).
  - A lamp runs along the front of each shelter roof, and after dark it throws a soft warm pool of light on the bench and the paving (B2045).
    - The pool of light reaches from the back glass out to the curb, and the back glass itself glows under the lamp, so the whole shelter reads as lit from across the street (B2077).
    - The lamp really lights the bench and the people waiting under it at night (B2223).
  - The shelters are solid: you walk around their glass, posts, bench and stop sign, and they stand only out in the open on the sidewalk, never under a building's roof (B2034).
  - You can sit on each shelter's bench, in any of its three places, facing the street while you wait (B2064).
  - Each shelter has a modeled frame: round steel posts on bolted base plates, an arched roof of tinted panels on ribs, a slatted wood bench on steel brackets, and a stop sign with a bus on it by the curb (B1990).
  - Street trees stand in pits of bare earth along the sidewalks on most blocks (B1986).
  - Every street has a painted crosswalk of white bars where it meets a crossing, under the line people cross on and ahead of where cars stop (B1986).
  - Every crossing has traffic signals: a galvanized pole on the corner for each street coming in, with a mast arm over the lane and a signal head facing the drivers, a second head on the pole, walk heads toward both crosswalks and push buttons (B2056).
    - The lamps change with the same light cycle the cars obey: green, amber for its last few seconds, then red.
    - The walk heads show the walking person at the start of the green beside them, then a flashing orange hand, then a steady hand.
    - People wait at the curb until the walking person shows, and cars stop with their front at a painted stop line behind the crosswalk, where they used to stop over it.
    - A green name blade on each mast arm names the street drivers are about to cross: the avenues count up eastward from 1st Ave (2nd, 3rd and 4th Ave cross Main St, as the signs there say), and the east-west streets have names such as Market St, Union St and Oak St.
    - Two of the poles at each crossing carry a street light on a curved arm, which lights the crossing after dark (B2210).
    - The shopping street's crossings have them too (B2238).
    - The poles are weathered galvanized steel, and a sign over each push button shows a walking person, an arrow and what the button is for (B2239).
    - Each lamp has a cutaway hood, deep over the top and cut back at the sides, and the lit lamp lights the inside of its hood, so a signal reads as red, amber or green from the sidewalk as well as from the lane (B2074).
  - Parked cars and pickups line the city's curbs, facing the way traffic goes on their side, with a gap here and there (B2065).
    - They stand along the curbs all the way down the street and can be seen from the towers, each in its own shape and color (B2195).
  - None stands within 6 m of a crosswalk, at a bus stop, by a fire hydrant or at a hitch rail, and each is solid, so you walk and ride around it.
  - They are there when a street comes into view and never appear or vanish while you watch.
  - City riders keep a little nearer the middle of their lane, clear of the parked cars.
  - City cars light their red brake lamps when they slow down and while they wait at a light or in a line of traffic, and put them out as they pull away (B2058).
  - City cars blink their amber turn signals, front and back on the side they turn to, for the last 35 m before a turn at a crossing and through it (B2060).
  - City buses light their brake lamps and blink their turn signals too, and a bus signals right as it pulls in to its stop and while it stands there (B2083).
    - By day a bus's windows keep the sky's reflection and a faint view of the seats and riders inside on its shaded side too (B2086).
    - The side windows show clear glass all the way along, with seams between the body panels and road dirt low on the sides and behind the wheels (B2108).
    - Buses and cars have soft shade under them on the road (B2108).
    - The road is dark right under them and a softer ring of shade lies beside them, so they stand on the street in a tower's shadow too (B2321).
  - Each car blinks at its own beat, 90 times a minute, and only the amber lenses light, while the brakes light only the red ones.
  - After dark, city cars and buses throw a soft pool of headlight on the road ahead of them (B2059).
  - After dark the headlights of cars and buses coming toward you glare with a soft halo, and their tail lights glow red (B2408).
  - The lit lamp of each traffic signal has a soft glow of its own color after dark.
  - Headlights, tail lights and signals shine softly on the asphalt at night, and more in the rain.
    - The light picks out the stones of the asphalt (B2304).
    - Street lamps have a small, soft glow around the lamp, and their light on the ground leaves the paving showing (B2304).
  - The streets have iron manhole covers in the lanes and dark oil stains where cars wait, and the sidewalks have steel utility hatches and grimy stains here and there (B2037).
  - Steam drifts up from some of the manhole covers (B2390).
  - People ride bicycles along the streets by day, pedaling, leaning into turns and standing with one foot on the ground at a red light (B2392).
  - American flags hang from poles over some of the shops and stir in the wind, with the sun shining through the cloth (B2394).
  - The city repairs its streets here and there at the curb: an open manhole behind a yellow guard, a heap of earth and a wheelbarrow stand between striped barricades and a row of cones (B2395).
  - Horse-drawn carriages wait at the curb beside Central Park from 9 AM to 9 PM in dry weather, their lamps lit after dark, each with a horse in harness and a driver in a top hat (B2430).
  - You can sit on a carriage's passenger seats from the sidewalk (B2430).
  - After dark the city's lights glow in the haze over its streets, and only the brightest stars show there (B2432).
  - After dark, three small lamps on curved arms light the name board over each shop window on the city's side streets.
    - Two workers are there by day, one of them leaning on a shovel, and traffic passes beside them.
  - Dirt gathers in the gutters along the curbs, and the wheel paths down each lane are worn darker (B2048).
  - Worn white lines mark the parking places along the curbs, and every bus stop has a painted box with BUS STOP in it.
  - Cast-iron storm drains sit at the curb: a slotted grate in the gutter and an iron inlet in the curb's face, and the street lamps light them at night.
  - The sidewalks are worn by use, with trodden gum, drips, stains, grime along the curb and a paler line where people walk (B2103).
  - The cracks and tar seams in the streets are thin, broken and worn gray by tires, and the gum on the sidewalks is small and faint (B2200).
  - City street trees and clipped planters are a dull, dusty summer green, and keep their own fall gold, blossom and snow (B2200).
  - The playground's paint is chipped in clusters, from pinheads up, with rust only in the biggest chips (B2200).
  - Benches, planters, bike racks, hydrants, trash cans, cafe tables and walking people have soft shade where they meet the paving, in the sun and in the shade of the buildings (B2103).
    - The wheel paths stay a faint dark wear at any distance and thin out toward each crossing (B2082).
    - They are about a meter wide with soft edges, and oil darkens the middle of the lane where cars wait at a crossing (B2335).
    - The asphalt is a plain weathered gray, no longer bluish (B2357).
  - The crosswalk paint is worn: grimy at the edges, cracked, smeared dark where tires run and worn through to the asphalt under the wheel paths (B2017).
    - It wears off in fine flecks that follow the stones of the road, most in the wheel paths, and the street's own asphalt shows through (B2278).
  - The buses and shelters are solid from every side, with round wheel arches and wheels set at the edge of the body.
  - The buses have a modeled body with rounded corners, windows set flush in a dark band, glazed double doors, headlamps, turn signals, tail lamps, a grille, bumpers, wipers, mirrors on arms, a roof cooler and wheels with rims, hubs and bolts (B1984).
  - By day the bus windows are tinted glass that mirrors the sky and the street, with the seats, poles, riders and driver showing faintly behind it.
  - The front of each city bus has twin round headlamps that light up after dark, a three-part bumper with a rubber strip, a license plate, and a bike rack folded up against it (B2275).
  - Through its windshield and back window you look down the whole lit bus, with the ceiling, the aisle and the riders getting smaller toward the far end (B2345).
  - From the sidewalk at night the riders sit inside the bus under its lit ceiling and slide behind the window posts as it passes (B2348).
  - After dark the windows are lit from inside and show the same seats, riders and driver, and the amber route sign over the windshield reads "12 City Loop".
  - About one walker in four who passes a shelter stops there to wait for a while.
  - When a bus pulls up, people waiting nearby walk up to the doors and get on, and now and then one or two step off and walk away along the sidewalk.
- **Riding the city bus** (B1547): walk up to any bus shelter, tap Take the bus, and pick a city landmark from the list, which gives the length of each ride.
  - A bus comes up the street to your stop and waits for you to tap Get on the bus.
  - It drives there along the real streets, in traffic and at red lights, and the top of the screen names the next stop.
  - You sit down in a window seat near the back, with the whole bus ahead of you, and Outside view shows the ride from behind the bus instead (B1672).
  - The seats have molded backs with a screwed-on panel, woven blue cloth with small gold and pale blue diamonds, and round yellow grab bars, all a little worn (B2108).
    - The grab bars and the corners of the seats are smoothly rounded, even the ones right in front of you in the window seat (B2149).
    - The seats' gray shells curve smoothly over the top, lit evenly all the way around (B2266).
    - The seat cloth's woven diamonds are sharp up close, and the poles and grab handles are shaded smoothly all the way around (B2202).
    - The seat cloth's woven diamonds keep their shape on the sides of the cushions too (B2362).
  - The bus has a real inside: rows of blue seats with gray shells, yellow poles, hanging straps, ceiling lights, picture cards over the framed windows, two doors, a route map and a lit sign at the front.
  - A driver sits at the wheel, and up to eleven riders sit on the seats or stand holding a strap (fewer on 3 GB devices).
  - At night the inside is lit by its warm ceiling lights alone.
  - Drag a finger to look all around, inside the bus or out.
  - Inside, a ribbed rubber runner lies down the aisle and the molded seat backs wrap around a little at the sides (B2044).
  - Tap Stop the bus to get off at the next stop on the way instead.
  - You step off onto the sidewalk facing the landmark.
  - Rides are free, and a horse you left at the curb stays there.
  - The city has its own sound: a traffic hum (a CC0 street recording) that fades in as you reach the blocks, a softer one at night, and a horn now and then by day.
  - On 3 GB devices the pools are smaller (10 cars, 22 walkers).

- **Dressed for the season:** in fall the townsfolk wear work jackets, and long pants over shorts; in winter they wear puffer and wool coats outdoors and jackets indoors (B1914).
  - The clothes are fitted to each person's body and move with them.
  - Every jacket and coat has a stand collar, open and low at the front.

### World
- The Observation Tower in the city takes you up to see the whole world (B1520).
  - From the deck, pastures read as a dull olive in drier and lusher patches rather than one bright green, and far roofs, streets and paved blocks are weathered in patches rather than one flat color.
  - Far city buildings have dark glass windows that catch the sky at a slant, each pane a little different, pale floor lines and walls darker toward the street (B2073).
  - Their roofs have air conditioners, vents and water tanks here and there (B2041).
  - Take the elevator in its ticket hall to an open deck 212 meters up, walk all the way around behind a wall of clear glass 3 meters tall that nobody can jump over, and take the elevator down again.
  - From up there the whole world lies in front of you, in the colors of the season: the woods, roads, towns, mountains, the desert, the snow country and the sea.
  - The countryside shows in fine detail all the way out (B1731): every one of its more than 300,000 trees stands where it grows, with its shade on the ground;
  - every road, path and field edge is sharp, the pastures have lush hollows and dry rises, and the light picks out each fold of the hills;
  - farmhouses, barns, silos, fences and whole towns have their real shapes and colors.
  - Only the farthest land fades into the haze of a clear day.
  - Rock bluffs in pale and dark bands, with ledges, buttresses and gullies, close the city in on the north and east, and pine woods climb the mountain to its north-west.
  - Boards on the rail name what lies that way, such as your ranch, the high peaks and the sea.
  - Four benches let you sit and look, and after dark the far windows are lit.
- An **exhibit on how this game was made** fills a floor of the Observation Tower, about 300 feet up (B1717).
  - The elevator asks where you want to go: from the ticket hall, the exhibit or the deck you choose either of the other two floors.
  - Stairs also lead from a door in the ticket hall to the exhibit.
  - The round room has an oak and stone floor, tall windows over the city and the countryside, picture lamps, and leather benches to sit on.
  - Eight panels around the elevator tell the story by date, from the four words of November 10 to today.
  - Fourteen panels on the walls explain the idea, the game engine, the models, the breeds, the gaits, the people, the map, the land, the drawn look, the city, the sound, the tests, how a build reaches your phone, and whose work to thank.
  - The welcome board, the first wall panel and the timeline tell who made it: A Horse Chapter was created by a 10-year-old and her dad, from the inspiration and ideas she came up with (B1888).
  - Two big boards welcome you and show the game in numbers.
  - A life-size paint horse stands in four steps: bones inside a wire net, clay, coat and finished.
  - Eight small horses show one gallop stride, moment by moment.
  - A table holds the whole world in relief, 3,000 times smaller, with flags on the ranch, Wild Oaks, the city, the sea city, the desert and the tundra.
  - The city's clock tower stands as bare edges, as clay and as brick and slate.
  - You can sit at a desk with the code and the ranch on its screens and the first pencil map beside the keyboard.
  - A PC, a tablet and two phones show the game, and a rack of samples shows the coats and grounds up close.
  - Near a panel, the Read button opens it over the whole screen, so its words are easy to read on a phone.
  - Close, under or beside the picture, takes you back to the room.
- A **large world** (about 5.6 miles across, about 31 square miles) around the ranch, laid out from the user's map, built from terrain tiles about 2,000 ft across.
  - See [`docs/world-map-guide.md`](docs/world-map-guide.md).
- **Wild Oaks**, an American country town close to the ranch, without walls, laid out on streets: Main Street and a cross street run straight on from the four roads and meet at a round cobbled town square with the fountain and a brick clock tower.
  - Its name shows on the map, on the road signs that point to it, and in what shopkeepers, travelers and tasks say.
  - The shops (storefronts with false fronts, big name boards each in its own lettering and paint, striped awnings and goods out front) face Main Street from both sides, with sidewalks and street lamps; homes you can walk into, in eight paint colors, face the cross street and two back lanes.
  - Inside, each home has plastered walls in its own soft color, some with wood paneling below, and a white ceiling between dark beams.
  - Main Street and the cross street are paved, with curbs and concrete sidewalks; the homes have white picket fences around their back yards, vegetable beds and shade trees.
  - Two more shops stand on Main Street, past Mark’s and Ray’s on the way to the show grounds (B1920, B1921).
    - Ethan’s Farrier Shop, in barn red, sells what Finn’s Farrier in the city sells: horseshoes, nails and hoof care, with tools on the wall boards and anvils on the floor.
    - Elise’s Bakery, in pale blue with a striped awning, sells what Bea’s Bakery sells: loaves, buns and pastries on racks and tables, on a checkered floor, and opens at 6 AM.
    - Each has its keeper behind the counter, its own painted name board, an OPEN or CLOSED sign that follows its hours, a hitching rail and a planter out front.
  - The sidewalks have hitching rails in front of every shop, water troughs by the horse shops, flower planters, benches, mailboxes, street trees in iron grates and geraniums by every front door; the paving narrows into the dirt roads at the edge of town.
  - The street trees are small ones with a clear trunk and a narrow crown, so they stay over the sidewalk and leave the road and the houses in view (B1836).
  - Pickups and a few cars are parked along the curbs, green street name signs stand at the corners, with fire hydrants, trash cans and a line of wooden utility poles and wires behind the lanes;
  - the streets have manhole covers, storm drains and patched asphalt;
  - road signs show Horse Crossing and Speed Limit 15 on the roads in, Yield at the square, Stop at the lanes and Horse Parking by the hitching rails.
- **Four neighbor farms** with their owners, one **show grounds** east of town with the **dressage arena**, **jump ring**, **racetrack** and **barrel pen** side by side on an avenue, a **beach**, a **gem mine**, forests and a dark forest.
  - Each neighbor's farmhouse can be walked through, upstairs and down, with wood floors, painted walls, furniture you can sit on, a lit fireplace, lamps and doors that open (B1763).
  - The wall colors differ from your own house.
  - Their barns have a tack room and a food room fitted out like yours, with saddles, bridles, feed, hay and lamps (B1841).
- A **city** in the northeast, a **desert** in the southwest and a **tundra** in the southeast.
- A **hidden underwater city** in the northwest, about 115 ft down.
  - Nothing shows from the surface; you find it only by exploring the caves: there are seven around the world, and just one of them goes through.
  - Its own cave leads back.
- **Signposts** at road forks, and landmarks you can see from a distance.
- **Winter village and desert village**: a snow-roofed village at the end of the tundra road with Greta's General Store, and an adobe village on the desert sand with Diego's Trading Post.
  - Each has homes you can enter, people living there, and is an unnamed map marker until you visit.
  - Both are laid out along streets like the small towns: the winter village's homes face one snowy street, with the store and a campfire common halfway.
  - Deep soft snow lies over the shingles of Winter Village's roofs, with icicles on the eaves (B2366).
  - In the desert village a packed dirt main street runs on from the road, with a cross street halfway and lamps at the intersection.
  - Its streets run out into the sand instead of stopping, and no yard wall blocks a side street (B2366).
  - Its streets are one sheet of earth that thins out over the sand, edged with single field stones and worn by wheels and hooves.
  - Its homes are earthen, with rounded corners, flat roofs, round roof beams that poke through the walls, painted shutters and a pole shade over the porch, and some have a second story with a roof terrace and a ladder.
    - The streets are packed earth a shade darker than the sand, with ragged edges, two broken wheel ruts, hoof-worn patches and wandering, broken rows of edging stones, and the cross street ends at the last lots.
    - Its six homes and Diego's Trading Post stand on lots along the main street, each facing it, with a hitching rail at the store and barrels on the open lot.
    - The Oasis track goes on from the far end of the main street.
- **City market**: a market square one street southwest of the city center with walk-in stores for clothing (Nora's), horse tack (Owen's), horse feed (Ida's) and a diner (Leo's).
  - You can drive the truck there by road.
  - The city stores' ceilings are a light warm white, as in a well-lit store, with the hung tile grid showing in the working stores and the clothing store.
  - Gus's candy racks hold each product in its own open cardboard tray, with packs a little uneven and a few already sold.
  - Nora's Clothing has rails of coats, shirts and jeans along the full length of both side walls, under shelves of shoe boxes, with tall mirrors between them.
  - The other city buildings have real shopfronts at street level: shop windows set back between piers over a low base, a lit shop inside with stocked shelves, sign panels over the side windows, and framed glass doors and hanging blade signs along the front under the awnings.
  - Their shop floors are cut stone, and the walls above have stone window sills and heads, corner stones, a belt over the second floor and brackets under the cornice that stand out and throw real shadows; the glass towers have metal fins.
  - Their flat roofs are seamed tar roofing behind stone parapets, with a stair house, a machine house and its duct, air conditioners, vents, a roof hatch and an aerial, and the brick ones carry wooden water tanks with hoops and a ladder.
  - The iron fire escapes have open bars you can see through, railings, stairs with treads and a drop ladder.
  - Air conditioners stand in some of the apartment windows, each with a grille and a bracket (B2388).
  - Each of them has four levels of detail, down to a simple outline across town, so the hundreds of buildings in view from a street stay light on phones.
  - The glass towers mirror the sky and its clouds by day, and show lit offices at night.
  - The windows of the other buildings catch the sky too, and the tall brick buildings are a darker brown brick than the low ones.
  - Their brick is laid in small, straight courses with a row of header bricks every sixth course, so it still looks like brick from the sidewalk (B2197).
  - Three kinds of shops stand behind their street windows, a pantry, a clothes shop and a home shop, each with its own signs and window displays.
  - City sidewalks have a pale curb and a strip of small cut granite blocks along it, where the lamps and trees stand, instead of one wide bare slab (B2237).
- **Caves to explore**: the six side caves open into caves under their hills, about 285 ft deep, with winding passages wide and high enough to ride through, two or three chambers, rough, fractured rock walls with ledges over uneven gravel floors, iron lanterns hanging along the walls, knobbly stalagmites and stalactites, scree along the foot of the walls, shallow puddles, and clusters of quartz crystals.
  - Inside you hear water dripping close by and your steps echo off the stone, while the world outside goes quiet.
  - Some have side branches that end in small grottos, and some have gem veins to chip with a pickaxe (a good chance of a gem; they grow back).
  - Mossy Cave keeps its passage to the sea city.
  - The chambers hold formations off the riding line (B672, B524).
    - Columns stand floor to roof where a stalactite met its stalagmite, thick at foot and head and narrow at the waist.
    - Fallen blocks lie in heaps at the foot of the walls, groups of stalagmites stand beside them, and clusters of thin stalactites hang over the sides of the chambers, always above a rider's head.
  - Water stands in hollows in the floor of every cave, the Gem Mine and the Old Quarry's gallery (B1924).
    - Each pool is sunk into the rock, darker toward its middle, with a wet, darkened brim that fades out to dry stone.
    - Slow ripples cross it, a drip sets rings spreading now and then, and the lanterns show in it as broken glints; it mirrors the dim roof, never the sky.
    - You wade through; the pools keep off the rails, the lanterns and the works' furniture.
  - The quartz grows in clusters: a few big points leaning apart, smaller ones around them and a crust of little ones on a bed of rock, cloudy at the root and clear toward the tip (B1923).
- **The Gem Mine** is a big mine you walk or ride into, in a rocky hill behind the headframe on the city road.
  - Two open iron wheels with spokes carry the ropes at the top of the headframe (B1843).
  - Its portal is a heavy timber frame with a double header beam and knee braces, a GEM MINE board hung over it, and dressed rock walls either side where the face was cut back, with heaps of waste rock (tailings) tipped beside the yard.
  - A timbered adit runs about 240 ft into the hill and gently down, with a post on each side and a cap across every 8 ft, lagging boards overhead, rails on sleepers and ore carts.
  - It opens into two big stopes (worked-out chambers) with spare timbers, powder crates, a water barrel and a tool rack, and three cross-cuts lead off them to smaller stopes.
  - Iron lanterns light the drifts, and four more on posts around each big stope light its walls.
  - Sixteen gem veins glint in the walls: stand at one and tap **Mine the rock** to mine it for crystals and a good chance of a gem, which go in your bag.
    - Each vein is a cluster: a few large gems with small gems and milky quartz around them on a bed of rock.
    - A vein is worked out for two game days, then refills.
  - Seven more ore rocks lie in the mine yard (they used to sit 850 m away, at the mine's old spot from before the world grew).
- **The Old Quarry** can be explored on foot or on horseback, from the bottom of its pit to its highest bench.
  - Its faces are pale cut stone in beds, with seams, drill marks and water streaks, and broken gray rock lies below them (B2333).
  - Its benches are long drilled faces of real cut stone with fine joints and seepage stains (B2355).
  - The top of the quarry's wall runs down evenly with the hill, and the edge of the pit is bare dusty stone (B2429).
  - Fresh stone deep in the pit is paler than the weathered wall above, and broken stone lies at the feet of the faces (B2429).
  - The gallery's entrance, the waiting blocks and the derrick's load are chipped, hand-split stone.
  - A ramp winds twice around the wall of a pit 72 ft deep, past a bench half way down, under a timber derrick.
  - The yard and the pit's floor are bare stone and dust, with sawn blocks waiting to be hauled up.
  - Three haul ramps climb the stepped rock face from bench to bench, 70 ft up.
  - A portal of cut stone leads into a lantern-lit gallery under the hill, with rails, two high sawing rooms and side headings.
  - Granite, limestone, slate and flint lie about the yard, the pit and the gallery, and crystals grow at the far end (you need a pickaxe for those).
  - The gallery's walls are the quarry's own pale bedded stone (B1923).
    - A flat car stands on the rails in each sawing room, with flanged wheels on the rail heads, a plank deck and a quarried block roped down on two bearers, drill marks along its split faces.
- **Mining needs a pickaxe**: buy one for 60 coins at Mark's Equipment in town (Greta's and Diego's general stores sell it too), or a diamond pickaxe for 4 gems that finds a gem at every mine rock.
  - Without one, the button at a vein says **Need a pickaxe** and tells you where to buy one.
  - With one, the rider holds the pickaxe in the right hand at a vein, and mining swings it with both hands, up over the shoulder and down onto the rock twice.
- **Small towns** along the long roads: Pine Hollow, Copper Creek, Maple Ridge, Dry Wells, Bluebell, Gull Harbor (a fishing village with a harbor),
  - Eastfield (a market town on the east road),
  - Fernhill (on the north road),
  - Juniper Junction (a rail stop with a depot on the south road), Sagebrush (on the mesa road) and Westport (a fishing town with a harbor on the west coast road),
  - each laid out along streets like a real little town: a main street runs on from the road, with homes facing it from both sides, one or two shops side by side (a general store, and a bakery, diner, tack shop or café), lamps, mailboxes and fenced back yards,
  - with some closed by a house at the street's end (Maple Ridge, Dry Wells, Sagebrush) and some with a side street of homes (Bluebell, Eastfield, Fernhill),
  - and across from the shops a common of its own: a cobbled square with a fountain and a paved street in (Pine Hollow),
  - a village green under a big old shade tree (Copper Creek),
  - a windmill watering stop with troughs and hitch rails (Maple Ridge),
  - a dirt crossroads with hay, barrels, a signpost and lamps (Dry Wells) or a flower garden (Bluebell).
  - Flower pots, planters, a hay corral and parked pickups fill out the middles.
  - A worn lane runs around the middle with a trodden walk to every front door, shade trees grow between the houses, and each has a lane in from the road and a name board.
  - Every shop has its own room and stock, homes have fenced back yards with gardens, and pickups park by the stores.
  - The homes in every village and hamlet have windows on all four sides, upstairs and down, and white gutters along both eaves with downspouts at the corners that run onto splash blocks at the back and onto the porch roof at the front.
  - Each shows on the map once found.
- **City Main Street**: all the city stores line one shopping street with sidewalks and lamps, two rows facing each other: tack, feed, farrier, clothing, gifts, jeweler and bookshop on one side; vet clinic, grocery, bakery, café and diner on the other.
  - The city's stores are real city buildings, bigger than the town's and sized to the trade, standing wall to wall with plate-glass storefronts, a sign band and cornice, and two to six floors of offices and flats above.
  - Gus's Grocery is a supermarket with aisles of shelves, a produce row, hanging aisle boards, a pale vinyl floor and two checkout lanes with belts, registers and candy racks of small packets by the doors, Ida's Horse Feed is a farm supply warehouse with a loading dock, Vera's Vet Clinic is a two-floor animal hospital and Leo's Diner is a full-size diner.
  - The grocery's hanging aisle boards are lettered on both faces (Canned Goods, Dairy & Eggs, Bread & Cereal, Snacks & Candy), and its bottom shelves hold jugs, crates and family packs instead of plain blocks.
  - The candy racks at its checkout lanes are stocked in facings, runs of one product with one wrapper, and each lane's number sign is a framed light box.
  - Owen's Tack, Nora's Clothing, Jade's Jewelers, Ben's Books, Gwen's Gifts, Bea's Bakery and Cal's Café are four- to six-story brick, stone or tile shop buildings, several with iron fire escapes and rooftop water tanks, and Finn's Farrier has a shoeing bay door.
  - Inside, each ground floor is a full shop floor with rows of display tables, more pendant lamps and wider lighting.
  - Jade's Jewelers has glass showcases on dark wood cabinets with brass rims, rings, watches and necklaces on blue velvet inside, two glass towers on plinths, a red runner from the door to the counter on a dark oak floor, and a brass chandelier with two rings of lights over the runner.
  - Bea's Bakery sells from oak-based glass pastry cases holding trays of croissants, buns and cakes, with loaves on the wall racks, two oak bread racks of slanted bins, chalkboard menus above the back shelves, a two-tier cake stand and flour sacks, on a warm oak floor, and a row of bistro tables by the windows lets you sit down with a pastry.
  - Owen's Tack is a saddlery, with pairs of saddles on stands on low wood platforms between oak A-frame racks hung with saddle blankets in red, blue, green and leather brown, on a dark plank floor.
  - Ben's Books is a real city bookshop, with tall double-sided oak bookcases full of books on an oak plank floor, display tables of new books by the windows and a reading nook of leather armchairs and a lamp at the back.
  - Gwen's Gifts sets its gifts out on round white three-tier display stands with gold edges, with wrapped gift boxes in colored paper and ribbon bows among the vases, bowls and candles, on an oak plank floor under rose walls.
  - Gwen's Gifts sells gift tins of horse treats, sugar cubes and apples and keepsakes (a brass horse figurine, a framed horse print, a city snow globe, a wind chime and a candle),
  - Ben's Books sells four books and Jade's Jewelers sells a horseshoe pendant and a horse-head brooch, all kept in the bag's Keepsakes.
  - All 20 shops and the three food counters of Westgate Mall sell things: walk in and press Shop (open 9 AM to 9 PM, like the mall).
    - The Saddlery has five things for horses that no other shop has.
      - The endurance trail set makes your horse hungry and thirsty half as fast on a ride.
      - The all-round show set gives half of every show set's lift.
      - Trail hoof boots make every gallop 3% faster, a fly bonnet makes your horse a little calmer as you ride, and a fleece stable blanket keeps stalled horses from getting hungry as fast.
    - Boots, Shirts, Jeans and Hats open the clothes screen with just that kind of clothes.
    - Toys, Phones, Sports, Candles, Tea, Photo, Art, Music, Optics, Candy and Cards sell 24 new keepsakes and treats, from a guitar to a rocking horse, each with its own picture.
    - Treats, Books, Gifts and Cafe sell what the city's own shops of that kind do, and the food court serves pizza, tacos, noodles and salad.
  - The Lantern District's eight shops sell things: walk in and press Shop (open 10 AM to 10 PM).
    - Paper and lotus lanterns, jasmine tea, noodles and dumplings, lantern tales and an ink print of a horse, herbs for the garden, blue bowls and clay ponies, honey cakes and sweet buns, and floating candles.
  - The Market Hall's ten stalls and its café sell what they show: fruit and vegetables, flowers and flower seeds, cheese, bread, fish, honey, eggs, spices and herb seeds, and grilled sausages.
  - The department store sells perfume, jewelry and gifts, and its clothes, shoes and hats open the clothes screen.
    - Its tea room at the back serves jasmine tea, iced tea, pie and honey cakes.
  - The city's cafés, snack bars and stands sell too, in the hours of the place they are in.
    - The Old Horseshoe tavern, the Park Café, the Arena Café, the cinema, the ice rink's cocoa stand, the pool, the Sports Center, the bus terminal and the tower lobbies serve food and drinks that give you energy.
    - The TV Tower, the station newsstand and the City Museum sell souvenirs, books and a real ammonite fossil.
  - Nora's Clothing hangs its stock on double chrome rails of shirts, coats and jeans between low display tables, with dress forms in smooth wool, plaid and leather dresses on round oak plinths by the windows, on a pale stone floor.
  - Leo's Diner has red leather booths with chrome-edged tables on a checkered floor, and chrome stools along the counter.
  - Vera's Vet Clinic is a city clinic and pharmacy, with white steel shelving bays of medicines, stainless exam tables with stools and a waiting row of benches by the windows.
  - Cal's Café has round bistro tables on iron pedestals with bentwood chairs and glass pastry cases of cakes and croissants by the windows, a chrome espresso machine and grinder on the counter and chalkboard menus over the back shelves, on a tiled floor.
  - Ida's Horse Feed stacks its sacks in blue steel pallet racks with red beams, two levels high, between floor stacks on a sealed concrete floor, and stacks of hay bales on pallets with chalk price boards stand inside the doors.
  - Finn's Farrier is a farrier's trade supply, with steel shelving bays of horseshoes and cartons and anvils for sale on banded oak stumps, each with a horn, a waist and a hardy hole, on a sealed concrete floor under rows of glowing ceiling panels.
  - Their ceilings are flat and plastered with a crown molding, and the supermarket, feed warehouse and vet clinic have rows of glowing ceiling panels.
  - The walls show their age, with soot, rain streaks and dirt on the brick, stucco and concrete, and a dark stone plinth runs along the foot of each storefront.
  - Their upper floors have real windows set in brick, render or stone, with frames, sills, lintels and glass that lights up at night, brick string courses, rain downpipes and a few window air conditioners.
  - Street trees in grates, flower planters and crosswalks line it.
  - Cars and pickups in different colors are parked along both curbs, and its corners have traffic signals, street name signs, hydrants and trash cans; the city buildings have cornices, shop awnings, rooftop air conditioners and iron fire escapes.
  - Behind the street-floor windows of the plain city buildings you look into a shop with real depth: window displays (crates and a sign on an easel, goods on pedestals, a table of boxes with a plant, dress forms) stand on a wood floor behind clear glass in a storefront frame, in front of stocked shelves, a counter and pendant lamps (B2088).
    - Each of those shops has its name painted on a board over the window, or a hanging sign that says what it sells (B2088).
  - The Grand Hotel stands by a fountain at its end, eight stories of brick with a marquee over the door and flags over the lobby; a night costs 15 coins.
  - Its lobby has a pale stone floor, dark oak paneling with a brass rail, cushioned sofas on red rugs with gold borders and a red runner to a paneled reception desk with brass lamps.
  - Its lobby has a reception desk with two clerks and a key board behind it, brown leather Chesterfield sofas and armchairs with brass nailheads and buttoned backs on rugs, columns, potted palms, six two-tier brass chandeliers with open rims and a lit drop under each, and a brass luggage cart.
  - The Crown Hotel (20 coins) and the City Horse Market's bunkhouse (10 coins) also put you up for the night.
- **City Horse Market grounds**: four city blocks behind a board fence on a stone footing between brick piers with lamp globes, and a timber gate with the market's name, iron horseshoes, carriage lanterns and open wrought-iron gates, where the country road ends.
  - Inside: the market office (where you buy),
  - a brick sale hall with brick piers, a round gable window and tall sash windows across its front, timber porches with lamps over its side doors onto the drive, marked SALE RING and OFFICE, limewashed inside with a whitewashed board ceiling and a packed earth floor, lit by bright hanging lamps and a row of high windows down each side, under a roof with clear panels along the ridge, with a sawdust auction ring, tiered stands split by an aisle from the doors, with boarded backs under an iron guard rail and a green SALE RING sign hung over the aisle, where townsfolk sit watching the sale from 8 AM to 8 PM and turn their heads as they talk, the auctioneer's box and the sale board, two red board stable barns on stone footings, with barred stall windows, board hayloft ceilings and 48 stalls behind hinged doors on posts, four paddocks of dry, trodden grass with hay feeders, ribbed galvanized stock tanks with float valves and green hoses, and a three-sided run-in shelter each, a fenced try-out arena with a course of show jumps (verticals, an oxer, a painted wall and a cross-rail) and a covered viewing stand, a round pen with a hoof-worn track inside its steel panels, a raised viewing bench and a mounting block, the board-and-batten farrier and vet shed with its forge chimney, anvil and tool rack, an open pole hay barn whose bale stack steps down toward the front, covered wash racks with rubber-matted bays, hose booms and a deep sink, where a horse is often being washed (the three open sheds have board-lined roofs),
  - a bunkhouse with a railed porch, rocking chairs and window boxes, and bunk beds inside, where a night costs 10 coins, steel wheelbarrows of hay, latched feed bins with name plates, loaded hay wagons on spoked wheels and a muck heap by the farrier's shed, and parked trucks hitched to horse trailers in white, bare aluminum and dark green, with round tires on steel rims and arched fenders.
  - Down the drive between the sale hall and the barns, traders sell tack, feed, blankets, boots and ropes from striped canopies, with barrels, benches and hitching rails with water troughs, where some of the horses for sale stand tied.
  - Its sixteen horses for sale stand around the grounds, each with a card when you walk up.
  - Traveling there from the map brings you to the front gate, facing in.
- **Far trees** are drawn as tree cards, so no gray slabs stand on the horizon.
  - Trees too far off for real shadows still throw one: a soft patch in the shape of the crown and trunk lies on the ground, pointing away from the sun (B2093).
  - Between the full trees near you and those cards stands a light tree model, so a tree on the next hill keeps its round crown (B1843).
- **Homesteads to stay the night:** twenty small farms along the far roads, each with the people who live there, a house, a shed and a paddock.
  - From 5 PM you can pay 5 to 15 coins at the door to stay the night instead of riding home; you wake there in the morning and your horse has been fed and watered.
  - On the map each is an unnamed marker until you visit it.
- **Caves in sight of the road:** each of the six side caves stands about 280 ft from a road with a path leading to its mouth, and counts as found only when you reach it.
  - The floor inside every cave mouth is level all the way to the cave beyond, with no ledge or step where the mouth meets the cave, so you can walk or ride straight in.
  - The mouth's tunnel is lined with the same rough rock as the cave inside.
- **Hills and caves**: rolling hills across the open country, and each cave mouth sits in a rock face at the front of its own hill that a horse can climb from the sides.
  - The tundra's slopes are gentler, and horse and rider keep their feet on the ground going downhill.
- **Camping**: far from the ranch you can pitch a tent and a campfire wherever you are for 100 coins and sleep there until morning (button from 8 PM, in the action column above the riding buttons, Dressage included, where "Stay the night" also shows at a homestead;
  - in the city the same place says "No camping in the city: find a hotel").
  - Every campfire, yours, a traveler's or one at a camp out in the world, is a ring of smooth, rounded fieldstones with unbroken rock grain around charred round logs whose burned ends glow like charcoal, on a bed of dark coals that glow orange only in their cracks and a few hot lumps, and a few soft-edged glowing flames, red-orange and see-through at the edges around a yellow core, the middle one nearly half a meter tall over the logs, each orange tongue around a yellow core and a white-hot heart, each one stretching and leaning on its own like a real fire, with bright sparks flying up and a thin, see-through trail of blue-gray smoke that leans with the air, curls, swells and fades as it rises, and the fire you pitch throws a warm, flickering light.
  - The flames have soft edges with no square glow around them, and the sparks are small.
  - There is no camping in the city: there, the same spot in the column tells you to find a hotel instead.
  - There is no camping in a town's streets either: ride out a little way, past the last shop.
  - Nor is there inside any building, in town or out in the country.
  - That line shows only outdoors, never while you are inside one of the city's buildings.
  - At midnight, if you are far from home, the game asks whether to camp or go home to bed for free.
- **World map screen** (Map button): the land stays fogged until you explore it, but every landmark is marked from the start without a name, so you can see there is something to find.
  - Wild Oaks is on the map by name from the start of a new game (B1887).
  - **Go to my ranch**, under the map, takes you and your horse straight home (B1891).
  - Where you have explored, small horseshoes show where the wild herds are at that moment; you can't travel to them (B1892).
  - Go there and it gets its name, turns gold and becomes a place you can travel to: every farm, homestead, village and cave, and in the city the market, the horse market and the hotel (every place counts as found within about 165 ft, in view; a region when you ride into it).
  - The seven caves have their own marker, all alike.
  - Names of places that sit close together no longer stack: a name that has no room under its marker moves above it or to one side, and only when every side is taken does it wait in the short list a tap on the crowded spot opens.
  - The map zooms and pans: pinch it or tap + and -, and drag it to look around, so crowded places such as Wild Oaks and the city get room for their names.
    - Zoomed in up to eight times, every place found shows its name.
    - Your ranch and Wild Oaks always show their names, even among the squares around them, and a crowded name can sit a line further out.
- **The sea city you can walk into:** every dome and tower of the hidden sea city has a real doorway, tall and wide enough to ride through, and a plastered room inside lit by glowing pearls and a pearl chandelier, with real tables, stools and shelves of jars or scrolls: a mer home with a shell bed, the Pearl Market with rings, necklaces and bowls of pearls on its counter and shelves, a library of scrolls, a kelp tea house, a pearl shrine and a weaver's loom, and towers whose shell stairs you can climb on foot to a small lookout room above.
  - Broad kelp leaves hang on the walls of its rooms, and the shrine's pearl lies in an open scallop shell (B2382).
  - Out on the sea floor are four more places to find: the Shell Theater with its tiered seats and stage, the Kelp Stables, the Coral Garden and a Sunken Ship to climb through.
    - One great ribbed scallop, with pearls along its rim, curves behind the Shell Theater's stage, and a low wall with a scroll closes each end of the seats.
    - The Kelp Stables have a vaulted roof of scale tiles between rounded ribs, a scallop in each end and over the front, curved stall walls with posts, fresh kelp in the troughs and strands of kelp hanging from the front.
    - The pearls that hang over the stalls light them from inside.
  - **The Sunken Ship** is the *Sea Mare*, a big wooden sailing ship that broke in two, with a carved horse at her bow, torn sails, cannons, a crow's nest and her anchor on the sand.
  - Sand has drifted over the barrels, crates and cannons that fell from her, and sea grass, broken shell and small corals grow along her sides.
    - She has lain there a long time: weed hangs from her sides, coral, sponges and sea fans grow on her, and her gold trim has tarnished.
    - Her planks are crusted with barnacles, stony growth and turf weed.
    - Swim in through the break or the hole in her side and explore the cargo hold, the decks, the captain's cabin and the bow store.
    - Collect coins and gems that go straight into your purse from treasure chests and loose piles.
    - Salvage boards (for repairs), ship's brass, old china and silk to sell in town.
    - The captain's chest holds the most, but it is locked: the ship's log in the cabin tells you where the key is.
    - Everything but the key and the log comes back after two game days.
  - Once found, you can travel to each of them from the map, and you arrive on the sea bed beside it, facing it.
  - They show on the map once you have found the sea city.
  - Schools of small silvery fish circle over the city.
- **Fast travel:** tap a gold place on the map and "Travel here"; your horse comes along, and you arrive on open, dry ground, never inside a fountain, a pen or a lake.
  - A city landmark such as Westgate Mall or the City Stadium is reached on the street outside its front door, facing it, never on the field or floor inside.
  - You always arrive facing the place you traveled to, on foot or in the saddle, with the camera behind you, so there's no need to look around for it.
    - A city landmark is faced at its door, and any other place at its middle; coming out of a passage (the sea city, the theater) faces the way it leads.
  - The buildings, fountains and pens at the far place are loaded before the arrival spot is picked, so even the first trip to a place never lands you in a fountain or a wall.
  - Every found place can be reached from anywhere on the map, your own ranch included.
    - While the far land settles, the search for open ground tries again for about a second, and if it still finds none you land on the plain ground nearest the place.
    - A trip to a city landmark always ends at that landmark's own front door, never at a neighbor's.
    - While a far place loads, the map says "Teleporting to" and the place's name until you arrive.
    - Every trip lands: the "No clear ground to arrive on there" message is gone, and if a place's land could not load at all you arrive at your own ranch instead.
    - The build checks every place on the map and fails if any can't be traveled to.
  - You can walk and ride all the way to the far corners of the world, including the north-east end of the city, without being set back.
- **The edge of the world:** steep, rocky mountains close off the land on every side, so it no longer ends at bare ground against the sky.
  - They rise to broad summits with saddles, shoulders and ribs between them.
  - They match the country behind them: snow-covered by the snowfields and the high northern peaks, red rock by the desert and the canyons, and gray rock elsewhere, with grass on the gentle ground up to where the rock turns steep.
  - Leafy trees keep off the cliffs, and pines grow in the snow, here and across the snow country.
  - Their rock lies in long level layers with a sunny and a shaded side, like real cliffs, snow and rock meet along clean lines, and pines far away keep their pointed shape.
  - They leave the open sea and the river's mouth open.
  - A warning, "Edge of the world ahead.
    Turn back soon.", shows when you head for the edge on foot, on horseback, swimming or in the truck.
  - At the very end your horse slows to a trot, then a walk, and turns along the edge.
- **Unlock every place:** tap the World Map's title row (left of the "Whole world" button) seven times quickly, and every place on the map shows as found and can be traveled to, with the fog cleared; the hidden sea city stays secret.
  - The map still keeps track of the places you really find, and seven more quick taps take it back to only those.
  - In the city you arrive on the paved street or plaza by the place, and every place on the map is tried in each build.
  - Travel home to your ranch always works from anywhere, the city too: if the ground at the ranch's map point can't be used, you arrive on open ground beside the stalls.
    - The ranch's ground now counts even while the ranch is too far away to be drawn; it used to read as deep water from the city, so no arrival spot was found.
  - Getting off your horse anywhere, even in the sea city, leaves you right there.
  - **(Checked on device: "fast travel worked".)**
- World bounds and respawn, so you can't ride off a cliff into nothing.

- **The town clock tower can be climbed:** walk in through its doorway and take the stairs to the top (B1912).
  - The tower has dressed stone up its corners, a sill and a lintel at every window, and a stone hood over the door.
- **Fallen leaves in fall:** leaves gather in random patches under trees and along curbs, and build up as the season goes on (B1915).
- On the map, wild herds in places you have explored show as horseshoes with no label (B1922).
- Names ending in s take only an apostrophe (Alexis’ Farm), and all game text and signs use the curly apostrophe (B1925).

### Sound
- Hoof beats and footsteps that match the ground, horse breathing (rising with the gait) and voice (whinny, nicker, snort), tack, gate, pump and hay sounds, and background sound per region.
  - All CC0.
  - **(Checked on device: "sounds is good for now".)**
- A horse blows hard after work: a short breath with most strides at a canter or gallop, then hard breaths in time with its belly and nostrils that soften and stop within about half a minute, and fluttering blows through the nose, heard from the horse you ride and any horse within about 15 m.
  - The breaths are real recordings of a horse, dark and soft rather than whistly, each one a little different in pitch, level and timing, and a breath rings out instead of being cut off by the next.
  - See [`unity/Assets/Sound/README.md`](unity/Assets/Sound/README.md).

- **Tack and chores have their sounds (B140, B141):** the saddle creaks and the bit jingles now and then as you ride, with a creak when you get on and off.
  - Gates creak open, close and latch, and the ranch house doors creak open and thud shut.
  - Gates are quiet and heard only close by, and when a row of stall gates swings as you pass, only one of them creaks at a time.
  - A whinny is only the horse: the background of the recordings it came from (people at an event) is cut away (B2000).
  - The pump handle creaks before the water comes, and water pours into the trough.
  - A horse can be heard drinking.
  - All of them are CC0 recordings.

### App
- **iPhone, iPad and Android (B660):** the same game on all three, from one Unity project: the same world, features, look, controls and save format.
  - On Android the picture fills the whole screen, under a camera cut-out too, and the buttons and text keep clear of it, as they do around an iPhone's notch.
  - *(The Android build is new and still awaits its first check on a device.)*
- **Windows PC (B1701):** the same game again, with the same world, features and saves, played with keyboard and mouse or a gamepad.
  - W A S D or the arrow keys walk, turn, steer and drive, Shift runs, Space jumps, and the right mouse button held down looks around (or the mouse always looks around, if you set it so).
  - Riding, A and D or the left and right arrows pivot the horse in place at a halt, and with Shift held they pivot it at a walk.
  - Every button on the main screen has a key of its own, shown on a small key cap at its corner, so new features work with the keyboard as soon as they have a button.
  - Esc closes whatever is open or opens the Menu, Tab opens the three-dot list, M the map and B the Bag.
  - On an open page the arrow keys go from button to button and Enter presses, and the mouse wheel scrolls lists and zooms the map.
  - Xbox and PlayStation gamepads work for everything: the sticks move and look around, the buttons follow the caps on screen, and on a page the left stick moves the pointer.
  - Settings, on the title screen and the three-dot list, has full screen or a window, the picture size, four steps of detail, the frame limit, look speed and direction, and the whole list of keys.
  - People and horses have soft, matte light on a PC, without the hard glints that a large screen shows (B1757).
  - Their shading follows the real light there, with cloth folds, denim weave and muscle in full relief, and Medium detail smooths edges as finely as High (B1757).
  - In the classic style, the horse, its mane and tack, and your rider's skin, hair and clothes are matte, with no white, wet-looking glints from the sun (B1757).
  - Medium detail is the iPhone's picture; High and Ultra draw every pixel of the screen, with sharper and farther shadows and more detail at a distance.
  - *(New: it has been started in a Windows emulator, and still awaits its first check on a real PC.)*
- **Game font (B700):** every label, menu, button and phone screen, and the lettering on shop, road and street signs, barn signs, the farm stand, notice posters and the town clock, uses Signika, a free font made for road signs: clear at small phone sizes, with friendly rounded letters.
  - It ships inside the app, so iPhone, iPad and Android show the same letters.
- **Buttons (B702, B704):** every button, in the HUD, the three-dot menu, the bag, shops and every panel, is rounded, stitched saddle leather with cream Signika lettering, and turns darker while you press it.
  - CI stills (`hud-*`) show the on-screen HUD at iPhone, iPad and Android sizes (B703).
- **Button text always fits (B705):** the words on a button wrap and shrink until they sit inside its stitched edge, on any phone or tablet either way up, and long labels were shortened ("Pack supplies").
- **Upright phones (B708):** held upright, a phone's buttons and their words keep a size you can tap and read, about a quarter inch tall.
- **Buttons stay out of the way (B709):** while riding, the buttons are a short cluster in the lower right (Get off, the slower and faster arrows side by side, Jump), the three-dot list is a compact panel, and the middle of the screen is always clear.
- **Words never cover buttons (B1402):** a notice or message that would sit on a button moves to free space near its own edge of the screen (never the middle, where you and your horse are), or narrows and wraps beside the button, on every phone and tablet either way up.
  - The build fails if any words still sit on a button.
  - Two notices at the same moment, such as "Good morning!" and a dirty stall, sit one under the other and never on top of each other (B1784).
  - A notice also keeps off the rows and buttons of a list, and on the menu's own pages it stands above the title, so "Saved" never lies on Rename (B1844).
  - A page's title, such as the horse's name on the Training page, moves to a line of its own when it has no room between the buttons beside it (B1846).
  - A word on a button never breaks over two lines: the words get smaller, or the button gets more room (B705).
  - The Profiles page on an upright phone has Resume or Play, Rename and Delete in one row of equal buttons under each profile.
  - The three-dot list is grouped by purpose, each group under its own heading: Go and do, Your horses, Pets and ranch, and Settings (B1838).
  - The buttons of each group form an even grid with no empty places, on every screen size (B1818).
  - When the last row is not full, its buttons are wider, so both edges of the list stay straight.
  - **Close** on any page goes back to the page it was opened from: one pet to the Pets page, the Pets page to the three-dot list, a horse's family to the Horses list (B1834).
  - Notices have no box, so they never look like buttons: their words are light with a dark edge over a dark view and dark with a light edge over a bright one, and change as the view behind them changes (B1785).
  - The horse stats and their Name and Hide buttons stay in one place and hide together while the three-dot list or any page is open (B1760).
  - Hide sits inside the stats panel, in its bottom right corner (B1764).
- **One panel at a time (B1424):** while a panel such as Memory or the Bag is open, every other button and box is hidden until it closes.
  - The coins, gems and level at the top of the screen hide behind an open panel too, and the build fails if any screen draws over another screen's panel (B1519).
  - That holds for the Horses list, Training and the world map too, and the Menu button hides with the rest (B1441).
  - Each horse in the Horses list and on its family page gets as much room as its words need, so a long name never pushes words onto the next horse (B1791).
  - The Tasks list scrolls above its Close button, so Close never covers its last lines (B1442).
  - The Memory page has a solid backdrop, readable words and full-size leather buttons on every phone, and names the system it runs on (B1448).
  - Every centered panel stays inside the area clear of the notch and of Android's system bar, so its Close never sits under the Back, Home and Recents buttons (B1459).
  - A button below a finger-scrolled list always answers its tap, because the list no longer adds hidden scroll bar controls that renumbered the buttons after it (B1473: Memory's Close did nothing).
  - Every button counts a press and a release on the same spot as a tap, and the HUD check taps Close on the Memory page, the Tasks list and the Bag on every screen size (B1473).
  - A panel with a scrolling list keeps its own buttons working all through a tap, even when the page has just changed size (B1473).
  - Every leather button takes the slice size that fits its own height, so short buttons keep their rounded ends.
  - That holds for the shortest buttons on a small phone too, such as the prices, tabs and Close in the shops, whose ends used to break into square stubs (B1605).
  - After a crash, the note about it keeps its dark box right behind its words, sized to them, and both keep off the game's buttons (B1750).
- **World map names stay clear (B1443):** a place's name never sits on another place's square or on another name, and a name with no room is in the list you get by tapping there.
  - The map screen has a solid page behind it, and the "Which place?" chooser has a solid box with its title on top (B1446).
  - The title sits on the page above the map (B1456), Close stays inside the screen, and no name hides under the red arrow that marks you.
- **Lists scroll with a finger (B1429):** lists such as the Bag show no scroll bar squeezing their rows, and they show as many rows as fit before they scroll.
- **Android keeps its system buttons (B1449):** the Back, Home and Recents bar stays on screen, and the game's buttons sit above it.
- App icon: the paint horse on a blue background.
- The app is named A Horse Chapter under the icon and on the title screen.
- **Build number in the game (B1494):** a small "Build N" under the title screen buttons and at the top of the Memory page says which download you are playing.
  - It is the same number as the build on the Builds page, on iPhone, iPad and Android.

### Still in progress
- More work on the drawn style (B449), the rider's and townsfolk's faces in sunlight (B577), shop lighting, and the cave interiors.
- iPad memory: the 3 GB iPad crash fixes (land, buildings and people streamed by distance) still await a check on the device.
- Placing the new city buildings that are built but not yet in the world: the new City Hall, the City Arena's stables and café, the Central Park café, the downtown office tower and the Old Town tavern (B760).
- Realism work on gaits, jumping and horse faces, and more life in the sea city.
- Cloud accounts and saves across devices (scaffold in `accounts-api/`, parked).

The full design checklist is [`docs/game-design-42.md`](docs/game-design-42.md), and every request and bug, with its status, is in [`docs/request-backlog.md`](docs/request-backlog.md).

## Repository layout

| Path | What it is |
|---|---|
| [`unity/`](unity/) | **The game.** Unity project; the scene is generated at build time. See [`unity/README.md`](unity/README.md). |
| `unity/Assets/Ranch/` | Ranch, horses, riding, care, barn, tasks, shows |
| `unity/Assets/<feature>/` | One folder per feature: `Breeds`, `Market` (buying and selling horses), `Economy` (shops, bag, gathering), `Backlog` (chores, breeding, dressage, stablehands), `Training`, `Jobs`, `Theater`, `Travelers`, `CityLife` (city traffic and crowds), `Rider` (clothes, seasons), `Creator`, `CameraView`, `Style`, `UiLook` and `Fonts`, `Device`, `Vehicles`, `Trailer`, `Summon` (calling your horse) |
| `unity/Assets/World/` | The world map: land, sea, town, farms, city, regions |
| `unity/Assets/People/` | Rider, townsfolk and merfolk models and behavior |
| `unity/Assets/Sound/` | Sound system |
| `unity/Assets/Save/`, `unity/Assets/Opening/` | Profiles and saves; the opening story |
| `unity/Tools/` | Blender and Python scripts that build the art and data |
| [`unity/THIRD_PARTY_NOTICES.md`](unity/THIRD_PARTY_NOTICES.md) | License of every asset in the game |
| [`docs/`](docs/) | Build handoff, request backlog, 42-point design, preferences, world map guide |
| [`docs/changes/`](docs/changes/README.md) | Per-PR change files with backlog rows and design decisions, folded in after each merge |
| `tools/docs/` | Scripts that keep the shared docs merge-friendly: one sentence per line, folding change files |
| `concept-art-gallery/`, `media/` | Concept art the game is judged against |
| `.github/workflows/` | One build workflow (`build.yml`) with the README check, the UI style check, the README counts check, the iOS, Android and Windows builds as parallel jobs; `unity-cache-promote.yml` shares the `ongoing` build cache with thread branches; `build-ios-ipa.yml` builds the legacy app |
| `HorseGame/` | **Legacy** Swift/SceneKit app (old bundle ID `com.timberwilde.horse_game`). Kept for reference. |
| `web-3d-game/` | **Legacy** Three.js prototype. Reference only; never published. |
| `accounts-api/` | Scaffold for cross-device accounts and cloud saves (not yet wired to the Unity game) |

## How builds work

One workflow, [`.github/workflows/build.yml`](.github/workflows/build.yml) ("A Horse Chapter build"), runs on every push and every PR into `ongoing` or `main`.
Its jobs run side by side, and each shows as its own check:

1. **README check** (seconds, Linux): fails a PR into `ongoing` or `main` that changes the game (`unity/Assets/**`) without changing `README.md`, unless the PR description says `[no readme]` (for changes a player can't see, such as build hooks or test stills).
   - It runs on each PR, again on the merge into `ongoing` or `main` (which also catches PRs whose last commit said `[skip ci]`), and by hand for one PR number.
2. **UI style check** (seconds, Linux, every run, B704): fails when game code draws a button, gives a style its own background, or uses a font around the shared look (Signika from `Assets/Fonts`, leather buttons from `Assets/UiLook`), or when a texture baker letters with a system font.
   - Script: `unity/Tools/ci/ui_style_check.py`.
   - It also fails code that reads Unity's `Screen` size directly instead of `GameScreen` (B706), which is what lets the HUD stills (`hud-iphone`, `hud-ipad`, `hud-android`) lay out at real device sizes; those stills fail the build when a menu or riding button label does not fit its button (B705).
3. **README counts check** (seconds, Linux, every run, B811): fails when a number in the README (breeds, city landmarks, small towns, homesteads, caves, city jobs, days per season, movements in the set dressage test) disagrees with the game's data files.
   - Script: `unity/Tools/ci/readme_counts.py`; if a README sentence is reworded, update its pattern there.
   - The same job checks that README.md and the design decisions keep one sentence per line, and that each PR's change files in `docs/changes/` fold cleanly (B812).
4. **iOS:** the Linux export generates the scene, renders CI stills (pushed to the `ci-screenshots` branch, which keeps only the latest run's) and exports the Xcode project; then the macOS job archives it unsigned and packages the SideStore IPA.
   - A run started by hand only for its pictures shares them between two machines, or four for the full set: each makes the whole scene, runs every check and draws its own share, picked by file name (B2407).
     The second machine's pictures are in the artifact `ranch-screenshot-part-2`, and the `ci-screenshots` branch holds the pictures of all of them.
   - On `ongoing`, once the Firebase secrets exist, it then signs the same archive for the registered devices and uploads it to Firebase for the owner's own group, telling testers only when a pull request in the build has the `notify testers` label (B1787, B1790, B1845);
     a problem there never fails the build or touches the SideStore IPA.
5. **Android** (Linux only): generates the same scene and packs an APK (package `com.timberwilde.ahorsechapter`), signed with one key that CI derives from the Unity license secret, so it is the same in every build and is stored nowhere.
   - On `ongoing`, once `FIREBASE_ANDROID_APP_ID` exists, it also uploads the APK to Firebase under the same rules as the iPhone version (B1866);
     a problem there never fails the build or touches the APK on GitHub.
6. **Windows PC** (Linux only, B1701): generates the same scene and zips a 64-bit Windows game.
   - It starts from the iOS build's import cache and saves none of its own, because the caches already fill GitHub's limit.
7. **Fold doc changes** (seconds, Linux, after each merge into `ongoing`, B812): moves the backlog rows and design decisions from the merged PRs' change files in [`docs/changes/`](docs/changes/README.md) into `docs/request-backlog.md` and `docs/design-decisions.md`, deletes the change files and pushes one `[skip ci]` commit, so feature PRs never edit the same lines of those files.

The iOS, Android and Windows jobs run only when a push changes `unity/**` (or the workflow itself).
Builds of `ongoing` put the IPA (`AHorseChapter-dev-unsigned.ipa`), the APK (`AHorseChapter-dev.apk`) and the Windows zip (`AHorseChapter-dev-windows.zip`) on `unity-dev-latest`; the release title lists the PRs in the build.

There are two kinds of run:
- **Check builds** (pushes to feature branches): Linux only, to compile, export and render stills; no IPA, no APK and no Windows zip.
  - About 20 minutes with all stills.
  - Add `[ipa]`, `[apk]` or `[pc]` to the head commit only when a preview IPA, APK or Windows zip (`unity-dev-preview`) is really needed.
- **Download builds** (`ongoing`): always make the IPA and the APK and render no stills.
  - About 24 to 31 minutes for the IPA (for example run [51378984628](https://github.com/mwtorq/ari_horse_game/actions/runs/51378984628), 24 minutes) and about 35 minutes for the APK.

Commit tags pick the stills: `[shots: breed,people]` renders only stills whose file names start with those prefixes, and `[no shots]` renders none.
Hand-started runs take `unity`, `ipa`, `apk`, `shots` and `pr` inputs.
A new push does not cancel a running build; each Unity job waits, and only the newest waiting push builds.
The runs need the repository secrets `UNITY_LICENSE`, `UNITY_EMAIL` and `UNITY_PASSWORD`.

Rules for CI (from [`CLAUDE.md`](CLAUDE.md)): one IPA run at a time, put `[skip ci]` on work-in-progress and docs-only commits, and build only the SideStore IPA unless asked otherwise.
The older [`build-ios-ipa.yml`](.github/workflows/build-ios-ipa.yml) builds the legacy SceneKit app.

## Branches and pull requests

- `main`: default branch.
  - Every change needs a PR.
- `ongoing`: working branch.
  - Feature branches open PRs into `ongoing`; then `ongoing` is merged into `main`.
- The user merges into `main`.
  - No force-pushes to either branch.

## Working on this repo

Read [`CLAUDE.md`](CLAUDE.md) first.
It holds the standing rules (realism bar, free assets only, no copyrighted reference art or private horse files in the repo, secrets by name only) and points to the full history in [`docs/build-handoff.md`](docs/build-handoff.md).
