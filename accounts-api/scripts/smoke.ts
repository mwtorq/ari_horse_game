/**
 * Local smoke: register → verify email → login → MFA setup/enable → MFA login → profile CRUD.
 * Run: ALLOW_DEV_AUTH=1 npm run smoke  (DATABASE_URL unset → PGlite)
 */
import { createHmac, randomBytes } from "node:crypto";
import {
  accountFromBearer,
  enableMfa,
  loginWithPassword,
  registerAccount,
  requireAccount,
  setupMfa,
  verifyEmail,
  verifyMfaLogin,
} from "../src/lib/auth.ts";
import { createProfile, getProfile, listProfiles, upsertProfile } from "../src/lib/profiles.ts";
import { generateTotpSecret, otpauthUri, verifyTotp } from "../src/lib/totp.ts";
import { sendVerifyEmail } from "../src/lib/mail.ts";

function assert(cond: unknown, msg: string): asserts cond {
  if (!cond) throw new Error(msg);
}

async function read(res: Response): Promise<Record<string, unknown>> {
  const data = (await res.json()) as Record<string, unknown>;
  if (!res.ok) throw new Error(`${res.status} ${JSON.stringify(data)}`);
  return data;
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
assert(stubMail.mode === "dev" || stubMail.mode === "stub" || stubMail.mode === "resend", "mail mode");

const reg = await read(await registerAccount({ email, password, display_name: "Smoke Rider" }));
const ver = reg.verification as { mode?: string; delivered?: boolean; dev_verify_token?: string };
assert(ver?.mode === "dev", "dev mail mode");
assert(ver.dev_verify_token, "dev_verify_token required (ALLOW_DEV_AUTH=1)");
await read(await verifyEmail(ver.dev_verify_token));

const login1 = await read(await loginWithPassword({ email, password }));
assert(typeof login1.token === "string", "session token");
const account = await accountFromBearer(`Bearer ${login1.token}`);
assert(account, "bearer account");

const setup = await read(await setupMfa(account, { password }));
const secret = String(setup.secret);
assert(secret.length >= 16, "totp secret");
assert(typeof setup.expires_at === "string", "enroll expiry");
void otpauthUri(secret, email);
assert(verifyTotp(secret, totpNow(secret)), "local totp verify");

const enabled = await read(await enableMfa(account, { code: totpNow(secret), password }));
assert(enabled.mfa_enabled === true, "mfa enabled");
assert(Array.isArray(enabled.recovery_codes), "recovery codes");

const login2 = await read(await loginWithPassword({ email, password }));
assert(login2.mfa_required === true, "mfa required");
const session = await read(
  await verifyMfaLogin({ mfa_token: String(login2.mfa_token), code: totpNow(secret) }),
);
assert(typeof session.token === "string", "mfa session");

const authed = await accountFromBearer(`Bearer ${session.token}`);
assert(authed, "authed after mfa");
const created = await createProfile(authed, { name: "Ari", horse_name: "Storm", farm_name: "Emerald Pasture" });
assert(Number(created.revision) === 1, "revision 1");
assert((await listProfiles(authed.id)).length === 1, "one profile");
const put = await upsertProfile(authed.id, created.id, {
  base_revision: Number(created.revision),
  level: 2,
  day: 3,
  payload: { v: 4, profileId: created.id, name: "Ari", coins: 10 },
});
assert(put.ok, "upsert ok");
const got = await getProfile(authed.id, created.id);
assert(got && Number(got.revision) === 2, "revision 2");
assert(generateTotpSecret().length >= 16, "generate secret");

const fakeReq = new Request("http://local/v1/profiles", {
  headers: { authorization: `Bearer ${session.token}` },
});
assert(!( (await requireAccount(fakeReq)) instanceof Response), "requireAccount ok");

console.log("smoke ok", { email, profileId: created.id, mailMode: stubMail.mode });
