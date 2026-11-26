import type { ShowKind, Stablehand, StablehandId } from "./types.ts";

export type NpcId =
  | "frank"
  | "rosa"
  | "juan"
  | "mary"
  | "gary"
  | "ray"
  | "mark"
  | "heather"
  | "arianna"
  | "liz"
  | "bob"
  | "abby"
  | "hilary"
  | "olivia"
  | "danny"
  | "joe"
  | "addie"
  | "caroline";

export type NpcDef = {
  id: NpcId;
  name: string;
  role: string;
  placeId: string;
  dailyQuestPool: { title: string; blurb: string; coins: number; xp: number }[];
};

export const NPCS: NpcDef[] = [
  {
    id: "frank",
    name: "Frank",
    role: "Gardener",
    placeId: "plant_shop",
    dailyQuestPool: [
      {
        title: "Fresh Cuttings",
        blurb: "Bring Frank 2 harvested plants from your farm plots.",
        coins: 35,
        xp: 18,
      },
      {
        title: "Seed Run",
        blurb: "Buy any seed packet and plant it before sundown.",
        coins: 25,
        xp: 12,
      },
    ],
  },
  {
    id: "rosa",
    name: "Rosa",
    role: "Horse Seller",
    placeId: "horse_market",
    dailyQuestPool: [
      {
        title: "Gentle Introduction",
        blurb: "Visit Rosa’s market and look over today’s sale horses.",
        coins: 20,
        xp: 10,
      },
      {
        title: "New Friend",
        blurb: "Buy or tame a horse and settle them in a stall.",
        coins: 80,
        xp: 40,
      },
    ],
  },
  {
    id: "juan",
    name: "Juan",
    role: "Horse Breeder",
    placeId: "breeder",
    dailyQuestPool: [
      {
        title: "Bloodline Talk",
        blurb: "Ask Juan about breeding — visit the breeding yard.",
        coins: 22,
        xp: 14,
      },
    ],
  },
  {
    id: "mary",
    name: "Mary",
    role: "Treat Shop",
    placeId: "treat_shop",
    dailyQuestPool: [
      {
        title: "Sweet Tooth",
        blurb: "Buy a horse treat and feed your mount.",
        coins: 28,
        xp: 12,
      },
    ],
  },
  {
    id: "gary",
    name: "Gary",
    role: "Tack Shop",
    placeId: "tack_shop",
    dailyQuestPool: [
      {
        title: "Polish the Leather",
        blurb: "Visit Gary’s tack shop and browse a bridle or saddle pad.",
        coins: 24,
        xp: 11,
      },
    ],
  },
  {
    id: "ray",
    name: "Ray",
    role: "Clothes Shop",
    placeId: "clothes_shop",
    dailyQuestPool: [
      {
        title: "Show Ready",
        blurb: "Stop by Ray’s boutique — try a new outfit idea.",
        coins: 24,
        xp: 11,
      },
    ],
  },
  {
    id: "mark",
    name: "Mark",
    role: "Equipment Shop",
    placeId: "equipment_shop",
    dailyQuestPool: [
      {
        title: "Gear Check",
        blurb: "Visit Mark — ask about jumps, barrels, or a trailer.",
        coins: 26,
        xp: 13,
      },
    ],
  },
  {
    id: "heather",
    name: "Heather",
    role: "Farm #1",
    placeId: "farm_heather",
    dailyQuestPool: [
      {
        title: "Neighborly Visit",
        blurb: "Ride over to Heather’s farm and say hello.",
        coins: 30,
        xp: 15,
      },
    ],
  },
  {
    id: "arianna",
    name: "Arianna",
    role: "Farm #2",
    placeId: "farm_arianna",
    dailyQuestPool: [
      {
        title: "Fence Line",
        blurb: "Check Arianna’s south fence line on her farm.",
        coins: 32,
        xp: 16,
      },
    ],
  },
  {
    id: "liz",
    name: "Liz",
    role: "Farm #3",
    placeId: "farm_liz",
    dailyQuestPool: [
      {
        title: "Orchard Favor",
        blurb: "Help Liz by riding past her orchard gate.",
        coins: 32,
        xp: 16,
      },
    ],
  },
  {
    id: "bob",
    name: "Bob",
    role: "Racetrack Owner",
    placeId: "racetrack",
    dailyQuestPool: [
      {
        title: "Lap the Track",
        blurb: "Enter a practice race at Bob’s track.",
        coins: 50,
        xp: 28,
      },
    ],
  },
  {
    id: "abby",
    name: "Abby",
    role: "Dressage Arena",
    placeId: "dressage_arena",
    dailyQuestPool: [
      {
        title: "Collected Work",
        blurb: "School a dressage test at Abby’s arena.",
        coins: 48,
        xp: 28,
      },
    ],
  },
  {
    id: "hilary",
    name: "Hilary",
    role: "Jumping Arena",
    placeId: "jump_arena",
    dailyQuestPool: [
      {
        title: "Course Walk",
        blurb: "Ride Hilary’s jumping course — watch the jump bar.",
        coins: 48,
        xp: 28,
      },
    ],
  },
  {
    id: "olivia",
    name: "Olivia",
    role: "Barrel Arena",
    placeId: "barrel_arena",
    dailyQuestPool: [
      {
        title: "Cloverleaf",
        blurb: "Run barrels at Olivia’s — use fast-turn around the cans.",
        coins: 48,
        xp: 28,
      },
    ],
  },
];

export const STABLEHANDS: Stablehand[] = [
  {
    id: "danny",
    name: "Danny",
    hired: false,
    hireCost: 120,
    showFocus: "jumping",
    speed: 70,
    calmness: 55,
    workEthic: 80,
    horseCare: 65,
    desc: "Hired at Mark’s equipment shop. Sharp with jump schooling.",
  },
  {
    id: "joe",
    name: "Joe",
    hired: false,
    hireCost: 110,
    showFocus: "racing",
    speed: 85,
    calmness: 45,
    workEthic: 60,
    horseCare: 55,
    desc: "Fast hands, loves gallop work and track mornings.",
  },
  {
    id: "addie",
    name: "Addie",
    hired: false,
    hireCost: 130,
    showFocus: "dressage",
    speed: 50,
    calmness: 90,
    workEthic: 85,
    horseCare: 88,
    desc: "Quiet precision — collected work and soft hands.",
  },
  {
    id: "caroline",
    name: "Caroline",
    hired: false,
    hireCost: 125,
    showFocus: "barrel",
    speed: 75,
    calmness: 60,
    workEthic: 70,
    horseCare: 72,
    desc: "Quick turns and confident cloverleaf coaching.",
  },
];

export function stablehandById(id: StablehandId): Stablehand | undefined {
  return STABLEHANDS.find((s) => s.id === id);
}

export function trainingBonus(hand: Stablehand, kind: ShowKind): number {
  if (hand.showFocus !== kind) return hand.workEthic * 0.05;
  return hand.workEthic * 0.15 + hand.horseCare * 0.05;
}
