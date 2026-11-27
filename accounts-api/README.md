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

Bound via Cursor app secrets for `accounts-api` (never paste values into chat). Platform sets `DATABASE_URL` on publish.

| Variable | Purpose | How to set |
|----------|---------|------------|
| `DATABASE_URL` | Postgres (publish) | Platform — do not bind |
| `RESEND_API_KEY` | Resend send API | Create in **Resend dashboard** → API Keys |
| `EMAIL_FROM` | Verified sender | Resend-verified address, e.g. `Horse Game <noreply@yourdomain>` |
| `EMAIL_VERIFY_BASE_URL` | Link prefix in verify email | **Published accounts-api origin** (no trailing slash), e.g. `https://<slug>.apps…` — set after first publish |
| `MFA_ENCRYPTION_KEY` | Seals TOTP secrets at rest | See format below |
| `ALLOW_DEV_AUTH` | Dev-only | Local `1` only — never in prod |
| `PORT` | Local Node server | Default `8787` |

### `MFA_ENCRYPTION_KEY` format

**Not hex and not raw AES key bytes.** The code takes the env string as UTF-8, requires length ≥ 16, then derives the AES-256 key as `SHA-256(utf8(env))` (`cryptoBox.ts`).

**Recommended value:** 32 random bytes as **standard base64**:

```bash
openssl rand -base64 32
```

Paste that base64 string into the secure secrets form as `MFA_ENCRYPTION_KEY`. Hex also works if you prefer (`openssl rand -hex 32`) — anything high-entropy ≥16 chars is hashed the same way. Changing the value after enrolls exist makes existing sealed TOTP secrets unreadable — generate once and keep stable.

## Auth sketch

1. `POST /v1/auth/register` `{ email, password, display_name? }`
2. `POST /v1/auth/verify-email` `{ token }`
3. `POST /v1/auth/login` → session **or** `{ mfa_required, mfa_token }`
4. `POST /v1/auth/mfa/verify` `{ mfa_token, code }`
5. MFA setup: `POST /v1/auth/mfa/setup` `{ password }` → `POST /v1/auth/mfa/enable` `{ password, code }`
6. Bearer session for `/v1/profiles…`

Plans: Project store `docs/central-accounts-plan.md`, `docs/ios-auth-hooks-plan.md`.
