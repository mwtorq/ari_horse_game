# Horse Game accounts API (B7 scaffold)

Central **accounts / profiles / GameSave** store for cross-device progress. Separate from `web-3d-game` — **do not** publish horse-3d-play for this.

## Features (P0 scaffold)

- Email + password register (scrypt hashes)
- Email verification tokens (hashed at rest)
- Login gated on verified email
- TOTP MFA enroll / login challenge / recovery codes
- Profile slots + JSONB save payload (`serialize` v4), LWW `revision`
- Local **PGlite** when `DATABASE_URL` unset; Postgres when set (Cursor apps database)

## Quick start

```bash
cd accounts-api
npm install
ALLOW_DEV_AUTH=1 npm run smoke   # register → verify → login → profile round-trip
ALLOW_DEV_AUTH=1 npm run dev     # http://127.0.0.1:8787
```

## Env

| Variable | Purpose |
|----------|---------|
| `DATABASE_URL` | Production Postgres (set by Cursor publish). Unset → PGlite. |
| `DATABASE_URL_UNPOOLED` | Migrate script prefers this when present. |
| `ALLOW_DEV_AUTH=1` | Dev sessions + return `dev_verify_token` in register/resend. **Off in prod.** |
| `MFA_ENCRYPTION_KEY` | AES key material for TOTP secrets at rest (required in prod). |
| `EMAIL_FROM` | From-address once real mail is wired (P1). |
| `PORT` | Default `8787`. |

## Auth sketch

1. `POST /v1/auth/register` `{ email, password, display_name? }`
2. `POST /v1/auth/verify-email` `{ token }`
3. `POST /v1/auth/login` → session **or** `{ mfa_required, mfa_token }`
4. `POST /v1/auth/mfa/verify` `{ mfa_token, code }`
5. Bearer session for `/v1/profiles…`
6. MFA setup: `POST /v1/auth/mfa/setup` → `POST /v1/auth/mfa/enable` `{ code }`

See Project plan: `docs/central-accounts-plan.md` in the agent store.
