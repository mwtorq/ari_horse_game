/**
 * Local smoke: register → verify → login → MFA harden cases → MFA login → profiles.
 * Run: ALLOW_DEV_AUTH=1 npm run smoke  (DATABASE_URL unset → PGlite)
 */
import { createHmac, randomBytes } from "node:crypto";
import {
  accountFromBearer,
  confirmPasswordReset,
  disableMfa,
  enableMfa,
  regenerateRecoveryCodes,
  issueAppleSession,
  loginWithPassword,
  registerAccount,
  requestPasswordReset,
  requireAccount,
  setupMfa,
  verifyEmail,
  verifyMfaLogin,
} from "../src/lib/auth.ts";
import { sql } from "../src/lib/db.ts";
import { sendVerifyEmail } from "../src/lib/mail.ts";
import { createProfile, getProfile, listProfiles, upsertProfile } from "../src/lib/profiles.ts";
import { generateTotpSecret, otpauthUri, verifyTotp } from "../src/lib/totp.ts";

function assert(cond: unknown, msg: string): asserts cond {
  if (!cond) throw new Error(msg);
}

async function read(res: Response): Promise<Record<string, unknown>> {
  const data = (await res.json()) as Record<string, unknown>;
  if (!res.ok) throw new Error(`${res.status} ${JSON.stringify(data)}`);
  return data;
}

async function expectStatus(res: Response, status: number, msg: string) {
  if (res.status !== status) {
    const body = await res.text();
    throw new Error(`${msg}: expected ${status} got ${res.status} ${body}`);
  }
}

const BASE32 = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";
function decode(secret: string): Buffer {
  const cleaned = secret.replace(/=+$/, "").toUpperCase().replace(/[^A-Z2-7]/g, "");
  let bits = "";
  for (const c of cleaned) bits += BASE32.indexOf(c).toString(2).padStart(5, "0");
  const bytes: number[] = [];
  for (let i = 0; i + 8 <= bits.length; i += 8) bytes.push(parseInt(bits.slice(i, i + 8), 2));
  return Buffer.from(bytes);
}
function totpNow(secret: string): string {
  const key = decode(secret);
  const counter = Math.floor(Date.now() / 1000 / 30);
  const msg = Buffer.alloc(8);
  msg.writeUInt32BE(Math.floor(counter / 0x100000000), 0);
  msg.writeUInt32BE(counter & 0xffffffff, 4);
  const hmac = createHmac("sha1", key).update(msg).digest();
  const offset = hmac[hmac.length - 1]! & 0x0f;
  const code =
    ((hmac[offset]! & 0x7f) << 24) |
    ((hmac[offset + 1]! & 0xff) << 16) |
    ((hmac[offset + 2]! & 0xff) << 8) |
    (hmac[offset + 3]! & 0xff);
  return (code % 1_000_000).toString().padStart(6, "0");
}

const email = `rider_${randomBytes(4).toString("hex")}@example.com`;
const password = "correct-horse-battery";

const stubMail = await sendVerifyEmail({ to: email, token: "smoke-token-not-sent" });
assert(stubMail.mode === "dev" || stubMail.mode === "stub" || stubMail.mode === "smtp", "mail mode");

const reg = await read(await registerAccount({ email, password, display_name: "Smoke Rider" }));
const ver = reg.verification as { delivered?: boolean; dev_verify_token?: string };
assert(ver?.delivered === true, "verification ack");
assert(ver.dev_verify_token, "dev_verify_token required (ALLOW_DEV_AUTH=1, non-production)");
await read(await verifyEmail(ver.dev_verify_token));

// Re-register same email must not leak email_taken
const reReg = await read(await registerAccount({ email, password, display_name: "Dup" }));
assert(reReg.ok === true, "re-register anti-enum");
assert(reReg.email_verified === true || reReg.email_verified === false, "re-register shape");

const login1 = await read(await loginWithPassword({ email, password }));
assert(typeof login1.token === "string", "session token");
const account = await accountFromBearer(`Bearer ${login1.token}`);
assert(account, "bearer account");

// MFA setup rejects bad password
await expectStatus(await setupMfa(account, { password: "wrong-password-xx" }), 401, "setup bad password");

// Expired enroll window
const setupExpired = await read(await setupMfa(account, { password }));
assert(typeof setupExpired.secret === "string", "pending secret");
await sql(`update accounts set mfa_pending_expires_at = $1::timestamptz where id = $2`, [
  new Date(Date.now() - 60_000).toISOString(),
  account.id,
]);
await expectStatus(
  await enableMfa(account, { code: totpNow(String(setupExpired.secret)), password }),
  400,
  "enable expired",
);

// Fresh enroll + enable
const setup = await read(await setupMfa(account, { password }));
const secret = String(setup.secret);
assert(secret.length >= 16, "totp secret");
assert(typeof setup.expires_at === "string", "enroll expiry");
void otpauthUri(secret, email);
assert(verifyTotp(secret, totpNow(secret)), "local totp verify");

await expectStatus(await enableMfa(account, { code: "000000", password }), 401, "enable bad code");

const enabled = await read(await enableMfa(account, { code: totpNow(secret), password }));
assert(enabled.mfa_enabled === true, "mfa enabled");
const recovery = enabled.recovery_codes as string[];
assert(Array.isArray(recovery) && recovery.length >= 4, "recovery codes");

// Already-enabled setup rejected
await expectStatus(await setupMfa(account, { password }), 409, "setup while enabled");

const login2 = await read(await loginWithPassword({ email, password }));
assert(login2.mfa_required === true, "mfa required");
await expectStatus(
  await verifyMfaLogin({ mfa_token: String(login2.mfa_token), code: "111111" }),
  401,
  "bad mfa code",
);

const session = await read(
  await verifyMfaLogin({ mfa_token: String(login2.mfa_token), code: totpNow(secret) }),
);
assert(typeof session.token === "string", "mfa session");

// Recovery-code login path
const login3 = await read(await loginWithPassword({ email, password }));
const viaRecovery = await read(
  await verifyMfaLogin({ mfa_token: String(login3.mfa_token), code: recovery[0]! }),
);
assert(typeof viaRecovery.token === "string", "recovery session");

const authed = await accountFromBearer(`Bearer ${session.token}`);
assert(authed, "authed after mfa");

await expectStatus(
  await regenerateRecoveryCodes(authed, { password: "nope-nope-no", code: totpNow(secret) }),
  401,
  "regen bad pw",
);
const regen = await read(
  await regenerateRecoveryCodes(authed, { password, code: totpNow(secret) }),
);
const recovery2 = regen.recovery_codes as string[];
assert(Array.isArray(recovery2) && recovery2.length >= 4, "regen recovery codes");
assert(!recovery2.includes(recovery[0]!), "old recovery code replaced");

// Disable requires password + code
await expectStatus(await disableMfa(authed, { password: "nope-nope-no", code: totpNow(secret) }), 401, "disable bad pw");

const createdRes = await createProfile(authed, { name: "Ari", horse_name: "Storm", farm_name: "Emerald Pasture" });
assert(createdRes.ok, "profile create");
const created = createdRes.bundle;
assert(Number(created.revision) === 1, "revision 1");
assert((await listProfiles(authed.id)).length === 1, "one profile");
const put = await upsertProfile(authed.id, created.id, {
  base_revision: Number(created.revision),
  level: 2,
  day: 3,
  payload: { v: 4, profileId: created.id, name: "Ari", coins: 10 },
});
assert(put.ok, "upsert ok");
const conflict = await upsertProfile(authed.id, created.id, {
  base_revision: Number(created.revision),
  payload: { v: 4, stale: true },
});
assert(!conflict.ok && conflict.status === 409, "revision conflict");
const got = await getProfile(authed.id, created.id);
assert(got && Number(got.revision) === 2, "revision 2");
assert(generateTotpSecret().length >= 16, "generate secret");

const fakeReq = new Request("http://local/v1/profiles", {
  headers: { authorization: `Bearer ${session.token}` },
});
assert(!((await requireAccount(fakeReq)) instanceof Response), "requireAccount ok");

const forgot = await read(await requestPasswordReset(email));
const resetInfo = forgot.reset as { delivered?: boolean; dev_reset_token?: string };
assert(resetInfo?.delivered === true, "reset ack");
assert(resetInfo.dev_reset_token, "dev_reset_token");
const newPassword = "new-correct-battery";
await read(await confirmPasswordReset({ token: resetInfo.dev_reset_token, password: newPassword }));
await expectStatus(await loginWithPassword({ email, password }), 401, "old password rejected");
const loginNew = await read(await loginWithPassword({ email, password: newPassword }));
assert(loginNew.mfa_required === true, "mfa still required after reset");

const apple = await read(await issueAppleSession(`dev-apple-token-${randomBytes(8).toString("hex")}`, "Apple Rider"));
assert(typeof apple.token === "string", "apple session");
assert(apple.apple_mode === "dev_stub", "apple stub mode without APPLE_CLIENT_ID");

// Pre-register takeover must not link Apple onto an unverified password account.
const victimEmail = `victim_${randomBytes(3).toString("hex")}@example.com`;
const attacker = await read(await registerAccount({ email: victimEmail, password: "attacker-password-xx" }));
assert(attacker.email_verified === false, "attacker unverified");
const attackerId = String(attacker.account_id);
const appleTakeover = await read(
  await issueAppleSession(`dev-apple-email:${victimEmail}`, "Victim Via Apple"),
);
assert(typeof appleTakeover.token === "string", "apple session despite pre-reg");
assert(String(appleTakeover.account_id) !== attackerId, "apple must not attach to unverified attacker");
const preRows = await sql<{ id: string; apple_sub: string | null }>(
  `select id, apple_sub from accounts where email = $1`,
  [victimEmail],
);
assert(preRows[0]?.id === attackerId && !preRows[0].apple_sub, "unverified email row unchanged");
const appleAcct = await sql<{ email: string | null }>(`select email from accounts where id = $1`, [
  String(appleTakeover.account_id),
]);
assert(appleAcct[0]?.email == null, "apple account omits contested unverified email");

// HTTP router path (same handlers Next/Node serve)
const { handleRequest } = await import("../src/router.ts");
const { changePassword, listSessions, revokeOtherSessions } = await import("../src/lib/auth.ts");
const health = await handleRequest(new Request("http://local/health"));
assert(health.status === 200, "health status");
assert(health.headers.get("x-content-type-options") === "nosniff", "security header");
const healthBody = (await health.json()) as { smtp_configured?: boolean };
assert(healthBody.smtp_configured === false, "smtp not configured in smoke");

// Finish MFA login after reset so we have a usable bearer for change-password
const mfaLogin = await read(
  await verifyMfaLogin({ mfa_token: String(loginNew.mfa_token), code: totpNow(secret) }),
);
const bearer = `Bearer ${mfaLogin.token}`;
const acc2 = await accountFromBearer(bearer);
assert(acc2, "post-reset mfa session");
await read(
  await changePassword(acc2, { current_password: newPassword, new_password: "third-horse-pass" }, bearer),
);
const sessions = await read(await listSessions(acc2, bearer));
assert(Array.isArray(sessions.sessions), "sessions list");
await read(await revokeOtherSessions(acc2, bearer));

const httpRegen = await handleRequest(
  new Request("http://local/v1/auth/mfa/recovery/regenerate", {
    method: "POST",
    headers: { "content-type": "application/json", authorization: bearer },
    body: JSON.stringify({ password: "third-horse-pass", code: totpNow(secret) }),
  }),
);
assert(httpRegen.status === 200, "http regen recovery");

const httpReg = await handleRequest(
  new Request("http://local/v1/auth/register", {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify({
      email: `http_${randomBytes(3).toString("hex")}@example.com`,
      password: "http-smoke-password",
    }),
  }),
);
assert(httpReg.status === 201, "http register");

console.log("smoke ok", { email, profileId: created.id, mailMode: stubMail.mode });
