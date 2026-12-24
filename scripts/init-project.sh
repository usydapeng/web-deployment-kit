#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 1 || -z $1 ]]; then
  echo "用法：bash init-project.sh <新项目目录>" >&2
  exit 2
fi

kit_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
destination=$1
[[ $destination = /* ]] || destination=$PWD/$destination
parent=$(cd -- "$(dirname -- "$destination")" && pwd -P)
destination=${parent%/}/$(basename -- "$destination")
case "$destination/" in
  "$kit_dir/"*)
    echo "请在工具包目录之外创建项目。" >&2
    exit 2
    ;;
esac

# mkdir explicitly reserves a new directory, including under concurrent calls.
mkdir -- "$destination"
template_dir="$kit_dir/templates/fullstack"
tar -C "$template_dir" \
  --exclude=.git --exclude=node_modules --exclude=.svelte-kit \
  --exclude=build --exclude=.env --exclude='.env.*' --exclude=.venv \
  --exclude=__pycache__ --exclude=.pytest_cache -cf - . |
  tar -C "$destination" -xf -
cp "$template_dir/.env.example" "$destination/"
cp -R "$kit_dir/docs" "$destination/"
mkdir -p -- "$destination/scripts"
cp "$kit_dir/scripts/validate-project.sh" "$destination/scripts/"
printf '项目已创建：%s\n' "$destination"
