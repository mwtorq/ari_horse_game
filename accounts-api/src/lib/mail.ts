/**
 * Email delivery for verification messages.
 *
 * Primary: **SMTP** (provider-agnostic — AWS SES SMTP, Postmark SMTP, SendGrid SMTP, etc.)
 *
 * Modes (first match wins):
 * 1. **smtp** — `SMTP_HOST` + `SMTP_USER` + `SMTP_PASS` (+ `EMAIL_FROM`) set
 * 2. **dev** — `ALLOW_DEV_AUTH=1`: no network; caller may return `dev_verify_token`
 * 3. **stub** — `{ delivered: false, mode: "stub" }` — never pretends success
 *
 * Secrets (bound on accounts-api):
 * - `SMTP_HOST`, `SMTP_PORT` (default 587), `SMTP_USER`, `SMTP_PASS`
 * - `EMAIL_FROM`, `EMAIL_VERIFY_BASE_URL`
 *
 * Never log tokens, passwords, or raw SMTP credentials.
 */

import nodemailer from "nodemailer";

export type VerifyEmailPayload = {
  to: string;
  token: string;
};

export type ResetEmailPayload = {
  to: string;
  token: string;
};

export type MailResult = {
  delivered: boolean;
  mode: "smtp" | "dev" | "stub";
  error?: string;
};

export function normalizeEmail(email: string): string | null {
  const e = email.trim().toLowerCase();
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(e) || e.length > 254) return null;
  return e;
}

function buildVerifyBody(payload: VerifyEmailPayload): { subject: string; text: string; html: string } {
  const base = process.env.EMAIL_VERIFY_BASE_URL?.trim().replace(/\/$/, "");
  const link = base ? `${base}/verify?token=${encodeURIComponent(payload.token)}` : null;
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

function buildResetBody(payload: ResetEmailPayload): { subject: string; text: string; html: string } {
  const base = process.env.EMAIL_VERIFY_BASE_URL?.trim().replace(/\/$/, "");
  const link = base ? `${base}/reset?token=${encodeURIComponent(payload.token)}` : null;
  const subject = "Reset your Horse Game password";
  const text = [
    "Password reset requested for your Horse Game account.",
    "",
    "Use this one-time code within 1 hour:",
    payload.token,
    link ? `\nOr open: ${link}` : "",
    "",
    "If you did not request this, ignore this message.",
  ]
    .filter(Boolean)
    .join("\n");
  const html = `<p>Password reset requested for your Horse Game account.</p>
<p>Use this one-time code within 1 hour:</p>
<p><code>${escapeHtml(payload.token)}</code></p>
${link ? `<p><a href="${escapeAttr(link)}">Reset password</a></p>` : ""}
<p>If you did not request this, ignore this message.</p>`;
  return { subject, text, html };
}

function escapeHtml(s: string): string {
  return s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}

function escapeAttr(s: string): string {
  return escapeHtml(s).replace(/"/g, "&quot;");
}

function smtpConfigured(): boolean {
  return !!(
    process.env.SMTP_HOST?.trim() &&
    process.env.SMTP_USER?.trim() &&
    process.env.SMTP_PASS?.trim() &&
    process.env.EMAIL_FROM?.trim()
  );
}

/** Public readiness hint — never includes secret values. */
export function smtpConfiguredHint(): boolean {
  return smtpConfigured();
}

async function sendViaSmtp(
  to: string,
  body: { subject: string; text: string; html: string },
): Promise<MailResult> {
  const host = process.env.SMTP_HOST!.trim();
  const user = process.env.SMTP_USER!.trim();
  const pass = process.env.SMTP_PASS!.trim();
  const from = process.env.EMAIL_FROM!.trim();
  const port = Number(process.env.SMTP_PORT?.trim() || "587");
  const secure = port === 465;

  try {
    const transport = nodemailer.createTransport({
      host,
      port,
      secure,
      // Port 587: require STARTTLS so credentials are never sent in cleartext.
      requireTLS: !secure,
      auth: { user, pass },
    });
    await transport.sendMail({ from, to, subject: body.subject, text: body.text, html: body.html });
    return { delivered: true, mode: "smtp" };
  } catch {
    return { delivered: false, mode: "smtp", error: "smtp_send_failed" };
  }
}

async function deliver(
  to: string,
  body: { subject: string; text: string; html: string },
): Promise<MailResult> {
  if (smtpConfigured()) {
    return sendViaSmtp(to, body);
  }
  const { isDevAuthEnabled } = await import("./devAuth.ts");
  if (isDevAuthEnabled()) {
    return { delivered: true, mode: "dev" };
  }
  return { delivered: false, mode: "stub", error: "email_provider_unset" };
}

export async function sendVerifyEmail(payload: VerifyEmailPayload): Promise<MailResult> {
  return deliver(payload.to, buildVerifyBody(payload));
}

export async function sendPasswordResetEmail(payload: ResetEmailPayload): Promise<MailResult> {
  return deliver(payload.to, buildResetBody(payload));
}
