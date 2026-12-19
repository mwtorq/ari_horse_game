-- MFA enrollment hardening: pending secret TTL + auth attempt audit for rate limits.

alter table accounts add column if not exists mfa_pending_expires_at timestamptz;

create table if not exists auth_attempts (
  id text primary key,
  kind text not null,
  subject_key text not null,
  success boolean not null default false,
  created_at timestamptz not null default now()
);

create index if not exists auth_attempts_subject_created_idx
  on auth_attempts (kind, subject_key, created_at desc);
