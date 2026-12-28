# Adds Firebase's only tester (the owner, by their own answer) to "Every build (owner only)". Prints counts only: this log is public.
import json, os, sys
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
n = os.environ["FIREBASE_APP"].split(":")[1]
cred = service_account.Credentials.from_service_account_info(json.loads(os.environ["FIREBASE_KEY"]), scopes=["https://www.googleapis.com/auth/cloud-platform"])
s = AuthorizedSession(cred)
B = f"https://firebaseappdistribution.googleapis.com/v1/projects/{n}/"
testers = s.get(B + "testers?pageSize=100").json().get("testers", [])
print("testers in the project:", len(testers))
if len(testers) != 1:
    print("not exactly one tester, so nobody was added"); sys.exit(1)
email = testers[0]["name"].split("/testers/")[1]
r = s.post(B + "groups/every-build:batchJoin", json={"emails": [email], "createMissingTesters": False})
print("add to group status", r.status_code)
for g in s.get(B + "groups").json().get("groups", []):
    print("group: every-build" if g["name"].endswith("/every-build") else "group: other", "| testers", g.get("testerCount", 0))
sys.exit(0 if r.status_code == 200 else 1)
