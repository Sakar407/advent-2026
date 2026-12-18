#!/usr/bin/env bash
# ============================================================
# Публикация лендинга «Свет Адвента · Сегежа» на GitHub Pages
# Аккаунт: Sakar407 · Репозиторий: advent-2026
#
# Подготовка (один раз):
#   1. https://github.com/new  → создайте пустой Public-репозиторий
#      с именем advent-2026 (без README и .gitignore).
#   2. https://github.com/settings/tokens → Generate new token
#      (classic) → scope: repo → скопируйте токен.
#
# Запуск:  bash deploy.sh
#   Логин:  Sakar407
#   Пароль: вставьте ТОКЕН (GitHub не принимает пароль аккаунта)
#
# После push: Settings → Pages → Deploy from a branch →
#             main / (root) → Save. Сайт:
#             https://sakar407.github.io/advent-2026/
# ============================================================
set -euo pipefail
cd "$(dirname "$0")"

REPO="https://github.com/Sakar407/advent-2026.git"

if [ ! -d .git ]; then
  git init -b main
fi

git add -A
git -c user.name="Sakar407" -c user.email="sakar407@users.noreply.github.com" \
  commit -m "Лендинг: четвёртая свеча Адвента и Рождество · приход г. Сегежа" || true

git remote remove origin 2>/dev/null || true
git remote add origin "$REPO"

echo "→ Отправляю на GitHub (логин Sakar407, пароль = ваш токен)…"
git push -u origin main

echo ""
echo "✓ Готово! Осталось включить GitHub Pages:"
echo "  https://github.com/Sakar407/advent-2026/settings/pages"
echo "  Source: Deploy from a branch → main / (root) → Save"
echo "  Через 1–2 минуты: https://sakar407.github.io/advent-2026/"