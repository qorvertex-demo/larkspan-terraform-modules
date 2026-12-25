#!/usr/bin/env bash
# terraform fmt and validate in each module, with no backend and no credentials.
# Uses the hashicorp/terraform image when terraform is not installed. Applies nothing.
set -euo pipefail
cd "$(dirname "$0")/.."
tf() {
  if type -P terraform >/dev/null; then (cd "$DIR" && command terraform "$@")
  else docker run --rm -v "$PWD:/w" -w "/w/$DIR" hashicorp/terraform:1.9.8 "$@"; fi
}
for DIR in modules/*; do
  tf fmt -check -recursive
  tf init -backend=false -input=false >/dev/null
  tf validate
  echo "ok  $DIR"
done
