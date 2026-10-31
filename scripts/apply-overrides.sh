#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_DIR="$ROOT/site-overrides"
TARGET_DIR="${1:-$ROOT/docs}"

python3 "$ROOT/scripts/render-zh-notes.py"

mkdir -p "$TARGET_DIR"
rm -rf \
  "$TARGET_DIR/zh" \
  "$TARGET_DIR/en" \
  "$TARGET_DIR/about.html" \
  "$TARGET_DIR/blog/reading-math-papers.html" \
  "$TARGET_DIR/notes/cp_ot_foundations_en.html" \
  "$TARGET_DIR/notes/inverse-optimal-transport.html" \
  "$TARGET_DIR/notes/imprecise-probability-notes-1-ternary-simplex-and-credal-sets.html" \
  "$TARGET_DIR/notes/imprecise-probability-notes-2-philosophy-of-decision-making-and-choice-functions.html" \
  "$TARGET_DIR/notes/Kantorovich 对偶.html" \
  "$TARGET_DIR/notes/从最小可计算模型开始.html" \
  "$TARGET_DIR/notes/元海战术行不行.html" \
  "$TARGET_DIR/notes/熵正则最优传输.html" \
  "$TARGET_DIR/notes/最优传输逆问题.html" \
  "$TARGET_DIR/notes/不精确概率学习笔记（一）：三元概率单纯形与 Credal Set.html" \
  "$TARGET_DIR/notes/不精确概率学习笔记（二）：决策哲学与选择函数.html" \
  "$TARGET_DIR/notes/research-notes.html" \
  "$TARGET_DIR/assets/profile-placeholder.svg"

mkdir -p \
  "$TARGET_DIR/assets" \
  "$TARGET_DIR/blog" \
  "$TARGET_DIR/notes" \
  "$TARGET_DIR/zh/notes"

cp "$SOURCE_DIR/index.html" "$TARGET_DIR/index.html"
cp "$SOURCE_DIR/blog/index.html" "$TARGET_DIR/blog/index.html"
cp "$SOURCE_DIR/blog/notes_on_interests.html" "$TARGET_DIR/blog/notes_on_interests.html"
cp "$SOURCE_DIR/notes/"*.html "$TARGET_DIR/notes/"
cp "$SOURCE_DIR/zh/notes/"*.html "$TARGET_DIR/zh/notes/"
cp "$SOURCE_DIR/assets/home.css" "$TARGET_DIR/assets/home.css"
cp "$SOURCE_DIR/assets/notes.css" "$TARGET_DIR/assets/notes.css"
cp "$SOURCE_DIR/assets/notes.js" "$TARGET_DIR/assets/notes.js"
cp "$SOURCE_DIR/assets/favicon.ico" "$TARGET_DIR/assets/favicon.ico"
cp "$SOURCE_DIR/assets/favicon.png" "$TARGET_DIR/assets/favicon.png"
cp "$SOURCE_DIR/assets/profile.jpg" "$TARGET_DIR/assets/profile.jpg"

if [[ -d "$SOURCE_DIR/assets/notes" ]]; then
  mkdir -p "$TARGET_DIR/assets/notes"
  cp -R "$SOURCE_DIR/assets/notes/." "$TARGET_DIR/assets/notes/"
fi
