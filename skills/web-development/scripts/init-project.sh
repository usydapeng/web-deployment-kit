#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 1 || -z $1 ]]; then
  echo "用法：bash init-project.sh <新项目目录>" >&2
  exit 2
fi

skill_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
destination=$1
[[ $destination = /* ]] || destination=$PWD/$destination
parent=$(cd -- "$(dirname -- "$destination")" && pwd -P)
destination=${parent%/}/$(basename -- "$destination")
case "$destination/" in
  "$skill_dir/"*)
    echo "请在 Skill 目录之外创建项目。" >&2
    exit 2
    ;;
esac

# mkdir explicitly reserves a new directory, including under concurrent calls.
mkdir -- "$destination"
copy_template() {
  tar -C "$skill_dir/templates/fullstack" \
    --exclude=.git --exclude=node_modules --exclude=.svelte-kit \
    --exclude=build --exclude=.env --exclude='.env.*' --exclude=.venv \
    --exclude=__pycache__ --exclude=.pytest_cache -cf - . |
    tar -C "$1" -xf -
  cp "$skill_dir/templates/fullstack/.env.example" "$1/"
}

copy_template "$destination"
mkdir -p -- "$destination/.agents/skills/web-development"
installed="$destination/.agents/skills/web-development"
cp -R "$skill_dir"/{SKILL.md,references,scripts} "$installed/"
mkdir -p -- "$installed/templates/fullstack"
copy_template "$installed/templates/fullstack"
printf '项目已创建：%s\n' "$destination"
