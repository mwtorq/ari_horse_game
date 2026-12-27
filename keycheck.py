# Checks the App Store Connect key without printing any of it.
import os, re, time, json, urllib.request, urllib.error
import jwt
raw, kid, iss, team = (os.environ[k] for k in ("ASC_KEY", "ASC_KEY_ID", "ASC_ISSUER_ID", "TEAM_ID"))
print("key: has BEGIN line", "-----BEGIN PRIVATE KEY-----" in raw, "| has END line", "-----END PRIVATE KEY-----" in raw, "| lines", len(raw.strip().splitlines()), "| literal \\n", "\\n" in raw)
print("key ID: 10 letters and digits", bool(re.fullmatch(r"[A-Z0-9]{10}", kid)), "| length", len(kid), "| extra spaces", kid != kid.strip())
print("issuer ID: UUID form", bool(re.fullmatch(r"[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}", iss)), "| length", len(iss), "| extra spaces", iss != iss.strip())
print("team ID: 10 letters and digits", bool(re.fullmatch(r"[A-Z0-9]{10}", team)), "| length", len(team), "| same as key ID", team.strip() == kid.strip())
def call(path, individual=False):
    now = int(time.time())
    body = {"iat": now, "exp": now + 600, "aud": "appstoreconnect-v1"}
    body.update({"sub": "user"} if individual else {"iss": iss.strip()})
    t = jwt.encode(body, raw.strip() + "\n", algorithm="ES256", headers={"kid": kid.strip()})
    try:
        r = urllib.request.urlopen(urllib.request.Request("https://api.appstoreconnect.apple.com" + path, headers={"Authorization": "Bearer " + t}))
        return r.status, json.load(r)
    except urllib.error.HTTPError as e:
        try: d = json.load(e)
        except Exception: d = {}
        return e.code, [(x.get("code"), x.get("title")) for x in d.get("errors", [])]
try:
    for ind in (False, True):
        s, d = call("/v1/apps?limit=200", ind)
        print("as", "individual key" if ind else "team key", "-> apps:", s, d if s != 200 else "")
        if s == 200:
            print("  app record for our bundle ID:", any(a["attributes"]["bundleId"] == "com.timberwilde.ahorsechapter" for a in d["data"]))
            ids = [a["attributes"]["bundleId"] for a in d["data"]]
            print("  apps in the account:", len(ids), "| old bundle ID:", "com.timberwilde.horse_game" in ids, "| ours, any letter case:", "com.timberwilde.ahorsechapter" in [i.lower() for i in ids])
            s, d = call("/v1/bundleIds?limit=200", ind)
            print("  bundle IDs:", s, d if s != 200 else "")
            if s == 200:
                ours = [b for b in d["data"] if b["attributes"]["identifier"] == "com.timberwilde.ahorsechapter"]
                print("  bundle ID registered:", bool(ours), "| team ID matches:", any(b["attributes"].get("seedId") == team.strip() for b in ours))
            s, d = call("/v1/certificates?limit=1", ind); print("  certificates:", s, d if s != 200 else "")
            s, d = call("/v1/users?limit=1", ind); print("  users (Admin only):", s, d if s != 200 else "")
            break
except Exception as e:
    print("could not sign with the key:", type(e).__name__)
print("--- which ID the app record has")
want = "com.timberwilde.ahorsechapter"
s, d = call("/v1/apps?limit=200")
for a in d["data"] if s == 200 else []:
    b = a["attributes"]["bundleId"]
    if b.startswith(want):
        tail = b[len(want):].lstrip(".")
        s2, d2 = call(f"/v1/builds?filter[app]={a['id']}&limit=5")
        print("app record: starts with our ID | extra part:", "none" if not tail else "the team ID" if tail == team.strip() else "something else", "| builds uploaded:", len(d2["data"]) if s2 == 200 else (s2, d2))
s, d = call(f"/v1/bundleIds?filter[identifier]={want}&limit=200")
for b in d["data"] if s == 200 else []:
    t = b["attributes"]
    tail = t["identifier"][len(want):].lstrip(".")
    print("App ID:", "exact" if not tail else "with the team ID added" if tail == team.strip() else "with another ending", "| platform", t["platform"], "| team matches", t.get("seedId") == team.strip(), "| made by SideStore or AltStore style name:", bool(re.search(r"sidestore|altstore|A Horse Chapter", t["name"], re.I)))
print("App IDs starting with ours:", len(d["data"]) if s == 200 else (s, d))
