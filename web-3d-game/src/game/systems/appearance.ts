/**
 * Locked character + horse catalog (Project chat Nov 11, people/horse-options v12).
 * Body form follows the Barbie Ride & Rescue reference; colors come from here.
 */

export type Sex = "female" | "male";
export type SkinId = "light" | "dark";
export type HairStyle =
  | "long"
  | "bob"
  | "wavy_long"
  | "wavy_bob"
  | "braid"
  | "pigtails"
  | "ponytail"
  | "bun"
  | "short"
  | "short_pony";
export type HairColorId = "brown" | "black" | "blonde";
export type ShirtId =
  | "plaid_red"
  | "plaid_blue"
  | "tee_horse"
  | "sweater_horse"
  | "hoodie"
  | "show_jacket"
  | "puffer_navy"
  | "silks"
  | "swim_top"
  | "flannel_green"
  | "suede_fringe"
  | "hoodie_pink"
  | "rain_yellow"
  | "polo_white"
  | "sweater_cream"
  | "vest_burgundy"
  | "denim_jacket"
  | "tank_purple"
  | "tee_pink_horse"
  | "show_black"
  | "blouse_white"
  | "cardigan_rose"
  | "tee_sky"
  | "overalls_blue"
  | "jacket_western"
  | "show_hunt"
  | "show_western"
  | "show_barrel"
  | "show_white";
export type PantsId = "jeans" | "jods" | "shorts" | "breeches_white" | "swim_bottom" | "jeans_light" | "jeans_black" | "leggings_pink" | "breeches_navy" | "shorts_khaki" | "skirt_denim" | "chaps_tan" | "breeches_tan";
export type ShoesId = "paddock" | "western" | "sneakers" | "bare" | "cowboy_red" | "sneakers_pink" | "rain_boots" | "tall_black" | "flats_blush" | "show_boots_brown";

export type PlayerLook = {
  sex: Sex;
  skin: SkinId;
  hair: HairStyle;
  hairColor: HairColorId;
  shirt: ShirtId;
  pants: PantsId;
  shoes: ShoesId;
};

export const SKIN: Record<SkinId, { label: string; color: number; blush: string; lip: string }> = {
  light: { label: "Light", color: 0xf2d0b8, blush: "rgba(232,120,120,0.28)", lip: "#c8646a" },
  dark: { label: "Dark", color: 0x5a3828, blush: "rgba(150,60,60,0.25)", lip: "#7a3a36" },
};

export const HAIR_COLOR: Record<HairColorId, { label: string; color: number; shade: number }> = {
  brown: { label: "Brown", color: 0x5a3a24, shade: 0x3e2716 },
  black: { label: "Black", color: 0x1a1410, shade: 0x0c0907 },
  blonde: { label: "Blonde", color: 0xd8b878, shade: 0xb08e50 },
};

export const GIRL_HAIR: { id: HairStyle; label: string }[] = [
  { id: "long", label: "Long past shoulders" },
  { id: "bob", label: "Short bob" },
  { id: "wavy_long", label: "Wavy long" },
  { id: "wavy_bob", label: "Wavy bob" },
  { id: "braid", label: "Braid" },
  { id: "pigtails", label: "Pigtails" },
  { id: "ponytail", label: "Ponytail" },
  { id: "bun", label: "Bun" },
];
export const BOY_HAIR: { id: HairStyle; label: string }[] = [
  { id: "short", label: "Pretty short" },
  { id: "short_pony", label: "Short ponytail" },
];

export type ShirtDef = { label: string; base: number; pattern: "plaid" | "print" | "knit" | "plain" | "quilt" | "silks"; accent: number; sleeves: "long" | "short" | "none"; catalog: boolean };
export const SHIRTS: Record<ShirtId, ShirtDef> = {
  plaid_red: { label: "Red plaid (long sleeve)", base: 0xb02a2a, pattern: "plaid", accent: 0x1a1a1a, sleeves: "long", catalog: true },
  plaid_blue: { label: "Blue plaid (long sleeve)", base: 0x2a4a8a, pattern: "plaid", accent: 0xe8e8f0, sleeves: "long", catalog: true },
  tee_horse: { label: "Rearing-horse tee", base: 0xf0e6d4, pattern: "print", accent: 0x6a4224, sleeves: "short", catalog: true },
  sweater_horse: { label: "Horse sweater", base: 0xb08a62, pattern: "knit", accent: 0xf0e6d4, sleeves: "long", catalog: true },
  hoodie: { label: "Beige hoodie", base: 0xa4825c, pattern: "plain", accent: 0x7e6244, sleeves: "long", catalog: false },
  show_jacket: { label: "Navy show jacket", base: 0x1e2a4a, pattern: "plain", accent: 0xf4f0e8, sleeves: "long", catalog: false },
  puffer_navy: { label: "Navy quilted jacket", base: 0x1e2a48, pattern: "quilt", accent: 0x2a3a60, sleeves: "long", catalog: false },
  silks: { label: "Racing silks", base: 0xf0c020, pattern: "silks", accent: 0x1e5aa8, sleeves: "long", catalog: false },
  swim_top: { label: "Swim top", base: 0x2a8ab0, pattern: "plain", accent: 0xffffff, sleeves: "none", catalog: false },
  flannel_green: { label: "Green flannel", base: 0x2e6a3a, pattern: "plaid", accent: 0x1a1a1a, sleeves: "long", catalog: false },
  suede_fringe: { label: "Suede cowgirl jacket", base: 0xb07a4a, pattern: "plain", accent: 0x8a5a32, sleeves: "long", catalog: false },
  hoodie_pink: { label: "Dusty rose hoodie", base: 0xb88878, pattern: "plain", accent: 0x8a6458, sleeves: "long", catalog: false },
  rain_yellow: { label: "Yellow rain slicker", base: 0xf0c832, pattern: "plain", accent: 0xc8a020, sleeves: "long", catalog: false },
  polo_white: { label: "White riding polo", base: 0xf4f2ec, pattern: "plain", accent: 0x1e2a4a, sleeves: "short", catalog: false },
  sweater_cream: { label: "Cream cable sweater", base: 0xece2cc, pattern: "knit", accent: 0xd8ccb0, sleeves: "long", catalog: false },
  vest_burgundy: { label: "Burgundy quilted vest", base: 0x6a1a2a, pattern: "quilt", accent: 0x4a1220, sleeves: "long", catalog: false },
  denim_jacket: { label: "Denim jacket", base: 0x4a6a9a, pattern: "plain", accent: 0x34507a, sleeves: "long", catalog: false },
  tank_purple: { label: "Sage tank top", base: 0x7a9a78, pattern: "plain", accent: 0xffffff, sleeves: "none", catalog: false },
  tee_pink_horse: { label: "Cream horse tee", base: 0xe8d8c4, pattern: "print", accent: 0x6a4224, sleeves: "short", catalog: false },
  show_black: { label: "Black dressage coat", base: 0x161616, pattern: "plain", accent: 0xf4f0e8, sleeves: "long", catalog: false },
  blouse_white: { label: "White blouse", base: 0xf8f6f0, pattern: "plain", accent: 0xe8e4dc, sleeves: "short", catalog: false },
  cardigan_rose: { label: "Oatmeal cardigan", base: 0xd8c8b0, pattern: "knit", accent: 0xb8a888, sleeves: "long", catalog: false },
  tee_sky: { label: "Sky-blue tee", base: 0x8ec8e8, pattern: "plain", accent: 0xffffff, sleeves: "short", catalog: false },
  overalls_blue: { label: "Denim overalls top", base: 0x4a6a9a, pattern: "plain", accent: 0xd8b060, sleeves: "none", catalog: false },
  jacket_western: { label: "Western shirt", base: 0xd8e8f0, pattern: "plaid", accent: 0x2a4a8a, sleeves: "long", catalog: false },
  show_hunt: { label: "Hunt coat (hunter green)", base: 0x2a4a32, pattern: "plain", accent: 0xf4f0e8, sleeves: "long", catalog: false },
  show_western: { label: "Western show shirt", base: 0xffffff, pattern: "plain", accent: 0x6a8a5a, sleeves: "long", catalog: false },
  show_barrel: { label: "Barrel racing shirt", base: 0xe85a3a, pattern: "silks", accent: 0xf0c020, sleeves: "long", catalog: false },
  show_white: { label: "White show shirt", base: 0xffffff, pattern: "plain", accent: 0x1e2a4a, sleeves: "long", catalog: false },
};

export type PantsDef = { label: string; color: number; patch?: number; belt?: number; length: "long" | "short"; catalog: boolean };
export const PANTS: Record<PantsId, PantsDef> = {
  jeans: { label: "Western jeans", color: 0x23365e, belt: 0x5a3a22, length: "long", catalog: true },
  jods: { label: "English jodhpurs", color: 0xc8aa82, patch: 0x8a6a48, length: "long", catalog: true },
  shorts: { label: "Jean shorts", color: 0x34558a, length: "short", catalog: true },
  breeches_white: { label: "White show breeches", color: 0xf2efe8, patch: 0xdedad2, length: "long", catalog: false },
  swim_bottom: { label: "Swim shorts", color: 0x2a8ab0, length: "short", catalog: false },
  jeans_light: { label: "Light-wash jeans", color: 0x6a8ab8, belt: 0x5a3a22, length: "long", catalog: false },
  jeans_black: { label: "Black jeans", color: 0x1e1e24, belt: 0x2a2a2a, length: "long", catalog: false },
  leggings_pink: { label: "Mocha riding tights", color: 0x8a6a58, patch: 0x6a4a3a, length: "long", catalog: false },
  breeches_navy: { label: "Navy breeches", color: 0x24305a, patch: 0x1a2240, length: "long", catalog: false },
  shorts_khaki: { label: "Khaki shorts", color: 0xc8b48a, length: "short", catalog: false },
  skirt_denim: { label: "Denim skirt", color: 0x4a6a9a, length: "short", catalog: false },
  chaps_tan: { label: "Tan show chaps", color: 0xc8a070, patch: 0xa88050, length: "long", catalog: false },
  breeches_tan: { label: "Tan show breeches", color: 0xd8c4a0, patch: 0xb8a080, length: "long", catalog: false },
};

export type ShoesDef = { label: string; color: number; height: number; heel: boolean; laced: boolean; catalog: boolean };
export const SHOES: Record<ShoesId, ShoesDef> = {
  paddock: { label: "Short English boots", color: 0x5a3220, height: 0.13, heel: false, laced: true, catalog: true },
  western: { label: "Tall Western boots", color: 0x7a4626, height: 0.36, heel: true, laced: false, catalog: true },
  sneakers: { label: "Sneakers", color: 0xf2f2f2, height: 0.08, heel: false, laced: true, catalog: false },
  bare: { label: "Bare feet", color: 0, height: 0, heel: false, laced: false, catalog: false },
  cowboy_red: { label: "Red cowgirl boots", color: 0x9a2a2a, height: 0.34, heel: true, laced: false, catalog: false },
  sneakers_pink: { label: "Cream sneakers", color: 0xe8dcc8, height: 0.08, heel: false, laced: true, catalog: false },
  rain_boots: { label: "Green rain boots", color: 0x2e5a34, height: 0.3, heel: false, laced: false, catalog: false },
  tall_black: { label: "Tall black riding boots", color: 0x141212, height: 0.4, heel: false, laced: false, catalog: false },
  flats_blush: { label: "Tan flats", color: 0xc8a888, height: 0.06, heel: false, laced: false, catalog: false },
  show_boots_brown: { label: "Brown field boots", color: 0x5a3220, height: 0.38, heel: false, laced: false, catalog: false },
};

/** Shop extras unlock these slots (catalog items are always available) */
export const OUTFIT_SLOTS: Record<string, Partial<PlayerLook>> = {
  outfit_show: { shirt: "show_jacket", pants: "breeches_white", shoes: "western" },
  outfit_puffer: { shirt: "puffer_navy", pants: "jods", shoes: "western" },
  outfit_racing: { shirt: "silks", pants: "breeches_white", shoes: "paddock" },
  outfit_swim: { shirt: "swim_top", pants: "swim_bottom", shoes: "bare" },
  outfit_hoodie: { shirt: "hoodie", pants: "jeans", shoes: "sneakers" },
  outfit_summer: { shirt: "tank_purple", pants: "shorts_khaki", shoes: "sneakers" },
  outfit_flannel: { shirt: "flannel_green", pants: "jeans_light", shoes: "western" },
  outfit_pink: { shirt: "hoodie_pink", pants: "leggings_pink", shoes: "sneakers_pink" },
  outfit_pony_tee: { shirt: "tee_pink_horse", pants: "jeans_light", shoes: "paddock" },
  outfit_rain: { shirt: "rain_yellow", pants: "jeans", shoes: "rain_boots" },
  outfit_polo: { shirt: "polo_white", pants: "breeches_navy", shoes: "paddock" },
  outfit_cowgirl: { shirt: "suede_fringe", pants: "jeans", shoes: "cowboy_red" },
  outfit_sweater: { shirt: "sweater_cream", pants: "jods", shoes: "tall_black" },
  outfit_denim: { shirt: "denim_jacket", pants: "jeans_black", shoes: "western" },
  outfit_vest: { shirt: "vest_burgundy", pants: "breeches_navy", shoes: "tall_black" },
  outfit_dressage: { shirt: "show_black", pants: "breeches_white", shoes: "tall_black" },
  // everyday / casual
  outfit_blouse: { shirt: "blouse_white", pants: "skirt_denim", shoes: "flats_blush" },
  outfit_cardigan: { shirt: "cardigan_rose", pants: "jeans_light", shoes: "sneakers_pink" },
  outfit_sky_tee: { shirt: "tee_sky", pants: "shorts", shoes: "sneakers" },
  outfit_overalls: { shirt: "overalls_blue", pants: "jeans", shoes: "sneakers" },
  outfit_western_day: { shirt: "jacket_western", pants: "jeans", shoes: "western" },
  // show ring
  outfit_hunt: { shirt: "show_hunt", pants: "breeches_tan", shoes: "show_boots_brown" },
  outfit_western_show: { shirt: "show_western", pants: "chaps_tan", shoes: "cowboy_red" },
  outfit_barrel_show: { shirt: "show_barrel", pants: "jeans_black", shoes: "cowboy_red" },
  outfit_show_white: { shirt: "show_white", pants: "breeches_white", shoes: "tall_black" },
};

export const GAME_TITLE = "A Horse Chapter";
export const DEFAULT_FARM_NAME = "Emerald Pasture";
export const FARM_NAME_MAX = 24;

/** Trimmed, length-capped farm name; falls back to the default when blank */
export function cleanFarmName(raw: string | undefined | null): string {
  const s = (raw ?? "").replace(/\s+/g, " ").trim().slice(0, FARM_NAME_MAX);
  return s || DEFAULT_FARM_NAME;
}

export function defaultLook(sex: Sex = "female"): PlayerLook {
  return sex === "female"
    ? { sex, skin: "light", hair: "ponytail", hairColor: "brown", shirt: "plaid_red", pants: "jods", shoes: "paddock" }
    : { sex, skin: "light", hair: "short", hairColor: "brown", shirt: "plaid_blue", pants: "jeans", shoes: "western" };
}

// ---------------------------------------------------------------- horses

export type FaceMark = "none" | "star" | "blaze" | "stripe" | "snip";
export type CoatDef = {
  label: string;
  body: number;
  /** slightly lighter/darker tone for underside + muzzle */
  shade: number;
  mane: number;
  /** lower-leg "points" color (bay/brown) — null = same as body */
  points: number | null;
  hoof: number;
  face: FaceMark;
  /** white socks: [LF, RF, LH, RH] */
  socks: [boolean, boolean, boolean, boolean];
  dapple?: boolean;
  paint?: boolean;
};

/** Morgan starter colors (v12 sheet) plus market/wild coats */
export const COATS: Record<string, CoatDef> = {
  morgan_tan: { label: "Tan", body: 0xc8955a, shade: 0xa87840, mane: 0xb07a44, points: null, hoof: 0x4a3a30, face: "star", socks: [false, false, false, false] },
  morgan_black: { label: "Black", body: 0x1e1c1e, shade: 0x141214, mane: 0x0c0a0c, points: null, hoof: 0x2a2624, face: "none", socks: [false, false, false, false] },
  morgan_brown: { label: "Brown", body: 0x6a3a1c, shade: 0x4e2a14, mane: 0x141010, points: 0x2a1a12, hoof: 0x3a2e28, face: "blaze", socks: [false, false, false, false] },
  morgan_white: { label: "White", body: 0xece6da, shade: 0xd6cebe, mane: 0xf4f0e6, points: null, hoof: 0x8a8480, face: "none", socks: [false, false, false, false] },
  morgan_bay: { label: "Bay", body: 0x8a4420, shade: 0x6a3216, mane: 0x141010, points: 0x161210, hoof: 0x3a2e28, face: "star", socks: [true, false, true, true] },
  chestnut: { label: "Chestnut", body: 0xa85a2a, shade: 0x86441e, mane: 0xb8642e, points: null, hoof: 0x4a3a30, face: "blaze", socks: [false, true, true, false] },
  palomino: { label: "Palomino", body: 0xdcb070, shade: 0xc0944e, mane: 0xf6ecd4, points: null, hoof: 0x5a4a40, face: "blaze", socks: [true, true, false, false] },
  dappleGrey: { label: "Dapple grey", body: 0xb8b8b8, shade: 0x8a8a8c, mane: 0xe4e4e4, points: 0x5a5a5e, hoof: 0x4a4648, face: "none", socks: [false, false, false, false], dapple: true },
  buckskin: { label: "Buckskin", body: 0xd2a868, shade: 0xb08848, mane: 0x1a1612, points: 0x1a1612, hoof: 0x2e2824, face: "none", socks: [false, false, false, false] },
  paint: { label: "Paint", body: 0x8a4a26, shade: 0x6a3a1e, mane: 0x2a1e18, points: null, hoof: 0x6a5a50, face: "blaze", socks: [true, true, true, true], paint: true },
  cream: { label: "Cream", body: 0xe8d5bc, shade: 0xd4c0a4, mane: 0xf5ecd8, points: null, hoof: 0x8a7a6a, face: "none", socks: [false, false, false, false] },
  lesson_brown: { label: "Old brown", body: 0x6a4428, shade: 0x543420, mane: 0x2a1c14, points: 0x2a1c14, hoof: 0x3a2e28, face: "none", socks: [false, false, false, false] },
  /** Mer-horse coats — soft sea-toned, not cartoon candy */
  mer_pearl: { label: "Sea Pearl", body: 0xd8c8b0, shade: 0xb8a890, mane: 0x6a8a98, points: null, hoof: 0x5a6a70, face: "star", socks: [false, false, false, false] },
  mer_tide: { label: "Tide Bay", body: 0x6a5a48, shade: 0x4a3a30, mane: 0x3a6878, points: 0x2a3a40, hoof: 0x3a4a50, face: "blaze", socks: [true, false, true, false] },
  mer_reef: { label: "Reef Grey", body: 0x8a9098, shade: 0x6a7078, mane: 0x4a8890, points: null, hoof: 0x4a5058, face: "snip", socks: [false, true, false, true] },
};
export const MORGAN_COATS = ["morgan_tan", "morgan_black", "morgan_brown", "morgan_white", "morgan_bay"] as const;
export const MARKET_COATS = ["morgan_bay", "morgan_brown", "chestnut", "palomino", "dappleGrey", "buckskin", "paint", "morgan_black", "cream", "morgan_tan", "morgan_white"];

export function coatDef(id: string): CoatDef {
  return COATS[id] ?? COATS.morgan_bay!;
}

/** Breed body shape — Barbie-slender across the board, Morgan slightly fuller in the neck */
export type BreedShape = { label: string; height: number; neck: number; crest: number; leg: number; body: number; tailSet: number; dish: number };
export const BREEDS: Record<string, BreedShape> = {
  morgan: { label: "Morgan", height: 1.0, neck: 1.0, crest: 1.18, leg: 1.0, body: 1.0, tailSet: 0.55, dish: 0 },
  arabian: { label: "Arabian", height: 0.97, neck: 1.06, crest: 1.0, leg: 1.02, body: 0.95, tailSet: 0.85, dish: 1 },
  thoroughbred: { label: "Thoroughbred", height: 1.06, neck: 1.08, crest: 0.95, leg: 1.08, body: 1.02, tailSet: 0.6, dish: 0 },
  quarter: { label: "Quarter Horse", height: 1.0, neck: 0.95, crest: 1.1, leg: 0.97, body: 1.04, tailSet: 0.5, dish: 0 },
  paint: { label: "Paint Horse", height: 1.0, neck: 0.98, crest: 1.08, leg: 0.98, body: 1.03, tailSet: 0.5, dish: 0 },
  merhorse: { label: "Mer-Horse", height: 0.98, neck: 1.04, crest: 1.12, leg: 1.0, body: 0.97, tailSet: 0.9, dish: 0.6 },
};

export function breedShape(id: string): BreedShape {
  return BREEDS[id] ?? BREEDS.morgan!;
}

// ---------------------------------------------------------------- tack

export type TackStyle = "english" | "western";
export type TackDef = { label: string; style: TackStyle; leather: number; pad: number; padTrim: number; boots: number; pattern: "quilt" | "navajo" | "plain"; martingale: boolean; price: number };
export const TACK: Record<string, TackDef> = {
  english_brown: { label: "English — brown", style: "english", leather: 0x6a3a1e, pad: 0x1e2a4a, padTrim: 0x6a3a1e, boots: 0x5a3220, pattern: "quilt", martingale: true, price: 0 },
  english_black: { label: "English — black", style: "english", leather: 0x1c1a1a, pad: 0x1e2a4a, padTrim: 0x1c1a1a, boots: 0x1c1a1a, pattern: "quilt", martingale: true, price: 0 },
  western_brown: { label: "Western — brown", style: "western", leather: 0x7a4422, pad: 0x8a2a2a, padTrim: 0x1e2a4a, boots: 0x5a3220, pattern: "navajo", martingale: false, price: 0 },
  western_black: { label: "Western — black", style: "western", leather: 0x22201e, pad: 0x1e2a4a, padTrim: 0x8a2a2a, boots: 0x1c1a1a, pattern: "navajo", martingale: false, price: 0 },
  english_show: { label: "Dressage show (white pad)", style: "english", leather: 0x141212, pad: 0xf4f2ec, padTrim: 0x141212, boots: 0xf4f2ec, pattern: "quilt", martingale: false, price: 160 },
  english_jump: { label: "Jumping set (burgundy)", style: "english", leather: 0x5a2e18, pad: 0x6a1a24, padTrim: 0xd8b878, boots: 0x6a1a24, pattern: "quilt", martingale: true, price: 120 },
  western_barrel: { label: "Barrel set (turquoise)", style: "western", leather: 0x6a3a1e, pad: 0x2a8a8a, padTrim: 0x7a2a2a, boots: 0x2a8a8a, pattern: "navajo", martingale: false, price: 140 },
  english_race: { label: "Racing set (light)", style: "english", leather: 0x2a2a2a, pad: 0xf0c020, padTrim: 0x1e5aa8, boots: 0xf2f2f2, pattern: "plain", martingale: false, price: 180 },
};
export const STARTER_TACK = ["english_brown", "english_black", "western_brown", "western_black"] as const;

export function tackDef(id: string): TackDef {
  return TACK[id] ?? TACK.english_brown!;
}
