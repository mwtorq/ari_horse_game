/**
 * Sign in with Apple identity-token verification.
 *
 * When `APPLE_CLIENT_ID` is set: verify JWT against Apple JWKS (iss, aud, exp, sub).
 * When unset + local `ALLOW_DEV_AUTH=1` (never in NODE_ENV=production): accept opaque stub tokens.
 * Otherwise: reject.
 */

import { createRemoteJWKSet, jwtVerify } from "jose";
import { isDevAuthEnabled } from "./devAuth.ts";

const APPLE_ISSUER = "https://appleid.apple.com";
const APPLE_JWKS = createRemoteJWKSet(new URL("https://appleid.apple.com/auth/keys"));

export type AppleIdentity = {
  sub: string;
  email?: string;
  emailVerified?: boolean;
  mode: "verified" | "dev_stub";
};

export async function verifyAppleIdentityToken(
  identityToken: string,
): Promise<{ ok: true; identity: AppleIdentity } | { ok: false; error: string }> {
  const token = identityToken.trim();
  if (token.length < 16) return { ok: false, error: "invalid_apple_token" };

  const clientId = process.env.APPLE_CLIENT_ID?.trim();
  if (clientId) {
    try {
      const { payload } = await jwtVerify(token, APPLE_JWKS, {
        issuer: APPLE_ISSUER,
        audience: clientId,
      });
      const sub = typeof payload.sub === "string" ? payload.sub : "";
      if (!sub) return { ok: false, error: "invalid_apple_claims" };
      const email = typeof payload.email === "string" ? payload.email : undefined;
      const emailVerified =
        payload.email_verified === true ||
        payload.email_verified === "true" ||
        payload.email_verified === "1";
      return {
        ok: true,
        identity: {
          sub,
          email,
          emailVerified: email ? emailVerified : undefined,
          mode: "verified",
        },
      };
    } catch {
      return { ok: false, error: "apple_token_verify_failed" };
    }
  }

  if (isDevAuthEnabled()) {
    // Deterministic stub sub for local tests — not cryptographically verified.
    // Optional: `dev-apple-email:user@example.com` to exercise email-link paths.
    const { createHash } = await import("node:crypto");
    const sub = `apple_stub:${createHash("sha256").update(token).digest("hex").slice(0, 32)}`;
    let email: string | undefined;
    let emailVerified: boolean | undefined;
    const prefix = "dev-apple-email:";
    if (token.startsWith(prefix)) {
      email = token.slice(prefix.length).trim().toLowerCase() || undefined;
      emailVerified = true;
    }
    return { ok: true, identity: { sub, email, emailVerified, mode: "dev_stub" } };
  }

  return { ok: false, error: "apple_not_configured" };
}
