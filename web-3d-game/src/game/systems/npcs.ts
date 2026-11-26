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

export function npcById(id: string): NpcDef | undefined {
  return NPCS.find((n) => n.id === id);
}

export function handFocusLabel(k: ShowKind) {
  return k === "barrel" ? "barrel racing" : k;
}
