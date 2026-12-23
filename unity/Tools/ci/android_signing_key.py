#!/usr/bin/env python3
"""Makes the Android signing key for CI builds of A Horse Chapter (B660).

Android installs a new APK over an old one only when both are signed with the same key; otherwise the old app
has to be removed first, and its saves go with it. The key must therefore be the same in every build, and it
must not be in the repository. This script derives it from a secret the repository already has: the same seed
always gives the same key and the same certificate, byte for byte, and nothing about the seed can be read back
from the APK.

    SEED=<secret text> python3 android_signing_key.py <out.keystore>

It prints two lines, "pass=<keystore and key password>" and "alias=<key alias>", for the workflow to mask and
pass on. Needs the `cryptography` package.
"""
import datetime
import hashlib
import math
import os
import sys

from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import rsa
from cryptography.hazmat.primitives.serialization import pkcs12
from cryptography.x509.oid import NameOID

LABEL = b"a-horse-chapter android signing key v1"
ALIAS = "ahorsechapter"
E = 65537


class Stream:
    """Endless bytes from the seed: SHA-256 in counter mode."""

    def __init__(self, seed: bytes):
        self.key = hashlib.sha256(LABEL + b"\0" + seed).digest()
        self.n = 0

    def take(self, count: int) -> bytes:
        out = b""
        while len(out) < count:
            out += hashlib.sha256(self.key + self.n.to_bytes(8, "big")).digest()
            self.n += 1
        return out[:count]


SMALL = [p for p in range(3, 2000, 2) if all(p % q for q in range(3, int(p ** 0.5) + 1, 2))]


def probably_prime(n: int, stream: Stream) -> bool:
    for p in SMALL:
        if n % p == 0:
            return n == p
    d, r = n - 1, 0
    while d % 2 == 0:
        d //= 2
        r += 1
    for _ in range(40):                                   # Miller-Rabin
        a = 2 + int.from_bytes(stream.take(n.bit_length() // 8 + 8), "big") % (n - 3)
        x = pow(a, d, n)
        if x in (1, n - 1):
            continue
        for _ in range(r - 1):
            x = pow(x, 2, n)
            if x == n - 1:
                break
        else:
            return False
    return True


def prime(bits: int, stream: Stream) -> int:
    while True:
        n = int.from_bytes(stream.take(bits // 8), "big")
        n |= (3 << (bits - 2)) | 1                        # full size, odd
        if math.gcd(n - 1, E) == 1 and probably_prime(n, stream):
            return n


def main() -> int:
    seed = os.environ.get("SEED", "").encode()
    if len(seed) < 16 or len(sys.argv) != 2:
        print("usage: SEED=<secret text, 16 characters or more> android_signing_key.py <out.keystore>", file=sys.stderr)
        return 2
    stream = Stream(seed)
    p = prime(1024, stream)
    q = prime(1024, stream)
    while q == p:
        q = prime(1024, stream)
    d = pow(E, -1, (p - 1) * (q - 1))
    key = rsa.RSAPrivateNumbers(
        p=p, q=q, d=d,
        dmp1=d % (p - 1), dmq1=d % (q - 1), iqmp=pow(q, -1, p),
        public_numbers=rsa.RSAPublicNumbers(E, p * q),
    ).private_key()
    name = x509.Name([
        x509.NameAttribute(NameOID.COMMON_NAME, "A Horse Chapter dev builds"),
        x509.NameAttribute(NameOID.ORGANIZATION_NAME, "Timber Wilde"),
    ])
    # Fixed serial and dates, and RSA PKCS#1 v1.5 signing has no randomness: the certificate is always the same.
    cert = (
        x509.CertificateBuilder()
        .subject_name(name).issuer_name(name)
        .public_key(key.public_key())
        .serial_number(int.from_bytes(stream.take(8), "big") | 1)
        .not_valid_before(datetime.datetime(2026, 12, 1))
        .not_valid_after(datetime.datetime(2076, 12, 1))
        .sign(key, hashes.SHA256())
    )
    password = hashlib.sha256(stream.take(32)).hexdigest()[:32]
    blob = pkcs12.serialize_key_and_certificates(
        ALIAS.encode(), key, cert, None, serialization.BestAvailableEncryption(password.encode()))
    with open(sys.argv[1], "wb") as f:
        f.write(blob)
    print("pass=" + password)
    print("alias=" + ALIAS)
    print("fingerprint=" + cert.fingerprint(hashes.SHA256()).hex(), file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())
