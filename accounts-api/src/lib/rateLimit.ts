import { randomUUID } from "node:crypto";
import { sql } from "./db.ts";

/** Returns true when the subject already has ≥ max attempts in the window. */
export async function isRateLimited(
  kind: string,
  subjectKey: string,
  windowSeconds: number,
  maxAttempts: number,
): Promise<boolean> {
  const since = new Date(Date.now() - windowSeconds * 1000).toISOString();
  const rows = await sql<{ n: string }>(
    `select count(*)::text as n from auth_attempts
     where kind = $1 and subject_key = $2 and created_at > $3::timestamptz`,
    [kind, subjectKey, since],
  );
  return Number(rows[0]?.n ?? 0) >= maxAttempts;
}

export async function recordAttempt(kind: string, subjectKey: string, success: boolean): Promise<void> {
  await sql(`insert into auth_attempts (id, kind, subject_key, success) values ($1, $2, $3, $4)`, [
    randomUUID(),
    kind,
    subjectKey.slice(0, 200),
    success,
  ]);
}
