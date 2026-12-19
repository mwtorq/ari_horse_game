-- Password reset tokens (hashed at rest).

create table if not exists password_resets (
  id text primary key,
  account_id text not null references accounts (id) on delete cascade,
  token_hash text not null unique,
  created_at timestamptz not null default now(),
  expires_at timestamptz not null,
  consumed_at timestamptz
);

create index if not exists password_resets_account_id_idx on password_resets (account_id);
