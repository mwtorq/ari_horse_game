# Horse Game accounts API (B7)

Central **accounts / profiles / GameSave** store for cross-device progress. Separate from `web-3d-game` — **do not** publish horse-3d-play for this.

## Features

- Email + password register (**scrypt** hashes)
- Email verification via **Resend** when `RESEND_API_KEY` is set; otherwise **documented stub** / `ALLOW_DEV_AUTH` dev tokens
- Login gated on verified email
- **TOTP MFA** enroll (password re-check, 10‑min pending TTL, rate limits) + login challenge + recovery codes
- Profile slots + JSONB save payload (`serialize` v4), LWW `revision`
- Local **PGlite** when `DATABASE_URL` unset; Postgres when set (Cursor apps database)

## Quick start

```bash
cd accounts-api
npm install
ALLOW_DEV_AUTH=1 npm run smoke   # register → verify → MFA → profile
ALLOW_DEV_AUTH=1 npm run dev     # http://127.0.0.1:8787
```

## Email modes

| Condition | Mode | Behavior |
|-----------|------|----------|
| `RESEND_API_KEY` set | `resend` | Sends via Resend; requires `EMAIL_FROM` |
| `ALLOW_DEV_AUTH=1` and no Resend key | `dev` | No network; JSON may include `dev_verify_token` |
| Neither | `stub` | `{ delivered: false, mode: "stub", error: "email_provider_unset" }` — never pretends success |

Optional: `EMAIL_VERIFY_BASE_URL` for link in the message body.

## Env / secrets

| Variable | Purpose |
|----------|---------|
| `DATABASE_URL` | Production Postgres (Cursor publish). Unset → PGlite. |
| `RESEND_API_KEY` | Resend API key (bound app secret) |
| `MFA_ENCRYPTION_KEY` | AES key material for TOTP secrets at rest (bound app secret) |
| `EMAIL_FROM` | Verified sender for Resend |
| `EMAIL_VERIFY_BASE_URL` | Optional verify-link base |
| `ALLOW_DEV_AUTH=1` | Dev sessions + `dev_verify_token`. **Off in prod.** |
| `PORT` | Default `8787` |

## Auth sketch

1. `POST /v1/auth/register` `{ email, password, display_name? }`
2. `POST /v1/auth/verify-email` `{ token }`
3. `POST /v1/auth/login` → session **or** `{ mfa_required, mfa_token }`
4. `POST /v1/auth/mfa/verify` `{ mfa_token, code }`
5. MFA setup: `POST /v1/auth/mfa/setup` `{ password }` → `POST /v1/auth/mfa/enable` `{ password, code }`
6. Bearer session for `/v1/profiles…`

Plans: Project store `docs/central-accounts-plan.md`, `docs/ios-auth-hooks-plan.md`.
