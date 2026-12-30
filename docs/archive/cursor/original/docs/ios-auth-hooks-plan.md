````markdown
# iOS client auth hooks (B7)

Companion to [central-accounts-plan.md](./central-accounts-plan.md).  
**Does not block B5/B6** — thin hooks only; full UI after gameplay loop is solid.

## Goals

- Sign up / verify email / login / TOTP MFA against `accounts-api`
- Persist session in **Keychain** (not UserDefaults)
- Sync `GameSave` via `/v1/profiles` with on-device cache fallback
- Optional later: Sign in with Apple → `POST /v1/auth/apple` (server JWT verify still P2)

## Bundle / config

- Bundle ID: `com.timberwilde.horse_game`
- Base URL: build setting `ACCOUNTS_API_BASE_URL` (Debug → local or staging; Release → published accounts app)
- ATS: HTTPS only in Release

## Module sketch (repo)

```
HorseGame/Cloud/
  CloudAuthClient.swift      # URLSession auth client
  KeychainSessionStore.swift # session token + account id
  CloudSaveStore.swift       # list/get/put profiles (scaffold in #32)
```

Auth + `CloudSaveStore` hooks land with API hardening; full login UI waits on B5 gameplay loop.

## Flows

| Step | Client | API |
|------|--------|-----|
| Register | email + password form | `POST /v1/auth/register` |
| Verify | paste code / open deep link | `POST /v1/auth/verify-email` |
| Login | email + password | `POST /v1/auth/login` → session **or** `mfa_required` |
| MFA | authenticator 6-digit / recovery | `POST /v1/auth/mfa/verify` |
| Enroll MFA | password confirm → show `otpauth_url` / secret → confirm code | `setup` then `enable` (password + code) |
| Authed calls | `Authorization: Bearer …` | `/v1/profiles…` |

Deep link (optional): `horsegame://verify?token=…` → verify endpoint.

## Security hooks

- Keychain accessibility: `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly`
- Clear Keychain on logout / failed refresh
- Never log tokens, passwords, TOTP secrets
- Offline: keep local profile files; queue last PUT when session exists
- MFA enroll UI must show recovery codes **once** and require acknowledgment

## Coordination with B5

1. B5 continues local-first saves.
2. When `PlayerState`-equivalent exists on iOS, wrap autosave: local write → async `CloudSaveStore.put`.
3. Title screen: “Cloud account” optional until accounts-api is published + secrets set.

## Done when (client side)

- [ ] Register / verify / login / MFA work against staging
- [ ] Session survives app relaunch (Keychain)
- [ ] At least one profile round-trip on device
- [ ] Sign in with Apple linked (P2 server verify)
````
