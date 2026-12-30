# Chromebook private gallery viewing (no public links)

## Why Chromebook was painful

- Chat/store artifacts fail on Chromebook.
- Gallery app is private → needs Cursor sign-in (good for theft protection).
- Without automatic updates, every art change needed a Publish confirm.

## Target loop (private) — as of 2026-11-12

User reports Publish Settings only shows **who can access** (no automatic-updates toggle).

**Day-to-day iteration (no publish) — preferred:**
1. Agent writes JPGs + serves `latest-review.html` on the agent VM (`http://127.0.0.1:8765/latest-review.html`).
2. User opens **Try Live** on the art worker to see the desktop browser/gallery — private to the session, no publish.
3. Fallback: open Project Context paths under `media/concept-art/`.

**Optional gallery rebublish:** only when user explicitly asks — keep private.

## Do not

- Set gallery to public.
- Upload concept art to anonymous public image hosts.
- Block iteration waiting on Publish confirms.
