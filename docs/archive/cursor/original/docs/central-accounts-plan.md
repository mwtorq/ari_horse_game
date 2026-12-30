````markdown
# Central accounts / profiles (B7)

**Status:** Hardening in progress on [#32](https://github.com/mwtorq/ari_horse_game/pull/32) — **not Done** until production-ready (real email path, MFA enroll hardening, iOS hooks, publishable API).  
**Tracker:** AHG-35 · Backlog B7  
**Constraint:** Do **not** publish web `horse-3d-play`. iOS B5/B6 stay unblocked.  
**iOS hooks plan:** [ios-auth-hooks-plan.md](./ios-auth-hooks-plan.md)

## Problem

Today saves are **device-local**:

| Client | Store today | Follows user? |
|--------|-------------|-----------------|
| Web (`web-3d-game`) | `localStorage` — `emerald_profiles_v1` + `emerald_pasture_v4:<id>` | No |
| iOS (B5 port) | Will be on-device (UserDefaults / files) unless cloud sync lands | No |

`PlayerState` serializes as JSON **`v: 4`** (`serialize` / `hydrate` in `playerState.ts`). Profile index meta matches `ProfileMeta` in `profiles.ts`.

## Auth requirements (B7 add-on)

| Requirement | Approach in scaffold |
|-------------|----------------------|
| **Secure login creation** | Email + password register; password stored as **scrypt** hash (`node:crypto`); never store plaintext |
| **Email validation** | One-time verify token (hashed at rest, short TTL); `email_verified_at` gate on login |
| **MFA** | **TOTP** (RFC 6238, SHA-1, 30s, 6 digits) + hashed recovery codes; optional enroll after verify |
| **iOS convenience (later)** | Sign in with Apple can link to same `accounts` row (`apple_sub`) without replacing email/MFA path |

Dev-only `ALLOW_DEV_AUTH=1` bypass remains for local API tests; **off** in production.

## Options considered

| Option | Fit | Notes |
|--------|-----|--------|
| **A. Cursor apps Postgres** on a **separate** accounts app | **Preferred durable store** | `DATABASE_URL` + migrations; PGlite locally. Not on horse-3d-play (no publish). |
| **B. Cursor apps identity alone** | Web-only | Does not cover App Store players or email/MFA product login. |
| **C. Email/password + TOTP (+ Apple link)** | **Primary product auth** | Scaffold now; real SMTP in P1. |
| **D. Third-party BaaS** | Later fallback | Skip for v1 if A+C holds. |
| **E. CloudKit only** | iOS-only | No shared API; weaker cross-device/web story. |

**Decision:** **A + C** now; Apple link and optional Cursor `sub` mapping later. Local cache for offline; cloud is source of truth when signed in.

## Architecture

```
iOS / (future clients)
    │  HTTPS + Bearer session (after password [+ TOTP])
    ▼
accounts-api  (own Cursor publish target — not horse-3d-play)
    │  DATABASE_URL
    ▼
Postgres: accounts (email/password/MFA) → profiles → game_saves (JSONB v4)
```

### Schema (v1)

- **`accounts`** — id; `email` (unique, lowercased); `password_hash`; `email_verified_at`; `display_name`; `apple_sub` / `cursor_sub` (nullable link ids); `mfa_enabled`; `mfa_secret_enc`; `created_at`
- **`email_verifications`** — `token_hash`, TTL, `consumed_at`
- **`mfa_recovery_codes`** — one-way hashes of single-use recovery codes
- **`account_sessions`** — bearer token **hash** only; expiry; revoke
- **`mfa_pending`** — short-lived login challenge after password OK when MFA on
- **`profiles`** / **`game_saves`** — save slots + JSONB `v4` payload; LWW via `revision`

### Password / email / MFA rules

- Password: min 10 chars; scrypt hash (N=16384, r=8, p=1, 32-byte key); constant-time compare
- Register creates account **unverified**; login rejected until `email_verified_at` set (except resend-verify)
- Verify token: 32-byte random, SHA-256 stored, ~24h TTL, single use
- Email delivery: **SMTP primary** (`SMTP_HOST`/`USER`/`PASS` + `EMAIL_FROM` — SES/Postmark/SendGrid SMTP, etc.); else `ALLOW_DEV_AUTH` → `dev_verify_token`; else **`stub`** (`delivered: false`). Resend removed.
- TOTP secret: [REDACTED] with `MFA_ENCRYPTION_KEY`; otpauth URI; enroll requires **password re-entry**, **10‑min pending TTL**, rate limits; cannot enroll if already enabled
- Login with MFA: password → `mfa_token` → TOTP or recovery code → session (attempt rate limits)

### API surface (scaffold)

| Method | Path | Purpose |
|--------|------|---------|
| `POST` | `/v1/auth/register` | Create account (email + password) |
| `POST` | `/v1/auth/verify-email` | Consume email verify token |
| `POST` | `/v1/auth/resend-verification` | New verify token (rate-limited lightly) |
| `POST` | `/v1/auth/login` | Password login → session or `mfa_required` |
| `POST` | `/v1/auth/mfa/verify` | Finish login with TOTP / recovery |
| `POST` | `/v1/auth/mfa/setup` | Begin TOTP enroll (Bearer) |
| `POST` | `/v1/auth/mfa/enable` | Confirm TOTP + store recovery codes |
| `POST` | `/v1/auth/mfa/disable` | Disable MFA (password + code) |
| `POST` | `/v1/auth/dev` | Dev session only if `ALLOW_DEV_AUTH=1` |
| `POST` | `/v1/auth/apple` | Apple identity token → session (JWKS when `APPLE_CLIENT_ID` set) |
| `GET/POST/PUT/DELETE` | `/v1/profiles…` | Profile list/create/get/upsert/delete |

Auth: `Authorization: Bearer <session_token>`. Never log tokens, passwords, TOTP secrets, or raw email tokens.

### Client sync (later, non-blocking)

1. On-device cache stays (localStorage / iOS files).
2. After sign-in: pull profiles; hydrate chosen save.
3. Autosave: local first, async PUT with `base_revision`.
4. Offline queue → flush when online.

iOS UI for login/MFA is **out of P0** so B5/B6 stay unblocked.

## Phased delivery

| Phase | Deliverable | Blocks iOS? |
|-------|-------------|-------------|
| **P0** | Schema + password/email/TOTP/profile API | Done in #32 base |
| **P0.5 (now)** | Resend/stub mail, MFA enroll harden, iOS `CloudAuthClient` hooks + plan | In #32 |
| **P1** | Publish **accounts-api** + SMTP + MFA secrets filled | No |
| **P2** | Apple token verify + account linking | Soft |
| **P3** | iOS login UI + `CloudSaveStore` | After B5 loop solid |

## Explicit non-goals (now)

- Publishing or changing horse-3d-play
- Replacing local saves before cloud works
- Full Apple JWT crypto before P2
- Field-level save merge (LWW only)
- Marking B7 Done before publish + secrets + staging smoke

## Env inventory (accounts-api / B7)

Fill values only in the **Cursor secure secrets form** (never paste into chat). Agents **cannot invent `SMTP_PASS`** — it must come from your mail provider.

| Name | Kind | Notes |
|------|------|--------|
| `DATABASE_URL` | Platform (DB) | Set on publish when `cursor-app.json` has postgres — **do not bind** |
| `DATABASE_URL_UNPOOLED` | Platform (DB) | Migrate script prefers this — **do not bind** |
| `SMTP_HOST` | **Secret** | SMTP hostname (see provider table) |
| `SMTP_PORT` | **Secret** | Usually `587` (STARTTLS) or `465` (TLS) |
| `SMTP_USER` | **Secret** | Provider SMTP username / access key id |
| `SMTP_PASS` | **Secret** | Provider SMTP password / secret — **from provider dashboard only** |
| `EMAIL_FROM` | **Secret** | Verified sender, e.g. `Horse Game <[email removed]>` |
| `EMAIL_VERIFY_BASE_URL` | **Secret** (config) | **Published accounts-api origin** (no trailing slash), set after `horse-accounts` is live |
| `MFA_ENCRYPTION_KEY` | **Secret** | Bound ✓ — `openssl rand -base64 32` (opaque UTF-8 → SHA-256 → AES-256) |
| `APPLE_CLIENT_ID` | **Secret** | Sign in with Apple audience (`com.timberwilde.horse_game` or Services ID) |
| `ACCOUNTS_CORS_ORIGINS` | **Secret** | Comma-separated browser origins (optional for native iOS) |
| ~~`RESEND_API_KEY`~~ | removed | Confirm unbind in secure form |
| `ALLOW_DEV_AUTH` | Local flag | `1` only on VM/dev — **never** in prod |
| `PORT` | Local | Default `8787` for Node server |

Sessions are opaque hashed bearers (no separate JWT signing secret). Apple uses Apple’s JWKS + `APPLE_CLIENT_ID` as audience.

### Chosen mail: Gmail SMTP

**Do not invent `SMTP_PASS`.** Gmail rejects normal account passwords for SMTP — you must create a Google **App Password** (requires 2-Step Verification on the Google account).

Fill the secure form with:

| Secret | Value |
|--------|--------|
| `SMTP_HOST` | `smtp.gmail.com` |
| `SMTP_PORT` | `587` |
| `SMTP_USER` | Full Gmail address (e.g. `[email removed]`) |
| `SMTP_PASS` | **16-character App Password** from Google Account → Security → 2-Step Verification → App passwords (spaces optional; paste into secure form only) |
| `EMAIL_FROM` | Same address, or `Horse Game <[email removed]>` |

Notes: App Passwords are account-scoped; Google may throttle free Gmail SMTP (fine for verify/reset volume). Workspace accounts may need admin SMTP allowed. Agents never generate or store the App Password.

### Other SMTP provider examples (if switching later)

| Provider | `SMTP_HOST` | `SMTP_PORT` | `SMTP_USER` | `SMTP_PASS` |
|----------|-------------|-------------|-------------|-------------|
| **Gmail** (chosen) | `smtp.gmail.com` | `587` | Full Gmail address | Google **App Password** (not login password) |
| **Amazon SES** | `email-smtp.<region>.amazonaws.com` e.g. `email-smtp.us-east-1.amazonaws.com` | `587` | SES SMTP username | SES SMTP password (IAM console) |
| **Postmark** | `smtp.postmarkapp.com` | `587` | Server API token | Same server API token |
| **SendGrid** | `smtp.sendgrid.net` | `587` | `apikey` (literal) | SendGrid API key |
| **Mailgun** | `smtp.mailgun.org` (or region host) | `587` | Mailgun SMTP login | Mailgun SMTP password |
| **Brevo** | `smtp-relay.brevo.com` | `587` | Brevo SMTP login | Brevo SMTP key |

Until SMTP is filled, local/dev uses `ALLOW_DEV_AUTH=1` (returns `dev_verify_token` / `dev_reset_token`; no real mail). No horse-3d-play publish from this workstream.

## Repo layout

```
accounts-api/
  cursor-app.json
  migrations/001_….sql
  migrations/002_email_password_mfa.sql
  migrations/003_mfa_hardening.sql
  scripts/migrate.mjs
  src/lib/{db,auth,password,totp,cryptoBox,profiles,mail,rateLimit}.ts
  src/router.ts
  src/server.ts
  app/   # Next.js publish entry
  README.md
```
````
