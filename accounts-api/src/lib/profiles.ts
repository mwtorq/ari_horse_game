import { sql } from "./db.ts";
import type { Account } from "./auth.ts";
import { isRateLimited, recordAttempt } from "./rateLimit.ts";

export const MAX_PROFILES_PER_ACCOUNT = 8;
const CREATE_WINDOW_SEC = 15 * 60;
const CREATE_MAX = 10;

export type ProfileMetaRow = {
  id: string;
  name: string;
  horse_name: string;
  farm_name: string;
  level: number;
  day: number;
  play_seconds: number;
  created_at: string;
  updated_at: string;
};

export type ProfileBundle = ProfileMetaRow & {
  revision: number;
  payload: unknown;
};

function newProfileId(): string {
  return `p${Date.now().toString(36)}${Math.floor(Math.random() * 1e4).toString(36)}`;
}

export async function listProfiles(accountId: string): Promise<ProfileMetaRow[]> {
  return sql<ProfileMetaRow>(
    `select id, name, horse_name, farm_name, level, day, play_seconds, created_at, updated_at
     from profiles where account_id = $1 order by updated_at desc`,
    [accountId],
  );
}

export type CreateProfileResult =
  | { ok: true; bundle: ProfileBundle }
  | { ok: false; error: "profile_limit" | "rate_limited" | "profile_create_failed"; status: number };

export async function createProfile(
  account: Account,
  meta: Partial<Pick<ProfileMetaRow, "name" | "horse_name" | "farm_name">>,
): Promise<CreateProfileResult> {
  if (await isRateLimited("profile_create", account.id, CREATE_WINDOW_SEC, CREATE_MAX)) {
    return { ok: false, error: "rate_limited", status: 429 };
  }

  const countRows = await sql<{ n: string }>(
    `select count(*)::text as n from profiles where account_id = $1`,
    [account.id],
  );
  const count = Number(countRows[0]?.n ?? 0);
  if (count >= MAX_PROFILES_PER_ACCOUNT) {
    return { ok: false, error: "profile_limit", status: 403 };
  }

  await recordAttempt("profile_create", account.id, true);

  const id = newProfileId();
  const name = (meta.name ?? "").slice(0, 64);
  const horse = (meta.horse_name ?? "").slice(0, 64);
  const farm = (meta.farm_name ?? "Emerald Pasture").slice(0, 64) || "Emerald Pasture";
  await sql(
    `insert into profiles (id, account_id, name, horse_name, farm_name)
     values ($1, $2, $3, $4, $5)`,
    [id, account.id, name, horse, farm],
  );
  await sql(`insert into game_saves (profile_id, revision, payload) values ($1, 1, $2::jsonb)`, [
    id,
    JSON.stringify({ v: 4, profileId: id }),
  ]);
  const bundle = await getProfile(account.id, id);
  if (!bundle) return { ok: false, error: "profile_create_failed", status: 500 };
  return { ok: true, bundle };
}

export async function getProfile(accountId: string, profileId: string): Promise<ProfileBundle | null> {
  const rows = await sql<ProfileBundle>(
    `select p.id, p.name, p.horse_name, p.farm_name, p.level, p.day, p.play_seconds,
            p.created_at, p.updated_at, coalesce(s.revision, 0)::bigint as revision,
            coalesce(s.payload, '{}'::jsonb) as payload
     from profiles p
     left join game_saves s on s.profile_id = p.id
     where p.account_id = $1 and p.id = $2`,
    [accountId, profileId],
  );
  return rows[0] ?? null;
}

export type UpsertBody = {
  base_revision: number;
  name?: string;
  horse_name?: string;
  farm_name?: string;
  level?: number;
  day?: number;
  play_seconds?: number;
  payload: unknown;
};

export async function upsertProfile(
  accountId: string,
  profileId: string,
  body: UpsertBody,
): Promise<{ ok: true; bundle: ProfileBundle } | { ok: false; status: number; current?: ProfileBundle }> {
  const current = await getProfile(accountId, profileId);
  if (!current) return { ok: false, status: 404 };
  if (body.base_revision !== Number(current.revision)) {
    return { ok: false, status: 409, current };
  }
  if (body.payload == null || typeof body.payload !== "object") {
    return { ok: false, status: 400 };
  }
  const nextRev = Number(current.revision) + 1;
  const name = (body.name ?? current.name).slice(0, 64);
  const horse = (body.horse_name ?? current.horse_name).slice(0, 64);
  const farm = (body.farm_name ?? current.farm_name).slice(0, 64);
  const level = Math.max(1, Math.min(50, Number(body.level ?? current.level) || 1));
  const day = Math.max(1, Number(body.day ?? current.day) || 1);
  const play = Math.max(0, Math.floor(Number(body.play_seconds ?? current.play_seconds) || 0));

  await sql(
    `update profiles set name = $1, horse_name = $2, farm_name = $3, level = $4, day = $5,
       play_seconds = $6, updated_at = now()
     where id = $7 and account_id = $8`,
    [name, horse, farm, level, day, play, profileId, accountId],
  );
  await sql(
    `insert into game_saves (profile_id, revision, payload, updated_at)
     values ($1, $2, $3::jsonb, now())
     on conflict (profile_id) do update
       set revision = excluded.revision, payload = excluded.payload, updated_at = now()`,
    [profileId, nextRev, JSON.stringify(body.payload)],
  );
  const bundle = await getProfile(accountId, profileId);
  if (!bundle) return { ok: false, status: 500 };
  return { ok: true, bundle };
}

export async function deleteProfile(accountId: string, profileId: string): Promise<boolean> {
  const rows = await sql<{ id: string }>(
    `delete from profiles where account_id = $1 and id = $2 returning id`,
    [accountId, profileId],
  );
  return rows.length > 0;
}
