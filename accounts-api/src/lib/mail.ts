/**
 * Email delivery for verification messages.
 *
 * Modes (first match wins):
 * 1. **resend** — `RESEND_API_KEY` set: POST https://api.resend.com/emails
 * 2. **dev** — `ALLOW_DEV_AUTH=1`: no network send; caller may return `dev_verify_token`
 * 3. **stub** — documented no-op: `{ delivered: false, mode: "stub" }` so prod never
 *    silently pretends mail was queued without a provider
 *
 * Env:
 * - `RESEND_API_KEY` (secret) — Resend API key
 * - `EMAIL_FROM` — verified sender, e.g. `Horse Game <noreply@example.com>`
 * - `EMAIL_VERIFY_BASE_URL` — optional link base (`…/verify?token=`); body still includes raw token for clients that paste codes
 * - `ALLOW_DEV_AUTH=1` — local/dev only
 *
 * Never log the raw token or API key.
 */

export type VerifyEmailPayload = {
  to: string;
  token: string;
};

export type MailResult = {
  delivered: boolean;
  mode: "resend" | "dev" | "stub";
  error?: string;
};

export function normalizeEmail(email: string): string | null {
  const e = email.trim().toLowerCase();
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(e) || e.length > 254) return null;
  return e;
}

function buildBody(payload: VerifyEmailPayload): { subject: string; text: string; html: string } {
  const base = process.env.EMAIL_VERIFY_BASE_URL?.trim().replace(/\/$/, "");
  const link = base ? `${base}?token=${encodeURIComponent(payload.token)}` : null;
  const subject = "Verify your Horse Game account";
  const text = [
    "Welcome to Horse Game.",
    "",
    "Verify your email with this one-time code (expires in 24 hours):",
    payload.token,
    link ? `\nOr open: ${link}` : "",
    "",
    "If you did not create an account, ignore this message.",
  ]
    .filter(Boolean)
    .join("\n");
  const html = `<p>Welcome to Horse Game.</p>
<p>Verify your email with this one-time code (expires in 24 hours):</p>
<p><code>${escapeHtml(payload.token)}</code></p>
${link ? `<p><a href="${escapeAttr(link)}">Verify email</a></p>` : ""}
<p>If you did not create an account, ignore this message.</p>`;
  return { subject, text, html };
}

function escapeHtml(s: string): string {
  return s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}

function escapeAttr(s: string): string {
  return escapeHtml(s).replace(/"/g, "&quot;");
}

async function sendViaResend(payload: VerifyEmailPayload, apiKey: string): Promise<MailResult> {
  const from = process.env.EMAIL_FROM?.trim();
  if (!from) {
    return { delivered: false, mode: "stub", error: "EMAIL_FROM_unset" };
  }
  const { subject, text, html } = buildBody(payload);
  try {
    const res = await fetch("https://api.resend.com/emails", {
      method: "POST",
      headers: {
        authorization: `Bearer ${apiKey}`,
        "content-type": "application/json",
      },
      body: JSON.stringify({ from, to: [payload.to], subject, text, html }),
    });
    if (!res.ok) {
      // Do not include response body (may echo addresses); status only.
      return { delivered: false, mode: "resend", error: `resend_http_${res.status}` };
    }
    return { delivered: true, mode: "resend" };
  } catch {
    return { delivered: false, mode: "resend", error: "resend_network" };
  }
}

export async function sendVerifyEmail(payload: VerifyEmailPayload): Promise<MailResult> {
  const apiKey = process.env.RESEND_API_KEY?.trim();
  if (apiKey) {
    return sendViaResend(payload, apiKey);
  }
  if (process.env.ALLOW_DEV_AUTH?.trim() === "1") {
    return { delivered: true, mode: "dev" };
  }
  // Documented stub: no provider configured. Callers must not claim success.
  return { delivered: false, mode: "stub", error: "email_provider_unset" };
}
