# Makes the tester group "Every build (owner only)" when it is missing. Prints counts only: this log is public.
import json, os, sys
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
ALIAS, NAME = "every-build", "Every build (owner only)"
n = os.environ["FIREBASE_APP"].split(":")[1]
cred = service_account.Credentials.from_service_account_info(json.loads(os.environ["FIREBASE_KEY"]), scopes=["https://www.googleapis.com/auth/cloud-platform"])
s = AuthorizedSession(cred)
B = f"https://firebaseappdistribution.googleapis.com/v1/projects/{n}/"
groups = s.get(B + "groups").json().get("groups", [])
code = 200
if not any(g["name"].endswith("/groups/" + ALIAS) for g in groups):
    code = s.post(B + "groups?groupId=" + ALIAS, json={"displayName": NAME}).status_code
print("make group status", code)
testers = s.get(B + "testers?pageSize=100").json().get("testers", [])
print("testers in the project:", len(testers))
for g in s.get(B + "groups").json().get("groups", []):
    print("group: every-build" if g["name"].endswith("/" + ALIAS) else "group: other", "| testers", g.get("testerCount", 0))
sys.exit(0 if code == 200 else 1)
