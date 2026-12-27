import os, time, runpy, sys
sys.argv = ["x"]
m = runpy.run_path("setid.py")
app = m["apps"]()[m["WANT"]]
for i in range(60):
    s, d = m["call"]("GET", f"/v1/builds?filter[app]={app}&limit=5&sort=-uploadedDate")
    st = [(b["attributes"]["version"], b["attributes"]["processingState"], b["attributes"].get("usesNonExemptEncryption")) for b in d["data"]] if s == 200 else (s, d)
    print(time.strftime("%H:%M:%S"), "builds in App Store Connect:", st, flush=True)
    if s == 200 and st and st[0][1] != "PROCESSING": break
    time.sleep(20)
