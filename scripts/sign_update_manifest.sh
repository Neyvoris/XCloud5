#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
# Generate and sign the public update manifest for one XCloud5 PKG in CI.
# Usage: sign_update_manifest.sh <XCloud5-x.y.z-PS4.pkg> <output-dir>
# Needs XCLOUD5_UPDATE_SIGNING_KEY (PEM text of the release private key) and,
# for an encrypted key, XCLOUD5_UPDATE_SIGNING_PASSPHRASE.
set -euo pipefail
cd "$(dirname "$0")/.."
pkg=${1:?PKG path required}
out=${2:?output directory required}
: "${XCLOUD5_UPDATE_SIGNING_KEY:?Add the XCLOUD5_UPDATE_SIGNING_KEY repository secret first}"
pub=src/update/xcloud5_release_pubkey.pem
json="$out/xcloud5-update-public.json"
[[ ! -e $json && ! -e $json.sig ]] || { echo "Refusing to overwrite an existing manifest in $out" >&2; exit 1; }
mkdir -p "$out"
work=$(mktemp -d "${RUNNER_TEMP:-/tmp}/xcloud5-sign.XXXXXX")
trap 'rm -rf "$work"' EXIT
chmod 700 "$work"
key="$work/key.pem"
(umask 077; printf '%s\n' "$XCLOUD5_UPDATE_SIGNING_KEY" > "$key")
pass=()
if [[ -n ${XCLOUD5_UPDATE_SIGNING_PASSPHRASE:-} ]]; then
    pass=(-passin env:XCLOUD5_UPDATE_SIGNING_PASSPHRASE)
fi
# The key must be the one whose public half is built into the app.
diff <(openssl pkey -in "$key" "${pass[@]}" -pubout) "$pub" >/dev/null ||
    { echo 'The signing key does not match src/update/xcloud5_release_pubkey.pem' >&2; exit 1; }
# The manifest names the PKG by its file name; keep the release asset name.
python3 -B tools/make_update_manifest.py "$pkg" --output "$json"
openssl dgst -sha256 -sign "$key" "${pass[@]}" -out "$json.sig" "$json"
openssl dgst -sha256 -verify "$pub" -signature "$json.sig" "$json"
cat "$json"
