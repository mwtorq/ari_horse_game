import { createHash, randomBytes, randomUUID, timingSafeEqual } from "node:crypto";
import { sql } from "./db.ts";
import { seal, open } from "./cryptoBox.ts";
import { verifyAppleIdentityToken } from "./apple.ts";
import { isDevAuthEnabled } from "./devAuth.ts";
import { normalizeEmail, sendPasswordResetEmail, sendVerifyEmail } from "./mail.ts";
import { hashPassword, validatePasswordPolicy, verifyPassword } from "./password.ts";
import { isRateLimited, recordAttempt } from "./rateLimit.ts";
import { generateTotpSecret, otpauthUri, verifyTotp } from "./totp.ts";

const SESSION_DAYS = 90;
const VERIFY_HOURS = 24;
const MFA_PENDING_MINUTES = 10;
const MFA_ENROLL_MINUTES = 10;
const RECOVERY_COUNT = 8;
const RECOVERY_BYTES = 16;
const LOGIN_WINDOW_SEC = 15 * 60;
const LOGIN_MAX = 10;
const MFA_WINDOW_SEC = 15 * 60;
const MFA_MAX = 8;
const RESEND_WINDOW_SEC = 15 * 60;
const RESEND_MAX = 5;
const RESET_HOURS = 1;
const RESET_WINDOW_SEC = 15 * 60;
const RESET_MAX = 5;

export type Account = {
  id: string;
  email: string | null;
  apple_sub: string | null;
  cursor_sub: string | null;
  display_name: string;
  email_verified_at: string | null;
  mfa_enabled: boolean;
  password_hash: string | null;
  mfa_secret_enc: string | null;
  mfa_pending_secret_enc: string | null;
  mfa_pending_expires_at: string | null;
};

const ACCOUNT_COLS = `id, email, apple_sub, cursor_sub, display_name, email_verified_at, mfa_enabled,
            password_hash, mfa_secret_enc, mfa_pending_secret_enc, mfa_pending_expires_at`;

export function hashToken(token: string): string {
  return createHash("sha256").update(token).digest("hex");
}

export function newToken(): string {
  return randomBytes(32).toString("base64url");
}

function json(data: unknown, status = 200): Response {
  return Response.json(data, { status, headers: { "cache-control": "private, no-store" } });
}

function hashesEqual(a: string, b: string): boolean {
  const ba = Buffer.from(a);
  const bb = Buffer.from(b);
  if (ba.length !== bb.length) return false;
  return timingSafeEqual(ba, bb);
}

export async function createSession(accountId: string): Promise<{ token: string; expiresAt: string }> {
  const token = newToken();
  const id = randomUUID();
  const expires = new Date(Date.now() + SESSION_DAYS * 86400_000);
  await sql(
    `insert into account_sessions (id, account_id, token_hash, expires_at)
     values ($1, $2, $3, $4)`,
    [id, accountId, hashToken(token), expires.toISOString()],
  );
  return { token, expiresAt: expires.toISOString() };
}

async function loadAccount(id: string): Promise<Account | null> {
  const rows = await sql<Account>(`select ${ACCOUNT_COLS} from accounts where id = $1`, [id]);
  return rows[0] ?? null;
}

export async function accountFromBearer(header: string | null): Promise<Account | null> {
  if (!header?.startsWith("Bearer ")) return null;
  const token = header.slice("Bearer ".length).trim();
  if (!token) return null;
  const rows = await sql<{ account_id: string; expires_at: string; revoked_at: string | null }>(
    `select account_id, expires_at, revoked_at from account_sessions where token_hash = $1 limit 1`,
    [hashToken(token)],
  );
  const row = rows[0];
  if (!row || row.revoked_at) return null;
  if (new Date(row.expires_at).getTime() < Date.now()) return null;
  return loadAccount(row.account_id);
}

export async function requireAccount(req: Request): Promise<Account | Response> {
  const account = await accountFromBearer(req.headers.get("authorization"));
  if (!account) return json({ error: "unauthorized" }, 401);
  return account;
}

/** Revoke the bearer session used on this request. */
export async function logoutBearer(header: string | null): Promise<Response> {
  if (!header?.startsWith("Bearer ")) return json({ error: "unauthorized" }, 401);
  const token = header.slice("Bearer ".length).trim();
  if (!token) return json({ error: "unauthorized" }, 401);
  const rows = await sql<{ id: string }>(
    `update account_sessions set revoked_at = now()
     where token_hash = $1 and revoked_at is null
     returning id`,
    [hashToken(token)],
  );
  if (!rows[0]) return json({ error: "unauthorized" }, 401);
  return json({ ok: true });
}

export async function sessionInfo(account: Account): Promise<Response> {
  return json({
    account_id: account.id,
    email: account.email,
    email_verified: !!account.email_verified_at,
    mfa_enabled: account.mfa_enabled,
    display_name: account.display_name,
  });
}

async function issueEmailVerification(
  accountId: string,
  email: string,
): Promise<{ token: string; mail: Awaited<ReturnType<typeof sendVerifyEmail>> }> {
  const token = newToken();
  const expires = new Date(Date.now() + VERIFY_HOURS * 3600_000);
  await sql(
    `insert into email_verifications (id, account_id, token_hash, expires_at)
     values ($1, $2, $3, $4)`,
    [randomUUID(), accountId, hashToken(token), expires.toISOString()],
  );
  const mail = await sendVerifyEmail({ to: email, token });
  return { token, mail };
}

/** Public-safe verification ack — same shape whether mail was sent or not. */
function verificationAck(mail: Awaited<ReturnType<typeof sendVerifyEmail>>, token: string) {
  if (isDevAuthEnabled() && mail.mode === "dev") {
    return { delivered: true, dev_verify_token: token };
  }
  return { delivered: true };
}

export async function registerAccount(body: {
  email?: string;
  password?: string;
  display_name?: string;
}): Promise<Response> {
  const email = normalizeEmail(body.email ?? "");
  if (!email) return json({ error: "invalid_email" }, 400);
  const policy = validatePasswordPolicy(body.password ?? "");
  if (policy) return json({ error: policy }, 400);

  const existing = await sql<{ id: string; email_verified_at: string | null }>(
    `select id, email_verified_at from accounts where email = $1`,
    [email],
  );

  // Anti-enumeration: never return email_taken; same 201 shape for new and existing.
  if (existing[0]) {
    if (!existing[0].email_verified_at) {
      const { token, mail } = await issueEmailVerification(existing[0].id, email);
      if (isDevAuthEnabled()) {
        return json(
          {
            ok: true,
            account_id: existing[0].id,
            email,
            email_verified: false,
            verification: verificationAck(mail, token),
          },
          201,
        );
      }
    }
    return json({ ok: true, email, email_verified: !!existing[0].email_verified_at, verification: { delivered: true } }, 201);
  }

  const id = randomUUID();
  const password_hash = await hashPassword(body.password!);
  const display = (body.display_name ?? "").trim().slice(0, 80);
  await sql(
    `insert into accounts (id, email, password_hash, display_name)
     values ($1, $2, $3, $4)`,
    [id, email, password_hash, display],
  );
  const { token, mail } = await issueEmailVerification(id, email);
  if (isDevAuthEnabled()) {
    return json(
      {
        ok: true,
        account_id: id,
        email,
        email_verified: false,
        verification: verificationAck(mail, token),
      },
      201,
    );
  }
  return json({ ok: true, email, email_verified: false, verification: { delivered: true } }, 201);
}

export async function verifyEmail(tokenRaw: string): Promise<Response> {
  const token = tokenRaw.trim();
  if (!token) return json({ error: "invalid_token" }, 400);
  const rows = await sql<{ id: string; account_id: string; expires_at: string; consumed_at: string | null }>(
    `select id, account_id, expires_at, consumed_at from email_verifications where token_hash = $1`,
    [hashToken(token)],
  );
  const row = rows[0];
  if (!row || row.consumed_at) return json({ error: "invalid_token" }, 400);
  if (new Date(row.expires_at).getTime() < Date.now()) return json({ error: "token_expired" }, 400);
  await sql(`update email_verifications set consumed_at = now() where id = $1`, [row.id]);
  await sql(`update accounts set email_verified_at = coalesce(email_verified_at, now()) where id = $1`, [
    row.account_id,
  ]);
  return json({ ok: true, account_id: row.account_id });
}

export async function resendVerification(emailRaw: string): Promise<Response> {
  const email = normalizeEmail(emailRaw);
  if (!email) return json({ error: "invalid_email" }, 400);
  if (await isRateLimited("resend", email, RESEND_WINDOW_SEC, RESEND_MAX)) {
    return json({ error: "rate_limited" }, 429);
  }
  await recordAttempt("resend", email, true);

  const rows = await sql<Account>(`select ${ACCOUNT_COLS} from accounts where email = $1`, [email]);
  const account = rows[0];
  // Anti-enumeration: identical ack whether account exists / needs mail or not.
  if (!account || account.email_verified_at) {
    return json({ ok: true, verification: { delivered: true } });
  }
  const { token, mail } = await issueEmailVerification(account.id, email);
  return json({ ok: true, verification: verificationAck(mail, token) });
}

async function createMfaPending(accountId: string): Promise<string> {
  const token = newToken();
  const expires = new Date(Date.now() + MFA_PENDING_MINUTES * 60_000);
  await sql(
    `insert into mfa_pending_logins (id, account_id, token_hash, expires_at)
     values ($1, $2, $3, $4)`,
    [randomUUID(), accountId, hashToken(token), expires.toISOString()],
  );
  return token;
}

export async function loginWithPassword(body: { email?: string; password?: string }): Promise<Response> {
  const email = normalizeEmail(body.email ?? "");
  if (!email) return json({ error: "invalid_email" }, 400);
  if (await isRateLimited("login", email, LOGIN_WINDOW_SEC, LOGIN_MAX)) {
    return json({ error: "rate_limited" }, 429);
  }

  const rows = await sql<Account>(`select ${ACCOUNT_COLS} from accounts where email = $1`, [email]);
  const account = rows[0];
  if (!account?.password_hash) {
    await recordAttempt("login", email, false);
    return json({ error: "invalid_credentials" }, 401);
  }
  const ok = await verifyPassword(body.password ?? "", account.password_hash);
  if (!ok) {
    await recordAttempt("login", email, false);
    return json({ error: "invalid_credentials" }, 401);
  }
  if (!account.email_verified_at) {
    await recordAttempt("login", email, false);
    return json({ error: "email_unverified" }, 403);
  }

  await recordAttempt("login", email, true);
  if (account.mfa_enabled) {
    const mfa_token = await createMfaPending(account.id);
    return json({ mfa_required: true, mfa_token });
  }
  const session = await createSession(account.id);
  return json({ account_id: account.id, ...session, mfa_required: false });
}

async function acceptRecoveryCode(accountId: string, code: string): Promise<boolean> {
  const codes = await sql<{ id: string; code_hash: string }>(
    `select id, code_hash from mfa_recovery_codes where account_id = $1 and used_at is null`,
    [accountId],
  );
  const normalized = code.trim();
  for (const row of codes) {
    // scrypt-hashed codes (current); legacy sha256 hex hashes still accepted once.
    let ok = false;
    if (row.code_hash.startsWith("scrypt$")) {
      ok = await verifyPassword(normalized, row.code_hash);
    } else {
      const candidate = hashToken(normalized.toUpperCase());
      ok = hashesEqual(candidate, row.code_hash);
    }
    if (ok) {
      await sql(`update mfa_recovery_codes set used_at = now() where id = $1`, [row.id]);
      return true;
    }
  }
  return false;
}

export async function verifyMfaLogin(body: { mfa_token?: string; code?: string }): Promise<Response> {
  const mfaToken = (body.mfa_token ?? "").trim();
  const code = (body.code ?? "").trim();
  if (!mfaToken || !code) return json({ error: "invalid_request" }, 400);
  const subject = hashToken(mfaToken).slice(0, 32);
  if (await isRateLimited("mfa_login", subject, MFA_WINDOW_SEC, MFA_MAX)) {
    return json({ error: "rate_limited" }, 429);
  }

  const rows = await sql<{ id: string; account_id: string; expires_at: string; consumed_at: string | null }>(
    `select id, account_id, expires_at, consumed_at from mfa_pending_logins where token_hash = $1`,
    [hashToken(mfaToken)],
  );
  const pending = rows[0];
  if (!pending || pending.consumed_at) {
    await recordAttempt("mfa_login", subject, false);
    return json({ error: "invalid_mfa_token" }, 401);
  }
  if (new Date(pending.expires_at).getTime() < Date.now()) {
    await recordAttempt("mfa_login", subject, false);
    return json({ error: "mfa_token_expired" }, 401);
  }

  const account = await loadAccount(pending.account_id);
  if (!account?.mfa_enabled || !account.mfa_secret_enc) {
    return json({ error: "mfa_not_configured" }, 400);
  }

  let accepted = false;
  const secret = open(account.mfa_secret_enc);
  if (secret && verifyTotp(secret, code)) accepted = true;
  if (!accepted) accepted = await acceptRecoveryCode(account.id, code);

  if (!accepted) {
    await recordAttempt("mfa_login", subject, false);
    return json({ error: "invalid_mfa_code" }, 401);
  }

  await recordAttempt("mfa_login", subject, true);
  await sql(`update mfa_pending_logins set consumed_at = now() where id = $1`, [pending.id]);
  const session = await createSession(account.id);
  return json({ account_id: account.id, ...session });
}

export async function setupMfa(account: Account, body: { password?: string } = {}): Promise<Response> {
  const fresh = await loadAccount(account.id);
  if (!fresh?.email) return json({ error: "email_required" }, 400);
  if (!fresh.email_verified_at) return json({ error: "email_unverified" }, 403);
  if (!fresh.password_hash) return json({ error: "password_required" }, 400);
  if (!(await verifyPassword(body.password ?? "", fresh.password_hash))) {
    return json({ error: "invalid_credentials" }, 401);
  }
  if (fresh.mfa_enabled) return json({ error: "mfa_already_enabled" }, 409);

  if (await isRateLimited("mfa_setup", fresh.id, MFA_WINDOW_SEC, MFA_MAX)) {
    return json({ error: "rate_limited" }, 429);
  }
  await recordAttempt("mfa_setup", fresh.id, true);

  const secret = generateTotpSecret();
  const expires = new Date(Date.now() + MFA_ENROLL_MINUTES * 60_000);
  await sql(
    `update accounts set mfa_pending_secret_enc = $1, mfa_pending_expires_at = $2 where id = $3`,
    [seal(secret), expires.toISOString(), fresh.id],
  );
  return json({
    secret,
    otpauth_url: otpauthUri(secret, fresh.email),
    expires_at: expires.toISOString(),
    enroll_window_seconds: MFA_ENROLL_MINUTES * 60,
  });
}

/** ~128-bit codes; store with scrypt (same as passwords). */
function generateRecoveryCodes(): string[] {
  const codes: string[] = [];
  for (let i = 0; i < RECOVERY_COUNT; i++) {
    codes.push(randomBytes(RECOVERY_BYTES).toString("base64url"));
  }
  return codes;
}

async function storeRecoveryCodes(accountId: string, codes: string[]): Promise<void> {
  await sql(`delete from mfa_recovery_codes where account_id = $1`, [accountId]);
  for (const c of codes) {
    await sql(`insert into mfa_recovery_codes (id, account_id, code_hash) values ($1, $2, $3)`, [
      randomUUID(),
      accountId,
      await hashPassword(c),
    ]);
  }
}

export async function enableMfa(
  account: Account,
  body: { code?: string; password?: string },
): Promise<Response> {
  const fresh = await loadAccount(account.id);
  if (!fresh?.password_hash) return json({ error: "password_required" }, 400);
  if (!(await verifyPassword(body.password ?? "", fresh.password_hash))) {
    return json({ error: "invalid_credentials" }, 401);
  }
  if (fresh.mfa_enabled) return json({ error: "mfa_already_enabled" }, 409);
  if (!fresh.mfa_pending_secret_enc) return json({ error: "mfa_setup_required" }, 400);
  if (!fresh.mfa_pending_expires_at || new Date(fresh.mfa_pending_expires_at).getTime() < Date.now()) {
    await sql(
      `update accounts set mfa_pending_secret_enc = null, mfa_pending_expires_at = null where id = $1`,
      [fresh.id],
    );
    return json({ error: "mfa_setup_expired" }, 400);
  }

  const subject = `enroll:${fresh.id}`;
  if (await isRateLimited("mfa_enable", subject, MFA_WINDOW_SEC, MFA_MAX)) {
    return json({ error: "rate_limited" }, 429);
  }

  const secret = open(fresh.mfa_pending_secret_enc);
  const code = (body.code ?? "").trim();
  if (!secret || !verifyTotp(secret, code)) {
    await recordAttempt("mfa_enable", subject, false);
    return json({ error: "invalid_mfa_code" }, 401);
  }

  const recovery = generateRecoveryCodes();
  await storeRecoveryCodes(fresh.id, recovery);
  await sql(
    `update accounts set mfa_enabled = true, mfa_secret_enc = $1,
       mfa_pending_secret_enc = null, mfa_pending_expires_at = null where id = $2`,
    [seal(secret), fresh.id],
  );
  await recordAttempt("mfa_enable", subject, true);
  return json({
    mfa_enabled: true,
    recovery_codes: recovery,
    note: "Store recovery codes offline; they are shown once.",
  });
}

export async function disableMfa(account: Account, body: { password?: string; code?: string }): Promise<Response> {
  const fresh = await loadAccount(account.id);
  if (!fresh?.password_hash) return json({ error: "password_required" }, 400);
  if (!(await verifyPassword(body.password ?? "", fresh.password_hash))) {
    return json({ error: "invalid_credentials" }, 401);
  }
  if (!fresh.mfa_enabled || !fresh.mfa_secret_enc) {
    await sql(
      `update accounts set mfa_enabled = false, mfa_secret_enc = null,
         mfa_pending_secret_enc = null, mfa_pending_expires_at = null where id = $1`,
      [fresh.id],
    );
    return json({ mfa_enabled: false });
  }
  const secret = open(fresh.mfa_secret_enc);
  const code = (body.code ?? "").trim();
  let ok = !!(secret && verifyTotp(secret, code));
  if (!ok) ok = await acceptRecoveryCode(fresh.id, code);
  if (!ok) return json({ error: "invalid_mfa_code" }, 401);
  await sql(
    `update accounts set mfa_enabled = false, mfa_secret_enc = null,
       mfa_pending_secret_enc = null, mfa_pending_expires_at = null where id = $1`,
    [fresh.id],
  );
  await sql(`delete from mfa_recovery_codes where account_id = $1`, [fresh.id]);
  await sql(`update account_sessions set revoked_at = now() where account_id = $1 and revoked_at is null`, [
    fresh.id,
  ]);
  return json({ mfa_enabled: false, sessions_revoked: true });
}

/** Replace all recovery codes (password + current TOTP). Shown once. */
export async function regenerateRecoveryCodes(
  account: Account,
  body: { password?: string; code?: string },
): Promise<Response> {
  const fresh = await loadAccount(account.id);
  if (!fresh?.password_hash) return json({ error: "password_required" }, 400);
  if (!(await verifyPassword(body.password ?? "", fresh.password_hash))) {
    return json({ error: "invalid_credentials" }, 401);
  }
  if (!fresh.mfa_enabled || !fresh.mfa_secret_enc) {
    return json({ error: "mfa_not_enabled" }, 400);
  }
  const secret = open(fresh.mfa_secret_enc);
  const code = (body.code ?? "").trim();
  if (!secret || !verifyTotp(secret, code)) {
    return json({ error: "invalid_mfa_code" }, 401);
  }
  const recovery = generateRecoveryCodes();
  await storeRecoveryCodes(fresh.id, recovery);
  return json({
    recovery_codes: recovery,
    note: "Previous recovery codes are invalid. Store these offline; shown once.",
  });
}

/** Authenticated password change — revokes other sessions, keeps current. */
export async function changePassword(
  account: Account,
  body: { current_password?: string; new_password?: string },
  currentBearer: string | null,
): Promise<Response> {
  const fresh = await loadAccount(account.id);
  if (!fresh?.password_hash) return json({ error: "password_required" }, 400);
  if (!(await verifyPassword(body.current_password ?? "", fresh.password_hash))) {
    return json({ error: "invalid_credentials" }, 401);
  }
  const policy = validatePasswordPolicy(body.new_password ?? "");
  if (policy) return json({ error: policy }, 400);
  const password_hash = await hashPassword(body.new_password!);
  await sql(`update accounts set password_hash = $1 where id = $2`, [password_hash, fresh.id]);

  const currentHash = currentBearer?.startsWith("Bearer ")
    ? hashToken(currentBearer.slice("Bearer ".length).trim())
    : "";
  if (currentHash) {
    await sql(
      `update account_sessions set revoked_at = now()
       where account_id = $1 and revoked_at is null and token_hash <> $2`,
      [fresh.id, currentHash],
    );
  } else {
    await sql(`update account_sessions set revoked_at = now() where account_id = $1 and revoked_at is null`, [
      fresh.id,
    ]);
  }
  return json({ ok: true, other_sessions_revoked: true });
}

export async function listSessions(account: Account, currentBearer: string | null): Promise<Response> {
  const currentHash = currentBearer?.startsWith("Bearer ")
    ? hashToken(currentBearer.slice("Bearer ".length).trim())
    : "";
  const rows = await sql<{ id: string; created_at: string; expires_at: string; token_hash: string }>(
    `select id, created_at, expires_at, token_hash from account_sessions
     where account_id = $1 and revoked_at is null and expires_at > now()
     order by created_at desc`,
    [account.id],
  );
  return json({
    sessions: rows.map((r) => ({
      id: r.id,
      created_at: r.created_at,
      expires_at: r.expires_at,
      current: currentHash !== "" && r.token_hash === currentHash,
    })),
  });
}

export async function revokeOtherSessions(account: Account, currentBearer: string | null): Promise<Response> {
  if (!currentBearer?.startsWith("Bearer ")) return json({ error: "unauthorized" }, 401);
  const currentHash = hashToken(currentBearer.slice("Bearer ".length).trim());
  const rows = await sql<{ id: string }>(
    `update account_sessions set revoked_at = now()
     where account_id = $1 and revoked_at is null and token_hash <> $2
     returning id`,
    [account.id, currentHash],
  );
  return json({ ok: true, revoked: rows.length });
}

/** Request password reset — identical 200 shape to avoid email enumeration. */
export async function requestPasswordReset(emailRaw: string): Promise<Response> {
  const email = normalizeEmail(emailRaw);
  if (!email) return json({ error: "invalid_email" }, 400);
  if (await isRateLimited("pw_reset", email, RESET_WINDOW_SEC, RESET_MAX)) {
    return json({ error: "rate_limited" }, 429);
  }
  await recordAttempt("pw_reset", email, true);

  const rows = await sql<Account>(`select ${ACCOUNT_COLS} from accounts where email = $1`, [email]);
  const account = rows[0];
  let reset: { delivered: true; dev_reset_token?: string } = { delivered: true };
  if (account?.password_hash && account.email_verified_at) {
    const token = newToken();
    const expires = new Date(Date.now() + RESET_HOURS * 3600_000);
    await sql(
      `insert into password_resets (id, account_id, token_hash, expires_at) values ($1, $2, $3, $4)`,
      [randomUUID(), account.id, hashToken(token), expires.toISOString()],
    );
    const mail = await sendPasswordResetEmail({ to: email, token });
    if (isDevAuthEnabled() && mail.mode === "dev") {
      reset = { delivered: true, dev_reset_token: token };
    }
  }
  return json({ ok: true, reset });
}

export async function confirmPasswordReset(body: {
  token?: string;
  password?: string;
}): Promise<Response> {
  const token = (body.token ?? "").trim();
  if (!token) return json({ error: "invalid_token" }, 400);
  const policy = validatePasswordPolicy(body.password ?? "");
  if (policy) return json({ error: policy }, 400);

  const rows = await sql<{ id: string; account_id: string; expires_at: string; consumed_at: string | null }>(
    `select id, account_id, expires_at, consumed_at from password_resets where token_hash = $1`,
    [hashToken(token)],
  );
  const row = rows[0];
  if (!row || row.consumed_at) return json({ error: "invalid_token" }, 400);
  if (new Date(row.expires_at).getTime() < Date.now()) return json({ error: "token_expired" }, 400);

  const password_hash = await hashPassword(body.password!);
  await sql(`update accounts set password_hash = $1 where id = $2`, [password_hash, row.account_id]);
  await sql(`update password_resets set consumed_at = now() where id = $1`, [row.id]);
  // Revoke all sessions after password change
  await sql(`update account_sessions set revoked_at = now() where account_id = $1 and revoked_at is null`, [
    row.account_id,
  ]);
  return json({ ok: true });
}

/** Local-only: create or reuse an account by stable device label. Disabled in production. */
export async function issueDevSession(deviceLabel: string, displayName = ""): Promise<Response> {
  if (!isDevAuthEnabled()) return json({ error: "dev_auth_disabled" }, 403);
  const label = deviceLabel.trim().slice(0, 128) || "anonymous";
  const cursorSub = `dev:${label}`;
  let rows = await sql<{ id: string }>(`select id from accounts where cursor_sub = $1`, [cursorSub]);
  let id = rows[0]?.id;
  if (!id) {
    id = randomUUID();
    await sql(`insert into accounts (id, cursor_sub, display_name, email_verified_at) values ($1, $2, $3, now())`, [
      id,
      cursorSub,
      displayName.slice(0, 80),
    ]);
  }
  const session = await createSession(id);
  return json({ account_id: id, ...session });
}

/**
 * Sign in with Apple — JWKS when APPLE_CLIENT_ID set; local stub only via isDevAuthEnabled().
 * Never links Apple onto an unverified password account (blocks pre-registration takeover).
 */
export async function issueAppleSession(identityToken: string, displayName = ""): Promise<Response> {
  const verified = await verifyAppleIdentityToken(identityToken);
  if (!verified.ok) return json({ error: verified.error }, verified.error === "apple_not_configured" ? 503 : 401);

  const appleSub = verified.identity.sub;
  let rows = await sql<{ id: string }>(`select id from accounts where apple_sub = $1`, [appleSub]);
  let id = rows[0]?.id;
  let claimEmail: string | null =
    verified.identity.email && verified.identity.emailVerified !== false
      ? normalizeEmail(verified.identity.email)
      : null;

  // Link only when the existing email account already proved ownership (verified).
  if (!id && claimEmail) {
    const byEmail = await sql<{
      id: string;
      apple_sub: string | null;
      email_verified_at: string | null;
    }>(`select id, apple_sub, email_verified_at from accounts where email = $1`, [claimEmail]);
    if (byEmail[0]?.apple_sub && byEmail[0].apple_sub !== appleSub) {
      return json({ error: "email_linked_other_apple" }, 409);
    }
    if (byEmail[0] && !byEmail[0].apple_sub && byEmail[0].email_verified_at) {
      await sql(`update accounts set apple_sub = $1 where id = $2`, [appleSub, byEmail[0].id]);
      id = byEmail[0].id;
    } else if (byEmail[0] && byEmail[0].apple_sub === appleSub) {
      id = byEmail[0].id;
    } else if (byEmail[0] && !byEmail[0].email_verified_at) {
      // Unverified pre-registration must not receive Apple — create Apple account without that email.
      claimEmail = null;
    }
  }

  if (!id) {
    id = randomUUID();
    await sql(
      `insert into accounts (id, apple_sub, email, display_name, email_verified_at)
       values ($1, $2, $3, $4, now())`,
      [id, appleSub, claimEmail, displayName.slice(0, 80)],
    );
  }

  const session = await createSession(id);
  return json({
    account_id: id,
    ...session,
    apple_mode: verified.identity.mode,
  });
}

/** @deprecated use issueAppleSession */
export async function issueAppleSessionStub(identityToken: string, displayName = ""): Promise<Response> {
  return issueAppleSession(identityToken, displayName);
}
