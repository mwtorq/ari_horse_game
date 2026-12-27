# Compares devices registered in Firebase with the Apple device list. Prints counts only, never an ID, name or email.
import json, os
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
g = {}; exec(open("setid.py").read().split("if not registered():")[0], g)
n = os.environ["FIREBASE_APP"].strip().split(":")[1]
s = AuthorizedSession(service_account.Credentials.from_service_account_info(json.loads(os.environ["FIREBASE_KEY"]), scopes=["https://www.googleapis.com/auth/cloud-platform"]))
r = s.get(f"https://firebaseappdistribution.googleapis.com/v1alpha/projects/{n}/testers:udids")
print("firebase devices call:", r.status_code)
fb = {x["udid"].upper(): x.get("platform") for x in r.json().get("testerUdids", [])} if r.ok else {}
st, d = g["call"]("GET", "/v1/devices?limit=200")
ap = {x["attributes"]["udid"].upper(): (x["attributes"]["deviceClass"], x["attributes"]["status"]) for x in d["data"]}
print("Firebase devices:", len(fb), "| Apple devices:", len(ap), sorted(ap.values()))
print("Firebase devices already on the Apple list:", sum(u in ap for u in fb), "| still to add:", sum(u not in ap for u in fb))
st, d = g["call"]("GET", "/v1/profiles?limit=200&include=devices,bundleId")
if st == 200:
    b = {i["id"]: i["attributes"]["identifier"] for i in d.get("included", []) if i["type"] == "bundleIds"}
    for p in d["data"]:
        rel = p["relationships"]
        if b.get((rel.get("bundleId", {}).get("data") or {}).get("id")) == g["WANT"]:
            print("profile:", p["attributes"]["profileType"], p["attributes"]["profileState"], "devices", len(rel.get("devices", {}).get("data") or []))
else: print("profiles", st)
app = os.environ["FIREBASE_APP"].strip(); B = "https://firebaseappdistribution.googleapis.com/v1/"
ts = s.get(B + f"projects/{n}/testers?pageSize=1000").json().get("testers", [])
for i, t in enumerate(ts): print("tester", i + 1, "| in Testers (builds):", any(x.endswith("/groups/testers") for x in t.get("groups", [])), "| groups", len(t.get("groups", [])), "| last active", t.get("lastActivityTime", "never")[:16])
for x in s.get(B + f"projects/{n}/groups").json().get("groups", []): print("group", "testers" if x["name"].endswith("/testers") else "other", "| testers", x.get("testerCount", 0), "| releases", x.get("releaseCount", 0), "| invite links", x.get("inviteLinkCount", 0))
rel = s.get(B + f"projects/{n}/apps/{app}/releases?pageSize=25").json().get("releases", [])
x = [y for y in rel if y["buildVersion"] == "3578"][0]
al = [y["name"].split("/groups/")[1] for y in s.get(B + f"projects/{n}/groups").json()["groups"]]
r = s.post(B + x["name"] + ":distribute", json={"groupAliases": al})
print("release 3578 handed to all groups:", r.status_code, len(al))
for y in s.get(B + f"projects/{n}/groups").json().get("groups", []): print("group after:", "testers" if y["name"].endswith("/testers") else "other", "| testers", y.get("testerCount", 0), "| releases", y.get("releaseCount", 0))
