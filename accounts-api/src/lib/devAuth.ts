/**
 * Local-only developer helpers. Never enabled when NODE_ENV is production,
 * even if ALLOW_DEV_AUTH is mistakenly set on a published host.
 */
export function isDevAuthEnabled(): boolean {
  return process.env.ALLOW_DEV_AUTH?.trim() === "1" && process.env.NODE_ENV !== "production";
}
