#!/bin/bash
set -euo pipefail
url=$(sed -n '1p' ci/source.lock)
digest=$(sed -n '2p' ci/source.lock)
[[ "$url" == https://github.com/flightlessmango/MangoHud/releases/download/* ]]
[[ "$digest" =~ ^[0-9a-f]{64}$ ]]
curl -fLsS --proto '=https' --retry 3 -o ci/upstream.tar.xz "$url"
printf '%s  %s\n' "$digest" ci/upstream.tar.xz | sha256sum -c -
