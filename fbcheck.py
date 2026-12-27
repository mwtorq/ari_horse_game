# Checks the Firebase service account without printing IDs, emails or keys.
import json, os, re
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
raw, app = os.environ["FIREBASE_KEY"], os.environ["FIREBASE_APP"]
k = json.loads(raw)
print("JSON key: type", k.get("type"), "| has private key", "private_key" in k, "| looks like the firebase-adminsdk account", k.get("client_email", "").startswith("firebase-adminsdk"))
m = re.fullmatch(r"\s*1:(\d+):ios:[0-9a-f]+\s*", app)
print("app ID: right form", bool(m), "| extra spaces", app != app.strip())
s = AuthorizedSession(service_account.Credentials.from_service_account_info(k, scopes=["https://www.googleapis.com/auth/cloud-platform"]))
def show(name, r):
    try: e = r.json().get("error", {})
    except Exception: e = {}
    msg = re.sub(r"https?://\S+", "(link)", e.get("message", ""))
    for x in (k["project_id"], k["client_email"], m.group(1) if m else "\0"): msg = msg.replace(x, "***")
    print(name, r.status_code, e.get("status", ""), msg[:250], [d.get("reason") for d in e.get("details", []) if d.get("reason")])
    return r
P = ["firebaseappdistro.releases.list", "firebaseappdistro.releases.update", "firebaseappdistro.groups.list", "firebaseappdistro.testers.list", "firebase.projects.get", "serviceusage.services.use"]
r = show("permissions on the key's own project:", s.post(f"https://cloudresourcemanager.googleapis.com/v1/projects/{k['project_id']}:testIamPermissions", json={"permissions": P}))
if r.ok: print("  granted:", r.json().get("permissions", []))
r = show("project number:", s.get(f"https://firebase.googleapis.com/v1beta1/projects/{k['project_id']}"))
if r.ok and m: print("  same project as the app ID:", r.json().get("projectNumber") == m.group(1))
if m:
    n = m.group(1)
    r = show("groups:", s.get(f"https://firebaseappdistribution.googleapis.com/v1/projects/{n}/groups"))
    if r.ok: print("  testers group there:", any(g["name"].endswith("/groups/testers") for g in r.json().get("groups", [])), "| groups:", len(r.json().get("groups", [])))
    show("releases:", s.get(f"https://firebaseappdistribution.googleapis.com/v1/projects/{n}/apps/{app.strip()}/releases"))
    r = show("app:", s.get(f"https://firebase.googleapis.com/v1beta1/projects/-/iosApps/{app.strip()}"))
    if r.ok: print("  bundle ID right:", r.json().get("bundleId") == "com.timberwilde.ahorsechapter")
