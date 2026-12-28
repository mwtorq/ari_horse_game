#!/usr/bin/env python3
"""Reads the Unity serial out of the UNITY_LICENSE secret for the builder's version 6 (B1851).

Version 5 did this itself. Without the serial, version 6 first tries the license file, which belongs to another
machine, warns, and then takes one of the account's few seats, which a canceled build would not give back.
The serial is a secret: it is hidden from the log before anything else happens, and goes only to $GITHUB_OUTPUT.
"""
import base64
import os
import re
import sys


def serial_of(license_text):
    m = re.search(r'<DeveloperData Value="([^"]+)"\s*/>', license_text)
    if not m:
        return ""
    # The first four bytes are not part of the serial.
    return base64.b64decode(m.group(1)).decode("latin-1")[4:]


def main():
    try:
        serial = serial_of(os.environ.get("UNITY_LICENSE", ""))
    except ValueError:
        serial = ""
    if not re.fullmatch(r"[A-Z0-9]{2}(-[A-Z0-9]{4}){5}", serial):
        # Only its length, never its text: this log is public.
        print(f"::error::No Unity serial found in the UNITY_LICENSE secret (found {len(serial)} characters, expected 27; see unity/README.md)")
        return 1
    print("::add-mask::" + serial)
    print("::add-mask::" + serial[:-4] + "XXXX")
    with open(os.environ["GITHUB_OUTPUT"], "a", encoding="utf-8") as out:
        out.write("serial=" + serial + "\n")
    print("Unity serial read and hidden.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
