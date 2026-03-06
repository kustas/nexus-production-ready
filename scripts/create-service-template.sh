#!/usr/bin/env bash
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Usage: $0 <service-name>"
  exit 1
fi

NAME="$1"
TARGET="services/$NAME"

if [ -e "$TARGET" ]; then
  echo "Target already exists: $TARGET"
  exit 1
fi

cp -r templates/new-service-template "$TARGET"
echo "Created: $TARGET"
