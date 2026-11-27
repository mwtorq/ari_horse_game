import { createCipheriv, createDecipheriv, createHash, randomBytes } from "node:crypto";

/**
 * Derives AES-256 key material as SHA-256(utf8(MFA_ENCRYPTION_KEY)).
 * Env value is opaque UTF-8 (recommend `openssl rand -base64 32`) — not hex-decoded, not used as raw key bytes.
 */
function keyMaterial(): Buffer {
  const raw = process.env.MFA_ENCRYPTION_KEY?.trim();
  if (raw && raw.length >= 16) {
    return createHash("sha256").update(raw).digest();
  }
  // Local/PGlite only — production must set MFA_ENCRYPTION_KEY.
  return createHash("sha256").update("accounts-api-local-dev-mfa-key").digest();
}

/** Encrypt UTF-8 plaintext → base64url(iv || tag || ciphertext) */
export function seal(plaintext: string): string {
  const iv = randomBytes(12);
  const cipher = createCipheriv("aes-256-gcm", keyMaterial(), iv);
  const ciphertext = Buffer.concat([cipher.update(plaintext, "utf8"), cipher.final()]);
  const tag = cipher.getAuthTag();
  return Buffer.concat([iv, tag, ciphertext]).toString("base64url");
}

export function open(sealed: string): string | null {
  try {
    const buf = Buffer.from(sealed, "base64url");
    if (buf.length < 12 + 16 + 1) return null;
    const iv = buf.subarray(0, 12);
    const tag = buf.subarray(12, 28);
    const ciphertext = buf.subarray(28);
    const decipher = createDecipheriv("aes-256-gcm", keyMaterial(), iv);
    decipher.setAuthTag(tag);
    return Buffer.concat([decipher.update(ciphertext), decipher.final()]).toString("utf8");
  } catch {
    return null;
  }
}
