#!/bin/bash
set -e

REPO_NAME="web-project-setup"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "🚀 GitHub에 업로드 중..."

cd "$SCRIPT_DIR"

git init
git add .
git commit -m "init: web-project-setup skill"

gh repo create "$REPO_NAME" \
  --public \
  --description "Claude skill that automates web project setup — from idea to deployed boilerplate" \
  --source=. \
  --remote=origin \
  --push

echo ""
echo "✅ 완료!"
echo "🐙 https://github.com/$(gh api user --jq '.login')/$REPO_NAME"
