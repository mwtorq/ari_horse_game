# Reads only: is the Android app set up in Firebase? Prints yes/no and counts, never an ID: this log is public.
import json, os, sys
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
app = os.environ.get("ANDROID_APP", "")
ios = os.environ["IOS_APP"].strip()
print("secret set:", bool(app), "| no stray spaces:", app == app.strip(), "| looks like an Android app ID:", len(app.split(":")) == 4 and ":android:" in app)
if app.count(":") != 3: sys.exit(1)
app = app.strip(); n = app.split(":")[1]
print("same project as the iPhone app:", n == ios.split(":")[1])
cred = service_account.Credentials.from_service_account_info(json.loads(os.environ["FIREBASE_KEY"]), scopes=["https://www.googleapis.com/auth/cloud-platform"])
s = AuthorizedSession(cred)
r = s.get(f"https://firebaseappdistribution.googleapis.com/v1/projects/{n}/apps/{app}/releases?pageSize=1")
print("App Distribution answers for it:", r.status_code, r.json().get("error", {}).get("status", "ok"))
a = s.get(f"https://firebase.googleapis.com/v1beta1/projects/{n}/androidApps/{app}")
print("package name right:", a.json().get("packageName") == "com.timberwilde.ahorsechapter" if a.status_code == 200 else f"could not read ({a.status_code})")
sys.exit(0 if r.status_code == 200 else 1)
