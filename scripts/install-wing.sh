#!/usr/bin/env bash
set -euo pipefail

echo "::group::Installing wing-agent"

# Use isolated HOME if set (from runner.temp)
export HOME="${WING_HOME_DIR:-${HOME}}"

wing_package="wing-agent"
if [[ -n "${WING_VERSION:-}" ]]; then
  wing_package+="==${WING_VERSION}"
fi

# The config generator needs PyYAML. Keep the caller's checkout off sys.path.
echo "Installing ${wing_package} and PyYAML..."
"${WING_PYTHON:-python3}" -I -m pip install "${wing_package}" PyYAML

echo "✓ wing-agent installed"
wing --version 2>/dev/null || true
echo "::endgroup::"
