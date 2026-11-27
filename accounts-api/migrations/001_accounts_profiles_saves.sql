-- Central accounts, profile slots, and GameSave blobs (PlayerState serialize v4).
-- Additive only; never edit after publish.
-- IDs are app-generated text (UUID strings) for PGlite + Postgres parity.

create table if not exists accounts (
  id text primary key,
  apple_sub text unique,
  cursor_sub text unique,
  display_name text not null default '',
  created_at timestamptz not null default now()
);

create table if not exists account_sessions (
  id text primary key,
  account_id text not null references accounts (id) on delete cascade,
  token_hash text not null unique,
  created_at timestamptz not null default now(),
  expires_at timestamptz not null,
  revoked_at timestamptz
);

create index if not exists account_sessions_account_id_idx on account_sessions (account_id);

create table if not exists profiles (
  id text primary key,
  account_id text not null references accounts (id) on delete cascade,
  name text not null default '',
  horse_name text not null default '',
  farm_name text not null default 'Emerald Pasture',
  level integer not null default 1,
  day integer not null default 1,
  play_seconds integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists profiles_account_updated_idx on profiles (account_id, updated_at desc);

create table if not exists game_saves (
  profile_id text primary key references profiles (id) on delete cascade,
  revision bigint not null default 1,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
