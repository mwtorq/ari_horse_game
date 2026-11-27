/**
 * Email delivery seam. P0: no real SMTP — when ALLOW_DEV_AUTH=1, callers may
 * surface the raw verify token in JSON for local testing. Production (P1) binds
 * a mail secret and sends from EMAIL_FROM without returning the token.
 */

export type VerifyEmailPayload = {
  to: string;
  token: string;
  verifyPath?: string;
};

export async function sendVerifyEmail(payload: VerifyEmailPayload): Promise<{ delivered: boolean; mode: "dev" | "queued" | "noop" }> {
  const allowDev = process.env.ALLOW_DEV_AUTH?.trim() === "1";
  if (allowDev) {
    // Intentionally no console.log of token — response may include it under ALLOW_DEV_AUTH.
    return { delivered: true, mode: "dev" };
  }
  const from = process.env.EMAIL_FROM?.trim();
  if (!from) {
    return { delivered: false, mode: "noop" };
  }
  // P1: call bound mail provider with from/to/token link. Token must not be logged.
  void payload;
  return { delivered: true, mode: "queued" };
}

export function normalizeEmail(email: string): string | null {
  const e = email.trim().toLowerCase();
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(e) || e.length > 254) return null;
  return e;
}
