#!/usr/bin/env bash
set -euo pipefail

repo="bibek-maharjan/herdr-notifications"
tag="v0.2.1"
asset="herdr-notifications-linux-x86_64"

if [[ "$(uname -s)" != "Linux" || "$(uname -m)" != "x86_64" ]]; then
  echo "This prebuilt plugin release supports Linux x86_64 only." >&2
  exit 1
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

base_url="https://github.com/${repo}/releases/download/${tag}"
curl --fail --location --silent --show-error \
  "${base_url}/${asset}" -o "${tmp}/${asset}"
curl --fail --location --silent --show-error \
  "${base_url}/${asset}.sha256" -o "${tmp}/${asset}.sha256"

(
  cd "$tmp"
  sha256sum --check "${asset}.sha256"
)

install -D -m 0755 "${tmp}/${asset}" target/release/herdr-notifications
