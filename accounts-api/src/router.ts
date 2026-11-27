import { readFile } from "node:fs/promises";
import { join } from "node:path";
import {
  changePassword,
  confirmPasswordReset,
  disableMfa,
  enableMfa,
  regenerateRecoveryCodes,
  issueAppleSession,
  issueDevSession,
  listSessions,
  loginWithPassword,
  logoutBearer,
  registerAccount,
  requestPasswordReset,
  requireAccount,
  resendVerification,
  revokeOtherSessions,
  sessionInfo,
  setupMfa,
  verifyEmail,
  verifyMfaLogin,
} from "./lib/auth.ts";
import { isDevAuthEnabled } from "./lib/devAuth.ts";
import { smtpConfiguredHint } from "./lib/mail.ts";
import { createProfile, deleteProfile, getProfile, listProfiles, upsertProfile } from "./lib/profiles.ts";

const ROOT = process.cwd();

const SECURITY_HEADERS: Record<string, string> = {
  "cache-control": "private, no-store",
  "x-content-type-options": "nosniff",
  "referrer-policy": "no-referrer",
  "x-frame-options": "DENY",
};

function corsHeaders(req: Request): Record<string, string> {
  // Explicit origins only — never reflect with credentials when allowlist contains "*".
  const allowed = (process.env.ACCOUNTS_CORS_ORIGINS ?? "")
    .split(",")
    .map((s) => s.trim())
    .filter((s) => s && s !== "*");
  const origin = req.headers.get("origin") ?? "";
  if (!origin || allowed.length === 0 || !allowed.includes(origin)) return {};
  return {
    "access-control-allow-origin": origin,
    "access-control-allow-credentials": "true",
    "vary": "Origin",
  };
}

function withSecurity(req: Request, res: Response): Response {
  const headers = new Headers(res.headers);
  for (const [k, v] of Object.entries(SECURITY_HEADERS)) {
    if (!headers.has(k)) headers.set(k, v);
  }
  for (const [k, v] of Object.entries(corsHeaders(req))) {
    headers.set(k, v);
  }
  return new Response(res.body, { status: res.status, statusText: res.statusText, headers });
}

function noStore(data: unknown, status = 200): Response {
  return Response.json(data, { status, headers: { ...SECURITY_HEADERS } });
}

const MAX_BODY_BYTES = 256 * 1024;

async function readJson(req: Request): Promise<Record<string, unknown>> {
  try {
    const len = Number(req.headers.get("content-length") ?? 0);
    if (len > MAX_BODY_BYTES) return {};
    const raw = await req.arrayBuffer();
    if (raw.byteLength > MAX_BODY_BYTES) return {};
    const body = JSON.parse(new TextDecoder().decode(raw)) as unknown;
    return body && typeof body === "object" ? (body as Record<string, unknown>) : {};
  } catch {
    return {};
  }
}

/** Shared HTTP router for local Node server and Next.js route handlers. */
export async function handleRequest(req: Request): Promise<Response> {
  return withSecurity(req, await route(req));
}

async function route(req: Request): Promise<Response> {
  const url = new URL(req.url);
  const { pathname } = url;
  const method = req.method.toUpperCase();

  if (method === "OPTIONS") {
    return new Response(null, {
      status: 204,
      headers: {
        ...SECURITY_HEADERS,
        ...corsHeaders(req),
        "access-control-allow-methods": "GET,POST,PUT,DELETE,OPTIONS",
        "access-control-allow-headers": "authorization,content-type",
        "access-control-max-age": "86400",
      },
    });
  }

  if (method === "GET" && pathname === "/health") {
    return noStore({
      ok: true,
      service: "accounts-api",
      version: 1,
      smtp_configured: smtpConfiguredHint(),
      apple_configured: !!process.env.APPLE_CLIENT_ID?.trim(),
      dev_auth: isDevAuthEnabled(),
    });
  }
  if (method === "GET" && (pathname === "/" || pathname === "/index.html")) {
    try {
      const html = await readFile(join(ROOT, "public", "index.html"), "utf8");
      return new Response(html, {
        status: 200,
        headers: { "content-type": "text/html; charset=utf-8", "cache-control": "no-store" },
      });
    } catch {
      return noStore({ ok: true, service: "accounts-api", version: 1 });
    }
  }

  if (method === "POST" && pathname === "/v1/auth/register") {
    const body = await readJson(req);
    return registerAccount({
      email: String(body.email ?? ""),
      password: String(body.password ?? ""),
      display_name: String(body.display_name ?? ""),
    });
  }
  if (method === "POST" && pathname === "/v1/auth/verify-email") {
    const body = await readJson(req);
    return verifyEmail(String(body.token ?? ""));
  }
  if (method === "POST" && pathname === "/v1/auth/resend-verification") {
    const body = await readJson(req);
    return resendVerification(String(body.email ?? ""));
  }
  if (method === "POST" && pathname === "/v1/auth/login") {
    const body = await readJson(req);
    return loginWithPassword({
      email: String(body.email ?? ""),
      password: String(body.password ?? ""),
    });
  }
  if (method === "POST" && pathname === "/v1/auth/mfa/verify") {
    const body = await readJson(req);
    return verifyMfaLogin({
      mfa_token: String(body.mfa_token ?? ""),
      code: String(body.code ?? ""),
    });
  }
  if (method === "POST" && pathname === "/v1/auth/dev") {
    const body = await readJson(req);
    return issueDevSession(String(body.device_label ?? "dev"), String(body.display_name ?? ""));
  }
  if (method === "POST" && pathname === "/v1/auth/apple") {
    const body = await readJson(req);
    return issueAppleSession(String(body.identity_token ?? ""), String(body.display_name ?? ""));
  }
  if (method === "GET" && pathname === "/v1/auth/me") {
    const account = await requireAccount(req);
    if (account instanceof Response) return account;
    return sessionInfo(account);
  }
  if (method === "POST" && pathname === "/v1/auth/logout") {
    return logoutBearer(req.headers.get("authorization"));
  }
  if (method === "POST" && pathname === "/v1/auth/password/forgot") {
    const body = await readJson(req);
    return requestPasswordReset(String(body.email ?? ""));
  }
  if (method === "POST" && pathname === "/v1/auth/password/reset") {
    const body = await readJson(req);
    return confirmPasswordReset({
      token: String(body.token ?? ""),
      password: String(body.password ?? ""),
    });
  }
  if (method === "POST" && pathname === "/v1/auth/password/change") {
    const account = await requireAccount(req);
    if (account instanceof Response) return account;
    const body = await readJson(req);
    return changePassword(
      account,
      {
        current_password: String(body.current_password ?? ""),
        new_password: String(body.new_password ?? ""),
      },
      req.headers.get("authorization"),
    );
  }
  if (method === "GET" && pathname === "/v1/auth/sessions") {
    const account = await requireAccount(req);
    if (account instanceof Response) return account;
    return listSessions(account, req.headers.get("authorization"));
  }
  if (method === "POST" && pathname === "/v1/auth/sessions/revoke-others") {
    const account = await requireAccount(req);
    if (account instanceof Response) return account;
    return revokeOtherSessions(account, req.headers.get("authorization"));
  }

  if (method === "POST" && pathname === "/v1/auth/mfa/setup") {
    const account = await requireAccount(req);
    if (account instanceof Response) return account;
    const body = await readJson(req);
    return setupMfa(account, { password: String(body.password ?? "") });
  }
  if (method === "POST" && pathname === "/v1/auth/mfa/enable") {
    const account = await requireAccount(req);
    if (account instanceof Response) return account;
    const body = await readJson(req);
    return enableMfa(account, {
      code: String(body.code ?? ""),
      password: String(body.password ?? ""),
    });
  }
  if (method === "POST" && pathname === "/v1/auth/mfa/disable") {
    const account = await requireAccount(req);
    if (account instanceof Response) return account;
    const body = await readJson(req);
    return disableMfa(account, {
      password: String(body.password ?? ""),
      code: String(body.code ?? ""),
    });
  }
  if (method === "POST" && pathname === "/v1/auth/mfa/recovery/regenerate") {
    const account = await requireAccount(req);
    if (account instanceof Response) return account;
    const body = await readJson(req);
    return regenerateRecoveryCodes(account, {
      password: String(body.password ?? ""),
      code: String(body.code ?? ""),
    });
  }

  if (pathname === "/v1/profiles" && method === "GET") {
    const account = await requireAccount(req);
    if (account instanceof Response) return account;
    return noStore({ profiles: await listProfiles(account.id) });
  }
  if (pathname === "/v1/profiles" && method === "POST") {
    const account = await requireAccount(req);
    if (account instanceof Response) return account;
    const body = await readJson(req);
    const created = await createProfile(account, {
      name: String(body.name ?? ""),
      horse_name: String(body.horse_name ?? ""),
      farm_name: String(body.farm_name ?? "Emerald Pasture"),
    });
    if (!created.ok) return noStore({ error: created.error }, created.status);
    return noStore(created.bundle, 201);
  }

  const profileMatch = pathname.match(/^\/v1\/profiles\/([^/]+)$/);
  if (profileMatch) {
    const profileId = decodeURIComponent(profileMatch[1]!);
    const account = await requireAccount(req);
    if (account instanceof Response) return account;

    if (method === "GET") {
      const bundle = await getProfile(account.id, profileId);
      if (!bundle) return noStore({ error: "not_found" }, 404);
      return noStore(bundle);
    }
    if (method === "PUT") {
      const body = await readJson(req);
      const result = await upsertProfile(account.id, profileId, {
        base_revision: Number(body.base_revision ?? -1),
        name: body.name != null ? String(body.name) : undefined,
        horse_name: body.horse_name != null ? String(body.horse_name) : undefined,
        farm_name: body.farm_name != null ? String(body.farm_name) : undefined,
        level: body.level != null ? Number(body.level) : undefined,
        day: body.day != null ? Number(body.day) : undefined,
        play_seconds: body.play_seconds != null ? Number(body.play_seconds) : undefined,
        payload: body.payload,
      });
      if (!result.ok) {
        if (result.status === 409) return noStore({ error: "revision_conflict", current: result.current }, 409);
        return noStore({ error: result.status === 404 ? "not_found" : "bad_request" }, result.status);
      }
      return noStore(result.bundle);
    }
    if (method === "DELETE") {
      const ok = await deleteProfile(account.id, profileId);
      if (!ok) return noStore({ error: "not_found" }, 404);
      return new Response(null, { status: 204, headers: { "cache-control": "private, no-store" } });
    }
  }

  return noStore({ error: "not_found" }, 404);
}
