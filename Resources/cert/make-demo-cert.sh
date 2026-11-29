#!/bin/sh
# Regenerates the self-signed demo certificate Resources/cert/demo.p12.
#
# The shipped demo.p12 is self-signed with:
#   CN            HDI SignEmail Demo (self-signed)
#   keyUsage      digitalSignature, keyEncipherment
#   extendedUsage emailProtection
#   subjectAltName email:copy
#   validity      10 years
#   password      demo
#
# Usage:
#   sh make-demo-cert.sh
#
# Requires OpenSSL 1.1.1 or later (LibreOffice is not involved; on macOS
# the system LibreSSL works).

set -e

cd "$(dirname "$0")"

CNF=$(mktemp)
KEY=$(mktemp)
CRT=$(mktemp)
trap 'rm -f "$CNF" "$KEY" "$CRT"' EXIT

cat > "$CNF" <<'CNF'
[req]
distinguished_name = dn
x509_extensions = v3_req
prompt = no

[dn]
CN = HDI SignEmail Demo (self-signed)
O = HDI_SignEmail

[v3_req]
basicConstraints = critical,CA:FALSE
keyUsage = critical,digitalSignature,keyEncipherment
extendedKeyUsage = emailProtection
subjectAltName = email:copy
CNF

openssl req -x509 -newkey rsa:2048 -sha256 -nodes \
	-keyout "$KEY" -out "$CRT" \
	-days 3650 -config "$CNF"

openssl pkcs12 -export \
	-in "$CRT" -inkey "$KEY" \
	-out demo.p12 \
	-passout pass:demo \
	-name "HDI SignEmail Demo"

echo "written: $(pwd)/demo.p12 (password: demo)"
