# User's choice, Dec 27: register the plain bundle ID and move the A Horse Chapter app record to it.
import os, sys, time, json, urllib.request, urllib.error
import jwt
raw, kid, iss, team = (os.environ[k].strip() for k in ("ASC_KEY", "ASC_KEY_ID", "ASC_ISSUER_ID", "TEAM_ID"))
WANT = "com.timberwilde.ahorsechapter"
def call(method, path, body=None):
    now = int(time.time())
    t = jwt.encode({"iss": iss, "iat": now, "exp": now + 600, "aud": "appstoreconnect-v1"}, raw + "\n", algorithm="ES256", headers={"kid": kid})
    q = urllib.request.Request("https://api.appstoreconnect.apple.com" + path, method=method, data=json.dumps(body).encode() if body else None,
                               headers={"Authorization": "Bearer " + t, "Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(q) as r: return r.status, json.loads(r.read() or b"{}")
    except urllib.error.HTTPError as e:
        try: d = json.load(e)
        except Exception: d = {}
        return e.code, [(x.get("code"), x.get("title"), (x.get("detail") or "").replace(team, "***")) for x in d.get("errors", [])]
def apps():
    s, d = call("GET", "/v1/apps?limit=200")
    if s != 200: sys.exit(f"apps: {s} {d}")
    return {a["attributes"]["bundleId"]: a["id"] for a in d["data"]}
def registered():
    s, d = call("GET", f"/v1/bundleIds?filter[identifier]={WANT}&limit=200")
    if s != 200: sys.exit(f"bundleIds: {s} {d}")
    return any(b["attributes"]["identifier"] == WANT for b in d["data"])
if not registered():
    s, d = call("POST", "/v1/bundleIds", {"data": {"type": "bundleIds", "attributes": {"identifier": WANT, "name": "A Horse Chapter", "platform": "IOS"}}})
    print("register App ID:", s, d if s != 201 else "")
    if s != 201: sys.exit(1)
print("App ID registered:", registered())
a = apps()
if WANT not in a:
    app = a.get(f"{WANT}.{team}")
    if not app: sys.exit("the A Horse Chapter app record was not found")
    s, d = call("GET", f"/v1/builds?filter[app]={app}&limit=1")
    if s != 200 or d["data"]: sys.exit(f"not changing an app that has builds: {s}")
    for i in range(4):
        s, d = call("PATCH", f"/v1/apps/{app}", {"data": {"type": "apps", "id": app, "attributes": {"bundleId": WANT}}})
        print("change app record:", s, d if s != 200 else "")
        if s == 200: break
        time.sleep(20)
for i in range(12):
    if WANT in apps(): break
    time.sleep(10)
if WANT not in apps(): sys.exit("the app record still has the other ID")
print("app record has the plain ID")
