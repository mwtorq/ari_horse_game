# Hands one uploaded Android build to every tester group (the owner approved it on Dec 29). Prints counts only: this log is public.
import json, os, sys
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
BUILD = "3630"
app = os.environ["FIREBASE_APP"].strip()
assert ":android:" in app
n = app.split(":")[1]
cred = service_account.Credentials.from_service_account_info(json.loads(os.environ["FIREBASE_KEY"]), scopes=["https://www.googleapis.com/auth/cloud-platform"])
s = AuthorizedSession(cred)
B = "https://firebaseappdistribution.googleapis.com/v1/"
rel = s.get(B + f"projects/{n}/apps/{app}/releases?pageSize=25").json().get("releases", [])
x = [y for y in rel if y["buildVersion"] == BUILD]
print("releases of build", BUILD + ":", len(x), "| newest is", rel[0]["buildVersion"] if rel else "none")
if not x: sys.exit(1)
GROUPS = [g["name"].split("/")[-1] for g in s.get(B + f"projects/{n}/groups").json()["groups"]]
r = s.post(B + x[0]["name"] + ":distribute", json={"groupAliases": GROUPS})
print("handed to groups:", len(GROUPS), "| status", r.status_code)
for g in s.get(B + f"projects/{n}/groups").json()["groups"]: print("every-build" if g["name"].endswith("/every-build") else "other", "group: testers", g.get("testerCount", 0), "| releases", g.get("releaseCount", 0))
sys.exit(0 if r.status_code == 200 else 1)
