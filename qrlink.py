# Seals the tester page address of the newest release, so the public log shows nothing readable.
import base64, json, os, sys
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import padding
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
app = os.environ["FIREBASE_APP"].strip(); n = app.split(":")[1]
s = AuthorizedSession(service_account.Credentials.from_service_account_info(json.loads(os.environ["FIREBASE_KEY"]), scopes=["https://www.googleapis.com/auth/cloud-platform"]))
r = s.get(f"https://firebaseappdistribution.googleapis.com/v1/projects/{n}/apps/{app}/releases?pageSize=25").json()["releases"]
r.sort(key=lambda x: int(x["buildVersion"]), reverse=True)
key = serialization.load_pem_public_key(open("qr-public.pem", "rb").read())
sealed = key.encrypt(r[0]["testingUri"].encode(), padding.OAEP(padding.MGF1(hashes.SHA256()), hashes.SHA256(), None))
print("newest release: build", r[0]["buildVersion"])
print("sealed", base64.b64encode(sealed).decode())
t = s.get(f"https://firebaseappdistribution.googleapis.com/v1/projects/{n}/testers").json().get("testers", [])
print("testers who have opened Firebase:", sum("lastActivityTime" in x for x in t), "of", len(t))
