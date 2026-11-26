/**
 * Local profiles: each profile is a separate save slot in localStorage.
 * The game autosaves into the active profile; the title screen lists them.
 */

export type ProfileMeta = {
  id: string;
  name: string;
  horseName: string;
  farmName?: string;
  level: number;
  day: number;
  created: number;
  updated: number;
  playSeconds: number;
};

type Index = { profiles: ProfileMeta[]; last: string | null };

const INDEX_KEY = "emerald_profiles_v1";
const DATA_PREFIX = "emerald_pasture_v4:";
const LEGACY_KEYS = ["emerald_pasture_v3", "emerald_pasture_v2", "emerald_pasture"];

function readIndex(): Index {
  try {
    const raw = localStorage.getItem(INDEX_KEY);
    if (raw) {
      const idx = JSON.parse(raw) as Index;
      if (Array.isArray(idx.profiles)) return idx;
    }
  } catch {
    /* corrupt or unavailable */
  }
  return { profiles: [], last: null };
}

function writeIndex(idx: Index) {
  try {
    localStorage.setItem(INDEX_KEY, JSON.stringify(idx));
  } catch {
    /* storage full / private mode */
  }
}

export function storageAvailable(): boolean {
  try {
    const k = "__ep_probe";
    localStorage.setItem(k, "1");
    localStorage.removeItem(k);
    return true;
  } catch {
    return false;
  }
}

export function listProfiles(): ProfileMeta[] {
  return readIndex().profiles.sort((a, b) => b.updated - a.updated);
}

export function lastProfileId(): string | null {
  const idx = readIndex();
  return idx.last && idx.profiles.some((p) => p.id === idx.last) ? idx.last : (idx.profiles[0]?.id ?? null);
}

export function newProfileId() {
  return `p${Date.now().toString(36)}${Math.floor(Math.random() * 1e4).toString(36)}`;
}

/** Writes the profile's data and refreshes its index entry; returns false if storage failed */
export function writeProfile(meta: Omit<ProfileMeta, "created" | "updated"> & { created?: number }, data: unknown): boolean {
  const idx = readIndex();
  const now = Date.now();
  const existing = idx.profiles.find((p) => p.id === meta.id);
  const row: ProfileMeta = { ...meta, created: existing?.created ?? meta.created ?? now, updated: now };
  try {
    localStorage.setItem(DATA_PREFIX + meta.id, JSON.stringify(data));
  } catch {
    return false;
  }
  idx.profiles = [row, ...idx.profiles.filter((p) => p.id !== meta.id)];
  idx.last = meta.id;
  writeIndex(idx);
  return true;
}

export function readProfile(id: string): unknown | null {
  try {
    const raw = localStorage.getItem(DATA_PREFIX + id);
    return raw ? JSON.parse(raw) : null;
  } catch {
    return null;
  }
}

export function deleteProfile(id: string) {
  const idx = readIndex();
  idx.profiles = idx.profiles.filter((p) => p.id !== id);
  if (idx.last === id) idx.last = idx.profiles[0]?.id ?? null;
  writeIndex(idx);
  try {
    localStorage.removeItem(DATA_PREFIX + id);
  } catch {
    /* ignore */
  }
}

export function setLastProfile(id: string) {
  const idx = readIndex();
  idx.last = id;
  writeIndex(idx);
}

/** Older single-slot saves from earlier builds, if any (returned once, then removed) */
export function takeLegacySave(): unknown | null {
  for (const k of LEGACY_KEYS) {
    try {
      const raw = localStorage.getItem(k);
      if (raw) {
        localStorage.removeItem(k);
        return JSON.parse(raw);
      }
    } catch {
      /* ignore */
    }
  }
  return null;
}

export function formatPlayTime(sec: number) {
  const h = Math.floor(sec / 3600);
  const m = Math.floor((sec % 3600) / 60);
  return h ? `${h} h ${m} min` : `${m} min`;
}
