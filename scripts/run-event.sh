#!/usr/bin/env bash
set -euo pipefail

export HERDR_NOTIFICATIONS_RAISE_HOST="${HERDR_NOTIFICATIONS_RAISE_HOST:-1}"
exec "$(dirname "$0")/../target/release/herdr-notifications" event
