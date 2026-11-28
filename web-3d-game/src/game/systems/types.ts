/** Shared sim types for A Horse Chapter */

export type ShowKind = "jumping" | "dressage" | "barrel" | "racing";
export const SHOW_KINDS: ShowKind[] = ["jumping", "dressage", "barrel", "racing"];

export type HorseStats = {
  jumping: number;
  speed: number;
  turn: number;
  obedience: number;
  calmness: number;
  /** 0–100 specialty lean per show */
  specialty: Record<ShowKind, number>;
};

export type PersonStats = {
  /** sprint meter — drains while running; walk and jump still work when empty */
  stamina: number;
  /** mood */
  emotion: number;
  /** body comfort: 0 freezing … 50 cozy … 100 overheating */
  temperature: number;
  /** grows with farm work; helps chores and jumps a little */
  strength: number;
};

export type HorseNeeds = {
  hunger: number; // 0 = starving, 100 = full
  thirst: number;
  cleanliness: number;
  energy: number;
  happiness: number;
};

export type ManeStyle = "natural" | "braided" | "ribbons" | "rosettes";
export type TailStyle = "natural" | "braided" | "ribbon";

export type HorseRecord = {
  id: string;
  name: string;
  coat: string; // palette key
  breed: string;
  sex: "mare" | "stallion" | "gelding";
  stats: HorseStats;
  needs: HorseNeeds;
  stallIndex: number | null; // 0–4
  owned: boolean;
  wild: boolean;
  inPasture: boolean;
  /** trust for wild horses, bond for owned */
  bonded: number;
  /** home meadow for wild horses (world coords); ignored when owned */
  homeX?: number;
  homeZ?: number;
  /** Mer-horse — horse + unicorn + mermaid; tame only underwater */
  merHorse?: boolean;
  mane: ManeStyle;
  tail: TailStyle;
  /** fanciness from grooming/styling today (0–100) */
  fancy: number;
  /** hay eaten today → small speed bonus */
  hayToday: boolean;
  tier: number;
  /** when set, Rosa sells this horse for experience instead of coins */
  xpCost?: number;
  /** fixed coin price at Rosa's (overrides marketPrice formula) */
  listPrice?: number;
  /** Equipped tack set id, or null for bareback. Migrated from global PlayerState.tackId on load. */
  tackId?: string | null;
};

export type InventoryItem = { id: string; qty: number };

export type ShopId = "treat" | "tack" | "clothes" | "equipment" | "plant" | "horse_market" | "breeder";

export type ItemKind =
  | "consumable"
  | "horse_food"
  | "tack"
  | "outfit"
  | "equipment"
  | "upgrade"
  | "seed"
  | "tool"
  | "boost"
  | "service"
  | "resource"
  | "crop";

export type ShopItem = {
  id: string;
  name: string;
  price: number;
  shop: ShopId | null;
  kind: ItemKind;
  desc: string;
  effect?: string;
  /** level needed to buy */
  level?: number;
  /** resources consumed in addition to coins (breeding) */
  needs?: Record<string, number>;
  xpCost?: number;
  /** sell value when traded */
  sell?: number;
  color?: number;
};

export type CounterKey =
  | "talk"
  | "ride_m"
  | "jumps"
  | "brush"
  | "wash"
  | "feed"
  | "water"
  | "harvest"
  | "plant"
  | "gather_wood"
  | "gather_herb"
  | "gather_gem"
  | "gather_crystal"
  | "gather_shell"
  | "apples"
  | "swim_s"
  | "gallop_s"
  | "buy_any"
  | "tame"
  | "pasture"
  | "style"
  | "shows"
  | "clear";

export type Objective =
  | { type: "count"; key: CounterKey; target: number }
  | { type: "deliver"; item: string; qty: number }
  | { type: "visit"; place: string }
  | { type: "show"; kind: ShowKind; minScore: number };

export type QuestState = {
  id: string;
  title: string;
  blurb: string;
  giver?: string;
  kind: "trail" | "npc" | "show_request";
  objective: Objective;
  /** counter baseline when accepted */
  base: number;
  progress: number;
  done: boolean;
  rewardCoins: number;
  rewardXp: number;
  day: number;
  /** region granted on completion */
  grants?: string;
};

export type CropPlot = {
  seedId: string | null;
  /** game minutes grown */
  grown: number;
  need: number;
  watered: boolean;
  nutrients: boolean;
  big: boolean;
  raked: boolean;
};

export type StablehandId = "danny" | "joe" | "addie" | "caroline";

export type Stablehand = {
  id: StablehandId;
  name: string;
  hired: boolean;
  hireCost: number;
  wage: number;
  showFocus: ShowKind;
  speed: number;
  calmness: number;
  workEthic: number;
  horseCare: number;
  desc: string;
  hiredAt: string;
};
