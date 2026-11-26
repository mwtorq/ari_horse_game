/** Shared sim types for Emerald Pasture deep game */

export type ShowKind = "jumping" | "dressage" | "barrel" | "racing";

export type HorseStats = {
  jumping: number;
  speed: number;
  turn: number;
  obedience: number;
  calmness: number;
  /** 0–100 specialty lean per show */
  specialty: Record<ShowKind, number>;
};

export type HorseNeeds = {
  hunger: number; // 0 = starving, 100 = full
  thirst: number;
  cleanliness: number;
  energy: number;
  happiness: number;
};

export type HorseRecord = {
  id: string;
  name: string;
  coat: string; // palette key
  breed: string;
  stats: HorseStats;
  needs: HorseNeeds;
  stallIndex: number | null; // 0–4 or null if pasture/wild
  owned: boolean;
  wild: boolean;
  inPasture: boolean;
  bonded: number; // 0–100
};

export type InventoryItem = {
  id: string;
  qty: number;
};

export type UnlockId =
  | "home_ranch"
  | "town_road"
  | "town_center"
  | "beach"
  | "forest"
  | "caves"
  | "mines"
  | "far_shows"
  | "north_farms"
  | "racetrack"
  | "dressage_arena"
  | "jump_arena"
  | "barrel_arena";

export type ShopId =
  | "treats"
  | "tack"
  | "clothes"
  | "equipment"
  | "plants"
  | "horses"
  | "breeder";

export type ShopItem = {
  id: string;
  name: string;
  price: number;
  shop: ShopId;
  kind: "consumable" | "tack" | "outfit" | "equipment" | "seed" | "tool" | "horse" | "boost";
  desc: string;
  /** optional effect keys */
  effect?: string;
};

export type QuestState = {
  id: string;
  title: string;
  blurb: string;
  npcId?: string;
  placeId?: string;
  kind: "daily" | "trail" | "npc" | "explore" | "show";
  done: boolean;
  rewardCoins: number;
  rewardXp: number;
  dayIssued: number;
};

export type CropPlot = {
  id: string;
  x: number;
  z: number;
  seedId: string | null;
  plantedAtMs: number;
  growMs: number;
  stage: 0 | 1 | 2 | 3; // 3 = harvestable
};

export type StablehandId = "danny" | "joe" | "addie" | "caroline";

export type Stablehand = {
  id: StablehandId;
  name: string;
  hired: boolean;
  hireCost: number;
  showFocus: ShowKind;
  speed: number;
  calmness: number;
  workEthic: number;
  horseCare: number;
  desc: string;
};
