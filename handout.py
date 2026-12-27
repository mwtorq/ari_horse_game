# Makes the tester group "testers" from the one group that is there, and hands it build 3578. Prints no names or emails.
import json, os, re, sys
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
k = json.loads(os.environ["FIREBASE_KEY"]); app = os.environ["FIREBASE_APP"].strip(); n = app.split(":")[1]
s = AuthorizedSession(service_account.Credentials.from_service_account_info(k, scopes=["https://www.googleapis.com/auth/cloud-platform"]))
B = "https://firebaseappdistribution.googleapis.com/v1/"
def call(what, method, path, **kw):
    r = s.request(method, B + path, **kw)
    if not r.ok:
        e = r.json().get("error", {}); print(what, r.status_code, e.get("status")); sys.exit(1)
    return r.json()
P = f"projects/{n}"
gs = call("groups", "GET", f"{P}/groups").get("groups", [])
ts = call("testers", "GET", f"{P}/testers?pageSize=1000").get("testers", [])
print("groups:", len(gs), "| testers in the project:", len(ts), "| in a group:", sum(bool(t.get("groups")) for t in ts))
if not any(g["name"].endswith("/groups/testers") for g in gs):
    if len(gs) != 1: sys.exit("more than one group, not guessing")
    members = [t["name"].split("/testers/")[1] for t in ts if gs[0]["name"] in t.get("groups", [])]
    print("the one group: members", len(members), "| name says testers", "tester" in gs[0].get("displayName", "").lower())
    if not members: sys.exit("the group has no testers yet")
    call("make group", "POST", f"{P}/groups?groupId=testers", json={"displayName": "Testers (builds)"})
    call("add members", "POST", f"{P}/groups/testers:batchJoin", json={"emails": members})
    print("made the group testers with the same members")
rel = call("releases", "GET", f"{P}/apps/{app}/releases?pageSize=25").get("releases", [])
r = [x for x in rel if x.get("buildVersion") == "3578"]
if not r: sys.exit("build 3578 not found")
call("hand out", "POST", f"{r[0]['name']}:distribute", json={"groupAliases": ["testers"]})
print("build 3578 handed to the testers group")
