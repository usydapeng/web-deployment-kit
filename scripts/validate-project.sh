#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 1 || -z $1 ]]; then
  echo "用法：bash validate-project.sh <项目目录>" >&2
  exit 2
fi
cd -- "$1"
docker compose config --quiet
docker compose --profile test build
docker compose run --rm --no-deps backend-test
