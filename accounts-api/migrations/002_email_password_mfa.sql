-- Secure signup: email + password hash, verification, TOTP MFA.
-- Additive only.

alter table accounts add column if not exists email text;
alter table accounts add column if not exists password_hash text;
alter table accounts add column if not exists email_verified_at timestamptz;
alter table accounts add column if not exists mfa_enabled boolean not null default false;
alter table accounts add column if not exists mfa_secret_enc text;
alter table accounts add column if not exists mfa_pending_secret_enc text;

create unique index if not exists accounts_email_unique_idx on accounts (email) where email is not null;

create table if not exists email_verifications (
  id text primary key,
  account_id text not null references accounts (id) on delete cascade,
  token_hash text not null unique,
  created_at timestamptz not null default now(),
  expires_at timestamptz not null,
  consumed_at timestamptz
);

create index if not exists email_verifications_account_id_idx on email_verifications (account_id);

create table if not exists mfa_recovery_codes (
  id text primary key,
  account_id text not null references accounts (id) on delete cascade,
  code_hash text not null unique,
  created_at timestamptz not null default now(),
  used_at timestamptz
);

create index if not exists mfa_recovery_codes_account_id_idx on mfa_recovery_codes (account_id);

create table if not exists mfa_pending_logins (
  id text primary key,
  account_id text not null references accounts (id) on delete cascade,
  token_hash text not null unique,
  created_at timestamptz not null default now(),
  expires_at timestamptz not null,
  consumed_at timestamptz
);
