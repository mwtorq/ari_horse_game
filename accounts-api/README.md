# Horse Game accounts API (B7)

Central **accounts / profiles / GameSave** store for cross-device progress. Separate from `web-3d-game` — **do not** publish horse-3d-play for this.

## Features

- Email + password register (**scrypt** hashes)
- Email verification via **SMTP** (primary — SES / Postmark / SendGrid SMTP / any SMTP); else `ALLOW_DEV_AUTH` / stub
- Login gated on verified email
- **TOTP MFA** enroll (password re-check, 10‑min pending TTL, rate limits) + login challenge + recovery codes
- Profile slots + JSONB save payload (`serialize` v4), LWW `revision`
- Local **PGlite** when `DATABASE_URL` unset; Postgres when set (Cursor apps database)
- Next.js publish entry (`app/`) + local Node server (`npm run dev`)

## Quick start

```bash
cd accounts-api
npm install
ALLOW_DEV_AUTH=1 npm run smoke   # register → verify → MFA → profile
ALLOW_DEV_AUTH=1 npm run dev     # http://127.0.0.1:8787
```

## Email modes (primary = SMTP)

| Condition | Mode | Behavior |
|-----------|------|----------|
| `SMTP_HOST` + `SMTP_USER` + `SMTP_PASS` + `EMAIL_FROM` | `smtp` | Sends via nodemailer SMTP |
| `ALLOW_DEV_AUTH=1` and SMTP incomplete | `dev` | No network; JSON may include `dev_verify_token` |
| Neither | `stub` | `{ delivered: false, mode: "stub" }` — never pretends success |

`RESEND_API_KEY` is **removed** from the app (confirm unbind in the secure form).

## Env / secrets

Bound via Cursor app secrets for `accounts-api` (never paste values into chat). Platform sets `DATABASE_URL` on publish.

| Variable | Purpose | How to set |
|----------|---------|------------|
| `DATABASE_URL` | Postgres (publish) | Platform — do not bind |
| `SMTP_HOST` | SMTP server hostname | **Gmail (chosen):** `smtp.gmail.com` |
| `SMTP_PORT` | SMTP port | **Gmail:** `587` (STARTTLS) |
| `SMTP_USER` | SMTP username | **Gmail:** full address (`you@gmail.com`) |
| `SMTP_PASS` | SMTP password | **Gmail App Password** (Google Account → 2-Step Verification → App passwords) — **not** the login password; agents cannot invent it |
| `EMAIL_FROM` | From header | Verified sender, e.g. `Horse Game <noreply@yourdomain>` |
| `EMAIL_VERIFY_BASE_URL` | Link prefix | **Published accounts-api origin** (no trailing slash) |
| `MFA_ENCRYPTION_KEY` | Seals TOTP secrets | See format below |
| `APPLE_CLIENT_ID` | Sign in with Apple audience | Bundle / Services ID (e.g. `com.timberwilde.ahorsechapter`) |
| `ACCOUNTS_CORS_ORIGINS` | Browser CORS allowlist | Comma-separated origins (optional for native iOS) |
| `ALLOW_DEV_AUTH` | Dev-only | Local `1` only — never in prod |
| `PORT` | Local Node server | Default `8787` |

### `MFA_ENCRYPTION_KEY` format

**Not hex-decoded and not raw AES key bytes.** Env string is UTF-8 (≥16 chars); AES-256 key = `SHA-256(utf8(env))` (`cryptoBox.ts`).

```bash
openssl rand -base64 32
```

Paste into the secure form. Changing it after enrolls exist breaks sealed TOTP secrets — generate once and keep stable.

## Auth sketch

1. `POST /v1/auth/register` `{ email, password, display_name? }`
2. `POST /v1/auth/verify-email` `{ token }`
3. `POST /v1/auth/login` → session **or** `{ mfa_required, mfa_token }`
4. `POST /v1/auth/mfa/verify` `{ mfa_token, code }`
5. MFA setup: `POST /v1/auth/mfa/setup` `{ password }` → `enable` `{ password, code }` → `recovery/regenerate` `{ password, code }`
6. Password: `forgot` / `reset` / authenticated `change` (revokes other sessions)
7. Sessions: `GET /v1/auth/sessions`, `POST /v1/auth/sessions/revoke-others`
8. Apple: `POST /v1/auth/apple` `{ identity_token }` — JWKS when `APPLE_CLIENT_ID` set
9. `GET /v1/auth/me`, `POST /v1/auth/logout`; `/health` reports smtp/apple readiness flags
10. Bearer session for `/v1/profiles…`

Plans: Project store `docs/central-accounts-plan.md`, `docs/ios-auth-hooks-plan.md`.
