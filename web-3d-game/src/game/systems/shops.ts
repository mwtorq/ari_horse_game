import type { ShopId, ShopItem } from "./types.ts";

export const SHOP_ITEMS: ShopItem[] = [
  // ---------- Mary — treats, human snacks & elixirs, boosted food/water ----------
  { id: "horse_treat", name: "Horse Treat", price: 6, shop: "treat", kind: "horse_food", desc: "Sweet bite. Happiness +, builds trust with wild horses.", effect: "treat" },
  { id: "carrot", name: "Carrots", price: 4, shop: "treat", kind: "horse_food", desc: "Crunchy favorite. Small hunger + happiness.", effect: "carrot" },
  { id: "sugar", name: "Sugar Cubes", price: 3, shop: "treat", kind: "horse_food", desc: "Tiny reward. Big smiles, little food.", effect: "sugar" },
  { id: "power_grain", name: "Power Grain", price: 24, shop: "treat", kind: "horse_food", desc: "Boosted feed: hunger +45, energy +15.", effect: "power_grain" },
  { id: "energy_mash", name: "Energy Mash", price: 30, shop: "treat", kind: "horse_food", desc: "Warm mash: energy +35 before a show.", effect: "energy_mash", level: 3 },
  { id: "spring_water", name: "Spring Water", price: 14, shop: "treat", kind: "horse_food", desc: "Boosted water: thirst +60 and a calmer horse.", effect: "spring_water" },
  { id: "calm_tea", name: "Calm Tea (horse)", price: 26, shop: "treat", kind: "boost", desc: "Calmness +10 for the next show today.", effect: "calm_tea", level: 4 },
  { id: "apple_snack", name: "Apple (for you)", price: 5, shop: "treat", kind: "consumable", desc: "Restores your stamina and lets you jog faster for 60 s.", effect: "player_sprint" },
  { id: "chips", name: "Trail Chips (for you)", price: 7, shop: "treat", kind: "consumable", desc: "Walk 30% faster for 90 s.", effect: "player_speed" },
  { id: "lemonade", name: "Pink Lemonade (for you)", price: 9, shop: "treat", kind: "consumable", desc: "Full stamina refill.", effect: "player_stamina" },
  { id: "gallop_elixir", name: "Gallop Elixir", price: 40, shop: "treat", kind: "boost", desc: "Horse runs 15% faster for 2 game hours.", effect: "horse_speed", level: 5 },
  { id: "jump_elixir", name: "Spring-Step Elixir", price: 40, shop: "treat", kind: "boost", desc: "Higher jumps for 2 game hours.", effect: "horse_jump", level: 6 },
  /** Mer-horse treats — hidden in Mary’s shop until the player owns a mer-horse (B110) */
  { id: "kelp", name: "Fresh Kelp", price: 12, shop: "treat", kind: "horse_food", desc: "Mer-horse favorite. Builds trust underwater and keeps them healthy.", effect: "kelp" },
  { id: "mermaid_treat", name: "Sea Pearl Treat", price: 22, shop: "treat", kind: "horse_food", desc: "Special mer-horse treat. Big trust + happiness boost.", effect: "mermaid_treat" },
  { id: "coral_crunch", name: "Coral Crunch", price: 18, shop: "treat", kind: "horse_food", desc: "Crunchy reef snack for mer-horses only.", effect: "coral_crunch" },

  // ---------- Gary — tack ----------
  { id: "english_brown", name: "English — brown", price: 0, shop: null, kind: "tack", desc: "Brown English saddle, navy quilted pad, bridle + martingale.", color: 0x1e2a4a },
  { id: "english_black", name: "English — black", price: 0, shop: null, kind: "tack", desc: "Black English saddle, navy quilted pad, bridle + martingale.", color: 0x1e2a4a },
  { id: "western_brown", name: "Western — brown", price: 0, shop: null, kind: "tack", desc: "Brown Western saddle with horn and patterned blanket.", color: 0x8a2a2a },
  { id: "western_black", name: "Western — black", price: 0, shop: null, kind: "tack", desc: "Black Western saddle with horn and patterned blanket.", color: 0x1e2a4a },
  { id: "english_jump", name: "Jumping Set (burgundy)", price: 120, shop: "tack", kind: "tack", desc: "Close-contact saddle + martingale. Jumping +3 in shows.", color: 0x6a1a24, level: 2 },
  { id: "western_barrel", name: "Barrel Set (turquoise)", price: 140, shop: "tack", kind: "tack", desc: "Western barrel saddle. Turn +3 in shows.", color: 0x2a8a8a, level: 4 },
  { id: "english_show", name: "Dressage Show Set", price: 160, shop: "tack", kind: "tack", desc: "Black dressage saddle, white pad. Obedience +3 in shows.", color: 0xf4f2ec, level: 5 },
  { id: "english_race", name: "Racing Set", price: 180, shop: "tack", kind: "tack", desc: "Featherweight racing saddle. Speed +3 in races.", color: 0xf0c020, level: 6 },
  { id: "brush_kit", name: "Deluxe Brush Kit", price: 35, shop: "tack", kind: "tool", desc: "Brushing gives double cleanliness & fancy." },
  { id: "ribbons", name: "Mane Ribbons", price: 20, shop: "tack", kind: "tool", desc: "Unlocks ribbon & rosette mane styles at the wash rack." },

  // ---------- Ray — clothes ----------
  { id: "outfit_hoodie", name: "City Hoodie", price: 0, shop: null, kind: "outfit", desc: "The beige hoodie you wore in New York.", color: 0xc8b49a },
  { id: "outfit_puffer", name: "Navy Quilted Jacket", price: 60, shop: "clothes", kind: "outfit", desc: "Warm navy jacket with jods and tall boots.", color: 0x1e2a48 },
  { id: "outfit_swim", name: "Swim Set", price: 45, shop: "clothes", kind: "outfit", desc: "Swimwear for Silver Beach.", color: 0x2a8ab0, level: 3 },
  { id: "outfit_show", name: "Show Jacket", price: 120, shop: "clothes", kind: "outfit", desc: "Navy jacket, white breeches. +2 in dressage/jumping.", color: 0x1e2a4a, level: 4 },
  { id: "outfit_racing", name: "Jockey Silks", price: 110, shop: "clothes", kind: "outfit", desc: "Bright silks. +2 in racing.", color: 0xf0c020, level: 5 },
  { id: "outfit_summer", name: "Summer Tank & Shorts", price: 30, shop: "clothes", kind: "outfit", desc: "Lavender tank, khaki shorts and sneakers for hot days.", color: 0xa88ad0 },
  { id: "outfit_pony_tee", name: "Pink Pony Tee", price: 35, shop: "clothes", kind: "outfit", desc: "Pink horse-print tee, light jeans and paddock boots.", color: 0xf4b8cc },
  { id: "outfit_flannel", name: "Green Flannel Set", price: 40, shop: "clothes", kind: "outfit", desc: "Green flannel, light-wash jeans and Western boots.", color: 0x2e6a3a },
  { id: "outfit_pink", name: "Pink Hoodie & Tights", price: 50, shop: "clothes", kind: "outfit", desc: "Cozy pink hoodie, riding tights and pink sneakers.", color: 0xe88aac },
  { id: "outfit_rain", name: "Rainy Day Slicker", price: 55, shop: "clothes", kind: "outfit", desc: "Yellow slicker, jeans and green rain boots.", color: 0xf0c832, level: 2 },
  { id: "outfit_polo", name: "Schooling Polo Set", price: 65, shop: "clothes", kind: "outfit", desc: "White polo, navy breeches and paddock boots.", color: 0xf4f2ec, level: 2 },
  { id: "outfit_cowgirl", name: "Cowgirl Suede Set", price: 75, shop: "clothes", kind: "outfit", desc: "Suede jacket, jeans and red cowgirl boots.", color: 0xb07a4a, level: 2 },
  { id: "outfit_sweater", name: "Cream Sweater Set", price: 70, shop: "clothes", kind: "outfit", desc: "Cable-knit sweater, jodhpurs and tall black boots.", color: 0xece2cc, level: 3 },
  { id: "outfit_denim", name: "Denim Jacket Set", price: 80, shop: "clothes", kind: "outfit", desc: "Denim jacket, black jeans and Western boots.", color: 0x4a6a9a, level: 3 },
  { id: "outfit_vest", name: "Burgundy Vest Set", price: 85, shop: "clothes", kind: "outfit", desc: "Quilted vest, navy breeches and tall boots.", color: 0x6a1a2a, level: 3 },
  { id: "outfit_dressage", name: "Black Dressage Coat", price: 150, shop: "clothes", kind: "outfit", desc: "Classic black coat, white breeches and tall boots.", color: 0x161616, level: 6 },
  { id: "outfit_blouse", name: "White Blouse & Skirt", price: 38, shop: "clothes", kind: "outfit", desc: "Everyday white blouse with a denim skirt and blush flats.", color: 0xf8f6f0 },
  { id: "outfit_cardigan", name: "Rose Cardigan Set", price: 42, shop: "clothes", kind: "outfit", desc: "Soft rose cardigan, light jeans and pink sneakers.", color: 0xe8a0b4 },
  { id: "outfit_sky_tee", name: "Sky Tee & Shorts", price: 28, shop: "clothes", kind: "outfit", desc: "Casual sky-blue tee with jean shorts.", color: 0x8ec8e8 },
  { id: "outfit_overalls", name: "Denim Overalls", price: 48, shop: "clothes", kind: "outfit", desc: "Ranch-day overalls and sneakers.", color: 0x4a6a9a },
  { id: "outfit_western_day", name: "Everyday Western", price: 52, shop: "clothes", kind: "outfit", desc: "Plaid western shirt, jeans and boots — for town and trail.", color: 0xd8e8f0 },
  { id: "outfit_hunt", name: "Hunt Seat Show Coat", price: 130, shop: "clothes", kind: "outfit", desc: "Hunter-green show coat, tan breeches and field boots. +2 jumping.", color: 0x2a4a32, level: 3 },
  { id: "outfit_western_show", name: "Western Show Outfit", price: 125, shop: "clothes", kind: "outfit", desc: "Sparkly western shirt, tan chaps and red boots. +2 barrel.", color: 0x6a8a5a, level: 3 },
  { id: "outfit_barrel_show", name: "Barrel Show Shirt", price: 115, shop: "clothes", kind: "outfit", desc: "Bright barrel-racing shirt with black jeans. +2 barrel.", color: 0xe85a3a, level: 4 },
  { id: "outfit_show_white", name: "White Show Shirt Set", price: 100, shop: "clothes", kind: "outfit", desc: "Crisp white show shirt, white breeches and tall boots.", color: 0xffffff, level: 2 },

  // ---------- Mark — equipment & ranch upgrades ----------
  { id: "barn_paint", name: "Barn Paint & Repairs", price: 60, shop: "equipment", kind: "upgrade", desc: "Restore Great-Grandma Nina's barn to its old red.", effect: "upgrade_paint" },
  { id: "practice_jumps", name: "Practice Jumps (×3)", price: 90, shop: "equipment", kind: "upgrade", desc: "Schooling jumps appear in your home arena.", effect: "upgrade_jumps" },
  { id: "barrel_set", name: "Barrel Set", price: 80, shop: "equipment", kind: "upgrade", desc: "Cloverleaf barrels in your home arena.", effect: "upgrade_barrels" },
  { id: "auto_waterer", name: "Automatic Waterers", price: 220, shop: "equipment", kind: "upgrade", desc: "Stall horses get thirsty 3× slower.", effect: "upgrade_waterer", level: 4 },
  { id: "auto_care", name: "Barn Auto-Care System", price: 225, shop: "equipment", kind: "upgrade", desc: "One barn machine: auto grain, hay, and water for every horse in a stall. Unlocks at level 3.", effect: "upgrade_autocare", level: 3 },
  { id: "stall_comfort", name: "Comfort Stall Mats", price: 180, shop: "equipment", kind: "upgrade", desc: "Horses wake happier and rested.", effect: "upgrade_comfort", level: 3 },
  { id: "ranch_lights", name: "Ranch Lights", price: 120, shop: "equipment", kind: "upgrade", desc: "Lanterns light the barn yard at night.", effect: "upgrade_lights" },
  { id: "pasture_shelter", name: "Pasture Shelter", price: 200, shop: "equipment", kind: "upgrade", desc: "Turned-out horses gain extra happiness.", effect: "upgrade_shelter", level: 5 },
  { id: "horse_trailer", name: "Horse Trailer", price: 650, shop: "equipment", kind: "upgrade", desc: "Haul to the far show grounds (Highland & Riverside).", effect: "upgrade_trailer", level: 7 },
  { id: "pickaxe", name: "Pickaxe", price: 60, shop: "equipment", kind: "tool", desc: "Needed to mine gems and chip crystals." },
  { id: "axe", name: "Hatchet", price: 40, shop: "equipment", kind: "tool", desc: "Gather twice the firewood." },
  { id: "lawn_mower", name: "Push Mower", price: 10, shop: "equipment", kind: "tool", desc: "Cut tall ranch grass (E while on foot). Yields Cut Grass for hay. Grass grows back overnight." },
  { id: "scuba_gear", name: "Scuba Gear", price: 280, shop: "equipment", kind: "tool", desc: "Dive deep to the underwater city. Wear it to swim beyond the reef.", level: 2 },

  // ---------- Frank — plants ----------
  { id: "seed_clover", name: "Clover Seeds", price: 8, shop: "plant", kind: "seed", desc: "Fast crop (2 game hrs). Sells for 18.", sell: 18 },
  { id: "seed_carrot", name: "Carrot Seeds", price: 10, shop: "plant", kind: "seed", desc: "3 game hrs. Feed your horse or sell for 22.", sell: 22 },
  { id: "seed_wheat", name: "Wheat Seeds", price: 12, shop: "plant", kind: "seed", desc: "4 game hrs. Sells for 30.", sell: 30 },
  { id: "seed_strawberry", name: "Strawberry Seeds", price: 18, shop: "plant", kind: "seed", desc: "5 game hrs. Sells for 44.", sell: 44, level: 2 },
  { id: "seed_sunflower", name: "Sunflower Seeds", price: 20, shop: "plant", kind: "seed", desc: "6 game hrs. Sells for 52.", sell: 52, level: 3 },
  { id: "seed_rose", name: "Rose Seeds", price: 30, shop: "plant", kind: "seed", desc: "8 game hrs. Sells for 80.", sell: 80, level: 5 },
  { id: "watering_can", name: "Watering Can", price: 0, shop: null, kind: "tool", desc: "Fill it at the garden well, then water a plot: grows 50% faster that day." },
  { id: "rake", name: "Rake", price: 22, shop: "plant", kind: "tool", desc: "Rake a plot before planting: +1 harvest." },
  { id: "nutrients", name: "Nutrients", price: 12, shop: "plant", kind: "boost", desc: "Feed a growing plot: grows 30% faster." },
  { id: "fast_grow", name: "Fast-Grow Elixir", price: 35, shop: "plant", kind: "boost", desc: "Instantly finishes half the remaining growth." },
  { id: "big_plant", name: "Bigger-Plant Elixir", price: 40, shop: "plant", kind: "boost", desc: "Giant plant: double harvest." },

  // ---------- resources & crops (not sold in shops; sold to NPCs) ----------
  { id: "cut_grass", name: "Cut Grass", price: 0, shop: null, kind: "resource", desc: "Fresh clippings from the mower. Feed as hay substitute or sell to Mark.", sell: 4 },
  { id: "hay_flake", name: "Hay Flake", price: 0, shop: null, kind: "horse_food", desc: "Free hay from the barn loft (hold up to 5). Makes your horse a bit faster today.", effect: "hay" },
  { id: "grain_scoop", name: "Grain Scoop", price: 0, shop: null, kind: "horse_food", desc: "Free grain from the feed room (hold up to 5).", effect: "grain" },
  { id: "water_bucket", name: "Water Bucket", price: 0, shop: null, kind: "horse_food", desc: "Free well water.", effect: "water" },
  { id: "apple", name: "Orchard Apple", price: 0, shop: null, kind: "horse_food", desc: "Fresh apple — your horse loves it.", effect: "apple", sell: 4 },
  { id: "wood", name: "Firewood", price: 0, shop: null, kind: "resource", desc: "Mark buys firewood.", sell: 6 },
  { id: "herb", name: "Wild Herbs", price: 0, shop: null, kind: "resource", desc: "Frank buys herbs.", sell: 9 },
  { id: "mushroom", name: "Mushrooms", price: 0, shop: null, kind: "resource", desc: "Mary buys mushrooms.", sell: 8 },
  { id: "shell", name: "Seashell", price: 0, shop: null, kind: "resource", desc: "Ray buys shells for jewelry.", sell: 7 },
  { id: "crystal", name: "Cave Crystal", price: 0, shop: null, kind: "resource", desc: "Used in elite breeding. Mark buys them.", sell: 25 },
  { id: "ruby", name: "Ruby", price: 0, shop: null, kind: "resource", desc: "Gem for quality/elite breeding.", sell: 40 },
  { id: "sapphire", name: "Sapphire", price: 0, shop: null, kind: "resource", desc: "Gem for quality/elite breeding.", sell: 45 },
  { id: "emerald", name: "Emerald", price: 0, shop: null, kind: "resource", desc: "Gem for elite breeding.", sell: 55 },
  { id: "crop_clover", name: "Clover", price: 0, shop: null, kind: "crop", desc: "Sell to Frank.", sell: 18 },
  { id: "crop_carrot", name: "Carrot Bunch", price: 0, shop: null, kind: "crop", desc: "Sell to Frank or feed your horse.", sell: 22, effect: "carrot" },
  { id: "crop_wheat", name: "Wheat Sheaf", price: 0, shop: null, kind: "crop", desc: "Sell to Frank.", sell: 30 },
  { id: "crop_strawberry", name: "Strawberries", price: 0, shop: null, kind: "crop", desc: "Sell to Frank.", sell: 44 },
  { id: "crop_sunflower", name: "Sunflower", price: 0, shop: null, kind: "crop", desc: "Sell to Frank.", sell: 52 },
  { id: "crop_rose", name: "Rose Bouquet", price: 0, shop: null, kind: "crop", desc: "Sell to Frank.", sell: 80 },
];

/** Which NPC buys which goods (their shop's "Sell" section) */
export const BUYERS: Record<ShopId, string[]> = {
  // Frank — plants you grew + wild herbs
  plant: ["crop_clover", "crop_carrot", "crop_wheat", "crop_strawberry", "crop_sunflower", "crop_rose", "herb"],
  // Mark — lumber and mined gems
  equipment: ["wood", "cut_grass", "crystal", "ruby", "sapphire", "emerald"],
  // Mary — forage and orchard finds for her kitchen
  treat: ["mushroom", "apple", "crop_carrot", "herb"],
  // Gary — shells and sparkly stones for fancy tack
  tack: ["shell", "crystal", "ruby"],
  clothes: ["shell"],
  horse_market: [],
  breeder: [],
};

export const BUYER_BLURB: Partial<Record<ShopId, string>> = {
  plant: "Frank buys plants you've grown and wild herbs.",
  equipment: "Mark buys firewood, cut grass, and gems from the mines.",
  treat: "Mary buys mushrooms, apples, carrots, and herbs.",
  tack: "Gary buys shells and gems to dress up his tack.",
  clothes: "Ray buys seashells for jewelry.",
};

/** Friendly backpack category for an item kind */
export function backpackCategory(kind: string): { id: string; title: string; order: number } {
  switch (kind) {
    case "seed":
      return { id: "seed", title: "Seeds", order: 1 };
    case "crop":
      return { id: "crop", title: "Crops & plants", order: 2 };
    case "resource":
      return { id: "resource", title: "Resources", order: 3 };
    case "horse_food":
      return { id: "horse_food", title: "Horse feed", order: 4 };
    case "tool":
      return { id: "tool", title: "Tools", order: 5 };
    case "boost":
      return { id: "boost", title: "Boosts & elixirs", order: 6 };
    case "consumable":
      return { id: "consumable", title: "Snacks for you", order: 7 };
    default:
      return { id: "other", title: "Other", order: 8 };
  }
}

export const SHOP_LABELS: Record<ShopId, string> = {
  treat: "Mary’s Treats",
  tack: "Gary’s Tack",
  clothes: "Ray’s Boutique",
  equipment: "Mark’s Equipment",
  plant: "Frank’s Garden",
  horse_market: "Rosa’s Horses",
  breeder: "Juan’s Breeding Barn",
};

const MER_TREAT_IDS = new Set(["kelp", "mermaid_treat", "coral_crunch"]);

/** True when the player owns at least one mer-horse (not merely unlocked by quest). */
export function ownsMerHorse(horses: { owned?: boolean; merHorse?: boolean }[]): boolean {
  return horses.some((h) => h.owned && h.merHorse);
}

export function itemsForShop(shop: ShopId, opts?: { ownsMerHorse?: boolean }): ShopItem[] {
  return SHOP_ITEMS.filter((i) => {
    if (i.shop !== shop) return false;
    // B110: Mary’s mer treats appear only after owning a mer-horse
    if (shop === "treat" && MER_TREAT_IDS.has(i.id) && !opts?.ownsMerHorse) return false;
    return true;
  });
}

export function itemById(id: string): ShopItem | undefined {
  return SHOP_ITEMS.find((i) => i.id === id);
}

export const SEED_GROW_MIN: Record<string, number> = {
  seed_clover: 120,
  seed_carrot: 180,
  seed_wheat: 240,
  seed_strawberry: 300,
  seed_sunflower: 360,
  seed_rose: 480,
};

export const CROP_COLOR: Record<string, number> = {
  seed_clover: 0x7ad06a,
  seed_carrot: 0xff8a30,
  seed_wheat: 0xe8c860,
  seed_strawberry: 0xe83a4a,
  seed_sunflower: 0xffd030,
  seed_rose: 0xff5a8a,
};

export type BreedTier = {
  id: "basic" | "quality" | "elite";
  name: string;
  coins: number;
  xp: number;
  level: number;
  resources: Record<string, number>;
  statBonus: number;
  desc: string;
};

export const BREED_TIERS: BreedTier[] = [
  { id: "basic", name: "Basic Breeding", coins: 120, xp: 30, level: 3, resources: {}, statBonus: 0, desc: "Foal averages its parents." },
  { id: "quality", name: "Quality Breeding", coins: 300, xp: 90, level: 8, resources: { ruby: 1, sapphire: 1 }, statBonus: 8, desc: "Better lines: +8 to foal stats." },
  { id: "elite", name: "Elite Breeding", coins: 650, xp: 220, level: 15, resources: { emerald: 2, crystal: 2, ruby: 1 }, statBonus: 16, desc: "Champion lines: +16 to foal stats." },
];

/** What a customer pays at your farm stand — better than selling to a shop */
export function standPrice(id: string): number {
  const it = itemById(id);
  return Math.max(2, Math.round((it?.sell ?? it?.price ?? 2) * 1.5));
}

/** Items you can put out on your farm stand (anything a shop would buy from you) */
export function standable(id: string): boolean {
  const it = itemById(id);
  return !!it && (it.sell ?? 0) > 0;
}
