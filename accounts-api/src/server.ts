import { createServer } from "node:http";
import {
  disableMfa,
  enableMfa,
  issueAppleSessionStub,
  issueDevSession,
  loginWithPassword,
  registerAccount,
  requireAccount,
  resendVerification,
  setupMfa,
  verifyEmail,
  verifyMfaLogin,
} from "./lib/auth.ts";
import { createProfile, deleteProfile, getProfile, listProfiles, upsertProfile } from "./lib/profiles.ts";

const PORT = Number(process.env.PORT ?? 8787);

function noStore(data: unknown, status = 200): Response {
  return Response.json(data, { status, headers: { "cache-control": "private, no-store" } });
}

async function readJson(req: Request): Promise<Record<string, unknown>> {
  try {
    const body = await req.json();
    return body && typeof body === "object" ? (body as Record<string, unknown>) : {};
  } catch {
    return {};
  }
}

async function handle(req: Request): Promise<Response> {
  const url = new URL(req.url);
  const { pathname } = url;
  const method = req.method.toUpperCase();

  if (method === "GET" && (pathname === "/" || pathname === "/health")) {
    return noStore({ ok: true, service: "accounts-api", version: 1 });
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
    return issueAppleSessionStub(String(body.identity_token ?? ""), String(body.display_name ?? ""));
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

  if (pathname === "/v1/profiles" && method === "GET") {
    const account = await requireAccount(req);
    if (account instanceof Response) return account;
    return noStore({ profiles: await listProfiles(account.id) });
  }
  if (pathname === "/v1/profiles" && method === "POST") {
    const account = await requireAccount(req);
    if (account instanceof Response) return account;
    const body = await readJson(req);
    const bundle = await createProfile(account, {
      name: String(body.name ?? ""),
      horse_name: String(body.horse_name ?? ""),
      farm_name: String(body.farm_name ?? "Emerald Pasture"),
    });
    return noStore(bundle, 201);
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

const server = createServer(async (req, res) => {
  try {
    const host = req.headers.host ?? `127.0.0.1:${PORT}`;
    const url = `http://${host}${req.url ?? "/"}`;
    const headers = new Headers();
    for (const [k, v] of Object.entries(req.headers)) {
      if (typeof v === "string") headers.set(k, v);
      else if (Array.isArray(v)) headers.set(k, v.join(", "));
    }
    const chunks: Buffer[] = [];
    for await (const chunk of req) chunks.push(Buffer.isBuffer(chunk) ? chunk : Buffer.from(chunk));
    const bodyBuf = Buffer.concat(chunks);
    const request = new Request(url, {
      method: req.method,
      headers,
      body: ["GET", "HEAD"].includes(req.method ?? "GET") ? undefined : bodyBuf,
    });
    const response = await handle(request);
    res.writeHead(response.status, Object.fromEntries(response.headers.entries()));
    const ab = Buffer.from(await response.arrayBuffer());
    res.end(ab);
  } catch (err) {
    res.writeHead(500, { "content-type": "application/json", "cache-control": "private, no-store" });
    res.end(JSON.stringify({ error: "internal_error" }));
    console.error("accounts-api error", err instanceof Error ? err.message : "unknown");
  }
});

server.listen(PORT, "127.0.0.1", () => {
  console.log(`accounts-api listening on http://127.0.0.1:${PORT}`);
});
