import type { Dress } from "../avatar.ts";
import { PANTS, SHIRTS, SHOES, type HairStyle, type ShirtDef } from "./appearance.ts";
import type { Objective, ShowKind, Stablehand } from "./types.ts";

/** NPC look in the catalog's style (natural hair colors only, ranch clothes) */
export type NpcLook = {
  male: boolean;
  skin: number;
  hair: HairStyle | "elder_curls";
  hairColor: number;
  shirt: keyof typeof SHIRTS | { base: number; pattern?: ShirtDef["pattern"]; accent?: number; sleeves?: ShirtDef["sleeves"] };
  pants: keyof typeof PANTS | number;
  shoes?: keyof typeof SHOES;
  apron?: number;
  hat?: number;
  elder?: boolean;
};

const HAIR = { brown: 0x5a3a24, dark: 0x2a1a10, black: 0x1a1410, blonde: 0xd8b878, auburn: 0x8a4a2a, grey: 0xb8b4ae, white: 0xe4e0da };

export function npcDress(l: NpcLook): Dress {
  const shirt: ShirtDef =
    typeof l.shirt === "string"
      ? SHIRTS[l.shirt]
      : { label: "shirt", base: l.shirt.base, pattern: l.shirt.pattern ?? "plain", accent: l.shirt.accent ?? 0xffffff, sleeves: l.shirt.sleeves ?? "long", catalog: false };
  const pants = typeof l.pants === "string" ? PANTS[l.pants] : { label: "pants", color: l.pants, length: "long" as const, catalog: false };
  const dark = l.skin < 0xa00000;
  return {
    sex: l.male ? "male" : "female",
    skin: l.skin,
    lip: dark ? "#7a3a36" : "#c06a6a",
    blush: dark ? "rgba(150,60,60,0.2)" : "rgba(232,120,120,0.22)",
    hair: l.hair,
    hairColor: l.hairColor,
    hairShade: l.hairColor,
    shirt,
    pants,
    shoes: SHOES[l.shoes ?? "western"],
    age: l.elder ? "elder" : "adult",
    eye: dark ? "#3a2416" : "#5a3a22",
    apron: l.apron,
    hat: l.hat,
  };
}

export type QuestTemplate = {
  title: string;
  blurb: string;
  objective: Objective;
  coins: number;
  xp: number;
  grants?: string;
};

export type NpcDef = {
  id: string;
  name: string;
  role: string;
  look: NpcLook;
  greeting: string;
  quests: QuestTemplate[];
  /** what a shopkeeper says about their goods */
  pitch?: string[];
  /** gameplay advice */
  tips?: string[];
};

const skinA = 0xf2d0b8;
const skinB = 0xc8946c;
const skinC = 0x5a3828;

export const NPCS: NpcDef[] = [
  {
    id: "frank",
    name: "Frank",
    role: "Gardener",
    look: { male: true, elder: true, skin: skinA, hair: "short", hairColor: HAIR.grey, shirt: "plaid_blue", pants: 0x4a5a3a, hat: 0xc8a870, shoes: "western" },
    greeting: "Green thumbs make happy horses! I'll buy anything you grow.",
    pitch: [
      "Carrot seeds grow the crunchiest treats your horse will ever taste.",
      "Clover and wheat are easy for beginners. Strawberries, sunflowers and roses take a little more love.",
      "A Watering Can, a Rake and some Nutrients — that's the secret to a healthy garden.",
      "In a hurry? Fast-Grow Elixir. Want a prize-size crop? Bigger-Plant Elixir.",
    ],
    tips: [
      "Plant seeds in the garden plots by your farmhouse, and water them every day.",
      "I'll buy what you grow — bring your harvest right here to the counter.",
      "Some of my requests unlock new places to ride. Check my quest when you stop by!",
    ],
    quests: [
      { title: "Fresh Cuttings", blurb: "Bring Frank 2 harvested crops.", objective: { type: "count", key: "harvest", target: 2 }, coins: 40, xp: 18, grants: "north_farms" },
      { title: "Herbal Remedy", blurb: "Gather 2 wild herbs in the Pine Forest.", objective: { type: "deliver", item: "herb", qty: 2 }, coins: 45, xp: 22 },
      { title: "Seed Starter", blurb: "Plant 2 seeds in your garden.", objective: { type: "count", key: "plant", target: 2 }, coins: 25, xp: 12 },
    ],
  },
  {
    id: "rosa",
    name: "Rosa",
    role: "Horse Seller",
    look: { male: false, skin: skinB, hair: "braid", hairColor: HAIR.dark, shirt: { base: 0xb04a3a, pattern: "plain" }, pants: "jeans", shoes: "western" },
    greeting: "Every horse here is looking for a kind rider.",
    pitch: [
      "I bring in new horses every day, so check back often.",
      "Higher-tier horses cost more, but they come with stronger stats.",
      "Every horse needs a stall — your barn has five, so plan your herd.",
    ],
    tips: [
      "Open your horse's stall door with E and walk right in to feed and water them.",
      "The hose hangs at the far end of your barn aisle — carry it into the stall to fill the trough.",
      "Turn horses out at the pasture gate so they can graze and relax.",
    ],
    quests: [
      { title: "Happy Herd", blurb: "Feed horses 3 times today.", objective: { type: "count", key: "feed", target: 3 }, coins: 30, xp: 14 },
      { title: "Wild Hearts", blurb: "Build trust with a wild horse in the meadow (tame one).", objective: { type: "count", key: "tame", target: 1 }, coins: 120, xp: 60 },
    ],
  },
  {
    id: "juan",
    name: "Juan",
    role: "Breeder",
    look: { male: true, skin: skinB, hair: "short", hairColor: HAIR.black, shirt: { base: 0xf0e6d4, pattern: "plain" }, pants: "jeans", hat: 0x6a4a2a, shoes: "western" },
    greeting: "Strong lines take patience — and good feed.",
    pitch: [
      "Bring me a mare and a stallion, and we'll raise a foal with the best of both.",
      "Better breeding tiers cost more, but those foals are something special.",
    ],
    tips: [
      "Some breeding tiers need gems from the mines — don't forget your pickaxe.",
      "Keep your horses fed, watered and brushed. A tired, hungry horse won't give you its best gaits.",
      "Scoop grain in your barn's Feed Room and pour it in the stall feeder — your horse will thank you.",
    ],
    quests: [
      { title: "Shiny Coats", blurb: "Wash your horse at the wash rack.", objective: { type: "count", key: "wash", target: 1 }, coins: 30, xp: 15 },
      { title: "Gem Hunt", blurb: "Bring Juan a ruby from the Gem Mines.", objective: { type: "deliver", item: "ruby", qty: 1 }, coins: 90, xp: 45 },
    ],
  },
  {
    id: "mary",
    name: "Mary",
    role: "Treat Shop",
    look: { male: false, skin: skinA, hair: "ponytail", hairColor: HAIR.blonde, shirt: { base: 0xf0b8c4, pattern: "plain", sleeves: "short" }, pants: "jeans", apron: 0xffffff, shoes: "sneakers" },
    greeting: "Treats for horses, snacks for riders — sweet!",
    pitch: [
      "Horse Treats are the fastest way to a horse's heart — wild ones especially!",
      "Power Grain and Energy Mash keep your horse going on long rides.",
      "Spring Water is straight from the hills — even better than a bucket from the well.",
      "Gallop Elixir and Spring-Step Elixir give a speed or jump boost for a while. Perfect before a show!",
    ],
    tips: [
      "Press F next to your horse to feed it, or pour food into its stall feeder.",
      "Wild horses in the meadow trust treats, apples and carrots. Walk slowly or they'll bolt!",
      "A flake of hay each day gives your horse a little extra speed.",
    ],
    quests: [
      { title: "Apple Picking", blurb: "Pick 4 apples in the ranch orchard.", objective: { type: "count", key: "apples", target: 4 }, coins: 30, xp: 14, grants: "beach" },
      { title: "Mushroom Soup", blurb: "Bring Mary 2 forest mushrooms.", objective: { type: "deliver", item: "mushroom", qty: 2 }, coins: 40, xp: 20 },
    ],
  },
  {
    id: "gary",
    name: "Gary",
    role: "Tack Shop",
    look: { male: true, skin: skinA, hair: "short", hairColor: HAIR.auburn, shirt: "plaid_red", pants: "jeans", apron: 0x7a4a2a, shoes: "western" },
    greeting: "Well-fitted tack is a happy back.",
    pitch: [
      "Each tack set is built for one sport: jumping, barrels, dressage or racing.",
      "The Deluxe Brush Kit makes every brushing count double.",
      "Mane Ribbons unlock ribbon and rosette mane styles at the wash rack.",
    ],
    tips: [
      "Brush your horse with B — a clean horse is a happy horse.",
      "Switch tack at the rack in your barn's Tack & Hay room.",
      "Style manes and tails at the wash rack before a show. Judges notice!",
    ],
    quests: [
      { title: "Clean Tack Day", blurb: "Brush your horse 3 times.", objective: { type: "count", key: "brush", target: 3 }, coins: 28, xp: 13, grants: "show_grounds" },
      { title: "Show Polish", blurb: "Style your horse's mane or tail at the wash rack.", objective: { type: "count", key: "style", target: 1 }, coins: 35, xp: 16 },
    ],
  },
  {
    id: "ray",
    name: "Ray",
    role: "Clothes Shop",
    look: { male: true, skin: skinC, hair: "short_pony", hairColor: HAIR.black, shirt: "sweater_horse", pants: "jeans", shoes: "sneakers" },
    greeting: "Fashion is a feeling, darling.",
    pitch: [
      "The Show Jacket is an absolute must for dressage day.",
      "Jockey Silks — for when you want to look fast standing still.",
      "The Swim Set is perfect for splashing around at Silver Beach.",
      "Our Navy Quilted Jacket is cozy for chilly trail mornings.",
    ],
    tips: [
      "Change outfits at the wardrobe in your farmhouse.",
      "Press I to open your bag — Pink Lemonade refills your stamina, and Trail Chips help you walk faster.",
    ],
    quests: [
      { title: "Beach Treasures", blurb: "Bring Ray 3 seashells from Silver Beach.", objective: { type: "deliver", item: "shell", qty: 3 }, coins: 45, xp: 22 },
      { title: "Shop Around", blurb: "Buy anything in town.", objective: { type: "count", key: "buy_any", target: 1 }, coins: 20, xp: 10 },
    ],
  },
  {
    id: "mark",
    name: "Mark",
    role: "Equipment",
    look: { male: true, skin: skinB, hair: "short", hairColor: HAIR.brown, shirt: { base: 0x4a5a6a, pattern: "plain" }, pants: 0x3a3a42, hat: 0x2a4a6a, shoes: "western" },
    greeting: "Jumps, barrels, trailers — and Danny's looking for work.",
    pitch: [
      "Barn Paint & Repairs will make your great-grandma's barn shine red again.",
      "With a Horse Trailer you can haul to the far shows — the Highland Classic and Riverside Fairgrounds.",
      "Automatic Waterers, Comfort Stall Mats, Ranch Lights, a Pasture Shelter — every ranch comfort.",
      "Grab a Pickaxe for the Gem Mines and a Hatchet for firewood in the forest.",
    ],
    tips: [
      "The world is huge now. Press N for the map, click the map to zoom, and use the button to see your horse stats and quests.",
      "Danny's looking for barn work — hire him and he'll do chores every morning.",
      "Locked gates open as you level up. The map shows what each one needs.",
    ],
    quests: [
      { title: "Firewood Run", blurb: "Gather 3 firewood in the forest.", objective: { type: "count", key: "gather_wood", target: 3 }, coins: 40, xp: 20, grants: "forest" },
      { title: "Gem Sample", blurb: "Mine 2 gems.", objective: { type: "count", key: "gather_gem", target: 2 }, coins: 70, xp: 34 },
    ],
  },
  {
    id: "heather",
    name: "Heather",
    role: "Farm #1",
    look: { male: false, skin: skinA, hair: "ponytail", hairColor: HAIR.auburn, shirt: "plaid_blue", pants: "jeans", shoes: "western" },
    greeting: "Welcome to our farm! The north road is lovely at sunset.",
    quests: [
      { title: "Long Ride", blurb: "Ride 800 meters today.", objective: { type: "count", key: "ride_m", target: 800 }, coins: 40, xp: 20 },
      { title: "Hay Help", blurb: "Bring Heather 2 hay flakes from your barn.", objective: { type: "deliver", item: "hay_flake", qty: 2 }, coins: 30, xp: 15 },
    ],
  },
  {
    id: "arianna",
    name: "Arianna",
    role: "Farm #2",
    look: { male: false, skin: skinA, hair: "wavy_long", hairColor: HAIR.blonde, shirt: "tee_horse", pants: "shorts", shoes: "paddock" },
    greeting: "My goats escaped again… just kidding. Want a job?",
    quests: [
      { title: "Fresh Carrots", blurb: "Bring Arianna 2 carrot bunches.", objective: { type: "deliver", item: "crop_carrot", qty: 2 }, coins: 50, xp: 24 },
      { title: "Gallop Practice", blurb: "Gallop for 30 seconds.", objective: { type: "count", key: "gallop_s", target: 30 }, coins: 30, xp: 15 },
    ],
  },
  {
    id: "liz",
    name: "Liz",
    role: "Farm #3",
    look: { male: false, skin: skinC, hair: "bun", hairColor: HAIR.black, shirt: { base: 0x7a9a6a, pattern: "plain" }, pants: "jods", shoes: "western" },
    greeting: "The creek is perfect for a cool-down walk.",
    quests: [
      { title: "Swim Day", blurb: "Swim at Silver Beach for 20 seconds.", objective: { type: "count", key: "swim_s", target: 20 }, coins: 35, xp: 18 },
      { title: "Turnout Time", blurb: "Turn a horse out to pasture.", objective: { type: "count", key: "pasture", target: 1 }, coins: 25, xp: 12 },
    ],
  },
  {
    id: "bob",
    name: "Bob",
    role: "Racetrack",
    look: { male: true, elder: true, skin: skinA, hair: "short", hairColor: HAIR.grey, shirt: { base: 0xc84a3a, pattern: "plain" }, pants: 0x2a2a3a, hat: 0xe8dcc0, shoes: "western" },
    greeting: "Two laps, no mercy. Sprint wisely!",
    quests: [{ title: "Bob's Request: Podium", blurb: "Score 60+ in a race today.", objective: { type: "show", kind: "racing", minScore: 60 }, coins: 90, xp: 45 }],
  },
  {
    id: "abby",
    name: "Abby",
    role: "Dressage",
    look: { male: false, skin: skinA, hair: "bun", hairColor: HAIR.blonde, shirt: "show_jacket", pants: "breeches_white", shoes: "western" },
    greeting: "Precision, rhythm, harmony.",
    quests: [{ title: "Abby's Request: Harmony", blurb: "Score 60+ in a dressage test today.", objective: { type: "show", kind: "dressage", minScore: 60 }, coins: 90, xp: 45 }],
  },
  {
    id: "hilary",
    name: "Hilary",
    role: "Jumping",
    look: { male: false, skin: skinB, hair: "ponytail", hairColor: HAIR.brown, shirt: "puffer_navy", pants: "jods", shoes: "western" },
    greeting: "Watch the bar, trust your horse.",
    quests: [{ title: "Hilary's Request: Clear Round", blurb: "Score 60+ in show jumping today.", objective: { type: "show", kind: "jumping", minScore: 60 }, coins: 90, xp: 45 }],
  },
  {
    id: "olivia",
    name: "Olivia",
    role: "Barrels",
    look: { male: false, skin: skinA, hair: "long", hairColor: HAIR.blonde, shirt: "plaid_red", pants: "jeans", hat: 0xe8dcc0, shoes: "western" },
    greeting: "Tight turns win ribbons — use your fast turn!",
    quests: [{ title: "Olivia's Request: Cloverleaf", blurb: "Score 60+ in barrel racing today.", objective: { type: "show", kind: "barrel", minScore: 60 }, coins: 90, xp: 45 }],
  },
];

export const STABLEHANDS: Stablehand[] = [
  {
    id: "danny",
    name: "Danny",
    hired: false,
    hireCost: 150,
    wage: 12,
    showFocus: "jumping",
    speed: 70,
    calmness: 55,
    workEthic: 80,
    horseCare: 65,
    desc: "Sharp with jump schooling. Fast, reliable.",
    hiredAt: "Mark’s Equipment",
  },
  {
    id: "joe",
    name: "Joe",
    hired: false,
    hireCost: 140,
    wage: 10,
    showFocus: "racing",
    speed: 90,
    calmness: 40,
    workEthic: 55,
    horseCare: 50,
    desc: "Lightning quick, sometimes skips chores.",
    hiredAt: "Bob’s Racetrack",
  },
  {
    id: "addie",
    name: "Addie",
    hired: false,
    hireCost: 170,
    wage: 14,
    showFocus: "dressage",
    speed: 45,
    calmness: 92,
    workEthic: 88,
    horseCare: 90,
    desc: "Slow but thorough — horses adore her.",
    hiredAt: "Abby’s Dressage Arena",
  },
  {
    id: "caroline",
    name: "Caroline",
    hired: false,
    hireCost: 160,
    wage: 12,
    showFocus: "barrel",
    speed: 75,
    calmness: 60,
    workEthic: 72,
    horseCare: 70,
    desc: "Confident cloverleaf coach, solid with chores.",
    hiredAt: "Olivia’s Barrel Arena",
  },
];

export const HAND_LOOKS: Record<string, NpcLook> = {
  danny: { male: true, skin: skinA, hair: "short", hairColor: HAIR.brown, shirt: "plaid_blue", pants: "jeans", shoes: "western" },
  joe: { male: true, skin: skinC, hair: "short", hairColor: HAIR.black, shirt: "silks", pants: "breeches_white", shoes: "paddock" },
  addie: { male: false, skin: skinA, hair: "bob", hairColor: HAIR.blonde, shirt: "sweater_horse", pants: "jods", shoes: "western" },
  caroline: { male: false, skin: skinB, hair: "pigtails", hairColor: HAIR.auburn, shirt: "plaid_red", pants: "jeans", shoes: "western" },
};

/** Merfolk residents of the underwater city (B112) — no land NPCs as residents */
export const MERFOLK: NpcDef[] = [
  {
    id: "marina",
    name: "Marina",
    role: "Mermaid",
    look: { male: false, skin: 0xd8c0a8, hair: "wavy_long", hairColor: HAIR.blonde, shirt: { base: 0x3a7a88, pattern: "plain", sleeves: "short" }, pants: "swim_bottom", shoes: "bare" },
    greeting: "Welcome beneath the waves. Mer-horses trust kelp more than sugar cubes.",
    tips: [
      "Mer-horses live only here — feed them kelp to earn their trust.",
      "The secret cave near the pine forest is the dry route home.",
      "Mark sells scuba gear if you prefer the open water path.",
    ],
    quests: [
      { title: "Kelp Kindness", blurb: "Feed kelp to a mer-horse underwater.", objective: { type: "count", key: "feed", target: 1 }, coins: 50, xp: 28 },
    ],
  },
  {
    id: "nereus",
    name: "Nereus",
    role: "Merman",
    look: { male: true, skin: 0xb89068, hair: "short", hairColor: HAIR.dark, shirt: { base: 0x2a5a68, pattern: "plain", sleeves: "short" }, pants: "swim_bottom", shoes: "bare" },
    greeting: "Currents shift. Ride gently — the reef remembers heavy hands.",
    tips: [
      "Scuba lets you explore the lagoon without the cave, but mer-horses still need kelp.",
      "Only merfolk and mer-horses call this city home.",
    ],
    quests: [
      { title: "Reef Trust", blurb: "Tame a mer-horse underwater.", objective: { type: "count", key: "tame", target: 1 }, coins: 140, xp: 70 },
    ],
  },
  {
    id: "coralyn",
    name: "Coralyn",
    role: "Mermaid",
    look: { male: false, skin: 0xc8946c, hair: "braid", hairColor: HAIR.auburn, shirt: { base: 0x4a6878, pattern: "plain", sleeves: "short" }, pants: "swim_bottom", shoes: "bare" },
    greeting: "Pearl treats sparkle once a mer-horse chooses you.",
    tips: [
      "Mary hides mer treats until you own a mer-horse — then kelp appears on her shelves.",
    ],
    quests: [],
  },
];

export function npcById(id: string): NpcDef | undefined {
  return NPCS.find((n) => n.id === id) ?? MERFOLK.find((n) => n.id === id);
}

export function handFocusLabel(k: ShowKind) {
  return k === "barrel" ? "barrel racing" : k;
}
